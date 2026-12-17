Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543501;
	b=2E+2kXIMQ6ecRhPRk1+ujLGWnkqk7sEpM/q6WtNy9I8Se3c+s3smTsxtDWnrVc+Nf+x5
	 DFZONGMvg5t0QnODCNgtnvX6Im/I++uTgHI0q6fN53sXAuqqIuZN650z/UVWefg+QFygs
	 Zb3Dgj3L+zlvNRMxm0mvq7xEws1ZcdCuhasQ6HFuh+ot53EtwhACxik6Ig+SGRqJNU4N+
	 60FwksidNcDIUaHpwPPKpqbH2WVSM6Nyh89B+Vnuxm6VJJiVMUK0IwaOa/DBBrgYqTZfq
	 w4EBojzMZ4wVqnWgv8RvNkMddRonKS80OnBtUavsrLOkAv/TGSx+wYmsp2tDiA6+tvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
	b=IC1l0JmRdIJB7E21TzXTej2ra/i5te+pb0ebeOUH1lqv60EdUcOSPez1P0fCor/dZpNh
	 qRp0bhBlHbR9/D9wVGgzmVBt/sOtoSCvv9lTTttNY+4bCTolxCf+vCwKD1DCp/uySkJ6+
	 YiPEeiNaASX8mdQbLa4JeQupRl0peSeKzIubIsrjXsYtyStsh8Y5lUmpoGnFyJeP7tWOl
	 qtsouSFUJmmRACI318iM/Y0L55y5CGTuq51qH9kaDJ9815cfgL+ifwbS2KY3gHXkbqbhv
	 2K/YoXMFA8MeN+/Y+LG9yoxqMYqPj/+j3UQDhJYE0RGkARWmEWny4xUonQ8fIFG7VVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lEVqOHFW;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1251606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1251606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lEVqOHFW
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso611728a91.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543500; x=1798148300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
        b=lEVqOHFWIsQEFRMeJPYItWhy6ooB2Rf3dmy3+SmNxgCn6hZPlwyB0yYz/wHhcqPIcZ
         uMeh34QFXAlontMnJL/HEvF67yCVVPSRM7vKP+xUO0s7sl/ck/FG9YtQiQvJJa2ueTkn
         nguqMeh0ys5C2uvCwTIaTQfgUQA3zcp/Y/JDWKPe0FnALZF/WIPrdph731qnS7kzhdzB
         E4nh3NSdaQUT6MejlS3tbjvnWs0+VpRmsrpjsL2U1SOJdfI41tfyTNkbbTEPCuIxggrG
         CmTC3gbKqR/y6HC3wem8nqLs/K7UTs6e0iHNls1eQQYajQqu133fQHpyMwW33R/JIaaG
         xq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543500; x=1798148300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
        b=nOdLyzIWOr0TJkPyVVHmzehE3UTu6pi68YZ9kN4zv2xpgFRh55t/Mm43PcYW/JYjXx
         R+JCGkkg8kAnVoi8Qm7gDptT+T9GvpKWxM/FTWDxlFTYXB9SsOxIdJnwDqOr/GL+MeGk
         ISmlGzhX7x0TAQh/g7ql/ITjXy0ScUBiYUsGXnnNuppW3yGRkjDHNm8/tIKdZFe+XY4Z
         TtMvb7QSQov8zc+iBq7ztsIK3CKe/QOgRFuykgPEIo7LPNcSIEwiYeJiY2h5IBrYkhkL
         Wvr5NHUah5kyEnE9/hWvFu22yEVJU0MX9t4qjs18r4mA1Psbw8jVBAsGRWP9T257HWNa
         jejg==
X-Forwarded-Encrypted: i=1; AL+hErG/bHpo1SnR+XoOca+ISqGNI/Gwmc5ElLdT81+PiaKS25hbrNSHK/zuCkDESbNzdxDGrHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMaIewoZy2Aoze2okgthIKljJ5Qv2WAxsld1FCyFMYliUkl3Dl
	1yxZyBY3hImHc7fo+5dfiHwCIPaImlMUmUnxu8VedQNGJZZupLZGGSY5pBnea10SWZ4=
