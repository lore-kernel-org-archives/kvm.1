Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996725;
	b=kkItRo/nIcJxhvFAIFZxE+O20gmzqksUMv3BFYuO1oUgESwHJtSoAs165t84J+fbwyLo
	 1CexJwyRIS8PY9xeFkaTb/BFqTcZ+E1DcsmUxHARd6B2x3PHZDP9gorUxD2Nw9Qtwk1hY
	 PiTrQ41DgkbyoEsXXvD6SXW44Fi6H+oScCYFFo+RGc+bqKeTq7XkMPqNE6GbDdrLkrcDt
	 GNzPDUpU6zANrZBLt15iHOhZ8F/slIa406jXR6/MIrULSgLEMjJoySmq+fSwILQaj3hT0
	 FWqlVWEeV/NU/jiG9ehc8iEs1jm4IQiqmouwH3sB0Q2NBC6LKUc18+1e9eCaxWcyw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996725;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Xp4fU5IVGbBmuAT/0mqnGdl76701wG/pa+bRj1kRzFg=;
	b=CkpVNTAyMTY9/K1Z128GAC9wCPKvjqHeW9tcxj2Fp8TfwFMqLdKPwFbJtIVEQOFPIWrr
	 vBPwdQXnsmIevPoTP/ZJy+gxEoqfP8peAt4cg67pWVavj2Dad5Dz4Cwxcexfw6/Q0rNx5
	 4yN1UKwVkguarwPW5qetwZZs0v0tuXzzT4qMIwPoeAnLdvUB7vv3nr5LmsgZN5IwIFBA7
	 OSBddVSU6X2OsMtYyZdUNUTgd5SeqZlu8HQqoh6/ZJx2YfIF7dzGifkmUMvDnqsOlJvdO
	 NDPrgcmUPYXdSUAgWp+y4Zxg1zNy3u6i8x8AwQQpx0ukTIc6MJoyRI/zfesA7RpQHVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mjrmOQvP;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41923606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41923606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mjrmOQvP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Xp4fU5IVGbBmuAT/0mqnGdl76701wG/pa+bRj1kRzFg=;
	b=mjrmOQvPgzCU4YRz5ntVRZZ1iSPiHlVlbQEomPohlfXnnd5wz1sjAeA3f/jx3SqB0O13ElIbj
	E/rCox0Rvoi00fscTC0gOeIqeeG6tzn7b69/GojzzOnJzxqCW701vju2q9M7ZPjJjpaa6k2LWTt
	JyJTG5YEtrOi5mqm86Pmzlo=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYt2bB1zpStt;
	Wed, 23 Dec 2026 11:30:10 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 22C0E40575;
	Wed, 23 Dec 2026 11:32:02 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:59 +0800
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
Subject: [RFC PATCH 54/86] KVM: arm64: pvm: Invalidate shadow aliases on host mapping changes
Date: Wed, 23 Dec 2026 11:29:02 +0800
Message-ID: <20261223032939.2588-55-jiangkunkun@huawei.com>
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

A GFN can be reachable through several guest VAs. A stage-2 GFN
range walk alone cannot withdraw those aliases when host backing
or a memslot changes.

Until KVM can find every alias of a GFN, discard the VM's identity,
user and kernel mappings even when only one backing page changes.
Complete TLB maintenance before the old backing can be reused.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index ba20fc975465..d133b656c769 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1215,9 +1215,13 @@ void stage2_unmap_vm(struct kvm *kvm)
 	mmap_read_lock(current->mm);
 	write_lock(&kvm->mmu_lock);
 
-	slots = kvm_memslots(kvm);
-	kvm_for_each_memslot(memslot, bkt, slots)
-		stage2_unmap_memslot(kvm, memslot);
+	if (is_pvm_mode()) {
+		kvm_pvm_unmap_all(kvm, true);
+	} else {
+		slots = kvm_memslots(kvm);
+		kvm_for_each_memslot(memslot, bkt, slots)
+			stage2_unmap_memslot(kvm, memslot);
+	}
 
 	kvm_nested_s2_unmap(kvm, true);
 
@@ -2903,6 +2907,11 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	if (!kvm->arch.mmu.pgt)
 		return false;
 
+	if (is_pvm_mode()) {
+		kvm_pvm_unmap_all(kvm, may_block);
+		return false;
+	}
+
 	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, may_block);
 	kvm_nested_unmap_cipa_range(kvm, gpa, size, may_block);
 
@@ -3220,8 +3229,12 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 	phys_addr_t size = slot->npages << PAGE_SHIFT;
 
 	write_lock(&kvm->mmu_lock);
-	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
-	kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
+	if (is_pvm_mode()) {
+		kvm_pvm_unmap_all(kvm, true);
+	} else {
+		kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
+		kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
+	}
 	write_unlock(&kvm->mmu_lock);
 }
 
