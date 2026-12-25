Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191732;
	b=npGcymnWpFqsv4JJQdbYH6QY4vWBC/0bD2co0zlJ8+8kkOX2DzLeJ9yqQfFNUhRvxgJu
	 Meu8vlcmxV2Unni72f5fQYihdEYp09qkIUr5tomfL2wHi1BCbs/5nRwQZwnwe3tTHssj6
	 dfSc/l0KSkWkVnhX4xNEzIzU/hrITOIG86HH9MllCHPmw93gYD9P4wXLIiPFC8F4LTxR7
	 INiMExtSOBrH4MaFGtcj+XRVoQ4s5Ro+pvV20rWo4pXhUwwj8j0fpaO1ZUigTlf08f3jl
	 flSsUO3inE+vowep/uTEL91FrapVXcz7Yz1U1iyeKI0DVoVORyA74A/5V24b+zh7GEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191732;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=UeeEaYF9UEFiJvCyJy59G0AIW+auN6Zxl2+2NM7KkMk=;
	b=puiWMBqTjphPddFXIBvJoLa+tP4WRo8qRyUV91vYJKm/RQAL+f2MzWxC8wWK9/NF2fyP
	 xIGqpth2M4z228xMipq0vYYKVT+QMg231vJ0mHftOcU1IjnJRDNgD13LzzeUV9+MBcJTm
	 /Uf9oQQtcuD5InYkFCiQXd7v+bApkVuDEUHTGouqbNkPMWOKZQW54woajRARHz1ZPJCoY
	 gtJLONGjH44KHHFbwT2s+4Z13EDb/s7jt3sPAP8/hK9sFQBOpLmloLz1Aij7LRdu3j4zp
	 Lz97+UhK4tvzzuVIQpUGEGo/suD7wo42+ub92AvtZDSMq+J/26KX6i1Z4F5IMVvCEmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=qznUWvVq;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A0C606A329;
	Fri, 25 Dec 2026 09:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A0C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=qznUWvVq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=UeeEaYF9UEFiJvCyJy59G0AIW+auN6Zxl2+2NM7KkMk=; b=qznUWvVqB1sD/AGLWxm9lril/F
	hwJSkcA0Z0yo2rd9DHO8axXlZ/OaB8v/J+3U7Mv/4XhuRjm/187fAYVAozM6WFEN8DOAjNT+hJYc0
	Sd4U+NI7iiZg7Bga5fuSZWkOzqBvMQhWwQRtGQhACXcIYBLmHHAvU+ubEnvmmA5oUkPk3gEkJmWnY
	gjGmAhcHzb5+HHjkJAwbYMC526s/5rl/TgOuO9EAf5baevzCCEMreAq32baxP2QjJuATdgQFcqlnQ
	Jx9cddaXewMNc6ZVWkMVmbnM0ZRG4xOCWJs6ryuhGfGZ32ptbHYRWU/SgRI7QBtI8F08PymdxSsgC
	J473yeLg==;
Received: from mailer.gwdg.de ([134.76.10.26]:32817)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1oQ-009aqT-00;
	Fri, 25 Dec 2026 10:42:10 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1oP-00000000Laz-41CY;
	Fri, 25 Dec 2026 10:42:09 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 10:42:09 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Test dirty logging of A/D updates in L2's page tables
Date: Fri, 25 Dec 2026 10:41:55 +0100
Message-ID: <20261225094208.4018486-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
References: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-SUB-06.um.gwdg.de (10.108.142.71) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Verify that a page table of L2 shows up in L1's dirty log if KVM sets an
accessed or dirty bit in it.  Use OUTS and INS, for which the CPU exits
before it accesses memory, so that it's KVM that walks L2's page tables
first.  Put the page table at different addresses in L1 and L2 to detect if
KVM mixes them up.
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/nested_pt_dirty_log_test.c        | 126 ++++++++++++++++++
 2 files changed, 127 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc438..dcbd0450c6e8e 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -109,6 +109,7 @@ TEST_GEN_PROGS_x86 += x86/nested_dirty_log_test
 TEST_GEN_PROGS_x86 += x86/nested_emulation_test
 TEST_GEN_PROGS_x86 += x86/nested_exceptions_test
 TEST_GEN_PROGS_x86 += x86/nested_invalid_cr3_test
+TEST_GEN_PROGS_x86 += x86/nested_pt_dirty_log_test
 TEST_GEN_PROGS_x86 += x86/nested_set_state_test
 TEST_GEN_PROGS_x86 += x86/nested_tdp_fault_test
 TEST_GEN_PROGS_x86 += x86/nested_tsc_adjust_test
