Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623757;
	b=vho2DmYElibKZVjL84gCIQrOCO00hxK0I+rlndvul1SwpGdh4/txHcApFS3oKbMwo6E1
	 VBjO6BGAv2IiPefD4uVGXSoxqvrPVIx7TCuJQLBEDoyi7+ASHmQ3sUeb5gjVviKisxRx0
	 DuZt2NjCGyT9qNV1Icwr/4Hg6iyi40WIQqC4ue9EYomETn4PmyXSMJaZQ3A8tjsgv+Omf
	 6Yqwnvp6k6BebHatfB9mURirnYdrcTc5M4YWUIPwcGPmqpupRNgNup4R3ephiFgJsktg0
	 FBJkPxHcNn29rcphkgRzkoYgaqVj/I01F04BVW8x5keJ66kr/LRtBbquqNOZPEEd6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623757;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dlcF4Qyzg05DfARZWi1mVpCLXLlBWUqpMnngAOjVTus=;
	b=A3fhaLAW/lE59mVCMJeOFZcsrQq7dN/9tSmvk1AS7nvMs+sm6gDKaeyFX5OPwiQU+z5k
	 AExrArv3O31hBwV9rq0eA2lTT7rZ2KWvQ6NbFxikS8V2SWfJGTWQBfpdhxczfyTGbqPnr
	 xT4JNcAciAw0knycAg5udnyXBHKOWWRsEhy9bsEjSC0iMCUUUijksJxswojFx3L+HR7YT
	 YOnf2Zs2CwtBDYMj1ZvVh/VDjVJRVMKqnfZyMh4F1chE9b2xEZwlGDSwosK7Myn0MdQ8c
	 ND+69lM0lp2rNBc87fM4bvf1xs3StZX4OoKZgouVZzFSy5UZmnDW5VowLqQnzcjmqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qWIv3y7u;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A762606A6A8;
	Mon,  7 Dec 2026 06:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A762606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qWIv3y7u
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796623748; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dlcF4Qyzg05DfARZWi1mVpCLXLlBWUqpMnngAOjVTus=;
	b=qWIv3y7uRBUxftAyu+xHvSg5gUbAO3yAxfb3yEo7wV1hellYUmcDWtQjTxGRcRSG1fhSsYQYF+Mwc8i2JCmi5p/617mBvmmPxfbXxkPQA6/nuigID+qR93V5QflCaUbdMM0WMaVjBGODwhVqCfzmFda3dyTBkW5CdazXqFPX9to=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=weichen.chen@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGOCzJW_1796623746;
Received: from localhost.localdomain(mailfrom:weichen.chen@linux.alibaba.com fp:SMTPD_---0XGOCzJW_1796623746 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 14:09:07 +0800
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
Subject: [PATCH v3 1/2] KVM: x86: Fix stalled descriptor table accesses to MMIO
Date: Mon,  7 Dec 2026 14:08:50 +0800
Message-ID: <20261207060851.53832-2-weichen.chen@linux.alibaba.com>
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

Use the emulated memory accessors for the explicit operands of LGDT,
LIDT, SGDT, and SIDT.  When the operand has no backing memslot, the
standard accessors return X86EMUL_IO_NEEDED without queuing an MMIO
fragment, causing LIDT to repeat the generic operand read at the same
RIP and SIDT to re-enter emulation without exiting to userspace.

Set NoAccess on LGDT and LIDT to skip the redundant generic source read,
and read the entire descriptor in em_lgdt_lidt() via segmented_read().
Reading the whole descriptor in one emulated access checks the full
segment limit upfront, reuses the faulting GPA for same-page operands,
translates both pages of a split operand before exiting to userspace,
and resumes from the emulator's read cache after MMIO.

Stage the descriptor in ctxt->dst.valptr and use common writeback() for
SGDT and SIDT instead of segmented_write_std().  Using ctxt->dst keeps
the entire descriptor available across a ten-byte MMIO write without
passing an on-stack buffer to segmented_write().

Fixes: c3cd7ffaf57a ("KVM: x86 emulator: x86_emulate_insn() return -1 only in case of emulation failure")
Fixes: 129a72a0d3c8 ("KVM: x86: Introduce segmented_write_std")
Signed-off-by: Weichen Chen <weichen.chen@linux.alibaba.com>
---
 arch/x86/kvm/emulate.c | 37 ++++++++++---------------------------
 1 file changed, 10 insertions(+), 27 deletions(-)

diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
index e071b1de1dac..cf4bea3dea94 100644
--- a/arch/x86/kvm/emulate.c
+++ b/arch/x86/kvm/emulate.c
@@ -936,23 +936,6 @@ static void *decode_register(struct x86_emulate_ctxt *ctxt, u8 modrm_reg,
 	return p;
 }
 
-static int read_descriptor(struct x86_emulate_ctxt *ctxt,
-			   struct segmented_address addr,
-			   u16 *size, unsigned long *address, int op_bytes)
-{
-	int rc;
-
-	if (op_bytes == 2)
-		op_bytes = 3;
-	*address = 0;
-	rc = segmented_read_std(ctxt, addr, size, 2);
-	if (rc != X86EMUL_CONTINUE)
-		return rc;
-	addr.ea += 2;
-	rc = segmented_read_std(ctxt, addr, address, op_bytes);
-	return rc;
-}
-
 EM_ASM_2(add);
 EM_ASM_2(or);
 EM_ASM_2(adc);
@@ -3465,10 +3448,9 @@ static int emulate_store_desc_ptr(struct x86_emulate_ctxt *ctxt,
 		ctxt->op_bytes = 4;
 		desc_ptr.address &= 0x00ffffff;
 	}
-	/* Disable writeback. */
-	ctxt->dst.type = OP_NONE;
-	return segmented_write_std(ctxt, ctxt->dst.addr.mem,
-				   &desc_ptr, 2 + ctxt->op_bytes);
+	ctxt->dst.bytes = 2 + ctxt->op_bytes;
+	memcpy(ctxt->dst.valptr, &desc_ptr, ctxt->dst.bytes);
+	return X86EMUL_CONTINUE;
 }
 
 static int em_sgdt(struct x86_emulate_ctxt *ctxt)
@@ -3483,14 +3465,15 @@ static int em_sidt(struct x86_emulate_ctxt *ctxt)
 
 static int em_lgdt_lidt(struct x86_emulate_ctxt *ctxt, bool lgdt)
 {
-	struct desc_ptr desc_ptr;
+	struct desc_ptr desc_ptr = {};
+	unsigned int base_bytes;
 	int rc;
 
 	if (ctxt->mode == X86EMUL_MODE_PROT64)
 		ctxt->op_bytes = 8;
-	rc = read_descriptor(ctxt, ctxt->src.addr.mem,
-			     &desc_ptr.size, &desc_ptr.address,
-			     ctxt->op_bytes);
+	base_bytes = ctxt->op_bytes == 2 ? 3 : ctxt->op_bytes;
+	rc = segmented_read(ctxt, ctxt->src.addr.mem, &desc_ptr,
+			    sizeof(desc_ptr.size) + base_bytes);
 	if (rc != X86EMUL_CONTINUE)
 		return rc;
 	if (ctxt->mode == X86EMUL_MODE_PROT64 &&
@@ -4092,8 +4075,8 @@ static const struct opcode group6[] = {
 static const struct group_dual group7 = { {
 	II(Mov | DstMem,			em_sgdt, sgdt),
 	II(Mov | DstMem,			em_sidt, sidt),
-	II(SrcMem | Priv,			em_lgdt, lgdt),
-	II(SrcMem | Priv,			em_lidt, lidt),
+	II(SrcMem | Priv | NoAccess,		em_lgdt, lgdt),
+	II(SrcMem | Priv | NoAccess,		em_lidt, lidt),
 	II(SrcNone | DstMem | Mov,		em_smsw, smsw), N,
 	II(SrcMem16 | Mov | Priv,		em_lmsw, lmsw),
 	II(SrcMem | ByteOp | Priv | NoAccess,	em_invlpg, invlpg),
-- 
2.53.0