X-Gm-Gg: AZFdTZcWxsgjEOU5AwYUlMH78pejy/asliHv8TwvqElv1TkGRqiMjLOefVwvNdYxKyo
	a+WOP5qsZZEn2tnSMn7ZKnfp4BAnSE0aEqYMDlkCFfc7usJg3H4ik3V3Nr+3vUHQEP/P620QSPo
	sOeAjx2+ijLWIvwKhVWqU3pDvdt8LZ1fDnTezqJGKrUBFm6/0OZ9OA6a6dDCghg1RnEnE7+Ec+m
	2GnnuHnT4IGYUsnkC0sL3roBisnPBuekGPa57olyK6GBoi93p2YsXMBQqicIlmOyY0T92bYmA/+
	LiiY/oXjuVHGKHzRaAadI5hnDdb5kQrM/nnnpcrqUH0vwyrxeyeVMgekNJ6lNfDt4bMU/VUw2wh
	7F3z2r8K9rw0WRRcu9XhvTMBS+tdR/5wE8qLllNQB9j0v18EOMsepxADv5pBfiatKoZTCg6Nxim
	KHdlVS5h0lgTHKiToV44Dr7u64EaIaozghYrWUgZ7LIgPzeH6AZkjLMeac+npHmr+4mTFpy7YHC
	Y51D4iI0UfIrnIV5B8QiL+XqLLRYwLNl58hKc7QSRt5ve6CqgXDjdcnb63ZL2tfA3WVcpQdfLny
	1ZJARpk1Sjrb/SySY0J0ZhoZ1gH/bOH6JiGLSSzY+TfEmPwO9LgpAbJaLTb23xmwVP6KFci5Iq6
	l
X-Received: by 2002:a17:90a:d2c8:b0:3b9:4632:acb4 with SMTP id 98e67ed59e1d1-3b970174349mr2321193a91.27.1797543500089;
        Thu, 17 Dec 2026 13:38:20 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:19 -0800 (PST)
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
Subject: [PATCH v8 12/24] target/arm/cpu: Set number of PMU counters in KVM
Date: Thu, 17 Dec 2026 15:37:45 -0600
Message-ID: <20261217213757.2945959-13-mathieu.poirier@linaro.org>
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

