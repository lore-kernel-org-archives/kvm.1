Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695157;
	b=nlx5XVaOIKBCIzDfPFBPx+ZAT+RnSrFPxvyptJhe2zuA1eG7pzkzds7r5CHz6Ldou8KO
	 3mBatF5BEl5FSJc9rTpgPOJgST77VgKdCVtQ3RYUMkt73UpZ+M7vH0UAOGhRvdtPOCFBZ
	 uECathGytEpGAFSvJb2Hp/NuWfMni8wDsMgmCcg7IIRL2Y9NNyIMUoRO2FXEwY2jIwG69
	 MD3UUhdrIO8muETGg9JjwyN9AiZ9CGRAO1Kx5juwpAq3tqzqpElEluRUPTvTCKl0iC+IG
	 RLSzHz3H2zEHynVSGkmERroXQljIFiUhHnQvgVedE03ceD+km4eSIkgKDCvQiUQNbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695157;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=HyYoBPxC4p2ESP0FfPttW7o2PT1sojfyXckmC5lUaWw=;
	b=lM3vjnp0VKQe8ylaFPUcwzbYHGqnu1FRVkkSubXlWPbrlDpuR91qCzICr8j+cciWsBpG
	 9UceU6lRKj0cSv6XTiW8XumLJcQHKB6Z/H5YmsmWx/neiQE3w7p9atovxy3s5elPBAgIZ
	 GQlAAvF8rxsklSwG3YS/zJiGV6mmgz9SL8NpQRnZeyam0QLIo6hO62RWFUdCJAPrMGdi7
	 zmj6733E9Hiho/bqJ/3vCBSAOvul75oMNMJYOCU/lmaGcVIy+5zePpfZF0GzAxjlMlKfY
	 xokJ/pHPfIqOJPwRQmR0KArYLUgo48Dqt6FavHXSbgcCfWfP8eDvDvhbbIE3mKYD3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=pCyeXwQE;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E51D606A332;
	Sat, 19 Dec 2026 15:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E51D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=pCyeXwQE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=HyYoBPxC4p2ESP0FfPttW7o2PT1sojfyXckmC5lUaWw=; b=pCyeXwQEr6wP47bFsVQwvgiWTK
	P4tvp4VZo/RhjosScCI+rcIOIogJA0/FroNnVL2SqW8xkWPrbpn5bSyxEyq2PxWNrCmP4BWWqg93/
	/aZodTmU1A94Qlef9Qtz9Wdgd0p8115uZW8m0IW9NYORD7wovbYyOHl1Mepyyb6G0eeOBnnmg2vU7
	oA+lgqyqXsT2PIFG2Xdh5Ug/hweejWWkWIjJ3gWvZYXPStjKig7KXAs2n+N0idUiZ1h4ja/J2sn6b
	wRLy0RLyn9sItdiJD7G+VZ3E8sjE1rvgyx+qk0Ar9nqUIdjsTQqkpVlXxfjyzYJ+gigNC1wOLE0QY
	8fIAmcYA==;
Received: from mailer.gwdg.de ([134.76.10.26]:49039)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewd0-007ZDD-2r;
	Sat, 19 Dec 2026 16:45:46 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewd0-00000000285-3XoB;
	Sat, 19 Dec 2026 16:45:46 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sat, 19 Dec
 2026 16:45:46 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Test the sregs round trip with CS.L=1 outside long mode
