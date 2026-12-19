Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695173;
	b=rNAd32He1ydn1h/qO3KKgJLzkLBPToxBJBGUkcPZUHnbLH10vhwUlEvDdrwtl7zdxlrw
	 bEV8Q43ZSqbcZ8rUp8LUEJqgWeAvKZiot9JxcvMyCUxSIJxTcBJmMG8/KAVR5LDcVt+PT
	 ZdSa+KU9mhz923u6kyYLALOMHpK4+HGXIuYKRiV44cbxQPTWrEE4pTjk1NqkOPBhwqkqL
	 S3P6wnxKbIASp3HUzIcT7h8x1Vvv7QbVE9MsX/3Aqbx4OrfKv+NuH3eOAwJqedNQnlvZQ
	 m1+bFnZ2UU8HzlMJtx1hT/0cKuxMjtgDqeKUOKQWgzKI2Zx3LW/iSx9gF46/8mS3E6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695173;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=5+MYofzNl62flb69e+/TnNTWs6JYJnLQoM5leiDN1X4=;
	b=sPSq0NABcYjGPz2YGLumiE1Gvt85HkmdnhG46O+m8/vs9UF6LQbVntMy5xbVJPDB+jtf
	 0zR2klSg8CWd9pq5dbsbFtMHGq7HSRTdFT+buGDxv32AOZ3pW1E3UcKTzAufnsmslQWkJ
	 hKnDkjDDNWfh6O1+WckZcjf9LcrlXMKtO2dFv1Re98q+tmcitZM3Jj6et44ja2J9nIOh0
	 S6L3dKYHsfzlgRQaGU+Ob42crKnENfboihU6BS4ZbgCbgr4QrH/OYW6IFbObxv6MMmEuM
	 ia0U/A37DO6QoE9pfdSFsMeFeM7b0dNIx/nUScL3XpmMPEbgkpx/dIo7KaKx3jZ8tiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Wa0z5wd6;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39193606A333;
	Sat, 19 Dec 2026 15:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39193606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Wa0z5wd6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=5+MYofzNl62flb69e+/TnNTWs6JYJnLQoM5leiDN1X4=; b=Wa0z5wd6rv4szkmhP62ux4IF8E
	AcO9wpc2YOspixNiCLZm1E49wLyoNdyiYPKS+zT79SLREHI9grVIGPOV2NA2rzTm7S1KpFljDnAPN
	S5CwaoSgvi5hR8idy5V1EwTv4c5UgLe/FAPAnk13YDp0ETen78b9XpGpdwKw1Pr6t2CU1H09vhphO
	r2RQG4HtI9EOiaElAQ9ckRTXdl5ZWmkLgCd/eGQPtR0CLHmJhng3Rm/qWydKO4xd3g316g1ld8IXK
	WYG+dSP01ALDCzpwBqCfcEwz3/e/HvgoI1OjYoWdck2Ue0aqfvpGLPef3xtfC9IQXPBIr0xbhajgM
	kuGEd/Yw==;
Received: from mailer.gwdg.de ([134.76.10.26]:43457)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdJ-007ZDp-1u;
	Sat, 19 Dec 2026 16:46:05 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdJ-000000002C3-2Inj;
	Sat, 19 Dec 2026 16:46:05 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 19 Dec
 2026 16:46:05 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Test KVM_GET_MP_STATE with an L2 I/O completion pending
Date: Sat, 19 Dec 2026 16:45:54 +0100
Message-ID: <20261219154554.4082373-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219154554.4082373-1-amirmohammad.eftekhar@cispa.de>
References: <20261219154554.4082373-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: mbx19-fmz-01.um.gwdg.de (10.108.142.52) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

L2 does a REP INSL from a port that exits to userspace.  While vCPU0 is
out of KVM_RUN, vCPU1 sends it an INIT, and userspace calls
KVM_GET_MP_STATE before completing the I/O.  The INSL has to complete in
L2, and L1 should then get the INIT VM-Exit.  Without the previous
patch, L2's next instruction runs in L1's context.

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/vmx_get_mpstate_pending_io_test.c | 102 ++++++++++++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_get_mpstate_pending_io_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..af626a0899b8 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -145,6 +145,7 @@ TEST_GEN_PROGS_x86 += x86/userspace_msr_exit_test
 TEST_GEN_PROGS_x86 += x86/vmx_apic_access_test
 TEST_GEN_PROGS_x86 += x86/vmx_apicv_updates_test
 TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
