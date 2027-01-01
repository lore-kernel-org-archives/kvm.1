Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835413;
	b=2Q+l4/vQ2RdqDdHi2xAss5CXnUA8U+yYLMU6lhYcP0kC6H6t4yAspGjHOGFczFl8Oaxq
	 BTeChfKeWwG3kNv66/DdIkaUPW9lF43OB/KPppHI6WwPSoOuCy7T9WnEZl+rfysSk8eQI
	 UzLu5OsJlMd0/nzohW1LEyxUpQScRo+1P4dnQ1RhssUXNDqi00aMwyrsiBCZug2QQp+1O
	 F7a1uSd5NuLFuFEfDOdEG8P17Q5v5X+OuuWZC2+ClFsx/1hantisrBYQ5Wpky2aEz4KUp
	 qPD0TcyzPTIkDkybTBs5Q3ybMI4D4pRmX8gbU2S+NchAmxpDb8mUwr3pOP+rVAcfCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835413;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ASkhYTHnW+HDcgasFPjnW3H6J5236KrhKQf09Wc+zAc=;
	b=hoaGIqoXcsyWWaF+E8exUhQGL3N5grw8motFRP29rL/wdyxLwShwASdQHXzYqLk63NrN
	 G72gDt9mStkzfZXC7kbJe8W11bsCYenk6a3Ll6S3qQVkibJms1iIFfYAN6yH/3uBaxMQF
	 ylZOta8z9UU9Z9Ze/Z9BrA23zfhQ82fdDyVnRGk2Mhmmt90h9pUl+WI4FeyrINI2AyUPv
	 kssfH1JVxo8xG6Ylp9p2fcrI2wxcRwAUEQnoaZobRXQcm3/z9F56Sat8emZDu6j7Hv+An
	 FZNBZj2++JlXKN8xCMF7x8i68hA/UyW9w0wyxHwiVVz2BpQiAEDPV++hDEMEhHr175g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b="D5lOLV/L";
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0C8606A683;
	Fri,  1 Jan 2027 20:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0C8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=D5lOLV/L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835409; x=1799094609;
	bh=ASkhYTHnW+HDcgasFPjnW3H6J5236KrhKQf09Wc+zAc=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=D5lOLV/LMF6AHp9egrHKjBKj3FcOLfj8bWgU9+JYE1OfY/AcTs4L5RdrD4SEVHAPL
	 exwhwVzKKnSNk26lXppNL1iqQqBL5VagUCuOFlD2UVfJo5AWii2yK2xsiHH6sPVI+s
	 TneZJY/8Yt6YEQ55XJtv8VlZPjFEdWG4C/ohHqoCEgVk5LdpLhHt16op6y1WZt4q3Z
	 Lp2XPh7DDCrpvSKxBr23Vrtwdi3uS6Q8Dm0pTK2R7oppeP93G8sSEtOzxMatFtrxT8
	 aZQw8UC+lYlVXaKyhdVvQ5LQlXjz8GbZ/RVlb3UhbeRuuOZIEth4Dfbu2XthtYQkNJ
	 3r+5Ehv2lsUzw==
X-Pm-Submission-Id: 4k1FmY3v3fz1DDWg
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:05 +0100
Subject: [PATCH v3 06/12] KVM: x86/mmu: Handle the EPT supervisor
 shadow-stack bit like a write bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-nested-sss-v3-6-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
