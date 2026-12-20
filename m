Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797764651;
	b=zzT0O5W+L9hCq0lmB+Edy/WV/wiUA/PWt7X7HKzGIXiiS3+dtLjcpNz66X1vYrzZ2bov
	 HKeJ/kQdBkrYFbiGfWJnXN6FQwWEUs/WiKU0RZe6ywVAHc5rNHzL9YOQhLIWdn3HEO1yX
	 R818YbwJ4WrBnEzTjbORv1PXRzJiGuyP39TV4Y6IyzCUtwD7x309xpNtGkAIMHnYblhe6
	 sWiXOrPGnlZ+Ju8fPVWPI5I0U+e5/BipC78xOHRc2PubZagS3EM6i8SxjYtp0fjVm7ogR
	 A+KWD8SD1Ub+x/ShpLnvvUBkruvFNVj3eN5ET1aZ6c0x3l0dxiyz85kUq9cDZLj9Jwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R6ozviKhiB2SmgYlDrA2tIG0P6PoqCDe2Og1H9dbIFE=;
	b=sEfrubNzeEKw7XkN0jrbIrvYnxSjt7R1sW0U2M/VvAH9EgXdOIbSKOPU5PJul++SznMh
	 w2bx/rjAyNt8K6e1fuXhneAv3CaWRSItiTHfIC8V5TuYXY0Tsx7qXTfHODZtQ3sZzUgWj
	 xw6p5cxeNzIp7rPGL+QpsU+y8mw7G9oLDh1puMr7j4KzSrm5eoOmqGj4HPizkRMZij1zp
	 U+3d43MThkUuAvmQBRqxmFw8nr6nldMg6LEqn6psykj/xnlM3n9NtujF0GEoBB0exIEsV
	 FlG/pM2e3dYaX6CLsnfFERDSM5p5cFf5BvNmKc/iMpEMUO6PIAnEbvYQ2qH3Hgm/5fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhaUirw6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F468606A686;
	Sun, 20 Dec 2026 11:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhaUirw6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797764651;
	b=Rr4a/5JGDMcYkPKU2OAPChjeznZKvE0h5Y32o+QRssot3MlB+HPm3vDDBULArK/HjxIm
	 obPEGcn9AgfSsDAy4qAeBgfgLA3TJiGqlxI/NRXMKCHa0SzhSsowWDPahjqgZCnvvqq0B
	 gInsUkPZqUN9YY177DHID5GD+A+KCp9B9ye6x9hSZc1DWen2IaIDIMqrvK/BLhDZA2Atx
	 JQRn+l77mWj6GMNeZ+syDD7F+N8qgqSGmhiJ8U6/cNs1RKRGyIhKp/tM3y4YUmm1ml1jq
	 OXR9C0kj7j9qliPIwBJtw3alUv5AylaZyMA/MNN8I6ovuhke5abQZ6MZ7f/9HtPBuqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797764651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R6ozviKhiB2SmgYlDrA2tIG0P6PoqCDe2Og1H9dbIFE=;
	b=OTipdgokkcCeGsFch+xJ+21N6ItwRFCfRl697UuEOBN3uWbQI9yQdSSF8C2zRNdQ8YSz
	 dx/wi4C93nMIpHTPIlKqHIbw0C+/W+uo5TyEn+EYK8HA8/wiGmScGQDsgNx3SR6r7ZYQN
	 +e5qAslfv/fPz6od7a9vcXeeC97b/txTkP4322HUK2vO5FyxXPu7SeOE+U2m5nDceugu2
	 DdAweXecH2aAqEfyS7na8aOtXiaAQCS4ot0YDQ4jMOecx9v5oJh5aKonUXmTDw9xiHGSY
	 ou6ronsAFbOq/K95ROdrGBEai7+hgS31BBKHJmokswhRZtA1tzMwbqQBK1g6qa8cHoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A22241F000D9;
	Sun, 20 Dec 2026 11:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764651;
	bh=R6ozviKhiB2SmgYlDrA2tIG0P6PoqCDe2Og1H9dbIFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AhaUirw67ytNL9F9bt24Abuh7DmyY1Han+bVupB6MvD66dULffjt8YrbxzIMvGnwG
	 rTSIh3Woe9yeZwMmzXnbNTkGOPWa4zy51ZDnOIld2Ozzei3VihnkhxPF6p8uslHndj
	 AnGZpIu6vtqEYEoNQj+kMI3wmgT5OgvroJLn+x/xwY6kd2evSd2hcFV85978ee+8AS
	 llkWadg4vSbG79UKJfeBJYJttffE4zUPHqYiO1dmxMdPwRbqTX96EB9FGE7/X7LKw6
	 fh3C0f59TiFRK5SRi3aB3xU7U52t7+aMQ+7cbdoBBl2346NEZtle1m+CrKlCb1mjCi
	 NV9s+In/JbsmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E39F55C7B;
	Sun, 20 Dec 2026 11:04:10 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Sun, 20 Dec 2026 13:04:09 +0200
