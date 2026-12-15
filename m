Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350497;
	b=Gq/ZR3ahp/IQDx1ZVmCBeHBel1POQnu4oa6DnQ+I7cPOTOpC4kXCVDVgsiU6VcPAUlJ9
	 ju99HWhrBYPgCaCMlPPerdctSa2pvwhUVnjtvCYE7xigky2s4L0X7EdAVuV1WNQL+wh68
	 MxF19k7Bpl3DhIIoueVbhguteZkJYU05GcK3iSaulMLU3aoHcQw7ZLN3y8trVbwLFH6S9
	 BslJwwYXSGf7RSgIb0zmghPlachnDp2eZasgBMh/hyEoalPPIijtrlR6/Nb98+UMubbQI
	 jGAtX78h6vLXzRx4/YZ8hkaMox60YYqI43uh3TMoqJiNuEQcpWU4hYslYFXdVgZ7QZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350497;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yk2dE+uMODuKgEjicey5jr/auLiRV41T8p5a3gQ439A=;
	b=V3fFZjzUtO1dtxKP/1zFXGhihBGwi3/xR/xRWHzLC76LhPJnUJKbC9Ndkhn14bSfQJVH
	 oaLCwIpvPNk3VHawsW/XP0z1SEBJOFd1lxFl7kmwYG6WIz0JI+3Lsm7P+nGzM96x3kYs9
	 JHkrkFUAbVeWE4VaveVfe6UOLr9bFaeV189OmW6X0gdpcATy1s7bOoIBfjC66PZI8FWQV
	 wHAIhy2e5vPWTePIWUcvtTe+VojWDBjoBZ8h1NSoFiUSVEjrNeUS/Cje/1/BMmSFgroL4
	 HXXXQeaFBGRvSRsFpCf86LU3uwX8a3cno62juzL6lsiZZ3hzuyiRCIWM5kYAm6toxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KnpCrJNY;
	arc=none smtp.remote-ip=95.215.58.210
Received: from mta1.migadu.com (out-210.mta1.migadu.com [95.215.58.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2409606A32F
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2409606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KnpCrJNY
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cIEzBh/kCpf9ttqM6Vgu5j+V7afEcYQ02CB2gHpAB9g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350494; v=1; x=1797955294;
 b=KnpCrJNY6iqtsGG07zQzIhnGWBCm/hR0CGodS0pZvi2BoiwMW/QgZPBKgAIBCTA1lMcm+lvs
 ZOu6i/qj+o9dvXD31RmX11v515uuVDrGe+6lRHXFcE0ZzWydA7qIAI+XP4J4VSxcSGzIvpjLBId
 nghPYVmRz6yvnTcat7rnknZ8=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0f0742b6854e0b60;
	Tue, 15 Dec 2026 16:01:34 +0000
X-Mizu-Trace-ID: 0f0742b6854e0b60
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 5/9] riscv: sbi-sse: Test complete no-op when event is enabled but not running
Date: Tue, 15 Dec 2026 17:01:11 +0100
Message-ID: <20261215160117.254207-6-clement.leger@linux.dev>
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

Add the missing sbi_sse_complete() ecall wrapper and verify in
sse_test_inject_simple(), where the event is already enabled, that
sbi_sse_complete() succeeds as a no-op and leaves the event in
ENABLED state.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 lib/riscv/asm/sbi.h | 1 +
 lib/riscv/sbi.c     | 5 +++++
 riscv/sbi-sse.c     | 6 ++++++
 3 files changed, 12 insertions(+)

diff --git a/lib/riscv/asm/sbi.h b/lib/riscv/asm/sbi.h
index 289a6a24..b41c0cab 100644
--- a/lib/riscv/asm/sbi.h
+++ b/lib/riscv/asm/sbi.h
@@ -299,6 +299,7 @@ struct sbiret sbi_sse_register(unsigned long event_id, struct sbi_sse_handler_ar
 struct sbiret sbi_sse_unregister(unsigned long event_id);
 struct sbiret sbi_sse_enable(unsigned long event_id);
 struct sbiret sbi_sse_disable(unsigned long event_id);
+struct sbiret sbi_sse_complete(void);
 struct sbiret sbi_sse_hart_mask(void);
 struct sbiret sbi_sse_hart_unmask(void);
 struct sbiret sbi_sse_inject(unsigned long event_id, unsigned long hart_id);
diff --git a/lib/riscv/sbi.c b/lib/riscv/sbi.c
index 39f6138f..fd056fca 100644
--- a/lib/riscv/sbi.c
+++ b/lib/riscv/sbi.c
@@ -92,6 +92,11 @@ struct sbiret sbi_sse_disable(unsigned long event_id)
 	return sbi_ecall(SBI_EXT_SSE, SBI_EXT_SSE_DISABLE, event_id, 0, 0, 0, 0, 0);
 }
 
+struct sbiret sbi_sse_complete(void)
+{
+	return sbi_ecall(SBI_EXT_SSE, SBI_EXT_SSE_COMPLETE, 0, 0, 0, 0, 0, 0);
+}
+
 struct sbiret sbi_sse_hart_mask(void)
 {
 	return sbi_ecall(SBI_EXT_SSE, SBI_EXT_SSE_HART_MASK, 0, 0, 0, 0, 0, 0);
diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index ada1563c..a90bb7a3 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -623,6 +623,12 @@ static void sse_test_inject_simple(uint32_t event_id)
 	if (!sse_check_state(event_id, SBI_SSE_STATE_ENABLED))
 		goto cleanup;
 
+	/* Enabled but not running: complete must be a no-op and keep the event ENABLED */
+	ret = sbi_sse_complete();
+	sbiret_report_error(&ret, SBI_SUCCESS, "complete with enabled but not running event");
+	if (!sse_check_state(event_id, SBI_SSE_STATE_ENABLED))
+		goto cleanup;
+
 	ret = sbi_sse_hart_mask();
 	if (!sbiret_report_error(&ret, SBI_SUCCESS, "hart mask"))
 		goto cleanup;
-- 
2.55.0