Date: Sat, 19 Dec 2026 16:45:35 +0100
Message-ID: <20261219154535.4082048-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de>
References: <20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-FMZ-07.um.gwdg.de (10.108.142.66) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Get the vCPU into 32-bit protected mode with CS.L=1 in every way the
host supports: RSM to an edited SMRAM state-save area, a nested SVM L2
with CS.L=1, and a nested VMX L2 entered outside IA-32e mode with
CS.L=1.  Then write the registers KVM_GET_SREGS returned back to the
same vCPU and to a new one.  Without the previous patch both writes fail
with -EINVAL.

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/sregs_roundtrip_test.c  | 236 ++++++++++++++++++
 2 files changed, 237 insertions(+)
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
index 000000000000..334f9f6a42e0
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c
@@ -0,0 +1,236 @@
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
+ * vCPU as a migration target would.
+ */
+#include <signal.h>
+#include <string.h>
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
+	int i;
+
+	generic_svm_setup(svm, NULL);
+	save->efer = EFER_SVME;
+	save->cr0 = X86_CR0_PE | X86_CR0_ET;
+	save->cr4 = 0;
+	save->cr3 = 0;
+	/* Type=0xb, S, P, L, G; D=0. */
+	save->cs.selector = 8;
+	save->cs.attrib = 0xb | 0x10 | 0x80 | 0x200 | 0x800;
+	save->cs.base = 0;
+	save->cs.limit = 0xffffffff;
+	/* Type=3, S, P, D, G. */
+	for (i = 0; i < ARRAY_SIZE(data_segs); i++)
+		*data_segs[i] = (struct vmcb_seg){ 0x10, 0x3 | 0x10 | 0x80 | 0x400 | 0x800,
+						   0xffffffff, 0 };
+	save->rip = code_gpa;
+	save->rflags = 2;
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
+		struct sigaction sa = { .sa_handler = sigalrm_handler };
+		static u8 buf[16384] __aligned(8);
+		struct kvm_nested_state *state = (void *)buf;
+		int r;
+
+		/* L2 halts in guest mode, i.e. KVM_RUN returns only on a signal. */
+		sigaction(SIGALRM, &sa, NULL);
+		alarm(1);
+		r = __vcpu_run(vcpu);
+		alarm(0);
+		if (!r && get_ucall(vcpu, &uc) == UCALL_ABORT)
+			REPORT_GUEST_ASSERT(uc);
+		TEST_ASSERT(r && errno == EINTR, "Expected KVM_RUN to block in L2, r = %d", r);
+
+		state->size = sizeof(buf);
+		vcpu_nested_state_get(vcpu, state);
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
+static void test_sregs_roundtrip(enum test_mode mode)
+{
+	void *guest_code[] = { l1_rsm_code, l1_svm_code, l1_vmx_code };
+	struct kvm_vcpu *vcpu, *new_vcpu;
+	struct kvm_vm *vm, *new_vm;
+	struct kvm_sregs sregs;
+	gva_t code_gva, nested_gva;
+	u64 code_gpa;
+	int r;
+
+	pr_info("Testing CS.L=1 outside long mode via %s\n", mode_name[mode]);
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
+	r = _vcpu_sregs_set(vcpu, &sregs);
+	TEST_ASSERT(!r, "KVM_SET_SREGS refused the registers KVM_GET_SREGS returned, errno = %d",
+		    errno);
+
+	new_vm = vm_create_with_one_vcpu(&new_vcpu, l1_rsm_code);
+	r = _vcpu_sregs_set(new_vcpu, &sregs);
+	TEST_ASSERT(!r, "KVM_SET_SREGS on a new vCPU refused the registers, errno = %d", errno);
+
+	kvm_vm_free(new_vm);
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	bool has_smm = kvm_has_cap(KVM_CAP_X86_SMM);
+	bool has_svm = kvm_cpu_has(X86_FEATURE_SVM);
+	bool has_vmx = kvm_cpu_has(X86_FEATURE_VMX);
+
+	TEST_REQUIRE(has_smm || has_svm || has_vmx);
+
+	if (has_smm)
+		test_sregs_roundtrip(TEST_RSM);
+	if (has_svm)
+		test_sregs_roundtrip(TEST_SVM);
+	if (has_vmx)
+		test_sregs_roundtrip(TEST_VMX);
+
+	return 0;
+}
-- 
2.34.1

