Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075106;
	b=DHr0bpzhlEuBKipfwxnokl76AYmD4NO7++V56JCUCRZmj2F+BH2f1+SFNheys4/7TY1r
	 Ifn4mTwgAtJBCW4xBQP5EjUQsDFa7gQ4V72nDpVFeHQXBgFkztfMhoVgKgQ7d+d6xo+Qb
	 dMLn+Fk7nZwVdStotD8sMo9H8r3SYBRwLhrgxzUE069PWyr3+OuvY7UVMNfzQFbubT7QW
	 ruHImoOgYMCbHUIjl7xvqbQU124DUfs9pC7QGJhmxSkdPDk2rRZBIBWqvUhxwpNfxxXtp
	 SYwnxlsM2rTBA2SkWc4a6L7RECnXHxhCUAuWKEMqLSbOaVYaVo0tCTqPhLXpSztc/ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075106;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=P9g+cFoMF2jZPC8U1Q1N0ElOEe3442et508VRF+zWkI=;
	b=wdWFtUBLnjagcpNV5CZl+Ho0cUf/K2yC+bB80Ra93dZ2SMM25xGkn3NfLloVNp7lXReX
	 lYHTC+83v99XN7GgGn4HLiwCB0BVDomhz4KODr2U40a0n7lbfFnGnriFb7cimgDDhbJtl
	 8/mZZ9snw+kMcT7iVCrIC6oV8W98ndNDE3JnJZcsxB+Ls3KmnynuBQn1Eg6LudSA3OrXT
	 AiRSXO05yzb6TsRJEgEk9oKwIweBjTXDWrQFohVu2ztcrtIzayzI98urbt49W1YxUZfxu
	 XBTfa1vcWq8K2qfka0UFosY0vLx3OAPtso4wUzTE9jdmPf4CwCQgFATXJYQ/PCRe33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB0E9606A689;
	Thu, 24 Dec 2026 01:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0E9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8AxHNLbcixry7YrAA--.13303S3;
	Thu, 24 Dec 2026 09:18:19 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxOs7TcixrF_NAAA--.60009S3;
	Thu, 24 Dec 2026 09:18:18 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] LoongArch: KVM: Add lock protection with kvm_arch_flush_shadow_all()
Date: Thu, 24 Dec 2026 09:17:58 +0800
Message-Id: <20261224011801.2691478-2-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJCxOs7TcixrF_NAAA--.60009S3
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

There is a race condition between mmu_notifier_unregister() and
__mmu_notifier_release(). Assume two tasks, task A calling
mmu_notifier_unregister() as a result of a filp_close() ->flush() callout,
and the other task B calling mmu_notifier_release() from an mmput().

Here add lock protection with function kvm_arch_flush_shadow_all().

Fixes: 752e2cd7b4fb ("LoongArch: KVM: Implement kvm mmu operations")
Cc: stable@vger.kernel.org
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
-- 
2.39.3

