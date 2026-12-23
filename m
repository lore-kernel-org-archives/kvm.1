Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022690;
	b=29z976OLlZURI8VUp2w1Y8LYvmqnHkqQvu5qRgM2GLMSPT1m8NPzmnhJykElX0wuySNJ
	 0CMfT0HLVxlTCU4GBp433QXLxptqDlZWORnP606ZjqdBHfMs3/ibJiHXoK8F91fpK3J7s
	 ygG+VGoOEIpXUXOQOuKpbCQVziRvj1iFseRc7MmMTnBsUFKMhS2RsTPalJhdrXOTf8EhF
	 z0zKNlUsM40EQ+qNVKu/sj4vyNK0zdfMFgSgheIG438L3SufGM7yM7Phw2gDjYwCoiXKg
	 i7gWg13tI5yC54O3r1NB+p5m3abrmeIOMg/7oZz4go1CoqHmPB111TPOg3xmo7h6Rbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8utZqSPFX7nlLgmKAv6tBfrqUJ7VrHEgyyuz4SQga1U=;
	b=ATHa5IYh6LNNUqjb6bLSSN4VxIMLCqbz9JkrhP/Shg2C30Ny7OKxRWkPid2CEihrOGkb
	 hKCUjIZHC+p01ArEQYazmGCOqyfrH6qn/c/ra30Evjb1ZerC4V/qu8/zIh7QV8PUkMMu7
	 5uFj9as5EIf4HYIShCzZKu/31qdoMCui9E0WaAQRhLVe6H6VXm7g9Xi02qVC9sz+MmSgI
	 UNr0AQxA9GRgN+/5B+u1quO5nyOhpryClfES9mDnBcuj9IrgeOTyfd/HYEL8QDug94QM/
	 RESKW5XXQFiJwqdCuTJhmXWHZTQkQip8g55zj3dCzqB40ry90OtTWPE3khROMJeikoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cDIMJ6/B";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F620606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 10:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F620606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDIMJ6/B
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7607efdb3so14884635ad.3
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 02:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022689; x=1798627489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8utZqSPFX7nlLgmKAv6tBfrqUJ7VrHEgyyuz4SQga1U=;
        b=cDIMJ6/BTaVxIfQ+3k/rNmL5T4G1+EOmKXDfFEitapcKzBydFgFDUNZ5NpvrxlIUgC
         h0B9/szBFkw26OZCOYW1E+CZmdTq7x2eX8m0PO6tAF/Yxze1A1MRva3Xwu2KzKeMVAzX
         /Ccs9kt9tTYrCJVAVJ2Gf9K7QE9h8NRYtm54tENtAHjmQBfyi2RYduaoSEzKl0R0ziG7
         lXOMbBRf+tvitm7NCiaCOOEGh9cWf6Eh9+EDfPo7qJGO3dejlLgEnwzgHIEm+QhviJ1I
         Yfdh0nqIN3bgY05VW/kDb+QsuxrFA4lKOawrAHWYEUpSUakqOOG8GT+fNznIZPQlTA/x
         6G5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022689; x=1798627489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8utZqSPFX7nlLgmKAv6tBfrqUJ7VrHEgyyuz4SQga1U=;
        b=qrPb3UDhw4Oa33ilf29RS1m1ZEaYPIUG/cvO4j3X8VgPPnpeVrEjh0nhCHPGcSyR0Y
         Ewll0BcE/wC21lqZkVi5KlT2BUKNftUMAphn5sjArWiuo0ye4nHmP1E44DQoDwjpCH0X
         DBJj1NkIpRwkpVfPt6wb/ZUvRyHaoE8TS19cSZ0TS0JIM8/dfsDyvWI/wwoco688Q0lg
         7bpbOE93jWqEL+vWAzGbPnZYFFaDxd8jb9e8S7PDALb26jvbUyE5tWRurEPB9t14aBjS
         Tq37eS5Uy3IRO9EZ2xIVHTIVU8XozcIJyhmU0JEpnpTspaYB6HgfNwzaXDmsID6LXlj8
         Ij8Q==
X-Forwarded-Encrypted: i=1; AL+hErGIJ26fngojBYL/co5DehOYHB99gW/dRnckozONe+8QpScTU+qAZ7tob8+7A15Gz94UpSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZhbELl/WSPXRmZImLZ+7aXVNQV/2UxK7vvoxskcASRGyg8Cv3
	F0vnFUoXGCqDAumuC9Dhj77e9urytvkIPMOjLYQUqtB/yLI4Fyf7OInp
