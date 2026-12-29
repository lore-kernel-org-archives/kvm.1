Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571835;
	b=2CDanS9OiUj6BTEfcVLHlDrlrXjlIhDGETKx0OBzUZHmd2JbVBqZg1nXKbLV63a4Oaj8
	 HkHn4qwaNKROM/+ufC5rjymxI9YjyA5gGxaolrVRRumBbgMeizAsnivd9Vp1dZPS+yUqT
	 KO2P197J+E4JqbKjwtXu/++BZrETkuRpppqjuQnGZ+ftzq4QVdhJHmlLWLNBGlhe9NW3x
	 LNjPN6BnW3ayOnToxMb/Na8kQPpCLX190YwXOwbS2vVzd8TCeWCz17CYlT6F1MDP5ioWT
	 brfcXSEUYUcFXvcQ6kkQd+NZ1utuyaC73aeE3TRUGrDVhWyK1weLOY8xwyLQNHeNavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GXGovUZaW4OHGNMUfBBlcjDTeyqh6Oyt11pB+0jE4ME=;
	b=h32Eo2Ul3JUp85qnX5okYwdBLiAyxRWg9XQ43p0MeGc263fHo1oYNyP9xVShAmGezK8h
	 mbk0PattTHyHeLdTM1uupUmsJJHqsz30wUSrqZ90qqw4QBzgtAZwhSX2PRI8EIA7WUHSE
	 S0ScXZjvdqUbid7AceAbO8ckmNjHrkH+D7GDVQ1xwbe//oGWZw02NTkFB0Dp+x7gQPqwY
	 DCpR/R/IKgsKG6bu60vMTYtSuHI+4voBqn+EKHZ2K/M4Azj5XSeMjm2dMGjJX5/hI8ikz
	 Y94dh5egTek8Mbe2Ww3q8Bvz1utvLhmdYQ79kSTFkSmmiMP8GNdfG6dyGxa1569YzHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWhTjnqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216CB606B882;
	Tue, 29 Dec 2026 19:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWhTjnqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A301E1F000E8;
	Tue, 29 Dec 2026 19:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571835;
	bh=GXGovUZaW4OHGNMUfBBlcjDTeyqh6Oyt11pB+0jE4ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WWhTjnqD8R39I3VmQYr8KpnSX0YEOFl6IUJ+CPqL3eA2f5vYGbZWwqJgnA9+l74b7
	 AyoIUCSiRiYycejvs/63NNnS1W9vZaRdi2qz+SOuWx9erhZ+9W5lKPVEJ76vqdALNa
	 bfZT/ceQvKOCOAxT9iuTUAaw1hZBnVCaGNjYemgTm3ucW5eAfFItKs1Cdn4nZRQ8XL
	 1XGUQBWbpGPEVw9H5NZt5CF4kjonZr4MiyDqsdU9GxZXPPCefFmdZPfNZ/1ZLLWk4x
	 6j3njhEVqXHAPFZGh0A+SNa4WtsEc0D17aJIG69SbqmQyy0rMWpUb5WDqmzeVaboc7
	 Uzm6ctlEPFnlw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 22/28] KVM: selftests: Add a test for PMI delivery
Date: Tue, 29 Dec 2026 19:16:38 +0000
Message-ID: <20261229191644.694646-23-yosry@kernel.org>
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

Add a test to verify that the guest receives PMIs when a GP or fixed
counter overflows, on both Intel and AMD.

Trigger overflows both on hardware instructions running in guest mode
(HW_PMI) and on a KVM-emulated WRMSR (EMUL_PMI), as KVM has to detect
the overflow and deliver the PMI on its own in the latter case.  Take
several PMIs in a row to verify that PMIs keep getting delivered.

