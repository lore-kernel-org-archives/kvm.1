Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835418;
	b=K/13GGbavxuezbBfd4ujQe5MF/mS5Sp1vPbl0GiElHwC/YlEbkIO4xsTdAV0PZVMW8ho
	 2T0pHIzP2C7shk2seCfXfANRkm0lFUPkDEXevmVRMtQnKsXKgpN6FcTsQR04wrdQoJ9B8
	 Fsvl9qUnyxz/MOfUWOGM0S13OS0Roicm0gkCvZH+EbwSzCUDYJVrE9eZP0t1743rfX0Qa
	 k67rNX98RuQkaUi4Y4Z0+7ICRBrI3ts4UCdTFN5gfmkiatnnIGj3BHYucG2CfmTZ71czO
	 G8IGFI8MzjULS7DlrzxtnPn6nk3vKO4vKQJ0mrP+/oxP8EfmQ1K9nH03+91vs4kyqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835418;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=guJU5rP1KWeqMdd4tWXW6rj2P4KtFtN9jqu3Ce3kblk=;
	b=MTfbJwm9+YUYHFB21mBd6YK3FFfHZnpwJpoGdsiWgi79F7Jj7OluQVTu+aj98K178P1I
	 tTCTASXA6lbq3mYCzgV1LcU0Z4q3PDicShWrrqMeUpdYm/xr0rU2iwEk6ngq/AsBpHEjm
	 hiVLyBvPqUBD1yH733rlqVffqLnF5cNTvC0zcaJIW5eTcuPGbAjlnKg7+WUCM8pZhc9kp
	 /ZxzCj6OOHHDbS3mNzMSUrJGgpaYIHwsI4WtX0Qq2ePyroene4syxRdR3959zeUtC6XKt
	 JBGTOQvW2PYqXc75JOh+PRZHoAeN82WPdMaKnwrsTe3rT8N6TxANuL1suW1exuuLoKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=ASVgwDg9;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910F9606A686;
	Fri,  1 Jan 2027 20:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910F9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=ASVgwDg9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835414; x=1799094614;
	bh=guJU5rP1KWeqMdd4tWXW6rj2P4KtFtN9jqu3Ce3kblk=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ASVgwDg9u1NZ2BmlvOEyhWPIXRvs9nQwPMOhIu7i7bo07bLBDATfwLbMu+pK1Sc0G
	 MzUUB3VqEWtzJP/JCaiSmiLEKFhKD8lq3iQytpQCkMZ7LwSIYth9+t/jmaXoFBzJMv
	 oOCBP97En3fKSs9iBcd7bIJtpyfw9g9XGcgtJewKoLXl8w/U9xWHzONUD6PrWG+X+Y
	 oIEMc2mEH6Pb4JG2fiSPx6mAkd8qJRstcz0msYD5e8axp98PIlrea6GO4FAv2KMESq
	 a5xfgylFFN9q0FAKgYfRcNSTiNTZz1wpBMS+jETWwlXIc1Hxq4dTRfhphKFdW/EXXq
	 PHIrHkG9l+hpQ==
