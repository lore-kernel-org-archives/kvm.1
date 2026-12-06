Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595739;
	b=z7M4S1BcTq+qR1ituTC8kwozIsCRQFdxEMQsUXIU1u1lzBWiAa96puER0nC4mjodTVLT
	 iG/Tf4dH7tlex7hiLvYcvIQuVPR0TYlRzY9j4zB5kamnnXDDltX6vkkx+ZfZPQ84eampR
	 ptwNpK/j01P/+JHTRzdkiDn44CRBgak7oFB2mfvN1fz2RXkoP6xdV3Trs6rnPo1BdjDFM
	 jMrNCnY3tysY+/cH66PZkiQ3x7ew6UGa3O5hekeaVgk7Ui2PdgTxGNtut3vNBrqrf7y8u
	 xfU8Ptf8PAF0cyLoIEasFqYgh1NAbtZqZoc71EOGISlCmNVtvZKZ+dSZwzuulkSFiwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595739;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=WDB+uFfoSoL+8LhExDKeg4Af/yDCYUpCTf0fQyt1jo8=;
	b=0qCo/KMF21GFU4qr/ZJnz5tEc8Kw9lNMwQ1Xy9QajclYUwYM2oxvREENBxdjTyDdiHv1
	 Cv7HvmMoeV8W9mnz85OySsM9IdrejYoz/nGI5yEu8yYgGh0Vwah+j83d7iiM/DcU4V0/P
	 /DKB5JHZePsKwIE9nJMORTqX+nMfBVx8kn6BNEmowrXyKIvE/SB1uYdb+Djs31XlGoi12
	 8dzrZrUdyGvu691y6/dpfjEaLjNpzHQ26ALp/i+tFzqWyiZ2umA7dk5ihPjLmm7pCReLo
	 DfBxyS2AbG1Skea30gl+AMaeuSU3r11pfkOXOeqbSG7d8qioA4m0vdjqt/oIU2uNJkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=PKY+C3Ho;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D92A606A33D;
	Sun,  6 Dec 2026 22:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D92A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=PKY+C3Ho
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595735; x=1796854935;
	bh=WDB+uFfoSoL+8LhExDKeg4Af/yDCYUpCTf0fQyt1jo8=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=PKY+C3HoF3p0YCAioyv32yUzlBQlW4aCXkNri5QVbg5VUvShkW/KAeNUSJ2TnXxbN
	 WzLUF1R4/gvzJGB1tuDDRX7rnCGODZqXRmkG4xW8oNQ7lZgihPaTFfMR6GYdDR2WEj
	 ClYdrQYP4a9J4ZCQm8J9IPGemT+lIdLPOdTpJyAPetZiNUlel4D87/z/GIZxIRXw+n
	 aR4l8KxZF8xFq92hBSOjFHQvNkgusNZ2Aj7kuToq1ZUQvqcPoWH5pexW66qWr4/qpO
	 0XoONgRv/S4f9DR/dCBgNJpwSop5/yQll6NzwsbT37D3XCQdy7Xi8qfvCo6bqCwj8L
	 5olhgXuaqfacg==
X-Pm-Submission-Id: 4jjKTw48yKz2ScNx
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Sun, 06 Dec 2026 23:21:23 +0100
Subject: [PATCH v2 09/10] KVM: selftests: Add nested EPT mode-based execute
 control test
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
Message-Id: <20261206-nested-sss-v2-9-851d1ce6f418@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8493; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=uvcvW0RAZpOT1EwmJKDZl0dPf9A5lZWM6BuTlZf+ED8=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/xJf9Pez253OUL2cYkfGecjGaYbaiWBP+73
 87DEphp2q+JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf8QAKCRBgbnKEZUxr
 goosD/9Jp80kXob9ROxjuwKP1yZnSopt/JEXdjouzSuidtnkDwCVxRYhvcSOR5CP/17hr9YVKnW
 hwt2IUxvBoq7pU2gZzVixFymIL2LLrUtWgJAWjzuPTo9AbT6RCVnvEyB2CVNsbvaIUbAcKqbUhI
 Qci2sFf2iSQN7mJo3569sWjVghx9OtT4X3bdpdwktZG7g1N6ecJDQYHU3gz/LxzlaBWx+KOKFTa
 0IAgYolmF4cWqEP00CcaZ2qbXByFURoBz8hV+/sUdBTxToXPO9lwNQfYPJtN+rtkoWBmav/igr/
 AtU8Ja9aKFCRlVazDJhpa8hL/yZ29xKSAOrMIAeiodcMFNs9xIZVFDCyFTcFoFZR817+JpJRXMB
 HwSGSULDCyCI9rAvsKSRvayp16hOipchKMLbope2k92frlva6w9WMBxCDxXMkEFZ2z0k6pz80Hq
 /yXNSdqAJM3uoKYRFsn/CY7rE/qJgrR5mYS/NiQnDzJKCV0E6DoU5NPnbDE71aMzsMm6S4i2skM
 ut3QFj4aPdjzbBBBiKRCna9y7nQa9/Z2VdjUTxXPO3/YvBEVy+rtyjpAixlWClemppFTKhifcUE
 PKVDOM9GZjlMzW4aaXMfOltQFv96ZGkEu48uUqvCjASEFFsHqG1AXtHwtyU6RQWHPWhUOmR+8EZ
 DYX8FKy5shaeihg==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

