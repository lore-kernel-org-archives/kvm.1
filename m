Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350507;
	b=TcGIMOdu1rv3/iA8slLjgd52HljPvs1nd5/J5VOlKOKQup4hVIxzQSS3iR94S+eVkbhe
	 Hm+qHlQEs+EpXrxU2j/XeKAlNfL1XDc5SG2gLJcasptNxPJIbTUHGXxsZUVcofm2zTPut
	 TPR0093AH+oMm7g32U35gMwxs5tyVoSg3KmxGA06oMyhcM+tZM8j0XqbB99rmwvNBjvAc
	 VagD6vbpsozrhd65v9aG7E0BZOffT7im5K+dq7GE0ossOByaa7IQTgSMNov9hwpfvMhMS
	 ebI1sqANsmG4sCUn/kU5IgB5rkClItLURK/xo84GzB07uiKhrW+VP4CCGLdWwmqkKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350507;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DhtKvRGuVdqRGqLsOiqryUBb0QXPTko0SpbJ3cDqFsM=;
	b=VP1nl9KJ70mGN2tdvJuU591U5EZXeOpVOGjaz7754flzI4p8gR2NcoZXQfF22mqlf4qb
	 8M4epWAsRn7dCa0WJ7V2jDrcDA9xOsI60JLy2cS/4F7/95aLllO0rxhRmvAEXrwta0/20
	 JJ0VLd9GE/e+i9rbmerz+jrIFFZOJfeuocqQKBqqb03+wzLEwOf5qYUqP6+P5mYafRskx
	 L7u/NNLMwvi7mQL09wlDIO6G2PiNOdmUfkNEwxAaa0CCDG6YrXOL6eO6h/EnEngRCobsO
	 pyA0pNE0dOEHwRFXml+ZL4lnabdZhzgSnB1aOM99fcBBrtiJTEmRmfJfyzFQT/wh82w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s2f6GXvd;
	arc=none smtp.remote-ip=91.218.175.109
Received: from mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F81606A6A4
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F81606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s2f6GXvd
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VLnow+PawdERztDiNfl/zEBm65Z+9QaDD9SNLLAQayk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350504; v=1; x=1797955304;
 b=s2f6GXvdu7bSYoo7Pn13mdPWsSc+ls8VNPKq7llESKAabq4JzfoJ54YoBpmv4IF2XklUsbRq
 +BwCwyk38MDUq9F6JsGurT/Rns93Wt9N6SIiLs7Q+p8JN4VgIvssNso32aCZRDiolMfQML1FwcD
 ONAgfu+h9cW+3MkR8SEZS0YE=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0cabc62cab544300;
	Tue, 15 Dec 2026 16:01:44 +0000
X-Mizu-Trace-ID: 0cabc62cab544300
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 9/9] riscv: sbi-sse: Test resume at handler-modified INTERRUPTED_SEPC
Date: Tue, 15 Dec 2026 17:01:15 +0100
Message-ID: <20261215160117.254207-10-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160117.254207-1-clement.leger@linux.dev>
References: <20261215160117.254207-1-clement.leger@linux.dev>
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

Add a diversion test which verifies that when an SSE handler completes,
execution resumes at the INTERRUPTED_SEPC value written by the handler
rather than the original interrupted pc.

The handler saves the original INTERRUPTED_SEPC in sse_divert_return
and points INTERRUPTED_SEPC at a small assembly stub (sse_divert_stub,
in riscv/sbi-asm.S). The stub records the diversion in sse_divert_hit
and jumps back to sse_divert_return, so the test only passes if the
stub actually ran exactly once and control returned to the original
interrupted pc.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-asm.S | 28 ++++++++++++++++++
 riscv/sbi-sse.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 103 insertions(+), 1 deletion(-)

diff --git a/riscv/sbi-asm.S b/riscv/sbi-asm.S
index 51f46efd..e8b96aa0 100644
--- a/riscv/sbi-asm.S
+++ b/riscv/sbi-asm.S
@@ -130,3 +130,31 @@ sbi_susp_resume:
 	call	longjmp
 6:	pause	/* unreachable */
 	j	6b
