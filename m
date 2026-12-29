Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533108;
	b=Yskkm7uh0jtt7CIai7oMkyHLYrJA3JZ7WmWmwsNdRYUFHrJgMTJ+KhB9OIkPF3wAbUr5
	 06YTc66YSTzUdLHBo6ZeQPYzhBA/rJnYp4BDI7Z2ItuDnDpRWaV9F1BOJlpv56o5zpsRE
	 tiN1p6J1/ASdIYDYHmjvJOSmOEmRglDs27qYhLSk78HDv95CpXgTPCA6Uco5WnwnPhN99
	 g0fNsuqBfAO4OqUwKCAbrp0Ng6iudTHJoGCMMdOBpr0M6fsnz65/lWjt0hUheZdWA5upX
	 270/9SH90uRFR2l/VOr3XnIxsJktNg2p6JRrKqPYq0QVHx7zbrMYU2plU1hyySBxPPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BqW7edvRXNz0haIlc0n+66p8cO6fyCzk2NNApG4IS6o=;
	b=JnGbgTOX2XfpD1LTPu1XxRUGXamUTNyd00vR7ZsItcFzmNz2La9XK0vdBb9N8ftXXXG6
	 bIXa23lY99Kfy5TgX0CdyvZ8wsrLelHaV1JYVq5bonw2BUyCYBFaEyE8QppdWqT+Wt0t+
	 t/PrgJom6mVdLw2hkfKZJJLDfuWU9dEki6+RyrCikAxPVfl+bYO99mUom7REM8q2GuaYZ
	 FdGBtspFM/hHXtFGYV8DcfEsEOKGHSbR+fQFrfrEju/+Ylomdtp8fst4490ZELP0xmHQS
	 uo0G61/3fYDrlqMy6zMEJD+1zoasUP1RcU8tcyDAfcZv9YE1BAwjVo2xY6osb2YoBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VI9mNfU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E5D606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 08:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VI9mNfU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20AE1F000D9;
	Tue, 29 Dec 2026 08:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533107;
	bh=BqW7edvRXNz0haIlc0n+66p8cO6fyCzk2NNApG4IS6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VI9mNfU7vsgHj+Te1xeBngRxEyZ+25Gq9F5NIa1IEYsKCRBMVxQ9Lvr3JoRDOXtJq
	 pBo8FCzPD2I/yeD0/Yf8CuW9SNJc8XBFf5CDsEfe9UXAp6eHuFUPI9MdfkoaqnyGp2
	 YiLCUEryel7zZQd6XOmCUeet7ST/OpLZ4EZK65XgUtKL9eCftjKJlnIpbl67lwWUNt
	 sctVM8btWm7fdngPzr6YcH9vbsCf98vPXoJJ+5ji21dT2VNJzIlxV6MPR6qEU0EyhQ
	 ljukq2ZkWYto0iZNXJ+Ls2aNbgs3Ha3LbjRR/Qq0quQ1avY1yKRoOlPh2b3D/u9K1D
	 YzFStHTBpmAQA==
Message-ID: <sashiko-outbox-291279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] LoongArch: KVM: Free page table immediately in
 kvm_arch_flush_shadow_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bibo Mao" <maobibo@loongson.cn>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261229081811.3406003-6-maobibo@loongson.cn>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
 <20261229081811.3406003-6-maobibo@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 08:31:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: LoongArch: undisclosed smp_wmb() in kvm_ptw_leaf() and
  kvm_ptw_dir()
--

commit d1cd377ec71d0bd0f420212c31d679be06ca44a9
Author: Bibo Mao <maobibo@loongson.cn>

LoongArch: KVM: Free page table immediately in kvm_arch_flush_shadow_all()

This commit adds the _KVM_FLUSH_LOCKLESS flag so that
kvm_arch_flush_shadow_all() frees page table pages directly in
kvm_ptw_leaf() and kvm_ptw_dir() instead of deferring them through
ctx.list.

> diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
> index 144c5757d95d7..57a31486bf8d8 100644
> --- a/arch/loongarch/kvm/mmu.c
> +++ b/arch/loongarch/kvm/mmu.c
> @@ -203,9 +203,15 @@ static int kvm_ptw_leaf(kvm_pte_t *dir, phys_addr_t =
addr, phys_addr_t end, kvm_p
>  	if (kvm_need_flush(ctx)) {
>  		size =3D 0x1UL << (ctx->pgtable_shift + PAGE_SHIFT - 3);
>  		if (start + size =3D=3D end) {
> -			list =3D (struct list_head *)child;
> -			list_add_tail(list, &ctx->list);
> +			/* Clear page pte entries before dir entry */
> +			smp_wmb();
>  			*dir =3D ctx->invalid_ptes[ctx->level + 1];
> +
> +			if (!kvm_flush_lockless(ctx)) {
> +				list =3D (struct list_head *)child;
> +				list_add_tail(list, &ctx->list);
> +			} else
> +				free_page((unsigned long)child);
>  		}
>  	}
> =20
> @@ -247,9 +253,15 @@ static int kvm_ptw_dir(kvm_pte_t *dir, phys_addr_t a=
ddr, phys_addr_t end, kvm_pt
>  	if (kvm_need_flush(ctx)) {
>  		size =3D 0x1UL << (ctx->pgtable_shift + PAGE_SHIFT - 3);
>  		if (start + size =3D=3D end) {
> -			list =3D (struct list_head *)child;
> -			list_add_tail(list, &ctx->list);
> +			/* Clear page sub-dir entries before dir entry */
> +			smp_wmb();
>  			*dir =3D ctx->invalid_ptes[ctx->level + 1];
> +
> +			if (!kvm_flush_lockless(ctx)) {
> +				list =3D (struct list_head *)child;
> +				list_add_tail(list, &ctx->list);
> +			} else
> +				free_page((unsigned long)child);
>  		}
>  	}

[Severity: Low]
Should the smp_wmb() and reordered *dir write be part of this commit?

The commit message only mentions freeing page tables directly in
kvm_arch_flush_shadow_all(), yet both kvm_ptw_leaf() and kvm_ptw_dir()
add smp_wmb() and move *dir invalidation before list_add_tail() for all
_KVM_FLUSH_PGTABLE callers.

Because kvm_flush_range() also uses _KVM_FLUSH_PGTABLE, this silently
changes store ordering and adds a write barrier per freed table page on
the live kvm_arch_flush_shadow_memslot() path.

On the detached _KVM_FLUSH_LOCKLESS path in kvm_arch_flush_shadow_all(),
kvm->arch.pgd is already cleared under mmu_lock, so neither smp_wmb() nor
clearing *dir is needed before free_page().  If the ordering change is
needed for kvm_flush_range(), it should be split into its own commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229081811.3406=
003-1-maobibo@loongson.cn?part=3D5
