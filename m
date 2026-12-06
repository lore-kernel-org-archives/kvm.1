Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595732;
	b=h/7cKgQLxWdV+YXOjTQpUau2K5lHvr+z+HQx7uvOlvyu5Y+ygn8guz/BnKqMp+8gTmdP
	 yPMO2B+1Y9kYHsBaY7Oi+bIFD9OhYn/WD8qEZJwGzmy5lFmOKXR/ecvQEGurY4FPmN+VM
	 7M+fAAvc2M5N0jsD6hiHdRMljp5qZRfVLiJcQWi7Ja9gxtSMfgty54kselZI6ndNCvmdI
	 8/ljs3S+9r3SKxL4NAmN2/eDAiZi+IznMWhywzbK+6BSnUyXmc9sNEcVWTD3ADg2nwnF/
	 84RveJTBX+4ML+E3AcQw0tvi6QfuOdUjouEWopX2Fw5pdad4VC+4B9CxoXL0BK7fK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595732;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CU93+lWp41ubj+f2GzEQyRXFBwN0EExcQb2W5/gobtM=;
	b=ca3q0EbcmFqksZBdzhSwuF/ZYX8ymdMhAjrz6Ak6LOUIjR1/0GmgzCCD426mcBCdvegJ
	 K5C+7xevIDwAP9va7SlPJjTIX0It8POrQMoaWHajxVYFMI18HRCb/hvK3seUbKQVRjG4F
	 drce8CWOpfMKc7Q5RbecEt4HNb87hZ2+2xUQc5Qoupr6nK26zOvMfTAbjTeghJmGVwviq
	 vHb6ZXW2lbsA3bnqtsBgG8w0nZcnpQ4Nl9F46UeT8YFDrYZ/OuOvfDOY9o1mnPodITN7C
	 ow2GEsw4iNki3CGsIQwpwRa9FOcVURRU0U6/MYdclGnXZYtSQDNIqoqEQev5uTGRw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=E00iMokj;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBCF606A6A5;
	Sun,  6 Dec 2026 22:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBCF606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=E00iMokj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595729; x=1796854929;
	bh=CU93+lWp41ubj+f2GzEQyRXFBwN0EExcQb2W5/gobtM=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=E00iMokjAfrAnIHCLwiy/DuhCtpe114dEUaQEFpewkxrlXg1+2Q5B1ilOIMtSEioL
	 HnTsJo/3wKUYbCniLlriu87NIaEmfcvjIcr0zDDyDsLc++ahe+E63tzvycsrfoTj70
	 zSt11ZmeL5cwFqP1nCZp86l6QIjAxT23LUbhAJIt7OvvO9Avc6/jlMp5sg1W1oF0/J
	 Y0PAhLcBGVL72HyixBRrGOT0/XmJEaXufd4ZXKj+fPMlamLko/r+bHDchoDreyyMX8
	 DoHs72GxKAPdV+LrMsrGsrJ8zaxlc4eWplKxMg0fHiotGIJbGyYRMfbQ2wu6faPflE
	 Vre9ly5OodOyA==
X-Pm-Submission-Id: 4jjKTp4mTxz2ScNj
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Sun, 06 Dec 2026 23:21:21 +0100
Subject: [PATCH v2 07/10] KVM: selftests: Add helpers for nested EPT
 shadow-stack and MBEC tests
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
Message-Id: <20261206-nested-sss-v2-7-851d1ce6f418@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5732; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=4qN0ugwSalG1VDyHjUU0/uGIvEziI7H++wgThYJ1Tsg=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/uHtX/m/HxGezAnAj3RdQVd5qImkv+XnxIj
 f9U2LRwJzKJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf7gAKCRBgbnKEZUxr
 glOuD/9BYevbuzQE57Ewo4dV5byaclHgVEhU1MHOvXl/XjsUnlAoAqk6Le5wMsn6Fg0xVvzvRHL
 ntGHYpNtC6Fe2KnYRGBIO8exHKRYLoiYbnczgj0/Qo8FTCFqcvh0bHKlNKF67nobeNUvcw8rp9O
 x72uKNI0XmTdXEkgGCcIpAr1EQ/D+XH0urbMZecfNSKQzedgn7Q5znu6YwFygWYV1UlvmSYeS+l
 0ZlrQpG7wL3e8WZGZJWPpGmKSH+t5FsFE1xxj09CRiduLOFpgY+SsdJyyHsUsd5VfLfX2Ace3by
 rIYK7a7C7pkFeL/3GnXLgIK4rv4lQOU3g0ka2HEpyFTl+0CmR06M7NLJg+tpWlbUkeJHOAIEf2u
 Y7IcUgx3A/XIaFMeXMjqDt1P40RCaLhxIZwEt/Kn/SZXH8wMNysooH7t3hIMDuyN9oJP+jN2Hvv
 ONXPE4itbxWakXpVxk6l50ZXGtSzJwpoHYzPl8P+fJQslmhXg5Qx9K1rE2Yax/GaKtEwDGLC3jG
 M+sQqMAUBqke9twNzJULQhy86fQ+qMWlOmNOLJup5XxASuvzl7JObManLzUGGWYT60qsoCWQEz1
 FqtMT/RT1mEr4rsm+5J+z/VF3PTnsALnzxSYz04rfbwZF4xoF6heolh+cLoVcse7Yl2bsxnrAf4
 Envk4WT3DMv4qvg==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Add __tdp_get_pte() and __vm_get_pte() to look up the EPT entry of an
