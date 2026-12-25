Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191715;
	b=MrmT4UFZhd+Gus66BPRY7ehM5X56X2EvqaOgDqI/NfPSulSsJ5q6uVWruvev3P9t1iAK
	 jEcWG8bvFNHy5iNJSrH+rtgX1H4bVUNTltMcPBkPSrjcR3sSg+HIXKH+kv01A8AXghSaV
	 rDO7HlcXeOFuAmIGs17eGGLbjI8pI2rTMB42t4ZUdniNdK8JQd96wj+KOISg1xn1MoXWG
	 3o0MtwLoTcMDnUkwpmYbbhcC4JrxTSLK6VG2ulIjlUmPQc8nI4LhA9+QSGqlctV+9Bkmo
	 dSLs0t9rVEaWwLvb/lyBt5OPH6VuZEaUOPpZa+5iafFkknTmDx/9hHX2XjQxkQqE1nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191715;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=dusa0PG3+Ng0y0ddgNlr7GT35t+TGnhGZ1YZalLg+MQ=;
	b=RuxSSzAFubh4+fHgq4snDR1cH8JJuQWnoZY0MbeHTO/0dB0E4VHWAoaZM893bw7OdLD6
	 kqob29kRlUOPclhkWFeL0D0cmleJRxvg3TP784uLkfj9oSzNVZ019iNebavVYi7mF3MPs
	 rI4NMjrrijRq3+DDJRRW/a97qNKXQKOXVk44Nl5els3i1DsA0yxrPvwWYYMh7RWyI6QUD
	 nQpwcMMkBa6pMAaKQGrizalfEOWHUB99bbmBDVhcvw2oRgyu1w0VqiG29VlrCQkMAWJlD
	 OW/5jbM5qxsiEcjZPen0jn/Cli1IdaALxexUgQr04dINhG7faXLzqk203nvPejDyAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=ZYAETBhv;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91EE606A31A;
	Fri, 25 Dec 2026 09:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=ZYAETBhv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=dusa0PG3+Ng0y0ddgNlr7GT35t+TGnhGZ1YZalLg+MQ=; b=ZYAETBhv98EjV++LHMQfIiHxzI
	6HRHTzJXaJVt9hK4TUxxLd/aDY41OR7OMgKqI8QRcd98Tc1jE0aUmWovbSkyfAqWHo81DzDhNrRuE
	lDItJIUXbXEsver4NkaSAZJvn+HwftHkIL3aeGClgUA5+SjOt8mPh3ZgrnV24Tjs/Jjnh5v29w5E+
	RXFPHQB9rI0peMzRsO3kdWL9CVW76zgYxs0khxzVTR80SnWXp5wj0FRIhmhUAI1GiEIgmYMlUPI9i
	iWtfFOw5GuU5KyK+YuS0EguwaVxsClZikwHukSPp+CL+r36WdCPD0Vs4XqXZM/T+atyn8HjY9vipD
	i/Y8i0xg==;
Received: from mailer.gwdg.de ([134.76.10.26]:57445)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1nz-009apG-1f;
	Fri, 25 Dec 2026 10:41:43 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1nz-00000000LWf-1snZ;
	Fri, 25 Dec 2026 10:41:43 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 10:41:42 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 3/3] KVM: selftests: Test events that KVM only injects on behalf of L1
Date: Fri, 25 Dec 2026 10:41:23 +0100
Message-ID: <20261225094123.4018057-4-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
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

Verify that INT1 and pending MTF VM-Exits injected by L1 arrive, even if
KVM can't deliver them at the first attempt.  For INT1, use an IDT that
isn't mapped yet in the page tables that KVM uses for L2.  For MTF, send
signals to the vCPU so that KVM has to cancel VM-Enter every now and then.

Also verify that the IDT-vectoring information has the event if the
delivery of INT1 causes a VM-Exit to L1, due to a #GP that L1 intercepts.

Test INT3 and a hardware exception as well, as a baseline.
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 tools/testing/selftests/kvm/include/x86/vmx.h |   9 +
 .../kvm/x86/vmx_nested_event_reinject_test.c  | 203 ++++++++++++++++++
 3 files changed, 213 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc438..a4f6d3395197f 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -147,6 +147,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_apicv_updates_test
 TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
