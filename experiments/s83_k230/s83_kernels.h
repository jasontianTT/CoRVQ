#pragma once
#include <cstddef>
#include <cstdint>
#include <cmath>
#include <cstring>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using S81Kernel = void(*)(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c0_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c0_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c0_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c0_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c1_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c1_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c1_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c1_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c1_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c2_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c2_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c2_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c2_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c2_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c3_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c3_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c3_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c3_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c4_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c4_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c4_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c4_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c5_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c5_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c5_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c5_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c5_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c6_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c6_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c6_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c6_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c7_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c7_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c7_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c7_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c8_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c8_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c8_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c8_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c9_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c9_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c9_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c9_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c10_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c10_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c10_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c10_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c11_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c11_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c11_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c11_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c12_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c12_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c12_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c12_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c13_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c13_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c13_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c13_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c14_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c14_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c14_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c14_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c15_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c15_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c15_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c15_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c16_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c16_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c16_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c16_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c17_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c17_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c17_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c17_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c18_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c18_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c18_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c18_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c19_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c19_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c19_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c19_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c20_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c20_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c20_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c20_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c21_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c21_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c21_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c21_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c22_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c22_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c22_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c22_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c23_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c23_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c23_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c23_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c24_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c24_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c24_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c24_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c25_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c25_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c25_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c25_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c26_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c26_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c26_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c26_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c27_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c27_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c27_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c27_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c27_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c28_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c28_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c28_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c28_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c29_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c29_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c29_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c29_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c29_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c30_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c30_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c30_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c30_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c31_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c31_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c31_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c31_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c32_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c32_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c32_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c32_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c32_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c33_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c33_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c33_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c33_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c34_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c34_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c34_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c34_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c34_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c35_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c35_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c35_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c35_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c36_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c36_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c36_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c36_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c36_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c37_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c37_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c37_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c37_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c38_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c38_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c38_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c38_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c38_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c39_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c39_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c39_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c39_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c39_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c40_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c40_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c40_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c40_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c41_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c41_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c41_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c41_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c42_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c42_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c42_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c42_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c42_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c43_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c43_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c43_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c43_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c44_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c44_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c44_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c44_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c44_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c45_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c45_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c45_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c45_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c45_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c46_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c46_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c46_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c46_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c47_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c47_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c47_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c47_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c47_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c48_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c48_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c48_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c48_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c48_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c49_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c49_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c49_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c49_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c49_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c50_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c50_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c50_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c50_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c50_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c51_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c51_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c51_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c51_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c51_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c52_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c52_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c52_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c52_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c52_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c53_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c53_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c53_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c53_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c53_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c54_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c54_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c54_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c54_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c54_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c55_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c55_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c55_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c55_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c55_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c56_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c56_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c56_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c56_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c56_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c57_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c57_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c57_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c57_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c57_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c58_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c58_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c58_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c58_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c58_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c59_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c59_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c59_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c59_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c59_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c60_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c60_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c60_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c60_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c60_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c61_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c61_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c61_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c61_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c62_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c62_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c62_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c62_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c63_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c63_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c63_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c63_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c64_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c64_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c64_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c64_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c65_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c65_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c65_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c65_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c65_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c66_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c66_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c66_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c66_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c67_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c67_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c67_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c67_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c68_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c68_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c68_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c68_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c69_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c69_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c69_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c69_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c70_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c70_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c70_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c70_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c71_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c71_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c71_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c71_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c72_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c72_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c72_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c72_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c72_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c73_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c73_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c73_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c73_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c74_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c74_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c74_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c74_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c74_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c75_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c75_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c75_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c75_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c76_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c76_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c76_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c76_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c77_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c77_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c77_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c77_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c78_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c78_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c78_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c78_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c79_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c79_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c79_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c79_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c79_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c80_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c80_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c80_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c80_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c80_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c81_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c81_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c81_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c81_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c82_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c82_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c82_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c82_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c82_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c83_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c83_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c83_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c83_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c84_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c84_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c84_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c84_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c85_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c85_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c85_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c85_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c86_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c86_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c86_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c86_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c86_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c87_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c87_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c87_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c87_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c88_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c88_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c88_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c88_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c88_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c89_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c89_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c89_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c89_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c90_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c90_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c90_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c90_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c90_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c91_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c91_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c91_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c91_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c91_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c92_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c92_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c92_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c92_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c92_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c93_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c93_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c93_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c93_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c93_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c94_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c94_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c94_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c94_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c95_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c95_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c95_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c95_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c96_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c96_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c96_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c96_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c97_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c97_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c97_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c97_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c97_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c98_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c98_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c98_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c98_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c98_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c99_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c99_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c99_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c99_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c100_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c100_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c100_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c100_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c101_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c101_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c101_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c101_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c101_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c102_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c102_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c102_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c102_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c102_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c103_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c103_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c103_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c103_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c104_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c104_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c104_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c104_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c104_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c105_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c105_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c105_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c105_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c106_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c106_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c106_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c106_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c107_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c107_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c107_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c107_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c107_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c108_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c108_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c108_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c108_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c109_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c109_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c109_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c109_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c109_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c110_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c110_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c110_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c110_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c111_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c111_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c111_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c111_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c112_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c112_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c112_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c112_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c113_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c113_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c113_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c113_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c113_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c114_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c114_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c114_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c114_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c114_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c115_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c115_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c115_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c115_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c116_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c116_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c116_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c116_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c116_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c117_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c117_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c117_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c117_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c118_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c118_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c118_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c118_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c119_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c119_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c119_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c119_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c120_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c120_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c120_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c120_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c120_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c121_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c121_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c121_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c121_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c121_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c122_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c122_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c122_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c122_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c123_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c123_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c123_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c123_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c124_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c124_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c124_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c124_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c125_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c125_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c125_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c125_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c126_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c126_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c126_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c126_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c127_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c127_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c127_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c127_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c128_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c128_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c128_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c128_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c128_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c129_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c129_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c129_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c129_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c130_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c130_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c130_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c130_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c130_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c131_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c131_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c131_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c131_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c132_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c132_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c132_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c132_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c132_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c133_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c133_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c133_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c133_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c133_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c134_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c134_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c134_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c134_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c134_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c135_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c135_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c135_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c135_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c136_v1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c136_v2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c136_u1(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c136_u2(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
extern "C" void s81_c136_u4(float* const*, size_t, const float*, const unsigned*, size_t, size_t);
static constexpr int S81NumClasses = 137;
static unsigned S81CertLmul(int cls) { static const unsigned v[] = {2,4,4,2,2,4,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,4,2,4,2,2,4,2,4,2,4,2,4,4,2,2,4,2,4,4,2,4,4,4,4,4,4,4,4,4,4,4,4,4,4,2,2,2,2,4,2,2,2,2,2,2,4,2,4,2,2,2,2,4,4,2,4,2,2,2,4,2,4,2,4,4,4,4,2,2,2,4,4,2,2,4,4,2,4,2,2,4,2,4,2,2,2,4,4,2,4,2,2,2,4,4,2,2,2,2,2,2,4,2,4,2,4,4,4,2,4}; return v[cls]; }
static S81Kernel S81Get(int cls, unsigned slot) { if (cls < 0 || cls >= S81NumClasses || slot >= 5) throw std::runtime_error("s81 bounds"); static const S81Kernel f[][5] = {
{s81_c0_v1, s81_c0_v2, s81_c0_u1, s81_c0_u2, nullptr},
{s81_c1_v1, s81_c1_v2, s81_c1_u1, s81_c1_u2, s81_c1_u4},
{s81_c2_v1, s81_c2_v2, s81_c2_u1, s81_c2_u2, s81_c2_u4},
{s81_c3_v1, s81_c3_v2, s81_c3_u1, s81_c3_u2, nullptr},
{s81_c4_v1, s81_c4_v2, s81_c4_u1, s81_c4_u2, nullptr},
{s81_c5_v1, s81_c5_v2, s81_c5_u1, s81_c5_u2, s81_c5_u4},
{s81_c6_v1, s81_c6_v2, s81_c6_u1, s81_c6_u2, nullptr},
{s81_c7_v1, s81_c7_v2, s81_c7_u1, s81_c7_u2, nullptr},
{s81_c8_v1, s81_c8_v2, s81_c8_u1, s81_c8_u2, nullptr},
{s81_c9_v1, s81_c9_v2, s81_c9_u1, s81_c9_u2, nullptr},
{s81_c10_v1, s81_c10_v2, s81_c10_u1, s81_c10_u2, nullptr},
{s81_c11_v1, s81_c11_v2, s81_c11_u1, s81_c11_u2, nullptr},
{s81_c12_v1, s81_c12_v2, s81_c12_u1, s81_c12_u2, nullptr},
{s81_c13_v1, s81_c13_v2, s81_c13_u1, s81_c13_u2, nullptr},
{s81_c14_v1, s81_c14_v2, s81_c14_u1, s81_c14_u2, nullptr},
{s81_c15_v1, s81_c15_v2, s81_c15_u1, s81_c15_u2, nullptr},
{s81_c16_v1, s81_c16_v2, s81_c16_u1, s81_c16_u2, nullptr},
{s81_c17_v1, s81_c17_v2, s81_c17_u1, s81_c17_u2, nullptr},
{s81_c18_v1, s81_c18_v2, s81_c18_u1, s81_c18_u2, nullptr},
{s81_c19_v1, s81_c19_v2, s81_c19_u1, s81_c19_u2, nullptr},
{s81_c20_v1, s81_c20_v2, s81_c20_u1, s81_c20_u2, nullptr},
{s81_c21_v1, s81_c21_v2, s81_c21_u1, s81_c21_u2, nullptr},
{s81_c22_v1, s81_c22_v2, s81_c22_u1, s81_c22_u2, nullptr},
{s81_c23_v1, s81_c23_v2, s81_c23_u1, s81_c23_u2, nullptr},
{s81_c24_v1, s81_c24_v2, s81_c24_u1, s81_c24_u2, nullptr},
{s81_c25_v1, s81_c25_v2, s81_c25_u1, s81_c25_u2, nullptr},
{s81_c26_v1, s81_c26_v2, s81_c26_u1, s81_c26_u2, nullptr},
{s81_c27_v1, s81_c27_v2, s81_c27_u1, s81_c27_u2, s81_c27_u4},
{s81_c28_v1, s81_c28_v2, s81_c28_u1, s81_c28_u2, nullptr},
{s81_c29_v1, s81_c29_v2, s81_c29_u1, s81_c29_u2, s81_c29_u4},
{s81_c30_v1, s81_c30_v2, s81_c30_u1, s81_c30_u2, nullptr},
{s81_c31_v1, s81_c31_v2, s81_c31_u1, s81_c31_u2, nullptr},
{s81_c32_v1, s81_c32_v2, s81_c32_u1, s81_c32_u2, s81_c32_u4},
{s81_c33_v1, s81_c33_v2, s81_c33_u1, s81_c33_u2, nullptr},
{s81_c34_v1, s81_c34_v2, s81_c34_u1, s81_c34_u2, s81_c34_u4},
{s81_c35_v1, s81_c35_v2, s81_c35_u1, s81_c35_u2, nullptr},
{s81_c36_v1, s81_c36_v2, s81_c36_u1, s81_c36_u2, s81_c36_u4},
{s81_c37_v1, s81_c37_v2, s81_c37_u1, s81_c37_u2, nullptr},
{s81_c38_v1, s81_c38_v2, s81_c38_u1, s81_c38_u2, s81_c38_u4},
{s81_c39_v1, s81_c39_v2, s81_c39_u1, s81_c39_u2, s81_c39_u4},
{s81_c40_v1, s81_c40_v2, s81_c40_u1, s81_c40_u2, nullptr},
{s81_c41_v1, s81_c41_v2, s81_c41_u1, s81_c41_u2, nullptr},
{s81_c42_v1, s81_c42_v2, s81_c42_u1, s81_c42_u2, s81_c42_u4},
{s81_c43_v1, s81_c43_v2, s81_c43_u1, s81_c43_u2, nullptr},
{s81_c44_v1, s81_c44_v2, s81_c44_u1, s81_c44_u2, s81_c44_u4},
{s81_c45_v1, s81_c45_v2, s81_c45_u1, s81_c45_u2, s81_c45_u4},
{s81_c46_v1, s81_c46_v2, s81_c46_u1, s81_c46_u2, nullptr},
{s81_c47_v1, s81_c47_v2, s81_c47_u1, s81_c47_u2, s81_c47_u4},
{s81_c48_v1, s81_c48_v2, s81_c48_u1, s81_c48_u2, s81_c48_u4},
{s81_c49_v1, s81_c49_v2, s81_c49_u1, s81_c49_u2, s81_c49_u4},
{s81_c50_v1, s81_c50_v2, s81_c50_u1, s81_c50_u2, s81_c50_u4},
{s81_c51_v1, s81_c51_v2, s81_c51_u1, s81_c51_u2, s81_c51_u4},
{s81_c52_v1, s81_c52_v2, s81_c52_u1, s81_c52_u2, s81_c52_u4},
{s81_c53_v1, s81_c53_v2, s81_c53_u1, s81_c53_u2, s81_c53_u4},
{s81_c54_v1, s81_c54_v2, s81_c54_u1, s81_c54_u2, s81_c54_u4},
{s81_c55_v1, s81_c55_v2, s81_c55_u1, s81_c55_u2, s81_c55_u4},
{s81_c56_v1, s81_c56_v2, s81_c56_u1, s81_c56_u2, s81_c56_u4},
{s81_c57_v1, s81_c57_v2, s81_c57_u1, s81_c57_u2, s81_c57_u4},
{s81_c58_v1, s81_c58_v2, s81_c58_u1, s81_c58_u2, s81_c58_u4},
{s81_c59_v1, s81_c59_v2, s81_c59_u1, s81_c59_u2, s81_c59_u4},
{s81_c60_v1, s81_c60_v2, s81_c60_u1, s81_c60_u2, s81_c60_u4},
{s81_c61_v1, s81_c61_v2, s81_c61_u1, s81_c61_u2, nullptr},
{s81_c62_v1, s81_c62_v2, s81_c62_u1, s81_c62_u2, nullptr},
{s81_c63_v1, s81_c63_v2, s81_c63_u1, s81_c63_u2, nullptr},
{s81_c64_v1, s81_c64_v2, s81_c64_u1, s81_c64_u2, nullptr},
{s81_c65_v1, s81_c65_v2, s81_c65_u1, s81_c65_u2, s81_c65_u4},
{s81_c66_v1, s81_c66_v2, s81_c66_u1, s81_c66_u2, nullptr},
{s81_c67_v1, s81_c67_v2, s81_c67_u1, s81_c67_u2, nullptr},
{s81_c68_v1, s81_c68_v2, s81_c68_u1, s81_c68_u2, nullptr},
{s81_c69_v1, s81_c69_v2, s81_c69_u1, s81_c69_u2, nullptr},
{s81_c70_v1, s81_c70_v2, s81_c70_u1, s81_c70_u2, nullptr},
{s81_c71_v1, s81_c71_v2, s81_c71_u1, s81_c71_u2, nullptr},
{s81_c72_v1, s81_c72_v2, s81_c72_u1, s81_c72_u2, s81_c72_u4},
{s81_c73_v1, s81_c73_v2, s81_c73_u1, s81_c73_u2, nullptr},
{s81_c74_v1, s81_c74_v2, s81_c74_u1, s81_c74_u2, s81_c74_u4},
{s81_c75_v1, s81_c75_v2, s81_c75_u1, s81_c75_u2, nullptr},
{s81_c76_v1, s81_c76_v2, s81_c76_u1, s81_c76_u2, nullptr},
{s81_c77_v1, s81_c77_v2, s81_c77_u1, s81_c77_u2, nullptr},
{s81_c78_v1, s81_c78_v2, s81_c78_u1, s81_c78_u2, nullptr},
{s81_c79_v1, s81_c79_v2, s81_c79_u1, s81_c79_u2, s81_c79_u4},
{s81_c80_v1, s81_c80_v2, s81_c80_u1, s81_c80_u2, s81_c80_u4},
{s81_c81_v1, s81_c81_v2, s81_c81_u1, s81_c81_u2, nullptr},
{s81_c82_v1, s81_c82_v2, s81_c82_u1, s81_c82_u2, s81_c82_u4},
{s81_c83_v1, s81_c83_v2, s81_c83_u1, s81_c83_u2, nullptr},
{s81_c84_v1, s81_c84_v2, s81_c84_u1, s81_c84_u2, nullptr},
{s81_c85_v1, s81_c85_v2, s81_c85_u1, s81_c85_u2, nullptr},
{s81_c86_v1, s81_c86_v2, s81_c86_u1, s81_c86_u2, s81_c86_u4},
{s81_c87_v1, s81_c87_v2, s81_c87_u1, s81_c87_u2, nullptr},
{s81_c88_v1, s81_c88_v2, s81_c88_u1, s81_c88_u2, s81_c88_u4},
{s81_c89_v1, s81_c89_v2, s81_c89_u1, s81_c89_u2, nullptr},
{s81_c90_v1, s81_c90_v2, s81_c90_u1, s81_c90_u2, s81_c90_u4},
{s81_c91_v1, s81_c91_v2, s81_c91_u1, s81_c91_u2, s81_c91_u4},
{s81_c92_v1, s81_c92_v2, s81_c92_u1, s81_c92_u2, s81_c92_u4},
{s81_c93_v1, s81_c93_v2, s81_c93_u1, s81_c93_u2, s81_c93_u4},
{s81_c94_v1, s81_c94_v2, s81_c94_u1, s81_c94_u2, nullptr},
{s81_c95_v1, s81_c95_v2, s81_c95_u1, s81_c95_u2, nullptr},
{s81_c96_v1, s81_c96_v2, s81_c96_u1, s81_c96_u2, nullptr},
{s81_c97_v1, s81_c97_v2, s81_c97_u1, s81_c97_u2, s81_c97_u4},
{s81_c98_v1, s81_c98_v2, s81_c98_u1, s81_c98_u2, s81_c98_u4},
{s81_c99_v1, s81_c99_v2, s81_c99_u1, s81_c99_u2, nullptr},
{s81_c100_v1, s81_c100_v2, s81_c100_u1, s81_c100_u2, nullptr},
{s81_c101_v1, s81_c101_v2, s81_c101_u1, s81_c101_u2, s81_c101_u4},
{s81_c102_v1, s81_c102_v2, s81_c102_u1, s81_c102_u2, s81_c102_u4},
{s81_c103_v1, s81_c103_v2, s81_c103_u1, s81_c103_u2, nullptr},
{s81_c104_v1, s81_c104_v2, s81_c104_u1, s81_c104_u2, s81_c104_u4},
{s81_c105_v1, s81_c105_v2, s81_c105_u1, s81_c105_u2, nullptr},
{s81_c106_v1, s81_c106_v2, s81_c106_u1, s81_c106_u2, nullptr},
{s81_c107_v1, s81_c107_v2, s81_c107_u1, s81_c107_u2, s81_c107_u4},
{s81_c108_v1, s81_c108_v2, s81_c108_u1, s81_c108_u2, nullptr},
{s81_c109_v1, s81_c109_v2, s81_c109_u1, s81_c109_u2, s81_c109_u4},
{s81_c110_v1, s81_c110_v2, s81_c110_u1, s81_c110_u2, nullptr},
{s81_c111_v1, s81_c111_v2, s81_c111_u1, s81_c111_u2, nullptr},
{s81_c112_v1, s81_c112_v2, s81_c112_u1, s81_c112_u2, nullptr},
{s81_c113_v1, s81_c113_v2, s81_c113_u1, s81_c113_u2, s81_c113_u4},
{s81_c114_v1, s81_c114_v2, s81_c114_u1, s81_c114_u2, s81_c114_u4},
{s81_c115_v1, s81_c115_v2, s81_c115_u1, s81_c115_u2, nullptr},
{s81_c116_v1, s81_c116_v2, s81_c116_u1, s81_c116_u2, s81_c116_u4},
{s81_c117_v1, s81_c117_v2, s81_c117_u1, s81_c117_u2, nullptr},
{s81_c118_v1, s81_c118_v2, s81_c118_u1, s81_c118_u2, nullptr},
{s81_c119_v1, s81_c119_v2, s81_c119_u1, s81_c119_u2, nullptr},
{s81_c120_v1, s81_c120_v2, s81_c120_u1, s81_c120_u2, s81_c120_u4},
{s81_c121_v1, s81_c121_v2, s81_c121_u1, s81_c121_u2, s81_c121_u4},
{s81_c122_v1, s81_c122_v2, s81_c122_u1, s81_c122_u2, nullptr},
{s81_c123_v1, s81_c123_v2, s81_c123_u1, s81_c123_u2, nullptr},
{s81_c124_v1, s81_c124_v2, s81_c124_u1, s81_c124_u2, nullptr},
{s81_c125_v1, s81_c125_v2, s81_c125_u1, s81_c125_u2, nullptr},
{s81_c126_v1, s81_c126_v2, s81_c126_u1, s81_c126_u2, nullptr},
{s81_c127_v1, s81_c127_v2, s81_c127_u1, s81_c127_u2, nullptr},
{s81_c128_v1, s81_c128_v2, s81_c128_u1, s81_c128_u2, s81_c128_u4},
{s81_c129_v1, s81_c129_v2, s81_c129_u1, s81_c129_u2, nullptr},
{s81_c130_v1, s81_c130_v2, s81_c130_u1, s81_c130_u2, s81_c130_u4},
{s81_c131_v1, s81_c131_v2, s81_c131_u1, s81_c131_u2, nullptr},
{s81_c132_v1, s81_c132_v2, s81_c132_u1, s81_c132_u2, s81_c132_u4},
{s81_c133_v1, s81_c133_v2, s81_c133_u1, s81_c133_u2, s81_c133_u4},
{s81_c134_v1, s81_c134_v2, s81_c134_u1, s81_c134_u2, s81_c134_u4},
{s81_c135_v1, s81_c135_v2, s81_c135_u1, s81_c135_u2, nullptr},
{s81_c136_v1, s81_c136_v2, s81_c136_u1, s81_c136_u2, s81_c136_u4},
}; S81Kernel fn = f[cls][slot]; if (!fn) throw std::runtime_error("s81 null"); return fn; }
static inline char S81FlagBits(uint32_t u) { uint32_t mag = u & 0x7fffffffU; if (mag == 0U) return '0'; if (u == 0x3f800000U) return '+'; if (u == 0xbf800000U) return '-'; return 'X'; }
static inline char S81Flag(float x) { uint32_t u; std::memcpy(&u, &x, 4); return S81FlagBits(u); }
static const char* S81ClassFlags(int cls) { static const char* flags[] = {
"XXXXXXXX00000000XXXXXXXX00000000XXXXXXXX00000000XXXXXXXX0000000000000000XXXXXXXX00000000XXXXXXXX00000000XXXXXXXX00000000XXXXXXXX",
"XXXX000000000000XXXX0000000000000000XXXX000000000000XXXX0000000000000000XXXX000000000000XXXX0000000000000000XXXX000000000000XXXX",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX",
"000000XXXX0000000000000000XX0000000000XXXX0000000000XX0000000000XX0000000000000000XX00000000XX0000000000000000XX00XX00000000XX00",
"XX00000000XX0000XX00000000XX00000000XX00000000XX0000XX00000000XX00XX0000XX00000000XX0000XX000000000000XX0000XX00000000XX0000XX00",
"XX00XX000000000000XX00XX00000000XX00XX000000000000XX00XX0000000000000000XX00XX000000000000XX00XX00000000XX00XX000000000000XX00XX",
"XX000000000000XX00XX000000000000XX000000000000XX000000000000XX0000000000XX0000000000XX0000XX0000000000XX000000000000XX0000XX0000",
"XX0000XX0000000000XXXX0000000000XX0000XX0000000000XXXX000000000000000000XX0000XX0000000000XXXX0000000000XX0000XX0000000000XXXX00",
"000000X0X00000000000X00000X0000000X000000000X000X0000000000000X0000000X0X00000000000X00000X0000000X000000000X000X0000000000000X0",
"X00000X0X00000X000X0X00000X0X00000X0X00000X0X000X00000X0X00000X0X00000X0X00000X000X0X00000X0X00000X0X00000X0X000X00000X0X00000X0",
"XX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX00XX00XX00XX0000XX00XX000X00XXXX00XX00X000XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXX000XX00XX00XX0000XX00XX00XX00XX",
"XX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX000X00XX00XX0000XX00XX000X00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX000000XX000X0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX000X00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX000000XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX00XX00XX00000000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX00XX00XX00XX0000XX00XX00XX00XXX000XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX000000XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX000000XX00000000XX00XX00XX00XXXX00XX000X000X0000XX00XX00XX00XX0X000000XX00000000XX00XX00XX00XXXX00XX00XX00X00000XX00XX00XX00XX",
"XX00XX000000XX0000XX00XX00XX00X0XX00X+00XX00XX0000XX00XX000000XX0000XX00XX00XX0000X000XX00XX00XXXX000X00XX00+X0000XX000X00XX00XX",
"XX00XX00XX00XX0000XX00XX00XX00XXXX000000XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX00XX000000XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX00000000XX00XX00XXXX00XX00XX00XX00000X00XX00XX00XX",
"XX00XX00XX00XX0000XX00XX00XX00XXXX00XX000X000X0000XX00XX00XX00XX00000X00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX00XX00XX00XX000000000000XX00XXXX00XX00XX00XX000000000000XX00XXXX00XX00XX00XX0000XX00XX00000000XX00XX00XX00XX0000XX00XX00000000",
"XX00XX000000000000XX00XX00XX00XXXX00XX000000000000XX00XX00X000XX00000000XX00XX0000XX00XX00XX00XX00000000XX00XX0000XX00XX00XX00XX",
"000000000000XXXX000000000000XXXX00000000XX0000000000000000XX00000000XX0000000000000000XX00000000XXXX000000000000XXXX000000000000",
"0000XXXX000000000000XXXX00000000XX0000000000000000XX000000000000000000000000XX0000000000000000XX00000000XXXX000000000000XXXX0000",
"XXXX000000000000XXXX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XXXX000000000000XXXX",
"XX000000XX000000000000XX000000XX0000XX000000XX0000XX000000XX0000XX000000XX000000000000XX000000XX0000XX000000XX0000XX000000XX0000",
"XX0000000X00000000XX000000XX00000000XX0000000X00000000XX000000XXXX0000000X00000000XX000000XX00000000XX0000000X00000000XX000000XX",
"XX0000XX00000000XX0000XX0000000000XXXX000000000000XXXX000000000000000000XX0000XX00000000XX0000XX0000000000XXXX000000000000XXXX00",
"XX0000000000XX0000XX0000000000XXXX0000000000XX0000XX0000000000XX0000XX00XX000000000000XX00XX00000000XX00XX000000000000XX00XX0000",
"XX0000000000000000XX0000000000000000000000000X0000000000000000XX000000000X0000000000000000XX00000000XX0000000000000000XX00000000",
"XX00000000000000000000XX00000000000000000000XX000000000000XX000000000000XX00000000000000000000XX0000XX000000000000XX000000000000",
"XX00000000000000000X0000000000000000000X000000000000XX000000000000000000XX0000000000000000XX000000000000000000XX000000000000XX00",
"00000000XXXX000000000000XXXX0000000000000000XXXX000000000000XXXXXXXX000000000000XXXX0000000000000000XXXX000000000000XXXX00000000",
"XX0000000000000000000000000000XX0000XX00000000000000000000XX000000000000XX000000000000XX00000000000000000000XX0000XX000000000000",
"XX00000000000000000000XX000000000000000000000X0000000000000X000000000000XX00000000000000000000XX0000XX000000000000XX000000000000",
"XX000000XX00000000XX000000XX00000000XX000000XX00000000XX000000XXXX000000XX00000000XX000000XX00000000XX000000XX00000000XX000000XX",
"XX0X000000000000XX0X0000000000000000XX0X000000000000XX0X0000000000000000XXXX000000000000XXXX0000000000000000XXXX000000000000XXXX",
"000000XX000000XX0000XX000000000000XX000000000000XX000000XX000000000000XX000000XX000000000000XX000000000000XX0000XX000000XX000000",
"00XX000000XX0000XX00000000000000000000XX000000000000XX000000XX0000XX000000XX000000000000XX00000000000000000000XX0000XX000000XX00",
"XX000000XX00000000XX0000000000000000XX0000000000000000XX000000XXXX000000XX0000000000000000XX0000000000000000XX00000000XX000000XX",
"0000XX000000XX00000000XX00000000XX0000000000000000XX000000XX00000000XX000000XX0000000000000000XX00000000XX00000000XX000000XX0000",
"+0000000000000000000000000+00000000000000000+000000000+00000000000000000+000000000+00000000000000000+0000000000000000000000000+0",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000X00000000000000000X00000000000000000XX",
"XX00XX00XX00XX0000XX00XX00X000XXXX00XX00XX00XX0000XX00XX00XX00XXXX00XX00XX00XX0000XX00XX00X000XXXX00XX00XX00XX0000XX00XX00XX00XX",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000+X0000000000000000XX",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000X00000000000000000XX",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000+00000000000000000XX",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000+X0000000000000000XX0000000000000000XX",
"XX0000000000000000XX0000000000000000+X0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000+X0000000000000000+X0000000000000000XX",
"XX0000000000000000XX0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000XX",
"XX0000000000000000XX0000000000000000+X0000000000000000XX0000000000000000XX0000000000000000+X0000000000000000+00000000000000000XX",
"+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X",
"+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+00000000000000000+X",
"+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+00000000000000000XX",
"+X0000000000000000+X0000000000000000+X0000000000000000+X0000000000000000+00000000000000000+X0000000000000000+X0000000000000000+X",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000+00000000000000000XX0000000000000000XX0000000000000000XX",
"XX0000000000000000XX0000000000000000XX0000000000000000XX0000000000000000X00000000000000000XX0000000000000000XX0000000000000000XX",
"00000000+000000000000000000000+00000+0000000000000+0000000000000+000000000000000000000+000000000000000000000+0000000000000+00000",
"00XX00XX00000000XX0000000000000000000000000000XX00000000XX00XX000000000000XX000000000000XX00XX0000XX00XX000000000000XX0000000000",
"XX00XX000000000000XX000000000000000000000000XX000000000000XX00XX00000000XX0000000000000000XX00XXXX00XX0000000000000000XX00000000",
"0000XX000000XX00000000XX000000XXXX000000XX00000000XX000000XX00000000XX000000XX00000000XX000000XXXX000000XX00000000XX000000XX0000",
"0000XX0000000000000000XX00000000XX0000000000000000XX000000000000000000000000XX0000000000000000XX00000000XX0000000000000000XX0000",
"XX0000000000XX0000XX000000000000XX0000000000XX0000000000000000XX00000000XX000000000000XX00XX00000000XX0000000000000000XX00XX0000",
"+00000000000000000000000000000+0000000000000+00000+000000000000000000000+0000000000000+0000000000000+000000000000000000000+00000",
"XXXX0000XXXX0000XXXX0000000000000000XXXX000000000000XXXX0000XXXXXXXX0000XXXX000000000000XXXX0000000000000000XXXX0000XXXX0000XXXX",
"00XX00XX00000000XX00XX000000000000XX00XX00000000XX00XX00000000000000000000XX00XX00000000XX00XX000000000000XX00XX00000000XX00XX00",
"XX00XX000000XX00000000XX00XX00XXXX00XX00XX00000000XX000000XX00XXXX00XX000000XX00000000XX00XX00XXXX00XX00XX00000000XX000000XX00XX",
"000000XX000000XX0000XX000000XX0000XX000000XX0000XX000000XX000000000000XX000000XX0000XX000000XX0000XX000000XX0000XX000000XX000000",
"XX000000XX0000000000000000XX0000000000000000XX00000000XX000000XXXX000000XX00000000XX0000000000000000XX0000000000000000XX000000XX",
"00XX000000XX0000XX000000XX000000000000XX000000XX0000XX000000XX0000XX000000XX0000XX000000XX000000000000XX000000XX0000XX000000XX00",
"XX0000000000000000XX0000000000000000XX0000000000000000XX00000000000000000000XX0000000000000000XX00000000XX0000000000000000XX0000",
"XXXX000000000000XXXX0000000000000000XXXX000000000000XXXX00000000000000000000XXXX000000000000XXXX00000000XXXX000000000000XXXX0000",
"0X00000000000X00000X00000000000X0000000X000X000000000X000X00000000000X000X0000000000000X000X0000000X00000000000X0X00000000000X00",
"0X000X0000000000000X000X00000000000X000X000000000X000X0000000000000000000X000X0000000000000X000X00000000000X000X000000000X000X00",
"X0X000000000X0X0X0X000000000X0X00000X0X0X0X000000000X0X0X0X000000000X0X0X0X000000000X0X0X0X00000X0X000000000X0X0X0X000000000X0X0",
"0X0000000000000X000X000000000X0000000X00000X00000000000X0X0000000000000X0X00000000000X00000X0000000X000000000X000X0000000000000X",
"0X0X0000000000000X0X00000000000000000X0X0000000000000X0X00000000000000000X0X0000000000000X0X00000000000000000X0X0000000000000X0X",
"000X0X00000000000X00000X00000000000X0X00000000000X00000X0000000000000000000X0X00000000000X00000X00000000000X0X00000000000X00000X",
"0X00000X00000000000X0X0000000000000X0X00000000000X00000X00000000000000000X00000X00000000000X0X0000000000000X0X00000000000X00000X",
"+00000000000000000+0000000000000000000+0000000000000+00000000000000000000000+00000000000000000+00000000000+0000000000000+0000000",
"0X0X0000000000000X0X00000000000000000X0X0000000000000X0X000000000000000000000X0X0000000000000X0X000000000X0X0000000000000X0X0000",
"+00000000000000000+0000000000000000000+0000000000000+0000000000000000000000000+0000000000000+00000000000+00000000000000000+00000",
"+00000000000000000+0000000000000000000+0000000000000+0000000000000000000+00000000000000000+0000000000000000000+0000000000000+000",
"X00000000000000000X0000000000000000000X0000000000000X0000000000000000000000000X0000000000000X00000000000X00000000000000000X00000",
"X00000000000000000X0000000000000000000X0000000000000X0000000000000000000X00000000000000000X0000000000000000000X0000000000000X000",
"0X00000X00000000000X0X00000000000X00000X00000000000X0X0000000000000000000X00000X00000000000X0X00000000000X00000X00000000000X0X00",
"00XX000000000000XX00000000000000000000XX000000000000XX000000000000000000000000XX000000000000XX000000000000XX000000000000XX000000",
"+00000000000000000+00000000000000000+00000000000000000+00000000000000000+00000000000000000+00000000000000000+00000000000000000+0",
"X00000000000000000X00000000000000000X00000000000000000X00000000000000000X00000000000000000X00000000000000000X00000000000000000X0",
"00XX000000000000XX00000000000000000000XX000000000000XX00000000000000000000XX000000000000XX00000000000000000000XX000000000000XX00",
"0000XX0000000000000000XX0000000000XX000000000000XX00000000000000000000000000XX0000000000000000XX0000000000XX000000000000XX000000",
"XX0X0000XX0X0000XXXX0000XXXX00000000XXXX0000XXXX00000XXX00000XXXXX0X0000XX0X0000XXXX0000XXXX00000000XXXX0000XXXX00000XXX00000XXX",
"XX000X00XX000X0000X000XX00X000XXXX00X000XX00X000000X00XX000X00XXXX000X00XX000X0000X000XX00X000XXXX00X000XX00X000000X00XX000X00XX",
"XX0000000000000000+00000000000000000XX0000000000000000+00000000000000000+00000000000000000XX0000000000000000+00000000000000000XX",
"XX0000000000000000+00000000000000000+00000000000000000XX0000000000000000XX0000000000000000+00000000000000000+00000000000000000XX",
"XX0XXXXX00000000XXXXX0XX00000000XXX0XXXX00000000XXXX0XXX0000000000000000XX0XXXXX00000000XXXXX0XX00000000XXX0XXXX00000000XXXX0XXX",
"XXXX00000XX00000XXXX0000X00X00000000X00X0000XXXX00000XX00000XXXXXXXX0000X00X0000XXXX00000XX0000000000XX00000XXXX0000X00X0000XXXX",
"XXXX000000000000XXXX0000000000000000X00X0000000000000XX00000000000000000X00X0000000000000XX00000000000000000XXXX000000000000XXXX",
"XX0000000000000000X00000000000000000XX0000000000000000X00000000000000000X00000000000000000XX0000000000000000X00000000000000000XX",
"XXXX0XXX00000000XXX0XXXX00000000XXXXX0XX00000000XX0XXXXX0000000000000000XXXX0XXX00000000XXX0XXXX00000000XXXXX0XX00000000XX0XXXXX",
"XX000000XX00000000X0000000X000000000X0000000X000000000XX000000XXXX000000XX00000000X0000000X000000000X0000000X000000000XX000000XX",
"XXXX0XX000000000XXXXX00X00000000XXXXX00X00000000XXXX0XX00000000000000000X00XXXXX000000000XX0XXXX000000000XX0XXXX00000000X00XXXXX",
"XX0X0000XXXX0000XXXX0000X0XX00000000XX0X0000XXXX0000XXXX0000X0XXXXX00000XXXX0000XXXX00000XXX00000000XXX00000XXXX0000XXXX00000XXX",
"XX0000000000000000XX0000000000000000+00000000000000000+00000000000000000+00000000000000000+00000000000000000XX0000000000000000XX",
"XXXX0XX000000000XXXXX00X00000000XXXXXXXX00000000XXXXXXXX0000000000000000XXXXXXXX00000000XXXXXXXX000000000XX0XXXX00000000X00XXXXX",
"XX0000000000000000XX0000000000000000X00000000000000000X00000000000000000X00000000000000000X00000000000000000XX0000000000000000XX",
"XXXX00000XXX0000XXX00000XXXX00000000XXXX00000XXX0000XXX00000XXXXXXXX0000X0XX0000XX0X0000XXXX00000000XXXX0000X0XX0000XX0X0000XXXX",
"XXXXXXXX00000000XXXXXXXX00000000XXXXX00X00000000XXXX0XX00000000000000000X00XXXXX000000000XX0XXXX00000000XXXXXXXX00000000XXXXXXXX",
"XXXXXXXX00000000XXXXXXXX00000000X00XX00X000000000XX00XX00000000000000000X00XX00X000000000XX00XX000000000XXXXXXXX00000000XXXXXXXX",
"XXXX000000000000XXXX0000000000000000X0X0000000000000X0X00000000000000000X0X0000000000000X0X00000000000000000XXXX000000000000XXXX",
"XX0X000000000000XXXX0000000000000000XXXX0000000000000XXX0000000000000000XX0X000000000000XXXX0000000000000000XXXX0000000000000XXX",
"XX000X00XX00X00000X000XX000X00XXXX00X000XX000X00000X00XX00X000XXXX00X000XX000X00000X00XX00X000XXXX000X00XX00X00000X000XX000X00XX",
"XXXX000000000000XXX00000000000000000X0XX000000000000XXXX0000000000000000XXXX000000000000XXX00000000000000000X0XX000000000000XXXX",
"XX00XX000X00X00000X0000X00XX00XXXX00XX00X0000X00000X00X000XX00XXXX00XX00X0000X00000X00X000XX00XXXX00XX000X00X00000X0000X00XX00XX",
"XXXX0000XXXX0000XXXX0000XXXX00000000XXXX0000XXXX0000XXXX0000XXXXXXXX0000XXXX0000XXXX0000XXXX00000000XXXX0000XXXX0000XXXX0000XXXX",
"XXXX0000XXXX0000XXXX0000XXXX00000000X00X0000X00X00000XX000000XX0X00X0000X00X00000XX000000XX000000000XXXX0000XXXX0000XXXX0000XXXX",
"XX00XX000000000000X000X000000000XX00XX000000000000X000X00000000000000000X000X0000000000000XX00XX00000000X000X0000000000000XX00XX",
"XX00XX000000000000X0000X00000000XX00XX0000000000000X00X00000000000000000X0000X000000000000XX00XX000000000X00X0000000000000XX00XX",
"XXXX0000XXXX0000XXXX0000XXXX00000000X0X00000X0X00000X0X00000X0X0X0X00000X0X00000X0X00000X0X000000000XXXX0000XXXX0000XXXX0000XXXX",
"XX0X0000XXX00000XXXX0000XXXX00000000XXXX0000XXXX00000XXX0000X0XXXXX00000XX0X0000XXXX0000XXXX00000000XXXX0000XXXX0000X0XX00000XXX",
"XXXX0000XXXX0000XXX00000XX0X00000000X0XX00000XXX0000XXXX0000XXXXXXXX0000XXXX0000XX0X0000XXX0000000000XXX0000X0XX0000XXXX0000XXXX",
"XX0XXXX000000000XXX0XX0X00000000XXX0XX0X00000000XX0XXXX00000000000000000X0XX0XXX000000000XXXX0XX000000000XXXX0XX00000000X0XX0XXX",
"XXXX0X0X00000000XXXX0X0X00000000XXXXXXXX00000000XXXXXXXX0000000000000000XXXXXXXX00000000XXXXXXXX000000000X0XXXXX000000000X0XXXXX",
"XX0XXXX000000000XXXXXXXX00000000XXX0XX0X00000000XXXXXXXX0000000000000000XXXXXXXX000000000XXXX0XX00000000XXXXXXXX00000000X0XX0XXX",
"XX000X000000000000XX000X00000000XX00XX000000000000XX00XX0000000000000000XX00XX000000000000XX00XX000000000X00XX0000000000000X00XX",
"XXXXXXXX00000000XXX0XX0X00000000XXXXXXXX00000000XX0XXXX00000000000000000X0XX0XXX00000000XXXXXXXX000000000XXXX0XX00000000XXXXXXXX",
"XX00XX000000000000XX00XX00000000XX00X0000000000000XX00X00000000000000000X000XX000000000000X000XX00000000XX00XX000000000000XX00XX",
"XXXX0000XXXX0000X0X000000X0X00000000X0X000000X0X0000XXXX0000XXXXXXXX0000XXXX00000X0X0000X0X0000000000X0X0000X0X00000XXXX0000XXXX",
"XX000000XX00000000X00000000X00000000X00000000X00000000XX000000XXXX000000XX000000000X000000X0000000000X000000X000000000XX000000XX",
"XXXX000000000000XXX00000000000000000XXXX000000000000XXX00000000000000000X0XX000000000000XXXX0000000000000000X0XX000000000000XXXX",
"XX0000000000000000X00000000000000000X00000000000000000XX0000000000000000XX0000000000000000X00000000000000000X00000000000000000XX",
"XX0X0000XXX00000XXX00000XX0X00000000X0XX00000XXX00000XXX0000X0XXXXX00000XX0X0000XX0X0000XXX0000000000XXX0000X0XX0000X0XX00000XXX",
"XX000X000000000000X000XX00000000XX00X00000000000000X00XX0000000000000000XX000X000000000000X000XX00000000XX00X00000000000000X00XX",
}; return flags[cls]; }
static void S81Validate(int cls, const std::vector<float>& m) { if (cls < 0) return; if (cls >= S81NumClasses || m.size() != std::strlen(S81ClassFlags(cls))) throw std::runtime_error("s81 flag size"); const char* fl = S81ClassFlags(cls); for (size_t j = 0; j < m.size(); ++j) if (!std::isfinite(m[j]) || S81Flag(m[j]) != fl[j]) throw std::runtime_error("s81 flag mismatch"); }

