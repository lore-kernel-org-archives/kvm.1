Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595729;
	b=WyBgA97KW1CDPu9Pahj8uy1tZt6hg62QvQZDN71+w3hkFbuV5o/oy0JfPfGsGbvspAPY
	 +t2xrmQG+iW6QWnjcunSeyefzIZfSch9ocvM73gY3k5ICx/zf9C8/TqmvkkEQopMXhC5M
	 VjSXGyjzGBavO+1TelvSe27KyOtkJYBoJYdL6H5l4kJh5dXEJRU4DZUG0cgUqpAY5fzb+
	 LP1Uo59/lu+0/B7Egk1Vwbtri+S+LDOWsqqjEjIR4DUetcd/0d/eRz/BMl+6l+AJ653F7
	 Z0+IrqFD5MJFs6rlE8cqeZQruO5tn24uvmUy9a1Tfc/poconYxHOHwoxmQBkYZfQ+Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595729;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=s8nzsRnR0LjtiY5jPxFrLZ6df+eN1JVEpi3LDF0dTRw=;
	b=AUdQQb7PuKl+0oZ8/BGtZ4XSCbZXUphJfNwswp3J6h3Ei4qcQ+cY3GSCloBC6iDW7Asn
	 IAG7r8sgZ3tI/MlNqcMAT/xkGIWY2cQOqhQ73UQYN7x7FNuOCAEuNU1N6t4xcdIIoDIdq
	 SA+9iYDl4EBZvwIhre3r3qrZzq5NINvmpuVGgzElWsPQD2+aQ1DyJ7j2DTDv0UzwTZwAS
	 sLqf3VWihtIsBMJQyRhUvn4yZeVPI2bZbW7eoCiXZSJrh2zIAD+ktsu/zmo1S2YYiAMbt
	 w2QX+FRQAgOt0S5vTSSirfmrkY/CGc0TVi9482/cQ+D3QRo6JH+hFxOw1F0zMKrc/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=F778uLkx;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EA8606A326;
	Sun,  6 Dec 2026 22:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EA8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=F778uLkx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595724; x=1796854924;
	bh=s8nzsRnR0LjtiY5jPxFrLZ6df+eN1JVEpi3LDF0dTRw=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=F778uLkxB66ZZArLcnfpKli5HPG7sgfDsjY9Xn6KCPwT6moBwRqAsb/47rnWA4hYG
	 ykr79IbMjBU9Kst1B5TZddJkGTRG3speqlNxMWMgIgMjmm02OMqiCjSAxgkCibWr+7
	 f0P3hdfP2oLRIkY7m69VmAN0yjRKrbafMazc5x5N5WZk20kolxiz1RDy3kRrabL5hL
	 6ouPfD+letnsxzmHfCRwsJ6loEoeOo/4nhaR+o5RJRAEBGi6Kjht8z0s7K9qAHAXvS
	 mE3AcbHuUArUOTKS83qxFEVlsPCYUJ1GZU+iBpOZCN2MEVAlHTtVVHzDhwKs9tFKXZ
	 R2GBAFuY1F7nA==
X-Pm-Submission-Id: 4jjKTg5PBdz2ScNx
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Sun, 06 Dec 2026 23:21:19 +0100
Subject: [PATCH v2 05/10] KVM: nVMX: Shadow supervisor shadow-stack control
 of nested EPT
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
Message-Id: <20261206-nested-sss-v2-5-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
In-Reply-To: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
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
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=21321;
 i=dennis@reusswig.codes; h=from:subject:message-id;
 bh=yO43DTtSLg7KpJcb4IhgCOoWVufkPlclGGuWv/4K7F4=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/stqA3NXT4hny3uWG80qHUX11q2PM/nZILd
 fQkf7Ij0RGJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf7AAKCRBgbnKEZUxr
 gqdWD/91keK+UTvaocfBJTeTK+nIPDeZHnuxmlhnLW3sefhQx55xxvI3ey4OK4wUtDXZlaGX4c5
 EpCLLK8MjQIIwcEHZzigT3pWhGa8ruiUXi4EExzQeHeDFy+vO8LVusmRTparWLnciiur10QGvlc
 nZJA6HkX2CCAe3nDFOydawZxdeHQyx9RSSFfyQamJ6Bl8kWhz/hGi0RsrWLPzu8VclZb/Iq8R02
 r5owakF16KiOOJt+UFP5hM4zMTxfwlkkOGhmQ8VU4pA+R03H58aOtmiTT1Bmp5S9B6eIr6B6i2n
 LQbz7OESJGq/yy2DO79Y830AddtUm4plteoo1I9SWMqisBysh/A1Afd4h+idZU66HNMifZUjs/1
 dBsIohx9UxlN76vUX2FD8ysY3UMPUIeizaT+q4l6QowrHGu5eHAAy6YBI3xBkIwxziL4ULVPBNY
 X0gn2AQUMzVyZm0XCG0E9XM/az8yXvJKGpdiEHAp84vUyQ49WFXJcm0jK1Auy5KUO7mwrt0xFqm
 8jWw4StDawFKnf6c+CVd7NHOurQUwcVYbocwTMFhWTiVTvJ3BvXjO8e3G0UZVnaBw1hZsAuxJ+N
 ctRrlbJ1RbmBCAl2eVAG/YwVpTgI15j2vt8qO40bpWPYSYZCNs+jdmbx2LQHSRzts4DkNnzu70R
 Vf9oWrdcB90oCqw==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

