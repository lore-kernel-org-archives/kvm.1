Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037492;
	b=ogsgM1nwDUaM2YLdYM7faNmlvwagtwuGTXhWAS9pSb4wHuTOMf8OhUJGXip0BaTc2pb5
	 EcLA7cXXFJ/AUVgA1LqLuE94dXjwki3MaMqIpSheh7w3PtZjr2soH+Dwmq2zhO8DVmHI+
	 udBhlowuh6TyJBCV9nxA9AW/r3oMo2KBTncdYcPoNa05gX/MKxJwMOZyQYoYCHqLPe4RL
	 ZNw5IiZacx69pVyb0tbLQQeW0p9xv6JVZgXjploHrKK0r3i+oLRzSypmTstIvYVDOWvUY
	 wZvuuI6eBEM7y3SVhd66EZklnhxnK/UcIFw6YpbRaCQSm3n17MveyU2xnQUt5FWnVBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=p0b8sF/z+aBljN/0/mZjoM/CguiCdPjHcnMWZOq3cYU=;
	b=ngH+8tFZgQn7JzzGnSBUaGVzMTTIVhypc/RCOxZhEbyuI+/3pT51eHeCU9VFuam1RTYg
	 pZdwWao/bOu8jeAGg103trvwNn5HECPy5cj9Wptm+H7QjRI2MrOmX1CQ6RjCBLBUOCuB+
	 5KBlmwdYafXIJH/t5FGks2pg5hA7WdWmhLnjwIrhAv7WXLhAGSEqkz36k1pCGNZU9SDqf
	 C3MS3j7xirtRIla6ek1g0cCR7ODaubP5srqwqyDqfqq/h3YTt2f3/BoO2uIt9KjtNOcHv
	 9NH8h3UxGmPl/xAcoiA8HjWlZpFpezb/4MVu4mZQ7lVYLpoiF3UW4EQU/YD28KeCRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EQR9zQx6;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5911D606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5911D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EQR9zQx6
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso2206978a12.3
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 06:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798037492; x=1798642292; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0b8sF/z+aBljN/0/mZjoM/CguiCdPjHcnMWZOq3cYU=;
        b=EQR9zQx6onrvFd8glgBgyCVad4eg2fHr0HdKPiIVJiOxFPzJl3XkHCR+Bjchnk99jz
         apggrJKc+rNllj4Fp/HS2aj63w7eZjsd7ryMhccjXhVnMK8TPlTZvqZORpoNAZ83aExa
         z0UrX1I0sad0PRnAyaXa4ZoJ0V17T9QS1m6xf/Ddn9BNYEvtV/Yijnn3DvUC2isW2LcR
         ZHUBIIP/Qbcg7IMQOaNQUkeN1ihDrtmxHx1HqBJZwMAlNubuIBx6/SiEjnaKKa9NAQm1
         8cp1P3ZAVZyZO2gstsHs0fwJ9QaMkDaTytWlQBLy5Tng4Ig6Tsfn2INlmldgn0ebaki4
         nxBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037492; x=1798642292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0b8sF/z+aBljN/0/mZjoM/CguiCdPjHcnMWZOq3cYU=;
        b=vWMXIxmwBGZTZjswTn6ZcNJ+m3UgV8977b0rtN8Y4GonJpb4BTVHDsbiYcqWcwFLoZ
         5KAG7O52nKw7c1A/RQrNs0reD7LoNa1MUr+4BN8d9UL8M1TQv37vl2vz0b5EDMvhj1dZ
         r568Iz2mGT09qdmd2Lp3Q+JzXkoySiD7hgOf1b+NO4Wc8AqNsACMZ+PXhImVyE3Xr4nN
         21HWqL1syUsWiCUix2pKZJgWv2MXE9onES4Ww0nWCHWKo0DyjiIlJVKqsWrbMSWuAwMu
         Y60oBcujKd29ua/OWVI7ZAQ48tR9S1VShAfZsTfEhUJMlPmDhYNUocP+0VoBBDqp8Opx
         GoGw==
X-Forwarded-Encrypted: i=1; AL+hErEONCBOnKNwgsZHzOXr5owEdBag8PQJEQCNdWDChNjpoIglD2hSZ6rIllMY6X+7hW/KzgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmwLUKK6OQtfkB9Sj8DsOdIHM9Kez40dabrPlfoBFiPyqteUfz
	U6w37XeVA8fLlZoikiezuqkFhQ1DIOJM8nsdly/PmpN8KfGKPsBb9FPwGXnvdcRxRRfiAz/Xm9a
	4caA7kw==
