Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013362;
	b=gjDcQQtI/hyV2pVoUvo+0Z6mjEd0BIuMWE+3iSm9ti7+jztUjuM/uGuGWnaVWLl74Lv9
	 Geb9LpqaeseFQpgKJ2rn/gQ35HsvKDDClqWSU8wBuE3h0CaRbzmUd7sKMqbX/jDofqb7r
	 h5DW1QE0c/6gbc183AqL9u0xVJUDNLKvMRJRijM59euSdaBu0EjocaG/YaVqDSL0pSgoM
	 23+UcU6kg6dtQB8Bs/aic/TQAezcUeGO/O3CNSoLcWkJibkWJqjVX8BcnekE2IkvR4EEz
	 dLMnAq9W+yAryl7Tis6fkXV2xHInS/NDTLPBkG1V2olXnVbOSccx+V3BPdFAEPp4aJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
	b=zqXIBNr2b13M5QbMLJp8jfs4r273J47t85UiXDryL+8/AkCBzFlnWvMeAFPUSaAmXYTJ
	 6U9ZiJhr6JYMwsasP4RWfGCnKTnieLrZLNX1NEiC1yhRKwVnVFWe1OgLZ3EvLLfvdGyH8
	 /KnTPUDUy2lttRb17cKkebm7mYmdCa30bAWmALxri5RyFp+IGHiHtSnLTrvdwVxFQ4o9a
	 rYcbLXCsvqBqcr+tZw1GOZAwkcWCWGIs2gXbfWoaDG1CTx8UerWOBvXbSSL3XTr3YmoyX
	 ml9yK8jKxws+T1toUOY33zeOZ8rEUwjoPLgdDujttqg1WCYhZ/kW24Z+zHfAQu9FtaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NjdZaseq;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043C7606A33C
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043C7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NjdZaseq
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-448d51840c4so532409fac.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013361; x=1797618161; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
        b=NjdZaseq9fEMRu1RbyiZvTvpJ4kER57M/pltD63VPUnSj/qQsuyGBCaLbG1nrwQ+Dd
         2PlTkeISJ9u19cqKBeUKdThxm30OVi3UTs0JRldElnG5EGZArBtDWA/i6RC8W9Y2OQdf
         oVlJIm7vu+wWkgvLaYTjqwcxzJZuOtj2Z3uDetj0C64R7JqeiAvcX0IsCgMix4FCz3qa
         lmvTVHumAjtxK7rJDPsgSecLjMfGAoZKmLaGLXUCvuHrlIDyGLOo9Ggw4qdC5oT39MAL
         qc8XInEtFocfx2R152dTWMM91nVouMYaY6f8p5NAP/fTC42R59mHnkWjhbM1Ww9xpBTk
         BNCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013361; x=1797618161;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENiiyqj0c4H/ZSpZSeYQt2NrF3jdkC3QsdFVMeOeaa4=;
        b=K+VoTWAHPyziF9r/i7HWSEmvPY/QZiWxbkkiq54x19HYCdK4OTWsL1h9gySGoMN8O+
         uYX+ZCnkeZfTxBTO/j1uVqPmZ+7oC04AAgfrah9qQDliT5NrP7UNsV1ImUali7sfj6RF
         J4Ep9y+cW+oEzElj6/Uy+qAV7uDXaFv6wB2BN9Ap2MbV8JTqmZD5+09p9L1pVoi+XcmN
         0uL+RykD+k+a5nPG6+d0WdgqE+J3fi8iLPS/bkes7xWju8hjaUQP6O37gORmoZeshW7x
         Z76KZp47582DRTE6bo7G+iass71Oqm5ZRR9Q58grlT4E4zzJLdfFupSj3Y2JFAoCaYVO
         0/sg==
X-Forwarded-Encrypted: i=1; AL+hErE+X2Ac8fYRewuHWMzTHq/wHEEAWbO9GWhtTDctBF0EkAHLRLiPKU+p0Yk/WFvod/HHY8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIkXBAFs3iLbHQ/6flKkDT6x+H04PFr8H74KL7QfTYSN2E8MF8
	YCCTrQNzpTCfg2Yu+bDmrBrXfE5CRs/wYyR4rlafMKmMvRMZ+9sBpukZezViJxtj35YbdTjX6wA
	QDcVVIHbayw7SqkFMUr+KwWAm/A==
X-Received: from oacpx11-n1.prod.google.com ([2002:a05:6871:290b:10b0:4a4:2256:e2bd])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:219b:b0:4bc:2973:2516 with SMTP id 586e51a60fabf-4fac4d28ed3mr2937742fac.39.1797013360608;
 Fri, 11 Dec 2026 10:22:40 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:08 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-2-coltonlewis@google.com>
Subject: [PATCH v11 01/31] arm64: cpufeature: Add cpucap for HPMN0
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a capability for FEAT_HPMN0, whether MDCR_EL2.HPMN can specify 0
counters reserved for the guest.

This required changing HPMN0 to an UnsignedEnum in tools/sysreg
because otherwise not all the appropriate macros are generated to add
it to arm64_cpu_capabilities_arm64_features.

