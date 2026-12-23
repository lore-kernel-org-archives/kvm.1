Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996657;
	b=HH0DwkMScjo14SnzeLHxCYKin4BYoCHdTIQ3AxmHElu4KauCk1XtTw3Bg/F6k5CH9WRS
	 JYtKliNX2k+Qojt0/qd3YQMkiA7GxAkYe/gjAMojLtnl8BWZUFJqV7brqs9XUIJ0Ip0fE
	 ZxfG6PjyMtvUo5JMlGUc1H9EArO86XiNUx+aen6zPtXyYSJfEVHlI/btkkmudvx2gbkDO
	 iQ/uSl8YkBC0+d3lWNWNvwPGRwaAp4F54aMve5TuK3gsQTf7MgSgAbIDwFFh//4EIG6cN
	 cGN/lkmgAW4dqWsdWm1EZ9YCj02k6XmahWCo51cP+cRjTDKdyH/uvk8sZEcrUN8ZZ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996657;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=hDXH+fvr1j45tmleB06f3pXWkgseDw2r/iNKKYQ/mHE=;
	b=IUPx/+9SPDp/olMEXlaqI3wLKu5GizSxNJAN8uycz1D4DIUPZV+e+oJLjON1ACOg/JXf
	 ydGTyTXNJu0FXUA34ZNbHQRLvIYdXlm+dNAV7mJBb5cpfxZSx+SBn78iH0PdSvqIJ1Xw1
	 jA6KG9bJ+LrsQfLFKaeqO7H0plsDoGV14hqygJ16RFadO+vLr/qskvO5g1X0pECOXXwPl
	 eVjeRwPIkjFmfaQRDPab3HrIpTAi75IjrmlacwGAAPsxM+WFVFkLSNFXMVEgFTOzyAycE
	 Ha8wrmNzgDNLy1jOgXVe2umY3kapS5I+EYn4kECZkTN3WDMj6nAlDxczfBhYdJyIKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="BgWr/DqX";
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20BA606A684
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20BA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BgWr/DqX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=hDXH+fvr1j45tmleB06f3pXWkgseDw2r/iNKKYQ/mHE=;
	b=BgWr/DqX4o0K4Ut2nA4kiNd928+sxCmbzOhMfEX0TqOgEJ97mwBCqplTHDGtjAMbWxkIk/BhY
	mTcsTI8GAV9vpKmlW/+XPfEHif2EmzLiZ3qC7BfD3tlGH5L/pSRPiqAVA2Eu9ftPiPkuwDa52hV
	WreML/5DAPxMbe/mH3opoP0=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXs5SmSzRhRy;
	Wed, 23 Dec 2026 11:29:17 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id D19A74057A;
	Wed, 23 Dec 2026 11:30:54 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:52 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 23/86] KVM: arm64: pvm: Emulate EL1 exception state registers
Date: Wed, 23 Dec 2026 11:28:31 +0800
Message-ID: <20261223032939.2588-24-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

A guest exception handler can change the return PC or PSTATE before
ERET. Let it read and update the saved ELR_EL1 and SPSR_EL1 used by
the emulated return. Emulate ESR_EL1, FAR_EL1 and VBAR_EL1 from the
vCPU context as well.

Ignore guest writes to SPSR_EL1.BTYPE so that reads and emulated
ERET see zero, as required without FEAT_BTI (DDI0487M.c C5.2.21).

