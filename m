Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411232;
	b=ePje1yYRoRMWDPVR10Ej1zLEWD8h+QkeGnkUBDlhNCWnd/xn/6ajxtsYZ31WSYjCdICd
	 1WvkynTa2WZ4WUMpb7p2cVfWq49/8/agNvCWNnYwhPhDyoVYJCJoqy3Q9WEAa71P3jd1W
	 RhVxsK4g6VoAbPGL3Ea3klvlHT9LNkYErumH2mKh6fC8MYaRhvbz7QIKLxgx9OPEFkDoH
	 Q4GhtBSOP5MOwjAfSLnEaD5FvD2YRmV6/77pUStUQIXFUfk1ft1HftrMD0gRtDmjhcKt/
	 Jrij1GzVcHo6kr4ejyXGhXmJ7ocyZkwLi7BfTQuq/V1a15hesjPyhisDdbApTanfbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vwtEX2mOdM9akFIcVEoanHjL2OaUYWqL0x99XLD6lWI=;
	b=jlCUEh/rHW+8GSUN0mgbRLda0Wqf+cNkLJ9ASlaa+e6vQ4BqC++WqYDDuaAPGVMEGOzX
	 eQ6tun71YpMX5GWcjIkh9sUjKQ8o5ULzBWD7zQZXuWqf1Fm0YvKWvLjBZagp4Y1C13hR+
	 Bxr2EBbaESmQF7KNOAD2xYkaAfmWf+NzmfdGUN0yojzHLd2nqLWSIhyQs9g7bxlzSEdFk
	 Ju8sEGPMqgFLdU7aAuAQs5JsVXynw3qbnJW+PLYQ/Ep5Bq48LX6usFHh9t9JeXOaVpohj
	 +Eek/TciZ2Q6KPzs3MOATEHfFpFHC70iWB/Qa21zNEYUAXBzvrKSVAbsEJL4csesPag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MVv+0Vw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812A4606A33C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 19:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVv+0Vw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE121F00A06;
	Fri,  4 Dec 2026 19:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411232;
	bh=vwtEX2mOdM9akFIcVEoanHjL2OaUYWqL0x99XLD6lWI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MVv+0Vw/iUzXXrnh3JAE1sliLgxPxXcIMpFdY9ImRXOHf2EFo5PK5Z3ny77e92SGM
	 twgrdgo49DCub65W6NXp39Rw2XI8VIdBXaJKBhtZvj5UAqF33XpO0BlCeGmELwi0V4
	 TjnYMFzl7ZsNp282ZwezFgtwcXxtt8pkNEAS94H2IVWOyhOZBn7TY4cg12y3hTBsWS
	 M67MzTfpftEm2wkkBLVFQhfkonQpyH+yxCJZoFOrgqEXQ51jarIzpy8ztIOsVTk2Zo
	 bOAZ3gB6q+mxKDC3itylJo8YWJjh6h8EbpwbhQxU516t6bG5W1srvWvfqOpwajPT30
	 GaPW50BoVW+Jw==
Message-ID: <sashiko-outbox-250498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/17] RISC-V: KVM: Flush TLBs *before* dropping
 mmu_lock, e.g. when yielding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261204175930.2154542-6-pbonzini@redhat.com>
References: <20261204175930.2154542-1-pbonzini@redhat.com>
 <20261204175930.2154542-6-pbonzini@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 19:07:11 +0000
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
- [Medium] kvm/riscv: kvm_riscv_gstage_unmap_range() does not advance
  start after flush
--

commit ccd2570d983889b3cd09f172411aa813f45757db
Author: Kyle Zeng <kylebot@openai.com>

RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding

This commit flushes remote TLBs before dropping mmu_lock when yielding in
kvm_riscv_gstage_unmap_range(), and moves the remote TLB flush inside
mmu_lock in kvm_arch_flush_shadow_memslot().

Link: https://patch.msgid.link/20261119172647.64295-2-seanjc@google.com

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index e5002cb9cbef1..30acca91bdbe8 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -449,8 +449,15 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
*gstage,
>  		 * If the range is too large, release the kvm->mmu_lock
>  		 * to prevent starvation and lockup detector warnings.
>  		 */
> -		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < e=
nd)
> +		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < e=
nd &&
> +		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
> +			if (flush) {
> +				kvm_flush_remote_tlbs_range(gstage->kvm, start >> PAGE_SHIFT,
> +							    (addr - start) >> PAGE_SHIFT);
> +				flush =3D false;
> +			}
>  			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
> +		}

[Severity: Medium]
Should start be advanced to addr after flushing here?

When kvm_unmap_gfn_range() yields multiple times over a large range, leaving
start unchanged re-flushes the cumulative [start, addr) range on each yield.

In kvm_riscv_local_hfence_gvma_vmid_gpa(), that repeats per-page flushes for
already-invalidated pages and, once (addr - start) exceeds PTRS_PER_PTE
pages (2 MiB on RV64), permanently falls back to
kvm_riscv_local_hfence_gvma_vmid_all() on every subsequent yield.

mmu_split_huge_pages() advances last_flush_gfn after each pre-yield flush to
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204175930.2154=
542-1-pbonzini@redhat.com?part=3D5
