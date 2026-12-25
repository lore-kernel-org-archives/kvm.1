Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197064;
	b=wQLStKK6NQSxT/Li9UTDy8JPGf0QMh0kV56bQGdmr8U6/dOXgIwgb1lmJi5E6etjDMpe
	 rIFT8cARQqV1Dxm6ez3UyssgGhSVHXj6+pl56guUhXvD6J5Meptg5qMm3ufq/RlIeYjds
	 3xp+k8dUWl37IVtFKO1X/TsKxKlaWYW5ViQH1Vs9YGYdqyGa5MUUcMyhyOgUpWIKjmf4S
	 DKn4MH6OH4j7zxvFFV2dLNJiBq0zn814oylkGoip1e71yMH2HNIpXBg1gpYYXktwLZM9U
	 93b+QaaTlze9+8Y70xIYh7VsAqp4Wxl/CbM931tlbcigEqbkqQ3BJsKPoBdcXAepZBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197064;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=mV7qsIaTDF4EriSNLgAKrg2QHpZG9lXfEVMRszQs3xE=;
	b=K27Pbi4tkf6qw/PwldhyZDxiGg84FoFTuwJ1gpTLSoGN6KvZxEdBklsDDZsiBfuI/Lea
	 KByQ72vjlGGp1OHrJwX0x3Y8/fXym9v47+oj0+K1GEDETQ0qeV8sdWgKYcJlgG2XIW7Ey
	 75LEgj6jZEx6Wo0RUzFTXT0ScfN4Ex1ranSrZqyjQ3sCjO2xNyxTh3Ml2J7y26P+EuHiK
	 I6ncXQDiLfDXtQcCnobEZ+kLLk1MWarRM+IP2hszySYFTLVoZBAhLmNvQm4thK7yKpnYr
	 /mOIOF6YV8ayG5v1fiHa46SPNcr81DZUyGrfcctqoX67/BwjsDiE06vHK4DrnaVGnBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=eZiZdYJp;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBCB606A33C;
	Fri, 25 Dec 2026 11:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EBCB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=eZiZdYJp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=mV7qsIaTDF4EriSNLgAKrg2QHpZG9lXfEVMRszQs3xE=; b=eZiZdYJpdBqPSUvkenMYQqLJ/Y
	nbAZf0GBEoQcFfjsRSJhJZq6YAhg7wXBlalkxWlDB1TzHOYu717bPArmkQQ/KODF7Kj+DrZTYgQgr
	6ZKo/19MvRhskNfj3GYc8KNqfgRVBZxI+XB9TEzUj+EgBgjhrbA/NS+d/gmAMbDF9EJWly/uVFAWK
	q3AyYk24+TxAN8qiyUVpj0moIP1JmbbDhPMg8oJOAo077KkEbTiz7Zg3hBppEoeQPUG4o+xq9rl1F
	NFmS19Ii5km4MsN4RdavUaHzU+BN1YqM0Y2oGID18VbYMLhRGt/XeTA7Ue0uG1BvDSYJrswrjQ3DK
	mKoNNbFQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:45053)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3CQ-009bVo-2U;
	Fri, 25 Dec 2026 12:11:02 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3CQ-000000001Zw-31OK;
	Fri, 25 Dec 2026 12:11:02 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 12:11:02 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>, <yosry@kernel.org>, <jmattson@google.com>
