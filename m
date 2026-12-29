Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571827;
	b=KHSf2AVQu/Yx0Hqx+y5nBUOc08TNt8l1PSShsY9znQvEurwXuEA2HIwTJOa32h/INOu0
	 mNUdO+JK4ARhsu8iuPHg/qnB9rUhhgP4w8w11odtv5sfPFLbkqbEKYMBn4JX3wQr1n8dL
	 4mTG6hkpuu4PEqGMOrPhCbX3hVlMQQ23aJ5v5OsCovxLm5N0lRUwyGnf+Wv0eSBl1gTNW
	 HoiAiGBZlAGv64he8Fn6qBhravSbgRp8cHVpGlzPRVyjUKDak3DNWAiuh8RodUCg119l/
	 kfM0sWZNa9bJDrpSsAyvWs74lkUdvITgZ1/RuTOFZLpG/rCdXLxN0a27yJcmqvZePXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iCNiaSKGvflfFzY2okNt7mYG6bB/uQRQxDGSlpRzHCA=;
	b=hOCh2+PxBrDtTKJBen/MZL4XG8c1rK+hcryYfyl1w1gAjDH7IIlfUTiaVNv9sdD+9Ey5
	 bkAyzQAIoyfNzczMYDWdOCCx889AoU+0QSuCD0qXm+tqwUTo64IiPdyl1+VRmogvbRyUo
	 AaeqZNYKDpnNGk5+4Cj+b+ePQYkLqnHn7EblLlU469vfOVh8vgy6tY3FV0iw3WDepNeWb
	 NcoU/3znNNIpPgVhjOLlQJ3socPpIzfDNFj9HEBln4xfQwPF4ergCNO+iz33Bm9HKacoT
	 Cp3JhDxWQkU5/8KMUTfhLAHRw4pWSidacItOCqecUyHS1Iu3849zNcDTdLFixzrU02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLFsbBD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3671960A2620;
	Tue, 29 Dec 2026 19:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLFsbBD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B861B1F008B5;
	Tue, 29 Dec 2026 19:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571827;
	bh=iCNiaSKGvflfFzY2okNt7mYG6bB/uQRQxDGSlpRzHCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NLFsbBD0QbZdujNbmMGgPA4zqN6sE/YRDjOSp0hBuGQAZDVXgDHNnRsf+gfc7DWSw
	 DOctwrk4CfgdWo3O9CYDzAO4H/0tWMgQXUXntqph7dzpe9zAgzT9aFW4M83AVgexA3
	 FtDUGt46NwDeijRC0tTnU2W0sBMX0rNbbcINBwKdktUNZnEQyCh+1CvTU0xI6rDMLQ
	 0Q/EWtLuDXsA0uz6PnCFZv7lIMi6+FoKqMQCdSFMem3/q/QXqaexY/YeMhNL0tzNTc
	 yPTrIM/dGoIAvQ0WyFvsRV83f6S/EPbSIZ1HTdKjzMHIlzpekYxvmYRltklrlvHhww
	 9O4mnCpvBBJYQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 06/28] KVM: selftests: Add a helper to get a PMC's MSR in guest code
Date: Tue, 29 Dec 2026 19:16:22 +0000
Message-ID: <20261229191644.694646-7-yosry@kernel.org>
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

Add a guest_gp_pmc_msr() callback to struct x86_pmu_info, introduce a
unified base-32 counter index scheme (PMU_FIXED_PMC_BASE,
PMU_FIXED_PMC(), and is_fixed_pmc()) matching the PERF_GLOBAL_CTRL and
PERF_GLOBAL_STATUS bit layout, and expose guest_pmc_msr() to get a GP or
fixed counter's MSR from guest code without checking the vendor.

Sync pmu_info to the guest so guest code can invoke its callbacks.  Use
per-vendor callbacks that query the guest's CPUID and MSRs directly, so
that the helper respects the vCPU model (PerfCtrExtCore on AMD and
full-width writes on Intel).  Use guest_pmc_msr() in the Intel PMU
counters and PMU event filter tests instead of open coding full-width
write checks and fixed counter MSR offsets.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/include/x86/pmu.h | 24 +++++++++++++++++++
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c | 12 +++++++++-
 .../testing/selftests/kvm/lib/x86/pmu_intel.c | 11 +++++++++
 .../testing/selftests/kvm/lib/x86/processor.c |  1 +
 .../selftests/kvm/x86/pmu_event_filter_test.c |  4 ++--
 .../selftests/kvm/x86/vmx_pmu_counters_test.c | 24 ++++---------------
 6 files changed, 54 insertions(+), 22 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index dde4baca3b49b..c5daed656d4c5 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -10,6 +10,8 @@
 #include <linux/types.h>
 #include <linux/bits.h>
 
