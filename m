Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607518;
	b=tDw2lI66NBv1oDCCRSyNCAsLGg32m41PyM98dAWNLCZfbLhH6/78gn55zjyQ86WNIjeq
	 /2grjUhpfX3Sh1s6KB7d+nbVT09XXExnRM5CeiXNE2c7BkcpEiWYarTAWE2IbwNxKabP8
	 xexN00LHnyBG/TSTlIWf9SceSxlSyExtqxvg5MPw1uqA92y6IG1mOoX/cXtJySKlx2eYt
	 E94IO2q0qnn5U/qjKuKG8dXk2TBzibwMGrsQXluBSLnrTsYz/K5DVJNHlIV9WSI1HqQt6
	 EgUTp8mkarBNbaAmXLBv3Ou0klRWvDGR7Bu7gLB4tC/meRhRrreEaVZJmb4jA9JNPEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607518;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WIk9z+QqlZikHQi80eQ906xt44QRjHiBBuX9/33y8zI=;
	b=MH6Cps7u26hOzuy29SqR3FICCCmKSY1/wOih0xJVks9T0qDMBgzmY/riSrzVRlt9gqlc
	 MyyYIET5TnVv03RmvXTHf12QtaVLXHP53ce9GjaJFZtoB7hQY4s/vQlGGrrFGiq8zrKPI
	 dHZGgmoX1GOnAZaWj70nBefmWSe3atWI5o1A4vgnf5HzZPT9365ehKRSVICs/6J+XGLiL
	 O71KwfPP5GlNcXYrSPrX+RnPsuWwemv7wWc5tpMw9ek6geokvHaRtEG+bmhRnDBnZ9uGy
	 iSzkaRsm48L+0eow3c2u+UTlihzpmMU8gvILY/KiSOzpbUzaRjLXIupObNONi1N8l3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kv++KMIh;
	arc=none smtp.remote-ip=91.218.175.164
