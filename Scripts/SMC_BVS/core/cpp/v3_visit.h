// v3_visit.h -- Theorem 5 visit logging (experiment instrumentation, branch dept/theory-t5-exp; off by default).
// Output-neutral observer of the FINAL islands only: it reads particle states and the event context, never a
// uniform, the score cache, the ledger or the stores, and it is not part of any returned fit field. Enabled only
// when the R caller sets targets with cpp_visit_config(); the log is read back with cpp_visit_take().
//
// For each target model z (sorted internal indices) and each final island, per terminal particle i = 1..N:
//   anc_visit / anc_first_stage : the particle's ANCESTRAL line (followed back through every resampling) occupied z
//                                 at the initial draw (stage 0) or after some elementary step of bridge stage t >= 1;
//                                 first such stage, -1 if never. Bridge rounds only, not the burn-in.
//   endpoint                    : particle at z at the bridge endpoint (after the last bridge round) = time 0.
//   first_round / first_pos     : first visit in the window [bridge endpoint, end of burn-in]: round 0 = endpoint
//                                 (pos 0), round l = 1..L = after the step at position pos (1..m) of burn-in round l;
//                                 -1 if never. visit_burn := first_round >= 0  (I_i of THM5; b = mean(1 - I_i)).
//   end_burn                    : at z at the end of burn-in (= start of the measured rounds).
//   burn_steps_at               : number of elementary-step ends at z during burn-in rounds 1..L.
//   meas_visit / meas_steps_at  : occupied z after some step of a measured round; number of step ends at z there.
//   meas_first_round            : first measured round (1..Hm) with a step end at z; -1 if never.
// Per island: round_end_count (particles at z after the endpoint, each burn-in round, each measured round),
// init_count (at z among the initial draws), and offers by phase (z evaluated as a model inside a final-island
// step: proposals and Gibbs flip configurations, including rejected ones; the current state is not counted).
#pragma once
#include <vector>
#include <string>
#include <cstdint>

namespace v3 {

struct VisitTarget {
  std::string label;
  std::vector<int> orig;        // as configured (1-based original column indices)
  std::vector<int> S;           // internal indices, sorted
  std::vector<uint64_t> bits;
  uint64_t h = 0;
  bool representable = false;   // every index retained by preprocessing and |z| <= K
  std::string reason;
};

struct VisitIslandLog {
  int island = 0, N = 0, L = 0, Hm = 0, T = 0;
  bool partial = false, reached_endpoint = false, burn_complete = false, measured_complete = false;
  int init_count = 0;
  std::vector<int> anc_visit, anc_first_stage, endpoint, first_round, first_pos, end_burn, burn_steps_at,
                   meas_visit, meas_steps_at, meas_first_round;
  std::vector<int> round_end_count;                      // endpoint, burn 1..L, measured 1..Hm (as reached)
  uint64_t offers_bridge = 0, offers_burn = 0, offers_measured = 0;
};

#ifdef T5_VISIT_TRACE
// TEST BUILDS ONLY (t5_fixture_test.R defines T5_VISIT_TRACE in a copy of the core): raw trace for the reference
// first-visit computation. kind 0 = state after a burn-in elementary step, 1 = model scored inside a burn-in step
// (offer), 2 = state at the bridge endpoint. S = internal indices (from the bit vector). Never in production builds.
struct VisitTraceRec { int island, particle, kind, round, pos; std::vector<int> S; };
inline std::vector<int> visit_bits_to_S(const std::vector<uint64_t>& bits) {
  std::vector<int> S;
  for (size_t w = 0; w < bits.size(); ++w) for (int b = 0; b < 64; ++b) if ((bits[w] >> b) & 1ULL) S.push_back((int)(64 * w) + b);
  return S;
}
#endif

struct VisitLog {
  std::vector<VisitTarget> targets;
  std::vector<std::vector<VisitIslandLog>> islands;     // [target][island]
  int cur = -1;                                          // index of the current island in islands[t]
  std::string run_status;                                // final-run status (completed, resource_limit, ...)
  int phase_bridge, phase_burn, phase_measured;          // phase codes (set by the engine header)
  std::vector<int> tmp_i;
#ifdef T5_VISIT_TRACE
  std::vector<VisitTraceRec> trace;
  int cur_island = 0;
#endif