If bit 7 of L1's EPTP is set, supervisor shadow-stack accesses of L2
are allowed if every entry of the walk is readable, every non-leaf
entry is writable and the leaf sets bit 60; the write bit of the leaf
does not matter (SDM Vol. 3C, 31.3.3.2).  User shadow-stack accesses
and the accesses to the guest paging structures follow the normal
rules.

Implement this in the nested EPT MMU:

- add role.ept_sss, so that shadow pages for EPTP bit 7 set and clear
  are not shared, and set bit 7 in the EPTP of such roots so that the
  CPU enforces bit 60 of the shadow SPTEs;
- add role.sss_access for direct shadow pages, which shadow L1 huge
  pages with smaller pages: role.access cannot hold the bit 60 grant,
  and without the new bit the shadow pages of two huge pages that
  differ only in bit 60 would be shared;
- in FNAME(walk_addr_generic), check supervisor shadow-stack accesses
  against bit 60 and set the Dirty flag for them like for writes, and
  pass the permission to the SPTEs in FNAME(fetch),
  FNAME(prefetch_gpte) and FNAME(sync_spte), the latter two using the
  EPTP bit 7 setting of the shadow page rather than of the active root;
- fault in supervisor shadow-stack accesses like writes, also when they
  only read (RET): bit 60 is granted only for writable host pages, so a
  read fault on a read-only host page (zero page, KSM, CoW) would
  otherwise repeat forever;
- report bit 13 (shadow-stack access) and bit 14 (bit 60 of the leaf)
  in the exit qualification of EPT violations reflected to L1.

The role grows to 23 bits.  Update the comment that bounds the number
of shadow pages per gfn: it was already one bit low (21 - 2 - 2 - 2 =
15, not 14) and named execonly, which is in the extended role; it is
now a bit less than 2^17.

L1 cannot set EPTP bit 7 yet, because nested_vmx_check_eptp() rejects
it; the next patch allows it.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 Documentation/virt/kvm/x86/mmu.rst |  9 ++++
 arch/x86/include/asm/kvm_host.h    | 34 ++++++++++----
 arch/x86/include/asm/vmx.h         |  2 +
 arch/x86/kvm/mmu.h                 |  2 +-
 arch/x86/kvm/mmu/mmu.c             | 48 +++++++++++++++----
 arch/x86/kvm/mmu/paging_tmpl.h     | 96 +++++++++++++++++++++++++++++++++++---
 arch/x86/kvm/vmx/nested.c          |  1 +
 arch/x86/kvm/vmx/vmx.c             |  4 ++
 8 files changed, 172 insertions(+), 24 deletions(-)

diff --git a/Documentation/virt/kvm/x86/mmu.rst b/Documentation/virt/kvm/x86/mmu.rst
index 666aa179601a..6025b9e784e3 100644
--- a/Documentation/virt/kvm/x86/mmu.rst
+++ b/Documentation/virt/kvm/x86/mmu.rst
@@ -206,6 +206,15 @@ Shadow pages contain the following information:
     The page is not backed by a guest page table, but its first entry
     points to one.  This is set if NPT uses 5-level page tables (host
     CR4.LA57=1) and is shadowing L1's 4-level NPT (L1 CR4.LA57=0).