+TEST_GEN_PROGS_x86 += x86/vmx_get_mpstate_pending_io_test
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_get_mpstate_pending_io_test.c b/tools/testing/selftests/kvm/x86/vmx_get_mpstate_pending_io_test.c
new file mode 100644
index 000000000000..14296e59d1eb
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_get_mpstate_pending_io_test.c
@@ -0,0 +1,102 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * KVM_GET_MP_STATE must not change which context completes an instruction
+ * that is waiting for userspace.
+ *
+ * L2 executes REP INSL from a port that exits to userspace.  While the vCPU
+ * is out of KVM_RUN, another vCPU sends it an INIT, and userspace calls
+ * KVM_GET_MP_STATE (as QEMU does whenever it syncs register state).  When
+ * userspace then completes the I/O, the INSL must finish in L2 and L1 must
+ * then see the INIT VM-Exit.  KVM used to process the INIT inside
+ * KVM_GET_MP_STATE, i.e. synthesize the nested VM-Exit before the
+ * completion, so that the completion ran in L1's context: L1 resumed at
+ * L2's next instruction.
+ */
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "apic.h"
+#include "vmx.h"
+
+#define PIO_PORT	0x5001
+#define PIO_DATA	0x22222222u
+#define L2_HIJACKED	0x4c32		/* L2's next instruction, reported from L1 */
+
+static u32 ins_buf;
+
+static void l2_guest_code(void)
+{
+	u64 cnt = 1;
+	void *dst = (void *)&ins_buf;
+
+	asm volatile("cld; rep insl" : "+c"(cnt), "+D"(dst) : "d"(PIO_PORT) : "memory");
+	GUEST_SYNC(L2_HIJACKED);
+	GUEST_FAIL("L2 resumed after the INIT");
+}
+
+static void l1_guest_code(struct vmx_pages *vmx_pages)
+{
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, l2_guest_code);
+	vmlaunch();
+	GUEST_SYNC(vmread(VM_EXIT_REASON));
+	GUEST_DONE();
+}
+
+static void init_sender(void)
+{
+	x2apic_enable();
+	x2apic_write_reg(APIC_ICR, APIC_DM_INIT | APIC_INT_ASSERT);	/* to APIC ID 0 */
+	GUEST_DONE();
+}
+
+int main(int argc, char *argv[])
+{
+	struct kvm_mp_state mp_state;
+	struct kvm_vcpu *vcpus[2];
+	gva_t vmx_pages_gva;
+	struct kvm_vm *vm;
+	struct ucall uc;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+
+	vm = vm_create_with_vcpus(2, l1_guest_code, vcpus);
+	vcpu_arch_set_entry_point(vcpus[1], init_sender);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	vcpu_args_set(vcpus[0], 1, vmx_pages_gva);
+
+	/* L2's INSL exits to userspace and waits for completion. */
+	vcpu_run(vcpus[0]);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpus[0], KVM_EXIT_IO);
+	TEST_ASSERT(vcpus[0]->run->io.port == PIO_PORT &&
+		    vcpus[0]->run->io.direction == KVM_EXIT_IO_IN,
+		    "expected L2's INSL from port 0x%x", PIO_PORT);
+
+	/* Latch an INIT for vCPU0 while it is outside KVM_RUN. */
+	vcpu_run(vcpus[1]);
+	TEST_ASSERT_EQ(get_ucall(vcpus[1], &uc), UCALL_DONE);
+
+	/* What a VMM does on every register sync. */
+	vcpu_mp_state_get(vcpus[0], &mp_state);
+
+	/* Complete the INSL. */
+	*(u32 *)((u8 *)vcpus[0]->run + vcpus[0]->run->io.data_offset) = PIO_DATA;
+	vcpu_run(vcpus[0]);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpus[0], KVM_EXIT_IO);
+	switch (get_ucall(vcpus[0], &uc)) {
+	case UCALL_SYNC:
+		TEST_ASSERT(uc.args[1] != L2_HIJACKED,
+			    "L2's next instruction ran in L1's context after KVM_GET_MP_STATE");
+		TEST_ASSERT_EQ(uc.args[1], EXIT_REASON_INIT_SIGNAL);
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	default:
+		TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+	}
+	TEST_ASSERT_EQ(*(u32 *)addr_gva2hva(vm, (gva_t)&ins_buf), PIO_DATA);
+
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.34.1

