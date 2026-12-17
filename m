Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543499;
	b=HNNtSYZ2LeOBM/dnqDiUThTfHfBKiVA+T6SJKsS8Synhx7Jpy3WrMi/edtXuBFZcvvWL
	 HF8ms03n5LxEGFeDr6OUif9EE1T8cN+vDGWbs5WZt8WMxgxhPv+51iSegQXyUT/q4LxYt
	 uNLb+Jzcu3jUCRaNLVCbVxXTcdPyu0CbV13bmjcEuIvtMfM8LRGS+vdyoRr3l2haV4A1M
	 4Ob96Xh2cREdNIB9L2u/NQ4CIGBbDLfAr6ht/xDhKvLma6Q39MNXIWW7NoWixvhwGF4f2
	 GiPgHK+IJiT4la9VW5U2rae4S0+YpRSIdHDFqAo67Ucg0p6IvL8g5udW27aGkYrr9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CyA3SEtVAYsvKr4mkOVI+9l6CkCv7zCE6lbG/JjjfMo=;
	b=ptRnr/iFXJLTfRjQEF3CiWWdoMsCt9k0OBQxJ/XWcr9eQpWeEGJUvej45w70XNwqSRNo
	 1VPkOq3yWa5Iuds7I0QutgXEZHrhqemrujnKr56a8nGM0ib/bM3MHhOGM88+5HyyEJzuP
	 2XxvHhWn323KBXTGXzZPdPDQ/60Dz5GTEsZhwLJVF8WSZc8FsUwyrKPyV4lAZSrDHWTLY
	 q+ktFRPDxFmSaQnwQyivXNYU2IQ1vv+FrM1pHVsdPo/W2CnZdGN1mfxSY263yS8xnQlPT
	 00SYbyRkQeJmjCnEIB/F+n6eQF8QNUoEBHqYiBqP9bfhsKNLi4ZOJ+eG187jwgfz8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=omkxAIg4;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1B0606A334
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1B0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=omkxAIg4
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b439e37813so709129a91.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543498; x=1798148298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyA3SEtVAYsvKr4mkOVI+9l6CkCv7zCE6lbG/JjjfMo=;
        b=omkxAIg4jC7WuZS4OZ4Brqdq4R6QuaRFVCRl5vKUs/zXbqgcItVGlRGk570porpjKl
         SdEUgQcNZCFSv76hMv6/RqVy3GzfnIJf58GPt7oBLUmfhaG+0bYm63e20Tb1pdgD3gnc
         eK55G0qLvrzTarhhHdeoLXyMINggWHvQOd4GlLvGYed6W+dnhAy26jzGQ0EtrNL4BVFL
         877eECe3YKQFNdMcM04BQwPtEUQ7fHW2vCILUpRnbaRlS8lT0Gbf/JrcXKkHu8BZFLGM
         wYOYILWARaxiU8XcSggM6iCQUrRjzoFF3JSLJHdr8qMSfKQbPs5+KhHrShO2W9f2JK6S
         EoQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543498; x=1798148298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CyA3SEtVAYsvKr4mkOVI+9l6CkCv7zCE6lbG/JjjfMo=;
        b=Ml6/Ji0eQ2BhAZMZfSt6QlleF4KNoxv3riYQ736gg/kQMeksJ1TFtETNP4ql30xFh4
         xZmkAaHkiFfRDjN91Hl8z1RDSHENODyBsSRFn3oiRdBkQsvUTVAllK9+94kOtGQ/Ycbl
         TK9xDtLZvkIUxrRns75KAKS1rxezMqU5phvu/2KVn50BZg8uNVhGtBrwx+5Xx7MXzC7y
         1GfpkJLycuT/F8Cxu4qNHOgICEKb+thUpoAW3Dlm1IP4dc1iR0CI/3FCjoj2K4XT1Hgj
         0uXGzM4Mn9x3moufU6/AyhIYcBwmNFo+16NcMLCVdkLchocYGKG3h85Fjx0Yc+A+CT+u
         VL7g==
X-Forwarded-Encrypted: i=1; AL+hErExtM8ji08gWxxAOgCU8+IvOnvoP2RKKCIacH5CH1E7DaL9QKU+ETnpwZPBHd99qHkO94U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGljn0C1ou0ZfpzOBnu5NB6Gy4d1/c01qqzPdm2CU0F5CMXih0K
	v9l+k7RkPBDRj8ZDeeZ1IldjtwT5u9MVoXJM8GW2SErMI24wiGmhlSQZWDhbkmWoTJg=
