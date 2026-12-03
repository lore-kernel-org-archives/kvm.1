Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341800;
	b=NN1PrYgl8lwIqaABE4ognpvoXlY9mFx7xM84zIU0fYIcaOuPyAkgo2jvfZz8qtSI0QYY
	 El5F6eZLv+WP8in2uynjYFXXZGf5fhnqKFU0XaQ+8wk9xiuievLpzoCOXTCNFBKsZhCTq
	 ekiODlqzQO+hpgs8wecXuPB7JZDLQ/whn3d2Akvzn28bKbavo3hmIq9Go6qaXvxBtIXDp
	 B3quN3PlbKu4Ihp/DRjtyVdksNA7zhe9qZ5hho6Zavx+iKoCkHy/5cOTgJmOEMZ8wCV8W
	 WU2bpbvogHdeuh6NEz68piOrU1RIlyhLEZhqyMR2plhIt4xYm+HFHAezPkni+K2saCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341800;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+14/CoYr5z/l5UPPBzzF9Vob7ADhFHPdRzIq5kXZ8DY=;
	b=gCZUaxYTtJmzQj0g5gxkSoxuBO6cchntfpBD8EEZS3u0MFvje+PFTJjBchCCJnRqyl+D
	 f1GDebYimujuIkR715h6FRbpvNhpsR6nZZ3T6XwjSt3WSJLlbdZ9cn7zhPWa4ufoR/nNG
	 qLZ32MQt1npJtv8mGzc1dLzUjGfQdHCxktIPzQXStunqX4ZGAEUgk/QO0//Yu5qUzaXzp
	 oWiQBnuq++90dXPrNXiyhTBOxWY9s/bhnsKK3/0qbuSijphEYjX5BgsBeGdsJ8Yuvi82s
	 ZVgum4n/3vva4Sj7n57Iq81g4xu6ty+WHQCOEpywk6bXM6aKAKqjAOa5WYZJ/nNvz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=SCT0WSiu;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A6660A2606
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 23:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A6660A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=SCT0WSiu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796341797; x=1796600997;
	bh=+14/CoYr5z/l5UPPBzzF9Vob7ADhFHPdRzIq5kXZ8DY=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SCT0WSiu3fIlWqMKOqSA1uQ5r17rw2MKl7jN0GNVgH1fnoL44qmhdbB6wuga8rnVq
	 8vaBiDyTug1zdb1lY7KMICTUVC//rSz/AqgCJzIJAmkyEQgsBzzZhUZihM2XHsgN5k
	 y+gmGexqbpHmGVFGHWez8rlPkyU9fwYB5D/r/8Ik9a9zi7PFFnLh3jXSRR+r2AxdyW
	 +vU3LTF0AXsjjfFYlE2kPZFrr+c8oAtprhD7LAzQrHR1Wo2oN/Ec7UB+u4LHz0ol1Q
	 ZJVe9uagHGGgmOZonaPxaD80UUQmt/+83PYLBjkPoxsJMiWgJgWYGLtNUw+839MEDL
	 DW5ook3I4faqw==
