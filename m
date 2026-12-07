Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633723;
	b=PxCJxdfScsffKOhhcGiXDJVglb7UgRBAyaJBb+S4hkvr+t8mPPR6owLQSfeQvirIms1f
	 UDPdiOmIEI926B91Rnx0Ss4+eR2lpYRTnC2ms6ir7Cj8ANdlVovzpcJJMW5RJvvGo3lCz
	 I/04t89GlAPUWLqdUp36VA8DRM36XqF4uJZv2wO1h5jMIwYgYyitpgEq8TDSqpTuiRvGu
	 IBC8/TipJ1lg0kvLsFYO5hpWyvvJq1dOq/ZIKV6V/zxHMpJIeNlbXIQv6X9Z3uIK9oPqW
	 tlpO/mZAIRgy3jMCT6N7juTTzorCOJZqFQj92GAdVgas2s8SAFnpcw7BxI1P1UdRerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kQbRV+OjQ601YskVX4+xUrsZDNCsDaicMSWee4NRrVk=;
	b=x+MrphCvwvs8BvD92xJJlB1lWUev4XkZH9Vc0kfj7qPQpyxzSLXIL+N/1aKV1b12OX+E
	 nRCmyEYQNEpVs4/HYcve/ps3ihTtq9PvD+wXVavYn57o9L1huYX8BH/sPT5KpIAIkAtsF
	 auB/gh+wBbz9K6peqGWyJYWAA8TveS7yyl4wr/g0gsCYbfkTjKBcP0HspJRaSO/ern9g1
	 Ps4nE1q1RXHf5RpNjPB0XwKTG+VSCxhuhS1+M1hN9PpxNiKHOYGHkO+kHWpnBOqRDbKiR
	 5kWblu724jsTMMJ5jzHjyMsMrb0ssxfDopHilXz2FFU6/3SMk/0W+J46VvDz/JpUMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsOhl2k5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE42606A321
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 08:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsOhl2k5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E951F00A07;
	Mon,  7 Dec 2026 08:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633723;
	bh=kQbRV+OjQ601YskVX4+xUrsZDNCsDaicMSWee4NRrVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NsOhl2k5bU21vvRWcV6qxPs+WZVdn5ZcsN/Fsdh2mi+pMI7jsu09FgDhuhx1wWD/y
	 9P0oEzTyXYpXLeVLhFUz4iHcWTECHMdsSBjLVdcF9j3X3Z44PAlzes82/d5oaqxTbz
	 LuM/bf6jtKiQE3IqVnKVNyQZM4IzY73u1LOeBYxOpIZkRZqtnpq/7T2vbOBWoVAI6L
	 mo6+iMg+sJkXz2Tn2PwI0Md8F9N49Xe0NhS97WVuXbp0jCMUsbr0WPsj4qbiqIGysE
	 qCV456Y9iUExrufVpQsfHw5o0m3J+IaWakDqsBlzfZc992RYKhYRQZrAM6/hwtfPYq
	 obLr6DLXkugag==
Message-ID: <sashiko-outbox-253633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anup Patel" <anup.patel@oss.qualcomm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207082740.2588686-1-anup.patel@oss.qualcomm.com>
References: <20261207082740.2588686-1-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:55:22 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] RISC-V: KVM: oversized TLB flush range in
  kvm_riscv_gstage_unmap_range()
- [Medium] KVM: riscv: unbatched per-PTE TLB flush in
  kvm_riscv_gstage_unmap_range()
- [Low] KVM: riscv: leaky kvm_gstage yield callback and dead yield
  assignments
--

commit efca40ac3a77d2ea0f84401e043f93442f486c51
Author: Kyle Zeng <kylebot@openai.com>

RISC-V: KVM: Flush TLBs before dropping mmu_lock when yielding

This commit adds flush_tlbs_range and yield callbacks to struct kvm_gstage
so kvm_riscv_gstage_unmap_range() flushes TLBs for the unmapped GPA range
before dropping kvm->mmu_lock and yielding.

> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index bff1c38121880..9a20bd7951599 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -16,6 +16,8 @@ struct kvm_gstage {
>  	unsigned long vmid;
>  	pgd_t *pgd;
>  	unsigned long pgd_levels;
> +	void (*flush_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages);
> +	void (*yield)(struct kvm *kvm);
>  };

[Severity: Low]
Is the new yield callback on struct kvm_gstage pulling its weight when
kvm_riscv_gstage_unmap_range() still hardcodes
rwlock_needbreak(&gstage->kvm->mmu_lock) right before calling
gstage->yield()?

Neither flush_tlbs_range nor yield documents its locking contract (both
expect kvm->mmu_lock held for write, and yield drops and reacquires it)
or how flush_tlbs_range interacts with KVM_GSTAGE_FLAGS_LOCAL, which
gstage_tlb_flush() still checks.

In addition, kvm_riscv_mmu_iounmap() and kvm_arch_flush_shadow_memslot()
assign gstage.yield even though both call kvm_riscv_gstage_unmap_range()
with may_block set to false, and the final fstart =3D addr assignment in
kvm_riscv_gstage_unmap_range() right before returning flush is a dead
store.

[ ... ]

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c19ca181..c9641cf5d62eb 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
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

[Severity: Medium]
Can checking rwlock_needbreak(&gstage->kvm->mmu_lock) on every 4 KiB leaf
PTE iteration trigger a synchronous broadcast IPI storm during large
blockable unmaps?

On CONFIG_PREEMPT or CONFIG_PREEMPT_LAZY kernels, any vCPU faulting
concurrently on kvm->mmu_lock makes rwlock_needbreak() true immediately.
After clearing a single 4 KiB PTE, flush_tlbs_range() issues a waiting
broadcast IPI (KVM_REQ_HFENCE with KVM_REQUEST_WAIT) while holding
write_lock(&kvm->mmu_lock).

Because kvm_riscv_mmu_map() lacks a lockless
mmu_invalidate_retry_gfn_unsafe() pre-check and retries on VM-wide
mmu_invalidate_retry(), the faulting vCPU acquires mmu_lock on yield,
immediately retries without resolving the fault, re-faults, and contends
again.  This defeats the TLB flush batching from commit 60aa6734f542
("RISC-V: KVM: Batch stage-2 TLB flushes") and can overflow non-running
vCPUs' 64-entry hfence_queue into full-VMID KVM_REQ_TLB_FLUSH fallbacks.

Chunking or batching the yield-and-flush check (for example per block
boundary or after a batch of PTEs) or adding lockless
mmu_invalidate_retry_gfn_unsafe() pre-checks in the fault paths would
avoid the per-PTE IPI storm.

> +	}
> +
> +	if (flush && gstage->flush_tlbs_range) {
> +		gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIFT,
> +					 (addr - fstart) >> PAGE_SHIFT);
> +		fstart =3D addr;
> +		flush =3D false;
>  	}

[Severity: Medium]
Can passing unclamped addr to flush_tlbs_range() overshoot the requested
unmap range and escalate small flushes into full-VMID TLB invalidations?

When the loop hits an unmapped higher-level entry, addr =3D ALIGN(addr + 1,
page_size) can advance addr past end by up to a full table-level span.
For example, unmapping two pages [0x1ff000, 0x201000) where 0x1ff000 is
mapped and 0x200000 is in an empty 2 MiB PMD advances addr to 0x400000,
passing 513 pages instead of 2.  In kvm_riscv_local_hfence_gvma_vmid_gpa(),
any range over PTRS_PER_PTE pages (512 on RV64, 1024 on RV32) falls back
to kvm_riscv_local_hfence_gvma_vmid_all(), flushing the entire VMID TLB
on every vCPU.

At the yield point above, fstart =3D addr is also only updated when flush
is true, so yielding after scanning unmapped holes leaves those empty
prefix ranges in the next flush calculation.  Clamping the post-loop end
to min(addr, end) and advancing fstart =3D addr across non-flushing yields
would keep the flush range bounded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207082740.2588=
686-1-anup.patel@oss.qualcomm.com?part=3D1
