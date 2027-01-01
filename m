Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835402;
	b=J9J7RsXPucRz3kGfw+PQMS3p/3YsrihQPjBaU+BoeCkK9EbjYKcAUsVdvQxKIZpq0x+l
	 cp52eQC2QyYJpJCCSxI2ZSMSu54Q6NScKA/Css2LWJoyobXFDjaGG9laX793LPdW/Ocla
	 yTdGbjNegULSwa3yul9Fie0V1/S9escdS7pcg9+mIxVxIbCGq33HEX8cCb8GpFwS2S/6N
	 N8DGoBJajuX/bMw22AsoIUKmz1emqDVqlwK8q2+qf4Ex+HeSPh7s6Z5uDom4n1QRjk5ae
	 YghpAS3BbBvoOBKfPyMZdv/hYBeWNIyMdZunSV6Sa5PYHYkytnavEA9JvcQ4jXJVF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835402;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tsBosL3O38f3e/GYOYrcIUh+UilyYZ9/8NLx1Z9tH3U=;
	b=rlXdOr9qd7LcYtrZPs/CFmKgFzpU4n1arDrXXD+qhn7QCjUSLcwwprwBf5JSVPQPEsAt
	 agRdxksnHZAf67mwbZ0imiY32dJQRHCbJHYwlzFGboT9nOHLDxNBQvmTw+ybjgzeCeCDu
	 YcwhkLeSn0AXqL8dLmCYQSIj7DyhWP+ghCUyB2fi4U8zYSstDcKAVtb5LAJyT3xWCKxZ7
	 sb2FRNShpWeInlS8QGj8JdgfgQaJroLOg3CHpeevy7TO7kB7sFxV09q+ZPTapQ19alM18
	 0wcxVnl8ZU/vv4Y3XjAP0Szxq3ZVTm5hqg4PtZEEIMUeK9/kCTTad1nqke46hT45eIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=fD+e1m0p;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB13B606A68D;
	Fri,  1 Jan 2027 20:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB13B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=fD+e1m0p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835399; x=1799094599;
	bh=tsBosL3O38f3e/GYOYrcIUh+UilyYZ9/8NLx1Z9tH3U=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=fD+e1m0pOVM/+juRq1eIz512169n3b0OHMItw6pcxJtg49Tq+lIllCSCoiYG5GSNp
	 bGimHRoiNlcYsel643pbOa0vKxHphooduOjAybiydmtFy8f3Qoe6Ya0nKy7apMM9Kr
	 /Fw/mJIUD6ZX34ezh8mP1AJzFmhvItFmcrBFRm5V2sEhYFHx4NZ7gvj5KBzVTLX9pa
	 bhgxJizLOerwQKoKsDAjWq245NoiL9XhtKfwpzl6JiMGs4Bvtk1t2PRMMdwYaFZrCD
	 +v+bbgd5AHNFy4g/U7JSOOJ9L6mNXvdjVoY7aA34p22FlsKVWu9qnUv7qx77XO7GO+
	 007XtOF0iSdkQ==
