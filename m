Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555614;
	b=Ba2sxvdOU2aekJ90qW22sx708FC+87PhzYQ2vnroJImD6NdRMis+9u9JKNGiDKr0FKFl
	 GZ5rF54p4M+AiyTcbvTIoVLoIDTi174OM1SpbUU11chqO1vJ0rER7eq47a/KqlWY7RlCi
	 pbgVntWn8dP1XogVXEI8nQu+V2UR7QkFwNwydZmfJECqqqCV7CcTdv1m6IibPLBBo2Mi4
	 c+Sg2S4zy9IuMvV/79LCDKG1u0+CLPwgP3nlMC9fM8mONTQZixx0em1dfVTZAhLrlJjUZ
	 cATcKyk8LCNS+HjuN0DArCIGBc1yltRLtjOqEQr1XueBgsAAk/0IS0JZd+E5XVJbl7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XSqdvqHIZ3e4hfcVaqGHTLXoOyOlwS3JyZVYHhakNz4=;
	b=bj9ryMDz+yqms431cuYYXrJrl4it8dtuVAfXf0QkZVAxHU3ldKj70jn+VJz7rE5k4P9Y
	 0J5cQ5jlWoPffp/ZvKhB8HJ9CE1XLA7ybRRmVjT1TR414WTd1ixU2k9l3lS0ERImdSThF
	 D2LQPrGE9Wen8aWd7m2dS8V95+3zHKqQNI+UjCzcYIg5d4xPt+neWrCt7HRSqsm414FiS
	 PUy/q5b0M1msJzttyoShSvwXPY0XCNBQVkaqUvh+QAFGLRX8qMBgdiyA8t97qBvvUS3U5
	 wSgbyjfVY4SFoxAZr0hG2ut0UTmo5jT58/qNOytOXE/8+vvqz4k8VS2cZCCT6yjWfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMmCjcmn;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A5A606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 14:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMmCjcmn
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c567aacc198so912596266b.3
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 06:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555613; x=1799160413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSqdvqHIZ3e4hfcVaqGHTLXoOyOlwS3JyZVYHhakNz4=;
        b=KMmCjcmnIvm1tsmt/WWbQQIlJgdWp9DrukAd4nypinQpejfONmdaH5YKxwqU1B60Bz
         tidQyGnUwPsT88UqN/sz++wb9c4UbP4X3XxlHjhfppiKSVmUc9lKCQPJcgc/iRSefkJe
         IWQmoVWBseXYFY2BXYRWXc3wiN638PHdSaMXq1F69OuifbXYxgui2LolTTM0zrX1w0XR
         ax/n/X1KLVIyY0hc3VtrmX4zxmWRVrQpOYU+e57gRjvfP7EUf50S+VXV1IOI85S6w4RV
         y3lJLEgo9tVuvQRDDiwH02MVZmGZYw3v5zfuBVYxEzyxROFQLVB+KTAb4u7ywnedZrT2
         BGsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555613; x=1799160413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSqdvqHIZ3e4hfcVaqGHTLXoOyOlwS3JyZVYHhakNz4=;
        b=U29u47ace4S3JLq1CpLXct5FiWFycM//kQOW144aMaIUC/vDouRQUvTA1Bb7jeUYde
         yzy/zfGHCgpLpzF4MWDQSW9z4S0uxTguX+0nxi5JqwUtbM7NNgLAnWWf6aVkZIf8XBTv
         5zdRGtjE/RFnIDklgZsJmsGUSLYBxWzE0DW6+fKZ7InOA6JGipXoWO4B/m7+tWwBv2W8
         v2Ud4/H8r+cvYZEPuVZrq+1UTPnBJ/QUVJUwExPLiBUtEEGBNxS1ZxVTMaH2bLKzcWtH
         rhQDvbVKic8MFXPj5RKTM7U7LM96XusmzxYQQWuk1US6anWZ6vwxJRQ89jafzuUbBgxK
         pPDQ==
X-Gm-Message-State: AB4q+uEU78eaVhZHZk9kgiB1wkyDJwQVHr8+xVflFpPM4C7wqs+dvlwT
	/Z60Idc++/691fPIKxb3OW1uJI2D9cDY7MdpqKooeG9/4+qmWkozBdekL4O/q3gtZv0=