Add lvtpc_masked_on_pmi (true on Intel, false on AMD) and PMI_WAIT_USEC
to pmu.h, and check in the PMI handler that LVTPC masking matches the
vendor architecture.  Set PMI_WAIT_USEC to 50us to account for hardware
PMI delivery skid/latency, matching the bound the host AMD perf driver
uses to wait for an overflow NMI.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../testing/selftests/kvm/include/x86/apic.h  |   1 +
 tools/testing/selftests/kvm/include/x86/pmu.h |   7 +
 tools/testing/selftests/kvm/lib/x86/pmu_amd.c |   1 +
 .../testing/selftests/kvm/lib/x86/pmu_intel.c |   1 +
 .../testing/selftests/kvm/x86/pmu_pmi_test.c  | 204 ++++++++++++++++++
 6 files changed, 215 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/pmu_pmi_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 218f1df280080..c4cc7be6c1f50 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -121,6 +121,7 @@ TEST_GEN_PROGS_x86 += x86/pic_lvt0_extint_test
 TEST_GEN_PROGS_x86 += x86/platform_info_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
 TEST_GEN_PROGS_x86 += x86/pmu_exits_test
+TEST_GEN_PROGS_x86 += x86/pmu_pmi_test
 TEST_GEN_PROGS_x86 += x86/pmu_state_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
 TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
diff --git a/tools/testing/selftests/kvm/include/x86/apic.h b/tools/testing/selftests/kvm/include/x86/apic.h
index 6cf91b917ef50..4beb15e226cc1 100644
--- a/tools/testing/selftests/kvm/include/x86/apic.h
+++ b/tools/testing/selftests/kvm/include/x86/apic.h
@@ -67,6 +67,7 @@
 #define		APIC_LVT_TIMER_PERIODIC		(1 << 17)
 #define		APIC_LVT_TIMER_TSCDEADLINE	(2 << 17)
 #define		APIC_LVT_MASKED			(1 << 16)
+#define	APIC_LVTPC	0x340
 #define	APIC_LVT0	0x350
 #define	APIC_TMICT	0x380
 #define	APIC_TMCCT	0x390
diff --git a/tools/testing/selftests/kvm/include/x86/pmu.h b/tools/testing/selftests/kvm/include/x86/pmu.h
index 149a08c7d1804..d3a9ffc5925ec 100644
--- a/tools/testing/selftests/kvm/include/x86/pmu.h
+++ b/tools/testing/selftests/kvm/include/x86/pmu.h
@@ -131,6 +131,7 @@ struct x86_pmu_info {
 
 	bool counts_vmentry_in_guest;
 	bool global_ctrl_rsvd_gp;
+	bool lvtpc_masked_on_pmi;
 
 	struct kvm_x86_cpu_property nr_gp_counters_prop;
 
@@ -263,4 +264,10 @@ static inline bool kvm_pmu_has_branches_retired(void)
 	return pmu_info.kvm_has_branches_retired();
 }
 
