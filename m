Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996731;
	b=3C0as+ji1ts9lMUvoVyHI4Js2kVzVtVDRroPMRjCKnxHm42xlQ0zhU2yAo5n14gXf9Jc
	 Kik9AvOusC1tNP0+PIhEIwqPPmhgZ/rP8mIbPPBXMLNh5wvVyuJGIOYAJ7UHNU4asRkfG
	 4n1znOjfpE+9HUk+qBZWY9RvrB3wFLRbuH45kxhDO1Nhzxvd9m0Ub6oLlUVKO4vdyBPdC
	 rX/kT3faN7Z5KaG5jK93+7bz05LHSdW2L5lntPSic2QtsFn5z6mJIxW7/Lm24T5YrLkMU
	 tzIHyq/HRzzIJ3Vi915o0SrzkA0gt2ZGOHkcb6mLOf1S+LPfaEtZ6aiQv7mmtcL/sOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996731;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Aj+uxj2QWEgDuQbR2m666BENa4W+qoGzeO7HBfL5Xfs=;
	b=l9lrTKss8jK+q4FIasI/HHn2GPgU3bMGY10dwT/9pmiXLsXYYSpuXHs2kGRZOLrUwsU1
	 3PkqXJJDPqntXtro2ko2cFH+IoUVtfMWTUJh8CPmikIjCGRqEsoD0dEudY7bgkPMP/hfr
	 CKXnWdRKf8lfnOO7ii3qFweSwrLaEBkJxQZ0d8Cq+s4PAtHLSq35SXx52ZQYYshWr79U/
	 Luwn6PibsiHsqNgKuSrGykCbwPgba0EKioH4dHewleyb69nrLbYzhE9glrlZx61VrR2xP
	 Zddn++ivPQJPNZJGA+b6wsf8B0bbd+WNGZbhgaLMX1h6MSoMpW4D4H58YQ7gjpaLQRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vJhQhFTg;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82785606A690
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82785606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vJhQhFTg
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Aj+uxj2QWEgDuQbR2m666BENa4W+qoGzeO7HBfL5Xfs=;
	b=vJhQhFTg80Zf3ySk1v+aFm7Vg4SCE5wekfhuUp8dIAv961K0OZIjzENuctIN8ArKogd399ni4
	VKOs0RX6ZCmV2N2pyPpNStBhw1VtJw+PNlombji3vOmBwv+oVW65n/iz41kSTmFCsBW0o/OwUtB
	Z8+u93HuDG6mqRvg7CqIC90=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZG5ByZzKmSx;
	Wed, 23 Dec 2026 11:30:30 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id A156440563;
	Wed, 23 Dec 2026 11:32:08 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:06 +0800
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
Subject: [RFC PATCH 57/86] KVM: arm64: pvm: Synchronize guest caches across shadow contexts
Date: Wed, 23 Dec 2026 11:29:05 +0800
Message-ID: <20261223032939.2588-58-jiangkunkun@huawei.com>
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

Stage-2 forced write-back does not apply to a shadow leaf, and the
stage-2 cacheability test cannot decode its stage-1 attributes.

Clean and invalidate the data cache to the point of coherency when
installing or removing a shadow leaf backed by RAM. On unmap,
complete TLB invalidation first so a stale translation cannot
dirty the page again.

A page mapped for execution may have been written through another alias.
If the host lacks IDC, clean the data cache to the point of unification
before calling the guest instruction cache invalidation helper
(DDI0487M.c D24.2.41, CTR_EL0.IDC and DIC).

