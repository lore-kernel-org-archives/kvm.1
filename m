Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623758;
	b=nJ0EArAWVcAyn+cjMhueMRGwUfD02cDv8HWey6J2GLlBhWUmBmrJ6ML2jzeNlrgYHZuH
	 PxS6P+DGFZf4+A5vfeLImtR2ONBKAIZ5kL1BRjGZkXkraWkoYSfSKSFrVgQeoCENNlfug
	 6fYAX3CWqCPCSuYIPDOMK5tKaan05gWkxwCxWmyINyC29Yn1gmMJPwvOKmNZz5lGresxd
	 JbWsCWhbg772ZIRe3EP0VHmUNH2gh+8mmYAjrySHLuV4WD/UXfZbb092gr5yg9u8ben7/
	 4taHGdiTEW6QTTX8M0A0j5ddS8z7eiHZMyiOayDlvj+Hw7Gn5WHwpkKuJCo0PkiAB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623758;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=isjCclbyVLrgPV2SukhN4Oq+io/R63wuyJjZt0Ofo0E=;
	b=P8lB4JnOxytt6Hzlf4gAlh4zGiBgCyRYRd54OhUtxTHNpGiXtXAvR8c9NghzWqdQZaXE
	 R/zCGZyEulVYPE8s8XAHxmx/8Cw4Hs29Vy7OyB48i1Yw2+XHYw4KucSAVKc2m7s5iOYUZ
	 vbPP8wGpyfURP1qrfux/Mt+aA5R7FdzLLdvKpSqNfDUfd+sw+uA3m15LfhGAjiOrJ9bRE
	 gqd7RILhIwNvHZjXRYiQpqU/KrrcFdxcYjkUZUx1xWBBMfDQvywiHgLu4SI0Y1bmkn7ti
	 vwC7903zUaTiBIZbkdzRohaYygP88NmJ6y5e5pUDI0bdGTBL8wlwgo+nMGPcMetNPgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OWIz+8hb;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA54606A337;
	Mon,  7 Dec 2026 06:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA54606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OWIz+8hb
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796623748; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=isjCclbyVLrgPV2SukhN4Oq+io/R63wuyJjZt0Ofo0E=;
	b=OWIz+8hbDXLlP4k80UzNVe0LU7HMfV1Opk1g5j+RCsPA+R3WXbEbkqcfIEoByMKfwGZFpFpjFsXI/m2WbYVYbWMHTC0qc4VQetCP2wFALSPHam7pACFMoTK2KR4z7RMU5ELKvzsqp7vguZ2u9u7+V3qJTG+5UkDQINZnCaAYnUA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R921e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=weichen.chen@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGOCzJr_1796623747;
Received: from localhost.localdomain(mailfrom:weichen.chen@linux.alibaba.com fp:SMTPD_---0XGOCzJr_1796623747 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 14:09:08 +0800
From: Weichen Chen <weichen.chen@linux.alibaba.com>
To: kvm@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Weichen Chen <weichen.chen@linux.alibaba.com>,
	Shuah Khan <shuah@kernel.org>,
	x86@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srutherford@google.com
Subject: [PATCH v3 2/2] KVM: selftests: Cover descriptor table accesses to MMIO
Date: Mon,  7 Dec 2026 14:08:51 +0800
Message-ID: <20261207060851.53832-3-weichen.chen@linux.alibaba.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
References: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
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

Exercise LIDT, SIDT, LGDT, and SGDT on an operand mapped by guest page
tables to a GPA without a memslot, and repeat with the LIDT base split
between RAM and MMIO.

Load aliases of the original tables in opposite canonical halves so
that both the base and limit are checked, including the last two bytes
of a ten-byte store.  Verify MMIO direction, range, and non-overlapping
byte coverage without requiring a specific fragmentation pattern.

In 32-bit compatibility mode, place only the limit field within the DS
limit and verify that LIDT raises #GP(0) at the instruction before
issuing any userspace MMIO, both natively and via forced emulation.

Signed-off-by: Weichen Chen <weichen.chen@linux.alibaba.com>
---
 .../selftests/kvm/set_memory_region_test.c    | 195 ++++++++++++++++++
 1 file changed, 195 insertions(+)

diff --git a/tools/testing/selftests/kvm/set_memory_region_test.c b/tools/testing/selftests/kvm/set_memory_region_test.c
index 048522f986e0..43c93b4ac38b 100644
--- a/tools/testing/selftests/kvm/set_memory_region_test.c
+++ b/tools/testing/selftests/kvm/set_memory_region_test.c
@@ -8,6 +8,7 @@
 #include <stdlib.h>
 #include <string.h>
 #include <sys/ioctl.h>
+#include <unistd.h>
 
 #include <linux/compiler.h>
 
@@ -618,6 +619,195 @@ static void test_mmio_during_vectoring(void)
 
 	kvm_vm_free(vm);
 }
