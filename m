Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996641;
	b=eNwtypPqKj7pQXCMuwacYg3NSAXAIVdhI7FtAezeGGCd0wRg6O1UGpvbp7kIswwzumhf
	 UTIgShfw12jgGkHZSgZyLOtnncz+BfIcVNlLpWs//jrdJpuEBklVxTihR0M0ko/yqGV8K
	 DlLdFo9y1RKT04V0yndwK+Vtnb4OPudkFz8U/Uw9Lw92QeQM+QwHtD68plzK1uJmaRbOY
	 n3pg9+nFT36xggxCyW2JFsKnpXmGJX2K6r+FLaEBM05EEEdCsXkCcF4MJiHKeLBjK6IXH
	 wCGFneKVOf/2PqSjRtgvHsn5V0e2ETULBEgdqChJ5bxP4LeamB4CkoFFNHljJ36hf4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996641;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=zNrQCNjJCZXirTQg5OZEpvL0/GIYmFWiYlkSBO6dcHE=;
	b=1VyDXl1kFoyzM4uruu6BBX3ff4HpUw8Bs3DRUQXTLTQ2PMFctmhirwgumxkTpK5x4iNn
	 24pMHZ1uj+A9UeoD1mCj8tqC+esDlY94q+c6VJoB/PnuqXxBDK2qXQH/QTcvUGVP4ald1
	 zqI3+WkXu83bpvuq3RECCFzk5rOaBriOkqfi7ggVPN1i6yv+K5CdEYVU/d6ZrYiGh0UhS
	 DTI9xfhf7N/82+IAowiyjmt72gp0A2VZbDMbTpFsAMdWZBAeqkckI7sUSjimlWiD152jT
	 A3Fzrhe+kphsQAnhIj8uZIQRRQw+0JKA1UCiPL9gRqRjqlHWfykYyaxwpunNHNqmfGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1FU9HA80;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A621606A338
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A621606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1FU9HA80
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=zNrQCNjJCZXirTQg5OZEpvL0/GIYmFWiYlkSBO6dcHE=;
	b=1FU9HA80bjDRrhP2iMaH0L2uLb++Q0cZONOzOUOg9wHlGJ1Iu+xoDgISiRU0361RQw7SocLqp
	SsjhbYdv21wQmqsGolxNoKdfzzWRDec2r3/Z7lGlsh1vBdHG+cE1LsVN79iQkvNoXxkAY9E0wkE
	beT7ePHbBYgXDe1By9LFNNM=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXk0c8Gz1T4Hf;
	Wed, 23 Dec 2026 11:29:10 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 92FF840538;
	Wed, 23 Dec 2026 11:30:39 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:37 +0800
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
Subject: [RFC PATCH 16/86] KVM: arm64: pvm: Skip VDISR_EL2 save and restore
Date: Wed, 23 Dec 2026 11:28:24 +0800
Message-ID: <20261223032939.2588-17-jiangkunkun@huawei.com>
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

KVM saves and restores VDISR_EL2 on systems implementing FEAT_RAS.
At EL1, direct access to VDISR_EL2 is undefined in the absence of
nested virtualization traps or redirection (DDI0487M.c D24.9.16).

Skip saving and restoring VDISR_EL2 in PVM mode.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 14764c2a6320..5a04c4d00048 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -194,7 +194,7 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 	if (!has_vhe() && ctxt->__hyp_running_vcpu)
 		ctxt->regs.pstate	= read_sysreg_el2(SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN) || is_pvm_mode())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
@@ -351,7 +351,7 @@ static inline void __sysreg_restore_el2_return_state(struct kvm_cpu_context *ctx
 	write_sysreg_el2(ctxt->regs.pc,			SYS_ELR);
 	kvm_write_guest_pstate(pstate);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN) || is_pvm_mode())
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
