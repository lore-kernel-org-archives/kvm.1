Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461176;
	b=IxnjtTTTrP9wVoYOf39ahH3S27/x+QTaP7vlKYdlUbM+4xSGjXvI2bJPy+oT1eFZckch
	 wsWlvxofiF29PYFK+R/VF8iecLA5QcwHxfdAKHENx7cFw7g/sk5Vl0yXdomticnJpCswE
	 TFxkCIv5MYRM7ajUhdL6qH1FWNzF++5s8xxyFEaqjBXr7xwx6acMDfQotOqgenKtXZ04a
	 yIxlqB+qYfHgXP7s1yJGJo51WOfSAEOZCIweH/UqFmF41D5ivLlm2bEVsqO0Xex5AFf5A
	 V0Gxs5F+POIInNF/CUialFEODh9/L7LFGfhS5LMRV3X/pGL75IY+ULM9GiyKvZKjjrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RU9H8uUXVgWYlxtj6qfa7LYo4PJIitA0QQmeiq1ySwA=;
	b=kEyjhMyIfBAiPMDLwykHtAMBzlYO04L9f/LsLrpJmYSFts06NVZ8vOACq4bjh30aOs2x
	 4yMHr49eVG72GmAjzoE9aeu/SNomFep3Rn8tCrA5CfqxINxFIg7H/lWWaUG3g+YA6LLJ5
	 dksj5+JneytQGL9FmVWGrSLQ+720iXD+zEM3W1U8YNxdiXPjWlR0lVq4mqv+KKU6edxs1
	 6QYfHiUS7wQu01wxHPb35LRKpAflPodMEblq0porYFSuuq5AICF5KYE2fVIlhfjrK7JXK
	 rIMfbA1FS/VAQRWLxouFCV2l5UHCjB1HRXoiKU9KgxhWLTyOc8KRSMbcMcJ8Uz5/lzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HicIqn8m;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58502606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 12:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58502606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HicIqn8m
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so47477755e9.1
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 04:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461175; x=1799065975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RU9H8uUXVgWYlxtj6qfa7LYo4PJIitA0QQmeiq1ySwA=;
        b=HicIqn8m1mimSPV4mW44mZB3Ugk2PRPWWeefFCdBJvN6Qd8V2ItMzkC51fBvvumjqt
         hmLqJ4yaqMUEawBxlTYSPnec3lu8WfzAjP0GeScm47Vwgwwic83/44bfqTi8zSSBZo96
         4vaNYJ4gbWhhLXUQQY+frdqGFxDe9Q/kDQIuud+VgTOV29LTRGmFeUL4x+FZdrlUTwYx
         tFOEwpYnH5r8lv3uwY3WuyrF6zVVKedCrTNoRlKeGTTY5A/zIBSrQ+ZiXkZnRd4QqUzw
         QAGzgQHsQPrHTi6IN/GRNHH0KLnWYzKY5XVapuNkv6XFzIBpCf+18iEYB5E9iuhWZc8Q
         tNlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461175; x=1799065975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RU9H8uUXVgWYlxtj6qfa7LYo4PJIitA0QQmeiq1ySwA=;
        b=fyKjZoN6Zh0S2z4CKU0xb/N0RAwBhG8aTd4jCsgPwzOSShlvIYVf+vTbh45vDR21Q6
         RjNVCf1xLhUwPFUqqH/ibK1yicXpYNKuZiPIo1viGIFZ6Ah8bd1W3ze161TbkdcVGSj+
         IPNgeJ6mBzTJqbIZKXrehL+96Pi4Wn8NtwsxAyi7AF8sUav9vx0nrjoXgDbF9e5fqxv4
         tQBNdJGd91GOB4ZIjIFwz6yIfivAOPFF6GeJV0ZIWrr5JFEKgbParppwVBN6pNlFELU6
         IsUsGR0E6jfxX3frMJgKzzSBE/zbWMGjllPVlz0cYusymVmzNjL9eSBG5xFyhkSmO4iM
         Ekjg==