Add a "num-pmu-counters" CPU parameter to configure the number of
counters that KVM presents to the guest. This is needed for Realm VMs,
whose parameters include the number of PMU counters and influence the
Realm Initial Measurement.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/arm-qmp-cmds.c |  2 +-
 target/arm/cpu.h          |  3 +++
 target/arm/cpu64.c        | 41 +++++++++++++++++++++++++++++++++++++++
 target/arm/kvm.c          | 34 ++++++++++++++++++++++++++++++++
 4 files changed, 79 insertions(+), 1 deletion(-)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index 1c2f31db0d30..635ac2168b58 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -77,7 +77,7 @@ static const char *cpu_model_advertised_features[] = {
     "sve1408", "sve1536", "sve1664", "sve1792", "sve1920", "sve2048",
     "kvm-no-adjvtime", "kvm-steal-time",
     "pauth", "pauth-impdef", "pauth-qarma3", "pauth-qarma5",
-    "num-breakpoints", "num-watchpoints",
+    "num-breakpoints", "num-watchpoints", "num-pmu-counters",
     NULL
 };
 
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index dfabcfc5eda1..f36a9678a8cb 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1207,6 +1207,7 @@ struct ArchCPU {
     /* Override the default configuration, only for RME vCPUs */
     uint8_t num_bps;
     uint8_t num_wps;
+    int8_t num_pmu_ctrs;
 };
 
 typedef struct ARMCPUInfo {
@@ -2166,6 +2167,8 @@ FIELD(MFAR, FPA, 12, 40)
 FIELD(MFAR, NSE, 62, 1)
 FIELD(MFAR, NS, 63, 1)
 
+FIELD(PMCR, N, 11, 5)
+
 /* If adding a feature bit which corresponds to a Linux ELF
  * HWCAP bit, remember to update the feature-bit-to-hwcap
  * mapping in linux-user/elfload.c:get_elf_hwcap().
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index a34de3d2947c..42383cb22431 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -764,12 +764,53 @@ static void arm_cpu_set_num_bps(Object *obj, Visitor *v, const char *name,
     cpu->num_bps = val;
 }
 
+static void arm_cpu_get_num_pmu_ctrs(Object *obj, Visitor *v, const char *name,
+                                     void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+
+    if (cpu->num_pmu_ctrs == -1) {
+        val = FIELD_EX64(cpu->isar.reset_pmcr_el0, PMCR, N);
+    } else {
+        val = cpu->num_pmu_ctrs;
+    }
+
+    visit_type_uint8(v, name, &val, errp);
+}
+
+static void arm_cpu_set_num_pmu_ctrs(Object *obj, Visitor *v, const char *name,
+                                     void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+    uint8_t max_ctrs = FIELD_EX64(cpu->isar.reset_pmcr_el0, PMCR, N);
+
+    if (!visit_type_uint8(v, name, &val, errp)) {
+        return;
+    }
+
+    if (val > max_ctrs) {
+        error_setg(errp, "invalid number of PMU counters");
+        return;
+    }
+
+    cpu->num_pmu_ctrs = val;
+}
+
 static void aarch64_add_kvm_writable_properties(Object *obj)
 {
+    ARMCPU *cpu = ARM_CPU(obj);
+
     object_property_add(obj, "num-breakpoints", "uint8", &uint8_type_info,
                         arm_cpu_get_num_bps, arm_cpu_set_num_bps, NULL, NULL);
     object_property_add(obj, "num-watchpoints", "uint8", &uint8_type_info,
                         arm_cpu_get_num_wps, arm_cpu_set_num_wps, NULL, NULL);
+
+    cpu->num_pmu_ctrs = -1;
+    object_property_add(obj, "num-pmu-counters", "uint8", &uint8_type_info,
+                        arm_cpu_get_num_pmu_ctrs, arm_cpu_set_num_pmu_ctrs,
+                        NULL, NULL);
 }
 #endif /* CONFIG_KVM */
 
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index c8a821d7fab6..572d0e294b1c 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1025,9 +1025,43 @@ static void kvm_arm_configure_aa64dfr0(ARMCPU *cpu)
     }
 }
 
+#define KVM_REG_ARM_PMCR_EL0            ARM64_SYS_REG(3, 3, 9, 12, 0)
+
+static void kvm_arm_configure_pmcr(ARMCPU *cpu)
+{
+    int ret;
+    uint64_t val, newval;
+    CPUState *cs = CPU(cpu);
+
+    if (cpu->num_pmu_ctrs == -1) {
+        return;
+    }
+
+    newval = FIELD_DP64(cpu->isar.reset_pmcr_el0, PMCR, N, cpu->num_pmu_ctrs);
+    ret = kvm_set_one_reg(cs, KVM_REG_ARM_PMCR_EL0, &newval);
+    if (ret) {
+        error_report("Failed to set KVM_REG_ARM_PMCR_EL0");
+        return;
+    }
+
+    /*
+     * Check if the write succeeded, since older versions of KVM ignore it.
+     */
+    ret = kvm_get_one_reg(cs, KVM_REG_ARM_PMCR_EL0, &val);
+    if (ret) {
+        error_report("Failed to get KVM_REG_ARM_PMCR_EL0");
+        return;
+    }
+
+    if (val != newval) {
+        error_report("Failed to update KVM_REG_ARM_PMCR_EL0");
+    }
+}
+
 static void kvm_arm_configure_vcpu_regs(ARMCPU *cpu)
 {
     kvm_arm_configure_aa64dfr0(cpu);
+    kvm_arm_configure_pmcr(cpu);
 }
 
 /**
-- 
2.53.0

