Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695206;
	b=wCxco5um8EQY6tePedNh2bDPKz9G3oRwGihY/WzF9YN5CeEM+o0KsABfT4/IfRSXIESk
	 Oktcfr9gH9xnfOzG6fj7eAASKqO7e5PKGX4xbsRKYrpv2FsJPBCl36d68A/vheT/kLbEI
	 A8rFQE8ZfbfY3n0O4WmngIKR9xgBe7/8Me1yBdxWRyd+7lv8AwsV+QUpVu+aB/jCoaPQZ
	 n8YG2vbcVSI7Koa4KldFO5WDrSmd0lZepQd1Mee7u/OIzkVuPGHzDVL21bYxVSZ1dLiCi
	 b4Wd4MgjBi36RxM/vl6wEUEgw15Wofs5JoRNs9VYYsVsxTQDBL0d7hHjv0sJBeIl8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695206;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=RvnJhd3mxZKuO3U6xhRz4xQsHusaUTdNmC49M4eXuwQ=;
	b=SbLerrZp6QWNK7uruAtaKnvmp7l23aTPxUhkSGcSstm6hnpM8FBGf7sRmONVeTdotjya
	 EDj35J0TWx8sFZKw7Qrcj2p2uNbI+jKefgYsfGk2qjr4MuU6XKOGJfBHYzdGEYUboUcol
	 qey8QkxRU3zVcLcAei+eHj01ajZFsAVYAdfDq6lHLAtbTeQ0gLyOLu9qVjO6Jkl9vQtkB
	 ujjY5vlfOk3g7XjwC6o7rNo6wLTK/7m2ttRActKLc2k2P5i94926qlCW9ugbQPRmz5MbJ
	 x4u23hc6eKuoyn54RQ17NifZcHkS3SjI4Rc9lB0eK7R0UFoVJYjOoXwFnbNgXdp5d3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=MryB0KXV;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79DE606A6A4;
	Sat, 19 Dec 2026 15:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79DE606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=MryB0KXV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=RvnJhd3mxZKuO3U6xhRz4xQsHusaUTdNmC49M4eXuwQ=; b=MryB0KXVkv17RGqv5+VMPDQk6z
	3qM77AUGBwlniuviBzGqIh1cCwVKgp4iiUjgX2IXWxtfTPN8E00grXVxqILTJ54R4ot0oGSZUNYdf
	YFeCWPs+wbwwSYHuh+uLnCgYo8uY3upMiSQWj44dVbJEBoV3CtSWtwukHtSk28c0bxt+aMIZfO+x9
	U9gDoUYYHs73u2wj0GpEXdnlsYTjXh+ypNdHil/0nY9s7lM61McsK/Ezp8jOIpLQN0Tnyn+VMlvGe
	x7FaccbEg3/WQvcdA4oYgu2Dfcouyknbs9POjFeZz1VGUdOQElT1XGtdEmRZWqWagzaza+blGxtuT
	GppDgJ6g==;
Received: from mailer.gwdg.de ([134.76.10.26]:56882)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdt-007ZEV-3B;
	Sat, 19 Dec 2026 16:46:41 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdt-000000002KZ-3vqo;
	Sat, 19 Dec 2026 16:46:41 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 19 Dec
 2026 16:46:41 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Test nested VM-Entry checks on the HLT activity state
Date: Sat, 19 Dec 2026 16:46:22 +0100
Message-ID: <20261219154622.4082832-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de>
References: <20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de>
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

