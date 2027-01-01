Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835402;
	b=qOUGZ3JfQzYZflKpqmF4ClIC6WD/VSvkkVddWp8Pp0rAXnHJza0vyE/9k+BYVdP2HaZH
	 Fh1V+Dzhn4iMfMpDRq4RY12ChZM1M2UOgVc0NtiQQQWTIJPXJh91u5X9O+5QRMQNvLTN5
	 vTOH+18hTmrESyFqRpbE5NMEmPBar6WjsW/S8K3bOjqOaMs50nkQpWVGClQIX/5jD3N4K
	 K8UpKnBwz1SlUT4tMyMmhVSzv9xf5yd4GZOiO1Xj2fS9Cr54BhHWQ9UiUxh1BRoT9335Q
	 BatWeXi4Ap5dF0Cc/lqDLfGuNUeWXVNutUYanPzNmCSE6usx84+tTEF5NnruNeKbGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835402;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=8M+eyTrJWuSisr0XIQv1QZKoywVO29vxzqzagCG+ycc=;
	b=pOdEYccvWWoDl9GAuS+Mjh24VDiglM7G9mXb6BbAxRsh2Odlejris1FroR67sKxwXBYN
	 4wQJXvvsELc7qGk2q+hDfOLzhkn6OO+CKjCzJ1IWSwWcIb6KvNk58zAiEGdd6MIaAYF39
	 stvfDYdhjlyMW328BH9sP9SsfNHFDRuu/VZCzL4ePVeT2Su2aUQBBnoJOv2A5nuLIKOST
	 mL3d1ACroL5uCGeDOsLc2CqlXmS2uGPvQYBsbiLvig6JAQ0cfs9Y43nIW3tJHvSa135Jy
	 eazbfi2jLiW1dz0ULZjRDMtaRlWhREOg73VBcmL5b2nmMh8zr/6+NAWwR1vfiqR5UFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=KIn2e5Yt;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FF0606A690;
	Fri,  1 Jan 2027 20:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FF0606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=KIn2e5Yt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835399; x=1799094599;
	bh=8M+eyTrJWuSisr0XIQv1QZKoywVO29vxzqzagCG+ycc=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=KIn2e5Ytg5/TBRPjID0yQcg+Up929GB/MrxAgj30VFUnY60CzEVLo/Ay+EKLbVFJ8
	 d+TV3SVBgZntmYVbeib1pXYUgmJGDDFszLWNTShwpIMEa+7ne3O6Ucz0z4n6+WydHl
	 zLhNZS3TmKaEG4gV3LPKoRXF+YZ9FHbxgd74dvhin0RNrqYKB+vT7x/P9nwrDQFxG8
	 lYM1BbmGa+d2ehqRGxXdvpGt3fZXN18hOOHwhrOplGZ5X6cLtq2lG51EyxR40PwmBG
	 rDcxQup423gyeFJI8C6ok3uo8k+XwaIVP+KGNUBoBKugzcvNAAj76Nultm8216tYLe
	 +k9txUe6pbSag==
X-Pm-Submission-Id: 4k1FmK5B45z1DDLg
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:01 +0100
Subject: [PATCH v3 02/12] KVM: x86/mmu: Simplify protect_clean_gpte() and
 fold it into its callers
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
Message-Id: <20270101-nested-sss-v3-2-ec62e7267cd1@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4294; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=oOOaHSHZlb2YoB9icK+zS5ky/BfxwSYr0lu4Xib5gyU=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAyxPzx/YHraepSQFDvrCpMr8qqusmYKK1nBo
 CLrRH4OUW+JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMsQAKCRBgbnKEZUxr
 gpYQD/9zReLxn0EHpljY64Pz5CATDwzb5T8gLfjkAt8SPk1S7cdmbBxmOsCOxQHvnLJfRy2ybNl
 94uN69dYtOK+/eE5mODLoFQinYeasbaeOels3U1UT28AgGNQ0jaVs3A6rKyEfyVuW41TPHE/w7u
 bRg6sXsTAsueRxIc7nADhEcQTAVnYn+WAVKNLK81yzFjObsZQaJJHbA4mOUEpcW7Y+DIzXUTXNJ
 oATcJvyxXbwv0xYJEz6QxKZA7q2kYpugCbfyrqAjDV5OcW+lDPyyra8q8MW5/abpp36FqJCTVJZ
 BI9XO3yU0ojzM+/hIbjwH0bG9SaQtaeMzVKyKWBhAE5P0jWFcmTRQe9jftwXYJk9heZ4++vvkGX
 +Pb9UqDxzW3psQZ1vgqT1y1DJcf6WlYG4L1E6tw1hFiIwQdVsXLHaei1FED8oAltwBboTdnwmfl
 lJXCoTEhMwAju4HDultm/hiKbh6gOgG798r+UN4hoAsgQ3m9sf4bunZS5tm2Ea2ZGQA734BeBko
 ygnWLjyMfPqGpazHQNKia9uBWI1+t7U1ofoNCSh47l86MASyDpi9sNwJzSrFmO/y9enyOaxcM7F
 k8clwilx1BjQyrJ+4ZgBfS+zwqleM5vGOBw0ZinyzDS4mkR53ehjT97MY/Q2dhhM+kSUICzjljx
 TktflGE5mmkfNfA==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