In-Reply-To: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 Nathan Sawyer <nathan@nathan2.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=11956;
 i=dennis@reusswig.codes; h=from:subject:message-id;
 bh=tJRyJneXN7Dbom4ngGNmh3/se8BOfJvbgkH5bDZw0X8=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAy2FR1wEzenLhilOqwcZ1fp6dI2f2GtLnnm5
 5ScLjiqi+6JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMtgAKCRBgbnKEZUxr
 guz6D/9+pj1l05FhIVqnER5NKX8WnXd80ThR6hF6SeV3A2P6VahHA0XmR/HT15Z7J+Etcc3s7f/
 PzAlUsLiueMmXJ9yxqFvHOflap6TtL/0fuGIMzZOozkwaRwF4G7B4p4fqqIvjvs8nwfHvKjRRDF
 7PL9ZOepBeTw31K8lU8P4jVRy/kEm+xxwplRpNxlrDcQHBxhxSIS38WltHS/msI/ODNZCdJukTA
 TOxqExBKIk7PP5rg8oKMSOWKYujtWy+h0v1dWBQned0jTjjwInxrU6ZptYEfQ6Xa07BzDjggYak
 ZZ2htMX5+Pmft/GkWVggyB5adYjqg52sKDkwQbZjSM440wEGhiEpFTPn6PIOOOxyMuJ8P1I5G74
 fn2KsyikXsBCNqXTDks6YLfb1vVBS4clSajwAh1saSm4Yf76MoBBHFXCleGdwx9UxH/cmeb4SmF
 l6Gyg7ZPZtOWzOYz/JtDVMw8lgRzqHxuBu+aTI2K4dgMb9HVm8hSvvDDeCteE08lC3cx2eoNnIN
 W/bc2+7mUW4v/JRri4HhtlSuw07M0qlWiG+YIVk/xTnl4lLRHL6A2hgWxTPXFvkuIvazlOxoDzg
 NBKwN1zXKpLRkxDBmnlfzX7id6Z3fQ4gNaTxx5SxTTkG4DSNiZrCT7BeiLiSQ/S4evcpzbrsk7Y
 4s0NolzORLljdIA==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

If bit 7 of the EPTP is set, bit 60 of an EPT leaf allows supervisor
shadow-stack accesses.  These include shadow-stack writes, even if the
write bit of the leaf is clear (SDM Vol. 3C, 31.3.3.2).  L2 can write
the page through an SPTE with bit 60, so the MMU has to handle the bit
like the write bit:

- make_spte() sets it only where writes are allowed.  It then also
  unsyncs the shadow pages of the gfn, sets the Dirty bit and marks the
  page dirty in the dirty log.
- spte_write_protect() clears it together with the write bit, so that the
  next write of L2 faults and KVM sees it.  Use this function in
  __rmap_clear_dirty() too, for SPTEs that need write-protection for
  dirty logging.  It only cleared the write bit there.
- Access tracking clears it together with the write bit.  If it stayed
  set, make_spte() would treat the page as writable and mark it dirty
  although L2 cannot access it before the next fault.
- kvm_mmu_prefetch_sptes() skips memslots with dirty logging for it, as
  it does for writable SPTEs.

When KVM clears the write bit for dirty logging, it drops mmu_lock
before it flushes the TLB.  In between, KVM can write-protect the same
page for shadow paging while a CPU still has the old write permission in
its TLB.  KVM then has to flush, and it knows this from the MMU-writable
bit of the SPTE, which dirty logging does not clear.  Bit 60 needs the
same, so set MMU-writable for SPTEs with bit 60 as well.

fast_page_fault() sets the write bit of SPTEs that are MMU-writable.  It
never sees an SPTE with bit 60, because these SPTEs exist only for
nested EPT, and KVM does not call it for nested EPT faults.

The new ACC_SSS_MASK carries the permission from the guest page walk to
make_spte() and in shadowed_translation[].  Nothing sets it yet.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 Documentation/virt/kvm/locking.rst |  4 +++-
 arch/x86/include/asm/vmx.h         |  1 +
 arch/x86/kvm/mmu.h                 |  2 ++
 arch/x86/kvm/mmu/mmu.c             | 16 ++++++++--------
 arch/x86/kvm/mmu/spte.c            | 31 ++++++++++++++++++++++---------
 arch/x86/kvm/mmu/spte.h            | 16 +++++++++++++++-
 6 files changed, 51 insertions(+), 19 deletions(-)

diff --git a/Documentation/virt/kvm/locking.rst b/Documentation/virt/kvm/locking.rst
index df0db7463097..55ef4578ff8f 100644
--- a/Documentation/virt/kvm/locking.rst
+++ b/Documentation/virt/kvm/locking.rst
@@ -83,7 +83,9 @@ on the spte:
 - Host-writable means the gfn is writable in the host kernel page tables and in
   its KVM memslot.
 - MMU-writable means the gfn is writable in the guest's mmu and it is not