+  role.ept_sss:
+    Is 1 if the page shadows L1 EPT with supervisor shadow-stack control
+    (EPTP bit 7).  Bit 60 of a leaf SPTE then grants L2 supervisor
+    shadow-stack accesses, and KVM treats it like a write permission.
+  role.sss_access:
+    Only for direct pages with role.ept_sss=1: is 1 if the guest huge page
+    that the page shadows grants supervisor shadow-stack accesses (bit 60).
+    Together with role.access it keeps pages for huge pages with and without
+    bit 60 apart.
   mmu_valid_gen:
     The MMU generation of this page, used to fast zap of all MMU pages within a
     VM without blocking vCPUs too long. Specifically, KVM updates the per-VM
diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 3efef3415f8e..e45490b313c2 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -319,26 +319,27 @@ extern struct kvm_host_values kvm_host;
  * the number of unique SPs that can theoretically be created is 2^n, where n
  * is the number of bits that are used to compute the role.
  *
- * But, even though there are 21 bits in the mask below, not all combinations
+ * But, even though there are 23 bits in the mask below, not all combinations
  * of modes and flags are possible:
  *
  *   - invalid shadow pages are not accounted, mirror pages are not shadowed,
- *     so the bits are effectively 19.
+ *     so the bits are effectively 21.
  *
  *   - quadrant will only be used if has_4_byte_gpte=1 (non-PAE paging);
- *     execonly and ad_disabled are only used for nested EPT which has
- *     has_4_byte_gpte=0.  Therefore, 2 bits are always unused.
+ *     ad_disabled, ept_sss and sss_access are only used for nested EPT which
+ *     has has_4_byte_gpte=0.  Therefore, 2 bits are always unused.
  *
  *   - the 4 bits of level are effectively limited to the values 2/3/4/5,
  *     as 4k SPs are not tracked (allowed to go unsync).  In addition non-PAE
  *     paging has exactly one upper level, making level completely redundant
  *     when has_4_byte_gpte=1.
  *
- *   - on top of this, smap_andnot_wp is only set if cr0_wp=0,
- *     therefore these two bits only give rise to 3 possibilities.
+ *   - on top of this, smap_andnot_wp is only set if cr0_wp=0, and sss_access
+ *     is only set if direct=1 and ept_sss=1, so these bits give rise to fewer
+ *     combinations than their number suggests.
  *
  * Therefore, the maximum number of possible upper-level shadow pages for a
