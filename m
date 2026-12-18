Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607523;
	b=I7vDzXb7TkQhKsHlAAczZ+5HrIA4PG3mw4Nh/Q2iQNNOea/I9EChJ/Gc4b4fT2BqUK1G
	 OyS80qBFnWxPxd4xHCW+1B2DKcOxXGG0GtJEKujsFJ6k40/eV5tMrlhLKqBqHIFQO6qk/
	 dKbQorzJWXyPi/iol6bTG/1N7vjOmlecRHVweh+ZM0mXH/OndMeHWYqLU0JQSaonsuAVm
	 07O0w5DCZG13eDmXtoHB+3LlG/kk9Jth13M/fOim7jZ4r50vwgkVIKREZVWeb6AVqLzKH
	 /nubn5C8rc67yaFkq9uq86TY6IMSv/L7pDIzVVfVjtpEf/rWr+aarrDu0iU54e7H4uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0YfwsfogZ54NKE8eKXU24ZLl5bKBoEyTTxogNiKYgGQ=;
	b=06oO0nrsx4g1v/sjnbkwaltTRTFmdRmMZ9kFXXoNOXfdKGGNRoCOu0QUBi4b26yhwTws
	 OK0uQzNFiNVV9SzW8BDeyom9DyGh+CaTAn3m1ECAWSdS79BDgrvl8wXVqjNFEcMC0IKiI
	 eveyeCbFguEAg6jyV0S3BCTFZQCzMFSgA4wGVRkLyfDggHdRgDSsIssoy8gqfmZbCXX9e
	 iTmvHp+6cWhHZv5fkO/FcR8Clo+12xc5LXh47pMKJ8thsMeVXyyKWWaQ15Ka5t+5zlzc+
	 0/HMtkQbp8FXCp9u67aqHyaE6rZuXUV0QIOJaC/HfSvKImnVx41GD10nmEccpNCJhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xRDGT7v6;
	arc=none smtp.remote-ip=91.218.175.163
Received: from mta0.migadu.com (out-163.mta0.migadu.com [91.218.175.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A36606A68F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A36606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xRDGT7v6
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HBCkcIq2g//ydBrbWaj4k1Jy0WAKK4GqZ6tqUbm8Ilk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607512; v=1; x=1798212312;
 b=xRDGT7v6x9ON88Klaza7UFtGXVd/oG0vwP6GfLpamnsHC18/u4ep6xVFBkgM6SVdTPt6mI6A
 lJbDrk3v2z/hqKEOphscGH+NEPwOIY+Ka2XxqCwXn7KN7WbZAZ7WzRCZXpktYxm+4kgnF1d1qMd
 wZcm3NOYjwUcpuZ0jTSUQXsw=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c99d764f067f426c;
	Fri, 18 Dec 2026 15:25:12 +0000
X-Mizu-Trace-ID: c99d764f067f426c
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 8/9] riscv: sbi-sse: Check lower priority handler resume after preemption
Date: Fri, 18 Dec 2026 16:24:44 +0100
Message-ID: <20261218152445.465486-9-clement.leger@linux.dev>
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
index 4661fdec..53601f52 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -964,12 +964,22 @@ err:
 struct priority_test_arg {
 	uint32_t event_id;
 	bool called;
+	bool resumed;
 	u32 prio;
 	enum sbi_sse_state state; /* Used for error handling */
 	struct priority_test_arg *next_event_arg;
 	void (*check_func)(struct priority_test_arg *arg);
 };
 
+static bool sse_arg_has_lower_priority(struct priority_test_arg *a,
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
@@ -982,6 +992,7 @@ static void sse_hi_priority_test_handler(void *arg, struct pt_regs *regs,
 
 		report(!sse_event_pending(next->event_id), "Higher priority event is not pending");
 		report(next->called, "Higher priority event was handled");
+		WRITE_ONCE(targ->resumed, true);
 	}
 }
 
@@ -1093,6 +1104,11 @@ static void sse_test_injection_priority_arg(struct priority_test_arg *in_args,
 		arg = args[i];
 		report(READ_ONCE(arg->called), "Event %s handler called",
 		       sse_event_name(arg->event_id));
+
+		if (arg->next_event_arg && sse_arg_has_lower_priority(arg, arg->next_event_arg))
+			report(READ_ONCE(arg->resumed),
+			       "Event %s resumed after higher priority event completed",
+			       sse_event_name(arg->event_id));
 	}
 
 err:
-- 
2.55.0