Subject: [PATCH 3/3] KVM: selftests: Test emulated MOV from a segment
 register, SLDT and STR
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
Message-Id: <20261220-kvm-emulate-store-sreg-v1-3-60d4c67cf162@ahmedabdelfattah.dev>
References: <20261220-kvm-emulate-store-sreg-v1-0-60d4c67cf162@ahmedabdelfattah.dev>
In-Reply-To: <20261220-kvm-emulate-store-sreg-v1-0-60d4c67cf162@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Nadav Amit <nadav.amit@gmail.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797764648; l=5309;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=ZBUBrWUIvL5tjsW1CiUSU1IhAaaf2b5DDCAHA3nrnR8=;
 b=vojZ3QbZE4tz/iZUXf5Lz5OQ4tgN5uk2gW0EIXTOnidxUrDELQ2i+5DyOVaMRWOi6JSY0gbe1
 QLisJUnmCW+C8ojbG/HqvDHHSSDwo4KAev04OBWnFSDcMcKnDWS3kyT
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Add a test that executes MOV from a segment register, SLDT and STR with
16-, 32- and 64-bit operand size, to memory and to a register, natively
and with forced emulation, and checks that the emulator writes the same
value as the CPU.  Also check that a store to the last two bytes of a page,
with the next page not present, doesn't fault when emulated, as it doesn't
on the CPU.

Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 tools/testing/selftests/kvm/Makefile.kvm          |   1 +
 tools/testing/selftests/kvm/x86/store_sreg_test.c | 119 ++++++++++++++++++++++
 2 files changed, 120 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..71e54af7f95f 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -127,6 +127,7 @@ TEST_GEN_PROGS_x86 += x86/set_sregs_test
 TEST_GEN_PROGS_x86 += x86/smaller_maxphyaddr_emulation_test
 TEST_GEN_PROGS_x86 += x86/smm_test
 TEST_GEN_PROGS_x86 += x86/state_test
+TEST_GEN_PROGS_x86 += x86/store_sreg_test
 TEST_GEN_PROGS_x86 += x86/vmx_preemption_timer_test
 TEST_GEN_PROGS_x86 += x86/svm_vmcall_test
 TEST_GEN_PROGS_x86 += x86/svm_int_ctl_test