For a VM-wide flush, unmap the identity, user and kernel shadows. This
covers every alias at the cost of rebuilding the mappings on demand.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/arm.c         |  2 +-
 arch/arm64/kvm/hyp/pgtable.c | 38 ++++++++++++++++++++++++++++++++----
 arch/arm64/kvm/mmu.c         | 12 +++++++++---
 3 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 0667e82ff110..980f0eb3e8ec 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1975,7 +1975,7 @@ static int kvm_arch_vcpu_ioctl_vcpu_init(struct kvm_vcpu *vcpu,
 	 * imply CTR_EL0.DIC.
 	 */
 	if (vcpu_has_run_once(vcpu)) {
-		if (!cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
+		if (!cpus_have_final_cap(ARM64_HAS_STAGE2_FWB) || is_pvm_mode())
 			stage2_unmap_vm(vcpu->kvm);
 		else
 			icache_inval_all_pou();
diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index 87671a34ebca..45f4d8325cc3 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/kvm_host.h>
+#include <asm/cacheflush.h>
 #include <asm/kvm_pgtable.h>
 #include <asm/kvm_pvm.h>
 #include <asm/memory.h>
@@ -944,6 +945,10 @@ static void stage2_make_pte(const struct kvm_pgtable_visit_ctx *ctx, kvm_pte_t n
 
 static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
 {
+	/* PVM must complete TLBI before cleaning the backing memory. */
+	if (is_pvm_mode())
+		return false;
+
 	/*
 	 * If FEAT_TLBIRANGE is implemented, defer the individual
 	 * TLB invalidations until the entire walk is finished, and
@@ -987,6 +992,19 @@ static bool stage2_pte_cacheable(struct kvm_pgtable *pgt, kvm_pte_t pte)
 	return kvm_pte_valid(pte) && memattr == KVM_S2_MEMATTR(pgt, NORMAL);
 }
 
+/* PVM S1 attributes cannot be decoded by the stage-2 cacheability test. */
+static void pvm_clean_dcache(kvm_pte_t pte,
+			     struct kvm_pgtable_mm_ops *mm_ops, u64 size)
+{
+	unsigned long addr;
+
+	if (!kvm_pte_valid(pte) || !pfn_is_map_memory(kvm_pte_to_pfn(pte)))
+		return;
+
+	addr = (unsigned long)kvm_pte_follow(pte, mm_ops);
+	dcache_clean_inval_poc(addr, addr + size);
+}
+
 static bool stage2_pte_executable(kvm_pte_t pte)
 {
 	enum kvm_pgtable_prot prot;
@@ -1069,8 +1087,10 @@ static int stage2_map_walker_try_leaf(const struct kvm_pgtable_visit_ctx *ctx,
 		return -EAGAIN;
 
 	/* Perform CMOs before installation of the guest stage-2 PTE */
-	if (!kvm_pgtable_walk_skip_cmo(ctx) && mm_ops->dcache_clean_inval_poc &&
-	    stage2_pte_cacheable(pgt, new))
+	if (is_pvm_mode())
+		pvm_clean_dcache(new, mm_ops, granule);
+	else if (!kvm_pgtable_walk_skip_cmo(ctx) && mm_ops->dcache_clean_inval_poc &&
+		 stage2_pte_cacheable(pgt, new))
 		mm_ops->dcache_clean_inval_poc(kvm_pte_follow(new, mm_ops),
 					       granule);
 
@@ -1259,9 +1279,14 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	 */
 	stage2_unmap_put_pte(ctx, mmu, mm_ops);
 
-	if (need_flush && mm_ops->dcache_clean_inval_poc)
+	if (is_pvm_mode()) {
+		if (!childp)
+			pvm_clean_dcache(ctx->old, mm_ops,
+					 kvm_granule_size(ctx->level));
+	} else if (need_flush && mm_ops->dcache_clean_inval_poc) {
 		mm_ops->dcache_clean_inval_poc(kvm_pte_follow(ctx->old, mm_ops),
 					       kvm_granule_size(ctx->level));
+	}
 
 	if (childp)
 		mm_ops->put_page(childp);
@@ -1486,6 +1511,11 @@ static int stage2_flush_walker(const struct kvm_pgtable_visit_ctx *ctx,
 	struct kvm_pgtable *pgt = ctx->arg;
 	struct kvm_pgtable_mm_ops *mm_ops = pgt->mm_ops;
 
+	if (is_pvm_mode()) {
+		pvm_clean_dcache(ctx->old, mm_ops, kvm_granule_size(ctx->level));
+		return 0;
+	}
+
 	if (!stage2_pte_cacheable(pgt, ctx->old))
 		return 0;
 
@@ -1503,7 +1533,7 @@ int kvm_pgtable_stage2_flush(struct kvm_pgtable *pgt, u64 addr, u64 size)
 		.arg	= pgt,
 	};
 
-	if (cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
+	if (!is_pvm_mode() && cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
 		return 0;
 
 	return kvm_pgtable_walk(pgt, addr, size, &walker);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index f27db40edf50..7b4eddd579e8 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -318,6 +318,8 @@ static void clean_dcache_guest_page(void *va, size_t size)
 
 static void invalidate_icache_guest_page(void *va, size_t size)
 {
+	if (is_pvm_mode() && !cpus_have_final_cap(ARM64_HAS_CACHE_IDC))
+		dcache_clean_pou((unsigned long)va, (unsigned long)va + size);
 	__invalidate_icache_guest_page(va, size);
 }
 
@@ -441,9 +443,13 @@ static void stage2_flush_vm(struct kvm *kvm)
 	idx = srcu_read_lock(&kvm->srcu);
 	write_lock(&kvm->mmu_lock);
 
-	slots = kvm_memslots(kvm);
-	kvm_for_each_memslot(memslot, bkt, slots)
-		stage2_flush_memslot(kvm, memslot);
+	if (is_pvm_mode()) {
+		kvm_pvm_unmap_all(kvm, true);
+	} else {
+		slots = kvm_memslots(kvm);
+		kvm_for_each_memslot(memslot, bkt, slots)
+			stage2_flush_memslot(kvm, memslot);
+	}
 
 	kvm_nested_s2_flush(kvm);
 
