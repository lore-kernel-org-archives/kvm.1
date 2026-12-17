Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507554;
	b=eQIjFx/UeeYxpcS/H9CeQJz1mmDlHRHDk5bpZO2w48EKNbwBqeBbwzZUwx7ilaS+MIwk
	 NFpxriDfrAFKqARxK0vdgo+AXnCArhAca3dKMZZE3PLpToXrPNQiugAhjJj6r2Hn+l2hJ
	 VaEeoH6OOW5wCaSPeAQraOGbvoRhRMjsS9PIdvyx08yOivkc5qPFCIRCD5dtIvCdGI88b
	 /m5A4kPnqahXoPh8sYadfqk0twPZISqHCWYkrFDL7DvWTD/XaPrEv7mLWOR3a1HX8alUr
	 jxJj2Y6A7voecuZ2sIynGraf4RDxwy2Ft/1y7Slg8OzPX5IxYugv3cBi7OEv73DGg7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507554;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OfRHYpWYPXOabYwzxdmwIOPJJ4AOGUNo6AedSkAUJAo=;
	b=j+ECr1SjM1ildxAY80ZAcyTZpqT3rTasMSN+RZNw1QBy0EknT2xcCo9YYsbTAPsMdUcD
	 cRfZ+RCcxp8YJs/hcJJPfxveNXgL3FmjiU3VVf4rRSDB08IfYJDaPuqhDmV1bb6r3nKLC
	 1Q+YIv7rZgV0FgDFWoRH7loMB70NuR2ZI3Kqj1xGtStNeR40LuH5GVql+gr6AJ2jvdffm
	 r4iJLqjdgBIqq5PBaFx3NKbfwKrxhY6juJO/5IMYduDsi7lq4IqxdlByfxNIwrMytiSst
	 DN83E8zGwkvVq53QQ9MrweRxipt2gkNbpR6FJ8bld6i1iYhg8dW3OxGEXfl/KvBP2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mYlJkuhZ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBD08606A689
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 11:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD08606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mYlJkuhZ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 85C891A25;
	Thu, 17 Dec 2026 03:39:10 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D2C863F86F;
	Thu, 17 Dec 2026 03:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507553; bh=EQJ2f4ZmnCGKIsQ/oKKxbnZOc1VlFZfd1taWuIEAaLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mYlJkuhZzsYgeLRAX4MaQillu9tilWT2zNFwzm0aaye7GltlR5/GefwgY9POESDll
	 QJLNr7Jj6P+Gp9mj/rXn4TytUEVqMaAZGCA+vvt7Zriv6mfgNJQZ9b0zh1EzqhP1NW
	 X+MNcRpiewzkX2BAhMOmUu9rucYe+CQvv42TQECc=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:29 +0000
Subject: [PATCH 02/10] KVM: arm64: gic-v5: Derive IRS PA range from KVM's
 address limit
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
Message-Id: <20261217-kvm-vgicv5-fixes-v1-2-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

We initialise IRS_IDR0.PA_RANGE from the sanitised CPU PARange. KVM's
stage-2 address limit can be lower, for example when the host supports
a wider range than KVM can use with its page size. The virtual IRS can
therefore advertise an address range KVM cannot support. Userspace can
also restore a value above that limit.

Use vgic_v5_get_pa_range() for the reset value and reject userspace
writes with a larger PA_RANGE. Both paths then use the same limit,
based on the address width KVM can actually support.

On migration, the saved IRS_IDR0.PA_RANGE can exceed the destination's
KVM limit, for example when the source supports a wider address range.
Restoring such a value now fails with -EINVAL.

Fixes: f116c96e451b6 ("KVM: arm64: gic-v5: Add GICv5 IRS IODEV and MMIO emulation")
Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Link: https://lore.kernel.org/r/auu-lARR4dQk2D3g@kernel.org
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 7a615895d997d..5c4d0a630c44a 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -602,6 +602,10 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		    (val & GICV5_IRS_IDR0_SWE))
 			return -EINVAL;
 
+		if (FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, val) >
+		    vgic_v5_get_pa_range(vcpu->kvm))
+			return -EINVAL;
+
 		irs_data->idr0.domain = FIELD_GET(GICV5_IRS_IDR0_INT_DOM, val);
 		irs_data->idr0.pa_range = FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, val);
 		irs_data->idr0.virt = !!(val & GICV5_IRS_IDR0_VIRT);
@@ -993,7 +997,6 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 	struct vgic_v5_irs *irs = dist->vgic_v5_irs_data;
 	struct kvm_vcpu *vcpu0 = kvm_get_vcpu(kvm, 0);
 	size_t nr_spi_bits;
-	u64 mmfr0;
 	int ret, i;
 
 	/*
@@ -1046,9 +1049,7 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 
 	irs->idr0.domain = GICV5_IRS_IDR0_INT_DOM_NON_SECURE;
 
-	mmfr0 = read_sanitised_ftr_reg(SYS_ID_AA64MMFR0_EL1);
-	irs->idr0.pa_range = cpuid_feature_extract_unsigned_field(mmfr0,
-								  ID_AA64MMFR0_EL1_PARANGE_SHIFT);
+	irs->idr0.pa_range = vgic_v5_get_pa_range(kvm);
 
 	irs->idr0.virt = 0;
 	irs->idr0.setlpi = 0;

-- 
2.34.1