X-Gm-Gg: AZFdTZfLRMbFtp5+s8KEebOHOMD8AdtLxTd7sTbrxLvoQr8tujw141Dx+wJK8+vS1eB
	71TV0OzZeo6tenRG6iBSXKmVG/3AlRGimu8MGQBDPQxnz+8/MP5SvDjRPdAEUoNG/H+TZks3OPu
	MyUGskXEGPLU9cvvo0AmqKONdsj/bXdhoJRHuwheohkiwDAa7rDYpN6P+EWJELIHlYYEjn0s4Y1
	urL+X1ZfgDgUPiph/Ur1NqPKN7Lu4fiuHKWNyO93ZMbboUH9+8h6pY9m30/jmd7v5j4kCvNN+cS
	yDjP4TUoGL3gh20LFXrlboTuL6PIKhm8pEos1gmeQBVB/M3bwTTvMfkDy6hJ32KuElhad73Y8qt
	LSCAoDBdOz2gOU5XnsD9tNJjQDhnbtKBbMf+lykyXQZzuDJpFBcIzUKioi1YhDaaLLK1eU7HDBi
	tq9bWaDAgj/gziC0PQvWjR9LNebsaO/78o6QIAvAJFbNhi9BD2xuvcSXUp0EI/gCJ95ndQG8Xyb
	EZDxAHi23VdV6ve3RqG9X1iGczL/AIHsifpVs+58JzI8Uul0HrfpL/2eIZ+xr5exU665FQXiTGU
	H7dw+/Jp6mEW5rBD+DT0e9enpUaB/MbmcK2caEO09RmlmUg/XUTsJwUr2pxwjCvzm7L5z8nVUZt
	DYA7bMX/cMFmBqHuBqyOSlZpHBRXgQCD5swIgO8dEsrQ31cF6P+9yEq1bTbzVjUaXCJhNztnjQx
	sKSUN58zmL58uvnuIcGNw0ZWmM9hbNP4KBdJQrzqhaDW1PwjGZqhWFddYMPuqFUQ==
X-Received: by 2002:a17:907:180a:b0:c55:4b52:67ac with SMTP id a640c23a62f3a-c59ea82575emr1345014466b.42.1798555612338;
        Tue, 29 Dec 2026 06:46:52 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm869748166b.81.2026.12.29.06.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:46:51 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: kvm@vger.kernel.org
Cc: pbonzini@redhat.com,
	Utku Erol <utkuerol71@gmail.com>,
	"Claude Opus 4 . 8" <noreply@anthropic.com>
Subject: [kvm-unit-tests PATCH] x86: emulator: add compat-mode PUSHA/PUSHAW coverage
Date: Tue, 29 Dec 2026 17:46:46 +0300
Message-Id: <20261229144646.927149-1-utkuerol71@gmail.com>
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

PUSHA/PUSHAD/PUSHAW are illegal in 64-bit mode (#UD), so KVM's em_pusha()
emulation path is not reachable from the existing 64-bit emulator tests.
Add coverage that drops to 32-bit compatibility mode via a far jump to a
CS with L=0/D=1 (leaving paging/LME/PAE untouched, same mode-switch idea
as x86/svm_tests.c), runs PUSHA (32-bit) and PUSHAW (16-bit) against a
static .bss stack, and jumps back to 64-bit mode.

Each variant is run natively and, when force_emulation_prefix is
available, under forced emulation; the emulated result must match the
native one byte-for-byte, with exactly the expected number of bytes
written and the pushed (E)SP slot holding the on-entry (E)SP (truncated
to 16 bits for PUSHAW).

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 x86/emulator.c | 165 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 164 insertions(+), 1 deletion(-)

diff --git a/x86/emulator.c b/x86/emulator.c
index 6d945d8..80f0efb 100644
--- a/x86/emulator.c
+++ b/x86/emulator.c
@@ -697,6 +697,168 @@ static void test_simplealu(u32 *mem)
 	report(*mem == 0x8400, "test");
 }
 