+
+enum mmio_desc_op {
+	MMIO_DESC_LIDT,
+	MMIO_DESC_SIDT,
+	MMIO_DESC_LGDT,
+	MMIO_DESC_SGDT,
+	MMIO_DESC_NR,
+};
+
+#define MMIO_DESC_STRIDE	0x10
+#define MMIO_DESC_PTR(base, op)	((struct desc_ptr *)((base) + (op) * MMIO_DESC_STRIDE))
+#define IDT_ALIAS_GVA		0xffff812345678000ULL
+#define GDT_ALIAS_GVA		0x123456000ULL
+
+static void guest_code_descriptor_table_mmio(gva_t base)
+{
+	set_idt(MMIO_DESC_PTR(base, MMIO_DESC_LIDT));
+	asm volatile("sidt %0" : "=m" (*MMIO_DESC_PTR(base, MMIO_DESC_SIDT)));
+	asm volatile("lgdt %0" :: "m" (*MMIO_DESC_PTR(base, MMIO_DESC_LGDT)));
+	asm volatile("sgdt %0" : "=m" (*MMIO_DESC_PTR(base, MMIO_DESC_SGDT)));
+	GUEST_DONE();
+}
+
+static void test_descriptor_table_mmio(bool cross_page)
+{
+	/* Split the LIDT base field itself, after its first four bytes. */
+	const unsigned int ram_bytes = cross_page ? 2 + 4 : 0;
+	const gva_t base = MEM_REGION_GPA - ram_bytes;
+	const u16 full_coverage = (1U << sizeof(struct desc_ptr)) - 1;
+	struct desc_ptr expected[MMIO_DESC_NR] = {};
+	struct desc_ptr actual[MMIO_DESC_NR] = {};
+	u16 coverage[MMIO_DESC_NR] = {};
+	unsigned int exits = 0;
+	struct kvm_sregs sregs;
+	struct kvm_vcpu *vcpu;
+	struct kvm_run *run;
+	struct kvm_vm *vm;
+	int i;
+
+	pr_info("Testing descriptor table accesses to MMIO%s\n",
+		cross_page ? " with a cross-page LIDT operand" : "");
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code_descriptor_table_mmio);
+	virt_map(vm, MEM_REGION_GPA, MEM_REGION_GPA, 1);
+	vcpu_args_set(vcpu, 1, base);
+	run = vcpu->run;
+
+	vcpu_sregs_get(vcpu, &sregs);
+	/* Give the two 10-byte stores different values in their final two bytes. */
+	expected[MMIO_DESC_LIDT].address = IDT_ALIAS_GVA;
+	expected[MMIO_DESC_LIDT].size = sregs.idt.limit + 0x100;
+	expected[MMIO_DESC_SIDT] = expected[MMIO_DESC_LIDT];
+	expected[MMIO_DESC_LGDT].address = GDT_ALIAS_GVA;
+	expected[MMIO_DESC_LGDT].size = sregs.gdt.limit + 0x100;
+	expected[MMIO_DESC_SGDT] = expected[MMIO_DESC_LGDT];
+	virt_map(vm, expected[MMIO_DESC_LIDT].address,
+		 addr_gva2gpa(vm, sregs.idt.base), 1);
+	virt_map(vm, expected[MMIO_DESC_LGDT].address,
+		 addr_gva2gpa(vm, sregs.gdt.base), 1);
+
+	if (cross_page) {
+		gva_t ram = vm_alloc_page(vm);
+
+		virt_map(vm, MEM_REGION_GPA - vm->page_size,
+			 addr_gva2gpa(vm, ram), 1);
+		memcpy(addr_gva2hva(vm, base), &expected[MMIO_DESC_LIDT], ram_bytes);
+	}
+
+	alarm(10);
+	while (1) {
+		struct ucall uc;
+		unsigned int op, len;
+		u64 offset, cmd;
+		u16 mask;
+
+		vcpu_run(vcpu);
+		if (run->exit_reason == KVM_EXIT_IO) {
+			cmd = get_ucall(vcpu, &uc);
+			if (cmd == UCALL_ABORT)
+				REPORT_GUEST_ASSERT(uc);
+			TEST_ASSERT(cmd == UCALL_DONE, "Unexpected ucall = %llu",
+				    (unsigned long long)cmd);
+			break;
+		}
+
+		TEST_ASSERT(run->exit_reason == KVM_EXIT_MMIO,
+			    "Unexpected exit reason = %u", run->exit_reason);
+		TEST_ASSERT(++exits <= 64, "Excessive MMIO exits");
+		len = run->mmio.len;
+		TEST_ASSERT(len && len <= 8, "Unexpected MMIO length = %u", len);
+		TEST_ASSERT(run->mmio.phys_addr >= MEM_REGION_GPA &&
+			    run->mmio.phys_addr < base + MMIO_DESC_NR * MMIO_DESC_STRIDE,
+			    "Unexpected MMIO GPA = 0x%llx", run->mmio.phys_addr);
+
+		offset = run->mmio.phys_addr - base;
+		op = offset / MMIO_DESC_STRIDE;
+		offset %= MMIO_DESC_STRIDE;
+		TEST_ASSERT(offset + len <= sizeof(struct desc_ptr),
+			    "Out-of-bounds MMIO at op %u offset %llu len %u",
+			    op, (unsigned long long)offset, len);
+		TEST_ASSERT(run->mmio.is_write == (op & 1),
+			    "Unexpected MMIO direction for op %u", op);
+
+		mask = ((1U << len) - 1) << offset;
+		TEST_ASSERT(!(coverage[op] & mask),
+			    "Overlapping MMIO fragment for op %u at offset %llu",
+			    op, (unsigned long long)offset);
+		coverage[op] |= mask;
+		if (run->mmio.is_write)
+			memcpy((u8 *)&actual[op] + offset, run->mmio.data, len);
+		else
+			memcpy(run->mmio.data, (u8 *)&expected[op] + offset, len);
+	}
+	alarm(0);
+
+	for (i = 0; i < MMIO_DESC_NR; i++) {
+		u16 expected_coverage = full_coverage;
+
+		if (i == MMIO_DESC_LIDT)
+			expected_coverage &= ~((1U << ram_bytes) - 1);
+		TEST_ASSERT(coverage[i] == expected_coverage,
+			    "MMIO coverage for op %d = 0x%x, expected 0x%x",
+			    i, coverage[i], expected_coverage);
+		if (i & 1)
+			TEST_ASSERT(!memcmp(&actual[i], &expected[i], sizeof(expected[i])),
+				    "Descriptor data mismatch for op %d", i);
+	}
+
+	vcpu_sregs_get(vcpu, &sregs);
+	TEST_ASSERT(sregs.idt.base == expected[MMIO_DESC_LIDT].address &&
+		    sregs.idt.limit == expected[MMIO_DESC_LIDT].size,
+		    "IDTR does not match the LIDT operand");
+	TEST_ASSERT(sregs.gdt.base == expected[MMIO_DESC_LGDT].address &&
+		    sregs.gdt.limit == expected[MMIO_DESC_LGDT].size,
+		    "GDTR does not match the LGDT operand");
+
+	kvm_vm_free(vm);
+}
+
+static __naked void guest_lidt32(bool fep)
+{
+	/* EDI selects FEP, EAX carries the expected fault IP into the handler. */
+	asm(".code32\n\t"
+	    "mov $1f, %eax\n\t"
+	    "test %edi, %edi\n\t"
+	    "jz 1f\n\t"
+	    KVM_FEP
+	    "1: lidtl 0\n\t"
+	    "ud2\n\t"
+	    ".code64");
+}
+
+static void guest_lidt32_gp_handler(struct ex_regs *regs)
+{
+	GUEST_ASSERT_EQ(regs->rip, regs->rax);
+	GUEST_ASSERT_EQ(regs->error_code, 0);
+	GUEST_DONE();
+}
+
+static void test_descriptor_table_limit(bool fep)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_sregs sregs;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	u64 cmd;
+
+	pr_info("Testing LIDT segment limit%s\n", fep ? " with forced emulation" : "");
+	vm = vm_create_with_one_vcpu(&vcpu, guest_lidt32);
+	vcpu_args_set(vcpu, 1, (u64)fep);
+	vm_install_exception_handler(vm, GP_VECTOR, guest_lidt32_gp_handler);
+	virt_map(vm, MEM_REGION_GPA, MEM_REGION_GPA, 1);
+	vcpu_sregs_get(vcpu, &sregs);
+	sregs.cs.l = 0;
+	sregs.cs.db = 1;
+	/* Only the first two bytes of the six-byte operand fit in DS. */
+	sregs.ds.base = MEM_REGION_GPA;
+	sregs.ds.g = 0;
+	sregs.ds.limit = 1;
+	vcpu_sregs_set(vcpu, &sregs);
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, UCALL_DONE);
+	kvm_vm_free(vm);
+}
 #endif
 
 int main(int argc, char *argv[])
@@ -634,6 +824,11 @@ int main(int argc, char *argv[])
 	 */
 	test_zero_memory_regions();
 	test_mmio_during_vectoring();
+	test_descriptor_table_mmio(false);
+	test_descriptor_table_mmio(true);
+	test_descriptor_table_limit(false);
+	if (is_forced_emulation_enabled)
+		test_descriptor_table_limit(true);
 #endif
 
 	test_invalid_memory_region_flags();
-- 
2.53.0

