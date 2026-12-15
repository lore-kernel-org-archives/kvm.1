Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350501;
	b=zAh4Nlojj20eDJYbWcZG+eYal5yVfBonPwVnxeJkiwXei1uXPmg5RuWNOvFEsYFgCwAF
	 dpdp4rruAUExbis3VElT3VdSLutVr/BvggWBCOk+/Ib6eFP8JnIW+lGDLGLRW+FB2bdLn
	 xDAhDMtR6TGrL2XRvOMZ6RMYfR1+yeTOX8+bhXgUMaZ/rxNXqufQZpT2TFVoxah4/2kmZ
	 P1ffeWXn4qwxC3IWA6B/5Pb3oJ8Vp2R0zyyUE5+vPwIc/QB/MKRcT3n+6I9ao9SvGuzTt
	 cijfOEGWLPV1dZlRTN2+iCMP5LoDbHuwOWWza+CYXr/Zt1IYLY5Rv/dzn8N+IzzreaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350501;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fPVzqT+ep4bT6ej6Y2SxR9+VbrVH7U0Vj1zRluCyayU=;
	b=vQCvJqoJclMrajnzer109HQ9R6EORIYspFxcEfSo2zEnskDasKyOAZFMKY+CBpZ1nYGa
	 fv/SSBgOj5GkU9or9QhbteYWapg/VfvyKTUBYq4HHCdtxj9QTmBIlMhs0Qr9rSW1m5sJg
	 8sjbft7To56TuEAxeCJyech/Y3HITJbbyU3aookMW34WFUQ/VCgL8KQ9tqoOEUA9BtGhD
	 MZSlfisclWos8IlzYuLpp9dBkSgNgjnVMurVoGdFfcbGJn3xnJjgD/PrIL69crOm5KS8u
	 0H6uVx/xG1kgJx07A5AYlMcIMxrPKS7p3Y/a5vkL5XegZjxyJjZJS1Tf3vQ2jqdaZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dZYY6kp1;
	arc=none smtp.remote-ip=95.215.58.212
Received: from mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997FA606A32E
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997FA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dZYY6kp1
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rollXF2FskeeM1Tu5ozjXQlsuMGB2OW3FI8mlmx780I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350498; v=1; x=1797955298;
 b=dZYY6kp1qsAvDDmbVJfkEZJIzWXu+T/JjiEJQUmGNxjtfiNYL+7HBPJQK0rFn9S63B6S0Bbj
 U99UNgtIulORKNXsaS1GwZbl0d0ux2xcRM/nJdg4g/6VztJsuR7R76ZKBCWO37lOVdC3woZppHS
 2ziLjpDm5H5qP1gte2WlqfEw=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8e9e022f2234399c;
	Tue, 15 Dec 2026 16:01:38 +0000
X-Mizu-Trace-ID: 8e9e022f2234399c
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 7/9] riscv: sbi-sse: Check that software events are masked at boot on all harts
Date: Tue, 15 Dec 2026 17:01:13 +0100
Message-ID: <20261215160117.254207-8-clement.leger@linux.dev>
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

The SBI specification states that software events are masked initially
on all harts. Verify this on every hart by calling sbi_sse_hart_mask()
from sse_secondary_boot_and_unmask() (which runs on all harts via
on_cpus()) and expecting SBI_ERR_ALREADY_STOPPED before unmasking.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 riscv/sbi-sse.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/riscv/sbi-sse.c b/riscv/sbi-sse.c
index a5e82e26..10cc1825 100644
--- a/riscv/sbi-sse.c
+++ b/riscv/sbi-sse.c
@@ -1256,6 +1256,11 @@ static void sse_check_event_availability(uint32_t event_id, bool *can_inject, bo
 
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

