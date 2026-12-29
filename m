Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571828;
	b=TvD/MQGoazqTmfVyOyzUzBpwX5G2pfuTIHcxjwT8xTDLZsndQ/mdr9Eey1NvTq089zG9
	 n6KaIKZPe5Zu6aK8KAif22JAQTerb/fTiuMOqUq41C+pIAUlcSQJzi5lBl8RFUjl6RRqG
	 5RlgrEc8FLuFF3bslnoAD2A0nEUtvPCjlY253Cu7Xtf/72nLbu8RuemR4kpoLleY9UmGi
	 k2qLDolR6vmK9d6jscuFhQx3NSZQsshFxZ4NpK4Kr70elp6hPTEeANThxGqC8ETMRQSuL
	 nCY/blsTMWC17JgHhKQahL+pAWlHyvrfiO3+Q1GTouq/rb2TliarKqeW3PVz/QtKDlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6ASjcXJ3X8EMFbF9H1icZcuKXX9Y7l/VVoVPRS3pAUw=;
	b=1CPF3HCK6UnZYnGd2m2el7PXJdDoK25erdXoCo1W6OVR6DMbJ60dmbUsmSlus8RRkfMn
	 0CbtPi+v5GBdWD70oefsD/ejlVl+UZ+xDstxaEqeU81cs4JOoPuaSMzRPMglEemXWMo3l
	 wFNhmRAEylis5SCP7hUjxd8MZ0OIFH8ddXUQlwxLtaiJfmo5p1cMsS8C18ZjzxnLEZHES
	 LRaHxJpPiNDmZvKE5K7xRVxyd8zIJCHxWgJgs/MyKLWdcxgpZdmOnSEeGtxRFafWqUhjS
	 QjrXmKZulHLXh9uKtVwK9T+ZbYKq0BcmziPaGB3e/Qzq8rU9tCa7Le/QZQ7T17UWNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkarICQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FB160A380C;
	Tue, 29 Dec 2026 19:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkarICQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57101F000E4;
	Tue, 29 Dec 2026 19:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571828;
	bh=6ASjcXJ3X8EMFbF9H1icZcuKXX9Y7l/VVoVPRS3pAUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CkarICQZqpSsV+bCRbnQ1gVKQhXHlo6rXHbdASqadtigrtZeK1lYWvQjqyKPKW9KR
	 mTrANuwtm12bAw71Egh55o3WIxUvfFxHnIj688hKUgKDTfhnC8L97U9izw2Fcgq8vG
	 p07C03wgLIn3XRoeP/4Z94LGYkHHc+F62yvfPdKEpjE3fG3FF8O2SGkXJvPs0LAKtX
	 hWZFyXjoBKM9gZWtEX/dcg3QG8Xup++WlkzSKokbXaVv/Yu5Hkf7hvQx6FDapd3PKe
	 XGsU6yY5ayxYUEisJ36V9pPDKLZynRvr+rrf5a9f91lBLVfmqRS9cn6x0sMxNcAJIf
	 4+GSaWLtIDvbw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 08/28] KVM: selftests: Unify Intel and AMD guest code in PMU event filter test
Date: Tue, 29 Dec 2026 19:16:24 +0000
Message-ID: <20261229191644.694646-9-yosry@kernel.org>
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

Merge the Intel and AMD guest code of the PMU event filter test, as they
do the same thing with different MSRs and event encodings.  Add those to
the common PMU info, as they will also be used by other tests.

Also switch intel_masked_events_guest_code() to guest_pmc_msr(0) instead
of hardcoding MSR_IA32_PMC0, so Intel CPUs without full-width writes do
not #GP on the masked-events vCPU now that sanity_check_pmu() passes on
them.

Note, this changes what the test does on some CPUs:

 - On AMD CPUs with PerfCtrExtCore, use the extended counter MSRs, not
   the legacy K7 MSRs.

 - On Intel CPUs without full-width writes, use the legacy counter MSRs.
   Previously, the test was skipped, as accessing the full-width MSRs
   caused a #GP.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/include/x86/pmu.h | 10 ++++
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c | 12 ++++
 .../testing/selftests/kvm/lib/x86/pmu_intel.c |  9 +++
 .../selftests/kvm/x86/pmu_event_filter_test.c | 59 +++++++------------
 4 files changed, 51 insertions(+), 39 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index c5daed656d4c5..c9da0702d7ca0 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -121,8 +121,12 @@ enum pmu_errata {
 };
 
 struct x86_pmu_info {
+	u64 INSTRUCTIONS_RETIRED;
+	u64 BRANCHES_RETIRED;
+
 	/* Guest-only callbacks querying the guest's CPUID and MSRs. */
 	u32 (*guest_gp_pmc_msr)(u8 idx);
+	u32 (*guest_eventsel_msr)(u8 idx);
 
 	/* Host-only callbacks; never call from guest. */
 	void (*init)(void);
@@ -159,4 +163,10 @@ static inline u32 guest_pmc_msr(u32 pmc)
 	return pmu_info.guest_gp_pmc_msr(pmc);
 }
 