diff --git a/tools/testing/selftests/kvm/x86/store_sreg_test.c b/tools/testing/selftests/kvm/x86/store_sreg_test.c
new file mode 100644
index 000000000000..a9ec418e1990
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/store_sreg_test.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Verify that KVM's emulator writes what the CPU writes for MOV from a segment
+ * register, SLDT and STR, with every operand size and with both register and
+ * memory destinations, and that it doesn't access memory beyond the 16-bit
+ * memory operand.
+ */
+#include "test_util.h"
+#include "kvm_util.h"
+#include "processor.h"
+
+/* ModRM 0x00 and 0x08 encode (%rax), 0xc0 and 0xc8 encode %rax/%eax/%ax. */
+#define MOV_ES_MEM	".byte 0x8c, 0x00"
+#define MOV_ES_REG	".byte 0x8c, 0xc0"
+#define SLDT_MEM	".byte 0x0f, 0x00, 0x00"
+#define SLDT_REG	".byte 0x0f, 0x00, 0xc0"
+#define STR_MEM		".byte 0x0f, 0x00, 0x08"
+#define STR_REG		".byte 0x0f, 0x00, 0xc8"
+
+#define OSZ16		".byte 0x66\n\t"
+#define OSZ32		""
+#define OSZ64		".byte 0x48\n\t"
+
+/* A memory destination only ever gets the 16-bit selector. */
+#define guest_test_mem(name, insn)					\
+({									\
+	u64 val = -1ull, ex_val = -1ull;				\
+									\
+	asm volatile(insn :: "a"(&ex_val) : "memory");			\
+	__GUEST_ASSERT(ex_val >> 16 == 0xffffffffffffull,		\
+		       "CPU wrote 0x%lx for %s", ex_val, name);		\
+	asm volatile(KVM_FEP insn :: "a"(&val) : "memory");		\
+	__GUEST_ASSERT(val == ex_val, "Wanted 0x%lx for %s, got 0x%lx",	\
+		       ex_val, name, val);				\
+})
+
+#define guest_test_reg(name, insn)					\
+({									\
+	u64 val = -1ull, ex_val = -1ull;				\
+									\
+	asm volatile(insn : "+a"(ex_val));				\
+	asm volatile(KVM_FEP insn : "+a"(val));				\
+	__GUEST_ASSERT(val == ex_val, "Wanted 0x%lx for %s, got 0x%lx",	\
+		       ex_val, name, val);				\
+})
+
+/*
+ * Store to the last two bytes of a page whose next page isn't present.  The
+ * CPU doesn't fault, so the emulator must not access the next page either.
+ */
+#define guest_test_page_end(name, insn, p)				\
+({									\
+	u16 ex_val;							\
+	u8 vector;							\
+									\
+	WRITE_ONCE(*(p), 0xffff);					\
+	asm volatile(insn :: "a"(p) : "memory");			\
+	ex_val = READ_ONCE(*(p));					\
+									\
+	WRITE_ONCE(*(p), 0xffff);					\
+	vector = kvm_asm_safe_fep(insn, "a"(p));			\
+	barrier();							\
+	__GUEST_ASSERT(!vector, "Wanted no exception for %s, got %u",	\
+		       name, vector);					\
+	__GUEST_ASSERT(READ_ONCE(*(p)) == ex_val,			\
+		       "Wanted 0x%x for %s, got 0x%x",			\
+		       ex_val, name, READ_ONCE(*(p)));			\
+})
+
+#define guest_test(osz, p)						\
+do {									\
+	guest_test_mem(#osz " MOV_ES", osz MOV_ES_MEM);			\
+	guest_test_mem(#osz " SLDT", osz SLDT_MEM);			\
+	guest_test_mem(#osz " STR", osz STR_MEM);			\
+	guest_test_reg(#osz " MOV_ES", osz MOV_ES_REG);			\
+	guest_test_reg(#osz " SLDT", osz SLDT_REG);			\
+	guest_test_reg(#osz " STR", osz STR_REG);			\
+	guest_test_page_end(#osz " MOV_ES", osz MOV_ES_MEM, p);		\
+	guest_test_page_end(#osz " SLDT", osz SLDT_MEM, p);		\
+	guest_test_page_end(#osz " STR", osz STR_MEM, p);		\
+} while (0)
+
+static void guest_code(u16 *page_end)
+{
+	guest_test(OSZ16, page_end);
+	guest_test(OSZ32, page_end);
+	guest_test(OSZ64, page_end);
+	GUEST_DONE();
+}
+
+int main(int argc, char *argv[])
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct ucall uc;
+	gva_t gva;
+
+	TEST_REQUIRE(is_forced_emulation_enabled);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+
+	gva = vm_alloc_pages(vm, 2);
+	*vm_get_pte(vm, gva + PAGE_SIZE) &= ~PTE_PRESENT_MASK(&vm->mmu);
+	vcpu_args_set(vcpu, 1, gva + PAGE_SIZE - 2);
+
+	vcpu_run(vcpu);
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	default:
+		TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+	}
+
+	kvm_vm_free(vm);
+	return 0;
+}

-- 
2.55.0


