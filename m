Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285046;
	b=iYX0wEnGkXjBzf7qvCB9diiGwWxdLMHAZHCogYwQ62MovF5HNVXgEfYhVHA/v4zutwuW
	 aP27qctNFLY5rkRnHh0tNQF1JiAziAgl0Z7+txaAjMMmDUcuBPzAFMrlCxZRnk86N22J4
	 zT/qRGJk33hmiYcVv+1T7ZNiFGOQB6s0pm8tgSoEVTY3iuOkOp+Jz0AxPZ/iIA3uNPDA2
	 ASDEj28GmeILajDEkLflc8kvSfsRHzUVvuycP7xUriVw73NKi8zE+hy6hhddAN0ySp9LF
	 uQlt1Vr0EHQV+6tupTtbr/cnwPLYoWjNBUvTKquds1UXZ0GbMa4AOT2ApASj8NSMbNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1pB6VuBNHlnu9ge+w4TJoat1xLEyo5L3/oN3NaoTN3w=;
	b=cV7mcW07Ye6Z4QTmY27fguZOvkrm+qBxrlpAt25wEWoK8cP3QeSleTNnoW4/j5m9jRnw
	 aBcLHcFUum+E8VQfWJLZ9jfYIMAfJLykV7GOREX6VJM25i7F1gQWEK8s3zzhtwXE5Rz0a
	 w4iba2/Mg48m4WhU7OgUqENF2daPZYvoRssBEl0uAn1zPzZB7sTi2idmMY3d0spEi24tH
	 Dqhe6bdRgNLtNLqpuMXXN+K45d0ZA6nNkmg1nCmte5w8nbGov7uh5d8GySopSebSSJ8vp
	 GxGzmlxiWSUo2hdgh6HB4bucXNsxp/SGLsNuSYLopmAnDIaHJWThTn6LwLZtT+uPWuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9lEvWRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7986E606A330
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 08:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9lEvWRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013FC1F00893;
	Thu,  3 Dec 2026 08:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285046;
	bh=1pB6VuBNHlnu9ge+w4TJoat1xLEyo5L3/oN3NaoTN3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9lEvWRzShuiTXg+zQJ3+uDNUG/MsaQLU68+tqkC/Yfmx0fDEPWSyVq0bobVrmqVF
	 sODZGCK3Yh2opB+kFRiqUR5At5UU9gNidQllGbF+JvCzE8jTy/U27uc49nY5WohOyT
	 hgDeAGBzxCh6sujBnYsu9Afm3nSjBE3l0JvlD5SDhiO6WxKZJxsbkP6OklvyBYZtCY
	 kxDGHsvUP7xTfG8TWI0fV5hu+712GR6CQJ1hHybmhfRdhttVhDnPahuVunO+RVo52Z
	 yVB375FE9uz3mt2Q1CzAgY3/2vmM50zZrbil/E3NxrE1P2N76CkrtvI8oGjGzzX8s9
	 bMtzbZIcKgDAQ==
Message-ID: <sashiko-outbox-247334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] KVM: riscv: Allow rescheduling during G-stage unmap
 and teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Can Qi" <qican5708@163.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OktFUk5FTCBWSVJUVUFMIE1BQ0hJTkUgRk9SIFJJU0Mt?=
 =?utf-8?b?ViAoS1ZNL3Jpc2N2KQ==?= <kvm@vger.kernel.org>
In-Reply-To: <20261203073501.17161-1-qican5708@163.com>
References: <20261203073501.17161-1-qican5708@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 08:04:05 +0000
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
- [Medium] KVM: riscv: PMD yield flushes hit hfence_queue and per-page
  loop
--

commit a9cf70d57632be8dd08b712ee49dab08ded702eb
Author: Can Qi <qican5708@163.com>

KVM: riscv: Allow rescheduling during G-stage unmap and teardown

This commit chunks sleepable G-stage unmaps in PMD-sized spans so mmu_lock
can be dropped between batches, and detaches the G-stage root before
recursively freeing page tables outside mmu_lock.

> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index e92d564f9c778..29f5de42fa371 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -85,20 +85,56 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa,=
 phys_addr_t hpa,
>  	return ret;
>  }
> =20
> -void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
> +/*
> + * Process one PMD-sized span at a time, so base-page mappings cannot
> + * hold mmu_lock for an entire large memslot when rescheduling is needed.
> + * Keep one batch of invalidations for as long as the write lock is held.
> + */
> +static void mmu_unmap_range(struct kvm *kvm, gpa_t addr, gpa_t end, bool=
 may_block)
>  {
> -	struct kvm_gstage gstage;
> -	bool flush;
> +	gfn_t batch_start =3D addr >> PAGE_SHIFT;
> +	bool flush =3D false;
> =20
> -	kvm_riscv_gstage_init(&gstage, kvm);
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> =20
> -	write_lock(&kvm->mmu_lock);
> -	flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> -	write_unlock(&kvm->mmu_lock);
> +	while (addr < end) {
> +		gpa_t chunk_end =3D may_block ? min(end, ALIGN(addr + 1, PMD_SIZE)) : =
end;
> +		struct kvm_gstage gstage;
> +		gfn_t next_gfn;
> +		s64 next;
> +
> +		/* Teardown can detach the root while the lock is dropped. */
> +		kvm_riscv_gstage_init(&gstage, kvm);
> +		if (!gstage.pgd)
> +			break;
> +
> +		next =3D kvm_riscv_gstage_unmap_range(&gstage, addr, end, chunk_end, &=
flush);
> +		if (WARN_ON_ONCE(next < 0))
> +			break;
> +
> +		addr =3D next;
> +		if (!may_block || addr =3D=3D end ||
> +		    !(need_resched() || rwlock_needbreak(&kvm->mmu_lock)))
> +			continue;
> +
> +		/* A concurrent invalidator must not miss PTEs we have cleared. */
> +		next_gfn =3D addr >> PAGE_SHIFT;
> +		if (flush)
> +			kvm_flush_remote_tlbs_range(kvm, batch_start, next_gfn - batch_start);
> +		flush =3D false;
> +		batch_start =3D next_gfn;
> +		cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}

[Severity: Medium]
Can yielding after a single PMD chunk trigger per-page HFENCE.GVMA loops
and overflow the vCPU hfence_queue?

When kvm_arch_flush_shadow_memslot() removes a large populated memslot
under mmu_lock contention, mmu_unmap_range() can yield after one PMD_SIZE
chunk and call kvm_flush_remote_tlbs_range() for PTRS_PER_PTE pages (512
on RV64, 1024 on RV32) while holding write_lock(&kvm->mmu_lock).

kvm_riscv_local_hfence_gvma_vmid_gpa() only falls back to a full-VMID
flush when the page count exceeds PTRS_PER_PTE:

arch/riscv/kvm/tlb.c:kvm_riscv_local_hfence_gvma_vmid_gpa() {
    ...
	if (PTRS_PER_PTE < (gpsz >> order)) {
		kvm_riscv_local_hfence_gvma_vmid_all(vmid);
		return;
	}
    ...
}

Because a single PMD spans exactly PTRS_PER_PTE pages, each yield runs
512 (RV64) or 1024 (RV32) per-page HFENCE.GVMA instructions per remote
vCPU synchronously under mmu_lock, instead of one full-VMID flush.

Each yield also enqueues an entry in every vCPU's 64-entry hfence_queue.
Even after 64 yields overflow into KVM_REQ_TLB_FLUSH,
kvm_riscv_check_vcpu_requests() still drains all 64 entries after the full
flush, running 32,768 (RV64) or 65,536 (RV32) redundant HFENCE.GVMA calls.

Using kvm_flush_remote_tlbs() before yielding would coalesce into a single
KVM_REQ_TLB_FLUSH and avoid both the per-page loop and hfence_queue growth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203073501.1716=
1-1-qican5708@163.com?part=3D1
