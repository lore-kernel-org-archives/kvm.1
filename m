Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571830;
	b=1qjuNrgqetxPbsVLXGhnmq7DeFERFDATFHUH0L44y3ZDMRfG+hku5y/Xcdevg+huTx8j
	 Tm2GDk4tiU3rQipYFVNE5E3yqqv/0KXIZhazwoM4aU9iuAMu+sezHSt3JDaX5Keqaln5w
	 COXjvrTrgf+T1Wq7oxMx0wYO0/ZD3t5poXFYkdP2328f/RmXEymXpOZIzZN35WfwhBDn1
	 orf5hQdQgAwg1zd2qKlnZ6vx5Oc9I77ZG+qMfI1hQeVl/2yGdv4HL9JQUx+G5NsBiS8/c
	 7Bf4IQ6BsO4ZMlaNGifIPCIbpMAQfG3ClEDAbXPfs4ho+nRAyF68+Gi3zXs8X7rNHEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A8W6ugUca1xlnT7mjzu/nWsuES0ON5c9LKpF5iMbSV4=;
	b=lkhkLbY+dvo6FhBlemMTZ2KH3KZFBNj6E7waoBZ7sEF/H+vCX3NQQIj/VnGrI2MBV3er
	 RsAw5FM/I5cskToC8HqOVbWejwgQLwjQHSUJwPjKFPivStkOJO82D53hMyQMS2J01CFz4
	 rOqIyz+EpW7Ck7R/KSZdFnwk3q4OkMJb/Gg8kjvfxttiofRfV3BM1uqADOFOjuVzch3NZ
	 snmjxiJRjDCUlbJft6eeHXy5VMb6i9Et2A/6jkAdAp4jkw/ph17e0ob/PEe0dsIJpWbIz
	 B9HCrTOfEyLbJuEBjNSkfdtrrZfcTbMTXxFHRd90Akohdxgus2nyYeI1SZgM+dje8TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEOjCif6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AB960A6F43;
	Tue, 29 Dec 2026 19:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEOjCif6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D5D1F000DA;
	Tue, 29 Dec 2026 19:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571830;
	bh=A8W6ugUca1xlnT7mjzu/nWsuES0ON5c9LKpF5iMbSV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JEOjCif6XCzntDYUlSkOVyTlthNJXAG707e+OiKx7/S1BRIH1qS1vvHmuIU30EFYw
	 8/R4GtfsdY7M7C3i4ldNc4SiH7GKd43TiJhCceKsTmOEVrXF+FYwBXDErU2pi19SE/
	 ThqwwDzlaYmsAzZM1+9Lp2Eq6HXOE8sWf5F/Y3e+hnNkcu+tcIdh4Sz+Vpo5bRcJrS
	 oY5D+iixPE7xaHil/71ov/Yss6RayrWiyrHP1l8adOaItnakqyONWZcsrsTUUSG+N3
	 vSOH5TaUA+isCpmAetuYkpmNI84DlFVqmWkwe9+WejY6+qi9yn/QC9PIDqpap0ZJfL
	 Tyx0dUbMeHoSw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 13/28] KVM: selftests: Add a test for counting instructions retired across VM-Exits
Date: Tue, 29 Dec 2026 19:16:29 +0000
Message-ID: <20261229191644.694646-14-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229191644.694646-1-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a test to verify that instructions and branches retired are counted
accurately if the guest exits while counting.  Hardware doesn't count
instructions that are emulated by KVM, so KVM has to add them to the
hardware count, without losing or double counting any.

Count a loop of NOPs as a baseline, then of instructions that are
handled at different levels: CPUID (in KVM), INVD (in KVM, possibly in
the fastpath), and OUT (in userspace).  Run on both Intel and AMD, and
use a fixed counter in addition to GP counters if supported.

AMD CPUs count VMRUN as an instruction and a branch in the guest, so the
expected count depends on the number of VM-Entries, which isn't
predictable, e.g. due to host IRQs.  Use the number of extra branches to
figure out the number of VM-Entries, as the number of branches in the
loop is known.

Only check for a minimum count on CPUs that may overcount.

