Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847408;
	b=APKgx4+bjskvVhapv1+lP0QxAGnurf+gG97AjXUqF72zaQ768NWdASfOAUv+h43pDqr1
	 nfhPzL8tcIJenTwWb0bQc+wmdWxkPBYHFBuAQEEWWHvpWQruAIVqawtIh3fSli9ld9sYA
	 Qf0NpgzZTeCr0rsbfNp4IcIa2whHwTQuEZW6adReE4AdRB884MB5v5+zQ0WQ9li2Eqk7n
	 DksfGZItcemrAENo68bWREWo/hn0JBb5mCqvjvaCl2hjtGvxuYYU7sif09fe9zMm2iZdc
	 bSPkwpWLtwBGDizelr7d51BtrTQfkzvzAoS34sIsA2j0kybtSktE3sqltVUm5LxbUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
	b=IHnsRRuJvrAB688mi323u+Hna1FLAbut41IcgnAe7amcgcLifMkKw48SoJ1E6NutJL+S
	 Hu8f42XYydvQdMzyKmO3g3kj5mI2mOR24owjOfeOA8HTvSZOSkfAbPe6X7xqc2BYZ1zYO
	 Qd0wHAbU3ByLqNPRWaPlRdLEiZ9Js+NdT5FTnaU97jbCrbVGQ/TU8Jt3kOmguVQ/eJimZ
	 kVIHFg0CA7W63IYCM4Dh8TxBLPJxsmVshfAMAQsfjXo2agnzhvuT7wwASn5B5BkzsyaJ1
	 K2IgvkpmVrYxVz+ubIb4Nc6LRMg6rCEON2Vag+Yb4DnunYTPBGZG7a8EkIySF8L/QKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ju7gGdjm;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38250606A323
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38250606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ju7gGdjm
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f1a4443407so7094295ad.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847407; x=1797452207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
        b=Ju7gGdjmqbdVim8NApgYnqMKdTt0zf6SWljXAHjpRBbYLcwD+uhOppwyH+29e391Qf
         KXImz9OLjNGUqtZ0j32PKcXjYLIekP01vhmck+ky1dkfrw0n7KQnKhaqXA4k9vZMbUqV
         7pgtpf8AgqCs3a+zEqqDrReUzKYSYpKLQWbEBwtr7Oi3EW1YIRmDTsFKLyeQvdbfNVpi
         RPA3JDIPeIVREgQuHQsaQr+w5M8C6glo00O0YKj0OeRwZvzWt7ZLHl9tV6hZrJ4/SLMB
         uhIFfJZvAZpiUyFeTvDRMjLB9RTNrmBI099uo8xG4TMwxcdnUIgl+64SW7/OmiCyrTh2
         OkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847407; x=1797452207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
        b=tNrrVryKLS2UTeEKvvH+P791TbGWyPQu9DGdpR/uuUUG/VtsxZ4P+iTMfQLl/UL+cS
         75jLBZUicNaNmQm4G0XshSvmVcTfLeyxBugo9dl+0+Nq7XqapvNVtGIi7ripdJuM+k6V
         cNRrUkn87CPvH450/WGBZkh/L/8NKOImC17XxoXjghRt2ZmKLnATKkxgmi89IsKPYs50
         WZGbfxuvCSIeqKH4eR+1TWznVsBjUWXOpSGR0Ax15vwbUTb0KPQ5YAaoGOzuvDRupkPF
         +r+7IooaDabTQGMTqDOiWpaajopT+0MbubHK/btEJ+gkAeISsVuWNZJ7iY+NTvT6L3vx
         KhVg==
X-Forwarded-Encrypted: i=1; AL+hErEnlNzYDwEtx0jktZVU3WDnfwhEOorwm87RHXQSKe2P6/KiWYezQ1Hpcm8/Y+ue4rJ2SNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqee6PW1YexoN9vaTKk2QVSvssjMrV0gEFz8LYFKVMKoNptLVf
	DT8H/8T/lIezThA9nfuhtx4v84i9JJT+IwXGQWBot5pawAwntaJ162KrZTkKhlcWsSM=
X-Gm-Gg: AZFdTZeCvop7USyCBmFrg1dlpukMa1YZzTGjkGsc7oK7V1oSGnPca7rHzhjHY29OiBf
	lXR19sZPKDc85+P+JuyBBjvsV/FQq7V7j+nOcRJs0vu8RAOIzur7ngcs0FzDOg4nfaI2iQIGcng
	AD044ALk49dmFvlwtKV1dMuU9GWAfVatgqBBbNYhuXOsFM8IDCvv3EE9QrapCP8hCWmv0MwQ5M9
	iipywCmgZjMAHvw4fEJ2C9lKDKvaUq1MA1vqd35AYouLtk3U72cjjki4g2c1aa1M6sRDFJBwQ+n
	XGdfpGjSaUllJrpkh8PaatHHKOpeb/jJcaQv+XN8VPIhb8PTiyKB8wvfMFOIeVqdrPoxIDt4d3b
	kcH19ccOKniRh16opEBjMiGdJCzoTVI/SXRrjEsYL/ORuMid7PFtW4zBAQqOCphB9opSkAjItRp
	GcfCPPzMGOSIKlpZu6yJkVW0WZSSrvtuDY5XPjI+RQrVuhDU5sMn7XIvbbKRqmTb2fTPP2urZ8r
	ZHJwDbjbF8bbFBTUVuFfPJ2RAfg9bIGIu0LENus4qLDnBqUliGCnTVtENjeSYwlyg/w45j6Yg70
	982LU5DjEW1Y7e147QMAk8AJviDklQ7BoZcSDZoVAH/pKrvbBlBOFQPb
X-Received: by 2002:a17:902:e551:b0:2f0:4a4f:635 with SMTP id d9443c01a7336-2f42c599efamr42305645ad.49.1796847407544;
        Wed, 09 Dec 2026 12:16:47 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:47 -0800 (PST)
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
Subject: [PATCH v7 12/24] target/arm/cpu: Set number of PMU counters in KVM
Date: Wed,  9 Dec 2026 14:16:15 -0600
Message-ID: <20261209201627.358877-13-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