+#include "processor.h"
+
 #define KVM_PMU_EVENT_FILTER_MAX_EVENTS			300
 
 /*
@@ -119,6 +121,9 @@ enum pmu_errata {
 };
 
 struct x86_pmu_info {
+	/* Guest-only callbacks querying the guest's CPUID and MSRs. */
+	u32 (*guest_gp_pmc_msr)(u8 idx);
+
 	/* Host-only callbacks; never call from guest. */
 	void (*init)(void);
 };
@@ -135,4 +140,23 @@ static inline bool this_pmu_has_errata(enum pmu_errata errata)
 	return pmu_errata_mask & BIT_ULL(errata);
 }
 
+/*
+ * Unified counter index: GP counters use 0..N-1, and Intel fixed counters
+ * start at 32 (matching PERF_GLOBAL_CTRL/STATUS bit layout).
+ */
+#define PMU_FIXED_PMC_BASE		32
+#define PMU_FIXED_PMC(_idx)		(PMU_FIXED_PMC_BASE + (_idx))
+
+static inline bool is_fixed_pmc(u32 pmc)
+{
+	return pmc >= PMU_FIXED_PMC_BASE;
+}
+
+static inline u32 guest_pmc_msr(u32 pmc)
+{
+	if (is_fixed_pmc(pmc))
+		return MSR_CORE_PERF_FIXED_CTR0 + pmc - PMU_FIXED_PMC_BASE;
+	return pmu_info.guest_gp_pmc_msr(pmc);
+}
+
 #endif /* SELFTEST_KVM_PMU_H */
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index 55634b16876d6..c08d8a205788a 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -17,4 +17,14 @@ const u64 amd_pmu_zen_events[] = {
 };
 kvm_static_assert(ARRAY_SIZE(amd_pmu_zen_events) == NR_AMD_ZEN_EVENTS);
 
-const struct x86_pmu_info amd_pmu_info = {};
+static u32 amd_guest_gp_pmc_msr(u8 idx)
+{
+	if (this_cpu_has(X86_FEATURE_PERFCTR_CORE))
+		return MSR_F15H_PERF_CTR0 + 2 * idx;
+	else
+		return MSR_K7_PERFCTR0 + idx;
+}
+
+const struct x86_pmu_info amd_pmu_info = {
+	.guest_gp_pmc_msr = amd_guest_gp_pmc_msr,
+};
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
index 42c050aeab654..0d55e8c875ae0 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -62,11 +62,22 @@ static u64 intel_get_pmu_errata(void)
 	}
 }
 
+static u32 intel_guest_gp_pmc_msr(u8 idx)
+{
+	if (this_cpu_has(X86_FEATURE_PDCM) &&
+	    (rdmsr(MSR_IA32_PERF_CAPABILITIES) & PMU_CAP_FW_WRITES))
+		return MSR_IA32_PMC0 + idx;
+	else
+		return MSR_IA32_PERFCTR0 + idx;
+}
+
 static void intel_init_pmu(void)
 {
 	pmu_errata_mask = intel_get_pmu_errata();
 }
 
 const struct x86_pmu_info intel_pmu_info = {
+	.guest_gp_pmc_msr = intel_guest_gp_pmc_msr,
+
 	.init = intel_init_pmu,
 };
diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index 1b6053dcbc04b..2be341696006e 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -818,6 +818,7 @@ void kvm_arch_vm_post_create(struct kvm_vm *vm, unsigned int nr_vcpus)
 	sync_global_to_guest(vm, host_cpu_is_intel_compatible);
 	sync_global_to_guest(vm, is_forced_emulation_enabled);
 	sync_global_to_guest(vm, pmu_errata_mask);
+	sync_global_to_guest(vm, pmu_info);
 
 	if (is_sev_vm(vm)) {
 		struct kvm_sev_init init = { 0 };
diff --git a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
index 6d466e94c58e8..e0a62a2e0e8e0 100644
--- a/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
+++ b/tools/testing/selftests/kvm/x86/pmu_event_filter_test.c
@@ -735,7 +735,7 @@ static void intel_run_fixed_counter_guest_code(u8 idx)
 
 	for (;;) {
 		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, 0);
-		wrmsr(MSR_CORE_PERF_FIXED_CTR0 + idx, 0);
+		wrmsr(guest_pmc_msr(PMU_FIXED_PMC(idx)), 0);
 
 		/* Only OS_EN bit is enabled for fixed counter[idx]. */
 		wrmsr(MSR_CORE_PERF_FIXED_CTR_CTRL, FIXED_PMC_CTRL(idx, FIXED_PMC_KERNEL));
@@ -747,7 +747,7 @@ static void intel_run_fixed_counter_guest_code(u8 idx)
 		__asm__ __volatile__("loop ." : "+c"((int){NUM_BRANCHES}));
 		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, 0);
 
-		GUEST_SYNC(rdmsr(MSR_CORE_PERF_FIXED_CTR0 + idx));
+		GUEST_SYNC(rdmsr(guest_pmc_msr(PMU_FIXED_PMC(idx))));
 	}
 }
 
