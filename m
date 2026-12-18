Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607515;
	b=Q2n2b+f/Fd9JcUqEaaJzFPMTNaAgdiUPo7dRvH2MCrtIrkmn+KJ0H3bvezxCSbDSuzGD
	 lLubbKvvEkuJuIcjkEgvxVkhySrF3PsACWNpXU0fGHC0usGzDnXEHIkreUGJLRA4jHnmA
	 pwZrhl711O91tL2r06I8I1AW/7UeqtrquHPuvaxw+vRRyIvVrNmsYc9TAOQKouAH43Vgw
	 trlIjzxV6DgDQqTr1AvzSJY/FS41zr8604ZOx2i5wOoijBqmHbiu1dwRqRa191SnyG9qg
	 xta84V+0pmgMPx4ByyPj60hZ2wWAr6+nWbIwF3KAkNYoD6Gt8q4h5jjCLTYAok72u5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607515;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IIchDy4fG8cTX1L6NYYrEmBtkFR/R1Xozj9f+4503EY=;
	b=jfhAForG0xKOnwLGXexqp86T2Eu+cEPXOjENy0oqXaAIzomGiCz+9AyCSX9Ngrxnhy1I
	 NGiA30U5MGeXCe7JzhLWTm0Js7QEGcWQdxb76MJj9lgaokTHndb1QORwvl2joY2vMInto
	 rB7vRHIjVG+jx8BPhMrDtRJiZ8VWrzPy6/Rcx1qUDGHDVIPNxRkNrwCcjQXFRRbVERo6e
	 Tw14cd2b4QSc5txJXJ0QoIBqE7I+b61jOK3JEoNA8revoyjsEPq6XC1KDjRdk7AHMUtWV
	 03RM1m1O99h5kaHDtip5u/KERVY7e8x3w864Mh9gzdKBxZvvynW8pkt/5bcXNYdYekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="aFmVeJd/";
	arc=none smtp.remote-ip=95.215.58.51
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF0D606A68D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF0D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aFmVeJd/
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=evX6bUZVqGy9AcTe2mMOfLat68lgrU9TsVthiMI0vZU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607505; v=1; x=1798212305;
 b=aFmVeJd/WkaojqLphfM+YQv0gjNAX2lX4kcBJZrci65sjMCgrAkSG6BZCPCzDmaVQh1kDsXp
 z25PeVghF+wfirR8LqW3tnXKea5vRRjgxzEUwtrskqhMPrYnEoWLieVZx91ZpRbwHLHNusCFTAF
 XAAN3H4OWVKmozLBu1d+sS60=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ee6f5440d2e228a;
	Fri, 18 Dec 2026 15:25:05 +0000
X-Mizu-Trace-ID: 2ee6f5440d2e228a
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 4/9] riscv: sbi-sse: Test enable/disable state machine error cases
Date: Fri, 18 Dec 2026 16:24:40 +0100
Message-ID: <20261218152445.465486-5-clement.leger@linux.dev>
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

Rename sse_test_register_error() to sse_test_basic_error() and extend
it to cover the enable/disable state transitions of an event:

- disable/enable on an unused event must fail with SBI_ERR_INVALID_STATE
- disable on a registered but not enabled event must fail with
  SBI_ERR_INVALID_STATE
- enable on a registered event must succeed
- enable on an already enabled event must fail with SBI_ERR_INVALID_STATE
- unregister on an enabled event must fail with SBI_ERR_INVALID_STATE
- disable on an enabled event must succeed

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index 35671440..f6c92740 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -336,7 +336,7 @@ static void sse_test_attrs(uint32_t event_id)
 	report_prefix_pop();
 }
 
-static void sse_test_register_error(uint32_t event_id)
+static void sse_test_basic_error(uint32_t event_id)
 {
 	struct sbiret ret;
 
@@ -345,6 +345,12 @@ static void sse_test_register_error(uint32_t event_id)
 	ret = sbi_sse_unregister(event_id);
 	sbiret_report_error(&ret, SBI_ERR_INVALID_STATE, "unregister non-registered event");
 
+	ret = sbi_sse_disable(event_id);
+	sbiret_report_error(&ret, SBI_ERR_INVALID_STATE, "disable unused event");
+
+	ret = sbi_sse_enable(event_id);
+	sbiret_report_error(&ret, SBI_ERR_INVALID_STATE, "enable unused event");
+
 	ret = sbi_sse_register_raw(event_id, 0x1, 0);
 	sbiret_report_error(&ret, SBI_ERR_INVALID_PARAM, "register misaligned entry");
 
@@ -353,6 +359,22 @@ static void sse_test_register_error(uint32_t event_id)
 	if (ret.error)
 		goto done;
 
+	ret = sbi_sse_disable(event_id);
+	sbiret_report_error(&ret, SBI_ERR_INVALID_STATE, "disable registered but not enabled event");
+
+	ret = sbi_sse_enable(event_id);
+	if (!sbiret_report_error(&ret, SBI_SUCCESS, "enable registered event"))
+		goto done;
+
+	ret = sbi_sse_enable(event_id);
+	sbiret_report_error(&ret, SBI_ERR_INVALID_STATE, "enable already enabled event");
+
+	ret = sbi_sse_unregister(event_id);
+	sbiret_report_error(&ret, SBI_ERR_INVALID_STATE, "unregister enabled event");
+
+	ret = sbi_sse_disable(event_id);
+	sbiret_report_error(&ret, SBI_SUCCESS, "disable enabled event");
+
 	ret = sbi_sse_register(event_id, NULL);
 	sbiret_report_error(&ret, SBI_ERR_INVALID_STATE, "register used event failure");
 
@@ -1309,7 +1331,7 @@ void check_sse(void)
 		}
 
 		sse_test_attrs(event_id);
-		sse_test_register_error(event_id);
+		sse_test_basic_error(event_id);
 
 		run_inject_test(info);
 
-- 
2.55.0

