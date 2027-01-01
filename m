Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835430;
	b=QqXSLaduZ488jbnY7O0GiYw44F6N6MInyx6zFSI/J7IKYLlRID5bd0kCyaViGFLiCRAD
	 BPQTegJ1HsaPl9Xqe6QuTgFsYKxySgJFuUHR1dyBcU6N5cRMZi9v+J1tzRDQeWvdqIRWH
	 duLYr9BG9nsgAQF864kMSnNyt4RrIhalp8QWXhsUP0GYtKeGkL9gn6xc/XxdjVWrix1Nd
	 NepTaWePzIDLq6/z3837hs0sq42Npq6nbvPdAzl1CfgzbGS0QodE+A073eMoyn+11i1Se
	 Pv1dHJ9yTjnVf97Bhxcl7A71ay93YpkEinIf6kLpNBKBaroNKOfjIvorI9e36iKwNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835430;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TTKbRXIfEWAiMOWoSTRX/LyBVE897+JncyACaOeLjaY=;
	b=PeKQogHZI7iXjuFF4Q4w/y7HSDUgHVyt6XAJbY4+R/hPuKmSe/GpbISP/ku9+GdbUs8j
	 HuupVUQxKxxqcaGHtxlJ01DrgTRHdcptr9f9/FovPRL2PVa33Y6i4bdaotljfGKyIK7V+
	 QkuBg3POxXobLW99OPsXg8F8fGt0FNVnkEs+TCHf5OTi5zMz5fiEYgdhZt44CGrjpATOc
	 h3tRmmhMZqV0ABZaWEvKTb4BNQqjNqva+eoqV+1O38YjwT0DFFJW/Bb4ofo3IoHeHbcDE
	 rAuNv+QIwOwtCV/QwNIdhwg6ocWv2yO5rNshbdR9lEIxLChg3XXCj1KBRvPLYy0KDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b="YsQ+/UbT";
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B07F606A688;
	Fri,  1 Jan 2027 20:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B07F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=YsQ+/UbT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835427; x=1799094627;
	bh=TTKbRXIfEWAiMOWoSTRX/LyBVE897+JncyACaOeLjaY=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=YsQ+/UbTon8uFprx6chzKjUfMBGKsxT68/cWBUtWgjuCF6UgFnPLr3MKjmyWYHtzH
	 AAjQANJEYgJCaGfs/ZB9kORowEtZSSAGr+KBzWOQ926EFarbFXucT9TgarI42muJg8
	 vLD9t1GUF06TI1sE0jDceCD7uSPTry4LLgDRvaPWHn7a566cqK2c+ZrWjxJHcJBqU/
	 M9QbdMdlz+c0L75LzKwVV7qD2sAyhP/d4ibp4x53HCfiNcqp+PnVxl2Dyi9FV+V7Uy
	 uj8L72s1YLod2KI6mGqM+zEDHmhnsg3HilDtWckVugrLFj/Mrm+DvS5bb9TxC0MNzi
	 PFVBvLwZnsG4Q==
X-Pm-Submission-Id: 4k1Fmw1yr6z1DDL0
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:10 +0100
Subject: [PATCH v3 11/12] KVM: selftests: Add nested EPT mode-based execute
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
Message-Id: <20270101-nested-sss-v3-11-ec62e7267cd1@reusswig.codes>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9124; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=vwvNTdDsRgGW/ie/Am1qBAcfENmh9hHq+Wr4wj3UAMc=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAy8eWtuY49xHDSdhrQWyHNzH5t6oFnAP4lZ3
 55XDEmtZ1mJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMvAAKCRBgbnKEZUxr
 giKeD/wPxN3AyuZcxlLpesZlEBW5nlTPeG8PhGB2D/5VU9WBsbgKwsSvBQLAxJ+bhUFusTc9Pux
 q9eLlTCbpCeaUpOq/uuSb9y5787OUUiM+Ba+xJn4nMrikRZIU/0VRRZZbSTFQTSFjLLPeAImv9T
 nVF//fxIIvYLESIPv8NvowArPMqgzPVglqyT8aZeDApy0QG2DDEVudVt3+Lx9GYQmeGEJ23VOTk
 PWo6y05YxVrNp3PTLIayJr1ZLCZspbjredxilxww9bp7oV0CDGtyaucWSHRVZuymiPVpOBLGARk
 Ui8RnXC4NAMvHwKNPKNo543JFh+il+lwlB+75UKO5C90YgNyKegST4V3tQl+ZhgDpA/KYhqJ+mN
 9d5T1etEt3BNY/pn6u6vL1y8vH3OvvmfRyIIWd8cF2EGZdedaX3hK0bBex+hYv+maFrshoIbuqi
 8NZ3vq+rUhYa4CGbz0wrfX8C56AKID7EMVMbvaSFlfdfVgZW4a4z1OKXfLSaeItH/8L3UaFIQ1s
 cR1taatK80JS8+BAM9NBLXg+NFnCLR6VpUM0ivm05nBNRYoDATjvA04U0NpfMlAe2y7RxpXxeca
 v8Qbd8NF2cS1sH/XjvdxNyWnnHxJk7isYlU+HTmFHWS4vRmcnzPRcP7T0m37+4U6+JnfDrilhlv
 CY2UmyZ7ekfgQsA==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

L1 runs L2 with L1 EPT entries that vary the supervisor and user
execute bits, with and without mode-based execute control, and checks
that instruction fetches of L2 from supervisor-mode and user-mode
linear addresses succeed or cause EPT violations with the expected
exit qualification.  The user-mode cases also fail if MBEC is not
enabled in vmcs02.

L2 reads the code page before it fetches from it.  KVM then already has
an SPTE for the page, so the CPU checks the fetch with the MBEC setting
of vmcs02.  A timeout ends the test if the fetch never completes.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/vmx_nested_mbec_test.c       | 233 +++++++++++++++++++++
 2 files changed, 234 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 250a1042e757..05b92a086670 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -148,6 +148,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
+TEST_GEN_PROGS_x86 += x86/vmx_nested_mbec_test
 TEST_GEN_PROGS_x86 += x86/vmx_nested_sss_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c
new file mode 100644
index 000000000000..2a44d8194910
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_mbec_test.c
@@ -0,0 +1,233 @@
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
+ * Without MBEC, bit 2 alone decides and bit 10 is ignored.  L2 reads the
+ * page before the fetch, so that KVM has installed the shadow EPT entry and
+ * the fetch is checked by the CPU with the MBEC setting of vmcs02.  A denied
+ * fetch must reach L1 as an EPT violation for the code page, with the exit
+ * qualification describing the fetch and L1's permissions.
+ */
+#include <signal.h>
+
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
+	READ_ONCE(*(u8 *)CODE_GVA);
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
+static void sigalrm_handler(int sig)
+{
+	TEST_FAIL("L2's instruction fetch did not complete, KVM keeps faulting it in");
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
+	signal(SIGALRM, sigalrm_handler);
+	alarm(10);
+	vcpu_run(vcpu);
+	alarm(0);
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