static int S83ClassifyOnline(const std::vector<unsigned>& q, const std::vector<float>& m) {
  static const std::unordered_map<std::string, int> kMap = []() {
    std::unordered_map<std::string, int> mp;
    for (int i = 0; i < S81NumClasses; ++i) mp.emplace(S81ClassFlags(i), i);
    return mp;
  }();
  const unsigned h = unsigned(q.size());
  if (h != 3 && h != 4) return -1;
  const unsigned d = 1u << h;
  uint32_t adj[16] = {};
  for (unsigned r = 0; r < d; ++r) {
    adj[r] |= (1u << r);
    for (unsigned c = 0; c < d; ++c) {
      uint32_t ur, ui;
      std::memcpy(&ur, &m[2 * (r * d + c)], 4);
      std::memcpy(&ui, &m[2 * (r * d + c) + 1], 4);
      if ((ur & 0x7fffffffU) != 0U || (ui & 0x7fffffffU) != 0U) {
        adj[r] |= (1u << c);
        adj[c] |= (1u << r);
      }
    }
  }
  uint32_t seen = 0;
  unsigned num_comp = 0, max_k = 0;
  for (unsigned s = 0; s < d; ++s) {
    if (seen & (1u << s)) continue;
    ++num_comp;
    uint32_t comp = 0, frontier = (1u << s);
    while (frontier) {
      unsigned u = __builtin_ctz(frontier);
      frontier &= frontier - 1;
      if (comp & (1u << u)) continue;
      comp |= (1u << u);
      frontier |= adj[u] & ~comp;
    }
    seen |= comp;
    unsigned k = __builtin_popcount(comp);
    if (k > max_k) max_k = k;
  }
  if (num_comp <= 1) return -1;
  unsigned max_lmul = 0;
  for (unsigned lm : {1u, 2u, 4u}) {
    if ((2 * max_k + 3) * lm <= 32 && 2 * lm <= 8) max_lmul = lm;
  }
  bool eligible = (h == 3) || (h == 4 && max_lmul > 1);
  if (!eligible) return -1;
  std::string key(m.size(), '0');
  for (size_t j = 0; j < m.size(); ++j) key[j] = S81Flag(m[j]);
  auto it = kMap.find(key);
  return (it == kMap.end()) ? -1 : it->second;
}