+static inline u32 guest_eventsel_msr(u32 pmc)
+{
+	GUEST_ASSERT(!is_fixed_pmc(pmc));
+	return pmu_info.guest_eventsel_msr(pmc);
+}
+
 #endif /* SELFTEST_KVM_PMU_H */
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index c08d8a205788a..be05086f6c013 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -25,6 +25,18 @@ static u32 amd_guest_gp_pmc_msr(u8 idx)
 		return MSR_K7_PERFCTR0 + idx;
 }
 
+static u32 amd_guest_eventsel_msr(u8 idx)
+{
+	if (this_cpu_has(X86_FEATURE_PERFCTR_CORE))
+		return MSR_F15H_PERF_CTL0 + 2 * idx;
+	else
+		return MSR_K7_EVNTSEL0 + idx;
+}
+
 const struct x86_pmu_info amd_pmu_info = {
+	.INSTRUCTIONS_RETIRED = AMD_ZEN_INSTRUCTIONS_RETIRED,
+	.BRANCHES_RETIRED = AMD_ZEN_BRANCHES_RETIRED,
+
 	.guest_gp_pmc_msr = amd_guest_gp_pmc_msr,
+	.guest_eventsel_msr = amd_guest_eventsel_msr,
 };
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
index 0d55e8c875ae0..4dc575cbbb271 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -71,13 +71,22 @@ static u32 intel_guest_gp_pmc_msr(u8 idx)
 		return MSR_IA32_PERFCTR0 + idx;
 }
 
+static u32 intel_guest_eventsel_msr(u8 idx)
+{
+	return MSR_P6_EVNTSEL0 + idx;
+}
+
 static void intel_init_pmu(void)
 {
 	pmu_errata_mask = intel_get_pmu_errata();
 }
 
 const struct x86_pmu_info intel_pmu_info = {
+	.INSTRUCTIONS_RETIRED = INTEL_ARCH_INSTRUCTIONS_RETIRED,
+	.BRANCHES_RETIRED = INTEL_ARCH_BRANCHES_RETIRED,
+
 	.guest_gp_pmc_msr = intel_guest_gp_pmc_msr,
+	.guest_eventsel_msr = intel_guest_eventsel_msr,
 
 	.init = intel_init_pmu,
 };
diff --git a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
index d04344145dcc7..b06a74b14767c 100644
--- a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
@@ -89,52 +89,35 @@ static void check_msr(u32 msr, u64 bits_to_flip)
 		GUEST_SYNC(-EIO);
 }
 
-static void run_and_measure_loop(u32 msr_base)
+static void run_and_measure_loop(u32 branches_pmc_msr, u32 insns_pmc_msr)
 {
-	const u64 branches_retired = rdmsr(msr_base + 0);
-	const u64 insn_retired = rdmsr(msr_base + 1);
+	const u64 branches_retired = rdmsr(branches_pmc_msr);
+	const u64 insn_retired = rdmsr(insns_pmc_msr);
 
 	__asm__ __volatile__("loop ." : "+c"((int){NUM_BRANCHES}));
 
-	pmc_results.branches_retired = rdmsr(msr_base + 0) - branches_retired;
-	pmc_results.instructions_retired = rdmsr(msr_base + 1) - insn_retired;
+	pmc_results.branches_retired = rdmsr(branches_pmc_msr) - branches_retired;
+	pmc_results.instructions_retired = rdmsr(insns_pmc_msr) - insn_retired;
 }
 
