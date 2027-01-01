Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840097;
	b=tJ8z4gnu4DBffd7x1Vn/FMd7l7+WDM4Y3vVAXic5jvH9YC5Oajnth8tR3LPWczO6/8dJ
	 UoDMPX3sDsuRzM+D9qjd4DVwHa3ZVeIjKF32we11mLj5BEmiJQLGNnACXwmW0RXU9b2lQ
	 vTO5LimXBH8oPfzyybhb6ZPcdIoHae6DYvZHeP1U8RQPrPC7mMt1kOitARMUraAPIGtPF
	 3rlmaDRkteXS+M3WMMPSb5hFp0JoJp+mbkpD4GLL5ZV5mVU4Z9kba489I56Osu00GIdzZ
	 2mLUHDr1lVBpeLYuRf9SbhoTQfJ2yGCE2xAV1o8n9sbxNjgaioFbgwqkerQmhV3r6gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840097;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hFOCu36A+/wP7ZuDHYQ8lWeQ3EuDQF5hEO65JGs7vUQ=;
	b=DVLWAR1pga/1/nFOOwl8oEi8YocVflI7pDbZbli2JDXmLldrdzzGqkKmsdVJU57glLzv
	 CrY0RGR2af0Z7qTVmYgE92QPvhYklxanCtXIAS6Z+1K7ZWT6eSkzJ5xc2/IixA/9xLXp3
	 FK0N8io5v5d/VnIc3RQAB/mY5MHvBBPPVKa3g+JjbTgXjXbujhLCdlJZbB+DAFw3eLTsq
	 N1Gk2WL9ediei7tq2PH5b9p0Ybvt4Rkbr6fua4B7Gn9K57YzXfYKxUWT41S0Mh8IHhm5P
	 bkuf866w9typJMjsZbXuk0QpBx+D7WOOUv+2Xhc0cs2BBGDUw/DL60uiF/sBVvvWMNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV7rYdSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648CD606A693;
	Fri,  1 Jan 2027 21:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV7rYdSZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798840097;
	b=dclf6JbBMawbRKsodgUX076hF2PwyAaZS4zGLcXOd0+uIjxUlPeXJUzvjr3fw6aZQnzi
	 ZEt6cC2PXLyd8EvsShiJ7YW3FMFmFLmLcrXAomx+48iLJHT309HrbKQR0RqZKLQRJO/QQ
	 bla92U3awKy+QiItnWZwNpAAF3oy+FEV61SZhlbMFlapvnAvjR3CrYujkMNf0yD6R4b13
	 7J0v8djjO5F3Zhil89qwDrRcYw6atvMgeIQffOgxyeTrlm+17w8ngZIJkLJ8HwQCMHEOG
	 VvefAOocsmBHI7taksoP9ysXc2rdbvg63/YgTlAjY+HTFF2yalGgja5aW8VmqXWfO+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798840097;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hFOCu36A+/wP7ZuDHYQ8lWeQ3EuDQF5hEO65JGs7vUQ=;
	b=hQJlGGHhatEDTqwF2nA7IV2KTs1pabU7wy7jnDPTgMaRy+pcvGWs3yoZqiduPVUezn25
	 R7v6ABnXbyreWxv07OS3fI+HFCyD5PcDp8Ms+OE8gL6zLoVM5bfPOuqJ8oVVG7uzNwMWb
	 KLhUI8WJpvpwO/cY913PtYzX+6UK7/0AFHg1Xo7MA79yUh5sezoxIa51S3YEsPT+iUcwB
	 gsbDVoKl4oOkZXVDzO3bhYPwEn1C1zfHWf8WbOCjg/LjD3ymFzOxyCHfGZFPSbD30UsEC
	 VXfATndBL7w5CqrMa4ZZYfmqR71HIKHkSZvAOVeyjYa5hpGr8VmKCloNYXsUbzJOIkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C93E1F000D0;
	Fri,  1 Jan 2027 21:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798840097;
	bh=hFOCu36A+/wP7ZuDHYQ8lWeQ3EuDQF5hEO65JGs7vUQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GV7rYdSZXhgjxzoSkL+EfkUoMnanMdBqBvWgrTzVLYSVj4l8WQfpue/HYSclzHGyr
	 g0G4Jq1nYAShD1VRr7PeMMumiz7R4N09nr1s42KX5Ex8mNjlJSeeIRO5xa+uIoCmfm
	 scvh4uajs/KdjhXKQLc49BAxn8G+a18K+dBEcT1tCl7r6rh8+PwMS4zV9E2TDqFYyc
	 UeSOK7PQoU3WuOB1VZNqGj4RTEMM91fai7OP4P6qbr6OVIAQE90b5k6GObyJlhn+5L
	 bu6W+Ig+AvX6vbiHmWm4t+spvDrSdKdHTSCXD+yXEk+/5gn5gFpAgAOjPObOWc5ULi
	 1VEQMP9qifpHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A33E551EA;
	Fri,  1 Jan 2027 21:48:16 +0000 (UTC)
