Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532325;
	b=YwmD3fZqFGTBC7619gpPke3Vog5lXSBUPdhdXOjLbsvrrbSkTHOVrEv9S9LWOaGRT2S1
	 jSSkMkHXWvn+d1vnyCAht44GcJK1tAOGrS9QyamRPdBWK9Zk5FVyBu/OO3P19dNUHm0sl
	 2mquehc1aCg3AwxRXlsfAY0FRuCJRT0n/wyVJDBOj1qdu+ToGeBYK4Vgk+LVqx4Ouwjxl
	 hS8eUegW/bbnA+YP00f6wBj5FvxilcuDIlorbO8klcd2NcXIVHZn3cyeSLqklgB2km4JK
	 tnGlJLMSWeSZ74AgZapZEIFnu40dN78fJodQZgWxsughVokEEd6i70Ryk/+ZevXid/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532325;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=2fthn+miNeyLMo5wKpowXdIoo2wU2pdQKISjXfmCRXk=;
	b=z8h44hhlBVkMJ/imwxtvYiJJkGt9jzITRmWgTSkM4RDn2wTaQBGojH1usn1HzWvFFKLs
	 5FBP/dsYn2EPNCjlds2yK+nAmbY7I3rVh4pKYqT1uHk2MAixL0Eenv0jZm47nIe3BLSEq
	 MI+xd6+0Tt9sjVQbA8O2llhvUOp6246mqzrwMcW4xj0KRAdA6AZgum3hKCro++i8SSP3l
	 xpapZuk+rXHN2TICm8IlGBSCzQYZAdwdG7Q80cUXr7SwLUSobvxkUzscoLBFpRnNlANKO
	 Cd+STPRj1AluTDaFwBwShIu+fApUTwlvHeDWsLhHqSbiNDi5SHCKwrP407wNh8kYbcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F2D9606A335;
	Tue, 29 Dec 2026 08:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2D9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8AxdvDibDNr3RgtAA--.54674S3;
	Tue, 29 Dec 2026 16:18:42 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxXuDhbDNrCigAAA--.214S3;
	Tue, 29 Dec 2026 16:18:42 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v3 5/5] LoongArch: KVM: Free page table immediately in kvm_arch_flush_shadow_all()
Date: Tue, 29 Dec 2026 16:18:11 +0800
Message-Id: <20261229081811.3406003-6-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261229081811.3406003-1-maobibo@loongson.cn>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJCxXuDhbDNrCigAAA--.214S3
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

When kvm_arch_flush_shadow_all() is called, and the secondary MMU
page tables are no longer in use. Since the secondary MMU page table
walker is lockless, the page directory tables can be freed immediately
instead of being added to a list and freed later.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 arch/loongarch/include/asm/kvm_mmu.h |  6 +++++
 arch/loongarch/kvm/mmu.c             | 33 ++++++++++++++--------------
 2 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/arch/loongarch/include/asm/kvm_mmu.h b/arch/loongarch/include/asm/kvm_mmu.h
index e36cc7e8ed20..8f0530457ec9 100644
--- a/arch/loongarch/include/asm/kvm_mmu.h
+++ b/arch/loongarch/include/asm/kvm_mmu.h
@@ -25,6 +25,7 @@
 
 #define _KVM_FLUSH_PGTABLE	0x1
 #define _KVM_HAS_PGMASK		0x2
+#define _KVM_FLUSH_LOCKLESS	0x4
 #define kvm_pfn_pte(pfn, prot)	(((pfn) << PFN_PTE_SHIFT) | pgprot_val(prot))
 #define kvm_pte_pfn(x)		((phys_addr_t)((x & _PFN_MASK) >> PFN_PTE_SHIFT))
 
@@ -104,6 +105,11 @@ static inline int kvm_need_flush(kvm_ptw_ctx *ctx)
 	return ctx->flag & _KVM_FLUSH_PGTABLE;
 }
 
+static inline bool kvm_flush_lockless(kvm_ptw_ctx *ctx)
+{
+	return !!(ctx->flag & _KVM_FLUSH_LOCKLESS);
+}
+
 static inline kvm_pte_t *kvm_pgtable_offset(kvm_ptw_ctx *ctx, kvm_pte_t *table,
 					phys_addr_t addr)
 {
diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 144c5757d95d..57a31486bf8d 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -203,9 +203,15 @@ static int kvm_ptw_leaf(kvm_pte_t *dir, phys_addr_t addr, phys_addr_t end, kvm_p
 	if (kvm_need_flush(ctx)) {
 		size = 0x1UL << (ctx->pgtable_shift + PAGE_SHIFT - 3);
 		if (start + size == end) {
-			list = (struct list_head *)child;
-			list_add_tail(list, &ctx->list);
+			/* Clear page pte entries before dir entry */
+			smp_wmb();
 			*dir = ctx->invalid_ptes[ctx->level + 1];
+
+			if (!kvm_flush_lockless(ctx)) {
+				list = (struct list_head *)child;
+				list_add_tail(list, &ctx->list);
+			} else
+				free_page((unsigned long)child);
 		}
 	}
 
@@ -247,9 +253,15 @@ static int kvm_ptw_dir(kvm_pte_t *dir, phys_addr_t addr, phys_addr_t end, kvm_pt
 	if (kvm_need_flush(ctx)) {
 		size = 0x1UL << (ctx->pgtable_shift + PAGE_SHIFT - 3);
 		if (start + size == end) {
-			list = (struct list_head *)child;
-			list_add_tail(list, &ctx->list);
+			/* Clear page sub-dir entries before dir entry */
+			smp_wmb();
 			*dir = ctx->invalid_ptes[ctx->level + 1];
+
+			if (!kvm_flush_lockless(ctx)) {
+				list = (struct list_head *)child;
+				list_add_tail(list, &ctx->list);
+			} else
+				free_page((unsigned long)child);
 		}
 	}
 
@@ -501,12 +513,10 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
 	kvm_pte_t *pgd;
 	kvm_ptw_ctx ctx;
-	struct list_head *pos, *temp;
 
 	ctx.ops = kvm_flush_pte;
-	ctx.flag = _KVM_FLUSH_PGTABLE;
+	ctx.flag = _KVM_FLUSH_PGTABLE | _KVM_FLUSH_LOCKLESS;
 	kvm_ptw_prepare(kvm, &ctx);
-	INIT_LIST_HEAD(&ctx.list);
 
 	spin_lock(&kvm->mmu_lock);
 	pgd = kvm->arch.pgd;
@@ -518,15 +528,6 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		kvm_ptw_top(pgd, 0, kvm->arch.gpa_size, &ctx);
 		free_page((unsigned long)pgd);
 	}
-
-	/*
-	 * free pte table page after mmu_lock
-	 * the pte table page is linked together with ctx.list
-	 */
-	list_for_each_safe(pos, temp, &ctx.list) {
-		list_del(pos);
-		free_page((unsigned long)pos);
-	}
 }
 
 void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
-- 
2.39.3

