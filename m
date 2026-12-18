Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608254;
	b=eprPTY5I0orOhev85/zu3qYCfEH4TDC7XtU+irBIIL8JRxrav/nadPK4oUnhQoyRMEmk
	 7/yqmK7fMznAJngeWDPxEuZM/pZe9PrbXPA7vggVYxb6PG5PlCf9fPYOnRo78aRa6Qwke
	 LbLeTTzuCSKusBNOxxqdhKDR7jJhWdHZJb+WCw5yy+CO5r8MrITy9gE0N91Aw7nNAOiAv
	 aztM0ntTySdw6nIH21S0wt6lgAC5qB2rEl0tL4ur9nDDO0S5BxaoYkvuooKG5nufXI5WR
	 Y4VfH1yOKY8zagbgOKU7R2rrQ8HBIrs2BTwZjNZeSlyf44lj5flfB/XHaY+5i5RYvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608254;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=aT3t1k9GEuY6ZWxBp1Zn6yt0U3ZexSyxc/82HmQ3XwM=;
	b=3brKvculfZRR+LJ7EuVDwi8DvsTZwrOtdDB5S17/z80NqDYvzUqCKCDAQFk+LQMTR3eX
	 ZeXb/7VUBFy9aHdbsf4C4J7Y/tzuUIe1pco6/RT8GrtMLTtwfeV14NGEy42jZ48TVhy25
	 +hAtulm/Ut5jXaJwNEve9MloAyEiIovlga7DT6YtM3yOhRco0OB3Nwehk89yyfeUjqDTs
	 mcrX4jvSAgal3KOezfEEbul8q3MD2LZSR18OMzntYc3DCkzdr7pkdBjaEQB6XLiyA1ZmE
	 vxtq7wh4yBFkmEh291sNPRfW2hKgi3mgB7hZh3NEohyCKqPhAV4jMop2JFmXt8u4x4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rXmixleM;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53B0E606A338
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B0E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rXmixleM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A99E1AC1;
	Fri, 18 Dec 2026 07:37:30 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 39C983F86F;
	Fri, 18 Dec 2026 07:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608252; bh=mYooRFjU25POsIeUqv5TMlZCCRVRZqpDy1bHnRWjtOE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=rXmixleMf83EG6Cjsg2pBhoHo09unoiO6CmdImhVLPVmKiA8lETxcrVImCRK+zhNz
	 6J4tZdNT7TvNK0ZspnMgedPusagdPXIjqNUZXMrevk55RR+OL7/3uu9/gm13X4p0My
	 7s3TTAMNHhYiEC9ZF8KXLSS56uGhnryZKArGQQ+8=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:51 +0000
Subject: [PATCH v2 01/10] KVM: arm64: gic-v5: Add a shared PA range helper
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-1-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

The virtual IRS and ITS need to express KVM's address limit in their
PA_RANGE fields. kvm_get_pa_bits() gives us a width in bits, and the
register fields use the architectural PARange encoding.

Add vgic_v5_get_pa_range() in the common GICv5 code. Start with the
52-bit encoding and step down until the encoded width fits within
KVM's limit. Both emulations can use this conversion when setting
their default range and validating values restored by userspace.

Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Link: https://lore.kernel.org/r/auu-lARR4dQk2D3g@kernel.org
---
 arch/arm64/kvm/vgic/vgic-v5.c | 18 ++++++++++++++++++
 arch/arm64/kvm/vgic/vgic.h    |  1 +
 2 files changed, 19 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99afa..605b910e130b7 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -20,6 +20,24 @@
 static int vgic_v5_irs_assign_vmt(bool two_level, u8 vm_id_bits, phys_addr_t vmt_base);
 static int vgic_v5_irs_clear_vmt(void);
 
+/*
+ * kvm_get_pa_bits() returns a bit count, but the IRS and ITS PA_RANGE fields
+ * use the architectural PARange encoding (e.g. 48 bits is encoded as 5).
+ * Round down so we don't advertise a range beyond KVM's limit, and use the
+ * same limit when validating values restored by userspace.
+ */
+u8 vgic_v5_get_pa_range(struct kvm *kvm)
+{
+	u8 parange = ID_AA64MMFR0_EL1_PARANGE_52;
+	u32 pa_bits = kvm_get_pa_bits(kvm);
+
+	while (parange &&
+	       id_aa64mmfr0_parange_to_phys_shift(parange) > pa_bits)
+		parange--;
+
+	return parange;
+}
+
 /*
  * Not all PPIs are guaranteed to be implemented for GICv5. Deterermine which
  * ones are, and generate a mask.
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 71c481ddd98d6..6100687a8e561 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -383,6 +383,7 @@ void vgic_debug_init(struct kvm *kvm);
 void vgic_debug_destroy(struct kvm *kvm);
 
 int vgic_v5_probe(const struct gic_kvm_info *info);
+u8 vgic_v5_get_pa_range(struct kvm *kvm);
 void vgic_v5_reset(struct kvm_vcpu *vcpu);
 int vgic_v5_init(struct kvm *kvm);
 int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis);

-- 
2.34.1