X-Pm-Submission-Id: 4k1Fmd5whYz1DDL0
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:06 +0100
Subject: [PATCH v3 07/12] KVM: nVMX: Shadow supervisor shadow-stack control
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
Message-Id: <20270101-nested-sss-v3-7-ec62e7267cd1@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=22746;
 i=dennis@reusswig.codes; h=from:subject:message-id;
 bh=nqKqsWAYA1uBVR+wqHZsrzHpgrn/d82TJs40U+SQslI=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAy3S4Em+Re998CQw4bM/GLKQbKHdNeeXTKm5
 TFshTjm/QWJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMtwAKCRBgbnKEZUxr
 goiQD/441O3hcPWcdNIoBS4bFfq0xis1e03yjnMAVXc5eaGXbemr+IA3eougj+oqsM4IDAh4QuZ
 jxdjr2KyqTxlOU52QhPYwYCmdzZcCLbSUgL/vQ1DAtlgAQLja9WxeZnKh11RXypo0JMDVYN4auC
 EgdlrBTHdsS0fVB/vbD9fE4E7NYCo594CZ/6QS0CAsJQctlIk0coruVu/TuiGC28LsGKhHj5flM
 7AbxznAuLRYGhLs6grBnx4ygHHMoIZaG42OpUUm3nOMfFMcKP8pq/I+MfuPTZzwslyHeXf7xhp5
 +Oj209Sv7eKObbRtD5uGfJwzEVG62Ef10G9oYwwz/q/dAx4V9JthPcv0U5skgrGT/gjAs09vL1T
 ivp0aUlcpRdkD6qDG+LqkWX2tL+Jf4XQiP8mbqQlKVuvJ+3NiJkPH/yH2DXGej+Ix8JMWeg9sOE
 +ECLiX+GLYWKYuUaI+GkXWAc9iSckD1eMElMkot6OZAn0jHGpORR+xN2O0W4Wn6svoiemCmvZZW
 hKmLATnzNJrqeoySMiuRhtuF5nD7e4esZaLzU8z5sa2gNp8aZsvdGwJb3joIbSJ1d90fEklkSKm
 z97Sdf/GYknSN05RxZGzbIYSC2OeRtbMy9uMfRi7JFFKnGD/pLzYoQI5rO9+CPJ7Gpj2JsGfKt/
 28PeAxvrtG3OnIQ==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

If L1 sets bit 7 of its EPTP, the CPU allows a supervisor shadow-stack
access of L2 if every entry of the EPT walk is readable, every non-leaf
entry is writable and bit 60 of the leaf is set.  It ignores the write
bit of the leaf (SDM Vol. 3C, 31.3.3.2).  User shadow-stack accesses
follow the normal rules.

Implement this for nested EPT.  Paolo suggested the design of the
permission check.

- Add role.ept_sss, which says that L1's EPTP sets bit 7.  KVM then sets
  the bit in its own EPTP too, so that the CPU checks bit 60 of the
  SPTEs.  The role also keeps KVM from using a shadow page for both
  settings of the bit.

- Set ACC_SSS_MASK in the access of a leaf gPTE that allows these
  accesses.  FNAME(leaf_gpte_access) does this for the guest page walk,
  for FNAME(sync_spte) and for FNAME(prefetch_gpte).  It reads bit 60
  from the leaf itself, because the bit is only defined there and is
  lost when the walk ANDs the entries together.

- Add KVM_PF_SS_MASK to the index of the permission bitmasks.  For
  supervisor shadow-stack accesses, __update_permission_bitmask() checks
  ACC_SSS_MASK and ACC_READ_MASK and ignores ACC_WRITE_MASK.  The array
  grows to 32 entries for the new index bit.

- Widen role.access to five bits.  If KVM maps a huge page of L1 with
  smaller pages, their direct shadow page stores the access of the huge
  page in its role.  Without the fifth bit, two huge pages that map the
  same L1 memory and differ only in bit 60 would share this shadow page.
  L2 could then make supervisor shadow-stack accesses through the one
  without bit 60.

- Fault the page in as if L2 wrote to it, even if a supervisor
  shadow-stack access only reads, for example for RET.  KVM sets bit 60
  only if the host page is writable.  On a read-only host page, such as
  the zero page, L2 would otherwise fault again and again.  The SPTE
  then also lets L2 write the page, so set the Dirty flag of the gPTE at
  the same time.

- Tell L1 in the exit qualification of a reflected EPT violation whether
  the access was a shadow-stack access (bit 13) and whether the leaf has
  bit 60 set (bit 14).  L1 needs both to find out why the CPU did not
  allow the access, because the write bit of the leaf does not matter
  for it.