From: Chenrui Zhang via B4 Relay <devnull+zzhou5797.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:46:02 +0100
Subject: [PATCH 2/2] KVM: selftests: Add nested VMX Pause-Loop Exiting test
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-s2-send-v1-2-2622d92a7641@gmail.com>
References: <20270101-s2-send-v1-0-2622d92a7641@gmail.com>
In-Reply-To: <20270101-s2-send-v1-0-2622d92a7641@gmail.com>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Chenrui Zhang <zzhou5797@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798839960; l=6504;
 i=zzhou5797@gmail.com; h=from:subject:message-id;
 bh=9cS9/EFVHUr4XInxa5o2Y1eaYBzqML3sEkTcHSkTkd0=;
 b=7J68XSkLET6MZJLOYxALsqQLIyndOAE0Rk+G99S/IO4pAm17h9/iMJHrrO5D/Knzy27VFfmw6
 hp/dPwFrAcYCQcoyEw0u4pwiS3uBIhOyRlbAQZIj6rg9Bi9M9kAcvGG
X-Developer-Key: i=zzhou5797@gmail.com; a=ed25519;
 pk=lYObAy4s7Qrka8qQxVL+lip89k4vbt2ppKqA+L3XZYg=
X-Endpoint-Received: by B4 Relay for zzhou5797@gmail.com/default with
 auth_id=2022
X-Original-From: Chenrui Zhang <zzhou5797@gmail.com>
Reply-To: zzhou5797@gmail.com
Content-Transfer-Encoding: 7bit

From: Chenrui Zhang <zzhou5797@gmail.com>

Add a nested VMX selftest verifying:
- PLE_GAP / PLE_WINDOW VMWRITE/VMREAD and hardware PLE VM-exits
  (EXIT_REASON_PAUSE_INSTRUCTION) from an L2 PAUSE loop with
  CPU_BASED_PAUSE_EXITING cleared.
- Preservation across KVM_GET_NESTED_STATE / KVM_SET_NESTED_STATE both
  in L1 root mode and while L2 is active in non-root mode (rebuilding
  vmcs02 PLE state from restored vmcs12).
- No spurious PAUSE VM-exits reflected to L1 once L1 disables
  SECONDARY_EXEC_PAUSE_LOOP_EXITING, allowing L2 to complete the loop
  and exit cleanly on VMCALL.

Signed-off-by: Chenrui Zhang <zzhou5797@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/vmx_nested_ple_test.c        | 144 +++++++++++++++++++++
 2 files changed, 145 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cd..0daee4157 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -148,6 +148,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
+TEST_GEN_PROGS_x86 += x86/vmx_nested_ple_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
 TEST_GEN_PROGS_x86 += x86/xapic_ipi_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_ple_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_ple_test.c
