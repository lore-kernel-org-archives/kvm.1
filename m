Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607510;
	b=wV4ubBMxp0fnwfBeI4HDlso/DVxgpEO91H/ptOEddSOK1+UIfybf5U/fOUUis5l2p6Dh
	 q6e1K1WCeJKLliyFsafUWZ8RYsH5R4GYhEvgbXwhQKXACpCgqki04v1lY6q1/OncXNTp+
	 NFpDYlAY8hTlIQli4sRfIobUHjeDoZMjQOsDinVRUGP5CBHZL0IxD1JDTB4smnopO4dS9
	 q0taGB84FYHSK/INTSthHGsUBnLjo+KVZQGfwlSI/2RfvVb27Zo9CW/adJ1R7hbtvmN+Z
	 24qtC/z9wnN6LBifNDvd0xnzJXX5+NZNj9BiWqHBjPoqyiU+e893WEOgEtRIaF5Ut8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607510;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6aC5OmxnpKaCI73M78xpet5Q0uGGX5+AXntHNyd/a0o=;
	b=0A0PRwkeGo3W3QV0ft3Qaj2U7NdZjy1T2QKwpi+q9luc5HlHrZmdtuogwjOLM6FqQYwT
	 QGKBnQvuOERd/aPp0IJNTsOodHArHQ6lSbbqUx6AfvSqAmwQx0AeYjADxQKur4icKrrSR
	 Yd3VPLWszN81bWUNcPAITSb8WsGumC5+hty7DzJvvCIfJo0OUt+XYl4Y7D0z0+D9H8CKp
	 D9OGDuPrR/4H+xbiEFF98XJdw9a43SPKEXBbAoEUWPLvcKm0pInv9mjWQDCVlyRSasCpW
	 bXBu8ue5l1KJ3tnoOXM3wvIngdMOjUoQYB5TgF89tny34cP80Jt5vfkmiP4eQEXPWug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NERbdjOn;
	arc=none smtp.remote-ip=95.215.58.48
Received: from mta1.migadu.com (out-48.mta1.migadu.com [95.215.58.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F70606A696
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F70606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NERbdjOn
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1PKFU0rauT7LoexHlbRVL5NVMw7LZ2Cn7Uih2qJ6Og0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607503; v=1; x=1798212303;
 b=NERbdjOnt+PObqpyMo3xqrs5Un5aQ8cFlihocLVBZdLvJ0fh64Ogws7cGNx2pPLd0faAenEI
 6U0YnFlPya8kmjaIDSnC00rDdwiE+Ayls7wzr2IFRB0+U1HTxjtnSwLbC6duvphvM2RqxvxCQ5U
 aczQ2Gvwfdf5XFO4fJI0BfuI=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 05846859907a4904;
	Fri, 18 Dec 2026 15:25:03 +0000
X-Mizu-Trace-ID: 05846859907a4904
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 2/9] riscv: sbi-sse: Test sstatus SIE/SPIE save and restore across SSE events
Date: Fri, 18 Dec 2026 16:24:38 +0100
Message-ID: <20261218152445.465486-3-clement.leger@linux.dev>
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

When an SSE event is injected, the SBI implementation must save the
interrupted sstatus.SIE into sstatus.SPIE and clear SIE while the
event handler runs. On completion (sbi_sse_complete), SIE must be
restored from SPIE and SPIE restored to the interrupted SPIE value.

Set sstatus.SIE before injecting an event in the simple injection test
and verify from the handler that SIE is cleared and SPIE holds the
interrupted SIE value, then verify after completion that SIE is
restored to its previous value. Also add the SR_SPIE definition needed
for this.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 lib/riscv/asm/csr.h |  1 +
 riscv/sbi-sse.c     | 16 +++++++++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/lib/riscv/asm/csr.h b/lib/riscv/asm/csr.h
index 6a8e0578..37a63eb8 100644
--- a/lib/riscv/asm/csr.h
+++ b/lib/riscv/asm/csr.h
@@ -17,6 +17,7 @@
 #define CSR_TIME		0xc01
 
 #define SR_SIE			_AC(0x00000002, UL)
+#define SR_SPIE			_AC(0x00000020, UL)
 #define SR_SPP			_AC(0x00000100, UL)
 #define SR_SDT			_AC(0x01000000, UL) /* Supervisor Double Trap */
 
diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index ff08f8fb..f27f2e7f 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -13,6 +13,7 @@
 #include <stdlib.h>
 
 #include <asm/barrier.h>
+#include <asm/csr.h>
 #include <asm/delay.h>
 #include <asm/io.h>
 #include <asm/page.h>
@@ -344,6 +345,7 @@ done:
 struct sse_simple_test_arg {
 	bool done;
 	unsigned long expected_a6;
+	unsigned long sie_before;
 	uint32_t event_id;
 };
 
@@ -421,6 +423,9 @@ static void sse_simple_handler(void *data, struct pt_regs *regs, unsigned int ha
 
 	report((regs->status & SR_SPP) == SR_SPP, "Interrupted S-mode");
 	report(hartid == current_thread_info()->hartid, "Hartid correctly passed");
+	report((regs->status & SR_SIE) == 0, "SIE cleared while handling event");
+	report(((regs->status & SR_SPIE) ? 1 : 0) == READ_ONCE(arg->sie_before),
+	       "SPIE saved from interrupted SIE");
 	sse_check_state(event_id, SBI_SSE_STATE_RUNNING);
 	report(!sse_event_pending(event_id), "Event not pending");
 
@@ -531,9 +536,10 @@ static void sse_test_inject_simple(uint32_t event_id)
 {
 	unsigned long value, error;
 	unsigned long entry_values[2];
+	bool sie_set = false;
 	struct sbiret ret;
 	enum sbi_sse_state state = SBI_SSE_STATE_UNUSED;
-	struct sse_simple_test_arg test_arg = {.event_id = event_id};
+	struct sse_simple_test_arg test_arg = {.event_id = event_id, .sie_before = 1};
 	struct sbi_sse_handler_arg args = {
 		.handler = sse_simple_handler,
 		.handler_data = (void *)&test_arg,
@@ -580,6 +586,9 @@ static void sse_test_inject_simple(uint32_t event_id)
 	if (!sbiret_report_error(&ret, SBI_SUCCESS, "hart mask"))
 		goto cleanup;
 
+	csr_set(CSR_SSTATUS, SR_SIE);
+	sie_set = true;
+
 	ret = sbi_sse_inject(event_id, current_thread_info()->hartid);
 	if (!sbiret_report_error(&ret, SBI_SUCCESS, "injection masked")) {
 		sbi_sse_hart_unmask();
@@ -598,6 +607,8 @@ static void sse_test_inject_simple(uint32_t event_id)
 		goto cleanup;
 
 	report(READ_ONCE(test_arg.done) == 1, "event unmasked handled");
+	report(((csr_read(CSR_SSTATUS) & SR_SIE) ? 1 : 0) == READ_ONCE(test_arg.sie_before),
+	       "SIE restored after event completion");
 	WRITE_ONCE(test_arg.done, 0);
 	WRITE_ONCE(test_arg.expected_a6, SBI_EXT_SSE_INJECT);
 
@@ -644,6 +655,9 @@ static void sse_test_inject_simple(uint32_t event_id)
 	sse_check_state(event_id, SBI_SSE_STATE_UNUSED);
 
 cleanup:
+	if (sie_set)
+		csr_clear(CSR_SSTATUS, SR_SIE);
+
 	switch (state) {
 	case SBI_SSE_STATE_ENABLED:
 		ret = sbi_sse_disable(event_id);
-- 
2.55.0

