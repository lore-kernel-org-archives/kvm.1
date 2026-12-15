Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350489;
	b=iaf3WnKR+Me08NjSUmOd5jvQjp1DK9LmphCBj/OBqDGduLokg+FeiL+AXPs5t5AxaQ+z
	 6JrKg0tYhUug1VFlx6WLhNJN045lby1WCwkzFjwRD3hxl2Z0m34iq2wK1VSKAYxXED2zD
	 7CYonIZ6pEKbNlBat9LIJakyoZW57WHpT+qvXkcuDFaFfHedg3TMCtghsRGN7QB+pEw4g
	 qyr4a/890FMTRXubzs6bXfWnnnuDZwpq0Na1Ai4jT7A8LBEKKog4O1Q1ouLOTN3lt7wS9
	 D8awC6yhKV8AkavhlCwFOYA/g/01/XQunZesVOo4r5JSZHpffcnQIfJCJfRdVV8+jwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350489;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6tNz2mC1l1/Ue6OL3t46Jfvm41cycxcGM9e6rgWhci4=;
	b=o8BjTkh3Pac/J6GZPGS01XVxWMp3t1LeM1Ii3o5fdyCUQ1j4tjgK0kbf7/A/oi3hAI+q
	 nxeIJst49kYmD2zTtzRLT2qOLeaMwLvN6L1HtqIGrpllbFpzk2HIv3A59cQREq3+5x0vF
	 4rKy/79u5pDdQJKYJhZJJrZQ7WPp3tAzMlcuFxWKcAjK/X+1bUvg2BHSwLlnNEa0eC7ZU
	 xP15dWkU1jrVlEQOs6r6JhJ/X9SCa6aAm2G1ll50pZNW/ct94m3aU4QPFKyLYTRcRVyn8
	 veO+U4LO6nTo/tYWKe91E/hxRQ17AH5gP5p9JzgWd1zX3BkdYayvVEfzGSlFowiXV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="edcB7sP/";
	arc=none smtp.remote-ip=95.215.58.201
Received: from mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726C3606A322
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=edcB7sP/
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CdvkXPKkzWFwitZVgid1M0qrc83woTv6W1XipzAnWe4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350486; v=1; x=1797955286;
 b=edcB7sP/nO699DiMfyt/QWRZLP0qTXi9G5TrJapNhrAbjULZyszw/EAkpDY4qraoxnfnWpaX
 Sy7sA4ZCw0GnKYDOslcjPHsnQDyqe2H/l8riRt62fNcGTycj96eJb5rppm/r82tzGiF8YG/n8sk
 y8GeCPxecs6lXQW4AlIduVZo=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 90c34e49d6cee50a;
	Tue, 15 Dec 2026 16:01:26 +0000
X-Mizu-Trace-ID: 90c34e49d6cee50a
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 1/9] riscv: sbi-sse: Check ENTRY_PC and ENTRY_ARG attributes after registration
Date: Tue, 15 Dec 2026 17:01:07 +0100
Message-ID: <20261215160117.254207-2-clement.leger@linux.dev>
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