  inline bool at(const VisitTarget& z, uint64_t h, const std::vector<uint64_t>& bits) const {
    return z.representable && h == z.h && bits == z.bits;
  }
  void begin_island(int r, int N, int L, int Hm) {
    for (size_t t = 0; t < targets.size(); ++t) {
      VisitIslandLog g; g.island = r; g.N = N; g.L = L; g.Hm = Hm;
      g.anc_visit.assign(N, 0); g.anc_first_stage.assign(N, -1); g.endpoint.assign(N, 0);
      g.first_round.assign(N, -1); g.first_pos.assign(N, -1); g.end_burn.assign(N, 0); g.burn_steps_at.assign(N, 0);
      g.meas_visit.assign(N, 0); g.meas_steps_at.assign(N, 0); g.meas_first_round.assign(N, -1);
      islands[t].push_back(g);
    }
    cur = (int)islands[0].size() - 1;
#ifdef T5_VISIT_TRACE
    cur_island = r;
#endif
  }
  // initial draw of particle i (0-based)
  void init_state(int i, uint64_t h, const std::vector<uint64_t>& bits) {
    for (size_t t = 0; t < targets.size(); ++t) if (at(targets[t], h, bits)) {
      VisitIslandLog& g = islands[t][cur]; g.init_count++; g.anc_visit[i] = 1; g.anc_first_stage[i] = 0;
    }
  }
  // multinomial resampling: new particle i is a copy of old particle a[i]
  void resampled(const std::vector<int>& a) {
    for (size_t t = 0; t < targets.size(); ++t) {
      VisitIslandLog& g = islands[t][cur];
      tmp_i = g.anc_visit; for (size_t i = 0; i < a.size(); ++i) g.anc_visit[i] = tmp_i[a[i]];
      tmp_i = g.anc_first_stage; for (size_t i = 0; i < a.size(); ++i) g.anc_first_stage[i] = tmp_i[a[i]];
    }
  }
  // after every elementary step of particle i (0-based) in a final island
  void after_step(int i, uint64_t h, const std::vector<uint64_t>& bits, int phase, int stage, int round, int pos) {
#ifdef T5_VISIT_TRACE
    if (phase == phase_burn) trace.push_back(VisitTraceRec{cur_island, i + 1, 0, round, pos, visit_bits_to_S(bits)});
#endif
    for (size_t t = 0; t < targets.size(); ++t) {
      if (!at(targets[t], h, bits)) continue;
      VisitIslandLog& g = islands[t][cur];
      if (phase == phase_bridge) {
        if (!g.anc_visit[i]) { g.anc_visit[i] = 1; g.anc_first_stage[i] = stage; }
      } else if (phase == phase_burn) {
        g.burn_steps_at[i]++;
        if (g.first_round[i] < 0) { g.first_round[i] = round; g.first_pos[i] = pos; }
      } else if (phase == phase_measured) {
        g.meas_steps_at[i]++;
        if (!g.meas_visit[i]) { g.meas_visit[i] = 1; g.meas_first_round[i] = round; }
      }
    }
  }
  // z evaluated inside a final-island step (proposal or Gibbs flip configuration)
  void offered(uint64_t h, const std::vector<uint64_t>& bits, int phase) {
#ifdef T5_VISIT_TRACE
    if (phase == phase_burn) trace.push_back(VisitTraceRec{cur_island, -1, 1, -1, -1, visit_bits_to_S(bits)});
#endif
    for (size_t t = 0; t < targets.size(); ++t) {
      if (!at(targets[t], h, bits)) continue;
      VisitIslandLog& g = islands[t][cur];
      if (phase == phase_bridge) g.offers_bridge++; else if (phase == phase_burn) g.offers_burn++;
      else if (phase == phase_measured) g.offers_measured++;
    }
  }
  void bridge_partial(int t_done) { for (auto& v : islands) { v[cur].partial = true; v[cur].T = t_done; } }
  void endpoint_state(int i, uint64_t h, const std::vector<uint64_t>& bits, int T) {
#ifdef T5_VISIT_TRACE
    trace.push_back(VisitTraceRec{cur_island, i + 1, 2, 0, 0, visit_bits_to_S(bits)});
#endif
    for (size_t t = 0; t < targets.size(); ++t) {
      VisitIslandLog& g = islands[t][cur]; g.T = T; g.reached_endpoint = true;
      if (at(targets[t], h, bits)) { g.endpoint[i] = 1; g.first_round[i] = 0; g.first_pos[i] = 0; }
    }
  }
  void end_burn_state(int i, uint64_t h, const std::vector<uint64_t>& bits) {
    for (size_t t = 0; t < targets.size(); ++t) {
      VisitIslandLog& g = islands[t][cur]; g.burn_complete = true;
      if (at(targets[t], h, bits)) g.end_burn[i] = 1;
    }
  }
  // number of particles at each target after a terminal round (or at the endpoint)
  template <class PV> void round_counts(const PV& P) {
    for (size_t t = 0; t < targets.size(); ++t) {
      int c = 0; for (const auto& q : P) if (at(targets[t], q.h, q.bits)) ++c;
      islands[t][cur].round_end_count.push_back(c);
    }
  }
  void measured_done() { for (auto& v : islands) v[cur].measured_complete = true; }
};

}  // namespace v3
