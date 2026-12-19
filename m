Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722177;
	b=NFD0Lx5671Gz2ozjBeQvnRzTmiQwkZwZl+OR2MXeoCNVG7zbvyT6BZCfwFXsch4vInls
	 GntFeBfIiS4CPBfMBaNb6r+MrtKX0CLbl/8dF7nMRey4EbB+BcQf1znX5CpsbkSqQ0Pal
	 lJzn5yz1TU+rHvOdLznnelrOxmpizs87nI8npZA7GlRiJo9CLawOQEBCAs82NQ4yvit69
	 lhLwjKCrb7nSauQS3aEEJoCBfZH6qAJ4RRZoUuGMTkxnkd33LXVztu8k+CMeENjjDSVhw
	 /vaAMYSitQgNGnnAin7eiRaU7O4Te76XbMTrAIr2NlbZPC34G2oKWWBGM2ijDKCkvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722177;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=lb02+sAz3clrg+tFtxOT4zRjwBioA+7HdS40P4CRDnk=;
	b=vOAjjRQoMtRmM+mAtbIJPOW0pveXh59ZxgRJnNqDtw43r4otQFqlUynQToKbCfntHwvB
	 4LNp3g+x6/kkLuM1m0F76E8cXuWdlk/nRriQc6+2GC0Ku1H8bB6yGfPMlVUdHRWSuaI0J
	 lwT0Iy2gDncK4Bbo3aI2pZ+A2rnCZgisplVA0P+pJXnkBcV2yDZvwx54tqXklBTYDdzhh
	 Y9orN+tytjoZsOPoxdp991vm9T0JrStqJ1sxYgwQaZBEkoZK3Pq+y5u6TsQOj4Tj5z8FH
	 7lclhXeGPZ8FFCYXh2WmIOwGwoe43c0wKi+ghoFZfiEO9QOjaXszRy+gGxpPHrBEQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=SAVtDuV6;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B258606A333;
	Sat, 19 Dec 2026 23:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B258606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=SAVtDuV6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=lb02+sAz3clrg+tFtxOT4zRjwBioA+7HdS40P4CRDnk=; b=SAVtDuV6Ys4q/x36HXpK6ao8mE
	pG3sdxmBI9v3xNpdGI7wGqI4qvsbfkv5MGXl5H8iHXLlAnpgXDF/SpIU2pfg+a9F+GXV8esxeuACL
	sUZmsfXbNSOconzh5MoAASRT/sfifTMECesF09GVERb5IEg6UaMwjhww3BqkuUVVOFciO9J7olXdP
	7WAGz8BtYxlJxamb2iY1koN85oUxRomhAiNvLg5G4UiBYosu2G56iHUmcXOEEzoe9a/7EBmBKPUBX
	IVSUDcK6cBsyvFl9vieLtUEUFvz7x0F4XJQ8xHPyiyIBzT1R1CJGJC1f7mCqG07SWCN2boSECfTKT
	pfWwkcRw==;
Received: from mailer.gwdg.de ([134.76.10.26]:33092)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3eu-007cz5-06;
	Sun, 20 Dec 2026 00:16:12 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3et-00000000MB0-490L;
	Sun, 20 Dec 2026 00:16:11 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sun, 20 Dec
 2026 00:16:06 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 2/2] KVM: selftests: Test nested VM-Entry checks on the HLT activity state
Date: Sun, 20 Dec 2026 00:15:54 +0100
Message-ID: <20261219231554.307810-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219231554.307810-1-amirmohammad.eftekhar@cispa.de>
References: <20261219231554.307810-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-GWD-04.um.gwdg.de (10.108.142.57) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Have L1 enter L2 in HLT twice, once with SS.DPL=3 and once with an
injected #UD.  Both entries must fail with invalid guest state.  As a
control, entering HLT with an injected NMI must deliver the NMI to L2.

Also check that the checks don't break restoring nested state: L1
injects #UD into an active L2 whose #UD handler executes STI; HLT, and
the halted vCPU must survive KVM_GET_NESTED_STATE/KVM_SET_NESTED_STATE
into a new VM.

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/vmx_nested_hlt_entry_test.c       | 213 ++++++++++++++++++
 2 files changed, 214 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..ff91a5c684c9 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -147,6 +147,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_apicv_updates_test
 TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
