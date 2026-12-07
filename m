Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647564;
	b=TRYuqUbb10Ltb0xfOafgiwaYCwjRDcRZC78y3FNR81mLJOV5sPXuuaPWrbuwPACS4XpE
	 kK9EvVwyKMfZ7w1qx7leQpkUdmUI74K34CUfjplI5V0e+HA9UkrO3FzwhUEsQgtj7kl8s
	 DEMhwbh0GxgJ9S5SY9XV+Vd/z3jjxIbkRY5i6cHzCxEJUimdG7j8SLc+nf/tQAzSwQjHN
	 SsF6gLLvyde6ltk+0GF31+cBkghzjVnpWaxkM5NOE441upxPzFyBfVq2CiX4bjL/iEUAL
	 wyGnSgdRwVp95y5tx3A3HP6dwb4v0vFHqIKS8gPBG2CRwbHdSBLtXG9g83F9bfo4XIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=H/tsVxBt9PBFppDspDplsWbKY3FkE8EOfnKxt4myEAY=;
	b=3vNMCaR4Q+O+j4QrreLgS8gBMuWO2nzIMERw6uPGuV+o86ZnN9QApXn2i1SBVguo/GOk
	 0DY05IGr2XkSLlPf4IVlip4sl275j+nzME00Q7qDmIHkhnOPBo7FbFb293ZfPquaF0bZp
	 c5zT7xHcRR6mSU8V5pmAubN3hjaVWrG2Ereo9Pg4DhRiCQ/VgOxyLQS6F1MH1nAqKUZS/
	 E0d5brTz1T48RbYXImhivuqQywp7LWZSWs4X1cIvw1pqy0kcaZhZybGzn4Lpi5fCAtzyl
	 IqGjkQvpC6cItu3JeG9umvECsz10uYAsTdt8Sni/kncjTmRs0PPb4YCypYanpwBFp8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgoC2b4c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D29B606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 12:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgoC2b4c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55CDA1F00A07;
	Mon,  7 Dec 2026 12:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647564;
	bh=H/tsVxBt9PBFppDspDplsWbKY3FkE8EOfnKxt4myEAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZgoC2b4c9ELRYRnJhywJfnbKTfCvyLBmgwFa2FfcmbtFIXuBwJ93fL5Z6DC0yN0S6
	 mD5L+jGUu1RqJWQfivl8eOSHQ6SZk1PheKIh3mDcAObYEtsza0i1vZTHJ1MidjuiI5
	 fqSTNcXAFXOrsk+S53xfFuPc31zzA9EodLJUxLuF6LlPKKq+3VdEE8apUvH5INNvSc
	 H6jrLpnSh/lT9yJ+g+mIOn7rI0Xgl0Cb2OvKDXguJpBCPhdcCTLnGeNyRmsGIu8Tan
	 yxEic6og9yg7ZHmKQ16VzN71JdKrvv8xyAtDCHuuPsOXgHp1SzA9vnrtwvbnJOiXvb
	 AqZClZebDyhsA==
Message-ID: <sashiko-outbox-254046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anup Patel" <anup.patel@oss.qualcomm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:46:03 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: riscv: over-wide TLB flush from unclamped addr in
  unmap_range()
--

commit 7c5dd5f6c6f5cbe57dd4ecb0170d284191ead952
Author: Kyle Zeng <kylebot@openai.com>

RISC-V: KVM: Flush TLBs before dropping mmu_lock when yielding

This commit adds flush_tlbs_range and yield callbacks to struct kvm_gstage
so kvm_riscv_gstage_unmap_range() flushes pending TLB invalidations for the
unmapped portion before dropping mmu_lock and yielding.

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c19ca181..c9641cf5d62eb 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -453,7 +453,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *=
gstage,
>  	u32 ptep_level;
>  	bool found_leaf;
>  	unsigned long page_size;
> -	gpa_t addr =3D start, end =3D start + size;
> +	gpa_t fstart =3D start, addr =3D start, end =3D start + size;
>  	bool flush =3D false;
> =20
>  	while (addr < end) {
> @@ -480,8 +480,23 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
*gstage,
>  		 * If the range is too large, release the kvm->mmu_lock
>  		 * to prevent starvation and lockup detector warnings.
>  		 */
> -		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < e=
nd)
> -			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
> +		if (gstage->flush_tlbs_range && gstage->yield && may_block &&
> +		    addr < end && (need_resched() || rwlock_needbreak(&gstage->kvm->mm=
u_lock))) {
> +			if (flush) {
> +				gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIFT,
> +							 (addr - fstart) >> PAGE_SHIFT);
> +				fstart =3D addr;
> +				flush =3D false;
> +			}
> +			gstage->yield(gstage->kvm);
> +		}
> +	}
> +
> +	if (flush && gstage->flush_tlbs_range) {
> +		gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIFT,
> +					 (addr - fstart) >> PAGE_SHIFT);
> +		fstart =3D addr;
> +		flush =3D false;
>  	}
> =20
>  	return flush;

[Severity: Medium]
Can the trailing flush_tlbs_range() call over-flush beyond end?

When kvm_riscv_gstage_get_leaf() finds a hole, addr advances with
ALIGN(addr + 1, page_size), which can overshoot end to the next PMD or
larger boundary.  For a small unmap that clears a leaf and then hits an
empty PMD, (addr - fstart) >> PAGE_SHIFT exceeds PTRS_PER_PTE.

In kvm_riscv_local_hfence_gvma_vmid_gpa(), that turns the targeted range
flush into a full-VMID shootdown via kvm_riscv_local_hfence_gvma_vmid_all()
(and under SBI NACL passes the inflated page count directly to the outer
hypervisor).  Using min(addr, end) in the flush size avoids this.

In the yield branch, fstart is also only updated when flush is true.
Yielding after skipping an unmapped prefix leaves fstart at start, so a
later flush spans the skipped hole; advancing fstart =3D addr
unconditionally on yield avoids that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121017.2781=
650-1-anup.patel@oss.qualcomm.com?part=3D1