X-Forwarded-Encrypted: i=1; AL+hErEsNK+1IWdp1dBlb8js+K0kb4jeHne1Ur9/tqszAmNsL0U0opZIDodDw50w2XZPYRoyDHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfm7BJiLHss0sHj/IgPy4vHTbI1Vp8mcrpl2+ByUL/+k+JsJav
	DlC2nugKzNPo7RTo+D44C9JnZJ3zMnEXPQvsB41myzq+R4ugo0J7YEf+aAxwsbBn
X-Gm-Gg: AZFdTZeRHoAKKkmq5/ob8+8+qXEM5/+FxMWRA1S7z+/o0GfS7o6z1XKCn1AOwVJ2YP/
	jFHqBsptO3WfPq4CKrJAT7yBQy8e2bWOD/u3Jfc3mgw4J1TDj198ceSHmIlM5FNVZXKyI7jf9FU
	eokRh+o4n/KE/4MleblA4oRxp+r9kR2SO7IUod0xC/bHjASL7qOu3X3XgHsKLVeWOtomas81kWj
	Vw2rsuJbROGWOJFyxHNf8uGIxZNPPLkhSyV1g5pIZ5leeQVcCquqO23STLEN6u2VFQihpM5P2aH
	+eIeEBevG2Y56lQCKHkI6wIqyVl7I7W0heKI2xT11kh2RFCAM33oiLPYNekxLmxuKB4n7ku3XgK
	/Uh7emoC/wvPUGn7n5IfBMEogSTePgndc38hC8PiHw+OfHyrgfYF9UxBl0MhC5uLbL3sbGGEtlZ
	Iq4JwIohOBK9njY4OiHf8vSnutG+G6XRmIiLUMNalrB9z+FO5iCI51BRTD9mxy08hvPvxYdptGj
	DJMDRzqvC9tYH/O+bhGn/lLn71xr3cJ/6IM7YwIsoePwSgUXF/9GLm7Fsy3FzIZYgGoULzP/1vq
	RoDoyUipF/Uq1EpHJAA0Zf6y+sRuFXhA4Qji1URhRNw+65QyZj8ZKzm/Cci30SKv9iJHbYgxind
	JHLZNrOpBzjU8WGe9X4pTkPnHOJpBpeg4ZgdJ
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr293910125e9.25.1798461174440;
        Mon, 28 Dec 2026 04:32:54 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:32:54 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Eric Auger <eric.auger@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Mohamed Mediouni <mohamed@unpredictable.fr>,
	Khushit Shah <khushit.shah@nutanix.com>,
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	qemu-devel@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v4 1/3] target/arm: Let boards select a VHE or nVHE-only EL2
Date: Mon, 28 Dec 2026 17:32:41 +0500
Message-ID: <20261228123243.560011-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228123243.560011-1-haseebashraf091@gmail.com>
References: <20261228123243.560011-1-haseebashraf091@gmail.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM runs a nested guest with a VHE-only EL2 (HCR_EL2.E2H RES1) unless
KVM_ARM_VCPU_HAS_EL2_E2H0 is requested at vCPU init.  Guest
hypervisors which only support nVHE, such as Xen, need the latter.

Add an internal tristate "x-vhe" CPU property, set by boards: "off"
hides FEAT_VHE (TCG clears ID_AA64MMFR1_EL1.VH, KVM requests E2H0),
"on" requires FEAT_VHE, and "auto" keeps today's behaviour.  An
accelerator which cannot provide the requested mode fails at realize,
and with KVM the guest-visible VH is checked after vCPU init.

Add kvm_arm_el2_e2h0_supported() to report whether KVM can limit a
nested guest to an nVHE-only EL2, advertised with
KVM_CAP_ARM_EL2_E2H0.

