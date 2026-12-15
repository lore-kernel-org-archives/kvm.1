Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350505;
	b=F+fv/56K9CUBd63q6bz/j6PA0fIrcKOwHLE1Mds+P7AyMD9IpbExEW2mXfA52shLeDDv
	 w/yATYJwgITLOvDqlE1gIQInhwFkIrgpdR8QNUvElENWiyLgiayNPF9r9/x4J/RFJcYhB
	 B00LcMEjlxM7v+6VDZzv80pqMBGAUqo6xzZkCZ4uBrNW6eKwlk49x8Hv90mBkkyDH0RVL
	 Gzvye6PV/BSvSwU8wYMWtQ9I/GqdxgLLAhf689vwXqkm8C8qULH70biP0jKfLDexqntP3
	 VDKmxwx0Yw/eGBO/VJc251ygQ5pf7Yuwqb1MZV6QaBiRS+oZcmnLBUFRiteoO1WwlQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350505;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1aHFB41z2ko9hEw22zXipZoODa8Mx1UtPp+htKtBjFA=;
	b=B7G19iyN3zPuxUzlEumgoQPKQygW7J0HtA+HmXbhcu2R3udWTavLXdFqDGCBTAGvTLOT
	 I7X82obaI8FxlUP260l0UUjiZwlYDvl0YtkGKeP09ND+8ynXtWbqxlKePUraFMV0bAlhC
	 Xj4zGeDnyvEVhQdt8wShhqqZkygQ9TRiFPDcu5RgQB3NZx5J4OEY3QbOsWeCuemln6viJ
	 jqoRHe9sxPQS+QTy7F8tkHR3wuXjbcSNECp5argEFr0DNliUxmUIeYMX5IYSwXZxlcV0R
	 5hyAT/9pKO5KXFyaLMGWxZPkGromA+fLixb/T+7/oTDqdsrXmejlMgpgfG4Lcj/udbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gg0fPWWL;
	arc=none smtp.remote-ip=91.218.175.105
Received: from mta0.migadu.com (out-105.mta0.migadu.com [91.218.175.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7EA606A69A
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7EA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gg0fPWWL
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mlWG3RF8ZTGzK1XG/EpqrITi6NCpqfhjMA08pzwR32I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350502; v=1; x=1797955302;
 b=Gg0fPWWLhNaw1iMdDXu/5+DMNG/HNTjLOHhtxTGu3d5YoExXWt1T1kLLlnoAtebonDly/gv7
 Z61ro1jsgrY3hLcXKNwD2LTEcbj1s2m1CirEDfRIRsw0STbCUpoueoeiL/7XJcurHe+/9OjjXZB
 KYwfdgNDezz57qtql99nkxEk=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 444864a12b210e49;
	Tue, 15 Dec 2026 16:01:42 +0000
X-Mizu-Trace-ID: 444864a12b210e49
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 8/9] riscv: sbi-sse: Check lower priority handler resume after preemption
Date: Tue, 15 Dec 2026 17:01:14 +0100
Message-ID: <20261215160117.254207-9-clement.leger@linux.dev>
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

When a higher priority event preempts a running handler, the lower
priority handler must be resumed once the higher priority event
completes. Record this in the high-priority test handler with a new
resumed flag, and check it for every argument whose next event has a
strictly higher priority (lower priority value, or equal priority
with a lower event ID) instead of relying on the handler address.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index 10cc1825..99808e97 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -961,12 +961,22 @@ err:
 struct priority_test_arg {
 	uint32_t event_id;
 	bool called;
+	bool resumed;
 	u32 prio;
 	enum sbi_sse_state state; /* Used for error handling */
 	struct priority_test_arg *next_event_arg;
 	void (*check_func)(struct priority_test_arg *arg);
 };
 
+static bool sse_arg_has_higher_priority(struct priority_test_arg *a,
+					struct priority_test_arg *b)
+{
+	if (a->prio != b->prio)
+		return b->prio < a->prio;
+	return b->event_id < a->event_id;
+}
+
+
 static void sse_hi_priority_test_handler(void *arg, struct pt_regs *regs,
 					 unsigned int hartid)
 {
@@ -979,6 +989,7 @@ static void sse_hi_priority_test_handler(void *arg, struct pt_regs *regs,
 
 		report(!sse_event_pending(next->event_id), "Higher priority event is not pending");
 		report(next->called, "Higher priority event was handled");
+		WRITE_ONCE(targ->resumed, true);
 	}
 }
 
@@ -1090,6 +1101,11 @@ static void sse_test_injection_priority_arg(struct priority_test_arg *in_args,
 		arg = args[i];
 		report(READ_ONCE(arg->called), "Event %s handler called",
 		       sse_event_name(arg->event_id));
+
+		if (arg->next_event_arg && sse_arg_has_higher_priority(arg, arg->next_event_arg))
+			report(READ_ONCE(arg->resumed),
+			       "Event %s resumed after higher priority event completed",
+			       sse_event_name(arg->event_id));
 	}
 
 err:
-- 
2.55.0

