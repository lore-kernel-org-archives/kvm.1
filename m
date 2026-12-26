Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265089;
	b=U8Ii7Els0bMWCdwUC3Y0uKzHOBrpPk1DjkWis7LBdl6hANpzRiHzxQBFWQ63OQ/hwNzX
	 hy1zfKzk8LiXmQvbS2v059yysqPxfaWcC4t2/6OqAh+C/NVYvVl0Lexn4KW3VHQwAcIWq
	 jW3l/SOyL00fkGNtrt0WcibCZozVoVja10638o6qFtkXAtPNaa9FE3ExWUVEYpn6ifN7B
	 QsiJkB9rxCFoVJ9neE3Nj8Qr78l0W9CnFeqzNj50PeczByYAQGhlBTzJM0EQFQO4OGZzM
	 NOzL4sdg3ki1QwNzSYapmLOezbf8tb4QjhqfcYPxQjMmuq8qKM3p1I7GIoYi0ItrXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
	b=dFRevJW5TL6rcVx7P1PZPrAd19VHwJztbQKhGaF5dqrNXsu6pnJYRhquezeywexlrViO
	 9nOQfCyR8Pp4SI/S2Vb+RPdPW5Lh1K7xwTjBEA1K4jU3h/4s1tt+yuuRdvdkupyzY4wd2
	 BnfjTl0Ki2UwHEncxuyUXDsG0P1Xk5We4FljA5+4PSJtxYR/4KhUKNOCVmCuaaHTbkAFs
	 /30uxczQS1M86trEqo29LSY2ZvK+UqsUqifgP93GBAv2FLOg0mbFdctdIyjHhoKSmfesq
	 +kAQxbGlrSJGWqbS5jo0QaQBHIF4ctxbrVwKxhfpTzXejGZ640XbDboakEOZuAf/4rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRopPr4D;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D4B606A320
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 06:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D4B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRopPr4D
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1514499a12.3
        for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 22:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265088; x=1798869888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
        b=mRopPr4D0OxNgR2yb9ak6JaftgWb+PTrpCSoVmPj7EkiBo547Rej02OY/joDHDb0YT
         QFSso5lskbBa1q3t/3Zb5JYEP/TX12nNAzZjfqK5FP0L5QkCLNdM1j1h0eg8zEFf0oCb
         d2dBYxClY2DecLzdNTsLVgxZa0EjNOz7Lh0Wdy4ucw6FHHzo6DK72uaa1svObA30SwDf
         UrAC6Af301DVndqCXJ6IFnn6RugsxYFTLQKKOYP0AYw/WyDvLyC95riPQ86XhU+hf38o
         iQbiDRgVI9MyUfHbgWP49MTnJUalsavdWoylaW4Z0S0/7oNzQuLKYx5QpYd71FDKqqAc
         sZHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265088; x=1798869888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
        b=vRSRur6rrzmTrEUXpjRkxTO8YR8GM27/n8QSbL9u7zKPlv4nE1TwW9Uh/JLOaO9o64
         YDTWb1CFuYd7MIMV7xvJmdmTLde+DWpwcNUMNSU/hHJdkz69mOyCTZsHTHcpMeekpTTb
         IM6/HL10Ifr2Cu/AjEmczALyocLW7/UOYKj49tkdm8nxQc2sy/1XLAVUN3D91HSTa7Kf
         cIiGXJp3AHXupD3KmZVVvpObn1sitgCgaF+GN7u5rgMDZtAJwWzTtYZRy5lVJ51jx0Iq
         hSYW+d6YemjldbbpayhKwD2EuSxroDIUdzXlZAbQl7zX+ZilMqDAERR+9u8aCBpifuob
         RcQA==
X-Forwarded-Encrypted: i=1; AL+hErFKJl+S34g1+K4Tg6LoWb0v7HdzdwMbbsaURf1A78rzsEH3jlrW1CpRsYrjIIcM4660dtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEovMM+/8c40O0Q/vMdfUcRWi8zdIJyGISEL39DmWFqLV6ThzV
	5l1fsEC78lH6B2cE+82Rb2FwdoZswP11F3QU6ouc0X3OxBYFqt4f/pb6
X-Gm-Gg: AZFdTZeEB2Ay9qJoLgmM64OyJ43yP6joUo2XhNY5VEkecdozaNlaN7n+P6ADencqoI6
	RrixlIOUWafCyB0y5qY0NhLtelNRtGccIiprK5wo6ShNtxumvZGLD+KNorKnL98UD2K4m6i0kmX
	yf25wOx0oIEyKUjpIxjj7A5Lr/4XHunZj03R4JnicJN8BSrvk5rNzNOD4Aem2GONS6yZazdqF9M
	Bxblv/suJYHeY3mIiuv+kQTDEGzPBxEoNBWlNaMwuJH97qCrOhL8fzOfIlNj1CjFSUL1FVWPZcG
	gMMdMNQPyqU+NkbqMxOfPxKta6Pv3/Wg8qoBzLTKUPUkeLhDuvxHFVtBSUuBVHaYEN+H/OhnXhg
	lc2jH+Mylmjv/KLh055LE7IhnapxxWxjIn+k0WoEhpukl4GJJ5UX/X8OHDBi8fPWRLcXx/pfbDu
	joz6AJWtKtbbwWUuNTQhq/rls/Q0lQc85x435vlvQba5n6pv7mbJRJZTxScY+LZloDT3o0uDx04
	+BRRRMtDCuzwIMq+sBOsXTp89MaVGPTU4/ax7yis+wbcFH+D3sL8/vaEVWf4+T8kjuGZZxxK2lA
	f3k7iPj241Y2PTsT4z7M6dcdWBd+M8sulz4YK2QFItAxRtU8kproKcn6ZcIaRhFgz6/a67cirJ1
	N0NBjZJLc
