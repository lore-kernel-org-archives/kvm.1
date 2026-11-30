Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048801;
	b=2X61hG1ytaxr8steA3g6RgpJ8SY+Ivd9KBYdTDSzvGnsx8KHexGYZZkEp/rl4CKIDwGY
	 WDB4jPOinvM9OgxcQiXxyMmIjh67CoDV0ZbzC+QzA52O3jqiNVtjZa0tVBpNawdOUNFEa
	 NgIRO0V3A7uk72LPtoKzN4tA0yJMhGS/j9/be03Ef3GZ8FNqVq2dGplRPlM4o3Q7GHTL/
	 IN5M6IKbi4JsuRNR4/zj49UC8nEzUHdy5QWAwGhP+gCRHBkkqojlIJRGhJMVelWYoWWpi
	 Seo1j3AbZoldYaMNbYjFGKeXV+WyxwjR9CORJfxDIp1Qa49aF3npIDDl/cH1cdZccIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048801;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fvS9knJQzUbpBlUrJDQVuA1OxqfO9+xEDljA2pQs6FU=;
	b=HZZ0jtsIy1WzA17pyce6pgHMPIsBdAufoiyZBtLcPil63X+hDyt9azuGYviCS4aFjmHh
	 YQ5UVNNKwCBE9feKLJPxq2oJcpGVlItLBXHaDpyUHIP30HvABBCGfQamLfZPXCOmCgXHr
	 q8K23ILzysghEn+jKtGOoqZ/GoeZPvYOZ54qgFZwgFdouW7b7q6VfK49XhbZ+DKWTOMKb
	 j4Kt/WXKQp0gISLPRqkR5n++g7LuXs6ikinCItNSd+jKXhlmOacvwo+1xBROqiGmsgh6k
	 LlLgkLq1rO/OJSmyXdTA8O9XXOlTyGtu7nF08gvodq/Q+t9cJGB9CpmkrzFChipGzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=F26u9Bd4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF435606A332;
	Mon, 30 Nov 2026 14:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF435606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=F26u9Bd4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 54C311650;
	Mon, 30 Nov 2026 06:26:36 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E2DC33F7D8;
	Mon, 30 Nov 2026 06:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796048799; bh=CJEhI2zSO8sgX/iuf6gNvchFhO1j6ofkosA06O1BDko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=F26u9Bd4WYxtRqTwljwk0ytZnyjkhVTxRqs4K/VaD+Rvqt/CZBsJYlv59s0aYa0eU
	 WIUEQ+L6Z1Gw1inE2O0mH8pg8xM1GChsWA/ILwJvBx6kgl08i6vhCLc3WGIEsQo1+N
	 Zdzn96kR7XfoKFy/GrTG6t/P8fb2nLBhNIfzTD8k=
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
	Steven Price <steven.price@arm.com>
Subject: [PATCH v5 08/11] KVM: arm64: CCA: Restrict Realm memslots to the lower IPA half
Date: Mon, 30 Nov 2026 14:25:29 +0000
Message-ID: <20261130142534.219108-9-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142534.219108-1-steven.price@arm.com>
References: <20261130142534.219108-1-steven.price@arm.com>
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

The upper half of a Realm's IPA space aliases its lower, protected
half. Restrict memslots to the lower half so a memslot cannot be
created in the shared alias.

Keep the existing post-creation move/delete restriction scoped to
pKVM. Protected VMs, including Realms, continue to reject dirty
logging and read-only memslots.

Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Steven Price <steven.price@arm.com>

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
index c2cb231ea65b..79d9eeee9f32 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2860,11 +2860,13 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
 				   enum kvm_mr_change change)
 {
 	hva_t hva, reg_end;
+	gfn_t ipa_limit;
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
+	ipa_limit = kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT;
+	if (kvm_vm_is_realm(kvm))
+		ipa_limit >>= 1;
+	if (new->base_gfn + new->npages > ipa_limit)
 		return -EFAULT;
 
 	/* guest_memfd is incompatible with MTE. */
-- 
2.43.0

