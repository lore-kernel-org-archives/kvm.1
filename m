Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543503;
	b=m1rS1x6AN1Cr7ojXypzZ1wGtl564TYc1yFGHXEVkNqlMVH/vRi78AJidcFsgXUXmr3g4
	 /IN3TsAuDaw3kQCNohAkZi1vJIA7Ahb2DDUhMoppbRHKDdqd2dCAknZA51LwMNTRVnh99
	 C4lE4mN1Hkh2LJN6vGWAitzTB9b9Y4qfLsT6PkjLYeSrnBsFKVyXdz4QwhrLLw+2iRhEx
	 yvKcDloo6EHRBakqPi8DXT++Qn2e13h1gyVjmcCTwCDVgq8d4eThwXxaRtlol6M2zDLtg
	 Qr6cLJy5UzRn/kwRe1aY/kg2y+ma4jQ+Sb4ToDyIVBhm31NJUl2M7GyfrTSVY4HexBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blbqz59DbMA2Fm5FApGDZtSJt9x9uPWy6bE75vXl3o0=;
	b=a8fOjTOCXVigeSKX/1/j/RqJwsaBB2Ur02JoxviOjlFwm4bavzM12jvM1NIibIfifIy8
	 wF5CzYSn/W1ohZpmBONpRVyMyGuW8ZntIDt9EZsjhcQDACni4gkHq01cJq4oKiwp6jaGR
	 YaumiSXIpEf5gV9LH1jBK1/wJ3SG5eApCPODvN6MVspqn9iKlRDelW66HKB5NR9hdzskU
	 SB6edhY3eDC8NxCrukqisVAm8JQ8ew5g3GIWKRRCB5TKX9RtOvo5bsF//6nNzemx4wvED
	 vRbrdN/tyorqWoha781rKdtPSCbxjSMoZEXqWNVj4X85+d8Hoqp8m1upmwuXYQwun1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cOx726QN;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAC6606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cOx726QN
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so707079a91.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543502; x=1798148302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blbqz59DbMA2Fm5FApGDZtSJt9x9uPWy6bE75vXl3o0=;
        b=cOx726QNcYQNgiTIf0JfU8u4lYds0ckXeQFhMGyZj23OnXO7P7C0kkzk1tGBmwZFJx
         r0I8zo/wQJhF80FgKfPWfr67LmE9IpbMH5jBzeRoSL1DcRLfGcoHXTBwihwD7gTYDqWS
         OFBVwoBOV3yPVn2u7A+3SZ3V9xO1nwHDCAWzYC0abY4OKP27w8tCEkSkra2uAvjFhc1Q
         GkWGEW8RNJqYliMC7G14p5stHzXxdMD63dixjn/h9EqVgTMtFkfTy4nBWvKLufQvODtp
         4QEN0Y2WXk6DDGN0G2tPqP8n4NMFLun3XYd1/MJCeB6pJX4c/T+YAkeersrBVNkBDnCs
         EHGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543502; x=1798148302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blbqz59DbMA2Fm5FApGDZtSJt9x9uPWy6bE75vXl3o0=;
        b=j1zRVceb5jMAy/UaBcVLzPgqE67SXsTHT56v+wyQUpP5CLdYnyXASNRS7AARSqR2F7
         t0tnBsNqcO2XYPQrAE6IBKCV96dbGfI+8w/iHCEDZg8SC8FavrG8fv0aTwX5VMaon+eY
         qFIuKx2F4L3R8bW95/8YVuKqZtA4cCPJ/wLuKBkwQvasSqc2IVUoAI7OzvBg6uGz1Aev
         x82VwPpV6cT4meubCiYi7xqxABiUHHe8rvYcmzoxT2x2eogsUnjFfr/p3YlSJzhIrKHA
         0zA4sZBABUuzbhbqXQ31ci4vvAvtiOY7K9T82WHT61o3DaWTVLFhNkXtQ2FrsHCTE3I4
         wXxg==
X-Forwarded-Encrypted: i=1; AL+hErH52879U3MzR/LSVOTBvLek3P2K1DA8J9vgIA+T8saLVlKw1iCj0d5OcFQHS/K5Pvh8b9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHogk9SrzJBT9gW8tFffyuD8nLBXri8Ntsk4p25icQVR97yzdmH
	+wBGTyIHgAgeUs2vJ69Nl8khF9GF5wjiv+ooNrh6A1Rc4fgs6afchlWGXlksseboLbM=
X-Gm-Gg: AZFdTZeSU3DTObyhL9I0fMtlDkqSHB2rvrJ84jf2CGoq81p3UZNG3PAUIcjMEQ9I6/O
	i3PWYqBqBxn1mR8zqDcYIV8y+dL6rWBcm9rG8H79LdiVg41dyuiSyf5UBqe6o+nPvJYPDvBuI/N
	1ShCd/Mr0IjRkiVnYm0hozKr+zdX7OKL2dpPtL5kg49bMsXDbX3WroLEuVTMxrnFVwCbMMMh7ru
	JE+4ggO8k6GHgdXU0VT+p4ROBzZq2wMlQTo/0oEgYsyJJnGGSAUsMtEZiPA7TNjLeNjUsuY7wka
	IkkhKCbIjgiFM6ZARr56FGr95L3yqbh8msUucKwNNB35K0hjVpZ9B82si4O/F2SskCn4PfIhTs9
	nYtg05WCcSSYr33gEuW5XwFTDdgBcuu1t4BvE/E/ysIN324fOPJa4LuYtB/Ohdfjs5dCXPnsasF
	OwsnAjV1/Az4+AEuLpr/zpxEwQ2T1YQ27V32e4EFmonYwTp9qxYMka1/Js5oY5QTfgUZLVJRA3r
	cMhUnkCxDMCvNXddpNg4XgZgiFd/thoH32URxdYz/VQEmr945aIqKy33XOQfgB6ZC1EDKSBEwMP
	4ZbrAI3HMmg3jJUqjarXLFhk5CD5OGGK54rlHdV5lHxcSaI23VmNrZ/GBm7R56tguRWOBAmkpUb
	V
X-Received: by 2002:a17:90b:3c8a:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9701a4a76mr2278088a91.43.1797543502302;
        Thu, 17 Dec 2026 13:38:22 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:21 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 13/24] target/arm/cpu: Don't read Realm registers
Date: Thu, 17 Dec 2026 15:37:46 -0600
Message-ID: <20261217213757.2945959-14-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The host cannot access registers of a Realm. Instead of showing all
registers as zero in "info registers", display a message about this
restriction.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/cpu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6fd..526d277bc54e 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -975,6 +975,13 @@ static void aarch64_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     const char *ns_status;
     bool sve;
 
+#ifndef CONFIG_USER_ONLY
+    if (MACHINE(qdev_get_machine())->cgs) {
+        qemu_fprintf(f, "the CPU registers are confidential to the realm\n");
+        return;
+    }
+#endif
+
     qemu_fprintf(f, " PC=%016" PRIx64 " ", env->pc);
     for (i = 0; i < 32; i++) {
         if (i == 31) {
-- 
2.53.0

