Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036352;
	b=Rsc26otk3BoMeIgBThg/60+5zs4NpVYNITfKIPOl4cF6rSdzCGoAFH65PJIZQUazplW3
	 pGbnFXCnq7d84g96+BXEV84pXRTGO463GXAu+1Pj98NmTz/uTpbEeIFRMdThJT3tr0XE2
	 xKl4etw8wU/7ZGrOnS5tqgHvWMzsBK334ZP6b+i16OO1uZ+Ra/hnI10rYt89174OC6Q60
	 8IK7p6DJfunJuvB2BEioz1sLnZA5jo0cLN7Z5Ci0vbyUC/jEOxB/QOoUMHL9qqzjhwHAI
	 YHvC1O3Rft60oHnGJHyYIYmtBDAoS1gnlD/1F9Cp7v0tc3GH8ovoj0DxhzhmWTMWsvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BMscWNQnpSQlbh4G26jx/MjYT9tW45dToIBJya+pzgA=;
	b=lN6UqOfZDe1XTFWTadZyJEnJ/Psj17ONFiZkc+Ewwo1TXINCxXa2oeBBjfAb3q5YZrxW
	 DtDPCqUsKeHYkMqJT9/M7xTD4H1zEBhAkp1msn6jTauk7c6TpCRFGbsGsMzc15U0w/u+Z
	 qTmWjId1pauZopMb/TkG2w1a0K/AfySEHT9kQrSsUYARFH/nl7FiqQZ2zSJ9mpjeDRfxH
	 Ai12WKM4HCgywgrbtje8ZOhlfDOrpQiHxGj0M+cK4rmRUWo/4Kt9HG6l3ROGoKpaPoWJ+
	 jTC61h40r33eaI5Ra74VwQlNX/lyjJIVjYI0x0g0E16e4dc5oAdwERAr/z0F1PFGS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCNxSkTk;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1436606A31F
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1436606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCNxSkTk
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f71743cfafso12321015ad.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 06:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036351; x=1798641151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMscWNQnpSQlbh4G26jx/MjYT9tW45dToIBJya+pzgA=;
        b=uCNxSkTkAlgxYmcjrOrmigUixIK8eQso0bnpfAaof5Rl9ZH2aMYCmpASVJdRSNKNOh
         GoMNX16DSdrQYU2WP+U8gZUaHca8+N0C8sjTlNFibtCxGDnldy0sYi3K+lrHYHZIiR8t
         Ken3DEzHMiHuPAHPKHmumyS0zvq1GV9Z0S4g9Is6rPekRmjEKH9EK8v6RObDU4sLK+Kd
         EwpZv33r4BwiEEne/lRNWaHTinpr4/Uh6OAoUtuAIEcRSH/VmzcodE/7gUht9c6h3cGD
         zTFkbV1AY6bur/eJdzTH6psyla6gqM9bqLV1gXqxzHf+gIJ2yRgU4FongUrMcFpCATCn
         cm7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036351; x=1798641151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMscWNQnpSQlbh4G26jx/MjYT9tW45dToIBJya+pzgA=;
        b=UERF7Tm6GCr51NRAZFl3BRoGeDcBAdbK8J0LaCpV/RUH9QI2iTjLDeWvvI5zMLOxBv
         l42LP9yfgmyVYjeH4wRxCTbymVxO4/C8Ycselj0tBZ5wV/iRW+Ijc8siUU7FHkVZ7qEX
         4GAP7kXenRgmPoeyohXULhgIYrvm9UKoyNmELqBRf8qX/x2hHQOnH4s1ZfvS0IexryEs
         a5W7ANPsYcka20R9Dq8q/HEqBRKErGV4UBvA1RmrQyCgGZR6IDt4LCOm0+j47S0Fq4SU
         z43afNe+dIBSOJpVypXHhyM1RGL/2Fh0dEr1k1Zn5EGy6hDOra8TA/7mtJl16kVUmRwh
         mPJQ==
X-Forwarded-Encrypted: i=1; AL+hErEme8MZyvhxGG8kuezhpnM6PawNJ3YfawkttB2BRrgpdyILoR4YVEA9izWPrF2ZJjU0tAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqO+KvWRhdS61P6COKuT+7uWbvNg1UtggLRYWiKVdtIHl8d87o
	Wt7gAJpQK4O0wjkNQGD53SQPG1RCg5pbP+jATM5SZ+hQZX7lxbgzwhfU