KVM computes the vector address from the saved VBAR_EL1. Mask its RES0
bits [10:0] on guest writes and userspace restore so they cannot
change that address (DDI0487M.c D24.2.213).

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 44 ++++++++++++++++++++++++++++++++-------
 1 file changed, 37 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 35ab7bf4a9c9..24c946149e9d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -539,6 +539,28 @@ static bool access_rw(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static int set_vbar(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
+		    u64 val)
+{
+	/* Only bits [63:11] form the guest's exception vector base. */
+	if (is_pvm_mode())
+		val &= GENMASK_ULL(63, 11);
+
+	__vcpu_assign_sys_reg(vcpu, r->reg, val);
+	return 0;
+}
+
+static bool pvm_access_vbar(struct kvm_vcpu *vcpu,
+			    struct sys_reg_params *p,
+			    const struct sys_reg_desc *r)
+{
+	if (!p->is_write)
+		return access_rw(vcpu, p, r);
+
+	set_vbar(vcpu, r, p->regval);
+	return true;
+}
+
 /*
  * See note at ARMv7 ARM B1.14.4 (TL;DR: S/W ops are not easily virtualized).
  */
@@ -2874,10 +2896,13 @@ static bool access_spsr(struct kvm_vcpu *vcpu,
 			struct sys_reg_params *p,
 			const struct sys_reg_desc *r)
 {
-	if (p->is_write)
+	if (p->is_write) {
+		if (is_pvm_mode())
+			p->regval = pvm_sanitize_pstate(p->regval);
 		__vcpu_assign_sys_reg(vcpu, SPSR_EL1, p->regval);
-	else
+	} else {
 		p->regval = __vcpu_sys_reg(vcpu, SPSR_EL1);
+	}
 
 	return true;
 }
@@ -3499,14 +3524,17 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	PTRAUTH_KEY(APDB),
 	PTRAUTH_KEY(APGA),
 
-	{ SYS_DESC(SYS_SPSR_EL1), access_spsr},
-	{ SYS_DESC(SYS_ELR_EL1), access_elr},
+	{ SYS_DESC(SYS_SPSR_EL1), access_spsr,
+	  .pvm_access = access_spsr },
+	{ SYS_DESC(SYS_ELR_EL1), access_elr,
+	  .pvm_access = access_elr },
 
 	{ SYS_DESC(SYS_ICC_PMR_EL1), undef_access },
 
 	{ SYS_DESC(SYS_AFSR0_EL1), access_vm_reg, reset_unknown, AFSR0_EL1 },
 	{ SYS_DESC(SYS_AFSR1_EL1), access_vm_reg, reset_unknown, AFSR1_EL1 },
-	{ SYS_DESC(SYS_ESR_EL1), access_vm_reg, reset_unknown, ESR_EL1 },
+	{ SYS_DESC(SYS_ESR_EL1), access_vm_reg, reset_unknown, ESR_EL1,
+	  .pvm_access = access_rw },
 
 	{ SYS_DESC(SYS_ERRIDR_EL1), access_ras },
 	{ SYS_DESC(SYS_ERRSELR_EL1), access_ras },
@@ -3525,7 +3553,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	MTE_REG(TFSR_EL1),
 	MTE_REG(TFSRE0_EL1),
 
-	{ SYS_DESC(SYS_FAR_EL1), access_vm_reg, reset_unknown, FAR_EL1 },
+	{ SYS_DESC(SYS_FAR_EL1), access_vm_reg, reset_unknown, FAR_EL1,
+	  .pvm_access = access_rw },
 	{ SYS_DESC(SYS_PAR_EL1), NULL, reset_unknown, PAR_EL1 },
 
 	{ SYS_DESC(SYS_PMSCR_EL1), undef_access },
@@ -3571,7 +3600,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_MPAM0_EL1), undef_access },
 	{ SYS_DESC(SYS_MPAMSM_EL1), undef_access },
 
-	{ SYS_DESC(SYS_VBAR_EL1), access_rw, reset_val, VBAR_EL1, 0 },
+	{ SYS_DESC(SYS_VBAR_EL1), access_rw, reset_val, VBAR_EL1, 0,
+	  .set_user = set_vbar, .pvm_access = pvm_access_vbar },
 	{ SYS_DESC(SYS_DISR_EL1), NULL, reset_val, DISR_EL1, 0 },
 
 	{ SYS_DESC(SYS_ICC_IAR0_EL1), undef_access },