diff --git a/tools/testing/selftests/kvm/x86/vmx_pmu_counters_test.c b/tools/testing/selftests/kvm/x86/vmx_pmu_counters_test.c
index c3e784e16348c..694ff6d458fd5 100644
--- a/tools/testing/selftests/kvm/x86/vmx_pmu_counters_test.c
+++ b/tools/testing/selftests/kvm/x86/vmx_pmu_counters_test.c
@@ -284,19 +284,12 @@ static void guest_test_arch_event(u8 idx)
 	/* PERF_GLOBAL_CTRL exists only for Architectural PMU Version 2+. */
 	bool guest_has_perf_global_ctrl = pmu_version >= 2;
 	struct kvm_x86_pmu_feature gp_event, fixed_event;
-	u32 base_pmc_msr;
 	unsigned int i;
 	u64 eventsel;
 
 	/* The host side shouldn't invoke this without a guest PMU. */
 	GUEST_ASSERT(pmu_version);
 
-	if (this_cpu_has(X86_FEATURE_PDCM) &&
-	    rdmsr(MSR_IA32_PERF_CAPABILITIES) & PMU_CAP_FW_WRITES)
-		base_pmc_msr = MSR_IA32_PMC0;
-	else
-		base_pmc_msr = MSR_IA32_PERFCTR0;
-
 	gp_event = intel_event_to_feature(idx).gp_event;
 	GUEST_ASSERT_EQ(idx, gp_event.f.bit);
 
@@ -310,7 +303,7 @@ static void guest_test_arch_event(u8 idx)
 	if (guest_has_perf_global_ctrl)
 		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, BIT_ULL(i));
 
-	__guest_test_arch_event(idx, i, base_pmc_msr + i, MSR_P6_EVNTSEL0 + i, eventsel);
+	__guest_test_arch_event(idx, i, guest_pmc_msr(i), MSR_P6_EVNTSEL0 + i, eventsel);
 
 	if (!guest_has_perf_global_ctrl)
 		return;
@@ -324,7 +317,7 @@ static void guest_test_arch_event(u8 idx)
 	wrmsr(MSR_CORE_PERF_FIXED_CTR_CTRL, FIXED_PMC_CTRL(i, FIXED_PMC_KERNEL));
 
 	__guest_test_arch_event(idx, i | INTEL_RDPMC_FIXED,
-				MSR_CORE_PERF_FIXED_CTR0 + i,
+				guest_pmc_msr(PMU_FIXED_PMC(i)),
 				MSR_CORE_PERF_GLOBAL_CTRL,
 				FIXED_PMC_GLOBAL_CTRL_ENABLE(i));
 }
@@ -514,7 +507,6 @@ static void guest_test_gp_counters(void)
 {
 	u8 pmu_version = guest_get_pmu_version();
 	u8 nr_gp_counters = 0;
-	u32 base_msr;
 
 	if (pmu_version)
 		nr_gp_counters = this_cpu_property(X86_PROPERTY_PMU_NR_GP_COUNTERS);
@@ -536,13 +528,7 @@ static void guest_test_gp_counters(void)
 			GUEST_ASSERT_EQ(global_ctrl, 0);
 	}
 
-	if (this_cpu_has(X86_FEATURE_PDCM) &&
-	    rdmsr(MSR_IA32_PERF_CAPABILITIES) & PMU_CAP_FW_WRITES)
-		base_msr = MSR_IA32_PMC0;
-	else
-		base_msr = MSR_IA32_PERFCTR0;
-
-	guest_rd_wr_counters(base_msr, MAX_NR_GP_COUNTERS, nr_gp_counters, 0);
+	guest_rd_wr_counters(guest_pmc_msr(0), MAX_NR_GP_COUNTERS, nr_gp_counters, 0);
 	GUEST_DONE();
 }
 
@@ -605,12 +591,12 @@ static void guest_test_fixed_counters(void)
 			continue;
 		}
 
-		wrmsr(MSR_CORE_PERF_FIXED_CTR0 + i, 0);
+		wrmsr(guest_pmc_msr(PMU_FIXED_PMC(i)), 0);
 		wrmsr(MSR_CORE_PERF_FIXED_CTR_CTRL, FIXED_PMC_CTRL(i, FIXED_PMC_KERNEL));
 		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, FIXED_PMC_GLOBAL_CTRL_ENABLE(i));
 		__asm__ __volatile__("loop ." : "+c"((int){NUM_LOOPS}));
 		wrmsr(MSR_CORE_PERF_GLOBAL_CTRL, 0);
-		val = rdmsr(MSR_CORE_PERF_FIXED_CTR0 + i);
+		val = rdmsr(guest_pmc_msr(PMU_FIXED_PMC(i)));
 
 		GUEST_ASSERT_NE(val, 0);
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