While the CPU handles a shadow-stack access, it can also set bit 13 for
an access to a guest paging structure.  A Core i7-13700K reported exit
qualification 0x20bb for one.  These accesses follow the normal rules, so
is_ss_access() ignores the flag for them.

One case does not work.  If L1 reuses a page of its EPT as a shadow stack
of L2 while KVM still shadows that page, KVM has write-protected it and
tries to emulate the access.  The emulator rejects instructions that use
the shadow stack, so L2 gets a #UD.  This already happens for writes to
user shadow stacks.

The role grows to 23 bits.  The limit for write-tracked shadow pages per
gfn is still a bit less than 2^14, because tracked pages always have
direct, passthrough and the new access bit clear.  Count these bits in
the comment, and drop execonly from it because that bit is in the
extended role.

L1 cannot set EPTP bit 7 yet, because nested_vmx_check_eptp() rejects it
until the next patch.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 Documentation/virt/kvm/x86/mmu.rst |  6 +++++
 arch/x86/include/asm/kvm_host.h    | 24 +++++++++++++-----
 arch/x86/include/asm/vmx.h         |  2 ++
 arch/x86/kvm/mmu.h                 | 17 ++++++++++---
 arch/x86/kvm/mmu/mmu.c             | 52 ++++++++++++++++++++++++++++++--------
 arch/x86/kvm/mmu/mmutrace.h        |  5 ++--
 arch/x86/kvm/mmu/paging_tmpl.h     | 39 +++++++++++++++++++++++++---
 arch/x86/kvm/mmu/spte.h            |  6 ++---
 arch/x86/kvm/vmx/vmx.c             |  7 +++++
 9 files changed, 128 insertions(+), 30 deletions(-)

diff --git a/Documentation/virt/kvm/x86/mmu.rst b/Documentation/virt/kvm/x86/mmu.rst
index 666aa179601a..0447a4f64a61 100644
--- a/Documentation/virt/kvm/x86/mmu.rst
+++ b/Documentation/virt/kvm/x86/mmu.rst
@@ -172,6 +172,8 @@ Shadow pages contain the following information:
     quadrant maps 1GB virtual address space.
   role.access:
     Inherited guest access permissions from the parent ptes in the form uwx.
+    For direct pages with role.ept_sss=1 it also says whether the guest huge
+    page allows supervisor shadow-stack accesses (bit 60).
     Note execute permission is positive, not negative.
   role.invalid:
     The page is invalid and should not be used.  It is a root page that is
@@ -206,6 +208,10 @@ Shadow pages contain the following information:
     The page is not backed by a guest page table, but its first entry
     points to one.  This is set if NPT uses 5-level page tables (host
     CR4.LA57=1) and is shadowing L1's 4-level NPT (L1 CR4.LA57=0).
+  role.ept_sss:
+    Is 1 if the page shadows an L1 EPT with supervisor shadow-stack control
+    (EPTP bit 7).  Bit 60 of a leaf SPTE then lets L2 make supervisor
+    shadow-stack accesses, and KVM treats it like a write permission.
   mmu_valid_gen:
     The MMU generation of this page, used to fast zap of all MMU pages within a
     VM without blocking vCPUs too long. Specifically, KVM updates the per-VM
diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 4f8808293e9c..a4a8350d6295 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -319,14 +319,18 @@ extern struct kvm_host_values kvm_host;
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
+ *
+ *   - only shadow pages that have gptes are tracked, so direct, passthrough
+ *     and ACC_SSS_MASK in access (which only direct pages can have) are
+ *     always 0, leaving 18 bits.
  *
  *   - quadrant will only be used if has_4_byte_gpte=1 (non-PAE paging);
- *     execonly and ad_disabled are only used for nested EPT which has
+ *     ad_disabled and ept_sss are only used for nested EPT which has
  *     has_4_byte_gpte=0.  Therefore, 2 bits are always unused.
  *
  *   - the 4 bits of level are effectively limited to the values 2/3/4/5,