X-Pm-Submission-Id: 4k1FmN4xdjz1DDL0
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:02 +0100
Subject: [PATCH v3 03/12] KVM: x86/mmu: Index the permission bitmasks with
 KVM_PF_* flags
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
Message-Id: <20270101-nested-sss-v3-3-ec62e7267cd1@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11871;
 i=dennis@reusswig.codes; h=from:subject:message-id;
 bh=wNZ5dR9+FAZlUxhk1EmGODW2XWAMtBFcLpS/knIMgSw=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAyyX2HnIyy7FlzaA3vEfvGopaQcOVQLZLr8H
 8b9isSPexiJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMsgAKCRBgbnKEZUxr
 gnJED/4qgwCjG9QAku8pNeS8KW8LTbqRUmWR+B3ZOPKUbuAI+OPjp18VCYmcavmoJpCqlNtMloM
 LhL33LyWMKYC0Cx9/Dnx+d2U2Znt+Jv8fdEHqQaegmwgC9j6ZX6/ZPqCpJ5U4aTtYDC4R3caDg2
 oFjpULycoVU3BdTrOin8ccUICgATTWKJLOU4JzZraq9GUYzUXs0T57zekU0O86Axu+roETRv1u+
 xs8NzxfD2ar4lEZxiepRNyMsXPxwA0FrQ8IjBZLmNh9Irgwk+BO3wkE1P8Y74YdZW9ip05ddPsp
 bxxmSsHrFRnQY1E8lfBw4n/TomW8ZSBFLEEWXCeYnwHoVC9ZeVRJ3V3vcFSm8hjfDiLp6ojBsJg
 hSzvwojSPeWy05aJIlTPoeMt8PZrRwRak+xtpKRzTzFGfuApdwLtJNIYmSYxdAkEpkJhR70xpE9
 NRak8shVFxlJ7dNSZKD8trkzFIc8D24h5LT4x7kV0o0vBHbRyX2H+ox34f/UHf76q3rb2i901ex
 gCyVnoxid118vXiJ6WkDXKdNlfwC/sI/bimc2w3XK6ZJBnID6dthFklb3H1CCKjiG9xa6J34hgs
 Nu3PnJpHAm8BW8BYhbw3LyIx3KKI1q3MJ5cPaKylNthMHFqFJf9VDz3Q58H6jl7YEfiKc2VWFtZ
 0Gr3Bj9O2RyPOHA==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

permission_fault() finds the entry of kvm_page_format.permissions[] with
bits 4:1 of the page fault error code.  It sets PFERR_RSVD_MASK in that
index if SMAP does not apply to the access, because the bit is otherwise
unused there.  Supervisor shadow-stack control for nested EPT needs one
more bit in the index, and PFERR_SS_MASK is bit 6 of the error code, so
it does not fit next to the others.

Give the index its own KVM_PF_* flags, and add kvm_pferr_to_pf() to
convert the W, U and F bits of an error code to them.  The flags have
the same values as the bits that they replace, so the content of
permissions[] stays the same.

Each entry of permissions[] has one bit for every combination of the
four ACC_* bits.  Supervisor shadow-stack control will add a fifth one,
so switch the entries and the masks that they are built from to u32.

update_pkru_bitmask() used the size of permissions[] as its loop bound.
Calculate the bound from pkru_mask, which it fills, because the array
will grow and pkru_mask will not.

