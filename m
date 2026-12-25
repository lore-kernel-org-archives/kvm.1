Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192087;
	b=BbgudrfJqRAFWhakJ3dv1zr0KDtzNL8Qo7ufqRUjb+DqsSVpJz/BA5gU348TTD9AJwO9
	 wz7X0HXwW0RBy1a6GjfAbT06XXH3Sacp/3StdfyN6CBvlprYM3xR3X/gA3tF0Cx9Qz/Ui
	 XOjStA9SZx+f82l9nwLXaKF4SxmoBckEfMPEwZfQSM5P+FhEdfXlrMhPMN6LaZonkD09j
	 i/ZcNWeDqSdg8+Lau6t1DJMUizku3xs77q+AkS52pwkRwXS9A615hlMGXoFn1lMCZtjAH
	 uJVmxo1ZeS80cnQdhL6zho8MqfumAWLYGieDhsrMFmWkS4JHrFiEX1+g8aJA462fkPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192087;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=J4xNQbl8cvLBWy8821tWHFhl542dPk91zJYRy268GRo=;
	b=JU5alJA0Vyi6ElMF7iCi2YXHfU02xOINHPbs+JOtK5l3HbnWuesWC3Nj5+zGoD6t7nj5
	 fLfaK50nVeKUgmBGZ4GrXo0/oaLfCb5xcFwsoXZIF14l22X/QJMZOgXcoPwwUFW7/1m98
	 KcLth1d2/YBG7tSGL6UuP11HEhp/9Z1K2s0vRyejWNT3FfLKpkBpo/K9jH+Me/vagrmK0
	 aR4S7sDUuX1I6CiOKZkUKOkgUz9Lgn6N1m7HUVgeU0elaVE19nrGgDG7nUqUhxr99hp9j
	 QSORPsuSw4uo2fG1KTKPmXWv1kRP42Hglf3Qf9n+uciXCUyfIq2vaIyLhby12SpyVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=am4JcJFC;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3154606A321;
	Fri, 25 Dec 2026 09:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3154606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=am4JcJFC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=J4xNQbl8cvLBWy8821tWHFhl542dPk91zJYRy268GRo=; b=am4JcJFCFXKCFrJW914ZGjwsPk
	oVfEPkLKSEzP2QcaibtSS45ejvido7hjcCQCgPEeeN5bq5NA+N3Bw26YgIqujlObI5Nx1l9HjqCvy
	VUY7eaxPdjq7G7O5E0bvhjUnyp2+BoNFd8xJea/UV3fsnvMQNOGBQvdG5rEqBqJBVm1X/VkwQv2Oo
	AhksvrqbJLxNimPu/1zExOzjNCsYMrikMzAgsLkUOJKkYLWe+/NWDrZ7IQUYNA7u+Q8rGjyKvELz2
	5NCBUAXXYanime8UEbMIsPWXmIpUnhZY7n6jh7VjGQfIN47ya4A/J/QxaK+Uub9l7I7TBvOmg+onc
	1dl7jUYg==;
Received: from mailer.gwdg.de ([134.76.10.26]:60871)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u8-009ass-0o;
	Fri, 25 Dec 2026 10:48:04 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u8-00000000MMW-0qH0;
	Fri, 25 Dec 2026 10:48:04 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 10:48:03 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 3/3] KVM: selftests: Test nested PML when KVM emulates L2's write
Date: Fri, 25 Dec 2026 10:47:51 +0100
Message-ID: <20261225094751.4022948-4-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-FMZ-05.um.gwdg.de (10.108.142.64) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Verify that L1 gets a PML-full exit if its PML buffer is full and L2 writes
to a page that isn't dirty yet, and that the write is logged once L1 has
emptied the buffer.  Do so with a MOV as a baseline, with an INS that L1
doesn't intercept, and with a locked instruction on emulated MMIO, for
which KVM translates the address twice.

