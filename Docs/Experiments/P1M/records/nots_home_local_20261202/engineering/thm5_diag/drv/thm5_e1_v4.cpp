// thm5_e1_v4.cpp -- THM5-DIAG E1 static scan on the 1M / p1m_s1 records (lead THM5-DIAG, 2026-12-01). Lives OUTSIDE
// the frozen engine; links the frozen engine_v4 library (p1m-freeze-F2 = e993ece2, a `git archive` export) and calls its
// own code: prep::load_data (data.bin), setup::read_setup_bin (partition, start tables, neighbour graph, stored start
// mode), BitScorer::score (log m(S); v3 arithmetic), setup::Start::comp, v4::gram. Read-only on every input.
// The LS0 archive (centre, path, returned, path F) is read from the stored fit.bin sections ls0_* (wp4_io.cpp:811-819).
// usage: thm5_e1_v4 <data.bin> <setup.bin> <fit.bin> <S0 original 1-based csv> <outdir> [do_trap 0/1]
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <sstream>
#include <string>
#include <vector>
#include <chrono>
#include <omp.h>
#include "v4/data.h"
#include "v4/format.h"
#include "v4/prep.h"
#include "v4/score.h"
#include "v4/setup.h"
#include "thm5_scan_core.h"

using namespace v4;

struct V4Adapter {
  const Data& D; const setup::SetupResult& R; setup::Start st;
  int n, p, K; double yty, b0, nu, logCn;
  std::vector<BitScorer> sc;
  V4Adapter(const Data& d, const setup::SetupResult& r) : D(d), R(r) {
    st.D = &D; st.P = &R.part; st.T = &R.tab; st.logZbar0 = R.tab.logZbar0; st.mode = R.mode;
    n = D.n; p = D.p; K = D.K; yty = D.yty; b0 = D.b0; nu = D.nu; logCn = D.logCn;
    for (int t = 0; t < omp_get_max_threads(); ++t) sc.emplace_back(&D);
  }
  double z(int j) const { return D.z[j]; }
  double Gjj(int j) const { return D.diagG[j]; }
  double gram(int a, int b) const { return v4::gram(D, a, b); }
  double logprior(int k) const { return D.logprior[k]; }
  double F(const thm5::Mdl& S) { ScoreOut o = sc[omp_get_thread_num()].score(ModelView(S)); return D.logprior[S.size()] + o.logm; }
  double lg0(const thm5::Mdl& S) const { return st.log_gamma0(ModelView(S)); }
  int blk(int j) const { return R.part.blk[j]; }
  int pos(int j) const { return R.part.pos[j]; }
  double logr(int b, uint32_t code) const { return R.tab.logr[R.tab.code_ptr[b] + code]; }
  std::vector<int> nb(int j) const { const auto& N = R.corr.nb; return std::vector<int>(N.idx.begin() + N.ptr[j], N.idx.begin() + N.ptr[j + 1]); }
  int orig(int j) const { return D.orig[j]; }
};

int main(int argc, char** argv) {
  if (argc < 6) { fprintf(stderr, "usage: %s data.bin setup.bin fit.bin S0csv outdir [do_trap]\n", argv[0]); return 2; }
  auto t0 = std::chrono::steady_clock::now();
  auto el = [&] { return std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count(); };
  std::string dh, sh;
  Data D = prep::load_data(argv[1], &dh);
  fprintf(stderr, "[v4] data loaded %.1fs n=%d p=%d K=%d\n", el(), D.n, D.p, D.K);
  setup::SetupResult R = setup::read_setup_bin(argv[2], &sh);
  fprintf(stderr, "[v4] setup read %.1fs J=%d nb_rows=%ld\n", el(), R.part.J, (long)R.corr.nb.rows());
  std::map<int, int> o2i; for (int i = 0; i < D.p; ++i) o2i[D.orig[i]] = i;
  thm5::Inputs in;
  { std::stringstream ss(argv[4]); std::string t; while (std::getline(ss, t, ',')) in.S0.push_back(o2i.at(std::atoi(t.c_str()))); }
  in.S0 = thm5::sorted(in.S0);
  in.mode = thm5::sorted(std::vector<int>(R.mode.S.begin(), R.mode.S.end()));
  // stored LS0 archive from fit.bin (section hashes verified)
  std::string fh;
  {
    fmt::Reader F(argv[3], false);
    fh = F.content_hash();
    for (const char* s : {"ls0_centre", "ls0_returned", "ls0_path_ptr", "ls0_path_idx", "ls0_path_F", "ls0_scanned_F"}) if (F.has(s)) F.verify_section(s);
    auto c = F.vec<int32_t>("ls0_centre"); auto r = F.vec<int32_t>("ls0_returned");
    auto pp = F.vec<int64_t>("ls0_path_ptr"); auto pi = F.vec<int32_t>("ls0_path_idx"); auto pF = F.vec<double>("ls0_path_F");
    auto sF = F.vec<double>("ls0_scanned_F");
    auto meta = F.json("meta");
    double cF = meta.at("ls0").at("centre_F").num();
    in.ls0_models.push_back(thm5::sorted(std::vector<int>(c.begin(), c.end()))); in.ls0_F_stored.push_back(cF);
    for (size_t i = 0; i + 1 < pp.size(); ++i) { in.ls0_models.push_back(thm5::sorted(std::vector<int>(pi.begin() + pp[i], pi.begin() + pp[i + 1]))); in.ls0_F_stored.push_back(pF[i]); }
    thm5::Mdl ret = thm5::sorted(std::vector<int>(r.begin(), r.end()));
    if (ret != in.ls0_models.back()) { fprintf(stderr, "[v4] WARN returned != last path model; appending\n"); in.ls0_models.push_back(ret); in.ls0_F_stored.push_back(meta.at("ls0").at("returned_F").num()); }
    if (in.ls0_models[0] != in.mode) fprintf(stderr, "[v4] WARN ls0 centre != stored setup mode\n");
    fprintf(stderr, "[v4] fit.bin ls0: centre |%zu|, %zu path models, scanned_F %zu\n", c.size(), pp.size() - 1, sF.size());
  }
  if (argc > 6) in.do_trap = std::atoi(argv[6]) != 0;
  V4Adapter A(D, R);
  {   // provenance
    FILE* f = fopen((std::string(argv[5]) + "/inputs.json").c_str(), "w");
    fprintf(f, "{\"engine\":\"e993ece2 (p1m-freeze-F2) engine_v4 v4_bit\",\"data_bin\":\"%s\",\"data_bin_hash\":\"%s\",\"setup_bin\":\"%s\",\"setup_bin_hash\":\"%s\",\"fit_bin\":\"%s\",\"fit_bin_hash\":\"%s\",\"n\":%d,\"p\":%d,\"K\":%d,\"threads\":%d,\"S0_arg\":\"%s\"}\n",
            argv[1], dh.c_str(), argv[2], sh.c_str(), argv[3], fh.c_str(), D.n, D.p, D.K, omp_get_max_threads(), argv[4]);
    fclose(f);
  }
  thm5::Scan<V4Adapter> S(A, in, argv[5]);
  S.run();
  fprintf(stderr, "[v4] done %.1fs\n", el());
  FILE* f = fopen((std::string(argv[5]) + "/wall.txt").c_str(), "w"); fprintf(f, "%.1f\n", el()); fclose(f);
  return 0;
}