Suggested-by: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
v4:
 - New patch.  Replaces SYSREG_ID_AA64MMFR1_EL1_VH (v2/v3) and the
   has_vhe CPU property (v1) with an internal tristate x-vhe.
 - on now requires FEAT_VHE; accelerators which take the host value
   (HVF) are checked instead of being rejected outright.
 - With KVM, the guest-visible VH is checked after vCPU init instead
   of refreshing ID registers (v3).
 - Includes the KVM capability helper, a separate patch in v2/v3.

 target/arm/cpu.c      | 41 +++++++++++++++++++++++++++++++++++++++++
 target/arm/cpu.h      |  5 +++++
 target/arm/kvm-stub.c |  5 +++++
 target/arm/kvm.c      | 32 ++++++++++++++++++++++++++++++++
 target/arm/kvm_arm.h  | 13 +++++++++++++
 5 files changed, 96 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index 228a1bb9e523..6b2e1cb38852 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -1326,6 +1326,10 @@ static const Property arm_cpu_reset_hivecs_property =
 static const Property arm_cpu_has_el2_property =
             DEFINE_PROP_BOOL("has_el2", ARMCPU, has_el2, true);
 
+/* Set by boards from their own option, e.g. the virt "vhe" option */
+static const Property arm_cpu_vhe_property =
+            DEFINE_PROP_ON_OFF_AUTO("x-vhe", ARMCPU, vhe, ON_OFF_AUTO_AUTO);
+
 static const Property arm_cpu_has_el3_property =
             DEFINE_PROP_BOOL("has_el3", ARMCPU, has_el3, true);
 
@@ -1622,6 +1626,7 @@ static void arm_cpu_post_init(Object *obj)
 
     if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
         qdev_property_add_static(DEVICE(obj), &arm_cpu_has_el2_property);
+        qdev_property_add_static(DEVICE(obj), &arm_cpu_vhe_property);
     }
 #endif
 
@@ -2246,6 +2251,42 @@ static void arm_cpu_realizefn(DeviceState *dev, Error **errp)
         unset_feature(env, ARM_FEATURE_EL2);
     }
 
+    if (cpu->vhe != ON_OFF_AUTO_AUTO) {
+        bool want_vhe = cpu->vhe == ON_OFF_AUTO_ON;
+
+        if (!arm_feature(env, ARM_FEATURE_EL2) ||
+            !arm_feature(env, ARM_FEATURE_AARCH64)) {
+            error_setg(errp, "selecting the VHE mode requires an AArch64 "
+                       "CPU with EL2");
+            return;
+        }
+        if (!want_vhe) {
+            if (kvm_enabled() && !kvm_arm_el2_e2h0_supported()) {
+                error_setg(errp, "KVM cannot hide FEAT_VHE from the guest: "
+                           "the host kernel lacks KVM_CAP_ARM_EL2_E2H0");
+                return;
+            }
+            /*
+             * TCG then treats HCR_EL2.E2H as RES0, KVM applies it with
+             * KVM_ARM_VCPU_HAS_EL2_E2H0 at vCPU init.  Other accelerators
+             * use the host value, which is only checked below.
+             */
+            if (tcg_enabled() || qtest_enabled() || kvm_enabled()) {
+                FIELD_DP64_IDREG(isar, ID_AA64MMFR1, VH, 0);
+            }
+        }
+        if (want_vhe && !cpu_isar_feature(aa64_vh, cpu)) {
+            error_setg(errp, "the CPU model or accelerator does not "
+                       "provide FEAT_VHE");
+            return;
+        }
+        if (!want_vhe && cpu_isar_feature(aa64_vh, cpu)) {
+            error_setg(errp, "the accelerator cannot hide FEAT_VHE from "
+                       "the guest");
+            return;
+        }
+    }
+
     if (!cpu->has_pmu) {
         unset_feature(env, ARM_FEATURE_PMU);
     }
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 106196118803..be3ee9d01d80 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1020,6 +1020,11 @@ struct ArchCPU {
 
     /* CPU has virtualization extension */
     bool has_el2;
+    /*
+     * FEAT_VHE at EL2: ON requires it, OFF limits EL2 to nVHE, AUTO
+     * keeps the default of the CPU model and accelerator.
+     */
+    OnOffAuto vhe;
     /* CPU has security extension */
     bool has_el3;
     /* CPU has PMU (Performance Monitor Unit) */
diff --git a/target/arm/kvm-stub.c b/target/arm/kvm-stub.c
index 88cbe8d85c41..6eb9e1366a7a 100644
--- a/target/arm/kvm-stub.c
+++ b/target/arm/kvm-stub.c
@@ -42,6 +42,11 @@ bool kvm_arm_el2_supported(void)
     return false;
 }
 