X-Gm-Gg: AZFdTZcJi6fsHL9PMCPrLcVNtnSJRKNQ5jm4WtYknEdTCdNeLRkc1mL15TcXKeds2EW
	FO2agwo63q/crhAwLgwtwMhAFPyrOoedmPz6AJAcscG85xvQ71LfpvHbW7LikCbgja/1xn4m13I
	dF/wGoAvXfcsMWBBYU0OcSqFk6e5FsXzX1TQmsa/p31EodwEcb5CNb7PnXRVsn0YEJGn5ocnmKd
	kVHsh2hmoRALY66ZOkfsJTII2EKR3xOSy9ukp/KLj0s+aYaZDyzyglEHya8Djj8K43ZfQLs2Da3
	ocOloBD1qmqTt/eXjmTGf1JbWlmtE4+Qlxu8hxBEc3jUcNOz0uhu5wiQ2QXZETHGqP4h/A73ZKe
	F1OLr1sTDSsap7Tk2oHz0yrLUHn4Lwl/3mnt2rXKVWND8F6atdigKUu8G2zfrWYgt3SCzPhp/Ua
	mgA5Iefm13iEcXG9Kl1cM3ADwobnT3/lu3XAtGAJ6Fn6n8/eLrzojxPWQfh4fwG49oRV0gnNuWS
	KtpeSH/3Z0RhAi/Few83Nkvwb8Y0FGTzS7bQIF2sEDnLGK30pHVyKqwmaqSCe7LzZWCZzjvqFAT
	rTyj7oXIDM0i6DygDSyy7elHdfJSZVqtrN5zpr8DB+jO4zrtrPT9aqc9up9Pj0m7J+4LQgax5zZ
	G
X-Received: by 2002:a17:90b:4d10:b0:3b9:5b82:9506 with SMTP id 98e67ed59e1d1-3b98f6ef44cmr8980a91.62.1797543498365;
        Thu, 17 Dec 2026 13:38:18 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:17 -0800 (PST)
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
Subject: [PATCH v8 11/24] target/arm/cpu: Set number of breakpoints and watchpoints in KVM
Date: Thu, 17 Dec 2026 15:37:44 -0600
Message-ID: <20261217213757.2945959-12-mathieu.poirier@linaro.org>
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

Add "num-breakpoints" and "num-watchpoints" CPU parameters to configure
the debug features that KVM presents to the guest. The KVM vCPU
configuration is modified by calling SET_ONE_REG on the ID register.

This is needed for Realm VMs, whose parameters include breakpoints and
watchpoints, and influence the Realm Initial Measurement.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/arm-qmp-cmds.c |  1 +
 target/arm/cpu.h          |  4 ++
 target/arm/cpu64.c        | 94 +++++++++++++++++++++++++++++++++++++++
 target/arm/kvm.c          | 49 ++++++++++++++++++++
 4 files changed, 148 insertions(+)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index 9d3a3d9aa472..1c2f31db0d30 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -77,6 +77,7 @@ static const char *cpu_model_advertised_features[] = {
     "sve1408", "sve1536", "sve1664", "sve1792", "sve1920", "sve2048",
     "kvm-no-adjvtime", "kvm-steal-time",
     "pauth", "pauth-impdef", "pauth-qarma3", "pauth-qarma5",
+    "num-breakpoints", "num-watchpoints",
     NULL
 };
 
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f50184..dfabcfc5eda1 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1203,6 +1203,10 @@ struct ArchCPU {
 
     /* Generic timer counter frequency, in Hz */
     uint64_t gt_cntfrq_hz;
+
+    /* Override the default configuration, only for RME vCPUs */
+    uint8_t num_bps;
+    uint8_t num_wps;
 };
 
 typedef struct ARMCPUInfo {
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index 0e5956e5fe6b..a34de3d2947c 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -33,6 +33,7 @@
 #include "system/tcg.h"
 #include "kvm_arm.h"
 #include "hvf_arm.h"
+#include "hw/core/boards.h"
 #include "whpx_arm.h"
 #include "qapi/visitor.h"
 #include "hw/core/qdev-properties.h"
@@ -680,6 +681,98 @@ void aarch64_add_pauth_properties(Object *obj)
     }
 }
 