-  write-protected by shadow page write-protection.
+  write-protected by shadow page write-protection.  For nested EPT it can also
+  mean that L1 allows only supervisor shadow-stack accesses to the gfn.  The
+  fast page fault path never handles nested EPT faults.
 
 On fast page fault path, we will use cmpxchg to atomically set the spte W
 bit if spte.HOST_WRITEABLE = 1 and spte.WRITE_PROTECT = 1, to restore the saved
diff --git a/arch/x86/include/asm/vmx.h b/arch/x86/include/asm/vmx.h
index 20e2ad19d65b..79646365369f 100644
--- a/arch/x86/include/asm/vmx.h
+++ b/arch/x86/include/asm/vmx.h
@@ -570,6 +570,7 @@ enum vmcs_field {
 #define VMX_EPT_ACCESS_BIT			(1ull << 8)
 #define VMX_EPT_DIRTY_BIT			(1ull << 9)
 #define VMX_EPT_SUPPRESS_VE_BIT			(1ull << 63)
+#define VMX_EPT_SSS_MASK			(1ull << 60)
 
 #define VMX_EPT_RWX_MASK                        (VMX_EPT_READABLE_MASK |       \
 						 VMX_EPT_WRITABLE_MASK |       \
diff --git a/arch/x86/kvm/mmu.h b/arch/x86/kvm/mmu.h
index 0da0964b5fb4..eff7c55e0168 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -56,6 +56,8 @@ extern bool __read_mostly eager_page_split;
 #define ACC_USER_EXEC_MASK ACC_USER_MASK /* EPT only */
 #define ACC_EXEC_MASK    8
 #define ACC_ALL          (ACC_EXEC_MASK | ACC_WRITE_MASK | ACC_USER_MASK | ACC_READ_MASK)
+/* Nested EPT: the guest page walk allows supervisor shadow-stack accesses. */
+#define ACC_SSS_MASK     16
 
 #define KVM_MMU_CR4_ROLE_BITS (X86_CR4_PSE | X86_CR4_PAE | X86_CR4_LA57 | \
 			       X86_CR4_SMEP | X86_CR4_SMAP | X86_CR4_PKE)
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 8055283abbfa..3031f0bc60cb 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -666,7 +666,7 @@ static gfn_t kvm_mmu_page_get_gfn(struct kvm_mmu_page *sp, int index)
 static u32 kvm_mmu_page_get_access(struct kvm_mmu_page *sp, int index)
 {
 	if (sp->shadowed_translation)
-		return sp->shadowed_translation[index] & ACC_ALL;
+		return sp->shadowed_translation[index] & (ACC_ALL | ACC_SSS_MASK);
 
 	/*
 	 * For direct MMUs (e.g. TDP or non-paging guests) or passthrough SPs,
@@ -1371,13 +1371,13 @@ static bool spte_write_protect(u64 *sptep, bool pt_protect)
 {
 	u64 spte = *sptep;
 
-	if (!is_writable_pte(spte) &&
+	if (!is_writable_pte(spte) && !is_sss_spte(spte) &&
 	    !(pt_protect && is_mmu_writable_spte(spte)))
 		return false;
 
 	if (pt_protect)
 		spte &= ~shadow_mmu_writable_mask;
-	spte = spte & ~PT_WRITABLE_MASK;
+	spte &= ~(PT_WRITABLE_MASK | VMX_EPT_SSS_MASK);
 
 	return mmu_spte_update(sptep, spte);
 }
@@ -1407,8 +1407,8 @@ static bool spte_clear_dirty(u64 *sptep)
 /*
  * Gets the GFN ready for another round of dirty logging by clearing the
  *	- D bit on ad-enabled SPTEs, and
- *	- W bit on ad-disabled SPTEs.
- * Returns true iff any D or W bits were cleared.
+ *	- write permissions of SPTEs that need write-protection instead.
+ * Returns true if the TLB must be flushed before dropping mmu_lock.
  */
 static bool __rmap_clear_dirty(struct kvm *kvm, struct kvm_rmap_head *rmap_head,
 			       const struct kvm_memory_slot *slot)
@@ -1419,8 +1419,7 @@ static bool __rmap_clear_dirty(struct kvm *kvm, struct kvm_rmap_head *rmap_head,
 
 	for_each_rmap_spte(rmap_head, &iter, sptep) {
 		if (spte_ad_need_write_protect(*sptep))
-			flush |= test_and_clear_bit(PT_WRITABLE_SHIFT,
-						    (unsigned long *)sptep);
+			flush |= spte_write_protect(sptep, false);
 		else
 			flush |= spte_clear_dirty(sptep);
 	}
@@ -3255,7 +3254,8 @@ static bool kvm_mmu_prefetch_sptes(struct kvm_vcpu *vcpu, gfn_t gfn, u64 *sptep,
 	if (WARN_ON_ONCE(nr_pages > PTE_PREFETCH_NUM))
 		return false;
 
-	slot = gfn_to_memslot_dirty_bitmap(vcpu, gfn, access & ACC_WRITE_MASK);
+	slot = gfn_to_memslot_dirty_bitmap(vcpu, gfn,
+					   access & (ACC_WRITE_MASK | ACC_SSS_MASK));
 	if (!slot)
 		return false;
 
diff --git a/arch/x86/kvm/mmu/spte.c b/arch/x86/kvm/mmu/spte.c
index 5fc27e9733b3..6f4a838f2087 100644
--- a/arch/x86/kvm/mmu/spte.c
+++ b/arch/x86/kvm/mmu/spte.c
@@ -165,7 +165,7 @@ static void kvm_track_host_mmio_mapping(struct kvm_vcpu *vcpu)
  */
 bool spte_needs_atomic_update(u64 spte)
 {
-	/* SPTEs can be made Writable bit by KVM's fast page fault handler. */
+	/* Fast page faults can set the Writable bit, and shadow-stack writes the Dirty bit. */
 	if (!is_writable_pte(spte) && is_mmu_writable_spte(spte))
 		return true;
 
@@ -249,14 +249,15 @@ bool make_spte(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp,
 	if (host_writable)
 		spte |= shadow_host_writable_mask;
 	else
-		pte_access &= ~ACC_WRITE_MASK;
+		pte_access &= ~(ACC_WRITE_MASK | ACC_SSS_MASK);
 
 	if (shadow_me_value && !kvm_is_mmio_pfn(pfn, &is_host_mmio))
 		spte |= shadow_me_value;
 
 	spte |= (u64)pfn << PAGE_SHIFT;
 
-	if (pte_access & ACC_WRITE_MASK) {
+	/* L2 can also write the page through a supervisor shadow-stack SPTE. */
+	if (pte_access & (ACC_WRITE_MASK | ACC_SSS_MASK)) {
 		/*
 		 * Unsync shadow pages that are reachable by the new, writable
 		 * SPTE.  Write-protect the SPTE if the page can't be unsync'd,
@@ -271,11 +272,16 @@ bool make_spte(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp,
 		 * guaranteed by both the shadow MMU and the TDP MMU.
 		 */
 		if ((!is_last_spte(old_spte, level) || !is_writable_pte(old_spte)) &&
-		    mmu_try_to_unsync_pages(vcpu->kvm, slot, gfn, synchronizing, prefetch))
+		    mmu_try_to_unsync_pages(vcpu->kvm, slot, gfn, synchronizing, prefetch)) {
 			wrprot = true;
-		else
-			spte |= PT_WRITABLE_MASK | shadow_mmu_writable_mask |
-				shadow_dirty_mask;
+		} else {
+			if (pte_access & ACC_WRITE_MASK)
+				spte |= PT_WRITABLE_MASK;
+			if (pte_access & ACC_SSS_MASK)
+				spte |= VMX_EPT_SSS_MASK;
+
+			spte |= shadow_mmu_writable_mask | shadow_dirty_mask;
+		}
 	}
 
 	if (prefetch && !synchronizing)
@@ -290,7 +296,8 @@ bool make_spte(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp,
 	 * Unlike folios, memslots can be safely marked dirty out of mmu_lock,
 	 * i.e. in the fast page fault handler.
 	 */
-	if ((spte & PT_WRITABLE_MASK) && kvm_slot_dirty_track_enabled(slot)) {
+	if ((spte & (PT_WRITABLE_MASK | VMX_EPT_SSS_MASK)) &&
+	    kvm_slot_dirty_track_enabled(slot)) {
 		/* Enforced by kvm_mmu_hugepage_adjust. */
 		WARN_ON_ONCE(level > PG_LEVEL_4K);
 		mark_page_dirty_in_slot(vcpu->kvm, slot, gfn);
@@ -528,7 +535,13 @@ void kvm_mmu_set_ept_masks(bool has_ad_bits)
 	shadow_xu_mask		= VMX_EPT_USER_EXECUTABLE_MASK;
 	shadow_present_mask	= VMX_EPT_SUPPRESS_VE_BIT;
 
-	shadow_acc_track_mask	= VMX_EPT_RWX_MASK | VMX_EPT_USER_EXECUTABLE_MASK;
+	/*
+	 * KVM clears these permissions so that the next access faults and shows
+	 * that the page is in use.  Bit 60 has to go as well, because make_spte()
+	 * marks a page dirty if its SPTE has bit 60.
+	 */
+	shadow_acc_track_mask	= VMX_EPT_RWX_MASK | VMX_EPT_USER_EXECUTABLE_MASK |
+				  VMX_EPT_SSS_MASK;
 	shadow_host_writable_mask = EPT_SPTE_HOST_WRITABLE;
 	shadow_mmu_writable_mask  = EPT_SPTE_MMU_WRITABLE;
 
diff --git a/arch/x86/kvm/mmu/spte.h b/arch/x86/kvm/mmu/spte.h
index 4d36678000f2..d3a5c37d81e2 100644
--- a/arch/x86/kvm/mmu/spte.h
+++ b/arch/x86/kvm/mmu/spte.h
@@ -97,6 +97,10 @@ static_assert(!(EPT_SPTE_MMU_WRITABLE & SPTE_TDP_AD_MASK));
 static_assert(!(EPT_SPTE_HOST_WRITABLE & SHADOW_ACC_TRACK_SAVED_MASK));
 static_assert(!(EPT_SPTE_MMU_WRITABLE & SHADOW_ACC_TRACK_SAVED_MASK));
 
+/* Bit 60 is the EPT supervisor shadow-stack bit, see is_sss_spte(). */
+static_assert(!(VMX_EPT_SSS_MASK & (SPTE_TDP_AD_MASK | SHADOW_ACC_TRACK_SAVED_MASK |
+				    EPT_SPTE_HOST_WRITABLE | EPT_SPTE_MMU_WRITABLE)));
+
 /* Defined only to keep the above static asserts readable. */
 #undef SHADOW_ACC_TRACK_SAVED_MASK
 
@@ -445,6 +449,10 @@ static __always_inline bool is_rsvd_spte(struct kvm_page_format *fmt,
  *   1                         | 0                        | 0       (case 2)
  *   0                         | 0                        | 0       (case 3)
  *
+ * The same rules apply to the EPT supervisor shadow-stack bit (is_sss_spte()).
+ * SPTEs that only have that bit look like case 1, but fast_page_fault() never
+ * handles them because they only exist for nested EPT.
+ *
  * The valid combinations of these bits are checked by
  * check_spte_writable_invariants() whenever an SPTE is modified.
  *
@@ -470,6 +478,12 @@ static inline bool is_writable_pte(unsigned long pte)
 	return pte & PT_WRITABLE_MASK;
 }
 
+/* Bit 60 lets L2 write supervisor shadow stacks even if PT_WRITABLE_MASK is clear. */
+static inline bool is_sss_spte(u64 spte)
+{
+	return spte & VMX_EPT_SSS_MASK;
+}
+
 /* Note: spte must be a shadow-present leaf SPTE. */
 static inline void check_spte_writable_invariants(u64 spte)
 {
@@ -478,7 +492,7 @@ static inline void check_spte_writable_invariants(u64 spte)
 			  KBUILD_MODNAME ": MMU-writable SPTE is not Host-writable: %llx",
 			  spte);
 	else
-		WARN_ONCE(is_writable_pte(spte),
+		WARN_ONCE(is_writable_pte(spte) || is_sss_spte(spte),
 			  KBUILD_MODNAME ": Writable SPTE is not MMU-writable: %llx", spte);
 }
 

-- 
2.53.0