+bool kvm_arm_el2_e2h0_supported(void)
+{
+    return false;
+}
+
 /*
  * These functions should never actually be called without KVM support.
  */
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c56..b50f9fe97e22 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2003,6 +2003,11 @@ bool kvm_arm_el2_supported(void)
     return kvm_check_extension(kvm_state, KVM_CAP_ARM_EL2);
 }
 
+bool kvm_arm_el2_e2h0_supported(void)
+{
+    return kvm_check_extension(kvm_state, KVM_CAP_ARM_EL2_E2H0);
+}
+
 bool kvm_arm_mte_supported(void)
 {
     return kvm_check_extension(kvm_state, KVM_CAP_ARM_MTE);
@@ -2060,6 +2065,10 @@ static void kvm_arm_vcpu_prepare_init_features(ARMCPU *cpu)
     }
     if (cpu->has_el2 && kvm_arm_el2_supported()) {
         cpu->kvm_init_features[0] |= 1 << KVM_ARM_VCPU_HAS_EL2;
+        /* KVM provides a VHE-only EL2 unless E2H0 is requested */
+        if (cpu->vhe == ON_OFF_AUTO_OFF) {
+            cpu->kvm_init_features[0] |= 1 << KVM_ARM_VCPU_HAS_EL2_E2H0;
+        }
     }
 }
 
@@ -2143,6 +2152,29 @@ int kvm_arch_init_vcpu(CPUState *cs, Error **errp)
     SET_IDREG(&cpu->isar, MPIDR, mpidr);
     cpu->mp_affinity = mpidr & ARM64_AFFINITY_MASK;
 
+    /*
+     * KVM sets ID_AA64MMFR1_EL1.VH from the EL2 mode chosen at vCPU init.
+     * Check that the guest sees the requested mode.
+     */
+    if (cpu->has_el2 && cpu->vhe != ON_OFF_AUTO_AUTO) {
+        uint64_t mmfr1;
+
+        ret = kvm_get_one_reg(cs, idregs_sysreg_to_kvm_reg(
+                                  id_register_sysreg[ID_AA64MMFR1_EL1_IDX]),
+                              &mmfr1);
+        if (ret) {
+            error_setg_errno(errp, -ret, "failed retrieving ID_AA64MMFR1_EL1");
+            return ret;
+        }
+        if (FIELD_EX64(mmfr1, ID_AA64MMFR1, VH) !=
+            FIELD_EX64_IDREG(&cpu->isar, ID_AA64MMFR1, VH)) {
+            error_setg(errp, "KVM did not apply the requested VHE mode "
+                       "(ID_AA64MMFR1_EL1.VH is %d)",
+                       (int)FIELD_EX64(mmfr1, ID_AA64MMFR1, VH));
+            return -EINVAL;
+        }
+    }
+
     return kvm_arm_init_cpreg_list(cpu, errp);
 }
 
diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
index 9c7e7f654a0b..cc22f9c52de6 100644
--- a/target/arm/kvm_arm.h
+++ b/target/arm/kvm_arm.h
@@ -182,6 +182,14 @@ bool kvm_arm_mte_supported(void);
  * Returns true if KVM can enable EL2 and false otherwise.
  */
 bool kvm_arm_el2_supported(void);
+
+/**
+ * kvm_arm_el2_e2h0_supported:
+ *
+ * Returns true if KVM can limit EL2 to nVHE (HCR_EL2.E2H RES0) through
+ * KVM_ARM_VCPU_HAS_EL2_E2H0, and false otherwise.
+ */
+bool kvm_arm_el2_e2h0_supported(void);
 #else
 
 static inline bool kvm_arm_aarch32_supported(void)
@@ -198,6 +206,11 @@ static inline bool kvm_arm_el2_supported(void)
 {
     return false;
 }
+
+static inline bool kvm_arm_el2_e2h0_supported(void)
+{
+    return false;
+}
 #endif
 
 /**
-- 
2.47.3