+static u8 compat_stk[512] __attribute__((aligned(64)));
+static volatile int compat_rt_flag;
+/*
+ * Compatibility-mode (32-bit) PUSHA / PUSHAW emulation coverage.
+ *
+ * PUSHA/PUSHAD/PUSHAW are illegal in 64-bit mode (#UD), so exercising the
+ * emulator's em_pusha() requires compatibility mode.  Drop from 64-bit long
+ * mode to 32-bit compat mode by far-jumping to a CS with L=0/D=1, leaving
+ * paging/LME/PAE untouched (same mode-switch idea as x86/svm_tests.c), run
+ * the instruction, then far-jump back.  RSP is stashed in R15 (not
+ * addressable in compat mode, so preserved); the stack is a static .bss
+ * buffer whose address is below 4G so a 32-bit ESP can reach it.  Selectors
+ * 0x20/0x08/0x10 are KERNEL_CS32/KERNEL_CS64/KERNEL_DS from lib/x86/desc.h.
+ *
+ * Each variant runs natively and, when force_emulation_prefix is available,
+ * under forced emulation; the emulated result must match native byte-for-byte
+ * with exactly the expected number of bytes written.
+ */#define COMPAT_PUSHAL_BODY(PFX)						\
+	int i;								\
+	for (i = 0; i < 512; i++) compat_stk[i] = 0xA5;			\
+	asm volatile(							\
+		"	pushq %%rbp\n"				\
+		"	movq %%rsp, %%r15\n"				\
+		"	cli\n"					\
+		"	ljmp *1f\n"					\
+		"1:	.long 2f\n	.long 0x20\n"			\
+		".code32\n"						\
+		"2:	movw $0x10, %%ax\n"				\
+		"	movw %%ax, %%ds\n	movw %%ax, %%es\n	movw %%ax, %%ss\n" \
+		"	movl $0x11110001, %%eax\n"			\
+		"	movl $0x22220002, %%ecx\n"			\
+		"	movl $0x33330003, %%edx\n"			\
+		"	movl $0x44440004, %%ebx\n"			\
+		"	movl $0x66660006, %%ebp\n"			\
+		"	movl $0x77770007, %%esi\n"			\
+		"	movl $0x88880008, %%edi\n"			\
+		"	movl $%c[top], %%esp\n"			\
+		PFX "pushal\n"					\
+		"	ljmp *3f\n"					\
+		"3:	.long 4f\n	.long 0x08\n"			\
+		".code64\n"						\
+		"4:	movq %%r15, %%rsp\n"				\
+		"	popq %%rbp\n"				\
+		"	sti\n"					\
+		: : [top] "i"(compat_stk + 256)				\
+		: "rax", "rbx", "rcx", "rdx", "rsi", "rdi", "r15", "memory")
+static void compat_pushal_native(void) { COMPAT_PUSHAL_BODY(""); }
+static void compat_pushal_fep(void) { COMPAT_PUSHAL_BODY(KVM_FEP); }
+
+/* 16-bit PUSHA (PUSHAW): 8 words; pushed SP slot is ESP truncated to 16 bits. */
+#define COMPAT_PUSHAW_BODY(PFX)						\
+	int i;								\
+	for (i = 0; i < 512; i++) compat_stk[i] = 0xA5;			\
+	asm volatile(							\
+		"	pushq %%rbp\n	movq %%rsp, %%r15\n	cli\n"	\
+		"	ljmp *1f\n"					\
+		"1:	.long 2f\n	.long 0x20\n"			\
+		".code32\n"						\
+		"2:	movw $0x10, %%ax\n"				\
+		"	movw %%ax, %%ds\n	movw %%ax, %%es\n	movw %%ax, %%ss\n" \
+		"	movl $0x1111eeee, %%eax\n"			\
+		"	movl $0x2222dddd, %%ecx\n"			\
+		"	movl $0x3333cccc, %%edx\n"			\
+		"	movl $0x4444bbbb, %%ebx\n"			\
+		"	movl $0x6666aaaa, %%ebp\n"			\
+		"	movl $0x77779999, %%esi\n"			\
+		"	movl $0x88880000, %%edi\n"			\
+		"	movl $%c[top], %%esp\n"			\
+		PFX "pushaw\n"					\
+		"	ljmp *3f\n"					\
+		"3:	.long 4f\n	.long 0x08\n"			\
+		".code64\n"						\
+		"4:	movq %%r15, %%rsp\n	popq %%rbp\n	sti\n"	\
+		: : [top] "i"(compat_stk + 256)				\
+		: "rax","rbx","rcx","rdx","rsi","rdi","r15","memory")
+static void compat_pushaw_native(void) { COMPAT_PUSHAW_BODY(""); }
+static void compat_pushaw_fep(void) { COMPAT_PUSHAW_BODY(KVM_FEP); }
+
+
+static void test_compat_pusha(void)
+{
+	u32 nat[8], emu[8];
+	u16 wn[8], we[8];
+	int i, order_ok, same, noover, wsame;
+
+	/* NATIVE (CPU) pushal - always available in compat mode */
+	compat_pushal_native();
+	for (i = 0; i < 8; i++) nat[i] = *(volatile u32 *)(compat_stk + 256 - 4 * (i + 1));
+	order_ok = (nat[0] == 0x11110001 && nat[1] == 0x22220002 && nat[2] == 0x33330003 &&
+		    nat[3] == 0x44440004 && nat[4] == (u32)(uintptr_t)(compat_stk + 256) &&
+		    nat[5] == 0x66660006 && nat[6] == 0x77770007 && nat[7] == 0x88880008);
+	report(order_ok, "native PUSHA (32-bit): register order and values (esp slot=%08x)", nat[4]);
+	noover = (compat_stk[256] == 0xA5 && compat_stk[256 - 33] == 0xA5);
+	report(noover, "native PUSHA (32-bit): no stray writes (above=%02x below=%02x)",
+	       compat_stk[256], compat_stk[256 - 33]);
+
+	compat_pushaw_native();
+	for (i = 0; i < 8; i++) wn[i] = *(volatile u16 *)(compat_stk + 256 - 2 * (i + 1));
+	report(wn[0] == 0xeeee && wn[4] == ((u16)(uintptr_t)(compat_stk + 256)) && wn[7] == 0x0000 &&
+	       compat_stk[256] == 0xA5 && compat_stk[256 - 17] == 0xA5,
+	       "native PUSHAW (16-bit): SP truncated to %04x, no stray writes (above=%02x)", wn[4], compat_stk[256]);
+
+	/* FEP (em_pusha) - only if forced-emulation is available on this KVM */
+	if (!is_fep_available) {
+		report_skip("forced-emulation PUSHA (needs force_emulation_prefix)");
+		return;
+	}
+	compat_pushal_fep();
+	for (i = 0; i < 8; i++) emu[i] = *(volatile u32 *)(compat_stk + 256 - 4 * (i + 1));
+	same = 1;
+	for (i = 0; i < 8; i++) if (nat[i] != emu[i]) same = 0;
+	report(same, "forced-emulation PUSHA (32-bit) matches native (emu: %08x %08x %08x %08x %08x %08x %08x %08x)",
+	       emu[0], emu[1], emu[2], emu[3], emu[4], emu[5], emu[6], emu[7]);
+	report(compat_stk[256] == 0xA5 && compat_stk[256 - 33] == 0xA5,
+	       "forced-emulation PUSHA (32-bit): no stray writes (above=%02x below=%02x)",
+	       compat_stk[256], compat_stk[256 - 33]);
+
+	compat_pushaw_fep();
+	for (i = 0; i < 8; i++) we[i] = *(volatile u16 *)(compat_stk + 256 - 2 * (i + 1));
+	wsame = 1;
+	for (i = 0; i < 8; i++) if (wn[i] != we[i]) wsame = 0;
+	report(wsame, "forced-emulation PUSHAW (16-bit) matches native, SP slot=%04x (ax=%04x di=%04x)",
+	       we[4], we[0], we[7]);
+	report(compat_stk[256] == 0xA5 && compat_stk[256 - 17] == 0xA5,
+	       "forced-emulation PUSHAW (16-bit): no stray writes (above=%02x below=%02x)",
+	       compat_stk[256], compat_stk[256 - 17]);
+}
+
+static void test_compat_roundtrip(void)
+{
+	compat_rt_flag = 0;
+	asm volatile(
+		"	cli\n"
+		"	ljmp *1f\n"            /* 64-bit -> 32-bit compat */
+		"1:\n"
+		"	.long 2f\n"            /* offset (label 2, <4G) */
+		"	.long 0x20\n"          /* KERNEL_CS32 (L=0,D=1) */
+		".code32\n"
+		"2:\n"
+		"	movw $0x10, %%ax\n"    /* KERNEL_DS */
+		"	movw %%ax, %%ds\n"
+		"	movw %%ax, %%es\n"
+		"	movw %%ax, %%ss\n"
+		"	nop\n"
+		"	ljmp *3f\n"            /* 32-bit compat -> 64-bit */
+		"3:\n"
+		"	.long 4f\n"
+		"	.long 0x08\n"          /* KERNEL_CS64 */
+		".code64\n"
+		"4:\n"
+		"	sti\n"
+		: : : "rax", "memory");
+	compat_rt_flag = 1;
+	report(compat_rt_flag == 1, "compat-mode trampoline 64->32->64 round-trip");
+}
+
+static void test_compat_stack(void)
+{
+	test_compat_roundtrip();
+	test_compat_pusha();
+}
+
 static void test_illegal_movbe(void)
 {
 	unsigned int vector;
@@ -848,6 +1010,7 @@ int main(void)
 
 #ifdef __x86_64__
 	test_emulator_64(mmio);
+	test_compat_stack();
 #endif
 	return report_summary();
-}
+}
\ No newline at end of file
-- 
2.34.1

