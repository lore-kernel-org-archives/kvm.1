Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385496;
	b=BM4s9dFTMN9bHqOHJ0N1wbux0yClULsh79lCG5MQtldYhZ9o27jhOro10y0laPToUNpa
	 XFy7UW9nfqMcFLXnz3bufFyzY/6oqoL1cZGdnWY5adGgl+caYE7p8E6T1OKQ9wmIPbuQf
	 h17mENhZccMRnos+VPoVq3hCKAvcaOP99MbLaZs8MNYlIurHfAj6Xuko2tZFQsmJotmgl
	 Fjyht3Yt5HElSqT1/X9JJeH6yS8N1FU8/lEpEixzkvoy3FEnE51yIOWQNds8kXUtdDNCZ
	 hLkwbxoUeK/fQlU4KYu6GKM/mJFIX05IpNLttVgjMGWzJPR/vsDICCNbuuWKfFfXoEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385496;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/0Vk3bWAjoEmtCfUgFCuaQaEkgOFYT1LLLyRH37KMo4=;
	b=0IqytyZj0XjzxhcXYW4b980Weoan6Qu0SmCEtPRsppxaB3a1kwFGheHc40egkB1HZ2jR
	 uCAZlwVWchpYh3g/saUdKsEdmqj2w41LxMF31hodaPMWlJ49VvVW7WYfZlW5D46UQH2sW
	 tNP7y2hngN9WnNPqYOPejclK83KH3xIpLTb9oL8eV/CmnWpR2gUyXN1oVLusaiOs5/3yr
	 2CCCRAYlWqxNZlR67hjknyGfwbD+bh1zUAsNrKP02JtIx+MSPX4nKDSlid7FxPUGcYI5Q
	 NiWr1+WgZYO7Tj6ZAPU07oVOiYcaoJqEvbs/qlJOgU981yGx5OR3+OVzeHna27jjTjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vzdZjekK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A92C606A32C;
	Fri,  4 Dec 2026 11:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A92C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vzdZjekK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5AE3914BF;
	Fri,  4 Dec 2026 03:58:12 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 944DA3F632;
	Fri,  4 Dec 2026 03:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796385495; bh=spK1zIydsEMG6gP3IYCL9XI/jOWcwlf5bKVVgpqdbW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vzdZjekKIqR17zjU/A8vesm1s95YGUVQRnh3vkajzgRAsBiEtUpguaT+5dKpmoPKc
	 TsDzjH1iTgkkA2xMnRxAqKCDU5yNgpoYw16wiPRgHTd6TSeoTtPitl2Xpr/jQwOzx4
	 ClekRCc4RB8TqifY6Jb6BXZMrs4qWB3OvVpRO16Y=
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
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to the lower IPA half
Date: Fri,  4 Dec 2026 11:57:14 +0000
Message-ID: <20261204115725.45272-8-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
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
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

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
index 37adc20f0042..ce7cea447f58 100644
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
 
 	/*
-- 
2.43.0

