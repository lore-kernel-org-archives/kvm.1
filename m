Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589476;
	b=htfNN+fTMG8iZNwNMY7QOjvjHoQz6RXq1oIXlsLdz/0R27SAeDn55yeT9TiYR+0A6bOR
	 Gr9aDCAIOzAYq3uy4INdAUCLOkOzm6Lh1u6o/z0w/qql6i5065xQuYI2ET8iVwT2RC1aK
	 YG81Xml11n0R6i/XSUqvDX5+Ox/O7u2gnMoj9NVLx3gZqJroV9wspcsyDZGXex9BpFPF8
	 47mfRf+pYnD5/QohiqqAyTM1kmsBJFTewt48oYCSSlgWJaQZlXH1YKwUnq8cRGJGe9k0m
	 WGs/lbyuSR4empfh/gvwczqe0D14naRghs+wyvFpM0xFwfrzc1OnGw4lusZEzHjycdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589476;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b7uCPXNI7qVx6WQnLgVdjNxxu1I9j3eLyX6EMc4gKEU=;
	b=mCWVnKbGOGD+i78UV8s41LTXgw3ErxFprX2ww3+0aQx4vZXhcY3Ui9Ag6zsvgBttSmPb
	 9gLN7/eVyz8eqzg5Xhd6Szn2zA5j2e0HzyJFqXXZeOj7BgyiWABssteK0AHr5AF6sAjbr
	 bo+fyWLRZ5gV3cplXYMaU4mb8KXQoXU2T905EYN5o+S8cfoV3oXNNeauJtsLy6653ijqa
	 Eorfx3RAiNbYoE9zkGwkZtvFjj/N+hjsY0mIJyjiXpMemMN78Nbc2apYmvx0JEKWTE2pI
	 lLzFOU9SXb9U2Qr9ACKnZGVKAJ69aOAjmb3iNg/rGt/c+E0ZcrJLEp+Fy7s5TVyc69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=U0X4WCJC;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148E6606A696;
	Wed, 30 Dec 2026 00:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148E6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=U0X4WCJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=b7uCPXNI7qVx6WQnLgVdjNxxu1I9j3eLyX6EMc4gKEU=; b=U0X4WCJCfsZE
	qPfpHVi3BJXWo6qxkcl3CqDYi5LzHVAtpwxfWnOnV2aawRmG/TxiCYjhcbxiogUNTICZ9PG2GMVFH
	inFgl4B4aKA2A4UATjrIZv6ERdBfV1hZLizb9C82Hg2avg2yXGnfFmG2p/5GD4HDRGPc1Kr1FcQBT
	G1vC7FSB0LKDKpDM0j8S+TMLcI/j9PuA86nu0LzYp8twXBtH771KXEPr6+8Y4Obf9+Iag3dMeQ7VZ
	qEF2l8ZMqiwSPKFoAbibhU9UJ+zVgBTaSSAWT0LCfPlMo/epy3E/7fHQVVbHv1KHIhvyuD+/hV5TB
	oKduPHEp/7q4f3RZrb8MNw==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xihGy-003fCM-14;
	Wed, 30 Dec 2026 01:10:43 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Makarand Sonare <makarandsonare@google.com>,
	Jim Mattson <jmattson@google.com>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/2] KVM: selftests: Test restoring an already expired VMX-preemption timer
Date: Wed, 30 Dec 2026 02:10:30 +0200
Message-ID: <20261230001043.484219-3-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230001043.484219-1-eva.kurchatova@virtuozzo.com>
References: <20261230001043.484219-1-eva.kurchatova@virtuozzo.com>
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

Add a test that runs L2 with the VMX-preemption timer set to its maximum
value, uses KVM_SET_NESTED_STATE to move the saved deadline back to L2's
VM-Enter, i.e. into the past, and verifies that L1 gets a
VMX-preemption timer exit with L2's RIP unchanged, i.e. before L2
executes another instruction.