Have L1 enter L2 in HLT twice, once with SS.DPL=3 and once with an
injected #UD.  Both entries must fail with invalid guest state.  As a
control, entering HLT with an injected NMI must still work.  Without the
previous patch, both bad entries are accepted.

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/vmx_nested_hlt_entry_test.c       | 125 ++++++++++++++++++
 2 files changed, 126 insertions(+)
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
index 000000000000..75a3c0a1a517
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c
@@ -0,0 +1,125 @@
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
+ * Each arm has L1 enter L2 in HLT with one violation; the entry must fail with
+ * "VM-entry failure due to invalid guest state".  A control arm (HLT + an
+ * injected NMI) must be accepted.
+ *
+ *   ./vmx_nested_hlt_entry_test ss-dpl3 | ud | nmi
+ */
+#include <signal.h>
+#include <string.h>
+
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "vmx.h"
+
+#define GUEST_ACTIVITY_HLT	1
+#define INTR_NMI		(0x80000000u | (2u << 8) | 2)	/* valid, NMI, vector 2 */
+#define INTR_UD			(0x80000000u | (3u << 8) | 6)	/* valid, hard exception, #UD */
+#define EXIT_REASON_INVALID_STATE	33
+
+enum arm { ARM_SS_DPL3, ARM_UD, ARM_NMI };
+
+static void l2_guest_code(void)
+{
+	vmcall();
+}
+
+static void l2_nmi_handler(struct ex_regs *regs)
+{
+	vmcall();
+}
+
+static void l1_guest_code(struct vmx_pages *vmx_pages, u64 arm)
+{
+	prepare_for_vmx_operation(vmx_pages);
+	load_vmcs(vmx_pages);
+	prepare_vmcs(vmx_pages, l2_guest_code);
+
+	vmwrite(GUEST_ACTIVITY_STATE, GUEST_ACTIVITY_HLT);
+	switch (arm) {
+	case ARM_SS_DPL3:
+		/* A consistent CPL3 L2: CS and SS at DPL/RPL 3. */
+		vmwrite(GUEST_SS_AR_BYTES, vmread(GUEST_SS_AR_BYTES) | (3 << 5));
+		vmwrite(GUEST_CS_AR_BYTES, vmread(GUEST_CS_AR_BYTES) | (3 << 5));
+		vmwrite(GUEST_SS_SELECTOR, vmread(GUEST_SS_SELECTOR) | 3);
+		vmwrite(GUEST_CS_SELECTOR, vmread(GUEST_CS_SELECTOR) | 3);
+		break;
+	case ARM_UD:
+		vmwrite(VM_ENTRY_INTR_INFO_FIELD, INTR_UD);
+		break;
+	case ARM_NMI:
+		vmwrite(VM_ENTRY_INTR_INFO_FIELD, INTR_NMI);
+		break;
+	}
+
+	vmlaunch();
+	GUEST_SYNC(vmread(VM_EXIT_REASON));
+	GUEST_DONE();
+}
+
+static void on_alarm(int sig)
+{
+}
+
+int main(int argc, char *argv[])
+{
+	const char *name = argc > 1 ? argv[1] : "ud";
+	enum arm arm = !strcmp(name, "ss-dpl3") ? ARM_SS_DPL3 :
+		       !strcmp(name, "nmi") ? ARM_NMI : ARM_UD;
+	struct sigaction sa = { .sa_handler = on_alarm };
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	gva_t vmx_pages_gva;
+	struct ucall uc;
+	u64 reason;
+	int r;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vm_install_exception_handler(vm, NMI_VECTOR, l2_nmi_handler);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	vcpu_args_set(vcpu, 2, vmx_pages_gva, (u64)arm);
+
+	sigaction(SIGALRM, &sa, NULL);
+	alarm(3);
+	r = __vcpu_run(vcpu);
+	alarm(0);
+	if (r && errno == EINTR) {
+		/* L2 was entered and halted: the entry was accepted. */
+		pr_info("%s: entry ACCEPTED (L2 halted)\n", name);
+		TEST_ASSERT(arm == ARM_NMI, "%s: KVM accepted an entry the SDM forbids", name);
+		return 0;
+	}
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_SYNC:
+		reason = uc.args[1];
+		pr_info("%s: exit reason 0x%lx\n", name, (unsigned long)reason);
+		if (arm == ARM_NMI)
+			TEST_ASSERT_EQ(reason, EXIT_REASON_VMCALL);
+		else
+			TEST_ASSERT(reason == (0x80000000u | EXIT_REASON_INVALID_STATE),
+				    "%s: KVM accepted an entry the SDM forbids (exit reason 0x%lx)",
+				    name, (unsigned long)reason);
+		break;
+	case UCALL_ABORT:
+		/* L2 took the injected event through the shared IDT. */
+		TEST_FAIL("%s: KVM accepted the entry and delivered the event to L2", name);
+	default:
+		TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+	}
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.34.1

