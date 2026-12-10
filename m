Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900887;
	b=ECAz+zkzIFsDf91m54aYAVYRJO39BcSMF0v86tdcz/FWQwxk/52WzoECrm0XI1A8JVIx
	 nC4uDfgtmbY8Qj5Ht5zJPQy4ngyWPWnq3o3uNGAGM19WjXmDgGIYugSrg4fczMrU9663Z
	 ykdQdI4eGyDXfYIWO4cEqwjuSse8KomTDp10k0xISwMjlqDGD74fXsSfiDaxrkLQq3g9L
	 fQEZtrVJs9opZFlLVn6/9oqWzyeq3800WelJHTIaKgs5Ue6RnRorPgqA3FEKdM4Z02/Jl
	 gOWZDVWGskrO4MWhs91x1afGQ5nf825cHF4mRlTFjm2F1GIIN+XMjdNRdEMgSY/zZqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D0blAI/Dn+ulub9sizMB+6UiTOS8f1YFEKkKnx+elwg=;
	b=DWPnHFngnZiPQeg9Xjqto9DZN+lPchqFuifVDZzE8X6yJoDKamNXAYj10ZZSa4QCn+fK
	 S9o8KiirXxUK1S3ZEWmZPjy4+D4uPOzrfIJmqZDQ6QtxhI4+bMWlvINuoVt9y9GrDuYKp
	 tpQJhIv1r7TUkf2DnOewW6ph5CcLJtRHg9ZCwX8L4cifrybfQ4HYA9D8N3kcMQBUcsInT
	 lbnlRCZltwPNnQDzAsnhjd5UlgmSvAzbw/Xmvd8uBIPBjA7+yDQtmDXcz6UL2OTJcN4Qm
	 mG45Th5nbHPEx3hLE/H9Gg3y8CfDEERpYejEsVuz7FRdsx48WqC8J7D/qn9yRHlLByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vkzlNZ2E;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A7FC606A330;
	Thu, 10 Dec 2026 11:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7FC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vkzlNZ2E
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 514BB1764;
	Thu, 10 Dec 2026 03:08:03 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.129.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 34E033F7B4;
	Thu, 10 Dec 2026 03:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796900886; bh=ZtTQlQOKwT0TN3BR5NBnXR0XSOf4Ib+8HuUxa8KJQ2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vkzlNZ2E/L4uHdYTKahOT0Vm6ffDr34qHDgiWs0kX8iR5NLSjI6DPMtuNKQVJaddZ
	 PICmxxljv29gw344N4mW/uxWr6logBaWyPackhWBoLBMwhVPI9mDUaQJ/W1NzeAvZD
	 CAKzpa+I67dXhDVCfoLTu9w9zu8MHd5jWcDqPqhQ=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	linux-coco@lists.linux.dev,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	Steven Price <steven.price@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v7 07/11] KVM: arm64: CCA: Restrict Realm memslots to the lower IPA half
Date: Thu, 10 Dec 2026 11:07:17 +0000
Message-ID: <20261210110722.31693-8-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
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

From: Suzuki K Poulose <suzuki.poulose@arm.com>

The upper half of a Realm's IPA space aliases its lower, protected half.
Restrict memslots to the lower half so a memslot cannot be created in
the shared alias.

Keep the existing post-creation move/delete restriction scoped to pKVM.
Protected VMs, including Realms, continue to reject dirty logging and
read-only memslots.

Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Steven Price <steven.price@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Changes since v4:
- Remove the Realm guest_memfd memslot change restriction; private
  Realm faults now validate guest_memfd backing and attributes.
- Split out private-memory support and drop the unused early
  memslot validation hook.

Changes since v3:
- Explain the arm64-wide in-place conversion effect and keep the
  general IPA limit comment.

Changes since v1:
- Preserve private mappings if KVM invalidates a Realm guest_memfd
  slot before the prepare hook rejects its deletion.
---
 arch/arm64/kvm/mmu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 37adc20f0042..8a34579485cb 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2860,11 +2860,13 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 				   enum kvm_mr_change change)
 {
 	hva_t hva, reg_end;
+	gfn_t gfn_limit;
 	int ret = 0;
 
 	if (kvm_vm_is_protected(kvm)) {
 		/* Cannot modify memslots once a pVM has run. */
-		if (pkvm_hyp_vm_is_created(kvm) &&
+		if (kvm->arch.vm_flavor == VM_PROTECTED_PKVM &&
+		    pkvm_hyp_vm_is_created(kvm) &&
 		    (change == KVM_MR_DELETE || change == KVM_MR_MOVE)) {
 			return -EPERM;
 		}
@@ -2881,9 +2883,14 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 
 	/*
 	 * Prevent userspace from creating a memory region outside of the IPA
-	 * space addressable by the KVM guest IPA space.
+	 * space addressable by the KVM guest IPA space. Realm shared IPAs alias
+	 * the corresponding private IPAs, so Realm memslots must reside entirely
+	 * in the lower half of that space.
 	 */
-	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
+	gfn_limit = kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT;
+	if (kvm_vm_is_realm(kvm))
+		gfn_limit >>= 1;
+	if (new->base_gfn + new->npages > gfn_limit)
 		return -EFAULT;
 
 	/*
-- 
2.43.0

