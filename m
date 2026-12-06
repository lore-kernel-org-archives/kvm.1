Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564620;
	b=IaeR3ze+kdf3WhJrjzgijiCx9HjpXIFaCIx7qCQkPWIEx/t3ulJ9q+a6ctqX3RCr6BUh
	 yxKgrmFqoMlT4JQeZ2s2RXWh/zgg4wIQYizR10q5PXY5lG1P11nkirR8w8tJ2USw2iSZr
	 RQQwQG14GgVf8li1Z7BUg4euE7citO48FyIwuV3LgLwysQvlcy7tmQVWfGwstb2mhwS5H
	 uZazq2HxOspIeXzjOqMygCYaYvseDagjSrVUClElBf051oOk49WMluJDLdBYZwQtJ5rEa
	 q5d9vkFdAEOdEb6yepaBKuvDsksaSZHxkrNj0XlFeNJvh1PYTTzdZepWRPWKdDeBZtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=A8nXhGDFLX6uiYKi/PsiwmTKyiFctDeUnReM2NAzGkE=;
	b=0kzRV52iEACm/JqFmFRveJaQ2pP/NWmmPYjCl0nhuulGasEfPyuPEfjTctFhBiWIoGIY
	 d6wIxrXmJTWbbsHdtYSz11HzbgPtpAHe95rBYj0cqbZ7Y6U9XON9+3U92ssAKkXlX/wL/
	 RGcVYH5leuuurE48SiO19VJUo1fmLUqHN8//5gwU8mA/HflJ5Ba62oJpTlVXw9VRFz1aR
	 3pSyNpAyBR6Z5LfclkXbsC8LenYtjDjU+lEqeI6BTa2rKjacT4FGPC4gsvIaNUnD+C6vq
	 CDguylMNWvg83cApZdbY8GhJWWfQbJcwiwLeopcGU+ZrZJ05P0APHVRKjUooBUhLXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO8YTqzH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A101606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 13:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO8YTqzH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960D71F0092B;
	Sun,  6 Dec 2026 13:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796564619;
	bh=A8nXhGDFLX6uiYKi/PsiwmTKyiFctDeUnReM2NAzGkE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OO8YTqzHGnLCllMIjtqHO7DT0afS5HK5XU7ejoxqxUXPmfabngsR5lIG9E3PUlyII
	 CMyvmirV7PUqmsKU+hGdvKN55xYEjvn/maVmDxWgSJBAAJlq7tfE8umw6Drew02u94
	 4snO1U0lk5NmLIxVMLkVSofnVrM9WhAy3AwN4qUZ1DfkOG6iH92yNIVsiMQQn7l+/J
	 YpQOPQsWYdY6lNyWdHofJV9xW8+3w5Wn6whCp8n6iOYTWFS2RxLgCsLHTrOQOKFaZa
	 lRhWhQLH6OCKwpascjEWaSPUNZIxKhN1G1EmmgEE9d62mxkGeN113cxO5KyDyFClxo
	 3TGun2J/Wh2oA==
Message-ID: <sashiko-outbox-252457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in
 kvm_riscv_gstage_unmap_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anup Patel" <anup.patel@oss.qualcomm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206132617.1644596-2-anup.patel@oss.qualcomm.com>
References: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
 <20261206132617.1644596-2-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:43:39 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] KVM: riscv: use-after-free of PGD in
  kvm_riscv_gstage_unmap_all()
- [Medium] KVM: riscv: kvm_riscv_gstage_unmap_all() fails to yield on
  Sv48x4/Sv57x4
--

commit e49f2bb55b53eb198ccefcb58dc1d8ae64a9b9c5
Author: Anup Patel <anup.patel@oss.qualcomm.com>

RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()

This commit adds a may_block parameter to kvm_riscv_gstage_unmap_all() so
it can flush remote TLBs and call cond_resched_rwlock_write() on
kvm->mmu_lock between PGD entries, and moves the final remote TLB flush in
kvm_riscv_mmu_free_pgd() under mmu_lock.

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 8e011fe74977a..bdba5e606ecad 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c

[ ... ]

