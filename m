Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608267;
	b=q44M9F6D1mABIU2ytU/S6S33lann2UIP6Ye3P0T9UihMdgzSYlLn+COX3mYQ/w+CL3SG
	 YFCbXp/MjU/qHtlqhafhCIW42rTWSZRdHlwM+DAwUVAuz5UN9yTnhwOHqXXoGPn8kzsg6
	 gm6lvpwchFnfQM7jtojQEsEFDCr0V3Q/WLxtMxWcpB05xfcEexOr3O7wMNhG45u8LwqJV
	 LonJ4ZpZNt0iDwKAVpQhw+QF1YhNA7Zz7oWrq9iSnyfafpRJ+1WCYm7eBBehmTOiUk3/B
	 OFVCZ/PW1OmksRb2m+zxqEv9HsVHCLtcOD7ILBZlYRQi2U5ZwklLK5Zl3L/r381kw8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608267;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=g83nuba6GUFfRDKlQDi0xz86qg6iTKMBkf7zp0/kpDU=;
	b=iXhFo2gP9S/eaaSjxAlCPacxdO+82C1N24DJ1RVawEU4TF2PxzvHsr8LnRvWPEaDhGsv
	 tyZEAYf0Zu98+hIlafMfz4+A9O5/x68sNXDkJLpwoKDoc7QGq5eZmXAPdQ509wjZDv8UE
	 Zr0zKyqpDTiAAWkhOtUHBYQkJPNtnwdqm7bCaBcJ3ypIU6Nttb8+aFZ21tcZwUo3XUB0C
	 3XfQGqmShqpJTwzapXk966YsO6ZPG1BnBCv4iLaHn4/oZNXWs3JCuTIUPpJOl+Ixg06wR
	 qQETpUVL5PocLerK2JayoTOmsVRjnqQoUIjul0c4gAF0mNLfRGmRLgOdnVxb6+AE5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sKE+j0hR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCE8C606A333
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE8C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sKE+j0hR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7FD491A00;
	Fri, 18 Dec 2026 07:37:43 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9F7DE3F86F;
	Fri, 18 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608266; bh=qGen6QiA/DKayAYV48hTvLnFQ5xewg/PBY+wexG7S9c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=sKE+j0hRZhp3ghSkiW3Srcp0grQik+RY+cnBET3r6bfF8IN5N+iQa3/LODyPBwkJc
	 LvSKVd+M6KWs9oFQ8A5xD1TByaqQcqeBJxDW8AnL6fdYAA3klOKkszc7IwAS4PXnWM
	 0SNt9uvIA44PGkHrwfVKe30imghMR1CsiFiV6eq4=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:58 +0000
Subject: [PATCH v2 08/10] KVM: arm64: gic-v5: Gate VPE selection control on
 virtual 1ofN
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
Message-Id: <20261218-kvm-vgicv5-fixes-v2-8-99358ca7fa6b@arm.com>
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

When setting up a VPE, KVM sets IRS_VPE_CR0.DPS to disable virtual
1ofN selection before programming the doorbell. The write is
unconditional, even on an IRS where virtual 1ofN is unavailable,
and hence routing is already targeted and DPS is RES0.

Cache the host IRS_IDR0 and check VIRT_ONE_N before writing DPS.
Only wait for the operation to complete if we issued the write.

Fixes: d749533c006d4 ("KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops")
Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
Closes: https://lore.kernel.org/r/CA+EHjTxyzmrs_MmyR+mgd2i3o+WsCJXUDeFYMazx90HcMsRpcw@mail.gmail.com
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 16 +++++++++-------
 include/kvm/arm_vgic.h        |  1 +
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 605b910e130b7..427a0d3ae7024 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -85,6 +85,7 @@ static void vgic_v5_irs_cache_id_regs(const struct gic_kvm_info *info)
 	irs_caps.irs_base = info->gicv5_irs.base;
 	irs_caps.non_coherent = info->gicv5_irs.non_coherent;
 
+	irs_caps.idr0 = irs_readl_relaxed(GICV5_IRS_IDR0);
 	irs_caps.idr2 = irs_readl_relaxed(GICV5_IRS_IDR2);
 	irs_caps.idr3 = irs_readl_relaxed(GICV5_IRS_IDR3);
 	irs_caps.idr4 = irs_readl_relaxed(GICV5_IRS_IDR4);
@@ -359,7 +360,7 @@ static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
 				  irq_hw_number_t db_hwirq)
 {
 	u64 vmap_vper, dbr, selr;
-	u32 statusr, cr0;
+	u32 statusr;
 	int ret;
 
 	lockdep_assert_held(&vgic_v5_irs_lock);
@@ -393,13 +394,14 @@ static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
 	if (!FIELD_GET(GICV5_IRS_VPE_STATUSR_V, statusr))
 		return -EINVAL;
 
-	/* Set targeted only routing (disable 1ofN vPE selection) */
-	cr0 = GICV5_IRS_VPE_CR0_DPS;
-	irs_writel_relaxed(cr0, GICV5_IRS_VPE_CR0);
+	if (irs_caps.idr0 & GICV5_IRS_IDR0_VIRT_ONE_N) {
+		/* Disable 1ofN selection for this VPE. */
+		irs_writel_relaxed(GICV5_IRS_VPE_CR0_DPS, GICV5_IRS_VPE_CR0);
 
-	ret = vgic_v5_irs_wait_for_vpe_op();
-	if (ret)
-		return ret;
+		ret = vgic_v5_irs_wait_for_vpe_op();
+		if (ret)
+			return ret;
+	}
 
 	/*
 	 * The VPE has not yet run. Therefore, make sure that all interrupts
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index e4084613b3e24..02921824b005c 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -144,6 +144,7 @@ struct vgic_v5_irs_caps {
 	void __iomem	*irs_base;
 
 	/* Raw host IRS ID registers */
+	u32		idr0;
 	u32		idr2;
 	u32		idr3;
 	u32		idr4;

-- 
2.34.1