X-Pm-Submission-Id: 4jgWZR4WThz2ScNb
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 00:49:21 +0100
Subject: [PATCH 08/10] KVM: selftests: Add nested EPT supervisor
 shadow-stack test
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
Message-Id: <20261204-nested-sss-v1-8-57de06f58b2b@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
In-Reply-To: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8280; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=w+OC0gN4Nuvut2avGj6W1WAaux8kzC6XMcBaHUFhQvY=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgAQjOn6Qg20+F9Z0KKpwsUSrCt45s1o/CFB5
 BXMALCkgRWJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIAEAAKCRBgbnKEZUxr
 gnccD/9M2q+ULmUdw9ilYsDkGLQ2gUlFj1kpg9gQ3OMOyXtEKfD9zDqa7cCRLy4YEhgg8WcbWIt
 vzlOTUntTr2117ICLomiWMr+3cOPTs/dfrgQcubZ0jcpi8+bGSVWDbN1o7Eag+t2qVhQ/Y+Kis0
 0VsPEoiWe6M7LEs+ShJq61jWaBJB+ZfiFPuNvmpr2g4rWm+fInSqMDLqrQNFO4ljYtlXRJyxuFs
 j60j+HnKEw0XLNuKCVOCn8GgTx3Go71ILIyViNZTgymoMmQpl0QHXiPwIQS2wnT9/2nPIIjtZX6
 LOJyBk2ejoRBMXAKIep8WcucElsWccl0Is+MOjytRMDnVuOj5GmHg+kqG2tzh+iqIyqerJ3JTir
 EfRpTz+wzSpzk1nJ6uTlrreuiO1pkrzWaOV7Ll4pfAsnoGeID1UF4cT4XWJcOlg+MBmoLCbnZrz
 0qzShigXv+QYJQ5D1GAiTd0V0BTwz6K7AQit2XwwAcYtcOMKn9Ro8SmJEOvbAZ7mXFXi3hDAgDh
 nnpQrTc2SNUw6Vfx4hc5N46i+5YHRErr+iHkCMrnMaEHMeGYGzfaf3/6ZnIMcstjV/vZjATSQ5h
 wThp/s9UKi1DuCWIJ6j/eYvTUths51Ozhz6NbSzHh54C0wgozAb/oq2hcR8XW5qQWB51ZUTnV+q
 YYkE967d4FKp6jw==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

L1 runs L2 with supervisor shadow stacks.  L2 does a CALL and RET whose
shadow-stack push and pop hit a page whose L1 EPT permissions vary per
case, with and without EPTP bit 7.  Check that the accesses succeed or
cause EPT violations as the SDM defines, and that the violations reach
L1 with exit qualification bits 13 and 14 set as expected.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/vmx_nested_sss_test.c        | 213 +++++++++++++++++++++
 2 files changed, 214 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 95867977beb3..dc890dbe48d1 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -146,6 +146,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
+TEST_GEN_PROGS_x86 += x86/vmx_nested_sss_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
 TEST_GEN_PROGS_x86 += x86/xapic_ipi_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_sss_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_sss_test.c