@@ -347,7 +351,7 @@ union kvm_mmu_page_role {
 		unsigned has_4_byte_gpte:1;
 		unsigned quadrant:2;
 		unsigned direct:1;
-		unsigned access:4;
+		unsigned access:5;
 		unsigned invalid:1;
 		unsigned efer_nx:1;
 		unsigned cr0_wp:1;
@@ -366,7 +370,15 @@ union kvm_mmu_page_role {
 		 */
 		unsigned cr4_smep:1;
 
-		unsigned:3;
+		/*
+		 * Set if L1's EPTP sets bit 7.  The CPU then uses bit 60 of a leaf
+		 * as the permission for supervisor shadow-stack accesses and
+		 * ignores the bit otherwise, so the same shadow page cannot be
+		 * used for both.
+		 */
+		unsigned ept_sss:1;
+
+		unsigned:1;
 
 		/*
 		 * This is left at the top of the word so that
@@ -455,7 +467,7 @@ struct kvm_page_format {
 	 * Array index: kind of access as KVM_PF_* flags
 	 * Bit index: pte permissions in ACC_* format
 	 */
-	u32 permissions[16];
+	u32 permissions[32];
 };
 
 struct kvm_mmu_root_info {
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
index eff7c55e0168..9bcaa1df7d83 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -271,6 +271,8 @@ static inline void kvm_mmu_refresh_passthrough_bits(struct kvm_vcpu *vcpu,
 /* SMAP does not apply to the access, see permission_fault(). */
 #define KVM_PF_NOT_SMAP_MASK	BIT(2)
 #define KVM_PF_FETCH_MASK	BIT(3)
+/* Shadow-stack access, see is_ss_access(). */
+#define KVM_PF_SS_MASK		BIT(4)
 
 /* Convert the W, U and F bits of a page fault error code to KVM_PF_* flags. */
 static inline unsigned int kvm_pferr_to_pf(u64 pfec)
@@ -282,6 +284,12 @@ static inline unsigned int kvm_pferr_to_pf(u64 pfec)
 	return (pfec & (PFERR_WRITE_MASK | PFERR_USER_MASK | PFERR_FETCH_MASK)) >> 1;
 }
 
+/* The CPU can also set SS for accesses to guest paging structures, so ignore it there. */
+static inline bool is_ss_access(u64 access)
+{
+	return (access & PFERR_SS_MASK) && !(access & PFERR_GUEST_PAGE_MASK);
+}
+
 /*
  * Check if a given access (described through the I/D, W/R and U/S bits of a
  * page fault error code pfec) causes a permission fault with the given PTE
@@ -296,9 +304,9 @@ static inline u8 permission_fault(struct kvm_vcpu *vcpu, struct kvm_pagewalk *w,
 {
 	/*
 	 * Of the error codes that do not contribute to the index in
-	 * fmt->permissions, PK and SS are not supported by shadow paging.
-	 * The NPT exit code and EPT violations can include SS, which is
-	 * ignored here.  RSVD faults are handled elsewhere.
+	 * fmt->permissions, PK is not supported by shadow paging and RSVD
+	 * faults are handled elsewhere.  SS comes from the NPT exit code and
+	 * EPT violations, and is_ss_access() decides whether it contributes.
 	 */
 	unsigned int pfec = access & ~PFERR_SS_MASK;
 	if (WARN_ON_ONCE(pfec & ~(PFERR_PRESENT_MASK | PFERR_WRITE_MASK |
@@ -319,7 +327,8 @@ static inline u8 permission_fault(struct kvm_vcpu *vcpu, struct kvm_pagewalk *w,
 	u64 implicit_access = access & PFERR_IMPLICIT_ACCESS;
 	bool not_smap = ((rflags & X86_EFLAGS_AC) | implicit_access) == X86_EFLAGS_AC;
 	unsigned int index = kvm_pferr_to_pf(pfec) |
-			     (not_smap ? KVM_PF_NOT_SMAP_MASK : 0);
+			     (not_smap ? KVM_PF_NOT_SMAP_MASK : 0) |
+			     (is_ss_access(access) ? KVM_PF_SS_MASK : 0);
 	struct kvm_page_format *fmt = &w->fmt;
 	u32 errcode = PFERR_PRESENT_MASK;
 	bool fault;
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 3031f0bc60cb..2c4e62ed0225 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -240,6 +240,22 @@ static inline bool has_pferr_fetch(struct kvm_pagewalk *w)
 	return w->cpu_role.ext.has_pferr_fetch;
 }
 
+static inline bool is_ept_sss(struct kvm_pagewalk *w)
+{
+	return w->cpu_role.base.ept_sss;
+}
+
+/*
+ * L2 can write every page that allows supervisor shadow-stack accesses, so KVM only
+ * allows them for writable host pages.  Handle even a shadow-stack read as a write,
+ * because it would fault again and again on a read-only host page.
+ */
+static bool is_write_access(struct kvm_pagewalk *w, u64 access)
+{
+	return (access & PFERR_WRITE_MASK) ||
+	       (is_ept_sss(w) && is_ss_access(access) && !(access & PFERR_USER_MASK));
+}
+
 static inline bool is_cr0_pg(struct kvm_pagewalk *w)
 {
         return w->cpu_role.base.level > 0;
@@ -2100,7 +2116,7 @@ static bool kvm_sync_page_check(struct kvm_vcpu *vcpu, struct kvm_mmu_page *sp)
 	 */
 	const union kvm_mmu_page_role sync_role_ign = {
 		.level = 0xf,
-		.access = ACC_ALL,
+		.access = ACC_ALL | ACC_SSS_MASK,
 		.quadrant = 0x3,
 		.passthrough = 0x1,
 	};
@@ -5067,7 +5083,7 @@ static int kvm_mmu_do_page_fault(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
 		.addr = cr2_or_gpa,
 		.error_code = err,
 		.exec = err & PFERR_FETCH_MASK,
-		.write = err & PFERR_WRITE_MASK,
+		.write = is_write_access(vcpu->arch.mmu->w, err),
 		.present = err & PFERR_PRESENT_MASK,
 		.rsvd = err & PFERR_RSVD_MASK,
 		.user = err & PFERR_USER_MASK,
@@ -5811,16 +5827,16 @@ reset_ept_shadow_zero_bits_mask(struct kvm_mmu *context, bool execonly)
 	 (31 & (access) ? 1u << 31 : 0))
 
 static void __update_permission_bitmask(struct kvm_page_format *fmt, bool tdp,
-					bool ept, bool cr4_smep, bool cr4_smap,
-					bool cr0_wp, bool efer_nx)
+					bool ept, bool ept_sss, bool cr4_smep,
+					bool cr4_smap, bool cr0_wp, bool efer_nx)
 {
 	unsigned index;
 
 	const u32 w = ACC_BITS_MASK(ACC_WRITE_MASK);
 	const u32 r = ACC_BITS_MASK(ACC_READ_MASK);
 
-	BUILD_BUG_ON(ARRAY_SIZE(fmt->permissions) != 2 * KVM_PF_FETCH_MASK);
-	BUILD_BUG_ON(BITS_PER_TYPE(fmt->permissions[0]) <= ACC_ALL);
+	BUILD_BUG_ON(ARRAY_SIZE(fmt->permissions) != 2 * KVM_PF_SS_MASK);
+	BUILD_BUG_ON(BITS_PER_TYPE(fmt->permissions[0]) <= (ACC_ALL | ACC_SSS_MASK));
 
 	/* permission_fault() computes the index from the access, see KVM_PF_*_MASK. */
 	for (index = 0; index < ARRAY_SIZE(fmt->permissions); ++index) {
@@ -5839,6 +5855,8 @@ static void __update_permission_bitmask(struct kvm_page_format *fmt, bool tdp,
 		u32 ff = 0;
 		/* Faults from kernel mode accesses of user pages */
 		u32 smapf = 0;
+		/* Faults from supervisor shadow-stack accesses */
+		u32 sssf = 0;
 
 		if (ept) {
 			const u32 xs = ACC_BITS_MASK(ACC_EXEC_MASK);
@@ -5851,6 +5869,15 @@ static void __update_permission_bitmask(struct kvm_page_format *fmt, bool tdp,
 				else
 					ff = ~xs;
 			}
+
+			/* The CPU checks bit 60 of the leaf in place of its write bit. */
+			if (ept_sss && (index & KVM_PF_SS_MASK) &&
+			    !(index & KVM_PF_USER_MASK)) {
+				const u32 sss = ACC_BITS_MASK(ACC_SSS_MASK);
+
+				sssf = ~sss | ~r;
+				wf = 0;
+			}
 		} else {
 			const u32 x = ACC_BITS_MASK(ACC_EXEC_MASK);
 			const u32 u = ACC_BITS_MASK(ACC_USER_MASK);
@@ -5895,20 +5922,21 @@ static void __update_permission_bitmask(struct kvm_page_format *fmt, bool tdp,
 				smapf = kf;
 		}
 
-		fmt->permissions[index] = ff | uf | wf | rf | smapf;
+		fmt->permissions[index] = ff | uf | wf | rf | smapf | sssf;
 	}
 }
 
 static void update_permission_bitmask(struct kvm_pagewalk *w, bool tdp, bool ept)
 {
-	__update_permission_bitmask(&w->fmt, tdp, ept,
+	__update_permission_bitmask(&w->fmt, tdp, ept, is_ept_sss(w),
 				    is_cr4_smep(w), is_cr4_smap(w),
 				    is_cr0_wp(w), is_efer_nx(w));
 }
 
 static void update_spte_permission_bitmask(struct kvm_mmu *mmu, bool tdp, bool ept)
 {
-	__update_permission_bitmask(&mmu->fmt, tdp, ept,
+	/* spte_permission_fault() ignores PFERR_SS_MASK, so ept_sss does not matter. */
+	__update_permission_bitmask(&mmu->fmt, tdp, ept, false,
 				    mmu->root_role.cr4_smep, false, true, true);
 }
 
@@ -6228,7 +6256,7 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_init_shadow_npt_mmu);
 
 static union kvm_cpu_role
 kvm_calc_shadow_ept_root_page_role(struct kvm_vcpu *vcpu, bool accessed_dirty,
-				   bool execonly, u8 level, bool mbec)
+				   bool execonly, u8 level, bool mbec, bool sss)
 {
 	union kvm_cpu_role role = {0};
 
@@ -6239,6 +6267,7 @@ kvm_calc_shadow_ept_root_page_role(struct kvm_vcpu *vcpu, bool accessed_dirty,
 	WARN_ON_ONCE(is_smm(vcpu));
 	role.base.level = level;
 	role.base.cr4_smep = mbec;
+	role.base.ept_sss = sss;
 	role.base.has_4_byte_gpte = false;
 	role.base.direct = false;
 	role.base.ad_disabled = !accessed_dirty;
@@ -6260,7 +6289,8 @@ void kvm_init_shadow_ept_mmu(struct kvm_vcpu *vcpu, bool execonly,
 	u8 level = vmx_eptp_page_walk_level(new_eptp);
 	union kvm_cpu_role new_mode =
 		kvm_calc_shadow_ept_root_page_role(vcpu, accessed_dirty,
-						   execonly, level, mbec);
+						   execonly, level, mbec,
+						   new_eptp & VMX_EPTP_SSS_BIT);
 
 	struct kvm_pagewalk *ngpa_walk = &vcpu->arch.ngpa_walk;
 
diff --git a/arch/x86/kvm/mmu/mmutrace.h b/arch/x86/kvm/mmu/mmutrace.h
index 8354d9f39777..ddc847b25291 100644
--- a/arch/x86/kvm/mmu/mmutrace.h
+++ b/arch/x86/kvm/mmu/mmutrace.h
@@ -32,14 +32,15 @@
 								        \
 	role.word = __entry->role;					\
 									\
-	trace_seq_printf(p, "sp gen %u gfn %llx l%u %u-byte q%u%s %s%s"	\
+	trace_seq_printf(p, "sp gen %u gfn %llx l%u %u-byte q%u%s %s%s%s"	\
 			 " %snxe %sad root %u %s%c",			\
 			 __entry->mmu_valid_gen,			\
 			 __entry->gfn, role.level,			\
 			 role.has_4_byte_gpte ? 4 : 8,			\
 			 role.quadrant,					\
 			 role.direct ? " direct" : "",			\
-			 access_str[role.access],			\
+			 access_str[role.access & ACC_ALL],		\
+			 role.access & ACC_SSS_MASK ? "s" : "",	\
 			 role.invalid ? " invalid" : "",		\
 			 role.efer_nx ? "" : "!",			\
 			 role.ad_disabled ? "!" : "",			\
diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index f953314efc25..2aaf62de130a 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -189,15 +189,35 @@ static inline unsigned FNAME(gpte_access)(u64 gpte)
 	return access;
 }
 
+/*
+ * L2 can make supervisor shadow-stack accesses if bit 60 of the leaf @gpte is set,
+ * every entry is readable and every non-leaf entry is writable.  Add ACC_SSS_MASK
+ * to @access in that case.  @pt_access holds the flags of the non-leaf entries.
+ */
+static inline unsigned int FNAME(leaf_gpte_access)(struct kvm_pagewalk *w,
+						   unsigned int access,
+						   unsigned int pt_access, u64 gpte)
+{
+#if PTTYPE == PTTYPE_EPT
+	if (is_ept_sss(w) && (gpte & VMX_EPT_SSS_MASK) &&
+	    (access & ACC_READ_MASK) && (pt_access & ACC_WRITE_MASK))
+		access |= ACC_SSS_MASK;
+#endif
+
+	return access;
+}
+
 /* Return the ACC_*_MASK flags for the SPTE of @gpte, a leaf gPTE that @sp shadows. */
 static inline unsigned int FNAME(sp_gpte_access)(struct kvm_pagewalk *w,
 						 struct kvm_mmu_page *sp, u64 gpte)
 {
 	unsigned int access = sp->role.access & FNAME(gpte_access)(gpte);
 
+	access = FNAME(leaf_gpte_access)(w, access, sp->role.access, gpte);
+
 	/* The first write to a clean gPTE must fault so that KVM sets the Dirty flag. */
 	if (PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK))
-		access &= ~ACC_WRITE_MASK;
+		access &= ~(ACC_WRITE_MASK | ACC_SSS_MASK);
 
 	return access;
 }
@@ -322,7 +342,7 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 	bool have_ad;
 	int offset;
 	u64 walk_nx_mask = 0;
-	const int write_fault = access & PFERR_WRITE_MASK;
+	const int write_fault = is_write_access(w, access);
 	const int fetch_fault = access & PFERR_FETCH_MASK;
 	/*
 	 * Note! Track the error_code that's common to legacy shadow paging
@@ -447,6 +467,9 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 
 	/* Convert to ACC_*_MASK flags for struct guest_walker.  */
 	walker->pte_access = FNAME(gpte_access)(pte_access ^ walk_nx_mask);
+	walker->pte_access = FNAME(leaf_gpte_access)(w, walker->pte_access,
+						     walker->pt_access[walker->level - 1],
+						     pte);
 	errcode = permission_fault(vcpu, w, walker->pte_access, pte_pkey, access);
 	if (unlikely(errcode))
 		goto error;
@@ -470,7 +493,7 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 	if (!write_fault) {
 		/* The first write to a clean gPTE must fault so that KVM sets the Dirty flag. */
 		if (have_ad && !(pte & PT_GUEST_DIRTY_MASK))
-			walker->pte_access &= ~ACC_WRITE_MASK;
+			walker->pte_access &= ~(ACC_WRITE_MASK | ACC_SSS_MASK);
 	} else {
 		/*
 		 * On a write fault, fold the dirty bit into accessed_dirty.
@@ -515,13 +538,17 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 	 * [5:3] - Calculated by the page walk of the guest EPT page tables
 	 * [7:8] - Derived from "fault stage" access bits
 	 * [9:11] - Derived from [9:11] of real exit_qualification
+	 * [13] - Set if the access was a shadow-stack access
+	 * [14] - Set if the leaf allows supervisor shadow-stack accesses,
+	 *        undefined if the walk stopped before the leaf
 	 *
 	 * The other bits are set to 0.
 	 */
 	if (!(errcode & PFERR_RSVD_MASK)) {
 		walker->fault.exit_qualification = 0;
 
-		if (write_fault)
+		/* write_fault can be a shadow-stack read, see is_write_access(). */
+		if (access & PFERR_WRITE_MASK)
 			walker->fault.exit_qualification |= EPT_VIOLATION_ACC_WRITE;
 		else if (fetch_fault)
 			walker->fault.exit_qualification |= EPT_VIOLATION_ACC_INSTR;
@@ -554,6 +581,10 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		if (is_cr4_smep(w))
 			walker->fault.exit_qualification |=
 				EPT_VIOLATION_USER_EXEC_TO_PROT(pte_access);
+		if (access & PFERR_SS_MASK)
+			walker->fault.exit_qualification |= EPT_VIOLATION_SHADOW_STACK;
+		if (is_ept_sss(w) && (pte & VMX_EPT_SSS_MASK))
+			walker->fault.exit_qualification |= EPT_VIOLATION_SSS_PAGE;
 	}
 #endif
 	walker->fault.address = addr;
diff --git a/arch/x86/kvm/mmu/spte.h b/arch/x86/kvm/mmu/spte.h
index d3a5c37d81e2..941e197c423e 100644
--- a/arch/x86/kvm/mmu/spte.h
+++ b/arch/x86/kvm/mmu/spte.h
@@ -529,9 +529,9 @@ static inline bool spte_permission_fault(struct kvm_mmu *mmu, u64 spte,
 	}
 
 	/*
-	 * RSVD is handled elsewhere, and SMAP does not apply to SPTEs.
-	 * SPTEs never use PK or SS, as they are not supported for shadow
-	 * paging and irrelevant for TDP.
+	 * RSVD is handled elsewhere, and SMAP does not apply to SPTEs.  PK and
+	 * SS can be ignored, because the SPTEs of direct MMUs never restrict an
+	 * access by its protection key or because it uses a shadow stack.
 	 */
 	return (mmu->fmt.permissions[kvm_pferr_to_pf(fault->error_code)] >> pte_access) & 1;
 }
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 47608d6f015a..71fb2777a237 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -3364,6 +3364,13 @@ static u64 construct_eptp(hpa_t root_hpa)
 	if (enable_ept_ad_bits && !root->role.ad_disabled)
 		eptp |= VMX_EPTP_AD_ENABLE_BIT;
 
+	/*
+	 * L1 enabled supervisor shadow-stack control.  Set EPTP bit 7 here as
+	 * well, because the CPU only checks bit 60 of the SPTEs if it is set.
+	 */
+	if (root->role.ept_sss)
+		eptp |= VMX_EPTP_SSS_BIT;
+
 	return eptp;
 }
 

-- 
2.53.0