+
+
+/*
+ * sse_divert_stub
+ *
+ * Records the diversion in sse_divert_hit and jumps back to the
+ * original interrupted pc saved by the handler in sse_divert_return.
+ * t0/t1/t2 are caller-saved and dead after the inject ecall, so no
+ * need to preserve them.
+ */
+.section .text
+.global sse_divert_stub
+sse_divert_stub:
+	la	t0, sse_divert_hit
+	li	t1, 1
+	REG_S	t1, 0(t0)
+	la	t2, sse_divert_return
+	REG_L	t2, 0(t2)
+	jr	t2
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
index 99808e97..7e25f1fc 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -24,6 +24,11 @@
 
 #include "sbi-tests.h"
 
+/* Used by the INTERRUPTED_SEPC diversion test (defined in sbi-asm.S) */
+extern void sse_divert_stub(void);
+extern unsigned long sse_divert_hit;
+extern unsigned long sse_divert_return;
+
 #define SSE_STACK_SIZE	PAGE_SIZE
 
 struct sse_event_info {
@@ -623,7 +628,6 @@ static void sse_test_inject_simple(uint32_t event_id)
 	if (!sse_check_state(event_id, SBI_SSE_STATE_ENABLED))
 		goto cleanup;
 
-	/* Enabled but not running: complete must be a no-op and keep the event ENABLED */
 	ret = sbi_sse_complete();
 	sbiret_report_error(&ret, SBI_SUCCESS, "complete with enabled but not running event");
 	if (!sse_check_state(event_id, SBI_SSE_STATE_ENABLED))
@@ -1299,6 +1303,75 @@ static void sse_check_mask(void)
 	sbiret_report_error(&ret, SBI_ERR_ALREADY_STOPPED, "hart mask twice");
 }
 
+static void sse_divert_handler(void *data, struct pt_regs *regs, unsigned int hartid)
+{
+	struct sse_simple_test_arg *arg = data;
+	struct sbiret ret;
+	unsigned long sepc, stub;
+	uint32_t event_id = READ_ONCE(arg->event_id);
+
+	/* Save the real interrupted pc for the stub to jump back to */
+	ret = sbi_sse_read_attrs(event_id, SBI_SSE_ATTR_INTERRUPTED_SEPC, 1, &sepc);
+	if (!sbiret_report_error(&ret, SBI_SUCCESS, "divert: read INTERRUPTED_SEPC"))
+		return;
+
+	sse_divert_return = sepc;
+
+	stub = (unsigned long)sse_divert_stub;
+	ret = sbi_sse_write_attrs(event_id, SBI_SSE_ATTR_INTERRUPTED_SEPC, 1, &stub);
+	if (!sbiret_report_error(&ret, SBI_SUCCESS, "divert: write INTERRUPTED_SEPC"))
+		return;
+
+	WRITE_ONCE(arg->done, true);
+}
+
+static void sse_test_divert(uint32_t event_id)
+{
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
+	ret = sbi_sse_inject(event_id, current_thread_info()->hartid);
+	if (!sbiret_report_error(&ret, SBI_SUCCESS, "inject"))
+		goto disable;
+
+	timeout = sse_event_get_complete_timeout();
+	while (!READ_ONCE(test_arg.done) && timer_get_cycles() < timeout)
+		cpu_relax();
+	report(READ_ONCE(test_arg.done), "handler called");
+
+	report(READ_ONCE(sse_divert_hit) == 1, "execution diverted to modified INTERRUPTED_SEPC");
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
@@ -1309,6 +1382,7 @@ static void run_inject_test(struct sse_event_info *info)
 	}
 
 	sse_test_inject_simple(event_id);
+	sse_test_divert(event_id);
 
 	if (sbi_sse_event_is_global(event_id))
 		sse_test_inject_global(event_id);
-- 
2.55.0