diff --git a/tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c b/tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c
new file mode 100644
index 0000000000000..065bd79d6c1d5
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Test that L1's page is logged as dirty if KVM sets accessed and dirty bits in
+ * L2's page tables, which it does when it emulates an instruction for L2.
+ *
+ * The page table that maps the test page is at a different address in L2 than
+ * in L1, i.e. it matters which of the two KVM logs.
+ */
+#include <linux/bitmap.h>
+
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "svm_util.h"
+#include "vmx.h"
+
+#define TEST_IO_PORT		0x80
+
+/* Memslot for the page table, and an unused page for a false positive. */
+#define TEST_SLOT		1
+#define TEST_SLOT_PAGES		2
+#define TEST_SLOT_GPA		0xc0000000ul
+
+/* A region of its own, so that nothing else uses the page table. */
+#define TEST_GVA		0xd0000000ul
+
+static void l2_guest_code(void)
+{
+	/* The CPU exits before it accesses the memory operands. */
+	asm volatile("outsb" : : "S"(TEST_GVA), "d"(TEST_IO_PORT) : "memory");
+	asm volatile("insb" : : "D"(TEST_GVA), "d"(TEST_IO_PORT) : "memory");
+	GUEST_DONE();
+}
+
+static void l1_guest_code(void *data)
+{
+	if (this_cpu_has(X86_FEATURE_VMX)) {
+		struct vmx_pages *vmx = data;
+
+		prepare_for_vmx_operation(vmx);
+		load_vmcs(vmx);
+		prepare_vmcs(vmx, l2_guest_code);
+		vmlaunch();
+	} else {
+		struct svm_test_data *svm = data;
+
+		generic_svm_setup(svm, l2_guest_code);
+		run_guest(svm->vmcb, svm->vmcb_gpa);
+	}
+
+	GUEST_FAIL("Unexpected exit from L2");
+}
+
+static bool is_logged(struct kvm_vm *vm, int page)
+{
+	unsigned long bmap = 0;
+
+	kvm_vm_get_dirty_log(vm, TEST_SLOT, &bmap);
+	return test_bit(page, &bmap);
+}
+
+static void run_to_io(struct kvm_vcpu *vcpu)
+{
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	TEST_ASSERT(vcpu->run->io.port == TEST_IO_PORT,
+		    "Unexpected I/O port 0x%x", vcpu->run->io.port);
+}
+
+int main(int argc, char *argv[])
+{
+	struct kvm_vcpu *vcpu;
+	gva_t nested_gva;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	gpa_t pt_gpa;
+	u64 *pte;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_SVM) || kvm_cpu_has(X86_FEATURE_VMX));
+	TEST_REQUIRE(kvm_cpu_has_tdp());
+
+	vm = vm_create_with_one_vcpu(&vcpu, l1_guest_code);
+	vm_enable_tdp(vm);
+
+	if (kvm_cpu_has(X86_FEATURE_VMX))
+		vcpu_alloc_vmx(vm, &nested_gva);
+	else
+		vcpu_alloc_svm(vm, &nested_gva);
+	vcpu_args_set(vcpu, 1, nested_gva);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_SLOT_GPA,
+				    TEST_SLOT, TEST_SLOT_PAGES, KVM_MEM_LOG_DIRTY_PAGES);
+
+	virt_map(vm, TEST_GVA, vm_phy_page_alloc(vm, 0), 1);
+	pt_gpa = addr_hva2gpa(vm, vm_get_pte(vm, TEST_GVA));
+	pt_gpa &= PAGE_MASK;
+
+	/* Have L2 use a copy of the page table, at the same address. */
+	memcpy(addr_gpa2hva(vm, TEST_SLOT_GPA), addr_gpa2hva(vm, pt_gpa), PAGE_SIZE);
+	pte = addr_gpa2hva(vm, TEST_SLOT_GPA) +
+	      ((void *)vm_get_pte(vm, TEST_GVA) - addr_gpa2hva(vm, pt_gpa));
+
+	tdp_identity_map_default_memslots(vm);
+	*tdp_get_pte(vm, pt_gpa) &= ~PHYSICAL_PAGE_MASK;
+	*tdp_get_pte(vm, pt_gpa) |= TEST_SLOT_GPA;
+
+	TEST_ASSERT(!is_accessed_pte(&vm->mmu, pte) && !is_dirty_pte(&vm->mmu, pte),
+		    "Accessed and dirty bits should be clear, PTE = 0x%lx", *pte);
+	is_logged(vm, 0);
+
+	/* OUTS has been emulated, i.e. KVM read the test page. */
+	run_to_io(vcpu);
+	TEST_ASSERT(is_accessed_pte(&vm->mmu, pte), "Accessed bit not set");
+	TEST_ASSERT(is_logged(vm, 0), "Page table not logged after setting the accessed bit");
+
+	/* INS is completed, i.e. KVM writes the test page, after the exit. */
+	run_to_io(vcpu);
+	vcpu_run(vcpu);
+	TEST_ASSERT(get_ucall(vcpu, &uc) == UCALL_DONE, "Unexpected ucall: %lu", uc.cmd);
+	TEST_ASSERT(is_dirty_pte(&vm->mmu, pte), "Dirty bit not set");
+	TEST_ASSERT(is_logged(vm, 0), "Page table not logged after setting the dirty bit");
+	TEST_ASSERT(!is_logged(vm, 1), "Unused page logged");
+
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.34.1