FNAME(protect_clean_gpte) removes ACC_WRITE_MASK from the access of a
leaf gPTE whose Dirty flag is clear, so that the first write to the page
faults and KVM can set the flag.  It calculates the mask with shifts,
which only works because PT_WRITABLE_MASK and ACC_WRITE_MASK have the
same value.

Write the condition out in FNAME(walk_addr_generic).  Move the code that
FNAME(prefetch_gpte) and FNAME(sync_spte) have in common into
FNAME(sp_gpte_access), which returns the access for the SPTE of a leaf
gPTE.  Supervisor shadow-stack control for nested EPT will clear a
second access bit in these two places.

No functional change intended.

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/kvm/mmu/paging_tmpl.h | 47 +++++++++++++++++++-----------------------
 1 file changed, 21 insertions(+), 26 deletions(-)

diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc1110..f953314efc25 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -106,24 +106,6 @@ static gfn_t gpte_to_gfn_lvl(pt_element_t gpte, int lvl)
 	return (gpte & PT_LVL_ADDR_MASK(lvl)) >> PAGE_SHIFT;
 }
 
-static inline void FNAME(protect_clean_gpte)(struct kvm_pagewalk *w, unsigned *access,
-					     unsigned gpte)
-{
-	unsigned mask;
-
-	/* dirty bit is not supported, so no need to track it */
-	if (!PT_HAVE_ACCESSED_DIRTY(w))
-		return;
-
-	BUILD_BUG_ON(PT_WRITABLE_MASK != ACC_WRITE_MASK);
-
-	mask = (unsigned)~ACC_WRITE_MASK;
-	/* Allow write access to dirty gptes */
-	mask |= (gpte >> (PT_GUEST_DIRTY_SHIFT - PT_WRITABLE_SHIFT)) &
-		PT_WRITABLE_MASK;
-	*access &= mask;
-}
-
 static inline int FNAME(is_present_gpte)(struct kvm_pagewalk *w,
 					 unsigned long pte)
 {
@@ -207,6 +189,19 @@ static inline unsigned FNAME(gpte_access)(u64 gpte)
 	return access;
 }
 
+/* Return the ACC_*_MASK flags for the SPTE of @gpte, a leaf gPTE that @sp shadows. */
+static inline unsigned int FNAME(sp_gpte_access)(struct kvm_pagewalk *w,
+						 struct kvm_mmu_page *sp, u64 gpte)
+{
+	unsigned int access = sp->role.access & FNAME(gpte_access)(gpte);
+
+	/* The first write to a clean gPTE must fault so that KVM sets the Dirty flag. */
+	if (PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK))
+		access &= ~ACC_WRITE_MASK;
+
+	return access;
+}
+
 static int FNAME(update_accessed_dirty_bits)(struct kvm_vcpu *vcpu,
 					     struct kvm_pagewalk *w,
 					     struct guest_walker *walker,
@@ -472,9 +467,11 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 
 	walker->gfn = real_gpa >> PAGE_SHIFT;
 
-	if (!write_fault)
-		FNAME(protect_clean_gpte)(w, &walker->pte_access, pte);
-	else
+	if (!write_fault) {
+		/* The first write to a clean gPTE must fault so that KVM sets the Dirty flag. */
+		if (have_ad && !(pte & PT_GUEST_DIRTY_MASK))
+			walker->pte_access &= ~ACC_WRITE_MASK;
+	} else {
 		/*
 		 * On a write fault, fold the dirty bit into accessed_dirty.
 		 * For modes without A/D bits support accessed_dirty will be
@@ -482,6 +479,7 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		 */
 		accessed_dirty &= pte >>
 			(PT_GUEST_DIRTY_SHIFT - PT_GUEST_ACCESSED_SHIFT);
+	}
 
 	if (unlikely(!accessed_dirty)) {
 		ret = FNAME(update_accessed_dirty_bits)(vcpu, w, walker,
@@ -589,8 +587,7 @@ FNAME(prefetch_gpte)(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp,
 		return false;
 
 	gfn = gpte_to_gfn(gpte);
-	pte_access = sp->role.access & FNAME(gpte_access)(gpte);
-	FNAME(protect_clean_gpte)(vcpu->arch.mmu->w, &pte_access, gpte);
+	pte_access = FNAME(sp_gpte_access)(vcpu->arch.mmu->w, sp, gpte);
 
 	return kvm_mmu_prefetch_sptes(vcpu, gfn, spte, 1, pte_access);
 }
@@ -970,9 +967,7 @@ static int FNAME(sync_spte)(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp, int
 		return 1;
 
 	gfn = gpte_to_gfn(gpte);
-	pte_access = sp->role.access;
-	pte_access &= FNAME(gpte_access)(gpte);
-	FNAME(protect_clean_gpte)(vcpu->arch.mmu->w, &pte_access, gpte);
+	pte_access = FNAME(sp_gpte_access)(vcpu->arch.mmu->w, sp, gpte);
 
 	if (sync_mmio_spte(vcpu, &sp->spt[i], gfn, pte_access))
 		return 0;

-- 
2.53.0

