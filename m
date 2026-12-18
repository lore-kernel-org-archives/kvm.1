Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607513;
	b=TzBphvKFY+9ks+REJJxVE6qewkpLX6HJcdXnY6cSy+t+ZjVF8uCwF1MjS38R9yND06ku
	 d8AuulCFbgOwBnQ1EWiM0q/YNursfvVDZQHrf4B0cmH3tDls81gEx7p/zy1Uxi+a8av1l
	 xO8JtpteajAQGfFE70wx38tuqtkVbDzM+zQDJ65P4EzF9Sfk7HuzozuCLlk7BlFWe/1kW
	 Dmh17Dwh0gaMs8/x144Q1cv9jcL2Nc8URuhvkQyK4iJ1LDszouIeYT7zaj6C0UeAYOcPe
	 KBoFzdlrp8SRrM2q/WiO7Q3hMQs2norP+Wbu3AeQiMZJmEaSSbnV0+LY0s9CXdGz6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607513;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=40OlvnpKCeqIrcwowSmYnMKOs+1KWCb1uU8BPHgoiTs=;
	b=H3tZlCZTf9ByR0qWTYrIQZH2f9WUgHm+H/SrpbdK+eurwVwt+ZE1+OtD61LZcfUs7x4a
	 Kvbd9MFYbo8Jo8YLD4EgNN6PTG3DKmNdWWX7/NkgRlFw/JXCRIewP8NlD+AIGCk5TNK14
	 ZM3CimRL1hQHb2lrscge0q9T9Z7X4aNpnbTkOv/Jfih1Ue92rslK2ahKNV+wio3l4YOcX
	 /6Jh8Y44I0vhnCheHh3kzncNpVYUIAGqcCUBrKNF/FzLBzvWyyuqnt6kINV4QWzDeX2hJ
	 nhIW2gwSyKE4q3cET8PRLVu15M4A/bn2syuU1NIJiuPWf87k4CX4zMgacqFAhURQRHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kIM25OVY;
	arc=none smtp.remote-ip=91.218.175.158
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15701606A697
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15701606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kIM25OVY
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3ejYbwiVoiSs/m8mqg6k/0LfgsUocCkCEXT/27fHbCA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607505; v=1; x=1798212305;
 b=kIM25OVY9U3sSCFH0oPFIS80FaStLdHtrb1m1+bZx08QAW0WhCQQzyB8N521PGM66cSpspnO
 4e2Tp1eNlDBtmLGITQhpQ2e6ySNl3CtBfHWai8DqT9x04Rce4njwnETfAPdsu98/bUSPkYPA9kA
 C15p835RGlnw/PA/b0aWl1aA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 35c4421db5a4fe69;
	Fri, 18 Dec 2026 15:25:04 +0000
X-Mizu-Trace-ID: 35c4421db5a4fe69
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 3/9] riscv: sbi-sse: Test multi-attribute write error ordering and atomicity
Date: Fri, 18 Dec 2026 16:24:39 +0100
Message-ID: <20261218152445.465486-4-clement.leger@linux.dev>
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

A single sbi_sse_write_attrs() call covering several attributes must
return the error of the first failing attribute in attribute ID order,
and no attribute must be applied when any of them fails.

Write PRIORITY (invalid value on RV64), CONFIG (valid) and
PREFERRED_HART (read-only for local events) in one call for a local
event and verify that SBI_ERR_INVALID_PARAM is returned and that the
priority attribute was left unchanged.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index f27f2e7f..35671440 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -266,6 +266,27 @@ static void sse_test_attrs(uint32_t event_id)
 	value = BIT(32);
 	ret = sbi_sse_write_attrs(event_id, SBI_SSE_ATTR_PRIORITY, 1, &value);
 	sbiret_report_error(&ret, SBI_ERR_INVALID_PARAM, "Write invalid prio > 0xFFFFFFFF error");
+
+	if (!sbi_sse_event_is_global(event_id)) {
+		/* Multi-attr write of PRIORITY (invalid value), CONFIG (valid)
+		 * and PREFERRED_HART (read-only for local events)
+		 */
+		unsigned long write_values[3] = { BIT(32), SBI_SSE_ATTR_CONFIG_ONESHOT, 0 };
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