new file mode 100644
index 000000000..adc7f15ca
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_ple_test.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Test nested VMX Pause-Loop Exiting (PLE):
+ * - PLE_GAP / PLE_WINDOW VMWRITE/VMREAD and hardware PLE VM-exits with
+ *   CPU_BASED_PAUSE_EXITING cleared.
+ * - Preservation across KVM_GET_NESTED_STATE / KVM_SET_NESTED_STATE both
+ *   in L1 root mode and while L2 is active in non-root mode.
+ * - Clean completion of an L2 PAUSE loop to VMCALL when L1 disables PLE.
+ */
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "vmx.h"
+
+/*
+ * Use a gap well above the latency of a single PAUSE (which is ~140 cycles
+ * on some CPUs, e.g. Skylake) so that back-to-back PAUSEs are always
+ * considered part of the same loop, and a tiny window so that PLE triggers
+ * almost immediately whenever L1 enables it.
+ */
+#define TEST_PLE_GAP		4096u
+#define TEST_PLE_WINDOW		16u
+#define PAUSE_LOOP_ITERS	100000
+
+static void l2_guest_code(void)
+{
+	int i;
+
+	/* Stages 1-3: PLE enabled, L1 save/restore, then PLE disabled. */
+	for (i = 0; i < PAUSE_LOOP_ITERS; i++)
+		cpu_relax();
+	vmcall();
+
+	/* Stage 4: save/restore while L2 is active, then trigger PLE. */
+	GUEST_SYNC(2);
+	for (i = 0; i < PAUSE_LOOP_ITERS; i++)
+		cpu_relax();
+	vmcall();
+}
+
+static void l1_guest_code(struct vmx_pages *vmx_pages)
+{
+	u32 cpu_ctrl, sec_ctrl;
+
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, l2_guest_code);
+
+	/* Ensure unconditional PAUSE exiting is off so PLE must fire. */
+	cpu_ctrl = vmread(CPU_BASED_VM_EXEC_CONTROL) & ~CPU_BASED_PAUSE_EXITING;
+	cpu_ctrl |= CPU_BASED_ACTIVATE_SECONDARY_CONTROLS;
+	sec_ctrl = vmread(SECONDARY_VM_EXEC_CONTROL) |
+		   SECONDARY_EXEC_PAUSE_LOOP_EXITING;
+
+	vmwrite(CPU_BASED_VM_EXEC_CONTROL, cpu_ctrl);
+	vmwrite(SECONDARY_VM_EXEC_CONTROL, sec_ctrl);
+
+	/* Verify full 32-bit round-trip (including bit 31) without sign extension. */
+	vmwrite(PLE_GAP, 0x87654321u);
+	vmwrite(PLE_WINDOW, 0x12345678u);
+	GUEST_ASSERT_EQ(vmread(PLE_GAP), 0x87654321u);
+	GUEST_ASSERT_EQ(vmread(PLE_WINDOW), 0x12345678u);
+
+	vmwrite(PLE_GAP, TEST_PLE_GAP);
+	vmwrite(PLE_WINDOW, TEST_PLE_WINDOW);
+
+	GUEST_ASSERT_EQ(vmread(PLE_GAP), TEST_PLE_GAP);
+	GUEST_ASSERT_EQ(vmread(PLE_WINDOW), TEST_PLE_WINDOW);
+
+	/* Stage 1: L1 enables PLE -> L2 PAUSE loop traps to L1. */
+	vmlaunch();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_PAUSE_INSTRUCTION);
+	vmwrite(GUEST_RIP, vmread(GUEST_RIP) + vmread(VM_EXIT_INSTRUCTION_LEN));
+
+	/* Stage 2: L1 root-mode save/restore, verify PLE fields & PLE exit. */
+	GUEST_SYNC(1);
+	GUEST_ASSERT_EQ(vmread(PLE_GAP), TEST_PLE_GAP);
+	GUEST_ASSERT_EQ(vmread(PLE_WINDOW), TEST_PLE_WINDOW);
+
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_PAUSE_INSTRUCTION);
+	vmwrite(GUEST_RIP, vmread(GUEST_RIP) + vmread(VM_EXIT_INSTRUCTION_LEN));
+
+	/* Stage 3: L1 disables PLE -> L2 finishes loop and hits VMCALL. */
+	vmwrite(SECONDARY_VM_EXEC_CONTROL,
+		sec_ctrl & ~SECONDARY_EXEC_PAUSE_LOOP_EXITING);
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_VMCALL);
+	vmwrite(GUEST_RIP, vmread(GUEST_RIP) + vmread(VM_EXIT_INSTRUCTION_LEN));
+
+	/* Stage 4: Re-enable PLE; L2 triggers save/restore in non-root mode. */
+	vmwrite(SECONDARY_VM_EXEC_CONTROL, sec_ctrl);
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_PAUSE_INSTRUCTION);
+	GUEST_ASSERT_EQ(vmread(PLE_GAP), TEST_PLE_GAP);
+	GUEST_ASSERT_EQ(vmread(PLE_WINDOW), TEST_PLE_WINDOW);
+	GUEST_DONE();
+}
+
+int main(int argc, char *argv[])
+{
+	struct kvm_x86_state *state;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	gva_t vmx_pages_gva;
+	struct ucall uc;
+	int expected_stage = 1;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_NESTED_STATE));
+	TEST_REQUIRE(kvm_cpu_has_secondary_exec_control(SECONDARY_EXEC_PAUSE_LOOP_EXITING));
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	vcpu_args_set(vcpu, 1, vmx_pages_gva);
+
+	for (;;) {
+		vcpu_run(vcpu);
+		TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+		switch (get_ucall(vcpu, &uc)) {
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			/* NOT REACHED */
+		case UCALL_SYNC:
+			TEST_ASSERT_EQ(uc.args[1], expected_stage++);
+			state = vcpu_save_state(vcpu);
+			kvm_vm_release(vm);
+			vcpu = vm_recreate_with_one_vcpu(vm);
+			vcpu_load_state(vcpu, state);
+			kvm_x86_state_cleanup(state);
+			break;
+		case UCALL_DONE:
+			TEST_ASSERT_EQ(expected_stage, 3);
+			goto done;
+		default:
+			TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+		}
+	}
+
+done:
+	kvm_vm_free(vm);
+	return 0;
+}

-- 
2.56.1