> @@ -509,9 +509,18 @@ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *g=
stage)
>  	if (gstage_level_to_page_size(gstage, level, &page_size))
>  		return false;
> =20
> -	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
> +	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
>  		flush |=3D kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
>  						 level, GSTAGE_OP_CLEAR);
> +		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block &&
> +		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
> +			if (flush) {
> +				kvm_flush_remote_tlbs(gstage->kvm);
> +				flush =3D false;
> +			}
> +			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
> +		}
> +	}
> =20
>  	return flush;
>  }

[Severity: Medium]
Does checking need_resched() only at the top-level PGD loop actually yield
on Sv48x4 and Sv57x4 hosts?

On 64-bit RISC-V, kvm_riscv_gstage_mode_detect() prefers Sv57x4 (256 TiB
per PGD entry) and Sv48x4 (512 GiB per entry).  kvm_riscv_gstage_op_pte()
recursively clears and frees the entire subtree without yielding, so all
guest memory under pgd[0] is torn down before mmu_lock is ever dropped.

This preserves the long mmu_lock hold times and soft-lockup or RCU stall
risk on large VMs that this change intends to avoid.

> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index aa42876ce487e..899ce33541b82 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -838,7 +838,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  	write_lock(&kvm->mmu_lock);
>  	if (kvm->arch.pgd) {
>  		kvm_riscv_gstage_init(&gstage, kvm);
> -		flush =3D kvm_riscv_gstage_unmap_all(&gstage);
> +		flush =3D kvm_riscv_gstage_unmap_all(&gstage, true);
>  		pgd =3D READ_ONCE(kvm->arch.pgd);
>  		/*
>  		 * Keep pgd_levels unchanged for lockless walkers that already
> @@ -847,10 +847,9 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>  		WRITE_ONCE(kvm->arch.pgd, NULL);
>  		kvm->arch.pgd_phys =3D 0;
>  	}
> -	write_unlock(&kvm->mmu_lock);
> -
>  	if (flush)
>  		kvm_flush_remote_tlbs(kvm);
> +	write_unlock(&kvm->mmu_lock);
> =20
>  	if (pgd)
>  		call_rcu(&virt_to_page(pgd)->rcu_head, kvm_riscv_mmu_free_pgd_rcu);

[Severity: Critical]
Can leaving kvm->arch.pgd published across kvm_riscv_gstage_unmap_all()
cause a use-after-free of the PGD when mmu_lock is dropped?

When a VM fd is shared across two processes, exit_mmap() ->
mn_hlist_release() and kvm_destroy_vm() -> mmu_notifier_unregister() can
invoke kvm_mmu_notifier_release() -> kvm_riscv_mmu_free_pgd() concurrently
under SRCU, without holding rcu_read_lock():

CPU0                                CPU1
kvm_riscv_mmu_free_pgd()
  write_lock(&kvm->mmu_lock)
  kvm_riscv_gstage_unmap_all()
    ...
    cond_resched_rwlock_write()
      [drops mmu_lock, yields]
                                    kvm_riscv_mmu_free_pgd()
                                      write_lock(&kvm->mmu_lock)
                                      kvm_riscv_gstage_unmap_all()
                                      WRITE_ONCE(kvm->arch.pgd, NULL)
                                      write_unlock(&kvm->mmu_lock)
                                      call_rcu(..., free_pgd_rcu)
                                    [RCU grace period elapses]
                                    __free_pages(pgd)
  [reacquires mmu_lock]
  kvm_riscv_gstage_op_pte(...,
    &pgd[i], ...)  <-- use-after-free

Because CPU0 only holds SRCU and yields, a classic RCU grace period can
free the 16 KiB PGD pages before CPU0 resumes.  After reacquiring mmu_lock,
kvm_riscv_gstage_unmap_all() keeps walking its cached pgd pointer without
rechecking kvm->arch.pgd, reading and clearing freed or reallocated memory.

Taking ownership of pgd and clearing kvm->arch.pgd and kvm->arch.pgd_phys
before calling kvm_riscv_gstage_unmap_all() would prevent a second caller
from freeing the PGD while the first is still tearing it down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206132617.1644=
596-1-anup.patel@oss.qualcomm.com?part=3D2
