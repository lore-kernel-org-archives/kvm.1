Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996687;
	b=0N3OeBX2RGF/mCzxVa12H5OHmUDi2aGnzjd4xAybfaOG6JU2pda8vpWzAxIY0GwGWEyr
	 xJ5wdrA7I2Cx3ISr7JRX+E9w21fRYrZbypUU4l09uDSUnWhrHgAZgO8s6M7gCR46sDCYh
	 OG5ysWJ5PK+P/NQjjA/q5YBdQqeTKpfrhCFM7DJ2zTCmN6IVA8IMTVD+OO93ofAjW6qpk
	 pY9jZHyyvyL4bnMnVvhV/Kezvs7LjjYQojNX78+/KDNgiTpgGqXWAZsSHTx+G/3kMi75q
	 PhJRZrWzCxIzgVyk57xLrFd0i1NNsKrqHktihYlARQVYhhac1G4aeN3mfIa0QOJXp7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996687;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=wjLljPz0YdZODMLPANS3g/sd6pYGkXa9XTNm9+8MbFc=;
	b=J3IrKCm++575O1HiIUCoCHb0MSkTMB4fvciZAjwLCEcQ5eDnz2FfQivxao3ImwcsMCsy
	 mIeMQ3Ad79iiyvvkC9noKaiIU/iTBUAO1tazaPJPxcOFaCMcRHgX7L7uzT4MMmqy4BjPE
	 3AGyWmI+ZCrQFnPhrI1VvLAWKMS/SULSDM7cFDxnJY0u8mOGS+Sb4yDfwoCRH9G53KVD7
	 82mQBOSXmN1X6AaubMJak4v0J/zAVnfGuZ0T+qfcxaw8098ZmqN6dJwghteLgBLfzt/yM
	 WOGpqY27jr0O/IPuVmf6DOy4Cwpme20tRApuiuCPFeynSvOkf07ddotEdEEy/SvAaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="A9/rm29l";
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E3C606A33B
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E3C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=A9/rm29l
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=wjLljPz0YdZODMLPANS3g/sd6pYGkXa9XTNm9+8MbFc=;
	b=A9/rm29lBMLBjdNV1J9ZJPvXKOmSRm/gHmBgHnQNUxn/H6Jjj2ZfULH6WXq92wKeNkgZZh7hL
	Yqng3++kGHdDx3ehiKpTBfeN64X8GP+MNg4Mse6VsqY5wjZ89W+bBTIpKDnQy03ToM+kp5oNg1e
	N43dtY0oPZqVmim/x5OVC3w=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYR26sLzKmVL;
	Wed, 23 Dec 2026 11:29:47 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 34BDE4058F;
	Wed, 23 Dec 2026 11:31:25 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:22 +0800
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
Subject: [RFC PATCH 37/86] KVM: arm64: pvm: Emulate ISR_EL1 accesses
Date: Wed, 23 Dec 2026 11:28:45 +0800
Message-ID: <20261223032939.2588-38-jiangkunkun@huawei.com>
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

Reads of ISR_EL1 trap at physical EL0. Without a PVM access handler,
KVM injects UNDEF when the guest kernel checks for a pending SError.
Emulate ISR_EL1.A from the saved HCR_EL2.VSE.

PSTATE.I masks IRQ delivery without changing ISR_EL1.I (DDI0487M.c
D24.2.117 and D1.4.6.4.2). ICC_PMR_EL1 can mask the IRQ at the GIC CPU
interface (IHI0069H.b section 4.8.6).

Set ISR_EL1.I if the software VGIC can signal an IRQ, without
acknowledging it. PVM signals only Group 1 IRQs and does not
expose FEAT_NMI.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 605a8373cbb7..90e99ccbd97a 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3238,6 +3238,25 @@ static bool access_spsr(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static bool pvm_access_isr(struct kvm_vcpu *vcpu,
+			   struct sys_reg_params *p,
+			   const struct sys_reg_desc *r)
+{
+	u64 isr = 0;
+
+	if (p->is_write)
+		return write_to_read_only(vcpu, p, r);
+
+	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE)
+		isr |= ISR_EL1_A;
+
+	if (kvm_vgic_vcpu_pending_irq(vcpu))
+		isr |= ISR_EL1_I;
+
+	p->regval = isr;
+	return true;
+}
+
 static bool access_cntkctl_el12(struct kvm_vcpu *vcpu,
 				struct sys_reg_params *p,
 				const struct sys_reg_desc *r)
@@ -3988,6 +4007,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 
 	{ SYS_DESC(SYS_VBAR_EL1), access_rw, reset_val, VBAR_EL1, 0,
 	  .set_user = set_vbar, .pvm_access = pvm_access_vbar },
+	{ SYS_DESC(SYS_ISR_EL1), undef_access,
+	  .pvm_access = pvm_access_isr },
 	{ SYS_DESC(SYS_DISR_EL1), NULL, reset_val, DISR_EL1, 0 },
 
 	{ SYS_DESC(SYS_ICC_IAR0_EL1), undef_access,
