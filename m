Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607520;
	b=kwyU0Q4I23EcjTmOQazVB2XyiXuEweDy41xOXWdzDCYnhpL79J//X1isbmtg5iED4tBd
	 qbskT+V3nquPBaN3bnAJa8FqALVjitWX8l0raxO2sLA3MH5XPqyS3H2SCkECUFABj/MAn
	 vbRwUqmAZ0CUCzwC+yLRMl7iz3eLPTlnHepg35m+EunyAIU8nNTo+hHMMOGUAEcVYA1qF
	 urF2INSfxMn+Ct+Cj+5z5WlOftRvwNXnIkdfKFy+Mhxu/LLnaqLa1dfD6JqRM4+/wmvfE
	 hU0PeUbxqU6bW1pPBoda5cSW02kY1RJ5maFacfPf76aZHjhS5nqIU2GSDKY3alEiVDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607520;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xB09imcjgvUvYUTm3WLtUcPpywMfCCItNCKucSNxs3s=;
	b=0xYbQfUhGwqp7kK3QKcp6fLTpFUn14KMO0x3hngCuAIL6HFR3SB2uLcNbmCFOh0cza3Q
	 FRH+k51/KERM1mK4WIXEssURIGD6dXXMt6GFuxlvfqmn0PMLqeOT5LfYPa0meC6JDF0gL
	 lwU6ROHXZyUYW45vIqakt+/9RWjwQrty0QB5gNmI5KHsVO3KiLkX82pHSarongFazd4Kg
	 TU8SmOnweiB05X6VQ1jXOdJI80tIyDzsgk0a23/Z2K/2cNsgvGh0J5BpLgw2RtH2R0b9f
	 yORrfgBg4AG3TQcB3OaOJR/2E/xpy2vSaSrghy6Rj+vhWliggCU9HRRfinvLolVm18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rr7kXkvV;
	arc=none smtp.remote-ip=95.215.58.56
Received: from mta1.migadu.com (out-56.mta1.migadu.com [95.215.58.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249A8606A6A7
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249A8606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rr7kXkvV
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2VWVuwtwWn3haOG/PHKMFnQAGen7KAPimOFrlHS8D0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607509; v=1; x=1798212309;
 b=Rr7kXkvVn1rMWAK1L5kYF3fuhT7jSyy2eYUNdiNAzzUi6jcJUZ8gbDReUEriSVVVIez+tiV8
 QwA+81Da9xE8lJQ9F54l1ha9f8gC7zem0ZiTnSeiFRm3rOwHglX87TeEXO3Kho5sW4Xs+yYxufh
 sjeGNxGrFUuWbvDSwvWoxwjM=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f1aff9358ed5e5e1;
	Fri, 18 Dec 2026 15:25:08 +0000
X-Mizu-Trace-ID: f1aff9358ed5e5e1
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 6/9] riscv: sbi-sse: Test all reserved event ID ranges
Date: Fri, 18 Dec 2026 16:24:42 +0100
Message-ID: <20261218152445.465486-7-clement.leger@linux.dev>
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

Extend sse_test_invalid_event_id() to cover all reserved event ID
boundaries: local and global, ranges 0 to 3, start and end. All
register/unregister/enable/disable/inject/read/write operations on
these IDs must fail with SBI_ERR_INVALID_PARAM.

Platform specific event IDs are not reserved (the platform may use
them), so they are not part of this test.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index 844d5929..48b7e824 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -1227,6 +1227,21 @@ static void sse_test_invalid_event_id(void)
 	report_prefix_push("event_id");
 
 	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_0_START);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_0_END);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_0_START);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_0_END);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_1_START);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_1_END);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_1_START);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_1_END);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_2_START);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_2_END);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_2_START);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_2_END);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_3_START);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_3_END);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_3_START);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_3_END);
 
 	report_prefix_pop();
 }
-- 
2.55.0