+TEST_GEN_PROGS_x86 += x86/vmx_nested_hlt_entry_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c
new file mode 100644
index 000000000000..cfc71167a3f9
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c
@@ -0,0 +1,213 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Nested VM-Entry checks on the HLT activity state (SDM Vol. 3C, "Checks on
+ * Guest Non-Register State"):
+ *
+ *  - "The activity-state field must not indicate the HLT state if the DPL
+ *    (bits 6:5) in the access-rights field for SS is not 0."
+ *  - With a valid VM-entry interruption-information field, the only events
+ *    allowed in HLT are external interrupts, NMIs, #DB, #MC and the pending
+ *    MTF VM-Exit (other event, vector 0).
+ *
+ * The first two cases enter L2 in HLT with one violation each and expect
+ * "VM-entry failure due to invalid guest state".  The NMI case enters HLT with
+ * an injected NMI, which must be delivered to L2.  The restore case checks that
+ * the checks apply only to the VM-Entry itself: L1 injects #UD into an active
+ * L2 whose #UD handler then executes HLT, which L1 doesn't intercept.  vmcs12
+ * then holds the HLT activity state next to the already delivered #UD, and
+ * KVM_SET_NESTED_STATE must still accept what KVM_GET_NESTED_STATE returned.
+ */
+#include <signal.h>
+#include <sys/time.h>
+
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "vmx.h"
+
+#define GUEST_ACTIVITY_HLT		1
+
+#define INTR_INFO_VALID_MASK		BIT(31)
+#define INTR_TYPE_NMI_INTR		(2u << 8)
+#define INTR_TYPE_HARD_EXCEPTION	(3u << 8)
+
+enum test_case { TEST_SS_DPL3, TEST_UD, TEST_NMI, TEST_RESTORE, NR_TESTS };
+
+static const char * const test_name[] = {
+	"HLT with SS.DPL=3", "HLT with an injected #UD", "HLT with an injected NMI",
+	"restore of a halted L2 after an injected #UD",
+};
+
+static int l2_test;
+
+static void l2_guest_code(void)
+{
+	GUEST_FAIL("L2 ran its code instead of taking the injected event");
+}
+
+static void l2_nmi_handler(struct ex_regs *regs)
+{
+	vmcall();
+}
+
+static void l2_ud_handler(struct ex_regs *regs)
+{
+	/*
+	 * In the restore case, halt in L2 (in the STI shadow); L1 doesn't
+	 * intercept HLT.
+	 */
+	if (READ_ONCE(l2_test) == TEST_RESTORE)
+		asm volatile("sti; hlt");
+	vmcall();
+}
+
+static void l1_guest_code(struct vmx_pages *vmx_pages, u64 test)
+{
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, l2_guest_code);
+	GUEST_ASSERT(!(vmread(CPU_BASED_VM_EXEC_CONTROL) & CPU_BASED_HLT_EXITING));
+
+	WRITE_ONCE(l2_test, test);
+	if (test != TEST_RESTORE)
+		vmwrite(GUEST_ACTIVITY_STATE, GUEST_ACTIVITY_HLT);
+
+	switch (test) {
+	case TEST_SS_DPL3:
+		/* A consistent CPL3 L2: CS and SS at DPL/RPL 3. */
+		vmwrite(GUEST_SS_AR_BYTES, vmread(GUEST_SS_AR_BYTES) | (3 << 5));
+		vmwrite(GUEST_CS_AR_BYTES, vmread(GUEST_CS_AR_BYTES) | (3 << 5));
+		vmwrite(GUEST_SS_SELECTOR, vmread(GUEST_SS_SELECTOR) | 3);
+		vmwrite(GUEST_CS_SELECTOR, vmread(GUEST_CS_SELECTOR) | 3);
+		break;
+	case TEST_UD:
+	case TEST_RESTORE:
+		vmwrite(VM_ENTRY_INTR_INFO_FIELD,
+			INTR_INFO_VALID_MASK | INTR_TYPE_HARD_EXCEPTION | UD_VECTOR);
+		break;
+	case TEST_NMI:
+		vmwrite(VM_ENTRY_INTR_INFO_FIELD,
+			INTR_INFO_VALID_MASK | INTR_TYPE_NMI_INTR | NMI_VECTOR);
+		break;
+	}
+
+	vmlaunch();
+	GUEST_SYNC(vmread(VM_EXIT_REASON));
+	GUEST_DONE();
+}
+
+static void sigalrm_handler(int sig)
+{
+}
+
+/*
+ * Run the vCPU until it exits to userspace or has been blocked for about two
+ * seconds, i.e. is halted.  A repeating timer makes KVM_RUN return, so that a
+ * signal delivered before KVM_RUN is entered can't leave the test hanging.
+ * Returns true if the vCPU exited to userspace.
+ */
+static bool run_until_exit_or_halted(struct kvm_vcpu *vcpu)
+{
+	struct itimerval timer = {
+		.it_interval = { .tv_usec = 100 * 1000 },
+		.it_value = { .tv_usec = 100 * 1000 },
+	};
+	struct sigaction sa = { .sa_handler = sigalrm_handler };
+	struct kvm_mp_state mp_state;
+	int i, r;
+
+	sigaction(SIGALRM, &sa, NULL);
+	setitimer(ITIMER_REAL, &timer, NULL);
+	for (i = 0; i < 20; i++) {
+		r = __vcpu_run(vcpu);
+		if (!r || errno != EINTR)
+			break;
+	}
+	setitimer(ITIMER_REAL, &(struct itimerval){}, NULL);
+	TEST_ASSERT(!r || errno == EINTR, "KVM_RUN failed, errno = %d", errno);
+	if (!r)
+		return true;
+
+	vcpu_mp_state_get(vcpu, &mp_state);
+	TEST_ASSERT_EQ(mp_state.mp_state, KVM_MP_STATE_HALTED);
+	return false;
+}
+
+static u64 get_l1_exit_reason(struct kvm_vcpu *vcpu)
+{
+	struct ucall uc;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_SYNC:
+		return uc.args[1];
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	default:
+		TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+	}
+	return 0;
+}
+
+static void test_hlt_entry(enum test_case test)
+{
+	struct kvm_x86_state *state;
+	struct kvm_vcpu *vcpu;
+	gva_t vmx_pages_gva;
+	struct kvm_vm *vm;
+	u64 reason;
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vm_install_exception_handler(vm, NMI_VECTOR, l2_nmi_handler);
+	vm_install_exception_handler(vm, UD_VECTOR, l2_ud_handler);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	vcpu_args_set(vcpu, 2, vmx_pages_gva, (u64)test);
+
+	switch (test) {
+	case TEST_SS_DPL3:
+	case TEST_UD:
+		TEST_ASSERT(run_until_exit_or_halted(vcpu),
+			    "%s: KVM accepted the entry and halted L2", test_name[test]);
+		reason = get_l1_exit_reason(vcpu);
+		TEST_ASSERT(reason == (EXIT_REASON_FAILED_VMENTRY | EXIT_REASON_INVALID_STATE),
+			    "%s: KVM accepted the entry, exit reason 0x%lx",
+			    test_name[test], (unsigned long)reason);
+		break;
+	case TEST_NMI:
+		TEST_ASSERT(run_until_exit_or_halted(vcpu),
+			    "%s: L2 stayed halted, the NMI wasn't delivered", test_name[test]);
+		TEST_ASSERT_EQ(get_l1_exit_reason(vcpu), EXIT_REASON_VMCALL);
+		break;
+	case TEST_RESTORE:
+		if (run_until_exit_or_halted(vcpu))
+			TEST_FAIL("%s: L2 didn't halt, exit reason 0x%lx",
+				  test_name[test], (unsigned long)get_l1_exit_reason(vcpu));
+		state = vcpu_save_state(vcpu);
+		TEST_ASSERT(state->nested.flags & KVM_STATE_NESTED_GUEST_MODE, "vCPU not in L2");
+		kvm_vm_release(vm);
+		vcpu = vm_recreate_with_one_vcpu(vm);
+		vcpu_load_state(vcpu, state);
+		kvm_x86_state_cleanup(state);
+		break;
+	default:
+		TEST_FAIL("Unknown test %d", test);
+	}
+
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	int i;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_NESTED_STATE));
+
+	ksft_print_header();
+	ksft_set_plan(NR_TESTS);
+	for (i = 0; i < NR_TESTS; i++) {
+		test_hlt_entry(i);
+		ksft_test_result_pass("%s\n", test_name[i]);
+	}
+	ksft_finished();
+}
-- 
2.34.1