Store nr_gp_counters_prop in pmu_info rather than a cached counter count
so kvm_init_pmu() does not have to open /dev/kvm from the library
constructor to query kvm_cpu_property(), and because tests also need the
property itself for guest this_cpu_property() and
vcpu_set_cpuid_property().

Note, on AMD leaf 0x80000022 only exists with PerfMonV2.  Supporting
pre-PerfMonV2 CPUs in kvm_pmu_nr_gp_counters() would add complexity that
isn't needed by current tests (as they also require PERF_GLOBAL_CTRL),
so simply assert that the property is present.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/pmu.h |  40 ++++
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c |  19 ++
 .../testing/selftests/kvm/lib/x86/pmu_intel.c |  23 +++
 .../selftests/kvm/x86/pmu_exits_test.c        | 192 ++++++++++++++++++
 5 files changed, 275 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_exits_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 8f5566b9dae9d..82c636818ffe9 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -120,6 +120,7 @@ TEST_GEN_PROGS_x86 += x86/nested_x2apic_test
 TEST_GEN_PROGS_x86 += x86/pic_lvt0_extint_test
 TEST_GEN_PROGS_x86 += x86/platform_info_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
+TEST_GEN_PROGS_x86 += x86/pmu_exits_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
 TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
 TEST_GEN_PROGS_x86 += x86/save_restore_pf_stress_test
diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index c9da0702d7ca0..2e283c6e30391 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -121,15 +121,23 @@ enum pmu_errata {
 };
 
 struct x86_pmu_info {
+	u32 PERF_GLOBAL_CTRL;
 	u64 INSTRUCTIONS_RETIRED;
 	u64 BRANCHES_RETIRED;
 
+	bool counts_vmentry_in_guest;
+
+	struct kvm_x86_cpu_property nr_gp_counters_prop;
+
 	/* Guest-only callbacks querying the guest's CPUID and MSRs. */
 	u32 (*guest_gp_pmc_msr)(u8 idx);
 	u32 (*guest_eventsel_msr)(u8 idx);
 
 	/* Host-only callbacks; never call from guest. */
 	void (*init)(void);
+	bool (*kvm_has_global_ctrl)(void);
+	bool (*kvm_has_insns_retired)(void);
+	bool (*kvm_has_branches_retired)(void);
 };
 
 extern u64 pmu_errata_mask;
@@ -169,4 +177,36 @@ static inline u32 guest_eventsel_msr(u32 pmc)
 	return pmu_info.guest_eventsel_msr(pmc);
 }
 
+static inline u32 pmu_global_ctrl_msr(void)
+{
+	return pmu_info.PERF_GLOBAL_CTRL;
+}
+
+/*
+ * On AMD, leaf 0x80000022 only exists with PerfMonV2.  Pre-PerfMonV2 CPUs
+ * aren't supported here as no current tests need it (they also require
+ * PERF_GLOBAL_CTRL), so assert that the property is present.
+ */
+static inline u8 kvm_pmu_nr_gp_counters(void)
+{
+	TEST_ASSERT(kvm_cpu_has_p(pmu_info.nr_gp_counters_prop),
+		    "GP counter count CPUID property unavailable");
+	return kvm_cpu_property(pmu_info.nr_gp_counters_prop);
+}
+
+static inline bool kvm_pmu_has_global_ctrl(void)
+{
+	return pmu_info.kvm_has_global_ctrl();
+}
+
+static inline bool kvm_pmu_has_insns_retired(void)
+{
+	return pmu_info.kvm_has_insns_retired();
+}
+
+static inline bool kvm_pmu_has_branches_retired(void)
+{
+	return pmu_info.kvm_has_branches_retired();
+}
+
 #endif /* SELFTEST_KVM_PMU_H */
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index bb4beca96f3a7..352a772d63fbc 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -33,6 +33,17 @@ static u32 amd_guest_eventsel_msr(u8 idx)
 		return MSR_K7_EVNTSEL0 + idx;
 }
 
