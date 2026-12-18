Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607503;
	b=BlqvLZ20AVwbb1VcRH8P0ef7tEnocdFHeyBc5kjKfae96C8FsFdmDUkkaKxAsFQV7x8x
	 D+OQRnjRYBPeA4tuaQ+Td0Cchee2BeuOwcuXCcZiH5EAHrnAuW7hcQ8YKVcOixovMTdEd
	 4hgWuQ8CvtLbeJ0nXDEuT5alcTbj00xXOJN+g0uR4CjtLoK3sERpH94/3ae57JeNMwfJW
	 u35fWvmRAC0LKdvGJeZhTWNwJRHDl75VOaobzH9Cu34WqDF+3GP6kZlQPZGKNhiH7B7gs
	 7C9S8ZMRt6KBk7+vrs0ggCE8soY0wgAbC/xlrthSAkI09wYghSfjc9CO9QjRKTGD6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607503;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6tNz2mC1l1/Ue6OL3t46Jfvm41cycxcGM9e6rgWhci4=;
	b=yyPgQqNjDF/MHiSBg+Gfadd90ke7gh4axODX+lgYce2Z9ENp4j7Obea/qnNfSlEIAfmV
	 24rltF1wDm2Iw5gTSP5ZPHBBN3bmSdRs/dOIhhQ9gpl3EIzkd39VlBm3XdTCJ4eswO8mW
	 pQKhHbEc5VrGOVCcjBXt5/GhALDBdwVwG+lapI4kzd1htEEgC7yFUrl/It5+Yx7PRKBH3
	 ltKaX2ypTbr27a8CYZ5RUR1syygQAy3eMSxOaNHBlfMVdiMaQc40w2zD5EyAounm1CrEw
	 2/4ABh1KIPKp0p57H8jL2otrVytNXuGULEriZ0pOUzykeQPtXwlGDrj0GemsdY9bg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="J280mq/r";
	arc=none smtp.remote-ip=95.215.58.47
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83250606A69D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83250606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J280mq/r
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CdvkXPKkzWFwitZVgid1M0qrc83woTv6W1XipzAnWe4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607497; v=1; x=1798212297;
 b=J280mq/rMe8fkNCk5quHpvhwT2bL2g5fK9+SIfoZzmCIAE7yXI/s8iAqHgvXKA8G+Qg4yIDL
 FhpV3TjZXnnImL2/QNDf8QMS5G5+WG1X1T65e98E7CKQaNfaiMoWt1zxFmZgcMlQ4E2itMeIiLN
 R+FgUISdXjpHc2MZgADz+3kw=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 04a4440591d64a55;
	Fri, 18 Dec 2026 15:24:57 +0000
X-Mizu-Trace-ID: 04a4440591d64a55
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 1/9] riscv: sbi-sse: Check ENTRY_PC and ENTRY_ARG attributes after registration
Date: Fri, 18 Dec 2026 16:24:37 +0100
Message-ID: <20261218152445.465486-2-clement.leger@linux.dev>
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

Once an event is registered with sbi_sse_register(), reading back the
ENTRY_PC and ENTRY_ARG attributes must return the handler entry point
and handler argument that were provided at registration time.

Verify this in the simple injection test right after registering the
event handler.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index 0dfabacb..ff08f8fb 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -530,6 +530,7 @@ static void sse_simple_handler(void *data, struct pt_regs *regs, unsigned int ha
 static void sse_test_inject_simple(uint32_t event_id)
 {
 	unsigned long value, error;
+	unsigned long entry_values[2];
 	struct sbiret ret;
 	enum sbi_sse_state state = SBI_SSE_STATE_UNUSED;
 	struct sse_simple_test_arg test_arg = {.event_id = event_id};
@@ -550,6 +551,13 @@ static void sse_test_inject_simple(uint32_t event_id)
 
 	state = SBI_SSE_STATE_REGISTERED;
 
+	ret = sbi_sse_read_attrs(event_id, SBI_SSE_ATTR_ENTRY_PC, 2, entry_values);
+	sbiret_report_error(&ret, SBI_SUCCESS, "read ENTRY_PC/ENTRY_ARG");
+	report(entry_values[0] == (unsigned long)sbi_sse_entry,
+	       "ENTRY_PC matches registered entry pc");
+	report(entry_values[1] == (unsigned long)&args,
+	       "ENTRY_ARG matches registered entry arg");
+
 	if (!sse_check_state(event_id, SBI_SSE_STATE_REGISTERED))
 		goto cleanup;
 
-- 
2.55.0