- * single gfn is a bit less than 2^14.
+ * single gfn is a bit less than 2^17.
  */
 union kvm_mmu_page_role {
 	u32 word;
@@ -366,7 +367,24 @@ union kvm_mmu_page_role {
 		 */
 		unsigned cr4_smep:1;
 
-		unsigned:3;
+		/*
+		 * Nested EPT with supervisor shadow-stack control (EPTP bit 7).
+		 * EPT bit 60 of a leaf SPTE grants supervisor shadow-stack
+		 * accesses only if the EPTP sets bit 7, so SPTEs built for one
+		 * setting are not valid for the other.
+		 */
+		unsigned ept_sss:1;
+
+		/*
+		 * Direct SPs of nested EPT with EPTP bit 7 only: the guest huge
+		 * page that the SP shadows grants supervisor shadow-stack
+		 * accesses (EPT bit 60).  role.access cannot hold that grant, so
+		 * without this bit SPs for leaves with and without bit 60 would
+		 * be shared.
+		 */
+		unsigned sss_access:1;
+
+		unsigned:1;
 
 		/*
 		 * This is left at the top of the word so that
diff --git a/arch/x86/include/asm/vmx.h b/arch/x86/include/asm/vmx.h
index 79646365369f..df6feba112f7 100644
--- a/arch/x86/include/asm/vmx.h
+++ b/arch/x86/include/asm/vmx.h
@@ -559,6 +559,7 @@ enum vmcs_field {
 #define VMX_EPTP_PWL_4				0x18ull
 #define VMX_EPTP_PWL_5				0x20ull
 #define VMX_EPTP_AD_ENABLE_BIT			(1ull << 6)
+#define VMX_EPTP_SSS_BIT			(1ull << 7)
 /* The EPTP memtype is encoded in bits 2:0, i.e. doesn't need to be shifted. */
 #define VMX_EPTP_MT_MASK			0x7ull
 #define VMX_EPTP_MT_WB				X86_MEMTYPE_WB
@@ -632,6 +633,7 @@ enum vm_entry_failure_code {
 #define EPT_VIOLATION_GVA_WRITABLE	BIT(10)
 #define EPT_VIOLATION_GVA_NX		BIT(11)
 #define EPT_VIOLATION_SHADOW_STACK	BIT(13)
+#define EPT_VIOLATION_SSS_PAGE		BIT(14)
 
 #define EPT_VIOLATION_RWX_TO_PROT(__epte) (((__epte) & VMX_EPT_RWX_MASK) << 3)
 #define EPT_VIOLATION_USER_EXEC_TO_PROT(__epte) (((__epte) & VMX_EPT_USER_EXECUTABLE_MASK) >> 4)
diff --git a/arch/x86/kvm/mmu.h b/arch/x86/kvm/mmu.h
index a07c7a585879..9816458f84c1 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -151,7 +151,7 @@ void kvm_init_shadow_npt_mmu(struct kvm_vcpu *vcpu, unsigned long cr4,
 			     u64 efer, gpa_t nested_cr3, u64 misc_ctl);
 void kvm_init_shadow_ept_mmu(struct kvm_vcpu *vcpu, bool execonly,
 			     int huge_page_level, bool accessed_dirty,
-			     bool mbec, gpa_t new_eptp);
+			     bool mbec, bool sss, gpa_t new_eptp);
 
 int kvm_mmu_page_fault(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa, u64 error_code,
 		       void *insn, int insn_len);
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index e89d930e8444..f7757deef3a4 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -246,6 +246,25 @@ static inline bool has_pferr_fetch(struct kvm_pagewalk *w)
 	return w->cpu_role.ext.has_pferr_fetch;
 }
 
+static inline bool is_ept_sss(struct kvm_pagewalk *w)
+{
+	return w->cpu_role.base.ept_sss;
+}
+
+/*
+ * With supervisor shadow-stack control (nested EPT with EPTP bit 7), bit 60
+ * lets supervisor shadow-stack accesses write the page even if they only read
+ * it (e.g. RET), and KVM grants bit 60 only for writable host pages.  Fault
+ * such accesses in like writes, so that a read-only host page (zero page,
+ * KSM, CoW) is broken instead of faulting forever.  The error code itself is
+ * not changed, as it describes the access to L1.
+ */
+static bool is_sss_access_write(struct kvm_vcpu *vcpu, u64 err)
+{
+	return is_ept_sss(vcpu->arch.mmu->w) && (err & PFERR_SS_MASK) &&
+	       !(err & (PFERR_USER_MASK | PFERR_GUEST_PAGE_MASK));
+}
+
 static inline bool is_cr0_pg(struct kvm_pagewalk *w)
 {
         return w->cpu_role.base.level > 0;
@@ -663,6 +682,15 @@ static gfn_t kvm_mmu_page_get_gfn(struct kvm_mmu_page *sp, int index)
 	return sp->gfn + (index << ((sp->role.level - 1) * SPTE_LEVEL_BITS));
 }
 
+/*
+ * The guest access permissions of a direct SP: role.access, plus the
+ * supervisor shadow-stack grant of nested EPT, which role.access cannot hold.
+ */
+static unsigned int kvm_mmu_role_access(union kvm_mmu_page_role role)
+{
+	return role.access | (role.sss_access ? ACC_EPT_SSS_MASK : 0);
+}
+
 /*
  * For leaf SPTEs, fetch the *guest* access permissions being shadowed. Note
  * that the SPTE itself may have a more constrained access permissions that
@@ -684,9 +712,9 @@ static u32 kvm_mmu_page_get_access(struct kvm_mmu_page *sp, int index)
 	 * permissions being shadowed are the access permissions of the huge
 	 * page.
 	 *
-	 * In both cases, sp->role.access contains the correct access bits.
+	 * In both cases, kvm_mmu_role_access() returns the correct access bits.
 	 */
-	return sp->role.access;
+	return kvm_mmu_role_access(sp->role);
 }
 
 static void kvm_mmu_page_set_translation(struct kvm_mmu_page *sp, int index,
@@ -2511,7 +2539,8 @@ static union kvm_mmu_page_role kvm_mmu_child_role(u64 *sptep, bool direct,
 
 	role = parent_sp->role;
 	role.level--;
-	role.access = access;
+	role.access = access & ACC_ALL;
+	role.sss_access = direct && (access & ACC_EPT_SSS_MASK);
 	role.direct = direct;
 	role.passthrough = 0;
 
@@ -2716,7 +2745,7 @@ static void validate_direct_spte(struct kvm_vcpu *vcpu, u64 *sptep,
 		 * a new sp with the correct access.
 		 */
 		child = spte_to_child_sp(*sptep);
-		if (child->role.access == direct_access)
+		if (kvm_mmu_role_access(child->role) == direct_access)
 			return;
 
 		drop_parent_pte(vcpu->kvm, child, sptep);
@@ -3283,7 +3312,7 @@ static bool direct_pte_prefetch_many(struct kvm_vcpu *vcpu,
 				     u64 *start, u64 *end)
 {
 	gfn_t gfn = kvm_mmu_page_get_gfn(sp, spte_index(start));
-	unsigned int access = sp->role.access;
+	unsigned int access = kvm_mmu_role_access(sp->role);
 
 	return kvm_mmu_prefetch_sptes(vcpu, gfn, start, end - start, access);
 }
@@ -5059,7 +5088,7 @@ static int kvm_mmu_do_page_fault(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
 		.addr = cr2_or_gpa,
 		.error_code = err,
 		.exec = err & PFERR_FETCH_MASK,
-		.write = err & PFERR_WRITE_MASK,
+		.write = (err & PFERR_WRITE_MASK) || is_sss_access_write(vcpu, err),
 		.present = err & PFERR_PRESENT_MASK,
 		.rsvd = err & PFERR_RSVD_MASK,
 		.user = err & PFERR_USER_MASK,
@@ -6214,7 +6243,7 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_init_shadow_npt_mmu);
 
 static union kvm_cpu_role
 kvm_calc_shadow_ept_root_page_role(struct kvm_vcpu *vcpu, bool accessed_dirty,
-				   bool execonly, u8 level, bool mbec)
+				   bool execonly, u8 level, bool mbec, bool sss)
 {
 	union kvm_cpu_role role = {0};
 
@@ -6225,6 +6254,7 @@ kvm_calc_shadow_ept_root_page_role(struct kvm_vcpu *vcpu, bool accessed_dirty,
 	WARN_ON_ONCE(is_smm(vcpu));
 	role.base.level = level;
 	role.base.cr4_smep = mbec;
+	role.base.ept_sss = sss;
 	role.base.has_4_byte_gpte = false;
 	role.base.direct = false;
 	role.base.ad_disabled = !accessed_dirty;
@@ -6240,13 +6270,13 @@ kvm_calc_shadow_ept_root_page_role(struct kvm_vcpu *vcpu, bool accessed_dirty,
 
 void kvm_init_shadow_ept_mmu(struct kvm_vcpu *vcpu, bool execonly,
 			     int huge_page_level, bool accessed_dirty,
-			     bool mbec, gpa_t new_eptp)
+			     bool mbec, bool sss, gpa_t new_eptp)
 {
 	struct kvm_mmu *context = &vcpu->arch.guest_mmu;
 	u8 level = vmx_eptp_page_walk_level(new_eptp);
 	union kvm_cpu_role new_mode =
 		kvm_calc_shadow_ept_root_page_role(vcpu, accessed_dirty,
-						   execonly, level, mbec);
+						   execonly, level, mbec, sss);
 
 	struct kvm_pagewalk *ngpa_walk = &vcpu->arch.ngpa_walk;
 
diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc1110..fa197f4486cd 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -88,6 +88,8 @@ struct guest_walker {
 	bool pte_writable[PT_MAX_FULL_LEVELS];
 	unsigned int pt_access[PT_MAX_FULL_LEVELS];
 	unsigned int pte_access;
+	/* ACC_EPT_SSS_MASK if the leaf grants supervisor shadow-stack accesses. */
+	unsigned int sss_access;
 	gfn_t gfn;
 	struct x86_exception fault;
 };
@@ -124,6 +126,58 @@ static inline void FNAME(protect_clean_gpte)(struct kvm_pagewalk *w, unsigned *a
 	*access &= mask;
 }
 
+/*
+ * Supervisor shadow-stack accesses through nested EPT with EPTP bit 7 set are
+ * governed by bit 60 of the leaf instead of its write bit: the access is
+ * allowed if the leaf sets bit 60, every entry is readable and every non-leaf
+ * entry is writable (SDM Vol. 3C 31.3.3.2).  User shadow-stack accesses keep
+ * the normal rules.  For EPT, PFERR_USER_MASK reports a user-mode linear
+ * address (advanced VM-exit information).  The CPU also reports the guest
+ * paging-structure accesses of a shadow-stack access as shadow-stack
+ * accesses; those are ordinary reads and writes of the paging structure.
+ */
+static inline bool FNAME(is_sss_access)(struct kvm_pagewalk *w, u64 access)
+{
+#if PTTYPE == PTTYPE_EPT
+	return is_ept_sss(w) && (access & PFERR_SS_MASK) &&
+	       !(access & (PFERR_USER_MASK | PFERR_GUEST_PAGE_MASK));
+#else
+	return false;
+#endif
+}
+
+/*
+ * Return ACC_EPT_SSS_MASK if @gpte grants supervisor shadow-stack accesses.
+ * @ept_sss says whether the EPTP that the walk or shadow page belongs to sets
+ * bit 7; shadow pages of cached roots may differ from the active EPTP.
+ * @pt_access holds the ACC_* permissions of the non-leaf entries above it.
+ * Bit 60 also allows shadow-stack writes, so it is withheld from leaves whose
+ * Dirty flag is clear unless @dirty: the first shadow-stack access then
+ * faults and the walker sets the Dirty flag, as for writes.
+ */
+static inline unsigned int FNAME(gpte_sss_access)(struct kvm_pagewalk *w,
+						  bool ept_sss,
+						  unsigned int pt_access,
+						  pt_element_t gpte, bool dirty)
+{
+#if PTTYPE == PTTYPE_EPT
+	if (!ept_sss || !(gpte & VMX_EPT_SSS_MASK) ||
+	    !(gpte & VMX_EPT_READABLE_MASK))
+		return 0;
+
+	if ((pt_access & (ACC_READ_MASK | ACC_WRITE_MASK)) !=
+	    (ACC_READ_MASK | ACC_WRITE_MASK))
+		return 0;
+
+	if (!dirty && PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK))
+		return 0;
+
+	return ACC_EPT_SSS_MASK;
+#else
+	return 0;
+#endif
+}
+
 static inline int FNAME(is_present_gpte)(struct kvm_pagewalk *w,
 					 unsigned long pte)
 {
@@ -329,6 +383,12 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 	u64 walk_nx_mask = 0;
 	const int write_fault = access & PFERR_WRITE_MASK;
 	const int fetch_fault = access & PFERR_FETCH_MASK;
+	/*
+	 * Supervisor shadow-stack accesses under EPTP bit 7 can write the page,
+	 * so they set the Dirty flag even when they only read the shadow stack.
+	 */
+	const bool sss_fault = FNAME(is_sss_access)(w, access);
+	const bool dirty_fault = write_fault || sss_fault;
 	/*
 	 * Note! Track the error_code that's common to legacy shadow paging
 	 * and NPT shadow paging as a u16 to guard against unintentionally
@@ -452,7 +512,13 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 
 	/* Convert to ACC_*_MASK flags for struct guest_walker.  */
 	walker->pte_access = FNAME(gpte_access)(pte_access ^ walk_nx_mask);
-	errcode = permission_fault(vcpu, w, walker->pte_access, pte_pkey, access);
+	walker->sss_access = FNAME(gpte_sss_access)(w, is_ept_sss(w),
+						    walker->pt_access[walker->level - 1],
+						    pte, true);
+	if (sss_fault)
+		errcode = walker->sss_access ? 0 : PFERR_PRESENT_MASK;
+	else
+		errcode = permission_fault(vcpu, w, walker->pte_access, pte_pkey, access);
 	if (unlikely(errcode))
 		goto error;
 
@@ -472,9 +538,12 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 
 	walker->gfn = real_gpa >> PAGE_SHIFT;
 
-	if (!write_fault)
+	if (!dirty_fault) {
 		FNAME(protect_clean_gpte)(w, &walker->pte_access, pte);
-	else
+		walker->sss_access = FNAME(gpte_sss_access)(w, is_ept_sss(w),
+							    walker->pt_access[walker->level - 1],
+							    pte, false);
+	} else {
 		/*
 		 * On a write fault, fold the dirty bit into accessed_dirty.
 		 * For modes without A/D bits support accessed_dirty will be
@@ -482,10 +551,11 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		 */
 		accessed_dirty &= pte >>
 			(PT_GUEST_DIRTY_SHIFT - PT_GUEST_ACCESSED_SHIFT);
+	}
 
 	if (unlikely(!accessed_dirty)) {
 		ret = FNAME(update_accessed_dirty_bits)(vcpu, w, walker,
-							addr, write_fault);
+							addr, dirty_fault);
 		if (unlikely(ret < 0))
 			goto error;
 		else if (ret) {
@@ -556,6 +626,14 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		if (is_cr4_smep(w))
 			walker->fault.exit_qualification |=
 				EPT_VIOLATION_USER_EXEC_TO_PROT(pte_access);
+		if (access & PFERR_SS_MASK)
+			walker->fault.exit_qualification |= EPT_VIOLATION_SHADOW_STACK;
+		/*
+		 * Bit 14 mirrors bit 60 of the leaf; it is undefined if the walk
+		 * stopped earlier, so report the last entry read either way.
+		 */
+		if (is_ept_sss(w) && (pte & VMX_EPT_SSS_MASK))
+			walker->fault.exit_qualification |= EPT_VIOLATION_SSS_PAGE;
 	}
 #endif
 	walker->fault.address = addr;
@@ -591,6 +669,8 @@ FNAME(prefetch_gpte)(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp,
 	gfn = gpte_to_gfn(gpte);
 	pte_access = sp->role.access & FNAME(gpte_access)(gpte);
 	FNAME(protect_clean_gpte)(vcpu->arch.mmu->w, &pte_access, gpte);
+	pte_access |= FNAME(gpte_sss_access)(vcpu->arch.mmu->w, sp->role.ept_sss,
+					     sp->role.access, gpte, false);
 
 	return kvm_mmu_prefetch_sptes(vcpu, gfn, spte, 1, pte_access);
 }
@@ -671,7 +751,8 @@ static int FNAME(fetch)(struct kvm_vcpu *vcpu, struct kvm_page_fault *fault,
 	gfn_t base_gfn = fault->gfn;
 
 	WARN_ON_ONCE(gw->gfn != base_gfn);
-	direct_access = gw->pte_access;
+	/* The supervisor shadow-stack grant must be part of the direct SP role. */
+	direct_access = gw->pte_access | gw->sss_access;
 
 	top_level = vcpu->arch.mmu->w->cpu_role.base.level;
 	if (top_level == PT32E_ROOT_LEVEL)
@@ -789,7 +870,8 @@ static int FNAME(fetch)(struct kvm_vcpu *vcpu, struct kvm_page_fault *fault,
 	if (KVM_BUG_ON(it.level != fault->goal_level, vcpu->kvm))
 		return -EIO;
 
-	ret = mmu_set_spte(vcpu, fault->slot, it.sptep, gw->pte_access,
+	ret = mmu_set_spte(vcpu, fault->slot, it.sptep,
+			   gw->pte_access | gw->sss_access,
 			   base_gfn, fault->pfn, fault);
 	if (ret == RET_PF_SPURIOUS)
 		return ret;
@@ -973,6 +1055,8 @@ static int FNAME(sync_spte)(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp, int
 	pte_access = sp->role.access;
 	pte_access &= FNAME(gpte_access)(gpte);
 	FNAME(protect_clean_gpte)(vcpu->arch.mmu->w, &pte_access, gpte);
+	pte_access |= FNAME(gpte_sss_access)(vcpu->arch.mmu->w, sp->role.ept_sss,
+					     sp->role.access, gpte, false);
 
 	if (sync_mmio_spte(vcpu, &sp->spt[i], gfn, pte_access))
 		return 0;
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index a7c8bbdfe4ca..dc7199855497 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -519,6 +519,7 @@ static void nested_ept_new_eptp(struct kvm_vcpu *vcpu)
 	kvm_init_shadow_ept_mmu(vcpu, execonly, ept_lpage_level,
 				nested_ept_ad_enabled(vcpu),
 				nested_ept_mbec_enabled(vcpu),
+				nested_ept_get_eptp(vcpu) & VMX_EPTP_SSS_BIT,
 				nested_ept_get_eptp(vcpu));
 }
 
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 68fa251dda60..57aa8b3be509 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -3361,6 +3361,10 @@ static u64 construct_eptp(hpa_t root_hpa)
 	if (enable_ept_ad_bits && !root->role.ad_disabled)
 		eptp |= VMX_EPTP_AD_ENABLE_BIT;
 
+	/* Only nested EPT roots for an L1 EPTP with bit 7 set. */
+	if (root->role.ept_sss)
+		eptp |= VMX_EPTP_SSS_BIT;
+
 	return eptp;
 }
 

-- 
2.53.0