Also have KVM_TRANSLATE run into the full buffer.  There's no access by L2
behind it, so L1 must not hear about it, neither right away nor instead of
the next EPT Violation.
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/vmx_nested_pml_test.c   | 187 ++++++++++++++++++
 2 files changed, 188 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/vmx_nested_pml_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc438..74cbdf4e3f11f 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -148,6 +148,7 @@ TEST_GEN_PROGS_x86 += x86/vmx_exception_with_invalid_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_msrs_test
 TEST_GEN_PROGS_x86 += x86/vmx_invalid_nested_guest_state
 TEST_GEN_PROGS_x86 += x86/vmx_nested_la57_state_test
+TEST_GEN_PROGS_x86 += x86/vmx_nested_pml_test
 TEST_GEN_PROGS_x86 += x86/apic_bus_clock_test
 TEST_GEN_PROGS_x86 += x86/apic_id_routing_test
 TEST_GEN_PROGS_x86 += x86/xapic_ipi_test
diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_pml_test.c b/tools/testing/selftests/kvm/x86/vmx_nested_pml_test.c
new file mode 100644
index 0000000000000..ceee6376c39be
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/vmx_nested_pml_test.c
@@ -0,0 +1,187 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Test nested Page Modification Logging when it's KVM that walks L1's EPT on
+ * behalf of L2, e.g. to emulate an instruction, and not only the CPU.
+ */
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "vmx.h"
+
+#define TEST_PORT		0x80
+#define TEST_SLOT		1
+
+#define TEST_RAM		0xc0000000ul
+#define TEST_MMIO		0xc0001000ul
+#define TEST_UNMAPPED		0xc0002000ul
+
+#define PML_NR_ENTRIES		512
+#define PML_INDEX_FULL		0xffff
+
+enum test_type {
+	TEST_MOV,
+	TEST_INS,
+	TEST_CMPXCHG_MMIO,
+	TEST_TRANSLATE,
+};
+
+static enum test_type test_type;
+static u64 pml[PML_NR_ENTRIES] __aligned(PAGE_SIZE);
+static gpa_t pml_gpa;
+
+static void l2_guest_code(void)
+{
+	u64 old = 0;
+
+	/*
+	 * Access both pages up front, so that the only thing left to log is
+	 * the write below.
+	 */
+	READ_ONCE(*(u64 *)TEST_RAM);
+	READ_ONCE(*(u64 *)TEST_MMIO);
+	vmcall();
+
+	switch (test_type) {
+	case TEST_MOV:
+		WRITE_ONCE(*(u8 *)TEST_RAM, 1);
+		break;
+	case TEST_INS:
+		asm volatile("insb" :: "D"(TEST_RAM), "d"(TEST_PORT) : "memory");
+		break;
+	case TEST_CMPXCHG_MMIO:
+		asm volatile("lock cmpxchgq %1, %2"
+			     : "+a"(old)
+			     : "r"(1ul), "m"(*(u64 *)TEST_MMIO)
+			     : "memory", "cc");
+		break;
+	case TEST_TRANSLATE:
+		/* Exit to userspace, which translates TEST_RAM. */
+		asm volatile("inb %%dx, %%al" : "+a"(old) : "d"(TEST_PORT));
+		READ_ONCE(*(u64 *)TEST_UNMAPPED);
+		break;
+	}
+	vmcall();
+}
+
+static void l1_guest_code(struct vmx_pages *vmx)
+{
+	prepare_for_vmx_operation(vmx);
+	load_vmcs(vmx);
+	prepare_vmcs(vmx, l2_guest_code);
+
+	vmwrite(SECONDARY_VM_EXEC_CONTROL,
+		vmread(SECONDARY_VM_EXEC_CONTROL) | SECONDARY_EXEC_ENABLE_PML);
+	vmwrite(PML_ADDRESS, pml_gpa);
+	vmwrite(GUEST_PML_INDEX, PML_NR_ENTRIES - 1);
+
+	vmlaunch();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_VMCALL);
+	vmwrite(GUEST_RIP, vmread(GUEST_RIP) + vmread(VM_EXIT_INSTRUCTION_LEN));
+
+	/* Let L2 run into a full log. */
+	vmwrite(GUEST_PML_INDEX, PML_INDEX_FULL);
+	vmresume();
+
+	if (test_type == TEST_TRANSLATE) {
+		GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_EPT_VIOLATION);
+		GUEST_ASSERT_EQ(vmread(GUEST_PHYSICAL_ADDRESS), TEST_UNMAPPED);
+		GUEST_DONE();
+	}
+
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_PML_FULL);
+	GUEST_ASSERT_EQ(vmread(EXIT_QUALIFICATION), 0);
+	GUEST_ASSERT_EQ(vmread(GUEST_PML_INDEX), PML_INDEX_FULL);
+
+	/* Empty the log, the write has to go through and be logged. */
+	vmwrite(GUEST_PML_INDEX, PML_NR_ENTRIES - 1);
+	vmresume();
+	GUEST_ASSERT_EQ(vmread(VM_EXIT_REASON), EXIT_REASON_VMCALL);
+	GUEST_ASSERT_EQ(vmread(GUEST_PML_INDEX), PML_NR_ENTRIES - 2);
+	GUEST_ASSERT_EQ(READ_ONCE(pml[PML_NR_ENTRIES - 1]),
+			test_type == TEST_CMPXCHG_MMIO ? TEST_MMIO : TEST_RAM);
+	GUEST_DONE();
+}
+
+/*
+ * Have KVM walk L2's page tables with the page table that maps TEST_RAM marked
+ * clean in L1's EPT.  The walk has to log the page table, which fails as the
+ * log is full, but there's no access by L2 that L1 should be told about.
+ */
+static void translate_with_full_log(struct kvm_vcpu *vcpu)
+{
+	struct kvm_translation tr = { .linear_address = TEST_RAM };
+	struct kvm_vm *vm = vcpu->vm;
+	gpa_t pt_gpa;
+
+	pt_gpa = addr_hva2gpa(vm, vm_get_pte(vm, TEST_RAM)) & PAGE_MASK;
+	*tdp_get_pte(vm, pt_gpa) &= ~PTE_DIRTY_MASK(&vm->stage2_mmu);
+
+	vcpu_ioctl(vcpu, KVM_TRANSLATE, &tr);
+	TEST_ASSERT(!tr.valid, "Translation succeeded despite the full log");
+}
+
+static void run_test(enum test_type type)
+{
+	gva_t vmx_pages_gva;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vm_enable_tdp(vm);
+	vcpu_alloc_vmx(vm, &vmx_pages_gva);
+	vcpu_args_set(vcpu, 1, vmx_pages_gva);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_RAM, TEST_SLOT, 1, 0);
+	virt_map(vm, TEST_RAM, TEST_RAM, 3);
+
+	tdp_identity_map_default_memslots(vm);
+	tdp_map(vm, TEST_RAM, TEST_RAM, PAGE_SIZE);
+	tdp_map(vm, TEST_MMIO, TEST_MMIO, PAGE_SIZE);
+
+	pml_gpa = addr_gva2gpa(vm, (gva_t)pml);
+	test_type = type;
+	sync_global_to_guest(vm, pml_gpa);
+	sync_global_to_guest(vm, test_type);
+
+	for (;;) {
+		vcpu_run(vcpu);
+
+		/* The value doesn't matter, L2 only needs to get past the access. */
+		if (vcpu->run->exit_reason == KVM_EXIT_MMIO)
+			continue;
+
+		if (vcpu->run->exit_reason == KVM_EXIT_IO &&
+		    vcpu->run->io.port == TEST_PORT) {
+			if (type == TEST_TRANSLATE)
+				translate_with_full_log(vcpu);
+			continue;
+		}
+
+		switch (get_ucall(vcpu, &uc)) {
+		case UCALL_DONE:
+			kvm_vm_free(vm);
+			return;
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+		default:
+			TEST_FAIL("Unexpected exit: %s",
+				  exit_reason_str(vcpu->run->exit_reason));
+		}
+	}
+}
+
+int main(int argc, char *argv[])
+{
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_cpu_has_ept());
+	TEST_REQUIRE(kvm_get_feature_msr(MSR_IA32_VMX_PROCBASED_CTLS2) >> 32 &
+		     SECONDARY_EXEC_ENABLE_PML);
+
+	run_test(TEST_MOV);
+	run_test(TEST_INS);
+	run_test(TEST_CMPXCHG_MMIO);
+	run_test(TEST_TRANSLATE);
+
+	return 0;
+}
-- 
2.34.1

