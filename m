Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350498;
	b=miWzxVQvCDVm3dmfheLeTE2LTkGmxREw9rk/VLvgfd7R7UBvrCKbSNbcCCE4ye8v8sNx
	 Ahnwz9oVICCEqAwnR5DZjry3o7iACSi/ryIIPhEkAzIZHEQyIE0exF6F75TsOiMYF4Uya
	 7jZc9deTmLQ7QBrqKMrGIpyRWpEenx0V1XiUqDskXJ1BjK2madcRb0C+LFuScI25HPskm
	 fWQ2Itz7IO63ceQoQRyddpwlhEmM3sbNbPLiVvTXgtRYCEV2n9xJGhEfxCyO24K2rSUKR
	 0y6SFBqd9pUMvRqfifrJjh8BR9C24oWuZalhXyciVLr78xfdMZ/+J/NpQ7l/BPSSPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350498;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VxwZF/TZKzCfrscf3Jyj7pOEIBEQosdfr3/17CXKgk0=;
	b=FpcG+K/AgD2ZY2kfeEOdKUV7AlhaDel6FbaUHrwMHVLmNuT59ygfEMoXhbLt/R3iSges
	 dHEJNMaVDsdWKxbQn/6d5Byv+1ZrEO2q+VeDH3YHnyC/5mj2SKd9ncpsst2Z5eBQAXAx5
	 1fFD9C6WQM3prEMMamwUkBFLhg/nXPXYyUplXujDQwOKucmy9uNWuBry5y4jHkGOUgD2R
	 ILQ93a5/8YWTsi9VgeQ9dLxIHZUJpkH1YPJIYIon6G+KGozzQ/5UvUWZcDm/rxQ0+9Zen
	 W++MutdzEWQKL0lST37KYZ6i5YRmKh6phLWHPUbK+nx9vKY5ueyw6553It7gG8eNgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPiuCDED;
	arc=none smtp.remote-ip=91.218.175.101
Received: from mta0.migadu.com (out-101.mta0.migadu.com [91.218.175.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65363606A331
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65363606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPiuCDED
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BZSe8n8fp5SUuh6n84hEKbXg18/YvAn0KRWNlGYEzJc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350495; v=1; x=1797955295;
 b=PPiuCDEDnkOU2QulEYLqshplONV4vVNTGK9Oq+xtyEv0wmV0PPbfH0SWk9Sc9448R58P/06x
 CD3KOt70bCLaS6QznZ3eZS1efO6qE5o3m2upezbRxH5PKTni/WdbVpjE5GJlZA2gZlWYK1m23Wd
 pCAi3yuINjG0+vky+sS7EQP0=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f8799cfd1d0cfef4;
	Tue, 15 Dec 2026 16:01:35 +0000
X-Mizu-Trace-ID: f8799cfd1d0cfef4
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 6/9] riscv: sbi-sse: Test all reserved and platform event ID ranges
Date: Tue, 15 Dec 2026 17:01:12 +0100
Message-ID: <20261215160117.254207-7-clement.leger@linux.dev>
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

Extend sse_test_invalid_event_id() to cover the remaining invalid event
ID ranges: global reserved 0, local and global platform 0, local
reserved 3 and global platform 3 end. All register/unregister/enable/
disable/inject/read/write operations on these IDs must fail with
SBI_ERR_INVALID_PARAM.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index a90bb7a3..a5e82e26 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -1224,6 +1224,11 @@ static void sse_test_invalid_event_id(void)
 	report_prefix_push("event_id");
 
 	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_0_START);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_RESERVED_0_START);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_PLAT_0_START);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_PLAT_0_START);
+	test_invalid_event_id(SBI_SSE_EVENT_LOCAL_RESERVED_3_START);
+	test_invalid_event_id(SBI_SSE_EVENT_GLOBAL_PLAT_3_END);
 
 	report_prefix_pop();
 }
-- 
2.55.0

