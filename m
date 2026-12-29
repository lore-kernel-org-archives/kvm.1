Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571833;
	b=2bJn+JWT8GaZDpI6StCanhi8GvcTgxXTVhkmCfhQYp6rWPYrHggLfyQHVQbW/M3KytYi
	 A23Ke/cy68PKFFn7gEFiD1hRwK24LVECcXtVjYQ2Dau9HKmT+vjbWAUZsn+J41nRZNv9Q
	 NA7XKzcF1Nk8AO/GrnsMdmH2GDsh7+SOo+tRzDkeFlHnmDm4oxdR2nvU0h9sad/AUA7Jp
	 9I0oszHURbWhAENTWQZ9knftfvoIsK9VemBUwAzmLfIsOPzQSCzm/KTGqIXBTRyqbJrHn
	 qdW2tuChLTKGqaNL+mOoueg3Yl3xVIl9otaUkXV5TGtRe7xsi2zOZrMxDcxeGZ28exQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vgaS1kpyKFiN1PnA5naGNwC9eLQSe/kE5UkVUaIqylA=;
	b=KreWI3FkD4t+MhHGOeQSiMDRwWRdzMuhOi+Tx98PAY4MQuVgs9xrUhv7lB0yQQThpjko
	 jLjf8fCZalhcrcw2uup7pJeDFNOk785fOCXo/lOajEBIa+iX7bPt0SSRezC11DYsIHrHH
	 xp68/gbOBZmHMuNziipOOfH7yGedBD/GddO4M6kbU/nVbr/8qxtAC03sA7LejHxPRg2wr
	 GGxGvh5HYR0ekz7Zzry8KU2uL6w4NrKbzfLmBsOZqtSK6NlP8c6CXRAdMIt3R+6N4Z/nU
	 VaGUMKrSD76i7H9dDZvoS50BGAXBJavhgTOju4EAwXnwYHaYKfvjAUn7BnPpMYzeqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFI7bLQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A5B606AF49;
	Tue, 29 Dec 2026 19:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFI7bLQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9551F000E7;
	Tue, 29 Dec 2026 19:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571833;
	bh=vgaS1kpyKFiN1PnA5naGNwC9eLQSe/kE5UkVUaIqylA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WFI7bLQTB0WkHJajjYaAIGWeSVhQD75PJQh/M76yOSmWiqPhu78xJgZgweyGzQbsJ
	 qsNrjOJe/36jpPydbSORni6lHZy2G8iXCtRjcIq0XIlhg1w4cKdPxDq24jGRHoFxdf
	 nra0qL/UA41Ev3cbrnbGbdeJcBeXoPo1uIu0sQoztTi5NiM89WxkLeBLrPKpwKa3sg
	 dnHfke5bW8E7kuGj3lD8SmKEk51pvBqDH0mqmshxNlmV4WS9lLZxv8kWUei7FTt3lG
	 osOB3QAr2lV4bPNS0U7Sh+ASygQZtCUnYuKE0nRxaeTzd6aF0r+IwDUNblEEw7HOBj
	 pvR2wcuuusD3A==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 19/28] KVM: selftests: Add a test for userspace accesses to live PMU state
Date: Tue, 29 Dec 2026 19:16:35 +0000
Message-ID: <20261229191644.694646-20-yosry@kernel.org>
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

Add a test to verify that userspace can read and write the PMU state of
a vCPU that is actively using its PMU, e.g. for live migration.
Existing state tests (e.g. state_test) only save and restore PMU MSRs
while the guest isn't using the PMU.  With a mediated PMU, hardware
updates the guest's counters and global status while the guest is
running, so KVM has to save them before userspace can read them, and
load the values written by userspace before running the guest.