-static void intel_guest_code(void)
+static void guest_code(void)
 {
-	check_msr(MSR_P6_EVNTSEL0, 0xffff);
-	check_msr(MSR_IA32_PMC0, 0xffff);
-	GUEST_SYNC(0);
-
-	wrmsr(MSR_P6_EVNTSEL0, ARCH_PERFMON_EVENTSEL_ENABLE |
-	      ARCH_PERFMON_EVENTSEL_OS | INTEL_ARCH_BRANCHES_RETIRED);
-	wrmsr(MSR_P6_EVNTSEL1, ARCH_PERFMON_EVENTSEL_ENABLE |
-	      ARCH_PERFMON_EVENTSEL_OS | INTEL_ARCH_INSTRUCTIONS_RETIRED);
-
-	for (;;) {
-		run_and_measure_loop(MSR_IA32_PMC0);
-		GUEST_SYNC(0);
-	}
-}
+	u32 branches_pmc_msr = guest_pmc_msr(0);
+	u32 branches_eventsel_msr = guest_eventsel_msr(0);
+	u32 insns_pmc_msr = guest_pmc_msr(1);
+	u32 insns_eventsel_msr = guest_eventsel_msr(1);
 
-/*
- * To avoid needing a check for CPUID.80000001:ECX.PerfCtrExtCore[bit 23],
- * this code uses the always-available, legacy K7 PMU MSRs, which alias to
- * the first four of the six extended core PMU MSRs.
- */
-static void amd_guest_code(void)
-{
-	check_msr(MSR_K7_EVNTSEL0, 0xffff);
-	check_msr(MSR_K7_PERFCTR0, 0xffff);
+	check_msr(branches_eventsel_msr, 0xffff);
+	check_msr(branches_pmc_msr, 0xffff);
 	GUEST_SYNC(0);
 
-	wrmsr(MSR_K7_EVNTSEL0, ARCH_PERFMON_EVENTSEL_ENABLE |
-	      ARCH_PERFMON_EVENTSEL_OS | AMD_ZEN_BRANCHES_RETIRED);
-	wrmsr(MSR_K7_EVNTSEL1, ARCH_PERFMON_EVENTSEL_ENABLE |
-	      ARCH_PERFMON_EVENTSEL_OS | AMD_ZEN_INSTRUCTIONS_RETIRED);
+	wrmsr(branches_eventsel_msr, ARCH_PERFMON_EVENTSEL_ENABLE |
+	      ARCH_PERFMON_EVENTSEL_OS | pmu_info.BRANCHES_RETIRED);
+	wrmsr(insns_eventsel_msr, ARCH_PERFMON_EVENTSEL_ENABLE |
+	      ARCH_PERFMON_EVENTSEL_OS | pmu_info.INSTRUCTIONS_RETIRED);
 
 	for (;;) {
-		run_and_measure_loop(MSR_K7_PERFCTR0);
+		run_and_measure_loop(branches_pmc_msr, insns_pmc_msr);
 		GUEST_SYNC(0);
 	}
 }
@@ -317,7 +300,7 @@ static void test_not_member_allow_list(struct kvm_vcpu *vcpu)
  *
  * Note that KVM_CAP_PMU_CAPABILITY must be invoked prior to creating VCPUs.
  */
-static void test_pmu_config_disable(void (*guest_code)(void))
+static void test_pmu_config_disable(void)
 {
 	struct kvm_vcpu *vcpu;
 	int r;
@@ -447,7 +430,7 @@ static void intel_masked_events_guest_code(void)
 
 		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, 0x7);
 
-		masked_events_guest_test(MSR_IA32_PMC0);
+		masked_events_guest_test(guest_pmc_msr(0));
 		GUEST_SYNC(0);
 	}
 }
@@ -837,7 +820,6 @@ static void test_fixed_counter_bitmap(void)
 
 int main(int argc, char *argv[])
 {
-	void (*guest_code)(void);
 	struct kvm_vcpu *vcpu, *vcpu2 = NULL;
 	struct kvm_vm *vm;
 
@@ -846,7 +828,6 @@ int main(int argc, char *argv[])
 	TEST_REQUIRE(kvm_has_cap(KVM_CAP_PMU_EVENT_MASKED_EVENTS));
 
 	TEST_REQUIRE(use_intel_pmu() || use_amd_pmu());
-	guest_code = use_intel_pmu() ? intel_guest_code : amd_guest_code;
 
 	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
 
@@ -876,7 +857,7 @@ int main(int argc, char *argv[])
 
 	kvm_vm_free(vm);
 
-	test_pmu_config_disable(guest_code);
+	test_pmu_config_disable();
 	test_fixed_counter_bitmap();
 
 	return 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog

