Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350493;
	b=j3pfUJLoajNGogI7JiztED1fUJ+/V+PnHa9yIE6xmedWCQLuYyRSYdxkg84G5+a1RL7x
	 CbGyVGHg6LCmqSfbVDJ5NykOa9oYMvRJ2JBRu6+nSN1yMxlXT9oLYupFLmyKfZyZ3cn6C
	 fgD9cqyVzSJAjiQeGDR5esNO4SjHVTQY+R4m/jVsGdDpLcKdAjCWJ+sE+7EGUkBvkOCjl
	 QJm4c/My3WANGaLXjWfSWRlwTI2Z6aVpAYlCvbOaXaWqp3mnCj1zKZxD+k/P/n9mGyk2A
	 HC3lWOIt33mZC49sBzKWIqAbXCZd94hXS+WTq/Xfe4zbiYCEO6vo9uhak1oV4rdKC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350493;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x6EP60A/4OyQdabsV9Fs6QeFMYUcxFeGGLCg4tCzvGU=;
	b=K76jPJBtlWJDO5aK2FzeIoKSeE9UZEiQtC4VW4+mhj5zu9dBGYNXodxgTuOW3IZHvTA4
	 YdAYCC/wnx1pTpbaPm9+N++8aLpHOWkv/cEqX5HG3aiWcyC7MSac0SsX9eUWR0hyq2kLZ
	 UBU7hQLbhuET6SAg7vY/61jLXkayQESp6xhq4oQi83dshYkUgKy3WxAUbvuF4/oeldubI
	 T36t0R0reGUS3Sl+Xc5OrsYGVdUacv12oyNtYtyfl/aMiMvcRzlzgQNxkQZceui9uwPYn
	 hIuE+WbcKatlAPXt9dIChg7C2gFprlFop4J5pWXjQ2Kydlxc37mH7AyPipHijf0115A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q5Wky8nf;
	arc=none smtp.remote-ip=95.215.58.204
Received: from mta1.migadu.com (out-204.mta1.migadu.com [95.215.58.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A81606A321
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A81606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q5Wky8nf
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=taQltksK3d+jieFedKKkmpLm9V8ee/gMnbFcEL83BeM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350490; v=1; x=1797955290;
 b=q5Wky8nfAOofi1C99AJvCeNTZAqZ4UAseFkNQmmnBptSBX8mR6Xu4oQ52J/j9E4TNKQSMhlu
 ng4HJIoaCF1nulms4WzSxALtUr2filEsnFYkPYTmOVid7MARTVz/8W+Fu92TEe5uK9YhSGO5/Z1
 NM30pWQmDiPkGBweC+AsIq/k=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e65bee16e50d16e7;
	Tue, 15 Dec 2026 16:01:30 +0000
X-Mizu-Trace-ID: e65bee16e50d16e7
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 3/9] riscv: sbi-sse: Test multi-attribute write error ordering and atomicity
Date: Tue, 15 Dec 2026 17:01:09 +0100
Message-ID: <20261215160117.254207-4-clement.leger@linux.dev>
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

A single sbi_sse_write_attrs() call covering several attributes must
return the error of the first failing attribute in attribute ID order,
and no attribute must be applied when any of them fails.

Write PRIORITY (invalid value on RV64), CONFIG (valid) and
PREFERRED_HART (read-only for local events) in one call for a local
event and verify that SBI_ERR_INVALID_PARAM is returned and that the
priority attribute was left unchanged.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index 7072e66e..b8ec1038 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -266,6 +266,25 @@ static void sse_test_attrs(uint32_t event_id)
 	value = BIT(32);
 	ret = sbi_sse_write_attrs(event_id, SBI_SSE_ATTR_PRIORITY, 1, &value);
 	sbiret_report_error(&ret, SBI_ERR_INVALID_PARAM, "Write invalid prio > 0xFFFFFFFF error");
+
+	if (!sbi_sse_event_is_global(event_id)) {
+		/* Multi-attr write of PRIORITY (invalid), CONFIG and PREFERRED_HART (valid) */
+		unsigned long write_values[3] = { BIT(32), 0, 0 };
+		unsigned long saved_values[3];
+
+		ret = sbi_sse_read_attrs(event_id, SBI_SSE_ATTR_PRIORITY, 3, saved_values);
+		if (sbiret_report_error(&ret, SBI_SUCCESS, "read attrs before multi-attr write")) {
+			ret = sbi_sse_write_attrs(event_id, SBI_SSE_ATTR_PRIORITY, 3, write_values);
+			sbiret_report_error(&ret, SBI_ERR_INVALID_PARAM,
+					    "multi-attr write returns first error by attr id order");
+
+			ret = sbi_sse_read_attrs(event_id, SBI_SSE_ATTR_PRIORITY, 3, values);
+			if (sbiret_report_error(&ret, SBI_SUCCESS,
+						"read attrs after failed multi-attr write"))
+				report(memcmp(values, saved_values, sizeof(saved_values)) == 0,
+				       "failed multi-attr write did not apply any attribute");
+		}
+	}
 #endif
 
 	value = ~SBI_SSE_ATTR_CONFIG_ONESHOT;
-- 
2.55.0