+static bool amd_kvm_pmu_has_perfmon_v2(void)
+{
+	return kvm_cpu_has(X86_FEATURE_PERFMON_V2);
+}
+
+static bool amd_kvm_pmu_has_zen_events(void)
+{
+	return (host_cpu_is_amd && kvm_cpu_family() >= 0x17) ||
+	       host_cpu_is_hygon;
+}
+
 static void amd_init_pmu(void)
 {
 	/*
@@ -44,14 +55,22 @@ static void amd_init_pmu(void)
 	 */
 	if (this_cpu_family() >= 0x17)
 		pmu_errata_mask = BIT_ULL(INSTRUCTIONS_RETIRED_OVERCOUNT);
+
+	pmu_info.nr_gp_counters_prop = X86_PROPERTY_NR_PERFCTR_CORE;
 }
 
 const struct x86_pmu_info amd_pmu_info = {
+	.PERF_GLOBAL_CTRL = MSR_AMD64_PERF_CNTR_GLOBAL_CTL,
 	.INSTRUCTIONS_RETIRED = AMD_ZEN_INSTRUCTIONS_RETIRED,
 	.BRANCHES_RETIRED = AMD_ZEN_BRANCHES_RETIRED,
 
+	.counts_vmentry_in_guest = true,
+
 	.guest_gp_pmc_msr = amd_guest_gp_pmc_msr,
 	.guest_eventsel_msr = amd_guest_eventsel_msr,
 
 	.init = amd_init_pmu,
+	.kvm_has_global_ctrl = amd_kvm_pmu_has_perfmon_v2,
+	.kvm_has_insns_retired = amd_kvm_pmu_has_zen_events,
+	.kvm_has_branches_retired = amd_kvm_pmu_has_zen_events,
 };
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
index 4dc575cbbb271..2cc510dc44e51 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -76,17 +76,40 @@ static u32 intel_guest_eventsel_msr(u8 idx)
 	return MSR_P6_EVNTSEL0 + idx;
 }
 
+static bool intel_kvm_pmu_has_global_ctrl(void)
+{
+	return kvm_cpu_has_p(X86_PROPERTY_PMU_VERSION) &&
+	       kvm_cpu_property(X86_PROPERTY_PMU_VERSION) >= 2;
+}
+
+static bool intel_kvm_pmu_has_insns_retired(void)
+{
+	return kvm_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED);
+}
+
+static bool intel_kvm_pmu_has_branches_retired(void)
+{
+	return kvm_pmu_has(X86_PMU_FEATURE_BRANCH_INSNS_RETIRED);
+}
+
 static void intel_init_pmu(void)
 {
 	pmu_errata_mask = intel_get_pmu_errata();
+	pmu_info.nr_gp_counters_prop = X86_PROPERTY_PMU_NR_GP_COUNTERS;
 }
 
 const struct x86_pmu_info intel_pmu_info = {
+	.PERF_GLOBAL_CTRL = MSR_CORE_PERF_GLOBAL_CTRL,
 	.INSTRUCTIONS_RETIRED = INTEL_ARCH_INSTRUCTIONS_RETIRED,
 	.BRANCHES_RETIRED = INTEL_ARCH_BRANCHES_RETIRED,
 
+	.counts_vmentry_in_guest = false,
+
 	.guest_gp_pmc_msr = intel_guest_gp_pmc_msr,
 	.guest_eventsel_msr = intel_guest_eventsel_msr,
 
 	.init = intel_init_pmu,
+	.kvm_has_global_ctrl = intel_kvm_pmu_has_global_ctrl,
+	.kvm_has_insns_retired = intel_kvm_pmu_has_insns_retired,
+	.kvm_has_branches_retired = intel_kvm_pmu_has_branches_retired,
 };