+#if defined(CONFIG_KVM)
+static void arm_cpu_get_num_wps(Object *obj, Visitor *v, const char *name,
+                                void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+
+    val = cpu->num_wps;
+    if (val == 0) {
+        val = FIELD_EX64(cpu->isar.idregs[ID_AA64DFR0_EL1_IDX],
+                         ID_AA64DFR0, WRPS) + 1;
+    }
+
+    visit_type_uint8(v, name, &val, errp);
+}
+
+static void arm_cpu_set_num_wps(Object *obj, Visitor *v, const char *name,
+                                void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+    uint8_t max_wps = FIELD_EX64(cpu->isar.idregs[ID_AA64DFR0_EL1_IDX],
+                                 ID_AA64DFR0, WRPS) + 1;
+
+    if (!visit_type_uint8(v, name, &val, errp)) {
+        return;
+    }
+
+    if (!MACHINE(qdev_get_machine())->cgs) {
+        error_setg(errp, "num-watchpoints option is only valid with "
+                   "condifential-guest-support");
+        return;
+    }
+
+    if (val < 2 || val > max_wps) {
+        error_setg(errp, "invalid number of watchpoints");
+        return;
+   }
+
+   cpu->num_wps = val;
+}
+
+static void arm_cpu_get_num_bps(Object *obj, Visitor *v, const char *name,
+                                void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+
+    val = cpu->num_bps;
+    if (val == 0) {
+        val = FIELD_EX64(cpu->isar.idregs[ID_AA64DFR0_EL1_IDX],
+                         ID_AA64DFR0, BRPS) + 1;
+    }
+
+    visit_type_uint8(v, name, &val, errp);
+}
+
+static void arm_cpu_set_num_bps(Object *obj, Visitor *v, const char *name,
+                                void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+    uint8_t max_bps = FIELD_EX64(cpu->isar.idregs[ID_AA64DFR0_EL1_IDX],
+                                 ID_AA64DFR0, BRPS) + 1;
+
+    if (!visit_type_uint8(v, name, &val, errp)) {
+        return;
+    }
+
+    if (!MACHINE(qdev_get_machine())->cgs) {
+        error_setg(errp, "num-breakpoints option is only valid with "
+                   "condifential-guest-support");
+        return;
+    }
+
+    if (val < 2 || val > max_bps) {
+        error_setg(errp, "invalid number of breakpoints");
+        return;
+    }
+
+    cpu->num_bps = val;
+}
+
+static void aarch64_add_kvm_writable_properties(Object *obj)
+{
+    object_property_add(obj, "num-breakpoints", "uint8", &uint8_type_info,
+                        arm_cpu_get_num_bps, arm_cpu_set_num_bps, NULL, NULL);
+    object_property_add(obj, "num-watchpoints", "uint8", &uint8_type_info,
+                        arm_cpu_get_num_wps, arm_cpu_set_num_wps, NULL, NULL);
+}
+#endif /* CONFIG_KVM */
+
 void aarch64_cpu_lpa2_finalize(ARMCPU *cpu, Error **errp)
 {
     uint64_t t;
@@ -829,6 +922,7 @@ void aarch64_host_initfn(Object *obj)
     kvm_arm_set_cpreg_mig_tolerances(cpu);
     kvm_arm_set_cpu_features_from_host(cpu);
     aarch64_add_sve_properties(obj);
+    aarch64_add_kvm_writable_properties(obj);
 #elif defined(CONFIG_HVF)
     hvf_arm_set_cpu_features_from_host(cpu);
 #elif defined(CONFIG_WHPX)
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 80296e0a867c..c8a821d7fab6 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -985,6 +985,51 @@ out:
     return ret;
 }
 
+#define KVM_REG_ARM_ID_AA64DFR0_EL1     ARM64_SYS_REG(3, 0, 0, 5, 0)
+
+static void kvm_arm_configure_aa64dfr0(ARMCPU *cpu)
+{
+    int ret;
+    uint64_t val, newval;
+    CPUState *cs = CPU(cpu);
+
+    if (!cpu->num_bps && !cpu->num_wps) {
+        return;
+    }
+
+    newval = cpu->isar.idregs[ID_AA64DFR0_EL1_IDX];
+    if (cpu->num_bps) {
+        uint64_t ctx_cmps = FIELD_EX64(newval, ID_AA64DFR0, CTX_CMPS);
+
+        /* CTX_CMPs is never greater than BRPs */
+        ctx_cmps = MIN(ctx_cmps, cpu->num_bps - 1);
+        newval = FIELD_DP64(newval, ID_AA64DFR0, BRPS, cpu->num_bps - 1);
+        newval = FIELD_DP64(newval, ID_AA64DFR0, CTX_CMPS, ctx_cmps);
+    }
+    if (cpu->num_wps) {
+        newval = FIELD_DP64(newval, ID_AA64DFR0, WRPS, cpu->num_wps - 1);
+    }
+    ret = kvm_set_one_reg(cs, KVM_REG_ARM_ID_AA64DFR0_EL1, &newval);
+    if (ret) {
+        error_report("Failed to set KVM_REG_ARM_ID_AA64DFR0_EL1");
+        return;
+    }
+
+    /*
+     * Check if the write succeeded. KVM does offer the writable mask for this
+     * register, but this way we also check if the value we wrote was sane.
+     */
+    ret = kvm_get_one_reg(cs, KVM_REG_ARM_ID_AA64DFR0_EL1, &val);
+    if (ret || val != newval) {
+        error_report("Failed to update KVM_REG_ARM_ID_AA64DFR0_EL1");
+    }
+}
+
+static void kvm_arm_configure_vcpu_regs(ARMCPU *cpu)
+{
+    kvm_arm_configure_aa64dfr0(cpu);
+}
+
 /**
  * kvm_arm_cpreg_level:
  * @regidx: KVM register index
@@ -1201,6 +1246,10 @@ void kvm_arm_reset_vcpu(ARMCPU *cpu)
         fprintf(stderr, "kvm_arm_vcpu_init failed: %s\n", strerror(-ret));
         abort();
     }
+
+    /* Update KVM state before it's loaded to CPUState */
+    kvm_arm_configure_vcpu_regs(cpu);
+
     if (!write_kvmstate_to_list(cpu)) {
         fprintf(stderr, "write_kvmstate_to_list failed\n");
         abort();
-- 
2.53.0

