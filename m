Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564989;
	b=CEhPfz+y4jD1eTSDH87m4RWyZOLjmXHdgMU7J6qMZdGPABJYHCSXi5BENj60z4gbfENI
	 wrPlQBb+tUU4WBI6bYF5gxljduU9kM5AabO+nsZ3x3J3GtrixqNKjHyE7EIeVEHZDMbzR
	 sjpEtEQ8kJM9PYurzaZIWSo1Ujg+Yasms50/+00GElu8I83iEvfeXGO6Ck+g+TwaAg2jT
	 trv9hJJwYOHvzTjfNCm/9Ae52SvJ29M2EvEf3rtn8nfDE+0pgrdoZmsovOkOl0ot9u+oP
	 ZWHt6Mli1OpsfpOihkNkCIy8rdEdeNaQ1nNiNjgPrtKT9Tji9bm6/sZVjNd+hU0M4Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EkRvl4voEwnEJ8kB4wQvR5LHzv45QfhyafRW83L5Zoc=;
	b=ipe5cAKvKYfhH7MzPN21O6GVp7CvDwNXCmMMTb4kL4Wae5zTbtW2MbRuQb/4zYItwIm1
	 3SmY4reQtXvHFMVvd+i3r8ydFn2VAFtoAT/5hNr84vJo/oarUTJ4sESO3t+JzzTz/wsIv
	 B3OulpxE4f00dRAm5yOxr+sX9J8nRatjEc5nVgbnuiQaaMOiDyvFvGm364gu2iijRyLUH
	 DcRQc/IrtX+miVkIub9BP0Mvxl/Lph6e6vPwCbbLYO7sKzO+WVsiaGWYFN/AYErgD+0Rl
	 tblg6qne1Qzy4Dk62TgfSWnKSwn0kNs5BtANRGROPMZMgL11rJTnJqteqsvw+Wo60SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxLRuEa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E847606A335
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 13:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxLRuEa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0A31F0093B;
	Sun,  6 Dec 2026 13:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796564989;
	bh=EkRvl4voEwnEJ8kB4wQvR5LHzv45QfhyafRW83L5Zoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MxLRuEa++9Fnh8fuDxuCvcQEVxjOWFHowKFY9UpYQxYQB7Jg/vbdMUAkoPdBoM74e
	 PM+HJIRtkfxSE/FyzuR7L+4Lg/DhphGR1yvWrE/P6t6uilIqspqSUQCFj2/wIs6tZS
	 Dx2pIz/ldVYWviXwbPFZJRMo5Pi4kmqkk70pJVoM3RF/Pgmn7IBzcwI5MP/f2q70bZ
	 k9k9nGTlb83na4QTfJS00Yk8o3zge0Y7A/8CMfzCWgtrlwR6ipeCHulvQkb1WEPAuj
	 WJQclOIMOGNcRdg1vggAe9TAykB3kdvPfwxawYYGr3vPQUckc+t+Emtd+Jph9lzl/J
	 F5jXBz/5pMmMg==
Message-ID: <sashiko-outbox-252460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anup Patel" <anup.patel@oss.qualcomm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
References: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:49:48 +0000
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
- [Medium] KVM: riscv: kvm_riscv_gstage_unmap_range() re-flushes from
  start on yield
--

commit 6023e1b516b9a431eaa208c54d199fa78cc3d1e1
Author: Kyle Zeng <kylebot@openai.com>

RISC-V: KVM: Flush TLBs before dropping mmu_lock when yielding

This commit flushes stage-2 TLBs before dropping mmu_lock when yielding
in kvm_riscv_gstage_unmap_range(), and moves the TLB flushes inside
mmu_lock in kvm_riscv_mmu_iounmap() and kvm_arch_flush_shadow_memslot().

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c19ca181..8e011fe74977a 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -480,8 +480,15 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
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
Should start be advanced to addr after kvm_flush_remote_tlbs_range()?

Because start stays at its initial value, each subsequent yield during a
large blockable unmap (such as kvm_unmap_gfn_range()) re-flushes the
cumulative range from start, re-issuing per-page fences for pages that
were already flushed.

Once (addr - start) exceeds PTRS_PER_PTE pages (2 MB on RV64),
kvm_riscv_local_hfence_gvma_vmid_gpa() falls back to
kvm_riscv_local_hfence_gvma_vmid_all(), turning every remaining yield into
a full-VMID TLB shootdown across all vCPUs.

Updating start =3D addr after flushing, as mmu_split_huge_pages() does with
last_flush_gfn, avoids re-flushing already-flushed GPAs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206132617.1644=
596-1-anup.patel@oss.qualcomm.com?part=3D1
