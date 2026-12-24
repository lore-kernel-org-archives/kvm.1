Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075105;
	b=U30HJ/MSK8yewB/N/C99zF3dyyLlSWGwQcpCQGqVNLPjoO6W8c751sMnnHlKG0fGu63m
	 ZiByoarDyEYxjO5TRfX4S63YRp4chMAtuyWtOthCr+X96vXsxCn+pzwTb7xV+1+Gx1KFx
	 HnOTDl9/1kdANq0EXoYXwfloonvyPqfRpnBFLmUe/bJw8JMTbQrgeMmfY6VPpqgmNA2ws
	 uQRPDO731O7Y0TvESdLe+3MJSGFKT//bMQsnbvGW/7JkHhjnyvZGuKXptLV0UUSCw7CqQ
	 7APfMhOAAPBcbmgBN+aWjUiZy233rG9BNWVLbEbdGgGGQSGFeuBGlCSjbAjMnJKbPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075105;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=AqV4Kks8I1xLHgQPE5Cbxz8jm3IYmUz6htUvoZwcSdQ=;
	b=g9bZhWR0xa3BHAiCCPk7MNMSB202Hs8YkBBrh/afSsQf4AGxTb47ktIs0Ic0fHD69LQ6
	 Bi5EKcW4Ex2gzIwJ97vzXqR6qm5aynPbkCcThQsk1JOaAmX0otroOZe2Kc+7r66hyn2iZ
	 mb/lf63yayL0kpGamawASlvQmlyce0L3E/3YoVK2oT6XjDiq90sKCRAb+tl9sTC2WbYHz
	 BDUMVHBJTmtSXEoGhsWIt5vLOE+mMgkGnaOpNPTk+8QDQm4ByWIkVKi2DWGARB6dRwHdz
	 n1TtBAU8Y2M/NqngYzs4pbSG3dLpzhno0lRBR19p2zR69Y3ygTluMWhL/1NU1/GosdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E152F606A69D;
	Thu, 24 Dec 2026 01:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E152F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8AxntLecixr3bYrAA--.52730S3;
	Thu, 24 Dec 2026 09:18:22 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJDxQszecixrJfNAAA--.21893S2;
	Thu, 24 Dec 2026 09:18:22 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v2 4/4] LoongArch: KVM: Move page table walker out of lock in kvm_arch_flush_shadow_all()
Date: Thu, 24 Dec 2026 09:18:01 +0800
Message-Id: <20261224011801.2691478-5-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261224011801.2691478-1-maobibo@loongson.cn>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJDxQszecixrJfNAAA--.21893S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

kvm_arch_flush_shadow_all() is only called from
kvm_mmu_notifier_release(). At that point mm_users is zero and no vCPU
can be running, so after kvm->arch.pgd is published as NULL under
mmu_lock no new walker can obtain the old page table root.

Move the kvm_ptw_top() teardown walk out of mmu_lock to shorten the
critical section and avoid holding the lock while freeing the whole
page table tree.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 arch/loongarch/kvm/mmu.c | 20 ++++++++++++++------
 arch/loongarch/kvm/vm.c  |  7 +++++--
 2 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 2eab21071859..0850ad61c27c 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -491,18 +491,26 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
+	kvm_pte_t *pgd;
 	kvm_ptw_ctx ctx;
 	struct list_head *pos, *temp;
 
-	ctx.ops = kvm_flush_pte;
-	ctx.flag = _KVM_FLUSH_PGTABLE;
-	kvm_ptw_prepare(kvm, &ctx);
-	INIT_LIST_HEAD(&ctx.list);
-
 	spin_lock(&kvm->mmu_lock);
-	kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
+	pgd = kvm->arch.pgd;
+	if (pgd)
+		kvm->arch.pgd = NULL;
 	spin_unlock(&kvm->mmu_lock);
 
+	if (pgd) {
+		ctx.ops = kvm_flush_pte;
+		ctx.flag = _KVM_FLUSH_PGTABLE;
+		kvm_ptw_prepare(kvm, &ctx);
+		INIT_LIST_HEAD(&ctx.list);
+		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
+
+		free_page((unsigned long)pgd);
+	}
+
 	/*
 	 * free pte table page after mmu_lock
 	 * the pte table page is linked together with ctx.list
diff --git a/arch/loongarch/kvm/vm.c b/arch/loongarch/kvm/vm.c
index e4c1c65fe20b..481ee34bfb94 100644
--- a/arch/loongarch/kvm/vm.c
+++ b/arch/loongarch/kvm/vm.c
@@ -106,8 +106,11 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 void kvm_arch_destroy_vm(struct kvm *kvm)
 {
 	kvm_destroy_vcpus(kvm);
-	free_page((unsigned long)kvm->arch.pgd);
-	kvm->arch.pgd = NULL;
+	if (kvm->arch.pgd) {
+		free_page((unsigned long)kvm->arch.pgd);
+		kvm->arch.pgd = NULL;
+	}
+
 	kvfree(kvm->arch.phyid_map);
 	kvm->arch.phyid_map = NULL;
 }
-- 
2.39.3