Acked-by: Mark Rutland <mark.rutland@arm.com>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kernel/cpufeature.c | 11 ++++++++++-
 arch/arm64/kvm/sys_regs.c      |  5 ++++-
 arch/arm64/tools/cpucaps       |  1 +
 arch/arm64/tools/sysreg        |  6 +++---
 4 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b490eb7..afeb4cf9fa470 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -77,7 +77,7 @@
 #include <linux/percpu.h>
 #include <linux/sched/isolation.h>
 
-#include <asm/arm_pmuv3.h>
+#include <linux/perf/arm_pmuv3.h>
 #include <asm/cpu.h>
 #include <asm/cpufeature.h>
 #include <asm/cpu_ops.h>
@@ -566,6 +566,7 @@ static const struct arm64_ftr_bits ftr_id_mmfr0[] = {
 };
 
 static const struct arm64_ftr_bits ftr_id_aa64dfr0[] = {
+	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_HPMN0_SHIFT, 4, 0),
 	S_ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_DoubleLock_SHIFT, 4, 0),
 	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_PMSVer_SHIFT, 4, 0),
 	ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_AA64DFR0_EL1_CTX_CMPs_SHIFT, 4, 0),
@@ -730,6 +731,7 @@ static const struct arm64_ftr_bits ftr_id_dfr0[] = {
 };
 
 static const struct arm64_ftr_bits ftr_id_dfr1[] = {
+	ARM64_FTR_BITS(FTR_HIDDEN, FTR_NONSTRICT, FTR_LOWER_SAFE, ID_DFR1_EL1_HPMN0_SHIFT, 4, 0),
 	S_ARM64_FTR_BITS(FTR_HIDDEN, FTR_STRICT, FTR_LOWER_SAFE, ID_DFR1_EL1_MTPMU_SHIFT, 4, 0),
 	ARM64_FTR_END,
 };
@@ -2872,6 +2874,13 @@ static const struct arm64_cpu_capabilities arm64_features[] = {
 		.matches = has_cpuid_feature,
 		ARM64_CPUID_FIELDS(ID_AA64MMFR0_EL1, FGT, FGT2)
 	},
+	{
+		.desc = "HPMN0",
+		.type = ARM64_CPUCAP_SYSTEM_FEATURE,
+		.capability = ARM64_HAS_HPMN0,
+		.matches = has_cpuid_feature,
+		ARM64_CPUID_FIELDS(ID_AA64DFR0_EL1, HPMN0, IMP)
+	},
 #ifdef CONFIG_ARM64_SME
 	{
 		.desc = "Scalable Matrix Extension",
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a77107..1c67f0e2bc7a7 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2218,6 +2218,8 @@ static u64 sanitise_id_aa64dfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
 	if (kvm_vcpu_has_pmu(vcpu))
 		val |= SYS_FIELD_PREP(ID_AA64DFR0_EL1, PMUVer,
 				      kvm_arm_pmu_get_pmuver_limit());
+	else
+		val &= ~ID_AA64DFR0_EL1_HPMN0_MASK;
 
 	/* Hide SPE from guests */
 	val &= ~ID_AA64DFR0_EL1_PMSVer_MASK;
@@ -3434,7 +3436,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 		    ID_AA64DFR0_EL1_DoubleLock_MASK |
 		    ID_AA64DFR0_EL1_WRPs_MASK |
 		    ID_AA64DFR0_EL1_PMUVer_MASK |
-		    ID_AA64DFR0_EL1_DebugVer_MASK),
+		    ID_AA64DFR0_EL1_DebugVer_MASK |
+		    ID_AA64DFR0_EL1_HPMN0_MASK),
 	ID_SANITISED(ID_AA64DFR1_EL1),
 	ID_UNALLOCATED(5,2),
 	ID_UNALLOCATED(5,3),
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd097..71a94e7166aac 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -43,6 +43,7 @@ HAS_GIC_PRIO_MASKING
 HAS_GIC_PRIO_RELAXED_SYNC
 HAS_ICH_HCR_EL2_TDIR
 HAS_HCR_NV1
+HAS_HPMN0
 HAS_HCX
 HAS_LDAPR
 HAS_LPA2
diff --git a/arch/arm64/tools/sysreg b/arch/arm64/tools/sysreg
index 28d319e63d8f1..13647b1fc751e 100644
--- a/arch/arm64/tools/sysreg
+++ b/arch/arm64/tools/sysreg
@@ -1726,9 +1726,9 @@ EndEnum
 EndSysreg
 
 Sysreg	ID_AA64DFR0_EL1	3	0	0	5	0
-Enum	63:60	HPMN0
-	0b0000	UNPREDICTABLE
-	0b0001	DEF
+UnsignedEnum	63:60	HPMN0
+	0b0000	NI
+	0b0001	IMP
 EndEnum
 UnsignedEnum	59:56	ExtTrcBuff
 	0b0000	NI
-- 
2.56.1.987.g2ec0ab4260-goog