L1 runs L2 with L1 EPT entries that vary the supervisor and user
execute bits, with and without mode-based execute control, and checks
that instruction fetches of L2 from supervisor-mode and user-mode
linear addresses succeed or cause EPT violations with the expected
exit qualification.  The user-mode cases also fail if MBEC is not
enabled in vmcs02.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/vmx_nested_mbec_test.c       | 220 +++++++++++++++++++++
 2 files changed, 221 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index dc890dbe48d1..2b502c9ec7cb 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -146,6 +146,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
+TEST_GEN_PROGS_x86 += x86/vmx_nested_mbec_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_sss_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c
new file mode 100644
index 000000000000..04ea22d5ec97
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c
@@ -0,0 +1,220 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Nested EPT mode-based execute control (MBEC).
+ *
+ * L1 runs L2, which calls a one-byte RET at a fixed linear address, mapped
+ * as a supervisor-mode or a user-mode address depending on the test; L2 runs
+ * at CPL 0 without SMEP, so it may fetch from either.  L1's EPT entries for
+ * that page vary per test: XS (bit 2, supervisor-executable) and XU (bit 10,
+ * user-executable), with and without MBEC enabled in vmcs12.  With MBEC, a
+ * supervisor fetch is allowed iff XS is set and a user fetch iff XU is set.
+ * Without MBEC, bit 2 alone decides and bit 10 is ignored.  A denied fetch
+ * must reach L1 as an EPT violation for the code page, with the exit
+ * qualification describing the fetch and L1's permissions.
+ */
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "vmx.h"
+
+#define CODE_GVA 0x38000000ULL
+/* Alone in its 1G region, so the non-leaf EPT entries below the PML4E are its own. */
+#define CODE_L2_GPA 0x80000000ULL
+
+#define EPT_XS BIT_ULL(2)
+#define EPT_XU BIT_ULL(10)
+
+/* Paging attributes of L2's linear address, not under test. */
+#define QUAL_IGNORE (BIT_ULL(9) | BIT_ULL(10) | BIT_ULL(11))
+
+#define QUAL_FETCH (EPT_VIOLATION_ACC_INSTR | EPT_VIOLATION_PROT_READ | \
+		    EPT_VIOLATION_GVA_IS_VALID | EPT_VIOLATION_GVA_TRANSLATED)
+
+struct mbec_test {
+	const char *name;
+	bool mbec;
+	bool xs;
+	bool xu;
+	/* Map the code at a user-mode linear address. */
+	bool user;
+	/* 0 if L2 must reach its VMCALL. */
+	u64 qual;
+	u64 qual_ignore;
+};
+
+static const struct mbec_test tests[] = {
+	{
+		.name = "MBEC, user-executable only: supervisor fetch denied",
+		.mbec = true, .xs = false, .xu = true,
+		.qual = QUAL_FETCH | EPT_VIOLATION_PROT_USER_EXEC,
+	},
+	{
+		.name = "MBEC, supervisor-executable only: supervisor fetch allowed",
+		.mbec = true, .xs = true, .xu = false,
+	},
+	{
+		.name = "MBEC, executable for both: supervisor fetch allowed",
+		.mbec = true, .xs = true, .xu = true,
+	},
+	{
+		.name = "MBEC, not executable: supervisor fetch denied",
+		.mbec = true, .xs = false, .xu = false,
+		.qual = QUAL_FETCH,
+	},
+	{
+		.name = "no MBEC, bit 10 only: fetch denied",
+		.mbec = false, .xs = false, .xu = true,
+		.qual = QUAL_FETCH,
+		/* Bit 6 is undefined without MBEC. */
+		.qual_ignore = EPT_VIOLATION_PROT_USER_EXEC,
+	},
+	{
+		.name = "no MBEC, bit 2 only: fetch allowed",
+		.mbec = false, .xs = true, .xu = false,
+	},
+	{
+		.name = "MBEC, user-executable only: user fetch allowed",
+		.mbec = true, .xs = false, .xu = true, .user = true,
+	},
+	{
+		.name = "MBEC, supervisor-executable only: user fetch denied",
+		.mbec = true, .xs = true, .xu = false, .user = true,
+		.qual = QUAL_FETCH | EPT_VIOLATION_PROT_EXEC,
+	},
+	{
+		.name = "no MBEC, bit 10 only: user fetch denied",
+		.mbec = false, .xs = false, .xu = true, .user = true,
+		.qual = QUAL_FETCH,
+		/* Bit 6 is undefined without MBEC. */
+		.qual_ignore = EPT_VIOLATION_PROT_USER_EXEC,
+	},
+	{
+		.name = "no MBEC, bit 2 only: user fetch allowed",
+		.mbec = false, .xs = true, .xu = false, .user = true,
+	},
+};
+
+static void l2_guest_code(void)
+{
+	((void (*)(void))CODE_GVA)();
+	vmcall();
+}
+
+static void l1_guest_code(struct vmx_pages *vmx, u64 mbec, u64 qual, u64 qual_ignore)
+{
+	u64 actual;
+
+	prepare_for_vmx_operation(vmx);
+	load_vmcs(vmx);
+	prepare_vmcs(vmx, l2_guest_code);
+
+	if (mbec)
+		vmwrite(SECONDARY_VM_EXEC_CONTROL,
+			vmread(SECONDARY_VM_EXEC_CONTROL) | SECONDARY_EXEC_MODE_BASED_EPT_EXEC);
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
+	__GUEST_ASSERT(vmread(GUEST_PHYSICAL_ADDRESS) == CODE_L2_GPA,
+		       "Expected GPA 0x%llx, got 0x%lx", CODE_L2_GPA,
+		       vmread(GUEST_PHYSICAL_ADDRESS));
+	__GUEST_ASSERT(vmread(GUEST_LINEAR_ADDRESS) == CODE_GVA,
+		       "Expected linear address 0x%llx, got 0x%lx", CODE_GVA,
+		       vmread(GUEST_LINEAR_ADDRESS));
+
+	actual = vmread(EXIT_QUALIFICATION) & ~(QUAL_IGNORE | qual_ignore);
+	__GUEST_ASSERT(actual == qual, "Expected qualification 0x%lx, got 0x%lx",
+		       qual, actual);
+	GUEST_DONE();
+}
+
+static void run_test(const struct mbec_test *t)
+{
+	struct kvm_mmu *ept;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	gva_t vmx_gva;
+	struct ucall uc;
+	gpa_t code_gpa;
+	u64 *pte;
+	int level;
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vm_enable_tdp(vm);
+	vcpu_alloc_vmx(vm, &vmx_gva);
+	ept = &vm->stage2_mmu;
+
+	/* An executable mapping of the code page in L2's page tables. */
+	code_gpa = vm_phy_page_alloc(vm, MEM_REGION_DATA);
+	*(u8 *)addr_gpa2hva(vm, code_gpa) = 0xc3;	/* RET */
+	virt_pg_map(vm, CODE_GVA, CODE_L2_GPA);
+
+	tdp_identity_map_default_memslots(vm);
+	tdp_map(vm, CODE_L2_GPA, code_gpa, PAGE_SIZE);
+
+	/* Leaf: readable, never writable, XS and XU per test. */
+	pte = tdp_get_pte(vm, CODE_L2_GPA);
+	*pte &= ~(PTE_WRITABLE_MASK(ept) | EPT_XS);
+	if (t->xs)
+		*pte |= EPT_XS;
+	if (t->xu)
+		*pte |= EPT_XU;
+
+	/* XU counts only if set at every level; the library leaves it clear in non-leaf entries. */
+	for (level = PG_LEVEL_2M; level <= PG_LEVEL_512G; level++)
+		*__tdp_get_pte(vm, CODE_L2_GPA, level) |= EPT_XU;
+
+	/* A user-mode address needs U/S set at every level of L2's paging. */
+	if (t->user)
+		for (level = PG_LEVEL_4K; level <= vm->mmu.pgtable_levels; level++)
+			*__vm_get_pte(vm, CODE_GVA, level) |= PTE_USER_MASK(&vm->mmu);
+
+	vcpu_args_set(vcpu, 4, vmx_gva, (u64)t->mbec, t->qual, t->qual_ignore);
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
+	bool has_mbec;
+	int i;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_cpu_has_ept());
+
+	has_mbec = kvm_cpu_has_secondary_exec_control(SECONDARY_EXEC_MODE_BASED_EPT_EXEC);
+
+	ksft_print_header();
+	ksft_set_plan(ARRAY_SIZE(tests));
+
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
+		if (tests[i].mbec && !has_mbec) {
+			ksft_test_result_skip("%s: MBEC not offered to L1\n", tests[i].name);
+			continue;
+		}
+		run_test(&tests[i]);
+		ksft_test_result_pass("%s\n", tests[i].name);
+	}
+
+	ksft_finished();
+}

-- 
2.53.0

