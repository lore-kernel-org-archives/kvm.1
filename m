Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722189;
	b=scsMmaqrhyMLDNZmv5wG/Lq8hg1wF0yePPdoO72OTzYxHfH4h1yittWop+jP7r0Zg7Bz
	 Ef+0LYsPAFIPetr6Eh5cDklEjQd2gmn3CYIVXm4DFWiWNcLKQ59B+EhM/MWAxMp98zHzR
	 kaCfj5M/f/Af/wdqiJEMPyTasdWryiQlHQsva3+tx8sG5tpApch51yL6VgPilk2D85+6G
	 HY0nJHuOOzVPwrH0wzRV4lZv9/FgEQ+fBuAciLK1fauKf/KbykgF7Rk2jIDKiXM41+VZg
	 o7bP0T9p0xxElw1tzC754cAPGqvxX/fNgFYyLyqjigwK8nkmlEh5jpvopkGaKo6dAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722189;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=QTGKsU+34/93z6cQwWlwT2R37olqhNzRy2cOzfaxAtA=;
	b=bO9w7703ik6y1C+TcHvqh6SOySjBsnuTTEicI0zjahc4q9yRV0UxWtSTUc9Vi8HLqbyU
	 IuXTKYg7XS7/2ATKGfe0QuqgXAarIrlgxrmPxjTYmpO1eomQZxAYDe+oiPgLeZtIFW1w9
	 JqWTsrzcrM3R9eK63wIlboVFyV85xpsUeHC5lZTTND6OJrUQ3EofL47yMvs8n3NCjwA7Q
	 vI4vEvBB0Hag9gwtjXH8bWi7SE/d1eebTBJlyTHWTD22B3Wn9icfqVDpgU8dTi6NuPkAK
	 Hdj78RCwa5WZyRlJQgoacFY0/BqcnD5tVKfLYdBy77YAPeoisACP4KiRFEp2EZJLsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=na6HIm0T;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53546606A6AA;
	Sat, 19 Dec 2026 23:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53546606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=na6HIm0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=QTGKsU+34/93z6cQwWlwT2R37olqhNzRy2cOzfaxAtA=; b=na6HIm0TEeKX4qHLJ2mc0cE+N5
	22wBJdiSx8ZxjPFGvr0oTGT2thQxALB1TaRjAhslLf1x46tryBYLpOVF5H8WXCzM7Q55D68werffN
	DaibBWXpjc/WDGo6I5wStwCKU4FKttZAnFGxsxYmMOIhsQiI3XiZyh1NKI3h5DYXyQwbRwVtAadYN
	ThIWtWkTgTO7TwEmFtl4SVjXGzzXjXjHE+AWjTrdVY0yAxix9iunwZ5YuVHVbuwXu/CTC9YXrvYQJ
	zZwWwyNxpyw/LjXMUbnnrWjVcS3H5pcH3j8J+/lcdpGPENUKf50X9jYW1w9R3pKHdjK8GwPWbXNXu
	1SG0kQew==;
Received: from mailer.gwdg.de ([134.76.10.26]:39527)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3f7-007d04-2U;
	Sun, 20 Dec 2026 00:16:25 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3f7-00000000MJb-2yrV;
	Sun, 20 Dec 2026 00:16:25 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sun, 20 Dec
 2026 00:16:25 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 2/2] KVM: selftests: Test the sregs round trip with CS.L=1 outside long mode
Date: Sun, 20 Dec 2026 00:16:13 +0100
Message-ID: <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
References: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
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

Get the vCPU into 32-bit protected mode with CS.L=1 in every way the
host supports: RSM to an edited SMRAM state-save area, a nested SVM L2
with CS.L=1, and a nested VMX L2 entered outside IA-32e mode with
CS.L=1.  Then write the registers KVM_GET_SREGS returned back to the
same vCPU and to a new one, and check that CS.L=1 and EFER.LMA=0 stick.
Without the previous patch, KVM_SET_SREGS fails with -EINVAL.

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/sregs_roundtrip_test.c  | 271 ++++++++++++++++++
 2 files changed, 272 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..0efa43d5ce80 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -124,6 +124,7 @@ TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
 TEST_GEN_PROGS_x86 += x86/save_restore_pf_stress_test
 TEST_GEN_PROGS_x86 += x86/set_boot_cpu_id
 TEST_GEN_PROGS_x86 += x86/set_sregs_test