+TEST_GEN_PROGS_x86 += x86/vmx_nested_event_reinject_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
diff --git a/tools/testing/selftests/kvm/include/x86/vmx.h b/tools/testing/selftests/kvm/include/x86/vmx.h
index 8fd97434eee5c..15ed92a96c6fb 100644
--- a/tools/testing/selftests/kvm/include/x86/vmx.h
+++ b/tools/testing/selftests/kvm/include/x86/vmx.h
@@ -101,6 +101,15 @@
 
 #define EXIT_REASON_FAILED_VMENTRY	0x80000000
 
+/* VM-Entry and VM-Exit interruption info, and IDT-vectoring info. */
+#define INTR_INFO_VECTOR_MASK		0xff
+#define INTR_INFO_VALID_MASK		0x80000000
+
+#define INTR_TYPE_HARD_EXCEPTION	(3 << 8)
+#define INTR_TYPE_PRIV_SW_EXCEPTION	(5 << 8)	/* INT1 */
+#define INTR_TYPE_SOFT_EXCEPTION	(6 << 8)	/* INT3 and INTO */
+#define INTR_TYPE_OTHER_EVENT		(7 << 8)	/* pending MTF VM-Exit */
+
 enum vmcs_field {
 	VIRTUAL_PROCESSOR_ID		= 0x00000000,
 	POSTED_INTR_NV			= 0x00000002,
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_test.c
new file mode 100644
index 0000000000000..f2d388d57e294
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_event_reinject_test.c
@@ -0,0 +1,203 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Test that events injected by L1 aren't lost if KVM needs more than one
+ * attempt to deliver them to L2, namely events that KVM itself never injects:
+ * INT1, i.e. a privileged software exception, and pending MTF VM-Exits.
+ *
+ * To make KVM reinject an exception, use an IDT that isn't yet mapped in the
+ * EPT tables KVM uses for L2.  For MTF, send signals to the vCPU, as only a
+ * canceled VM-Enter gets in the way of an MTF VM-Exit.
+ */
+#include <pthread.h>
+#include <signal.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "vmx.h"
+
+#define NR_MTF_INJECTIONS	100000
+
+enum test_type {
+	TEST_DB,
+	TEST_INT1,
+	TEST_INT3,
+	TEST_VECTORING_INFO_INT1,
+	TEST_VECTORING_INFO_INT3,
+	TEST_MTF,
+	NR_TESTS,
+};
+
+#define DB_INTR_INFO	(INTR_INFO_VALID_MASK | INTR_TYPE_HARD_EXCEPTION | DB_VECTOR)
+#define INT1_INTR_INFO	(INTR_INFO_VALID_MASK | INTR_TYPE_PRIV_SW_EXCEPTION | DB_VECTOR)
+#define INT3_INTR_INFO	(INTR_INFO_VALID_MASK | INTR_TYPE_SOFT_EXCEPTION | BP_VECTOR)
+#define MTF_INTR_INFO	(INTR_INFO_VALID_MASK | INTR_TYPE_OTHER_EVENT)
+
+/* The length L1 provides, i.e. what's added to L2's RIP for INT1 and INT3. */
+#define L2_INSN_LEN	3
+
+static u64 l2_exception_rip;
+static bool stop_kicking;
+
+static void l2_exception_handler(struct ex_regs *regs)
+{
+	u32 eax, ebx, ecx, edx;
+
+	l2_exception_rip = regs->rip;
+	cpuid(0, &eax, &ebx, &ecx, &edx);
+}
+
+static void l2_guest_code(void)
+{
+	vmcall();
+}
+
+static u32 inject(struct vmx_pages *vmx, u32 intr_info, bool launch)
+{
+	vmwrite(GUEST_RIP, (u64)l2_guest_code);
+	vmwrite(GUEST_RSP, (u64)vmx->stack);
+	vmwrite(VM_ENTRY_INTR_INFO_FIELD, intr_info);
+	vmwrite(VM_ENTRY_INSTRUCTION_LEN, L2_INSN_LEN);
+
+	if (launch)
+		vmlaunch();
+	else
+		vmresume();
+
+	return vmread(VM_EXIT_REASON);
+}
+
+static void test_exception(struct vmx_pages *vmx, u32 intr_info, u64 expected_rip)
+{
+	GUEST_ASSERT_EQ(inject(vmx, intr_info, true), EXIT_REASON_CPUID);
+	GUEST_ASSERT_EQ(l2_exception_rip, expected_rip);
+}
+
+static void test_vectoring_info(struct vmx_pages *vmx, u32 intr_info)
+{
+	/* Delivery hits a #GP, which L1 intercepts. */
+	vmwrite(GUEST_IDTR_LIMIT, 0);
+	vmwrite(EXCEPTION_BITMAP, BIT(GP_VECTOR));
+
+	GUEST_ASSERT_EQ(inject(vmx, intr_info, true), EXIT_REASON_EXCEPTION_NMI);
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_INTR_INFO) & INTR_INFO_VECTOR_MASK, GP_VECTOR);
+	GUEST_ASSERT_EQ(vmread(IDT_VECTORING_INFO_FIELD), intr_info);
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_INSTRUCTION_LEN), L2_INSN_LEN);
+}
+
+static void l1_guest_code(struct vmx_pages *vmx, enum test_type type)
+{
+	const u64 rip = (u64)l2_guest_code;
+	int i;
+
+	prepare_for_vmx_operation(vmx);
+	load_vmcs(vmx);
+	prepare_vmcs(vmx, l2_guest_code);
+
+	switch (type) {
+	case TEST_DB:
+		test_exception(vmx, DB_INTR_INFO, rip);
+		break;
+	case TEST_INT1:
+		test_exception(vmx, INT1_INTR_INFO, rip + L2_INSN_LEN);
+		break;
+	case TEST_INT3:
+		test_exception(vmx, INT3_INTR_INFO, rip + L2_INSN_LEN);
+		break;
+	case TEST_VECTORING_INFO_INT1:
+		test_vectoring_info(vmx, INT1_INTR_INFO);
+		break;
+	case TEST_VECTORING_INFO_INT3:
+		test_vectoring_info(vmx, INT3_INTR_INFO);
+		break;
+	case TEST_MTF:
+		for (i = 0; i < NR_MTF_INJECTIONS; i++)
+			GUEST_ASSERT_EQ(inject(vmx, MTF_INTR_INFO, !i),
+					EXIT_REASON_MONITOR_TRAP_FLAG);
+		break;
+	default:
+		GUEST_FAIL("Unknown test type: %u", type);
+	}
+
+	GUEST_DONE();
+}
+
+static void sig_handler(int sig) { }
+
+static void *kick_vcpu(void *vcpu_thread)
+{
+	while (!READ_ONCE(stop_kicking)) {
+		pthread_kill(*(pthread_t *)vcpu_thread, SIGUSR1);
+		usleep(20);
+	}
+
+	return NULL;
+}
+
+static void run_test(enum test_type type)
+{
+	pthread_t vcpu_thread = pthread_self(), kicker;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	gva_t vmx_gva;
+	int r;
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vm_enable_ept(vm);
+	vcpu_alloc_vmx(vm, &vmx_gva);
+	tdp_identity_map_default_memslots(vm);
+	vm_install_exception_handler(vm, DB_VECTOR, l2_exception_handler);
+	vm_install_exception_handler(vm, BP_VECTOR, l2_exception_handler);
+	vcpu_args_set(vcpu, 2, vmx_gva, type);
+
+	if (type == TEST_MTF) {
+		WRITE_ONCE(stop_kicking, false);
+		pthread_create(&kicker, NULL, kick_vcpu, &vcpu_thread);
+	}
+
+	do {
+		r = __vcpu_run(vcpu);
+	} while (r == -1 && errno == EINTR);
+
+	if (type == TEST_MTF) {
+		WRITE_ONCE(stop_kicking, true);
+		pthread_join(kicker, NULL);
+	}
+
+	TEST_ASSERT(!r, KVM_IOCTL_ERROR(KVM_RUN, r));
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	default:
+		TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+	}
+
+	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	struct sigaction sa = {
+		.sa_handler = sig_handler,
+	};
+	enum test_type type;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_cpu_has_ept());
+
+	sigaction(SIGUSR1, &sa, NULL);
+
+	if (argc > 1) {
+		run_test(atoi_non_negative("Test", argv[1]));
+		return 0;
+	}
+
+	for (type = 0; type < NR_TESTS; type++)
+		run_test(type);
+
+	return 0;
+}
-- 
2.34.1