Subject: [PATCH 2/2] KVM: selftests: Test the MMU after a forced nested SVM leave
Date: Fri, 25 Dec 2026 12:10:45 +0100
Message-ID: <20261225111101.4098522-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1798194707.git.amirmohammad.eftekhar@cispa.de>
References: <cover.1798194707.git.amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-GWD-06.um.gwdg.de (10.108.142.59) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Run L2 without nested NPT, force the vCPU out of L2 from userspace, and
then resume L1 at code that touches pages it hasn't touched before.  Do
it with KVM_SET_NESTED_STATE, with KVM_SET_NESTED_STATE after deleting a
memslot while L2 is active (which invalidates and frees L1's old root),
and with KVM_SET_MSRS clearing EFER.SVME where KVM still allows that.  L1
has to make progress in each case.  Without the previous patch it
doesn't.

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../x86/svm_nested_forced_leave_mmu_test.c    | 175 ++++++++++++++++++
 2 files changed, 176 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..1e8b84644794 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -131,6 +131,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_preemption_timer_test
 TEST_GEN_PROGS_x86 += x86/svm_vmcall_test
 TEST_GEN_PROGS_x86 += x86/svm_int_ctl_test
 TEST_GEN_PROGS_x86 += x86/svm_nested_efer_test
+TEST_GEN_PROGS_x86 += x86/svm_nested_forced_leave_mmu_test
 TEST_GEN_PROGS_x86 += x86/svm_nested_shutdown_test
 TEST_GEN_PROGS_x86 += x86/svm_nested_soft_inject_test
 TEST_GEN_PROGS_x86 += x86/svm_nested_vmcb12_gpa
diff --git a/tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_test.c b/tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_test.c
new file mode 100644
index 000000000000..b36a2517ebea
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_test.c
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Verify that forcefully leaving nested SVM, i.e. via svm_leave_nested()
+ * instead of a nested VM-Exit, leaves L1 with a usable MMU.
+ *
+ * L1 runs L2 without nested NPT, so while L2 is active root_mmu has L2's role
+ * and root.  The vCPU is then forced out of L2 from userspace, and L1 resumes
+ * at code that writes pages it has never touched, i.e. that take nested page
+ * faults in L1's context.  If the forced leave doesn't reload the MMU, vmcb01
+ * keeps pointing at the root L1 used before VMRUN while KVM fixes faults in
+ * L2's root, and L1 never makes forward progress.  If every root was
+ * invalidated while L2 ran, the root vmcb01 points at has been freed.
+ */
+#include <signal.h>
+#include <unistd.h>
+
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "svm_util.h"
+
+#define NR_FRESH_PAGES	16
+#define L1_STACK_SIZE	4096
+#define EXTRA_SLOT	10
+#define EXTRA_GPA	0xc0000000ul
+
+enum leave_method {
+	LEAVE_SET_NESTED_STATE,
+	LEAVE_SET_NESTED_STATE_AFTER_ZAP,
+	LEAVE_CLEAR_EFER_SVME,
+	NR_LEAVE_METHODS,
+};
+
+static const char * const leave_method_names[] = {
+	[LEAVE_SET_NESTED_STATE]		= "KVM_SET_NESTED_STATE",
+	[LEAVE_SET_NESTED_STATE_AFTER_ZAP]	= "KVM_SET_NESTED_STATE after a memslot deletion",
+	[LEAVE_CLEAR_EFER_SVME]			= "KVM_SET_MSRS clearing EFER.SVME",
+};
+
+/* Pages L1 doesn't touch until after the forced leave. */
+static u8 fresh[NR_FRESH_PAGES * PAGE_SIZE] __aligned(PAGE_SIZE);
+static u8 l1_stack[L1_STACK_SIZE] __aligned(16);
+
+static void l2_guest_code(void)
+{
+	GUEST_SYNC(1);
+	GUEST_SYNC(2);
+	GUEST_FAIL("L2 resumed after the forced leave");
+}
+
+static void l1_guest_code(struct svm_test_data *svm)
+{
+	generic_svm_setup(svm, l2_guest_code);
+	run_guest(svm->vmcb, svm->vmcb_gpa);
+	GUEST_FAIL("Unexpected exit to L1");
+}
+
+/* Where L1 resumes after the forced leave. */
+static void l1_after_leave(void)
+{
+	int i;
+
+	for (i = 0; i < NR_FRESH_PAGES; i++)
+		WRITE_ONCE(fresh[i * PAGE_SIZE], i + 1);
+	GUEST_DONE();
+}
+
+static void sigalrm_handler(int sig)
+{
+}
+
+static bool force_leave(struct kvm_vcpu *vcpu, enum leave_method method)
+{
+	struct kvm_nested_state state = {
+		.flags = KVM_STATE_NESTED_GIF_SET,
+		.format = KVM_STATE_NESTED_FORMAT_SVM,
+		.size = sizeof(state),
+	};
+
+	if (method == LEAVE_CLEAR_EFER_SVME) {
+		u64 efer = vcpu_get_msr(vcpu, MSR_EFER);
+
+		/* Newer KVM refuses to clear EFER.SVME while L2 is active. */
+		return _vcpu_set_msr(vcpu, MSR_EFER, efer & ~EFER_SVME) == 1;
+	}
+
+	vcpu_nested_state_set(vcpu, &state);
+	return true;
+}
+
+static void test_forced_leave(enum leave_method method)
+{
+	struct sigaction sa = { .sa_handler = sigalrm_handler };
+	bool zap = method == LEAVE_SET_NESTED_STATE_AFTER_ZAP;
+	struct kvm_regs regs;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	gva_t svm_gva;
+	struct ucall uc;
+	int r;
+
+	pr_info("Forced leave via %s\n", leave_method_names[method]);
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	if (zap)
+		vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, EXTRA_GPA,
+					    EXTRA_SLOT, 16, 0);
+	vcpu_alloc_svm(vm, &svm_gva);
+	vcpu_args_set(vcpu, 1, svm_gva);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_SYNC);
+	TEST_ASSERT_EQ(uc.args[1], 1);
+
+	if (zap) {
+		/*
+		 * Invalidate every root while L2 is active, and let L2 run so
+		 * that the vCPU drops its references to them, including to the
+		 * root L1 used before VMRUN.
+		 */
+		vm_mem_region_delete(vm, EXTRA_SLOT);
+		vcpu_run(vcpu);
+		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+		TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_SYNC);
+		TEST_ASSERT_EQ(uc.args[1], 2);
+		/* Give RCU time to free the dropped roots. */
+		usleep(100 * 1000);
+	}
+
+	if (!force_leave(vcpu, method)) {
+		pr_info("    KVM refused the forced leave, skipping\n");
+		kvm_vm_free(vm);
+		return;
+	}
+
+	vcpu_regs_get(vcpu, &regs);
+	regs.rip = (u64)l1_after_leave;
+	regs.rsp = (u64)&l1_stack[L1_STACK_SIZE - 8];
+	regs.rflags = X86_EFLAGS_FIXED;
+	vcpu_regs_set(vcpu, &regs);
+
+	sigaction(SIGALRM, &sa, NULL);
+	alarm(5);
+	r = __vcpu_run(vcpu);
+	alarm(0);
+	TEST_ASSERT(!r || errno != EINTR,
+		    "L1 made no forward progress after a forced leave via %s",
+		    leave_method_names[method]);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	default:
+		TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+	}
+
+	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	enum leave_method method;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM));
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_NESTED_STATE));
+
+	for (method = 0; method < NR_LEAVE_METHODS; method++)
+		test_forced_leave(method);
+
+	return 0;
+}
-- 
2.34.1

