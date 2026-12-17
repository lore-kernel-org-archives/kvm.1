Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543486;
	b=EY9OP4SiqSCtsU/5KzK1aqHwjqD1tQv0LHwp3cF4mWS9wFEqrjTw2fqf/byVM5ULY34Z
	 dbAfK812STAep4KQ8RvCyZ6GySIi6+LR/9hc4UYRN/pLsZg2M9fpwv71vPfXL44uogmTP
	 QQHTCUbWPB1KYG6aX/0BK4dzbuK0nuuqa5jVVZEbhl2/agEzvAMz9jCPG20NYcqsatoAl
	 NhHnnzkGvTFaomdFrk3IHcukZAj1nddkKvRST4SeWMgUDemQZ3aw4yVHcKGHOeg9fnTPk
	 t2gT/XYxzn3vpgR43LIQgRk9qokw+6u0b4LNKnxJARIMGkDgAUDOtjRh961oVKKaoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
	b=WyVY58BmHTFN/coGuZlrXCTa2IA7OMllrRlps+iqic33SaCAoCQAhwxHFo+h0ShPmnG1
	 vehLF9WMO8u8q4ne53MjpF+I/AlepX7tcPSbH2piv/my/odKg30YrQH0wkK2t2xD9W2/s
	 zDDZQum5gV0tOGdETOoumP/OUb5Ti3DC06f++HJyzdNCLRhrXHvptUr8AZ+y0DRjwhP+c
	 8pLMbiYEPpKtbe5rUtDs5LkuqWRn9QogeubFQuMmqrRo9NpyFVyx59ow9mbziXa9Vw2I7
	 euYatWTFedYalovQx76CqCNvsLvdhK+I030tno1UKt9V/QYKs75/j/NfwWJPgyo7QWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eIJ+K4GW;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B1E606A332
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B1E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eIJ+K4GW
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b877050391so679074a91.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543486; x=1798148286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
        b=eIJ+K4GWRbMTSU3jfk1TWZ5QXLgMjOScaYk7rvUHZHc7U7By3Sz14+4O2tNCZCGxpL
         0mkYj3gLSaDwME2i+kC93/KqgJYg2u9K16CkWQ1sskAGDQ7GrUjM4o1Qigpakt79LZ4t
         6SZcGSvyM6oMBGM75RE/Fxxi01xitcn5OvX8rPQKKv2LRRaxNatFLDnf4Uc1g3XE/JnA
         YRanRQXrJAOBiraTMtHCjBVSfJUIRHt+w1WZftFh0LF0msSpmgWTkwgaULmjt7XP1jM7
         KLfJ+mYNrYtUc/3VLJrrXTdIjds7eb6+JWeSwJE879loYOQMon13h6U27rDUZbS4yXZm
         Rt3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543486; x=1798148286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
        b=EOty74fmTmfWCp5XPUolQvYxTDxUQ85GXQc3sBV8ikdnp9unpvfABl2LtT+ql2MrJb
         B/MJgpubPQDMvy7q762SoDGHZ5+Z7ept2NBKriQgueennJdcLfOmwb9z0wqp9Ymrggxe
         eYObE1oecrNSSilXzaiNpyocb4mnwMKC04G+lM7LqrqscbpjNTinmq7oDyDQ3zSc95+s
         k/ZuE+iVQxtEwBFfli0+kelYZSebFb/QjOCXxm/VvkLEzu/ScfygW/+ni52eHNxQmNji
         2OLgGWlUQZCG8SKx5LkSOvnMIWhhugxO9xDu440RuFGH7uvQCAmmp0IozDk3N4bdimR2
         kRhQ==
X-Forwarded-Encrypted: i=1; AL+hErGBDB8MBOCJgrROcuBGhDRSyrmZAStP3k3Lr24rPjV3F2x0Hm8xUvvB6HxWH73oRva0DbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwC+h6haZJ/M97lqAS4TJhpbpwmZ4AtlF//Dx47dnBEPzNE3LH
	qhRza+C7ChpEZCsJ9BO/PUra3yVZUFdcNqXfN3+beJYHX7YnK18E+IiYWaLTd/r4KZk=
X-Gm-Gg: AZFdTZcHk9thjZ5T58eGfQvJXJLPmHHUTIcSm9ohjsL8OU0wUWGt06xegIv+mTfa8FU
	1aWAxxwFYkzzc2SpRWeSF9Jq9Bu8AEroZvj7CowI4GegWIa5dGdH/1u3wdvZ5pOW3F8YptqHY8R
	d9hvr1egRy2sBD7fD9YrMB7PYlV32x5cqLpNusPWHqV3qqJrPTOoxQINDcgD0uLrMx97cwbP3we
	oATkA7YCy/+4Z0NEUzvAJAoOnX1VKvGu0/XOy3agF63aBKBSeBMr/ppSfrnJ8AVRL5pWPe3B9Rq
	IOOxfBeCEpt62l04rXnoqbHcsR7OE2QTD4qYThAg3edbnzPFEG4H/KWfdgRes8D60v9mZsNXyTQ
	h4Itjv62w+ubDiWzcqgflquWhmlrphj3Uj2AQU6I0tMELnmuSxau8bRM0/snZbvMLgHTlVuJoeW
	9a7MQcHoUgYAX/oCPPERaJurZb5wSZ67YYVLTj/NPC+fp02Pg4H6cqrumGVSk4fUcOUqzoVvgZB
	UxfF5yf67HdLW5lnmzPybimSr++QEKwLj0TIjI4WRkEo0w3kD+AjdzNnFPHrytoyC38ajHCcEYx
	ugJu1MWjeAthNHrCbcdfj5T9ZyOKDXLLT3tbJNgBbgT6QkTu5ac4M9NS7M3lM68mZGcT8MLOw5E
	X
X-Received: by 2002:a17:90b:3952:b0:3b4:fcba:8c50 with SMTP id 98e67ed59e1d1-3b97013dd72mr1566255a91.23.1797543485603;
        Thu, 17 Dec 2026 13:38:05 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:05 -0800 (PST)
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
Subject: [PATCH v8 04/24] target/arm/kvm: Split kvm_arch_get/put_registers
Date: Thu, 17 Dec 2026 15:37:37 -0600
Message-ID: <20261217213757.2945959-5-mathieu.poirier@linaro.org>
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

For a Realm, KVM is much more restrictive on the registers a VMM can
initialize.  To prepare for Realm VM initialization, split the get/put
register functions for a non-secure VM in their own function.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 04dd85ee2776..5f40b665cb7d 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,7 +2257,7 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     uint32_t fpr;
@@ -2360,6 +2360,19 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
         return ret;
     }
 
+    return 0;
+}
+
+int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_put_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     write_cpustate_to_list(cpu, true);
 
     if (!write_list_to_kvmstate(cpu, level)) {
@@ -2442,7 +2455,7 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_get_registers(CPUState *cs, Error **errp)
+static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     unsigned int el;
@@ -2545,6 +2558,19 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     }
     vfp_set_fpcr(env, fpr);
 
+    return 0;
+}
+
+int kvm_arch_get_registers(CPUState *cs, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_get_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     ret = kvm_get_vcpu_events(cpu);
     if (ret) {
         return ret;
-- 
2.53.0