+TEST_GEN_PROGS_x86 += x86/sregs_roundtrip_test
 TEST_GEN_PROGS_x86 += x86/smaller_maxphyaddr_emulation_test
 TEST_GEN_PROGS_x86 += x86/smm_test
 TEST_GEN_PROGS_x86 += x86/state_test
diff --git a/tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c b/tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c
new file mode 100644
index 000000000000..e4b7438b7683
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c
@@ -0,0 +1,271 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Verify that KVM_SET_SREGS accepts what KVM_GET_SREGS returns while the
+ * guest runs outside 64-bit mode with CS.L=1.  The CPU ignores CS.L outside
+ * 64-bit mode, and a guest can get there in several ways:
+ *
+ *  - RSM to a state-save area with EFER.LMA=0 and CS.L=1 (the test edits
+ *    SMRAM from userspace while the vCPU is in SMM);
+ *  - nested SVM: L1 runs a 32-bit protected-mode L2 whose CS has L=1;
+ *  - nested VMX: L1 enters an L2 that isn't in IA-32e mode but keeps a CS
+ *    with L=1 (the L2 is entered in the HLT activity state).
+ *
+ * In each case, write the registers back to the same vCPU, and to a new
+ * vCPU as a migration target would, and read them back.
+ */
+#include <signal.h>
+#include <string.h>
+#include <sys/time.h>
+
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "smm.h"
+#include "svm_util.h"
+#include "vmx.h"
+
+#define SMRAM_GPA	0x1000000
+#define SYNC_PORT	0x0e
+#define PROBE_PORT	0xe0
+#define GUEST_ACTIVITY_HLT	1
+
+enum test_mode { TEST_RSM, TEST_SVM, TEST_VMX };
+
+static const char * const mode_name[] = { "RSM", "nested SVM", "nested VMX" };
+
+static u8 smi_handler[] = {
+	0xb0, 0xfe,		/* mov $0xfe, %al */
+	0xe4, SYNC_PORT,	/* in $SYNC_PORT, %al: userspace edits SMRAM */
+	0x0f, 0xaa,		/* rsm */
+};
+
+/* 32-bit code at a GPA below 4 GiB: in $PROBE_PORT, %al; jmp . */
+static const u8 code32[] = { 0xe4, PROBE_PORT, 0xeb, 0xfe };
+
+/* struct kvm_smm_seg_state_64 */
+struct smm_seg64 {
+	u16 selector;
+	u16 attributes;
+	u32 limit;
+	u64 base;
+};
+
+static void l1_rsm_code(void)
+{
+	GUEST_SYNC(1);
+	GUEST_FAIL("Returned to 64-bit code after RSM");
+}
+
+static void l1_svm_code(struct svm_test_data *svm, u64 code_gpa)
+{
+	struct vmcb_save_area *save = &svm->vmcb->save;
+	struct vmcb_seg *data_segs[] = { &save->ds, &save->es, &save->ss };
+	u16 data_attrib = 3 | SVM_SELECTOR_S_MASK | SVM_SELECTOR_P_MASK |
+			  SVM_SELECTOR_DB_MASK | SVM_SELECTOR_G_MASK;
+	int i;
+
+	generic_svm_setup(svm, NULL);
+	save->efer = EFER_SVME;
+	save->cr0 = X86_CR0_PE | X86_CR0_ET;
+	save->cr4 = 0;
+	save->cr3 = 0;
+	/* A code segment with L=1 and D=0, flat 32-bit data segments. */
+	save->cs = (struct vmcb_seg){ 8, 0xb | SVM_SELECTOR_S_MASK | SVM_SELECTOR_P_MASK |
+					 SVM_SELECTOR_L_MASK | SVM_SELECTOR_G_MASK,
+				      0xffffffff, 0 };
+	for (i = 0; i < ARRAY_SIZE(data_segs); i++)
+		*data_segs[i] = (struct vmcb_seg){ 0x10, data_attrib, 0xffffffff, 0 };
+	save->rip = code_gpa;
+	/* run_guest() loads RFLAGS from guest_regs. */
+	guest_regs.rflags = X86_EFLAGS_FIXED;
+	run_guest(svm->vmcb, svm->vmcb_gpa);
+	GUEST_FAIL("L2 exited to L1, exit code 0x%lx", svm->vmcb->control.exit_code);
+}
+
+static void l1_vmx_code(struct vmx_pages *vmx_pages)
+{
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, NULL);
+	vmwrite(VM_ENTRY_CONTROLS, vmread(VM_ENTRY_CONTROLS) & ~VM_ENTRY_IA32E_MODE);
+	vmwrite(GUEST_IA32_EFER, vmread(GUEST_IA32_EFER) & ~(EFER_LMA | EFER_LME));
+	vmwrite(GUEST_CR4, vmread(GUEST_CR4) & ~(X86_CR4_PAE | X86_CR4_PCIDE | X86_CR4_LA57));
+	/* L2 runs no code; GUEST_CS_AR_BYTES keeps L=1, D=0. */
+	vmwrite(GUEST_ACTIVITY_STATE, GUEST_ACTIVITY_HLT);
+	vmlaunch();
+	GUEST_FAIL("L2 exited to L1, exit reason 0x%lx", vmread(VM_EXIT_REASON));
+}
+
+static void sigalrm_handler(int sig)
+{
+}
+
+static void edit_smram(struct kvm_vm *vm, u64 code_gpa)
+{
+	/* Offsets in struct kvm_smram_state_64. */
+	u8 *save = addr_gpa2hva(vm, SMRAM_GPA + 0xfe00);
+	struct smm_seg64 *segs = (struct smm_seg64 *)save;	/* ES, CS, SS, DS, FS, GS */
+	u64 *efer = (u64 *)(save + 0xd0);
+	u64 *cr4 = (u64 *)(save + 0x148), *cr3 = cr4 + 1, *cr0 = cr4 + 2;
+	u64 *rflags = cr4 + 5, *rip = cr4 + 6;
+	int i;
+
+	TEST_ASSERT(*rip, "SMRAM state-save area not at the expected offset");
+	*efer = 0;
+	*cr0 = X86_CR0_PE | X86_CR0_ET;
+	*cr4 = 0;
+	*cr3 = 0;
+	*rflags = 2;
+	*rip = code_gpa;
+	/* Type, S, DPL, P in bits 0-7; AVL, L, D, G in bits 12-15. */
+	for (i = 0; i < 6; i++)
+		segs[i] = (struct smm_seg64){ 0x10, 0x3 | 0x10 | 0x80 | 0x4000 | 0x8000,
+					      0xffffffff, 0 };
+	segs[1] = (struct smm_seg64){ 8, 0xb | 0x10 | 0x80 | 0x2000 | 0x8000, 0xffffffff, 0 };
+}
+
+static void run_to_cs_l_outside_long_mode(struct kvm_vm *vm, struct kvm_vcpu *vcpu,
+					  enum test_mode mode, u64 code_gpa)
+{
+	struct ucall uc;
+
+	if (mode == TEST_VMX) {
+		struct itimerval timer = {
+			.it_interval = { .tv_usec = 100 * 1000 },
+			.it_value = { .tv_usec = 100 * 1000 },
+		};
+		struct sigaction sa = { .sa_handler = sigalrm_handler };
+		static u8 buf[16384] __aligned(8);
+		struct kvm_nested_state *state = (void *)buf;
+		int i, r;
+
+		/*
+		 * L2 is entered in HLT, i.e. KVM_RUN returns only on a signal.  A
+		 * repeating timer keeps a signal that arrives before KVM_RUN from
+		 * hanging the test; retry until the vCPU is in L2.
+		 */
+		sigaction(SIGALRM, &sa, NULL);
+		setitimer(ITIMER_REAL, &timer, NULL);
+		for (i = 0; i < 20; i++) {
+			r = __vcpu_run(vcpu);
+			if (!r && get_ucall(vcpu, &uc) == UCALL_ABORT)
+				REPORT_GUEST_ASSERT(uc);
+			TEST_ASSERT(r && errno == EINTR,
+				    "Expected KVM_RUN to block in L2, r = %d, errno = %d",
+				    r, errno);
+
+			state->size = sizeof(buf);
+			vcpu_nested_state_get(vcpu, state);
+			if (state->flags & KVM_STATE_NESTED_GUEST_MODE)
+				break;
+		}
+		setitimer(ITIMER_REAL, &(struct itimerval){}, NULL);
+		TEST_ASSERT(state->flags & KVM_STATE_NESTED_GUEST_MODE, "vCPU not in L2");
+		return;
+	}
+
+	for (;;) {
+		vcpu_run(vcpu);
+		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+		if (vcpu->run->io.port == PROBE_PORT)
+			return;
+		if (vcpu->run->io.port == SYNC_PORT) {
+			edit_smram(vm, code_gpa);
+			continue;
+		}
+		switch (get_ucall(vcpu, &uc)) {
+		case UCALL_SYNC:
+			inject_smi(vcpu);
+			break;
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+		default:
+			TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+		}
+	}
+}
+
+static void set_and_check_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
+				const char *which)
+{
+	struct kvm_sregs out;
+	int r;
+
+	r = _vcpu_sregs_set(vcpu, sregs);
+	TEST_ASSERT(!r, "KVM_SET_SREGS (%s vCPU) refused what KVM_GET_SREGS returned, errno = %d",
+		    which, errno);
+
+	vcpu_sregs_get(vcpu, &out);
+	TEST_ASSERT(out.cs.l && !(out.efer & EFER_LMA),
+		    "KVM_SET_SREGS (%s vCPU) lost CS.L=1, EFER.LMA=0 (CS.L=%u, EFER=0x%llx)",
+		    which, out.cs.l, out.efer);
+}
+
+static void test_sregs_roundtrip(enum test_mode mode)
+{
+	void *guest_code[] = { l1_rsm_code, l1_svm_code, l1_vmx_code };
+	struct kvm_vcpu *vcpu, *new_vcpu;
+	struct kvm_vm *vm, *new_vm;
+	struct kvm_sregs sregs;
+	gva_t code_gva, nested_gva;
+	u64 code_gpa;
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code[mode]);
+	code_gva = vm_alloc_page(vm);
+	code_gpa = addr_gva2gpa(vm, code_gva);
+	TEST_ASSERT(code_gpa < BIT_ULL(32), "32-bit code must be below 4 GiB");
+	memcpy(addr_gva2hva(vm, code_gva), code32, sizeof(code32));
+
+	if (mode == TEST_SVM) {
+		vcpu_alloc_svm(vm, &nested_gva);
+		vcpu_args_set(vcpu, 2, nested_gva, code_gpa);
+	} else if (mode == TEST_VMX) {
+		vcpu_alloc_vmx(vm, &nested_gva);
+		vcpu_args_set(vcpu, 1, nested_gva);
+	} else {
+		setup_smram(vm, vcpu, SMRAM_GPA, smi_handler, sizeof(smi_handler));
+	}
+
+	run_to_cs_l_outside_long_mode(vm, vcpu, mode, code_gpa);
+
+	vcpu_sregs_get(vcpu, &sregs);
+	TEST_ASSERT(sregs.cs.l && !(sregs.efer & EFER_LMA),
+		    "Expected CS.L=1 with EFER.LMA=0, got CS.L=%u EFER=0x%llx",
+		    sregs.cs.l, sregs.efer);
+
+	set_and_check_sregs(vcpu, &sregs, "same");
+
+	new_vm = vm_create_with_one_vcpu(&new_vcpu, l1_rsm_code);
+	set_and_check_sregs(new_vcpu, &sregs, "new");
+
+	kvm_vm_free(new_vm);
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	const struct {
+		enum test_mode mode;
+		bool supported;
+		const char *requirement;
+	} tests[] = {
+		{ TEST_RSM, kvm_has_cap(KVM_CAP_X86_SMM), "KVM_CAP_X86_SMM" },
+		{ TEST_SVM, kvm_cpu_has(X86_FEATURE_SVM), "nested SVM" },
+		{ TEST_VMX, kvm_cpu_has(X86_FEATURE_VMX), "nested VMX" },
+	};
+	int i;
+
+	ksft_print_header();
+	ksft_set_plan(ARRAY_SIZE(tests));
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
+		if (!tests[i].supported) {
+			ksft_test_result_skip("CS.L=1 outside long mode via %s: requires %s\n",
+					      mode_name[tests[i].mode], tests[i].requirement);
+			continue;
+		}
+		test_sregs_roundtrip(tests[i].mode);
+		ksft_test_result_pass("CS.L=1 outside long mode via %s\n",
+				      mode_name[tests[i].mode]);
+	}
+	ksft_finished();
+}
-- 
2.34.1