No functional change intended.

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/include/asm/kvm_host.h |  4 +-
 arch/x86/kvm/mmu.h              | 24 ++++++++---
 arch/x86/kvm/mmu/mmu.c          | 89 ++++++++++++++++++++++-------------------
 arch/x86/kvm/mmu/spte.h         | 12 +++---
 4 files changed, 74 insertions(+), 55 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 0d94634abcb0..4f8808293e9c 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -452,10 +452,10 @@ struct kvm_page_format {
 
 	/*
 	 * Bitmap; bit set = permission fault
-	 * Array index: page fault error code [4:1]
+	 * Array index: kind of access as KVM_PF_* flags
 	 * Bit index: pte permissions in ACC_* format
 	 */
-	u16 permissions[16];
+	u32 permissions[16];
 };
 
 struct kvm_mmu_root_info {
diff --git a/arch/x86/kvm/mmu.h b/arch/x86/kvm/mmu.h
index 2f0a6f2f5021..9575334c6b6d 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -263,6 +263,23 @@ static inline void kvm_mmu_refresh_passthrough_bits(struct kvm_vcpu *vcpu,
 	__kvm_mmu_refresh_passthrough_bits(vcpu, w);
 }
 
+/* The kind of access, used as the index into kvm_page_format.permissions[]. */
+#define KVM_PF_WRITE_MASK	BIT(0)
+#define KVM_PF_USER_MASK	BIT(1)
+/* SMAP does not apply to the access, see permission_fault(). */
+#define KVM_PF_NOT_SMAP_MASK	BIT(2)
+#define KVM_PF_FETCH_MASK	BIT(3)
+
+/* Convert the W, U and F bits of a page fault error code to KVM_PF_* flags. */
+static inline unsigned int kvm_pferr_to_pf(u64 pfec)
+{
+	BUILD_BUG_ON((PFERR_WRITE_MASK >> 1) != KVM_PF_WRITE_MASK);
+	BUILD_BUG_ON((PFERR_USER_MASK >> 1) != KVM_PF_USER_MASK);
+	BUILD_BUG_ON((PFERR_FETCH_MASK >> 1) != KVM_PF_FETCH_MASK);
+
+	return (pfec & (PFERR_WRITE_MASK | PFERR_USER_MASK | PFERR_FETCH_MASK)) >> 1;
+}
+
 /*
  * Check if a given access (described through the I/D, W/R and U/S bits of a
  * page fault error code pfec) causes a permission fault with the given PTE
@@ -296,14 +313,11 @@ static inline u8 permission_fault(struct kvm_vcpu *vcpu, struct kvm_pagewalk *w,
 	 * SMAP works on supervisor accesses only, and not_smap can
 	 * be set or not set when user access with neither has any bearing
 	 * on the result.
-	 *
-	 * We put the SMAP checking bit in place of the PFERR_RSVD_MASK bit;
-	 * this bit will always be zero in pfec, but it will be one in index
-	 * if SMAP checks are being disabled.
 	 */
 	u64 implicit_access = access & PFERR_IMPLICIT_ACCESS;
 	bool not_smap = ((rflags & X86_EFLAGS_AC) | implicit_access) == X86_EFLAGS_AC;
-	int index = (pfec | (not_smap ? PFERR_RSVD_MASK : 0)) >> 1;
+	unsigned int index = kvm_pferr_to_pf(pfec) |
+			     (not_smap ? KVM_PF_NOT_SMAP_MASK : 0);
 	struct kvm_page_format *fmt = &w->fmt;
 	u32 errcode = PFERR_PRESENT_MASK;
 	bool fault;
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index d2939eb4f50d..8055283abbfa 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -5773,8 +5773,8 @@ reset_ept_shadow_zero_bits_mask(struct kvm_mmu *context, bool execonly)
  * By mixing and matching multiple masks returned by ACC_BITS_MASK,
  * update_permission_bitmask() builds what is effectively a
  * two-dimensional array of bools.  The second dimension is
- * provided by individual bits of permissions[pfec >> 1], and
- * logical &, | and ~ operations operate on all the 16 possible
+ * provided by individual bits of permissions[index], and
+ * logical &, | and ~ operations operate on all the 32 possible
  * combinations of ACC_* bits.
  */
 #define ACC_BITS_MASK(access) \
@@ -5792,7 +5792,23 @@ reset_ept_shadow_zero_bits_mask(struct kvm_mmu *context, bool execonly)
 	 (12 & (access) ? 1 << 12 : 0) | \
 	 (13 & (access) ? 1 << 13 : 0) | \
 	 (14 & (access) ? 1 << 14 : 0) | \
-	 (15 & (access) ? 1 << 15 : 0))
+	 (15 & (access) ? 1 << 15 : 0) | \
+	 (16 & (access) ? 1 << 16 : 0) | \
+	 (17 & (access) ? 1 << 17 : 0) | \
+	 (18 & (access) ? 1 << 18 : 0) | \
+	 (19 & (access) ? 1 << 19 : 0) | \
+	 (20 & (access) ? 1 << 20 : 0) | \
+	 (21 & (access) ? 1 << 21 : 0) | \
+	 (22 & (access) ? 1 << 22 : 0) | \
+	 (23 & (access) ? 1 << 23 : 0) | \
+	 (24 & (access) ? 1 << 24 : 0) | \
+	 (25 & (access) ? 1 << 25 : 0) | \
+	 (26 & (access) ? 1 << 26 : 0) | \
+	 (27 & (access) ? 1 << 27 : 0) | \
+	 (28 & (access) ? 1 << 28 : 0) | \
+	 (29 & (access) ? 1 << 29 : 0) | \
+	 (30 & (access) ? 1 << 30 : 0) | \
+	 (31 & (access) ? 1u << 31 : 0))
 
 static void __update_permission_bitmask(struct kvm_page_format *fmt, bool tdp,
 					bool ept, bool cr4_smep, bool cr4_smap,
@@ -5800,75 +5816,65 @@ static void __update_permission_bitmask(struct kvm_page_format *fmt, bool tdp,
 {
 	unsigned index;
 
-	const u16 w = ACC_BITS_MASK(ACC_WRITE_MASK);
-	const u16 r = ACC_BITS_MASK(ACC_READ_MASK);
+	const u32 w = ACC_BITS_MASK(ACC_WRITE_MASK);
+	const u32 r = ACC_BITS_MASK(ACC_READ_MASK);
 
-	/*
-	 * In hardware, page fault error codes are generated (as the name
-	 * suggests) on any kind of page fault.  permission_fault() and
-	 * paging_tmpl.h already use the same bits after a successful page
-	 * table walk, to indicate the kind of access being performed.
-	 *
-	 * However, PFERR_PRESENT_MASK and PFERR_RSVD_MASK are never set here,
-	 * exactly because the page walk is successful.  PFERR_PRESENT_MASK is
-	 * removed by the shift, while PFERR_RSVD_MASK is repurposed in
-	 * permission_fault() to indicate accesses that are *not* subject to
-	 * SMAP restrictions.
-	 */
-	for (index = 0; index < ARRAY_SIZE(fmt->permissions); ++index) {
-		unsigned pfec = index << 1;
+	BUILD_BUG_ON(ARRAY_SIZE(fmt->permissions) != 2 * KVM_PF_FETCH_MASK);
+	BUILD_BUG_ON(BITS_PER_TYPE(fmt->permissions[0]) <= ACC_ALL);
 
+	/* permission_fault() computes the index from the access, see KVM_PF_*_MASK. */
+	for (index = 0; index < ARRAY_SIZE(fmt->permissions); ++index) {
 		/*
 		 * Each "*f" variable has a 1 bit for each ACC_* combo
-		 * that causes a fault with the given PFEC.
+		 * that causes a fault with the given kind of access.
 		 */
 
 		/* Faults from reads to non-readable pages */
-		u16 rf = (pfec & (PFERR_WRITE_MASK|PFERR_FETCH_MASK)) ? 0 : (u16)~r;
+		u32 rf = (index & (KVM_PF_WRITE_MASK | KVM_PF_FETCH_MASK)) ? 0 : ~r;
 		/* Faults from writes to non-writable pages */
-		u16 wf = (pfec & PFERR_WRITE_MASK) ? (u16)~w : 0;
+		u32 wf = (index & KVM_PF_WRITE_MASK) ? ~w : 0;
 		/* Faults from user mode accesses to supervisor pages */
-		u16 uf = 0;
+		u32 uf = 0;
 		/* Faults from fetches of non-executable pages */
-		u16 ff = 0;
+		u32 ff = 0;
 		/* Faults from kernel mode accesses of user pages */
-		u16 smapf = 0;
+		u32 smapf = 0;
 
 		if (ept) {
-			const u16 xs = ACC_BITS_MASK(ACC_EXEC_MASK);
-			const u16 xu = ACC_BITS_MASK(ACC_USER_EXEC_MASK);
+			const u32 xs = ACC_BITS_MASK(ACC_EXEC_MASK);
+			const u32 xu = ACC_BITS_MASK(ACC_USER_EXEC_MASK);
 
-			if (pfec & PFERR_FETCH_MASK) {
+			if (index & KVM_PF_FETCH_MASK) {
 				/* Ignore XU unless MBEC is enabled.  */
 				if (cr4_smep)
-					ff = pfec & PFERR_USER_MASK ? (u16)~xu : (u16)~xs;
+					ff = index & KVM_PF_USER_MASK ? ~xu : ~xs;
 				else
-					ff = (u16)~xs;
+					ff = ~xs;
 			}
 		} else {
-			const u16 x = ACC_BITS_MASK(ACC_EXEC_MASK);
-			const u16 u = ACC_BITS_MASK(ACC_USER_MASK);
+			const u32 x = ACC_BITS_MASK(ACC_EXEC_MASK);
+			const u32 u = ACC_BITS_MASK(ACC_USER_MASK);
 
 			/* Faults from kernel mode accesses to user pages */
-			u16 kf = (pfec & PFERR_USER_MASK) ? 0 : u;
+			u32 kf = (index & KVM_PF_USER_MASK) ? 0 : u;
 
 			/*
 			 * For NPT GMET, U=0 does not affect reads and writes.  Fetches
 			 * are handled below via cr4_smep.
 			 */
 			if (!(tdp && cr4_smep))
-				uf = (pfec & PFERR_USER_MASK) ? (u16)~u : 0;
+				uf = (index & KVM_PF_USER_MASK) ? ~u : 0;
 
 			if (efer_nx)
-				ff |= (pfec & PFERR_FETCH_MASK) ? (u16)~x : 0;
+				ff |= (index & KVM_PF_FETCH_MASK) ? ~x : 0;
 
 			/* Allow supervisor writes if !cr0.wp */
 			if (!cr0_wp)
-				wf = (pfec & PFERR_USER_MASK) ? wf : 0;
+				wf = (index & KVM_PF_USER_MASK) ? wf : 0;
 
 			/* Disallow supervisor fetches of user code if cr4.smep */
 			if (cr4_smep)
-				ff |= (pfec & PFERR_FETCH_MASK) ? kf : 0;
+				ff |= (index & KVM_PF_FETCH_MASK) ? kf : 0;
 
 			/*
 			 * SMAP:kernel-mode data accesses from user-mode
@@ -5883,10 +5889,10 @@ static void __update_permission_bitmask(struct kvm_page_format *fmt, bool tdp,
 			 *
 			 * Here, we cover the first four conditions.  The fifth
 			 * is computed dynamically in permission_fault() and
-			 * communicated by setting PFERR_RSVD_MASK.
+			 * communicated by setting KVM_PF_NOT_SMAP_MASK.
 			 */
-			if (cr4_smap)
-				smapf = (pfec & (PFERR_RSVD_MASK|PFERR_FETCH_MASK)) ? 0 : kf;
+			if (cr4_smap && !(index & (KVM_PF_NOT_SMAP_MASK | KVM_PF_FETCH_MASK)))
+				smapf = kf;
 		}
 
 		fmt->permissions[index] = ff | uf | wf | rf | smapf;
@@ -5942,7 +5948,8 @@ static void update_pkru_bitmask(struct kvm_pagewalk *w)
 
 	wp = is_cr0_wp(w);
 
-	for (bit = 0; bit < ARRAY_SIZE(w->fmt.permissions); ++bit) {
+	/* pkru_mask has two bits for each of the 16 values of PFEC[4:1]. */
+	for (bit = 0; bit < BITS_PER_TYPE(w->fmt.pkru_mask) / 2; ++bit) {
 		unsigned pfec, pkey_bits;
 		bool check_pkey, check_write, ff, uf, wf, pte_user;
 
diff --git a/arch/x86/kvm/mmu/spte.h b/arch/x86/kvm/mmu/spte.h
index e730717824b3..a65bccb59c83 100644
--- a/arch/x86/kvm/mmu/spte.h
+++ b/arch/x86/kvm/mmu/spte.h
@@ -491,7 +491,7 @@ static inline bool is_mmu_writable_spte(u64 spte)
 static inline bool spte_permission_fault(struct kvm_mmu *mmu, u64 spte,
 					 struct kvm_page_fault *fault)
 {
-	unsigned pfec, pte_access;
+	unsigned int pte_access;
 
 	if (!is_shadow_present_pte(spte))
 		return true;
@@ -512,13 +512,11 @@ static inline bool spte_permission_fault(struct kvm_mmu *mmu, u64 spte,
 	}
 
 	/*
-	 * RSVD is handled elsewhere, and is used for SMAP in the context
-	 * of accessing fmt.permissions[].  SPTEs never use PK or SS, as
-	 * they are not supported for shadow paging and irrelevant for TDP.
+	 * RSVD is handled elsewhere, and SMAP does not apply to SPTEs.
+	 * SPTEs never use PK or SS, as they are not supported for shadow
+	 * paging and irrelevant for TDP.
 	 */
-	pfec = fault->error_code & (
-		PFERR_WRITE_MASK | PFERR_USER_MASK | PFERR_FETCH_MASK);
-	return (mmu->fmt.permissions[pfec >> 1] >> pte_access) & 1;
+	return (mmu->fmt.permissions[kvm_pferr_to_pf(fault->error_code)] >> pte_access) & 1;
 }
 
 /*

-- 
2.53.0