X-Gm-Gg: AZFdTZceEDce+cdxNNRVp/gmHrNHkf4MPM21WbXIRPSNgszEbDx5jIZUnSIfzEXVSEW
	pyw75VwzUXRAY0zN/0XpGwSfhLpqh98Wbfi1zLYtkQ4cw5eMsog6waOdSXWMca4INrqVqAlCBys
	nys7DNDBjFgV8BKY8MSHvxZzfVNKj9tWL5Ayfq2Th/UL4gBY8W17gqtcCZILWPPQHlK1rDE6TI6
	1HAo6GrG8sAaqcI+RHo8JgtKUZ/KxAOBgyU1e5py8N1i8R2CWgjwNDZtcFPgIL/z+gsXDFANcy5
	e1MwN60KbVFaaLfGRTsxRBa9vYQq1kU7AfoJYtfmiaw0XYK8BWMd05j8lyzUeWxNlm8NUNRSuoS
	6OfqFLdQKHhmMELxwuRSCQKiSYT/Gerw+07nItXFY6Hx7BcZFkU2cpOw73oCCZUfA+wahzh/QLH
	JfyKsOWWad+40JV2bGjXu5Z3GBN6HYuf0VxLbaXvWBnzozFdBppEMDuhJan3yGwSuvqBrwmCQMR
	4VUMGbemjaOvn2kbKGsEkCPlb71duTg+lpirBvrhWkGj4TMOIl9CUZDUWvFOiXcNp+5j/kkLFZm
	mrM+p5vsOBru2YhIuU0gVeUU2YsAX60o8w2Oo7GQ9FYM6ozOg09Wz4BlKxiSXJjS7kfjBNYHHhf
	LgMxrXVOQGoYOsagJgebwRmVws6sQwKQUKDbX67+i
X-Received: by 2002:a17:902:ea05:b0:2f7:609b:f7df with SMTP id d9443c01a7336-2f77157bca6mr52759795ad.0.1798036350919;
        Wed, 23 Dec 2026 06:32:30 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm94996075ad.54.2026.12.23.06.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:32:30 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	kbusch@kernel.org,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86: Read YMM registers only after checking that AVX is usable
Date: Wed, 23 Dec 2026 23:32:06 +0900
Message-ID: <20261223143206.390740-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Fetch YMM operands in x86_emulate_insn(), after the CR0, CR4.OSXSAVE and
XCR0 checks, instead of in __decode_register_operand().

KVM reads YMM registers with VMOVDQA, which takes a #UD if AVX isn't
enabled on the host.  The guest can set XCR0.YMM only if the host supports
it, i.e. the XCR0 check in x86_emulate_insn() also protects the host, but
KVM reads the registers while decoding, before that check.  As a result,
decoding a VEX.256 instruction on a host without AVX takes a #UD in the
host kernel.  And because kvm_fpu_get() disables softirqs on non-RT
kernels, the oops panics the host even with panic_on_oops=0:

  Oops: invalid opcode: 0000 [#1] SMP
  RIP: 0010:__decode_register_operand+0x2ef/0x350 [kvm]
  Kernel panic - not syncing: Fatal exception in interrupt

This affects CPUs that don't support AVX, and CPUs where the kernel
disables AVX, e.g. with gather_data_sampling=force on a CPU that doesn't
have the updated microcode.

Follow the approach used for MMX operands, which are also fetched only
once it's known to be safe.  XMM operands aren't affected, KVM reads them
with MOVDQA.

Fixes: 4cb21be4c3b0 ("KVM: x86: Add AVX support to the emulator's register fetch and writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested in VMs: without usable AVX the host panics without the patch and
survives with it (kvm_intel, and kvm_amd under QEMU TCG).  On a CPU with AVX,
the kvm-unit-tests xsave test passes and KVM selftests show no new failures.

I used an AI assistant to find the bug and to write the fix and the changelog.
I'll send a reproducer to the maintainers privately.

 arch/x86/kvm/emulate.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
index e071b1de1dac..2b07f30b9450 100644
--- a/arch/x86/kvm/emulate.c
+++ b/arch/x86/kvm/emulate.c
@@ -1086,7 +1086,6 @@ static void __decode_register_operand(struct x86_emulate_ctxt *ctxt,
 		op->type = OP_YMM;
 		op->bytes = 32;
 		op->addr.xmm = reg;
-		kvm_read_avx_reg(reg, &op->vec_val2);
 		return;
 	}
 	if (ctxt->d & (Avx|Sse)) {
@@ -5271,6 +5270,12 @@ static void fetch_possible_mmx_operand(struct operand *op)
 		kvm_read_mmx_reg(op->addr.mm, &op->mm_val);
 }
 
+static void fetch_possible_avx_operand(struct operand *op)
+{
+	if (op->type == OP_YMM)
+		kvm_read_avx_reg(op->addr.xmm, &op->vec_val2);
+}
+
 void init_decode_cache(struct x86_emulate_ctxt *ctxt)
 {
 	/* Clear fields that are set conditionally but read without a guard. */
@@ -5340,6 +5345,17 @@ int x86_emulate_insn(struct x86_emulate_ctxt *ctxt, bool check_intercepts)
 			goto done;
 		}
 
+		if (ctxt->d & Avx) {
+			/*
+			 * The host has AVX enabled if the guest does, i.e. it is
+			 * safe to access YMM registers only after checking XCR0.
+			 */
+			fetch_possible_avx_operand(&ctxt->src);
+			fetch_possible_avx_operand(&ctxt->src2);
+			if (!(ctxt->d & Mov))
+				fetch_possible_avx_operand(&ctxt->dst);
+		}
+
 		if (ctxt->d & Mmx) {
 			rc = flush_pending_x87_faults(ctxt);
 			if (rc != X86EMUL_CONTINUE)

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0

