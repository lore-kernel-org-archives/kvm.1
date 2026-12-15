Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350493;
	b=d+lVOaBkEl42x2f1A0NyrAE1SPryQJd4EfKtfc6T0eRrra94s5ROorGFKv8daMjsGima
	 uuKqTcljCPAH8veTmx5hhBPkzKevKYE97Vcc+bw3k41V3B1AItvGK54lWuicyxrtzjEhA
	 aAqx/nCIQyMjwKRCcLGJiHEM60dXclay3pOiK62dI/C2dCBs1zm1Qc9OyOxbKlkSaoZwt
	 Qs7NC5PwgFPQ592KdIZX23kFvMQMpmFRAa7W+XGpyqelVxPcJheCblYqPqGEBfARtZx56
	 AamWh+bOjZ+RkA7mic2QCIvSBrrqdfm9WsWQyrSi3yWv/eS4761gQxrcpCI1rURfTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350493;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AKFTBJGh7bxVoQ05L2G99CtL6r+CddB3hncRQA1XfSQ=;
	b=Yp6jzXtianTeVxJ3/eXMlzbU1NdKdez6OhrGgs4pYkDNtmMJ+31ppd+wPHNTbCvfd/ug
	 /N1Ysz9JZ7wN9xynmXdm70ypI4btqnuDlpKrRsoXL8lmi94cXM+4D1P3/z0Rtb6vOKr3I
	 2urPs7qpzOA2Xsv/CXjbw8IgSSjwCJjEBUxuAO9ZOSVklPq216sPAxJ7fmtuJeWk8iafQ
	 oJN3Dm43A8cOTZo927owzV1KQSoXS/wj/ddxHvhRdR+tqIVNju0a5zuzanMiad71ggKbU
	 UbO3WsBIELDVVE88oGaDxmgAC9IsnIqJZIOQ6AxqWxj1PFATVgICTpLwB1RSWzAM2kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NjMsLIIv;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC82606A31F
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NjMsLIIv
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=q1G3KbKxotHGVLDCscwEm+2CRSo0ehrU/bC6a8ytRFQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350491; v=1; x=1797955291;
 b=NjMsLIIv/fmrEjJar7QamWuV3KmZNryWEpTIIv85xj6ijLvswj8NP5NdoyI6qz85uUuk4Oe+
 82hPKRBJ22sm76wWWNSNP74ffxvBrvpjEuDmQBmvbzN70aVKmP0ZgrLT3RT9mnqVpM+3525kqW2
 foDxXNCYeMQGrSHgA/Obqo7c=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1f9901a1df35d44;
	Tue, 15 Dec 2026 16:01:31 +0000
X-Mizu-Trace-ID: e1f9901a1df35d44
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 4/9] riscv: sbi-sse: Test enable/disable state machine error cases
Date: Tue, 15 Dec 2026 17:01:10 +0100
Message-ID: <20261215160117.254207-5-clement.leger@linux.dev>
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
index b8ec1038..ada1563c 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -334,7 +334,7 @@ static void sse_test_attrs(uint32_t event_id)
 	report_prefix_pop();
 }
 
-static void sse_test_register_error(uint32_t event_id)
+static void sse_test_basic_error(uint32_t event_id)
 {
 	struct sbiret ret;
 
@@ -343,6 +343,12 @@ static void sse_test_register_error(uint32_t event_id)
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
 
@@ -351,6 +357,22 @@ static void sse_test_register_error(uint32_t event_id)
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
 
@@ -1306,7 +1328,7 @@ void check_sse(void)
 		}
 
 		sse_test_attrs(event_id);
-		sse_test_register_error(event_id);
+		sse_test_basic_error(event_id);
 
 		run_inject_test(info);
 
-- 
2.55.0