+/*
+ * Allow up to 50us (polled in 1us steps) for hardware overflow PMI delivery,
+ * matching the bound the host AMD perf driver uses to wait for an overflow NMI.
+ */
+#define PMI_WAIT_USEC		50
+
 #endif /* SELFTEST_KVM_PMU_H */
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
index 02eae0ad0b233..1fed33ad8007b 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_amd.c
@@ -89,6 +89,7 @@ const struct x86_pmu_info amd_pmu_info = {
 
 	.counts_vmentry_in_guest = true,
 	.global_ctrl_rsvd_gp = false,
+	.lvtpc_masked_on_pmi = false,
 
 	.guest_gp_pmc_msr = amd_guest_gp_pmc_msr,
 	.guest_eventsel_msr = amd_guest_eventsel_msr,
diff --git a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
index ae9ba4dc9819e..37d1c2775271b 100644
--- a/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
+++ b/tools/testing/selftests/kvm/lib/x86/pmu_intel.c
@@ -140,6 +140,7 @@ const struct x86_pmu_info intel_pmu_info = {
 
 	.counts_vmentry_in_guest = false,
 	.global_ctrl_rsvd_gp = true,
+	.lvtpc_masked_on_pmi = true,
 
 	.guest_gp_pmc_msr = intel_guest_gp_pmc_msr,
 	.guest_eventsel_msr = intel_guest_eventsel_msr,
diff --git a/tools/testing/selftests/kvm/x86/pmu_pmi_test.c b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
new file mode 100644
index 0000000000000..b60d6034c4ceb
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/pmu_pmi_test.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026, Google LLC.
+ */
+#include "apic.h"
+#include "kvm_util.h"
+#include "pmu.h"
+#include "processor.h"
+
+#define PMI_VECTOR		0xe1
+
+#define GP_PMI_PMC		0
+#define FIXED_PMI_PMC		0
+
+#define PRELOAD_INSNS		64
+#define NUM_LOOPS		128
+#define NR_PMIS			8
+
+enum pmi_type {
+	HW_PMI,		/* Overflow on hardware instructions in guest mode. */
+	EMUL_PMI,	/* Overflow on a KVM-emulated WRMSR. */
+	NR_PMI_TYPES,
+};
+
+/*
+ * Incremented by guest_pmi_handler() and polled by the main guest loop;
+ * READ_ONCE/WRITE_ONCE prevents compiler hoisting across wait loops.
+ */
+static u32 nr_pmis;
+
+static void guest_enable_pmc(u32 pmc)
+{
+	u32 msr;
+	u64 val;
+
+	if (is_fixed_pmc(pmc)) {
+		msr = MSR_CORE_PERF_FIXED_CTR_CTRL;
+		val = FIXED_PMC_CTRL(pmc - PMU_FIXED_PMC_BASE,
+				     FIXED_PMC_KERNEL | FIXED_PMC_ENABLE_PMI);
+	} else {
+		msr = guest_eventsel_msr(pmc);
+		val = ARCH_PERFMON_EVENTSEL_ENABLE |
+		      ARCH_PERFMON_EVENTSEL_OS |
+		      ARCH_PERFMON_EVENTSEL_INT |
+		      pmu_info.INSTRUCTIONS_RETIRED;
+	}
+
+	wrmsr(msr, val);
+}
+
+static void guest_disable_pmc(u32 pmc)
+{
+	if (is_fixed_pmc(pmc))
+		wrmsr(MSR_CORE_PERF_FIXED_CTR_CTRL, 0);
+	else
+		wrmsr(guest_eventsel_msr(pmc), 0);
+}
+
+static void guest_wait_for_pmi(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < PMI_WAIT_USEC; i++) {
+		if (READ_ONCE(nr_pmis) >= 1)
+			break;
+		udelay(1);
+	}
+}
+
+static void guest_pmi_handler(struct ex_regs *regs)
+{
+	u64 global_ctrl, status;
+
+	/* Stop counting before clearing status. */
+	global_ctrl = rdmsr(pmu_global_ctrl_msr());
+	wrmsr(pmu_global_ctrl_msr(), 0);
+
+	/* Intel auto-masks LVTPC on PMI delivery; AMD leaves it unmasked. */
+	GUEST_ASSERT_EQ(!!(x2apic_read_reg(APIC_LVTPC) & APIC_LVT_MASKED),
+			pmu_info.lvtpc_masked_on_pmi);
+
+	status = rdmsr(pmu_global_status_msr());
+	wrmsr(pmu_global_status_clr_msr(), status);
+	GUEST_ASSERT_EQ(status, global_ctrl);
+
+	WRITE_ONCE(nr_pmis, READ_ONCE(nr_pmis) + 1);
+	x2apic_write_reg(APIC_EOI, 0);
+}
+
+static void __guest_trigger_hw_pmi(u32 pmc)
+{
+	u32 pmc_msr = guest_pmc_msr(pmc);
+
+	/*
+	 * Preload -PRELOAD_INSNS with NUM_LOOPS > PRELOAD_INSNS so the counter
+	 * overflows inside the loop whether or not the GLOBAL_CTRL-enabling
+	 * WRMSR is counted.
+	 */
+	wrmsr(pmc_msr, -(u64)PRELOAD_INSNS & pmu_counter_mask(pmc));
+	wrmsr(pmu_global_ctrl_msr(), BIT_ULL(pmc));
+	__asm__ __volatile__("loop ." : "+c"((int){NUM_LOOPS}));
+}
+
+static void __guest_trigger_emul_pmi(u32 pmc)
+{
+	u32 pmc_msr = guest_pmc_msr(pmc);
+
+	/*
+	 * Disable the counter's control MSR before enabling GLOBAL_CTRL so
+	 * hardware cannot count while preloaded to -1, then re-enable it via
+	 * an always-intercepted WRMSR so KVM's emulated retirement of that
+	 * WRMSR wraps the counter from -1 to 0 and triggers a PMI.
+	 */
+	wrmsr(pmc_msr, -1ULL & pmu_counter_mask(pmc));
+	guest_disable_pmc(pmc);
+	wrmsr(pmu_global_ctrl_msr(), BIT_ULL(pmc));
+	guest_enable_pmc(pmc);
+}
+
+static void guest_trigger_pmi(u32 pmc, enum pmi_type type)
+{
+	WRITE_ONCE(nr_pmis, 0);
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	wrmsr(pmu_global_status_clr_msr(), rdmsr(pmu_global_status_msr()));
+
+	if (type == EMUL_PMI)
+		__guest_trigger_emul_pmi(pmc);
+	else
+		__guest_trigger_hw_pmi(pmc);
+
+	guest_wait_for_pmi();
+	wrmsr(pmu_global_ctrl_msr(), 0);
+}
+
+static void guest_test_pmis(u32 pmc, enum pmi_type type)
+{
+	unsigned int i;
+
+	x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+
+	for (i = 0; i < NR_PMIS; i++) {
+		guest_trigger_pmi(pmc, type);
+		GUEST_ASSERT_EQ(READ_ONCE(nr_pmis), 1);
+		GUEST_ASSERT_EQ(rdmsr(pmu_global_status_msr()), 0);
+		if (pmu_info.lvtpc_masked_on_pmi)
+			x2apic_write_reg(APIC_LVTPC, PMI_VECTOR);
+	}
+}
+
+static void guest_test_pmis_for_counter(u32 pmc)
+{
+	unsigned int i;
+
+	for (i = 0; i < NR_PMI_TYPES; i++)
+		guest_test_pmis(pmc, i);
+}
+
+static void guest_code(void)
+{
+	wrmsr(pmu_global_ctrl_msr(), 0);
+	guest_enable_pmc(GP_PMI_PMC);
+	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))
+		guest_enable_pmc(PMU_FIXED_PMC(FIXED_PMI_PMC));
+
+	x2apic_enable();
+	sti();
+
+	guest_test_pmis_for_counter(GP_PMI_PMC);
+	if (this_pmu_has(X86_PMU_FEATURE_INSNS_RETIRED_FIXED))
+		guest_test_pmis_for_counter(PMU_FIXED_PMC(FIXED_PMI_PMC));
+
+	GUEST_DONE();
+}
+
+int main(int argc, char *argv[])
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+
+	TEST_REQUIRE(kvm_is_pmu_enabled());
+	TEST_REQUIRE(kvm_pmu_has_global_ctrl());
+	TEST_REQUIRE(kvm_pmu_nr_gp_counters() >= 1);
+	TEST_REQUIRE(kvm_pmu_has_insns_retired());
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_install_exception_handler(vm, PMI_VECTOR, guest_pmi_handler);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	case UCALL_DONE:
+		break;
+	default:
+		TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+	}
+
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