L2 GPA and the page-table entry of a GVA at a given level, declare
__tdp_map() to map with huge pages, and add the VMX definitions the
following tests use: the CET VMCS fields and VM-entry and VM-exit
controls, mode-based execute control, the EPT capabilities for advanced
VM-exit information and supervisor shadow-stack control, X86_CR4_CET
and the EPT violation exit qualification bits for user execute,
shadow-stack access and supervisor shadow-stack page.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 tools/testing/selftests/kvm/include/x86/processor.h |  7 +++++++
 tools/testing/selftests/kvm/include/x86/vmx.h       | 11 +++++++++++
 tools/testing/selftests/kvm/lib/x86/processor.c     | 14 +++++++++++---
 3 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/processor.h b/tools/testing/selftests/kvm/include/x86/processor.h
index 3e4351ccb359..d2758ef4f8f8 100644
--- a/tools/testing/selftests/kvm/include/x86/processor.h
+++ b/tools/testing/selftests/kvm/include/x86/processor.h
@@ -93,6 +93,7 @@ const char *ex_str(int vector);
 #define X86_CR4_SMEP		(1ul << 20)
 #define X86_CR4_SMAP		(1ul << 21)
 #define X86_CR4_PKE		(1ul << 22)
+#define X86_CR4_CET		(1ul << 23)
 
 struct xstate_header {
 	u64				xstate_bv;
@@ -1637,10 +1638,13 @@ void virt_map_level(struct kvm_vm *vm, gva_t gva, gpa_t gpa,
 
 void vm_enable_tdp(struct kvm_vm *vm);
 bool kvm_cpu_has_tdp(void);
+void __tdp_map(struct kvm_vm *vm, gpa_t l2_gpa, gpa_t gpa, u64 size, int level);
 void tdp_map(struct kvm_vm *vm, gpa_t l2_gpa, gpa_t gpa, u64 size);
 void tdp_identity_map_default_memslots(struct kvm_vm *vm);
 void tdp_identity_map_1g(struct kvm_vm *vm,  u64 addr, u64 size);
 u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa);
+u64 *__tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa, int level);
+u64 *__vm_get_pte(struct kvm_vm *vm, gva_t gva, int level);
 
 /*
  * Basic CPU control in CR0
@@ -1685,8 +1689,11 @@ u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa);
 #define EPT_VIOLATION_PROT_READ		BIT(3)
 #define EPT_VIOLATION_PROT_WRITE	BIT(4)
 #define EPT_VIOLATION_PROT_EXEC		BIT(5)
+#define EPT_VIOLATION_PROT_USER_EXEC	BIT(6)
 #define EPT_VIOLATION_GVA_IS_VALID	BIT(7)
 #define EPT_VIOLATION_GVA_TRANSLATED	BIT(8)
+#define EPT_VIOLATION_SHADOW_STACK	BIT(13)
+#define EPT_VIOLATION_SSS_PAGE		BIT(14)
 
 bool sys_clocksource_is_based_on_tsc(void);
 
diff --git a/tools/testing/selftests/kvm/include/x86/vmx.h b/tools/testing/selftests/kvm/include/x86/vmx.h
index 8fd97434eee5..3cf3766f335c 100644
--- a/tools/testing/selftests/kvm/include/x86/vmx.h
+++ b/tools/testing/selftests/kvm/include/x86/vmx.h
@@ -61,6 +61,7 @@
 #define SECONDARY_EXEC_ENABLE_PML		0x00020000
 #define SECONDARY_EPT_VE			0x00040000
 #define SECONDARY_ENABLE_XSAV_RESTORE		0x00100000
+#define SECONDARY_EXEC_MODE_BASED_EPT_EXEC	0x00400000
 #define SECONDARY_EXEC_TSC_SCALING		0x02000000
 
 #define PIN_BASED_EXT_INTR_MASK			0x00000001
@@ -80,6 +81,7 @@
 #define VM_EXIT_SAVE_IA32_EFER			0x00100000
 #define VM_EXIT_LOAD_IA32_EFER			0x00200000
 #define VM_EXIT_SAVE_VMX_PREEMPTION_TIMER	0x00400000
+#define VM_EXIT_LOAD_CET_STATE			0x10000000
 
 #define VM_EXIT_ALWAYSON_WITHOUT_TRUE_MSR	0x00036dff
 
@@ -90,6 +92,7 @@
 #define VM_ENTRY_LOAD_IA32_PERF_GLOBAL_CTRL	0x00002000
 #define VM_ENTRY_LOAD_IA32_PAT			0x00004000
 #define VM_ENTRY_LOAD_IA32_EFER			0x00008000
+#define VM_ENTRY_LOAD_CET_STATE			0x00100000
 
 #define VM_ENTRY_ALWAYSON_WITHOUT_TRUE_MSR	0x000011ff
 
@@ -98,6 +101,8 @@
 
 #define VMX_EPT_VPID_CAP_1G_PAGES		0x00020000
 #define VMX_EPT_VPID_CAP_AD_BITS		0x00200000
+#define VMX_EPT_VPID_CAP_ADVANCED_VMEXIT_INFO	0x00400000
+#define VMX_EPT_VPID_CAP_SSS			0x00800000
 
 #define EXIT_REASON_FAILED_VMENTRY	0x80000000
 
@@ -270,6 +275,9 @@ enum vmcs_field {
 	GUEST_PENDING_DBG_EXCEPTIONS	= 0x00006822,
 	GUEST_SYSENTER_ESP		= 0x00006824,
 	GUEST_SYSENTER_EIP		= 0x00006826,
+	GUEST_S_CET = 0x00006828,
+	GUEST_SSP = 0x0000682a,
+	GUEST_INTR_SSP_TABLE = 0x0000682c,
 	HOST_CR0			= 0x00006c00,
 	HOST_CR3			= 0x00006c02,
 	HOST_CR4			= 0x00006c04,
@@ -282,6 +290,9 @@ enum vmcs_field {
 	HOST_IA32_SYSENTER_EIP		= 0x00006c12,
 	HOST_RSP			= 0x00006c14,
 	HOST_RIP			= 0x00006c16,
+	HOST_S_CET = 0x00006c18,
+	HOST_SSP = 0x00006c1a,
+	HOST_INTR_SSP_TABLE = 0x00006c1c,
 };
 
 struct vmx_msr_entry {
diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index ee8a1715d844..1f136c137eba 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -389,13 +389,16 @@ static u64 *__vm_get_page_table_entry(struct kvm_vm *vm,
 	return virt_get_pte(vm, mmu, pte, gva, PG_LEVEL_4K);
 }
 
-u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa)
+u64 *__tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa, int level)
 {
-	int level = PG_LEVEL_4K;
-
 	return __vm_get_page_table_entry(vm, &vm->stage2_mmu, l2_gpa, &level);
 }
 
+u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa)
+{
+	return __tdp_get_pte(vm, l2_gpa, PG_LEVEL_4K);
+}
+
 u64 *vm_get_pte(struct kvm_vm *vm, gva_t gva)
 {
 	int level = PG_LEVEL_4K;
@@ -403,6 +406,11 @@ u64 *vm_get_pte(struct kvm_vm *vm, gva_t gva)
 	return __vm_get_page_table_entry(vm, &vm->mmu, gva, &level);
 }
 
+u64 *__vm_get_pte(struct kvm_vm *vm, gva_t gva, int level)
+{
+	return __vm_get_page_table_entry(vm, &vm->mmu, gva, &level);
+}
+
 void virt_arch_dump(FILE *stream, struct kvm_vm *vm, u8 indent)
 {
 	struct kvm_mmu *mmu = &vm->mmu;

-- 
2.53.0

