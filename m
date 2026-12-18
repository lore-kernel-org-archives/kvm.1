Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607515;
	b=YO4W5+taUU/tJTXfx8EfKbdIQUBDIA0jLTEkEajSOzPX26UQXrXJMLm/ctWLZi9+DZNM
	 09Z0Rv0tPtJWIRSXZo+duVS89faJJlp2AjD72iUFdiW11E8Q1d+Cwo9VJDsNJYfruve7a
	 igK9GcGV+moLYau8Z5LLdXxLBjoAISB2ibXaGgS9q2/v9xVI7dbTThMiX0zHH8LaTgt9X
	 /At6dOKL2+cuamcCgvV2HuhYe14zjkfNU0w/bGHRt17YazZLPl87VIwcHth1DVDmUSLPz
	 OgyhkKZKkBHmQcHSLCD0wSHsw9nCc1j2lD/bToehm0fX0EX+guHX6WHe+NXM0c3tTLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607515;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NSIU1Mk1rK31MM7HjBA9bAKQrnxMVlghx5aDkXR8QW0=;
	b=SFeuoDy0IdMN4p0Kwxby5IustxMZHlhyg/7/z5Zszxz4TuS/Gt+AMMWs8zOosOEvNQES
	 BDHBbspYjKkRB+v4UmW04efPRb1q1aIbkX9i1J5Mlrg7yR4WAtCUM0eA/lP8IyaPdCXgQ
	 q1ZL2L9w84/NXSTnbdf//fJCfOcNf/fC2TsWb5ChnrS1QPoUhnaQBY18mfmKrWX0qXfU8
	 +6+kFdPhczu+dmMnBNmgYkG9Xpp91SfZONBDRB6yeXmo2zdlcb3Bi0y89ALX1qKFgFofu
	 FlgdRSqXwiLrAEjW9nh51KeSJgL8leT8VL6yM6Mr3aSIEan6YyIWg+E2iKuW8SXpHXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RYkepJ4o;
	arc=none smtp.remote-ip=95.215.58.57
Received: from mta1.migadu.com (out-57.mta1.migadu.com [95.215.58.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC329606A698
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC329606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RYkepJ4o
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZqzOOEaxjOJddyTdI+cCQ54mZK2t/E+7iBPOE1t4syA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607510; v=1; x=1798212310;
 b=RYkepJ4oGCqpuEKKtrz95/K/FPq21/2TeiiiO4EpX2J4MDjkPnvEyT5Wdn8E4n/PVnvm6vDn
 XNjH5rkHpr7F1OWzlLiZnZzP4W/BwiMpMbfBWFZxYrW8PFCB6CWDBGbT6Bb37ZKrYJJN4Molykc
 zS68WPYWlQqzN7noVDTgEDcA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8285f7ac7c1f0b9b;
	Fri, 18 Dec 2026 15:25:09 +0000
X-Mizu-Trace-ID: 8285f7ac7c1f0b9b
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 7/9] riscv: sbi-sse: Check that software events are masked at boot on all harts
Date: Fri, 18 Dec 2026 16:24:43 +0100
Message-ID: <20261218152445.465486-8-clement.leger@linux.dev>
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

The SBI specification states that software events are masked initially
on all harts. Verify this on every hart by calling sbi_sse_hart_mask()
from sse_secondary_boot_and_unmask() (which runs on all harts via
on_cpus()) and expecting SBI_ERR_ALREADY_STOPPED before unmasking.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index 48b7e824..4661fdec 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -1269,6 +1269,11 @@ static void sse_check_event_availability(uint32_t event_id, bool *can_inject, bo
 
 static void sse_secondary_boot_and_unmask(void *data)
 {
+	struct sbiret ret;
+
+	ret = sbi_sse_hart_mask();
+	sbiret_report_error(&ret, SBI_ERR_ALREADY_STOPPED, "hart masked at boot");
+
 	sbi_sse_hart_unmask();
 }
 
-- 
2.55.0