Received: from mta0.migadu.com (out-164.mta0.migadu.com [91.218.175.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39005606A6A8
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39005606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kv++KMIh
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o6oZjKqG1A7otwxW2MS0P9toW65RsCEjuudgCO0k2h4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607514; v=1; x=1798212314;
 b=kv++KMIhvnKko/1JLi8IZDUD1/kL/miwVrW9CVW+o5606FkwrcllICZUywfYxd5aial6lz7Q
 M5ULHtfDlSdNwy62qco+80R4rOMuzv1wRqKzrNkkzjIP1WJcBMHn7lfhg0NsyZDbWyF2UMHXsa1
 UxLZEUmpqK0J1iLHkzWjTN4k=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8079e6976ff22bc1;
	Fri, 18 Dec 2026 15:25:14 +0000
X-Mizu-Trace-ID: 8079e6976ff22bc1
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 9/9] riscv: sbi-sse: Test resume at a modified sepc value
Date: Fri, 18 Dec 2026 16:24:45 +0100
Message-ID: <20261218152445.465486-10-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a diversion test on the local software event: the handler overwrites
the saved regs->epc with the address of sse_divert_stub. The sbi_sse_entry
epilogue writes it back into the sepc CSR before the sbi_sse_complete
call, and event completion sets the program counter from the sepc CSR
value, so execution must resume at the stub. The stub records the
diversion in sse_divert_hit and jumps back to the original interrupted pc.

The stub clobbers t0/t1 and resumes at the pc right after the inject
ecall, mid-function rather than at a call boundary. The inject thus goes
through a custom wrapper, sse_divert_inject(), whose ecall asm declares
t0/t1 as clobbered so the compiler keeps no live value in them across the
ecall, leaving the global sbi_ecall() untouched.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-asm.S | 27 ++++++++++++++
 riscv/sbi-sse.c | 99 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 126 insertions(+)

diff --git a/riscv/sbi-asm.S b/riscv/sbi-asm.S
index 51f46efd..881ef52a 100644
--- a/riscv/sbi-asm.S
+++ b/riscv/sbi-asm.S
@@ -130,3 +130,30 @@ sbi_susp_resume:
 	call	longjmp
 6:	pause	/* unreachable */
 	j	6b
+
+
+/*
+ * sse_divert_stub: set sse_divert_hit and jump back to the interrupted
+ * pc saved in sse_divert_return. Clobbers t0/t1; resumes right after
+ * the inject ecall inside sse_divert_inject() (sbi-sse.c), which
+ * declares them clobbered in its asm. Any register clobbered here must
+ * be declared clobbered there.
+ */
+.section .text
+.global sse_divert_stub
+sse_divert_stub:
+	la	t0, sse_divert_hit
+	li	t1, 1
+	REG_S	t1, 0(t0)
+	la	t0, sse_divert_return
+	REG_L	t0, 0(t0)
+	jr	t0
+
+.section .data
+.global sse_divert_hit
+sse_divert_hit:
+	.dword 0
+
+.global sse_divert_return
+sse_divert_return:
+	.dword 0
diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index 53601f52..f9469888 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -24,6 +24,10 @@
 
 #include "sbi-tests.h"
 
+extern void sse_divert_stub(void);
+extern unsigned long sse_divert_hit;
+extern unsigned long sse_divert_return;
+
 #define SSE_STACK_SIZE	PAGE_SIZE
 
 struct sse_event_info {
@@ -1312,6 +1316,99 @@ static void sse_check_mask(void)
 	sbiret_report_error(&ret, SBI_ERR_ALREADY_STOPPED, "hart mask twice");
 }
 
+/*
+ * The divert stub resumes right after this ecall, mid-function, and clobbers t0/t1 so that's why
+ * they are declared as clobbered here.
+ */
+static struct sbiret sse_divert_inject(unsigned long event_id, unsigned long hartid)
+{
+	register uintptr_t a0 asm ("a0") = (uintptr_t)event_id;
+	register uintptr_t a1 asm ("a1") = (uintptr_t)hartid;
+	register uintptr_t a2 asm ("a2") = 0;
+	register uintptr_t a3 asm ("a3") = 0;
+	register uintptr_t a4 asm ("a4") = 0;
+	register uintptr_t a5 asm ("a5") = 0;
+	register uintptr_t a6 asm ("a6") = (uintptr_t)SBI_EXT_SSE_INJECT;
+	register uintptr_t a7 asm ("a7") = (uintptr_t)SBI_EXT_SSE;
+	struct sbiret ret;
+
+	asm volatile (
+		"ecall"
+		: "+r" (a0), "+r" (a1)
+		: "r" (a2), "r" (a3), "r" (a4), "r" (a5), "r" (a6), "r" (a7)
+		: "memory", "t0", "t1");
+	ret.error = a0;
+	ret.value = a1;
+
+	return ret;
+}
+
+static void sse_divert_handler(void *data, struct pt_regs *regs, unsigned int hartid)
+{
+	struct sse_simple_test_arg *arg = data;
+	unsigned long stub;
+
+	sse_divert_return = regs->epc;
+
+	stub = (unsigned long)sse_divert_stub;
+	regs->epc = stub;
+
+	WRITE_ONCE(arg->done, true);
+}
+
+static void sse_test_divert(void)
+{
+	unsigned long event_id = SBI_SSE_EVENT_LOCAL_SOFTWARE;
+	struct sse_simple_test_arg test_arg = {.event_id = event_id};
+	struct sbi_sse_handler_arg args = {
+		.handler = sse_divert_handler,
+		.handler_data = (void *)&test_arg,
+		.stack = sse_alloc_stack(),
+	};
+	struct sbiret ret;
+	uint64_t timeout;
+
+	report_prefix_push("divert");
+
+	if (!sse_event_can_inject(event_id)) {
+		report_skip("Can't inject local software event, skipping divert tests");
+		goto out;
+	}
+
+	sse_divert_hit = 0;
+
+	ret = sbi_sse_register(event_id, &args);
+	if (!sbiret_report_error(&ret, SBI_SUCCESS, "register"))
+		goto out;
+
+	if (sbi_sse_event_is_global(event_id) && sse_global_event_set_current_hart(event_id))
+		goto unregister;
+
+	ret = sbi_sse_enable(event_id);
+	if (!sbiret_report_error(&ret, SBI_SUCCESS, "enable"))
+		goto unregister;
+
+	ret = sse_divert_inject(event_id, current_thread_info()->hartid);
+	if (!sbiret_report_error(&ret, SBI_SUCCESS, "inject"))
+		goto disable;
+
+	timeout = sse_event_get_complete_timeout();
+	while (!READ_ONCE(test_arg.done) && timer_get_cycles() < timeout)
+		cpu_relax();
+	report(READ_ONCE(test_arg.done), "handler called");
+
+	report(READ_ONCE(sse_divert_hit) == 1, "execution diverted to modified sepc");
+
+disable:
+	sbi_sse_disable(event_id);
+unregister:
+	sbi_sse_unregister(event_id);
+out:
+	sse_free_stack(args.stack);
+	report_prefix_pop();
+}
+
+
 static void run_inject_test(struct sse_event_info *info)
 {
 	unsigned long event_id = info->event_id;
@@ -1380,6 +1477,8 @@ void check_sse(void)
 		report_prefix_pop();
 	}
 
+	sse_test_divert();
+
 	sse_test_injection_priority();
 
 	report_prefix_pop();
-- 
2.55.0