X-Gm-Gg: AZFdTZf4z/CevM0b8RFfbtqUwaN0XTKoEgKqjlodvYjfR3Oz6aZ32P5HqcXAtJAjTsj
	CzOJOSDowfh8g8NUFjCvysEBxyaAiixIpCz1bYmcLQHB0kokX2NwMuFl+eejtWaubZdANaWHhfW
	G/7RHobvZlfbrs8Eo4paIirJ5D0IXt7MjBJzlIRJP+5WuNkk4ikX+TS1p14U8K6Uc2cNEu9+N0U
	fUriLB44VgCm6cMFI494wXpXM1y+QAPk46UW5kh5Hcv5Mmz2eB5o+TwSLgt2aSdsQYT5LdcZEsL
	b0YyJLL+hNo8J5x8KqsCotRPpRsGTBLyAihGsvjQFhuIQNUyyYnmpECyCwFp1FKDHmKjFr/7yZZ
	w8D1K+F1Gv6IbzjqHpz91CfXLDS1CgpDU2GdpqYP9bIofYyEFXNLXIis3S53ts1L7IjjwcMqu5D
	gwG6cy0rPPzE2/mXkY23sPWfbWdwpa64lEFIxpqMXBrhi3XGC6vbGP19VdSma+I2S0VDdxSFHjB
	OZGeBT6rci8xSFz8NbyCnL7TW9eICjlTtLS8IIUeJ9ypkivCFkYC2wC1ff9b0i4/QoFMlaYGVj1
	8kiMFcHjfBf7RP301xSGym0UhMIXESGIp0RQ9aqQEwlkuGKVuPm2LxTwPd767LJM5bsEkdzVxSD
	jYXK+tfIBDorRMA==
X-Received: by 2002:a17:903:32c8:b0:2f7:66ef:ed6c with SMTP id d9443c01a7336-2f7722fccafmr46246115ad.12.1798022689558;
        Wed, 23 Dec 2026 02:44:49 -0800 (PST)
Received: from LIKEXU-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm36740135ad.18.2026.12.23.02.44.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:44:49 -0800 (PST)
From: Like Xu <like.xu.linux@gmail.com>
X-Google-Original-From: Like Xu <likexu@tencent.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org
Subject: [PATCH 1/2] KVM: arm64: Hide AArch32 ID regs for NV guests
Date: Wed, 23 Dec 2026 18:44:41 +0800
Message-ID: <20261223104442.76038-2-likexu@tencent.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223104442.76038-1-likexu@tencent.com>
References: <20261223104442.76038-1-likexu@tencent.com>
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

From: Like Xu <likexu@tencent.com>

NV guests are AArch64-only at all exception levels, so KVM advertises
ID_AA64PFR0_EL1.EL0 as AArch64-only even when the host supports AArch32
at EL0. However, AArch32 ID register visibility and reset paths still
follow host 32-bit EL0 support, leaving AArch32 ID registers non-zero
and failing the aarch32_id_regs selftest on 32-bit-EL0-capable hosts.

Treat AArch32 ID registers as RAZ/WI for NV vCPUs in
aa32_id_visibility(), honor sysreg_visible_as_raz() in
read_sanitised_id_dfr0_el1(), and gate ID_PFR1_EL1.GIC finalization on
the VM's ID_AA64PFR0_EL1.EL0 feature instead of host capability.

Signed-off-by: Like Xu <likexu@tencent.com>
---
 arch/arm64/kvm/sys_regs.c       | 12 +++++++++---
 arch/arm64/kvm/vgic/vgic-init.c |  2 +-
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 20a3c02a9b360..01f4f48cab963 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2068,9 +2068,10 @@ static unsigned int aa32_id_visibility(const struct kvm_vcpu *vcpu,
 	/*
 	 * AArch32 ID registers are UNKNOWN if AArch32 isn't implemented at any
 	 * EL. Promote to RAZ/WI in order to guarantee consistency between
-	 * systems.
+	 * systems. NV guests are AArch64-only even when the host supports
+	 * AArch32 at EL0.
 	 */
-	if (!kvm_supports_32bit_el0())
+	if (!kvm_supports_32bit_el0() || vcpu_has_nv(vcpu))
 		return REG_RAZ | REG_USER_WI;
 
 	return id_visibility(vcpu, r);
@@ -2291,7 +2292,12 @@ static u64 read_sanitised_id_dfr0_el1(struct kvm_vcpu *vcpu,
 				      const struct sys_reg_desc *rd)
 {
 	u8 perfmon;
-	u64 val = read_sanitised_ftr_reg(SYS_ID_DFR0_EL1);
+	u64 val;
+
+	if (sysreg_visible_as_raz(vcpu, rd))
+		return 0;
+
+	val = read_sanitised_ftr_reg(SYS_ID_DFR0_EL1);
 
 	val &= ~ID_DFR0_EL1_PerfMon_MASK;
 	if (kvm_vcpu_has_pmu(vcpu)) {
diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b7420..9700141564208 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -791,7 +791,7 @@ void kvm_vgic_finalize_idregs(struct kvm *kvm)
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V3:
 		aa64pfr0 |= SYS_FIELD_PREP_ENUM(ID_AA64PFR0_EL1, GIC, IMP);
-		if (kvm_supports_32bit_el0())
+		if (kvm_has_feat(kvm, ID_AA64PFR0_EL1, EL0, AARCH32))
 			pfr1 |= SYS_FIELD_PREP_ENUM(ID_PFR1_EL1, GIC, GICv3);
 		break;
 	case KVM_DEV_TYPE_ARM_VGIC_V5:
-- 
2.43.7