X-Received: from pgvo7.prod.google.com ([2002:a65:6147:0:b0:ce1:67b4:e6bd])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6372:45a4:b0:42d:2b03:e7e6
 with SMTP id adf61e73a8af0-430dadded6amr5546120637.8.1798037491397; Wed, 23
 Dec 2026 06:51:31 -0800 (PST)
Date: Wed, 23 Dec 2026 06:51:30 -0800
In-Reply-To: <20261223143206.390740-1-holyting07@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223143206.390740-1-holyting07@gmail.com>
Message-ID: <ayvf8hQYztBIo4Hn@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86: Read YMM registers only after checking that AVX
 is usable
From: Sean Christopherson <seanjc@google.com>
To: Kyungjae Lee <holyting07@gmail.com>
Cc: pbonzini@redhat.com, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, kbusch@kernel.org, x86@kernel.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 23, 2026, Kyungjae Lee wrote:
> Fetch YMM operands in x86_emulate_insn(), after the CR0, CR4.OSXSAVE and
> XCR0 checks, instead of in __decode_register_operand().
> 
> KVM reads YMM registers with VMOVDQA, which takes a #UD if AVX isn't
> enabled on the host.  The guest can set XCR0.YMM only if the host supports
> it, i.e. the XCR0 check in x86_emulate_insn() also protects the host, but
> KVM reads the registers while decoding, before that check.  As a result,
> decoding a VEX.256 instruction on a host without AVX takes a #UD in the
> host kernel.  And because kvm_fpu_get() disables softirqs on non-RT
> kernels, the oops panics the host even with panic_on_oops=0:
> 
>   Oops: invalid opcode: 0000 [#1] SMP
>   RIP: 0010:__decode_register_operand+0x2ef/0x350 [kvm]
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> This affects CPUs that don't support AVX, and CPUs where the kernel
> disables AVX, e.g. with gather_data_sampling=force on a CPU that doesn't
> have the updated microcode.
> 
> Follow the approach used for MMX operands, which are also fetched only
> once it's known to be safe.  XMM operands aren't affected, KVM reads them
> with MOVDQA.

Paolo, is this the fix you had in mind?  Or were you envisioning something more
comprehensive?

> Fixes: 4cb21be4c3b0 ("KVM: x86: Add AVX support to the emulator's register fetch and writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
> ---
> Tested in VMs: without usable AVX the host panics without the patch and
> survives with it (kvm_intel, and kvm_amd under QEMU TCG).  On a CPU with AVX,
> the kvm-unit-tests xsave test passes and KVM selftests show no new failures.
> 
> I used an AI assistant to find the bug and to write the fix and the changelog.
> I'll send a reproducer to the maintainers privately.
> 
>  arch/x86/kvm/emulate.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
> index e071b1de1dac..2b07f30b9450 100644
> --- a/arch/x86/kvm/emulate.c
> +++ b/arch/x86/kvm/emulate.c
> @@ -1086,7 +1086,6 @@ static void __decode_register_operand(struct x86_emulate_ctxt *ctxt,
>  		op->type = OP_YMM;
>  		op->bytes = 32;
>  		op->addr.xmm = reg;
> -		kvm_read_avx_reg(reg, &op->vec_val2);
>  		return;
>  	}
>  	if (ctxt->d & (Avx|Sse)) {
> @@ -5271,6 +5270,12 @@ static void fetch_possible_mmx_operand(struct operand *op)
>  		kvm_read_mmx_reg(op->addr.mm, &op->mm_val);
>  }
>  
> +static void fetch_possible_avx_operand(struct operand *op)
> +{
> +	if (op->type == OP_YMM)
> +		kvm_read_avx_reg(op->addr.xmm, &op->vec_val2);
> +}
> +
>  void init_decode_cache(struct x86_emulate_ctxt *ctxt)
>  {
>  	/* Clear fields that are set conditionally but read without a guard. */
> @@ -5340,6 +5345,17 @@ int x86_emulate_insn(struct x86_emulate_ctxt *ctxt, bool check_intercepts)
>  			goto done;
>  		}
>  
> +		if (ctxt->d & Avx) {
> +			/*
> +			 * The host has AVX enabled if the guest does, i.e. it is
> +			 * safe to access YMM registers only after checking XCR0.
> +			 */
> +			fetch_possible_avx_operand(&ctxt->src);
> +			fetch_possible_avx_operand(&ctxt->src2);
> +			if (!(ctxt->d & Mov))
> +				fetch_possible_avx_operand(&ctxt->dst);
> +		}
> +
>  		if (ctxt->d & Mmx) {
>  			rc = flush_pending_x87_faults(ctxt);
>  			if (rc != X86EMUL_CONTINUE)
> 
> base-commit: 692aec42b44998269c8c70b6160b127308bc9114
> -- 
> 2.43.0
> 
> 