new file mode 100644
index 000000000000..a685fba0af7f
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_sss_test.c
@@ -0,0 +1,213 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Nested EPT supervisor shadow-stack control (EPTP bit 7, EPT bit 60).
+ *
+ * L1 runs L2 with supervisor shadow stacks enabled; L2 does a CALL/RET whose
+ * shadow-stack push and pop hit a page whose L1 EPT permissions vary per test.
+ * With EPTP bit 7 set, supervisor shadow-stack accesses are allowed iff every
+ * EPT entry is readable, every non-leaf entry is writable and the leaf sets
+ * bit 60; the write bit of the leaf does not matter.  Without EPTP bit 7 they
+ * follow the normal write rules.  Denied accesses must reach L1 as EPT
+ * violations with exit qualification bit 13 (shadow-stack access) and, with
+ * EPTP bit 7, bit 14 (bit 60 of the leaf).
+ */
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "vmx.h"
+
+#define SS_GVA 0x30000000ULL
+/* Alone in its 2M region, so the non-leaf EPT entries above it are its own. */
+#define SS_L2_GPA 0x80000000ULL
+
+#define EPT_SSS_PAGE BIT_ULL(60)
+#define VMX_EPTP_SSS BIT_ULL(7)
+
+/* Paging attributes of L2's linear address, not under test. */
+#define QUAL_IGNORE (BIT_ULL(9) | BIT_ULL(10) | BIT_ULL(11))
+
+#define QUAL_SS_WRITE (EPT_VIOLATION_ACC_WRITE | EPT_VIOLATION_GVA_IS_VALID | \
+		       EPT_VIOLATION_GVA_TRANSLATED | EPT_VIOLATION_SHADOW_STACK)
+
+struct sss_test {
+	const char *name;
+	bool eptp_sss;
+	bool leaf_writable;
+	bool leaf_sss;
+	bool pde_writable;
+	/* 0 if L2 must reach its VMCALL. */
+	u64 qual;
+	u64 qual_ignore;
+};
+
+static const struct sss_test tests[] = {
+	{
+		.name = "SSS page, leaf read-only",
+		.eptp_sss = true, .leaf_writable = false, .leaf_sss = true,
+		.pde_writable = true,
+	},
+	{
+		.name = "not an SSS page, leaf read-only",
+		.eptp_sss = true, .leaf_writable = false, .leaf_sss = false,
+		.pde_writable = true,
+		.qual = QUAL_SS_WRITE | EPT_VIOLATION_PROT_READ | EPT_VIOLATION_PROT_EXEC,
+	},
+	{
+		.name = "not an SSS page, leaf writable",
+		.eptp_sss = true, .leaf_writable = true, .leaf_sss = false,
+		.pde_writable = true,
+		.qual = QUAL_SS_WRITE | EPT_VIOLATION_PROT_READ |
+			EPT_VIOLATION_PROT_WRITE | EPT_VIOLATION_PROT_EXEC,
+	},
+	{
+		.name = "SSS page, non-leaf read-only",
+		.eptp_sss = true, .leaf_writable = false, .leaf_sss = true,
+		.pde_writable = false,
+		.qual = QUAL_SS_WRITE | EPT_VIOLATION_PROT_READ | EPT_VIOLATION_PROT_EXEC |
+			EPT_VIOLATION_SSS_PAGE,
+	},
+	{
+		.name = "no EPTP bit 7, leaf read-only",
+		.eptp_sss = false, .leaf_writable = false, .leaf_sss = true,
+		.pde_writable = true,
+		.qual = QUAL_SS_WRITE | EPT_VIOLATION_PROT_READ | EPT_VIOLATION_PROT_EXEC,
+		/* Bit 14 is undefined without EPTP bit 7. */
+		.qual_ignore = EPT_VIOLATION_SSS_PAGE,
+	},
+	{
+		.name = "no EPTP bit 7, leaf writable",
+		.eptp_sss = false, .leaf_writable = true, .leaf_sss = true,
+		.pde_writable = true,
+	},
+};
+
+static void l2_guest_code(void)
+{
+	/* The CALL pushes to and the RET pops from the shadow stack. */
+	asm volatile("call 1f\n\t"
+		     "jmp 2f\n\t"
+		     "1: ret\n\t"
+		     "2:" ::: "memory");
+	vmcall();
+}
+
+static void l1_guest_code(struct vmx_pages *vmx, u64 eptp_sss, u64 qual,
+			  u64 qual_ignore)
+{
+	u64 actual;
+
+	prepare_for_vmx_operation(vmx);
+	load_vmcs(vmx);
+	prepare_vmcs(vmx, l2_guest_code);
+
+	if (eptp_sss)
+		vmwrite(EPT_POINTER, vmread(EPT_POINTER) | VMX_EPTP_SSS);
+
+	/* CR4.CET requires CR0.WP. */
+	vmwrite(GUEST_CR0, vmread(GUEST_CR0) | X86_CR0_WP);
+	vmwrite(GUEST_CR4, vmread(GUEST_CR4) | X86_CR4_CET);
+	vmwrite(GUEST_S_CET, CET_SHSTK_EN);
+	vmwrite(GUEST_SSP, SS_GVA + PAGE_SIZE);
+	vmwrite(GUEST_INTR_SSP_TABLE, 0);
+	vmwrite(VM_ENTRY_CONTROLS, vmread(VM_ENTRY_CONTROLS) | VM_ENTRY_LOAD_CET_STATE);
+	vmwrite(HOST_S_CET, 0);
+	vmwrite(HOST_SSP, 0);
+	vmwrite(HOST_INTR_SSP_TABLE, 0);
+	vmwrite(VM_EXIT_CONTROLS, vmread(VM_EXIT_CONTROLS) | VM_EXIT_LOAD_CET_STATE);
+
+	vmlaunch();
+
+	if (!qual) {
+		__GUEST_ASSERT(vmread(VM_EXIT_REASON) == EXIT_REASON_VMCALL,
+			       "Expected VMCALL, got exit reason 0x%lx, qualification 0x%lx",
+			       vmread(VM_EXIT_REASON), vmread(EXIT_QUALIFICATION));
+		GUEST_DONE();
+	}
+
+	__GUEST_ASSERT(vmread(VM_EXIT_REASON) == EXIT_REASON_EPT_VIOLATION,
+		       "Expected EPT violation, got exit reason 0x%lx",
+		       vmread(VM_EXIT_REASON));
+
+	/* The CALL pushes the return address just below the top of the page. */
+	__GUEST_ASSERT(vmread(GUEST_PHYSICAL_ADDRESS) == SS_L2_GPA + PAGE_SIZE - 8,
+		       "Expected GPA 0x%llx, got 0x%lx", SS_L2_GPA + PAGE_SIZE - 8,
+		       vmread(GUEST_PHYSICAL_ADDRESS));
+
+	actual = vmread(EXIT_QUALIFICATION) & ~(QUAL_IGNORE | qual_ignore);
+	__GUEST_ASSERT(actual == qual, "Expected qualification 0x%lx, got 0x%lx",
+		       qual, actual);
+	GUEST_DONE();
+}
+
+static void run_test(const struct sss_test *t)
+{
+	struct kvm_mmu *ept;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	gva_t vmx_gva;
+	struct ucall uc;
+	gpa_t ss_gpa;
+	u64 *pte;
+
+	pr_info("%s\n", t->name);
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vm_enable_tdp(vm);
+	vcpu_alloc_vmx(vm, &vmx_gva);
+	ept = &vm->stage2_mmu;
+
+	/*
+	 * Map the shadow-stack page into L2's (and L1's) page tables as a
+	 * supervisor shadow-stack page: read-only and dirty.
+	 */
+	ss_gpa = vm_phy_page_alloc(vm, MEM_REGION_DATA);
+	virt_pg_map(vm, SS_GVA, SS_L2_GPA);
+	pte = vm_get_pte(vm, SS_GVA);
+	*pte &= ~(PTE_WRITABLE_MASK(&vm->mmu) | PTE_USER_MASK(&vm->mmu));
+	*pte |= PTE_DIRTY_MASK(&vm->mmu);
+
+	tdp_identity_map_default_memslots(vm);
+	tdp_map(vm, SS_L2_GPA, ss_gpa, PAGE_SIZE);
+
+	pte = tdp_get_pte(vm, SS_L2_GPA);
+	if (!t->leaf_writable)
+		*pte &= ~PTE_WRITABLE_MASK(ept);
+	if (t->leaf_sss)
+		*pte |= EPT_SSS_PAGE;
+
+	if (!t->pde_writable) {
+		pte = __tdp_get_pte(vm, SS_L2_GPA, PG_LEVEL_2M);
+		*pte &= ~PTE_WRITABLE_MASK(ept);
+	}
+
+	vcpu_args_set(vcpu, 4, vmx_gva, (u64)t->eptp_sss, t->qual, t->qual_ignore);
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+	default:
+		TEST_FAIL("Unexpected ucall %lu", uc.cmd);
+	}
+
+	kvm_vm_free(vm);
+}
+
+int main(int argc, char *argv[])
+{
+	int i;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SHSTK));
+	TEST_REQUIRE(kvm_cpu_has_ept());
+	TEST_REQUIRE(kvm_get_feature_msr(MSR_IA32_VMX_EPT_VPID_CAP) &
+		     VMX_EPT_VPID_CAP_SSS);
+
+	for (i = 0; i < ARRAY_SIZE(tests); i++)
+		run_test(&tests[i]);
+
+	return 0;
+}

-- 
2.53.0