X-Received: by 2002:a17:902:f651:b0:2f5:a149:efed with SMTP id d9443c01a7336-2f772300d4bmr107426715ad.55.1798265088318;
        Fri, 25 Dec 2026 22:04:48 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm109174725ad.34.2026.12.25.22.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:04:48 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Sean Christopherson <seanjc@google.com>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: selftests: Add a RISC-V read-only memslot test
Date: Sat, 26 Dec 2026 14:04:38 +0800
Message-Id: <20261226060438.1148541-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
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

RISC-V KVM supports KVM_CAP_READONLY_MEM, but its selftests do not
exercise guest accesses to a read-only memslot.

Add a test that reads and executes code from a read-only memslot, then
checks that a guest store exits to userspace as MMIO with the expected
address, direction, access size, and data. Resume the guest without
emulating the write and check that both guest and host observe the
original backing value.

Keep the host backing and the guest VS-stage mapping writable to
exercise the G-stage permissions enforced by the read-only memslot.

OpenAI ChatGPT drafted the test and changelog. OpenAI Codex reviewed
the test and verified it with an RV64 cross-build and KVM runtime
tests inside RV64 Linux booted by QEMU TCG.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |  1 +
 .../kvm/riscv/readonly_memslot_test.c         | 86 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/readonly_memslot_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 6e70ee45854e..927a83a75d09 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -249,6 +249,7 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
+TEST_GEN_PROGS_riscv += riscv/readonly_memslot_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
 TEST_GEN_PROGS_riscv += coalesced_io_test
diff --git a/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c b/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c
new file mode 100644
index 000000000000..0f73008b83f5
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "kvm_util.h"
+#include "ucall_common.h"
+
+#define TEST_GPA	0xc0000000UL
+#define TEST_SLOT	10
+#define CODE_OFFSET	8
+#define INITIAL_VALUE	0x12345678U
+#define STORE_VALUE	0x87654321U
+#define CODE_RESULT	42
+
+static void guest_code(gva_t gva)
+{
+	u32 *data = (u32 *)gva;
+	int (*func)(void);
+
+	func = (void *)(gva + CODE_OFFSET);
+
+	GUEST_ASSERT_EQ(READ_ONCE(*data), INITIAL_VALUE);
+	asm volatile("fence.i" ::: "memory");
+	GUEST_ASSERT_EQ(func(), CODE_RESULT);
+
+	/*
+	 * The VS-stage mapping permits writes. KVM must exit to userspace
+	 * for this store because the G-stage memslot is read-only.
+	 */
+	WRITE_ONCE(*data, STORE_VALUE);
+
+	/* Userspace completes the MMIO without modifying the backing memory. */
+	GUEST_ASSERT_EQ(READ_ONCE(*data), INITIAL_VALUE);
+	GUEST_DONE();
+}
+
+int main(void)
+{
+	/* addi a0, zero, 42; jalr zero, 0(ra) */
+	const u32 insns[] = { 0x02a00513, 0x00008067 };
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct kvm_run *run;
+	struct ucall uc;
+	gva_t gva;
+	u32 *data, value;
+
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_READONLY_MEM));
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_GPA,
+				    TEST_SLOT, 1, KVM_MEM_READONLY);
+	gva = vm_unused_gva_gap(vm, vm->page_size, KVM_UTIL_MIN_VADDR);
+	virt_pg_map(vm, gva, TEST_GPA);
+	vcpu_args_set(vcpu, 1, gva);
+
+	/* Keep the host mapping writable to test the memslot protection. */
+	data = addr_gpa2hva(vm, TEST_GPA);
+	*data = INITIAL_VALUE;
+	memcpy((u8 *)data + CODE_OFFSET, insns, sizeof(insns));
+
+	run = vcpu->run;
+	vcpu_run(vcpu);
+	if (get_ucall(vcpu, &uc) == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
+	TEST_ASSERT_EQ(run->mmio.is_write, 1);
+	TEST_ASSERT_EQ(run->mmio.phys_addr, TEST_GPA);
+	TEST_ASSERT_EQ(run->mmio.len, sizeof(value));
+	memcpy(&value, run->mmio.data, sizeof(value));
+	TEST_ASSERT_EQ(value, STORE_VALUE);
+	TEST_ASSERT_EQ(*data, INITIAL_VALUE);
+
+	/* Complete the MMIO write and verify that the guest resumes. */
+	vcpu_run(vcpu);
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	default:
+		TEST_FAIL("Unexpected guest exit: %u", run->exit_reason);
+	}
+	TEST_ASSERT_EQ(*data, INITIAL_VALUE);
+
+	kvm_vm_free(vm);
+	return 0;
+}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