Without "KVM: nVMX: Expire a VMX-preemption timer whose deadline has
passed", KVM arms the hrtimer with a bogus timeout of up to an hour or
more and L2 runs on, which the test reports as a guest failure.
---
 tools/testing/selftests/kvm/Makefile.kvm      |  1 +
 .../x86/vmx_preemption_timer_expired_test.c   | 91 +++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_preemption_timer_expired_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..2a30ceeba55c 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -128,6 +128,7 @@ TEST_GEN_PROGS_x86 += x86/smaller_maxphyaddr_emulation_test
 TEST_GEN_PROGS_x86 += x86/smm_test
 TEST_GEN_PROGS_x86 += x86/state_test
 TEST_GEN_PROGS_x86 += x86/vmx_preemption_timer_test
+TEST_GEN_PROGS_x86 += x86/vmx_preemption_timer_expired_test
 TEST_GEN_PROGS_x86 += x86/svm_vmcall_test
 TEST_GEN_PROGS_x86 += x86/svm_int_ctl_test
 TEST_GEN_PROGS_x86 += x86/svm_nested_efer_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_preemption_timer_expired_test.c b/tools/testing/selftests/kvm/x86/vmx_preemption_timer_expired_test.c
new file mode 100644
index 000000000000..93515c51dbb1
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_preemption_timer_expired_test.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Verify that a VMX-preemption timer whose deadline has already passed when
+ * KVM_SET_NESTED_STATE restores it expires before L2 executes an instruction.
+ */
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "vmx.h"
+
+/* The maximum timer value, so that the timer won't expire during the test. */
+#define PREEMPTION_TIMER_VALUE	0xffffffffull
+
+static u64 l2_rip;
+
+static void l2_guest_code(void)
+{
+	GUEST_SYNC(1);
+	GUEST_FAIL("L2 ran after its VMX-preemption timer deadline passed");
+}
+
+static void l1_guest_code(struct vmx_pages *vmx_pages)
+{
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, l2_guest_code);
+
+	vmwrite(PIN_BASED_VM_EXEC_CONTROL,
+		vmread(PIN_BASED_VM_EXEC_CONTROL) | PIN_BASED_VMX_PREEMPTION_TIMER);
+	vmwrite(VMX_PREEMPTION_TIMER_VALUE, PREEMPTION_TIMER_VALUE);
+
+	vmlaunch();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_PREEMPTION_TIMER);
+	GUEST_ASSERT_EQ(vmread(GUEST_RIP), l2_rip);
+	GUEST_DONE();
+}
+
+static void run_vcpu(struct kvm_vcpu *vcpu, u64 expected_ucall)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	if (get_ucall(vcpu, &uc) == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(uc.cmd, expected_ucall);
+}
+
+int main(int argc, char *argv[])
+{
+	struct kvm_nested_state *state;
+	struct kvm_regs regs;
+	struct kvm_vcpu *vcpu;
+	gva_t vmx_pages_gva;
+	struct kvm_vm *vm;
+	int state_size;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE((kvm_get_feature_msr(MSR_IA32_VMX_TRUE_PINBASED_CTLS) >> 32) &
+		     PIN_BASED_VMX_PREEMPTION_TIMER);
+	state_size = kvm_check_cap(KVM_CAP_NESTED_STATE);
+	TEST_REQUIRE(state_size);
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	vcpu_args_set(vcpu, 1, vmx_pages_gva);
+
+	/* L1 checks that L2 didn't get past the instruction after its ucall. */
+	run_vcpu(vcpu, UCALL_SYNC);
+	vcpu_regs_get(vcpu, &regs);
+	l2_rip = regs.rip;
+	sync_global_to_guest(vm, l2_rip);
+
+	state = calloc(1, state_size);
+	TEST_ASSERT(state, "Failed to allocate the nested state");
+	state->size = state_size;
+	vcpu_nested_state_get(vcpu, state);
+	TEST_ASSERT(state->hdr.vmx.flags & KVM_STATE_VMX_PREEMPTION_TIMER_DEADLINE,
+		    "KVM did not save a VMX-preemption timer deadline");
+
+	/* Move the deadline back to L2's VM-Enter, i.e. into the past. */
+	state->hdr.vmx.preemption_timer_deadline -= PREEMPTION_TIMER_VALUE;
+	vcpu_nested_state_set(vcpu, state);
+
+	run_vcpu(vcpu, UCALL_DONE);
+
+	free(state);
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.98.0

