// thm5_islands_v4.cpp -- THM5-DIAG E2(c) on the stored 1M / p1m_s1 island files (lead THM5-DIAG, 2026-12-01). Outside
// the frozen engine; links engine_v4 (e993ece2) for fmt::Reader and prep::load_data (orig map). Read-only.
// island_r.bin sections (island_file.cpp:29-75): meta (N, Hm, r, init_hash, output_hash), pip_r (island PIP), rb_round
// (Hm x p: per measured round, sum over particles of the recorded o_j), hpm_S/hpm_val (island HPM).
// Per-round PIP = rb_round[h][j] / N. Check: sum_h rb_round[h][j] / (N Hm) vs pip_r[j].
// usage: thm5_islands_v4 <data.bin> <rundir> <S0 orig csv> <outdir> [n_islands=16]
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <vector>
#include "v4/data.h"
#include "v4/format.h"
#include "v4/json.h"
#include "v4/prep.h"

using namespace v4;

int main(int argc, char** argv) {
  if (argc < 5) { fprintf(stderr, "usage\n"); return 2; }
  std::string dh; Data D = prep::load_data(argv[1], &dh);
  const int p = D.p; const int R = argc > 5 ? atoi(argv[5]) : 16;
  std::map<int, int> o2i; for (int i = 0; i < p; ++i) o2i[D.orig[i]] = i;
  std::vector<int> S0; { std::stringstream ss(argv[3]); std::string t; while (std::getline(ss, t, ',')) S0.push_back(o2i.at(atoi(t.c_str()))); }
  std::sort(S0.begin(), S0.end()); std::set<int> s0(S0.begin(), S0.end());
  std::string out = argv[4];
  std::vector<std::vector<double>> pip(R), rbr(R); std::vector<int> N(R), Hm(R);
  FILE* fi = fopen((out + "/island_meta.csv").c_str(), "w");
  fprintf(fi, "island,N,Hm,T,L,status,init_hash,output_hash,content_hash,hpm_orig,hpm_F,hpm_eq_S0,mpm_orig,mpm_eq_S0,min_true_pip,max_null_pip,argmax_null_orig,n_null_pip_gt_half,max_abs_rbsum_minus_pip\n");
  for (int r = 1; r <= R; ++r) {
    std::string path = std::string(argv[2]) + "/island_" + std::to_string(r) + ".bin";
    fmt::Reader F(path, false);
    for (const char* s : {"pip_r", "rb_round", "hpm_S", "hpm_val"}) F.verify_section(s);
    Json m = F.json("meta");
    int Nr = (int)m.at("N").i64(), H = (int)m.at("Hm").i64();
    N[r - 1] = Nr; Hm[r - 1] = H;
    pip[r - 1] = F.vec<double>("pip_r"); rbr[r - 1] = F.vec<double>("rb_round");
    auto hs = F.vec<int32_t>("hpm_S"); auto hv = F.vec<double>("hpm_val");
    std::vector<int> ho; for (int j : hs) ho.push_back(D.orig[j]); std::sort(ho.begin(), ho.end());
    std::vector<int> hsi(hs.begin(), hs.end()); std::sort(hsi.begin(), hsi.end());
    const auto& P = pip[r - 1];
    std::vector<int> mpm; double mt = 1, mn = 0; int an = -1, ngt = 0;
    for (int j = 0; j < p; ++j) { if (P[j] > 0.5) mpm.push_back(j); if (s0.count(j)) mt = std::min(mt, P[j]); else { if (P[j] > mn) { mn = P[j]; an = j; } if (P[j] > 0.5) ++ngt; } }
    double mx = 0;
    for (int j = 0; j < p; ++j) { double s = 0; for (int h = 0; h < H; ++h) s += rbr[r - 1][(size_t)h * p + j]; mx = std::max(mx, std::fabs(s / ((double)Nr * H) - P[j])); }
    auto js = [&](const std::vector<int>& v) { std::string s; for (size_t i = 0; i < v.size(); ++i) s += (i ? ";" : "") + std::to_string(v[i]); return s; };
    std::vector<int> mo; for (int j : mpm) mo.push_back(D.orig[j]);
    fprintf(fi, "%d,%d,%d,%lld,%lld,%s,%s,%s,%s,%s,%.12g,%d,%s,%d,%.9g,%.9g,%d,%d,%.3g\n", r, Nr, H, (long long)m.at("T").i64(), (long long)m.at("L").i64(),
            m.at("status").str().c_str(), m.at("init_hash").str().c_str(), m.at("output_hash").str().c_str(), F.content_hash().c_str(), js(ho).c_str(), hv[0],
            (int)(hsi == S0), js(mo).c_str(), (int)(mpm == S0), mt, mn, an >= 0 ? D.orig[an] : -1, ngt, mx);
    fprintf(stderr, "island %d read\n", r);
  }
  fclose(fi);
  // the 20 nulls with the largest mean island PIP, plus each island's own top null
  std::vector<double> mean(p, 0); for (int r = 0; r < R; ++r) for (int j = 0; j < p; ++j) mean[j] += pip[r][j] / R;
  std::vector<int> nulls; for (int j = 0; j < p; ++j) if (!s0.count(j)) nulls.push_back(j);
  std::partial_sort(nulls.begin(), nulls.begin() + 20, nulls.end(), [&](int a, int b) { return mean[a] > mean[b] || (mean[a] == mean[b] && a < b); });
  std::vector<int> track(S0.begin(), S0.end()); for (int i = 0; i < 20; ++i) track.push_back(nulls[i]);
  for (int r = 0; r < R; ++r) { int a = -1; double b = -1; for (int j = 0; j < p; ++j) if (!s0.count(j) && pip[r][j] > b) { b = pip[r][j]; a = j; }
    if (std::find(track.begin(), track.end(), a) == track.end()) track.push_back(a); }
  FILE* fr = fopen((out + "/pip_by_island_round.csv").c_str(), "w");
  fprintf(fr, "var_orig,is_truth,null_rank_by_mean_pip,mean_island_pip,island,round,pip_round,pip_island\n");
  for (int j : track) {
    int rank = -1; for (int i = 0; i < 20; ++i) if (nulls[i] == j) rank = i + 1;
    for (int r = 0; r < R; ++r) for (int h = 0; h < Hm[r]; ++h)
      fprintf(fr, "%d,%d,%d,%.9g,%d,%d,%.9g,%.9g\n", D.orig[j], (int)s0.count(j), rank, mean[j], r + 1, h + 1, rbr[r][(size_t)h * p + j] / N[r], pip[r][j]);
  }
  fclose(fr);
  FILE* fj = fopen((out + "/islands_inputs.json").c_str(), "w");
  fprintf(fj, "{\"data_bin_hash\":\"%s\",\"rundir\":\"%s\",\"islands\":%d}\n", dh.c_str(), argv[2], R); fclose(fj);
  return 0;
}
