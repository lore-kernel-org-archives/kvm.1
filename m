Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996632;
	b=ycwZXxL0XVgR+0rg/VZeJ7/e9PXC+ke9XljSx9xD4uCwDlRgOLuXIqbNMruId2MAgoCc
	 GB85nQEMHvY8XHx6zgnMT7MI5p4jegTQ64pJQlYGfIwIJZ9rsnixdHzjp3cRDtYW0lLcn
	 h/fs7I3UEA5h28ZdTrDmsgCM/OlbnquaTTeWahXOKqsCtXLgFMqzrvkn2ez4i3CQSj8lf
	 KzknwOco0YXXiRDfqQtNnntmsUM9IquHxRMIcG85ro6AK5+yyWgVrU7cT10oQabUnBCF4
	 fwhTGx+nv4KS559oDWTh22kFYrqWq9bca+8yWjpjLr6+qXamYVEOIeT5jpbfLolYCWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996632;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=UNMSHSLTKqPrq1j2gwIGJht/yReqNz6wXGVn5MsGzWc=;
	b=PYhekt/uVuUOFGzvrvCLGC8UYN/glgui3dK1BR5MKrAVcQzF9jYTmmz8GBVJbQXomjUt
	 p/txIg/OHp+B+wDvnMCZ/5olkYDmG3qcTJX90Rm8pzgEvkdXt6kJkIrMDXBqapcK6doxf
	 310fkMzdV9NfnK18od5oVlOJPtlSmB481ZDFgEmtIMffIMXUgA44KpEWuR8FbPEX9UWSx
	 dbICsXQAxEbiGt4QEkL+Dm1quo7BedB2U5/HNOQAHgILWxAwYBt4qs5TbzcRReRPsyG8N
	 P8g44FCF448yhP+HqBD2Jp7catM1SPqGFAX8fCeR34JsaPpNHoRGSMdTvDibq1lqxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gegT0HIX;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B397606A683
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B397606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gegT0HIX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=UNMSHSLTKqPrq1j2gwIGJht/yReqNz6wXGVn5MsGzWc=;
	b=gegT0HIX+qIytC/D0D6ORQPKdiLWfMZy28pLbfaA/vDMGvX18n4sZ4wEEgZYqRCBoUBhl4ctv
	+fEmhyJ/zrVfiJZe4vdrEyKRr7VVnZtYlpADC5S6GCLfAaIW8J41uXHyhqgv4A3voGWeH/1AM+m
	SnXjhf7CZ001AHz8/vs3Xu4=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXJ05nnz1prM0;
	Wed, 23 Dec 2026 11:28:48 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 5BD764057F;
	Wed, 23 Dec 2026 11:30:24 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:22 +0800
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
Subject: [RFC PATCH 09/86] KVM: arm64: pvm: Keep guest DAIF masks in the vCPU context
Date: Wed, 23 Dec 2026 11:28:17 +0800
Message-ID: <20261223032939.2588-10-jiangkunkun@huawei.com>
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

Copying the guest's DAIF into SPSR_EL1 would let the guest mask host
interrupts. At physical EL0, PSTATE.I and PSTATE.A can mask physical
IRQs and SErrors targeted at EL1 (Arm ARM, R_XBYXL).

Keep the guest's DAIF alongside the virtual mode in the vCPU and clear
DAIF in the hardware return state. Merge the saved masks back on exit
and when skipping an emulated instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 4d9b4924b516..55cde989e3c0 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -169,8 +169,12 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_vcpu *vcpu)
 	return &vcpu->arch.ctxt.fp_regs.fpcr;
 }
 
-/* Keep the virtual mode in memory, never in the EL0 target. */
-#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT)
+/*
+ * Both guest modes run at EL0, where DAIF can mask exceptions targeted
+ * at the host's EL1. Keep the virtual mode and DAIF in the vCPU context
+ * and return to EL0t with DAIF cleared.
+ */
+#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT | DAIF_MASK)
 
 /* A branch can set BTYPE on the host even though PVM hides FEAT_BTI. */
 static __always_inline u64 pvm_sanitize_pstate(u64 pstate)
