Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939830;
	b=LvVoCnkl8w8S3gA476O6w3x5O29Z9lUqxTqfMBv+/HPpfxHL6xd2MUpMRGdX3q+3kofI
	 05cxCHPL+OcSQoOFIYnCRIdhQfEvoEt/2XxxYKwjayQMvABlZJVIFHQrdvT4Gh5TbIpsc
	 t7vw4HdvEUwB37yY8DMj3Y8aOJ0peOgiGKbAF15cwS2w21QnDF4IStv+oKJucEOroliOe
	 S9wIHT6NbVJTstSP81OMfbPrIV30C7nV6MTPQgxKiCoeGBMus3ZkiG+n4W693IMvNXy2V
	 mLNGE688YkvBLqQz5nz3AucCgswgtl4J8+q8TeaDyZ8dTHQpgLt9k6JP5KKXOoi+AZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939830;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=76042vnaNefYPpnCwYD+Gk/WNjjIcuTaU/kxhGLQCks=;
	b=W+3dyVabCxrvqku9xfK1UIYjoUAHKT9Znwm2exj+/GPslaOORQ5pO2qQzRRO/fw2gYWB
	 0WdOZPM3uKDQ8GBCT6LnKR4Q48E8BCtYkN0PnWgnJ2+3Zbhntjh2fkQFsPgQLU0tCK4k2
	 E4fBc67XNtpJapGBr+HWnbyC09UA412t85IXXNH0pzVLZyKqB5oz9tx8NApz0mRZa6f7w
	 pmnOoIeohanLVkrpUjNirBVZG+aOPBqEGs1Vb5ge4Rjt34oxRaSm8vHvq4KswA7eQ9qTM
	 QACpAwyEUah/em/pUF9s8D/RUHawRhnBgqrFDzUZ3irsWuQ3NujF6RJZHzyGP+lS5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6493A606A69D;
	Tue, 22 Dec 2026 11:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6493A606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8AxXdBrYiprLTYrAA--.24043S3;
	Tue, 22 Dec 2026 19:43:39 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxGs5qYiprOE9AAA--.58692S2;
	Tue, 22 Dec 2026 19:43:38 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] LoongArch: KVM: Remove lock parameter from kvm_flush_range()
Date: Tue, 22 Dec 2026 19:43:29 +0800
Message-Id: <20261222114329.2019762-1-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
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
X-CM-TRANSID:qMiowJAxGs5qYiprOE9AAA--.58692S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

kvm_flush_range() currently takes a parameter indicating whether it
should acquire mmu_lock. This was needed because some callers already
hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
the shadow-flush path is invoked when the VM is destroyed, so any
savings from skipping mmu_lock are negligible.

Drop the lock parameter and always take mmu_lock inside
kvm_flush_range() for simplicity.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 arch/loongarch/kvm/mmu.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 67e2d108800a..459a1267034c 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -285,11 +285,10 @@ static int kvm_ptw_top(kvm_pte_t *dir, phys_addr_t addr, phys_addr_t end, kvm_pt
  * @kvm:	KVM pointer.
  * @start_gfn:	Guest frame number of first page in GPA range to flush.
  * @end_gfn:	Guest frame number of last page in GPA range to flush.
- * @lock:	Whether to hold mmu_lock or not
  *
  * Flushes a range of GPA mappings from the GPA page tables.
  */
-static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn, int lock)
+static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn)
 {
 	int ret;
 	kvm_ptw_ctx ctx;
@@ -300,16 +299,14 @@ static void kvm_flush_range(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn, int
 	kvm_ptw_prepare(kvm, &ctx);
 	INIT_LIST_HEAD(&ctx.list);
 
-	if (lock)
-		spin_lock(&kvm->mmu_lock);
+	spin_lock(&kvm->mmu_lock);
 	ret = kvm_ptw_top(kvm->arch.pgd, start_gfn << PAGE_SHIFT,
 			  end_gfn << PAGE_SHIFT, &ctx);
 
 	/* Flush vpid for each vCPU individually */
 	if (ret)
 		kvm_flush_remote_tlbs(kvm);
-	if (lock)
-		spin_unlock(&kvm->mmu_lock);
+	spin_unlock(&kvm->mmu_lock);
 
 	/*
 	 * free pte table page after mmu_lock
@@ -494,7 +491,7 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
-	kvm_flush_range(kvm, 0, kvm->arch.gpa_size >> PAGE_SHIFT, 0);
+	kvm_flush_range(kvm, 0, kvm->arch.gpa_size >> PAGE_SHIFT);
 }
 
 void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
@@ -503,7 +500,7 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot
 	 * The slot has been made invalid (ready for moving or deletion), so we
 	 * need to ensure that it can no longer be accessed by any guest vCPUs.
 	 */
-	kvm_flush_range(kvm, slot->base_gfn, slot->base_gfn + slot->npages, 1);
+	kvm_flush_range(kvm, slot->base_gfn, slot->base_gfn + slot->npages);
 }
 
 bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)

base-commit: 0c96cc29d5403fd53da416cbb3689282fecf5b24
-- 
2.39.3