Factor out shared vendor helpers (__amd_gp_pmc_msr(),
__amd_eventsel_msr(), and __intel_gp_pmc_msr()) to add host-side
vcpu_pmc_msr() and vcpu_eventsel_msr() helpers, add GP_COUNTER_BITS,
FIXED_COUNTER_BITS, and PERF_GLOBAL_STATUS{,_CLR} to struct
x86_pmu_info, and add pmu_counter_mask() to pmu.h.  On Intel, fall back
to GP_COUNTER_BITS when FIXED_COUNTER_BITS is 0, following perf's lead
for early Intel PMU v2 CPUs (Core 2) where CPUID leaf 0Ah EDX is 0 even
though 3 fixed counters exist at the GP counter width.

Verify that userspace reads the correct value of a stopped counter, and
the correct state of a running counter that overflowed, including its
overflow bit in global status.  Then verify that the guest sees the
values written by userspace, both when clearing the PMU state and
changing the counter, and when setting the overflow bit.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/pmu.h |  40 +++++
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c |  33 +++-
 .../testing/selftests/kvm/lib/x86/pmu_intel.c |  43 ++++-
 .../selftests/kvm/x86/pmu_state_test.c        | 159 ++++++++++++++++++
 5 files changed, 269 insertions(+), 7 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_state_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 82c636818ffe9..218f1df280080 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -121,6 +121,7 @@ TEST_GEN_PROGS_x86 += x86/pic_lvt0_extint_test
 TEST_GEN_PROGS_x86 += x86/platform_info_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
 TEST_GEN_PROGS_x86 += x86/pmu_exits_test
+TEST_GEN_PROGS_x86 += x86/pmu_state_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
 TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
 TEST_GEN_PROGS_x86 += x86/save_restore_pf_stress_test
diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index 5acdc88e766a2..149a08c7d1804 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -122,8 +122,12 @@ enum pmu_errata {
 
 struct x86_pmu_info {
 	u32 PERF_GLOBAL_CTRL;
+	u32 PERF_GLOBAL_STATUS;
+	u32 PERF_GLOBAL_STATUS_CLR;
 	u64 INSTRUCTIONS_RETIRED;
 	u64 BRANCHES_RETIRED;
+	u8 GP_COUNTER_BITS;
+	u8 FIXED_COUNTER_BITS;
 
 	bool counts_vmentry_in_guest;
 	bool global_ctrl_rsvd_gp;
@@ -136,6 +140,8 @@ struct x86_pmu_info {
 
 	/* Host-only callbacks; never call from guest. */
 	void (*init)(void);
+	u32 (*vcpu_gp_pmc_msr)(struct kvm_vcpu *vcpu, u8 idx);
+	u32 (*vcpu_eventsel_msr)(struct kvm_vcpu *vcpu, u8 idx);
 	bool (*kvm_has_global_ctrl)(void);
 	bool (*kvm_has_insns_retired)(void);
 	bool (*kvm_has_branches_retired)(void);
@@ -178,11 +184,45 @@ static inline u32 guest_eventsel_msr(u32 pmc)
 	return pmu_info.guest_eventsel_msr(pmc);
 }
 
+static inline u32 vcpu_pmc_msr(struct kvm_vcpu *vcpu, u32 pmc)
+{
+	if (is_fixed_pmc(pmc))
+		return MSR_CORE_PERF_FIXED_CTR0 + pmc - PMU_FIXED_PMC_BASE;
+	return pmu_info.vcpu_gp_pmc_msr(vcpu, pmc);
+}
+
+static inline u32 vcpu_eventsel_msr(struct kvm_vcpu *vcpu, u32 pmc)
+{
+	TEST_ASSERT(!is_fixed_pmc(pmc), "Fixed PMC %u has no EVNTSEL MSR", pmc);
+	return pmu_info.vcpu_eventsel_msr(vcpu, pmc);
+}
+
 static inline u32 pmu_global_ctrl_msr(void)
 {
 	return pmu_info.PERF_GLOBAL_CTRL;
 }
 
+static inline u32 pmu_global_status_msr(void)
+{
+	return pmu_info.PERF_GLOBAL_STATUS;
+}
+
+static inline u32 pmu_global_status_clr_msr(void)
+{
+	return pmu_info.PERF_GLOBAL_STATUS_CLR;
+}
+
+static inline u64 pmu_counter_mask(u32 pmc)
+{
+	u8 bits = is_fixed_pmc(pmc) ? pmu_info.FIXED_COUNTER_BITS :
+				      pmu_info.GP_COUNTER_BITS;
+
+	if (!bits)
+		return 0;
+
+	return GENMASK_ULL(bits - 1, 0);
+}
+
 /*
  * On AMD, leaf 0x80000022 only exists with PerfMonV2.  Pre-PerfMonV2 CPUs
  * aren't supported here as no current tests need it (they also require
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index 84f0c73125ec3..02eae0ad0b233 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -17,22 +17,32 @@ const u64 amd_pmu_zen_events[] = {
 };
 kvm_static_assert(ARRAY_SIZE(amd_pmu_zen_events) == NR_AMD_ZEN_EVENTS);
 
-static u32 amd_guest_gp_pmc_msr(u8 idx)
+static u32 __amd_gp_pmc_msr(bool perfctr_core, u8 idx)
 {
-	if (this_cpu_has(X86_FEATURE_PERFCTR_CORE))
+	if (perfctr_core)
 		return MSR_F15H_PERF_CTR0 + 2 * idx;
 	else
 		return MSR_K7_PERFCTR0 + idx;
 }
 
-static u32 amd_guest_eventsel_msr(u8 idx)
+static u32 amd_guest_gp_pmc_msr(u8 idx)
+{
+	return __amd_gp_pmc_msr(this_cpu_has(X86_FEATURE_PERFCTR_CORE), idx);
+}
+
+static u32 __amd_eventsel_msr(bool perfctr_core, u8 idx)
 {
-	if (this_cpu_has(X86_FEATURE_PERFCTR_CORE))
+	if (perfctr_core)
 		return MSR_F15H_PERF_CTL0 + 2 * idx;
 	else
 		return MSR_K7_EVNTSEL0 + idx;
 }
 
+static u32 amd_guest_eventsel_msr(u8 idx)
+{
+	return __amd_eventsel_msr(this_cpu_has(X86_FEATURE_PERFCTR_CORE), idx);
+}
+
 static bool amd_kvm_pmu_has_perfmon_v2(void)
 {
 	return kvm_cpu_has(X86_FEATURE_PERFMON_V2);
@@ -44,6 +54,16 @@ static bool amd_kvm_pmu_has_zen_events(void)
 	       host_cpu_is_hygon;
 }
 
+static u32 amd_vcpu_gp_pmc_msr(struct kvm_vcpu *vcpu, u8 idx)
+{
+	return __amd_gp_pmc_msr(vcpu_cpuid_has(vcpu, X86_FEATURE_PERFCTR_CORE), idx);
+}
+
+static u32 amd_vcpu_eventsel_msr(struct kvm_vcpu *vcpu, u8 idx)
+{
+	return __amd_eventsel_msr(vcpu_cpuid_has(vcpu, X86_FEATURE_PERFCTR_CORE), idx);
+}
+
 static void amd_init_pmu(void)
 {
 	/*
@@ -61,8 +81,11 @@ static void amd_init_pmu(void)
 
 const struct x86_pmu_info amd_pmu_info = {
 	.PERF_GLOBAL_CTRL = MSR_AMD64_PERF_CNTR_GLOBAL_CTL,
+	.PERF_GLOBAL_STATUS = MSR_AMD64_PERF_CNTR_GLOBAL_STATUS,
+	.PERF_GLOBAL_STATUS_CLR = MSR_AMD64_PERF_CNTR_GLOBAL_STATUS_CLR,
 	.INSTRUCTIONS_RETIRED = AMD_ZEN_INSTRUCTIONS_RETIRED,
 	.BRANCHES_RETIRED = AMD_ZEN_BRANCHES_RETIRED,
+	.GP_COUNTER_BITS = 48,
 
 	.counts_vmentry_in_guest = true,
 	.global_ctrl_rsvd_gp = false,
@@ -71,6 +94,8 @@ const struct x86_pmu_info amd_pmu_info = {
 	.guest_eventsel_msr = amd_guest_eventsel_msr,
 
 	.init = amd_init_pmu,
+	.vcpu_gp_pmc_msr = amd_vcpu_gp_pmc_msr,
+	.vcpu_eventsel_msr = amd_vcpu_eventsel_msr,
 	.kvm_has_global_ctrl = amd_kvm_pmu_has_perfmon_v2,
 	.kvm_has_insns_retired = amd_kvm_pmu_has_zen_events,
 	.kvm_has_branches_retired = amd_kvm_pmu_has_zen_events,
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
index bcd366382d64a..ae9ba4dc9819e 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -62,15 +62,22 @@ static u64 intel_get_pmu_errata(void)
 	}
 }
 
-static u32 intel_guest_gp_pmc_msr(u8 idx)
+static u32 __intel_gp_pmc_msr(bool fw_writes, u8 idx)
 {
-	if (this_cpu_has(X86_FEATURE_PDCM) &&
-	    (rdmsr(MSR_IA32_PERF_CAPABILITIES) & PMU_CAP_FW_WRITES))
+	if (fw_writes)
 		return MSR_IA32_PMC0 + idx;
 	else
 		return MSR_IA32_PERFCTR0 + idx;
 }
 
+static u32 intel_guest_gp_pmc_msr(u8 idx)
+{
+	bool fw_writes = this_cpu_has(X86_FEATURE_PDCM) &&
+			 (rdmsr(MSR_IA32_PERF_CAPABILITIES) & PMU_CAP_FW_WRITES);
+
+	return __intel_gp_pmc_msr(fw_writes, idx);
+}
+
 static u32 intel_guest_eventsel_msr(u8 idx)
 {
 	return MSR_P6_EVNTSEL0 + idx;
@@ -92,14 +99,42 @@ static bool intel_kvm_pmu_has_branches_retired(void)
 	return kvm_pmu_has(X86_PMU_FEATURE_BRANCH_INSNS_RETIRED);
 }
 
+static u32 intel_vcpu_gp_pmc_msr(struct kvm_vcpu *vcpu, u8 idx)
+{
+	bool fw_writes = vcpu_cpuid_has(vcpu, X86_FEATURE_PDCM) &&
+			 (vcpu_get_msr(vcpu, MSR_IA32_PERF_CAPABILITIES) &
+			  PMU_CAP_FW_WRITES);
+
+	return __intel_gp_pmc_msr(fw_writes, idx);
+}
+
+static u32 intel_vcpu_eventsel_msr(struct kvm_vcpu *vcpu, u8 idx)
+{
+	return MSR_P6_EVNTSEL0 + idx;
+}
+
 static void intel_init_pmu(void)
 {
 	pmu_errata_mask = intel_get_pmu_errata();
 	pmu_info.nr_gp_counters_prop = X86_PROPERTY_PMU_NR_GP_COUNTERS;
+	if (this_cpu_has_p(X86_PROPERTY_PMU_GP_COUNTERS_BIT_WIDTH))
+		pmu_info.GP_COUNTER_BITS =
+			this_cpu_property(X86_PROPERTY_PMU_GP_COUNTERS_BIT_WIDTH);
+	if (this_cpu_has_p(X86_PROPERTY_PMU_FIXED_COUNTERS_BIT_WIDTH))
+		pmu_info.FIXED_COUNTER_BITS =
+			this_cpu_property(X86_PROPERTY_PMU_FIXED_COUNTERS_BIT_WIDTH);
+	/*
+	 * Early Intel PMU v2 CPUs (Core 2) report 0 in CPUID.0Ah.EDX even
+	 * though 3 fixed counters exist at the GP counter width.
+	 */
+	if (!pmu_info.FIXED_COUNTER_BITS)
+		pmu_info.FIXED_COUNTER_BITS = pmu_info.GP_COUNTER_BITS;
 }
 
 const struct x86_pmu_info intel_pmu_info = {
 	.PERF_GLOBAL_CTRL = MSR_CORE_PERF_GLOBAL_CTRL,
+	.PERF_GLOBAL_STATUS = MSR_CORE_PERF_GLOBAL_STATUS,
+	.PERF_GLOBAL_STATUS_CLR = MSR_CORE_PERF_GLOBAL_OVF_CTRL,
 	.INSTRUCTIONS_RETIRED = INTEL_ARCH_INSTRUCTIONS_RETIRED,
 	.BRANCHES_RETIRED = INTEL_ARCH_BRANCHES_RETIRED,
 
@@ -110,6 +145,8 @@ const struct x86_pmu_info intel_pmu_info = {
 	.guest_eventsel_msr = intel_guest_eventsel_msr,
 
 	.init = intel_init_pmu,
+	.vcpu_gp_pmc_msr = intel_vcpu_gp_pmc_msr,
+	.vcpu_eventsel_msr = intel_vcpu_eventsel_msr,
 	.kvm_has_global_ctrl = intel_kvm_pmu_has_global_ctrl,
 	.kvm_has_insns_retired = intel_kvm_pmu_has_insns_retired,
 	.kvm_has_branches_retired = intel_kvm_pmu_has_branches_retired,
diff --git a/tools/testing/selftests/kvm/x86/pmu_state_test.c b/tools/testing/selftests/kvm/x86/pmu_state_test.c
new file mode 100644
index 0000000000000..35fc845abd1e0
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/pmu_state_test.c
@@ -0,0 +1,159 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026, Google LLC.
+ */
+#include <x86intrin.h>
+
+#include "kvm_util.h"
+#include "pmu.h"
+#include "processor.h"
+
+#define PMC			0
+#define OVERFLOW_LOOPS		64
+
+#define GUEST_PMC_MAGIC		0x4444
+#define HOST_PMC_MAGIC		0x5555
+
+static u64 active_pmc_eventsel(void)
+{
+	return ARCH_PERFMON_EVENTSEL_ENABLE | ARCH_PERFMON_EVENTSEL_OS |
+	       pmu_info.INSTRUCTIONS_RETIRED;
+}
+
+static void guest_code(void)
+{
+	u32 pmc_msr = guest_pmc_msr(PMC);
+	u32 eventsel_msr = guest_eventsel_msr(PMC);
+
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	wrmsr(pmu_global_status_clr_msr(), rdmsr(pmu_global_status_msr()));
+
+	/* Stage 0: stopped counter with a known guest-written value. */
+	wrmsr(pmc_msr, GUEST_PMC_MAGIC);
+
+	/* Host verifies the stopped counter's guest-written value. */
+	GUEST_SYNC(0);
+
+	/*
+	 * Stage 1: preload all-ones and run OVERFLOW_LOOPS iterations so the
+	 * first counted instruction wraps the counter and sets PMC's overflow
+	 * bit in GLOBAL_STATUS without generating a PMI (EVENTSEL_INT is
+	 * clear), leaving the counter active across GUEST_SYNC(1).
+	 */
+	wrmsr(pmc_msr, pmu_counter_mask(PMC));
+	wrmsr(eventsel_msr, active_pmc_eventsel());
+	wrmsr(pmu_global_ctrl_msr(), BIT_ULL(PMC));
+	__asm__ __volatile__("loop ." : "+c"((int){OVERFLOW_LOOPS}));
+
+	/*
+	 * Host verifies active overflow state, clears controls/status, and
+	 * writes HOST_PMC_MAGIC.
+	 */
+	GUEST_SYNC(1);
+
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_ctrl_msr()), 0);
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
+	GUEST_ASSERT_EQ(rdmsr(eventsel_msr), 0);
+	GUEST_ASSERT_EQ(rdmsr(pmc_msr), HOST_PMC_MAGIC);
+	GUEST_ASSERT_EQ(_rdpmc(PMC), HOST_PMC_MAGIC);
+
+	/*
+	 * Stage 2: host sets PMC's overflow bit in GLOBAL_STATUS via
+	 * KVM_SET_MSRS; verify it is visible to the guest and clearable via
+	 * GLOBAL_STATUS_CLR.
+	 */
+	GUEST_SYNC(2);
+
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), BIT_ULL(PMC));
+	wrmsr(pmu_global_status_clr_msr(), BIT_ULL(PMC));
+	GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
+
+	GUEST_DONE();
+}
+
+static void handle_sync(struct kvm_vcpu *vcpu, int stage)
+{
+	u32 pmc_msr = vcpu_pmc_msr(vcpu, PMC);
+	u32 eventsel_msr = vcpu_eventsel_msr(vcpu, PMC);
+	u64 val;
+
+	switch (stage) {
+	case 0:
+		TEST_ASSERT_EQ(vcpu_get_msr(vcpu, pmc_msr), GUEST_PMC_MAGIC);
+		break;
+	case 1:
+		TEST_ASSERT_EQ(vcpu_get_msr(vcpu, eventsel_msr),
+			       active_pmc_eventsel());
+		TEST_ASSERT_EQ(vcpu_get_msr(vcpu, pmu_global_ctrl_msr()),
+			       BIT_ULL(PMC));
+		TEST_ASSERT(vcpu_get_msr(vcpu, pmu_global_status_msr()) &
+			    BIT_ULL(PMC),
+			    "Expected GLOBAL_STATUS bit %u to be set after overflow",
+			    PMC);
+
+		/*
+		 * The first counted instruction wraps all-ones to 0, so at
+		 * least OVERFLOW_LOOPS - 1 instructions are counted after wrap.
+		 */
+		val = vcpu_get_msr(vcpu, pmc_msr);
+		TEST_ASSERT(val >= OVERFLOW_LOOPS - 1 &&
+			    val < pmu_counter_mask(PMC),
+			    "Expected wrapped PMC count in [%u, 0x%lx), got 0x%lx",
+			    OVERFLOW_LOOPS - 1, pmu_counter_mask(PMC), val);
+
+		vcpu_set_msr(vcpu, pmu_global_ctrl_msr(), 0);
+		vcpu_set_msr(vcpu, pmu_global_status_msr(), 0);
+		vcpu_set_msr(vcpu, eventsel_msr, 0);
+		vcpu_set_msr(vcpu, pmc_msr, HOST_PMC_MAGIC);
+		break;
+	case 2:
+		vcpu_set_msr(vcpu, pmu_global_status_msr(), BIT_ULL(PMC));
+		break;
+	default:
+		TEST_FAIL("Unexpected stage: %d", stage);
+	}
+}
+
+static void test_live_pmu_state(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	int stage = 0;
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+
+	for (;;) {
+		vcpu_run(vcpu);
+		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+		switch (get_ucall(vcpu, &uc)) {
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			break;
+		case UCALL_SYNC:
+			TEST_ASSERT_EQ(uc.args[1], stage);
+			handle_sync(vcpu, stage++);
+			break;
+		case UCALL_DONE:
+			TEST_ASSERT_EQ(stage, 3);
+			goto done;
+		default:
+			TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+		}
+	}
+
+done:
+	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	TEST_REQUIRE(kvm_is_pmu_enabled());
+	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
+	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= 1);
+	TEST_REQUIRE(kvm_pmu_has_insns_retired());
+
+	test_live_pmu_state();
+	return 0;
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

