Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543493;
	b=HPeEBe05y5avzh16IbR24rwfPiUfSHJmjgoSnQlHWpbumSeAKE7nM4qkeEaoHHtw52nE
	 znRc+mQcl0o9yECHCc27rpsb9WFwrA5gg+W95G6Q4K9VCa5lNNgY3UDLqh2pf8wC/7DyJ
	 zGaNLvvctyoryvopJgbSqJUa/tvVQe8OznYlHabXo7/WGOIzqC5NbHiqtGwOcXvEjCQxn
	 nXmkilOgTFjTOCoMidJbEX5SL/br/AQuL6ws3XcNv5lrSUKh7EVUVGMM+IQJrm6mBUPom
	 glYvSPc7AcU0A0n3tcGICXd3e3r4f4nG9JF4Fmsv7Y8hVgEjvYPWydfA6T/Lt8dveHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
	b=hl6bsPVzSnvqla35eWUPj9Xhx/6RO9Xk9Ei7KVPoTvZuP69jMRs5lZ8aw4OlMOu5TDkn
	 vqZ2wv9vqFujc06MmHvUyDYDhJbkx6sGMKD51ISwh18SFI4oPFHSqiG+wH5sCrl9VJU1B
	 iQ77yskG5Qo9j3FqsdOLtaxWkbukd/lFc/kIeCfmMhLDOTt+sd5oL7uZTdF+2O2LZlIza
	 hR5MueprWKMW6d6JgTSTrr8WT0drmNGSVrLQVSyggAXD5itmX7A7k4BxZp5irekxpMLWS
	 JaBqg+ngI/kuFLL5hgjdeL4ONJQBEw7WKscedYKyjtClGtWQstpwlLbNbdFBunU3kWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aFRf4vf0;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A125606A32F
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A125606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aFRf4vf0
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e62bd929acso820375b3a.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543492; x=1798148292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
        b=aFRf4vf0ObgdnhXldTYv7JQYN07sVpepTt3eiyB9YuxKpYIXwxWGSY9YPZwVeRRo6h
         Nbt1rCeC0BNLl6NlXeL9UeQGPE3miFeFZPrXtgWiMWpzxD4M1hx8lUTNh+MCjBFSXab7
         hNKUiljj8K0kuQ8/NeUd6cOsOCQaN8K5CbphBUH8jM+CAISN58qkLlLPYAa4uhPLvXO5
         7bPAYx7XKtUFCNPo5fcCPid2w7vXxqw2MZKJPjKKU2Uk9MEg/LeO2c2N0fduQYAajtti
         O8J4AaCAKCU8OrZOCnZ7oKJq0+D4GXW8zOXRJHOm9l6fDH3YeaBQ5YX3QgAEsoM0y7v9
         lLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543492; x=1798148292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
        b=2RX+xh47EbwEIsZcUOpvJ/lSQdxvez8tHwaigr97OjTmqCWANKy4QAnQscQ7g0q2g9
         /X6x/7T+uq8KV2H2/LBwzktdLovswXpOP/Hbp2hlmTonRpNk5pzCDHMtOMuiV9AVlMx9
         iPbCmwa+zqde4GinO2Ebu41fufj+WB7jCBAQZnsyi8XO9FbrShxpQVrQYHcI0gwVNxwC
         3EaypMn1obdids/sTnUPJbzOuMv5DrfjJgtv5tIVxdy6suCYxa5uVBKpks4sdG/RH6q0
         Nj7D4rKRhlAhs/ASilsGyC2UPcsfNMfAfxmdHRKnWHs/WIRChxeHQN48MWEhp0OsQnQu
         kwlQ==
X-Forwarded-Encrypted: i=1; AL+hErGazvz16XQA4UGoER/np9DgBDy5AR2DiZYx1l5kMzhC8csGKlKozj25LAm3IOYXBedOoHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdjkcafH/EAb/fyiVq2dqPc3DOlgw8OlKm9gQOUsvzBYbd8aRj
	FfL9URDEV4kxeqFzoFtj9vSWi7OJtm6JUPhWCQMYN0UrZNFO7yWneTYfxiiHAAaxUzQ=
X-Gm-Gg: AZFdTZdb/8skD93JlvhIBw5AXQxjJeWoGIy4RKXkbPpb7H+635ZBAWhcXWU7j2nmOHK
	olNYs/vwfRJkmwNGLpOp/0ljEU1gmZFvuJzVJ5tha60tRsJ+NGVBNlKaCT1yptE/K0OpPZ9Y0oH
	55uQIl8mQZact3gjqj6qjbtStq4KkYdlOIIGsm15tCsim3iFsyO76Lrjzd1UCR2fXVwF/wLsG8E
	gS49a9HEN+zCyW1FUDvV/0r2O3xRbK4yJCPNXV7ow0M9eMqMTNbwKIyq7UDVnnDerzTTG3Sgmsr
	mYfLpX3n1WX0LmKJWVZJvF7a7PwCnACUonul14BG2msK93POEehBymSo4YowTUYNCMPCqpOBj1F
	H17pFDvWUGKb3b/mghGFv3fLYE5BJOJlx9dulsxsxocDcjGrKKKYk4wklzKu5RBvcubKapSR6zW
	mZgGfb45dIpTHPSGpSxwcRzs/RhGY7U1khmEWNeO8zETpjIAFsdhDWPcC/Bdb6I9NVVkh07SoMu
	1vh04Um3+g1EASsrA72l0wMT5Co2SjBMgw1w/hJmXGzK0cI+1a/pF8urpsG9UupMC8iDFfEKf+r
	fsuSgu0zDQwf9xkAfrF0wiY49VzdipAIUThrqbyGNmZGdjQRCWSZ3EoxN0Z0DXFSB3lf7OkcY+B
	uZw==
X-Received: by 2002:a17:90b:180c:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b96fad0d2amr2603410a91.3.1797543492499;
        Thu, 17 Dec 2026 13:38:12 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:12 -0800 (PST)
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
Subject: [PATCH v8 08/24] target/arm/kvm: Add support for PSCI 0.2 to 'features' flag
Date: Thu, 17 Dec 2026 15:37:41 -0600
Message-ID: <20261217213757.2945959-9-mathieu.poirier@linaro.org>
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

From: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>

Starting with kernel 7.4, hosts initialing a confidential VM are
required to support the KVM_CAP_ARM_PSCI_0_2 extension.

Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index dc1004785cb0..80296e0a867c 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -390,6 +390,14 @@ static void kvm_arm_get_host_cpu_features(ARMHostCPUFeatures *ahcf, Error **errp
         features |= 1ULL << ARM_FEATURE_PMU;
     }
 
+    if (kvm_check_extension(kvm_state, KVM_CAP_ARM_PSCI_0_2)) {
+        /*
+         * Versions >= v0.2 are backward compatible with v0.2
+         * omit the feature flag for v0.1 .
+         */
+        init.features[0] |= 1 << KVM_ARM_VCPU_PSCI_0_2;
+    }
+
     if (!kvm_arm_create_scratch_host_vcpu(fdarray, &init, errp)) {
         return;
     }
-- 
2.53.0