diff --git a/tools/testing/selftests/kvm/x86/pmu_exits_test.c b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
new file mode 100644
index 0000000000000..f183e556f66ca
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/pmu_exits_test.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026, Google LLC.
+ */
+#include "kvm_util.h"
+#include "pmu.h"
+#include "processor.h"
+
+/* Number of iterations of the loop for the guest measurement payload. */
+#define NUM_LOOPS		10
+
+/* I/O port used by the guest to generate exits to userspace. */
+#define TEST_PIO_PORT		0x80
+
+/* GP counter indices used by the guest. */
+#define INSNS_GP_PMC		0
+#define BRANCHES_GP_PMC		1
+#define MIN_GP_COUNTERS		2
+
+/*
+ * Run NUM_LOOPS iterations of @_insn, enabling and disabling the counters via
+ * the global control MSR.  Zero EAX and ECX before @_insn so CPUID always
+ * executes a valid leaf/subleaf and every iteration retires the same number of
+ * instructions.
+ *
+ * Exactly one of the enabling/disabling WRMSRs is counted, regardless of
+ * whether counting observes GLOBAL_CTRL before (hardware) or after (KVM
+ * emulation) the WRMSR.
+ */
+#define GUEST_MEASURE_LOOP(_insn, _mask)					\
+({										\
+	const u64 NUM_INSNS_PER_LOOP = 5; /* 2 * xor + _insn + dec + jnz */	\
+	const u64 NUM_EXTRA_INSNS = 4;    /* mov + 2 * xor + wrmsr */		\
+	u32 __global_ctrl = pmu_global_ctrl_msr();				\
+	u32 __eax = (u32)(_mask), __edx = (_mask) >> 32;			\
+	u32 __ecx = __global_ctrl;						\
+										\
+	__asm__ __volatile__("mov $" __stringify(NUM_LOOPS) ", %%r9d\n\t"	\
+			     "wrmsr\n\t"					\
+			     "1:\n\t"						\
+			     "xor %%eax, %%eax\n\t"				\
+			     "xor %%ecx, %%ecx\n\t"				\
+			     _insn "\n\t"					\
+			     "dec %%r9d\n\t"					\
+			     "jnz 1b\n\t"					\
+			     "mov %%esi, %%ecx\n\t"				\
+			     "xor %%eax, %%eax\n\t"				\
+			     "xor %%edx, %%edx\n\t"				\
+			     "wrmsr\n\t"					\
+			     : "+a"(__eax), "+c"(__ecx), "+d"(__edx)		\
+			     : "S"(__global_ctrl)				\
+			     : "rbx", "r9", "cc", "memory");			\
+	NUM_EXTRA_INSNS + NUM_LOOPS * NUM_INSNS_PER_LOOP;			\
+})
+
+static void guest_assert_insns_retired(u32 pmc_msr, u64 expected,
+				       const char *insn)
+{
+	u64 count = rdmsr(pmc_msr);
+
+	/* Relax precise count check on CPUs that may overcount instructions. */
+	if (this_pmu_has_errata(INSTRUCTIONS_RETIRED_OVERCOUNT))
+		__GUEST_ASSERT(count >= expected,
+			       "%s (MSR 0x%x): expected >= %lu instructions, got %lu",
+			       insn, pmc_msr, expected, count);
+	else
+		__GUEST_ASSERT(count == expected,
+			       "%s (MSR 0x%x): expected %lu instructions, got %lu",
+			       insn, pmc_msr, expected, count);
+}
+
+#define GUEST_TEST_PMU_EXITS(_mask, _name, _insn)				\
+do {										\
+	u32 __insns_msr = guest_pmc_msr(INSNS_GP_PMC);				\
+	u32 __branches_msr = guest_pmc_msr(BRANCHES_GP_PMC);			\
+	u64 __expected_insns, __counted_branches;				\
+										\
+	wrmsr(__insns_msr, 0);							\
+	wrmsr(__branches_msr, 0);						\
+	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))			\
+		wrmsr(MSR_CORE_PERF_FIXED_CTR0, 0);				\
+										\
+	__expected_insns = GUEST_MEASURE_LOOP(_insn, _mask);			\
+	__counted_branches = rdmsr(__branches_msr);				\
+										\
+	if (pmu_info.counts_vmentry_in_guest ||					\
+	    this_pmu_has_errata(BRANCHES_RETIRED_OVERCOUNT))			\
+		__GUEST_ASSERT(__counted_branches >= NUM_LOOPS,			\
+			       "%s: expected >= %u branches, got %lu",		\
+			       _name, NUM_LOOPS, __counted_branches);		\
+	else									\
+		__GUEST_ASSERT(__counted_branches == NUM_LOOPS,			\
+			       "%s: expected %u branches, got %lu",		\
+			       _name, NUM_LOOPS, __counted_branches);		\
+										\
+	/*									\
+	 * On AMD, VMRUN retires in guest context at guest CPL, so every	\
+	 * VM-Entry while counting is enabled retires one extra instruction	\
+	 * and one extra branch.  Each loop iteration retires exactly one	\
+	 * branch (JNZ), so branches retired above NUM_LOOPS gives the exact	\
+	 * number of VM-Entries to account for.					\
+	 */									\
+	if (pmu_info.counts_vmentry_in_guest) {					\
+		GUEST_ASSERT(!this_pmu_has_errata(BRANCHES_RETIRED_OVERCOUNT));	\
+		__expected_insns += __counted_branches - NUM_LOOPS;		\
+	}									\
+										\
+	guest_assert_insns_retired(__insns_msr, __expected_insns, _name);	\
+	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))			\
+		guest_assert_insns_retired(MSR_CORE_PERF_FIXED_CTR0,		\
+					   __expected_insns, _name);		\
+} while (0)
+
+/*
+ * Verify that instructions retired are counted accurately when the measured
+ * loop repeatedly exits to KVM or to userspace, i.e. that KVM correctly merges
+ * its emulated instructions retired with the hardware count.
+ */
+static void guest_code(void)
+{
+	u64 mask = BIT_ULL(INSNS_GP_PMC) | BIT_ULL(BRANCHES_GP_PMC);
+
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	wrmsr(guest_eventsel_msr(INSNS_GP_PMC),
+	      ARCH_PERFMON_EVENTSEL_ENABLE | ARCH_PERFMON_EVENTSEL_OS |
+	      pmu_info.INSTRUCTIONS_RETIRED);
+	wrmsr(guest_eventsel_msr(BRANCHES_GP_PMC),
+	      ARCH_PERFMON_EVENTSEL_ENABLE | ARCH_PERFMON_EVENTSEL_OS |
+	      pmu_info.BRANCHES_RETIRED);
+
+	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED)) {
+		wrmsr(MSR_CORE_PERF_FIXED_CTR_CTRL,
+		      FIXED_PMC_CTRL(0, FIXED_PMC_KERNEL));
+		mask |= FIXED_PMC_GLOBAL_CTRL_ENABLE(0);
+	}
+
+	/* Baseline with no forced VM-Exits. */
+	GUEST_TEST_PMU_EXITS(mask, "NOP", "nop");
+
+	/* Unconditionally intercepted instruction handled in KVM. */
+	GUEST_TEST_PMU_EXITS(mask, "CPUID", "cpuid");
+
+	/* Intercepted instruction handled in KVM (fastpath on legacy vPMU). */
+	GUEST_TEST_PMU_EXITS(mask, "INVD", "invd");
+
+	/* PIO instruction exiting all the way to userspace. */
+	GUEST_TEST_PMU_EXITS(mask, "OUT",
+			     "outb %%al, $" __stringify(TEST_PIO_PORT));
+
+	GUEST_DONE();
+}
+
+int main(int argc, char *argv[])
+{
+	unsigned int nr_pio_exits = 0;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+
+	TEST_REQUIRE(kvm_is_pmu_enabled());
+	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
+	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= MIN_GP_COUNTERS);
+	TEST_REQUIRE(kvm_pmu_has_insns_retired());
+	TEST_REQUIRE(kvm_pmu_has_branches_retired());
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+
+	for (;;) {
+		vcpu_run(vcpu);
+		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+		if (vcpu->run->io.port == TEST_PIO_PORT) {
+			nr_pio_exits++;
+			continue;
+		}
+
+		switch (get_ucall(vcpu, &uc)) {
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			break;
+		case UCALL_DONE:
+			goto done;
+		default:
+			TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+		}
+	}
+
+done:
+	TEST_ASSERT_EQ(nr_pio_exits, NUM_LOOPS);
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

