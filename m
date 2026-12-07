Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649045;
	b=F/prEqUsDYk/ddL/fOzTdE8B13of9Qin7lSQ+/Zevhl5CxBwcbsq4i6AYX+DkCZz6fJ4
	 s1rdy7nChN3/9EyOTi4G4zRTPGN7BAnfkWEDXb/EJaKtVtaWLvLJR4CwhF0BxRup2B0lF
	 5KSojhneCuCskJcwVNSS1kYLgYUWbLR9hFQLMBKG11iEfz2HcQsV7JHuScGPUydtmSpUJ
	 4Jc8728RLHbLDXT+vHIWWR13jFxrRymYr1/yTYy17thU0sO7eU3AzpHlQtf3liFqVPtXh
	 JVzGBjRskkgm89e5orpHPElCw/DBkx33JnGkqaKy7o5V+hM0rIehf+4RvCGqgwRxsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5YwuVWSHnB1WnF70zRV7wHZERQOUvsIKRZUq82eFoVE=;
	b=EjL+Y9zwcPt2USvzDrjyt0MGavuxgcfShm5+4vHWnqAqL/7cVYxU5eCanhu1RQr2yNTO
	 F1du3dVdW/ntC82+Jh2gyCSspLIpJIKYITBnI5MGnQVihYYaEilj4dqG1EKinnYxwjuUw
	 mmyr0xKfyo4ey3ZDHN7+WyvDg71rXx8fhHN4E33oyedD6NS9/o9XwgdQsxVBmecx3pDHs
	 HJq0YPowvb9Kb6YyHMQB24vDzrpge2JS5R5wu809WVBz3DVuAf1rdh+P0EQbbjF5Pl+nY
	 W+Ois58qTFIlzp70wIKo06gtpyATvWTGFIhCJUmt0lu0Jy2DCwgKNr24DWf16Pnnmew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EofN0uzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA758606A322
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 13:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EofN0uzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644AC1F00936;
	Mon,  7 Dec 2026 13:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649045;
	bh=5YwuVWSHnB1WnF70zRV7wHZERQOUvsIKRZUq82eFoVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EofN0uzsDyBY2qXrshriZdAxGXzCtP+AkQ1M3MUoZ1SV1agAZyIkdQZSZPUVa1oN9
	 PdwOoWU/LuTQtJpFbmECONJ5R+Ok1EkSonrcgINp7D/Z3DIKz6kiGHSg09WXNUUw/t
	 igqwgSv7w6wNA0+pHUXmHbPEiD1+13MkxzXCQ3Ax7fzpPeafUHdNSZet06XJ+ibGYD
	 5fovLY2JsMgk+xudT3acho5VPt07SZk8QYqRuoAVg3osl6Ioc4++OwYJN2WTQsI7wA
	 dobhNUADpEAYM+joCCJ18Jq8tfTmG4zv2cUlPh5msiQvPwR/PMwhupuupPLHBYQoPu
	 zWBSjy+KAwuAg==
Message-ID: <sashiko-outbox-254101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in
 kvm_riscv_gstage_unmap_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anup Patel" <anup.patel@oss.qualcomm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207121017.2781650-2-anup.patel@oss.qualcomm.com>
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
 <20261207121017.2781650-2-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:10:45 +0000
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
- [Medium] KVM: riscv: kvm_riscv_gstage_unmap_all() yields only per
  top-level PGD entry
--

commit 750338f134c603db7d3e21ce33c2bc8b822411fa
Author: Anup Patel <anup.patel@oss.qualcomm.com>

RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()

This commit adds a yield and TLB flush check to kvm_riscv_gstage_unmap_all()
so it can drop kvm->mmu_lock while tearing down a G-stage page table.  It
also detaches kvm->arch.pgd and kvm->arch.pgd_phys under mmu_lock before
calling kvm_riscv_gstage_unmap_all().

> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index c9641cf5d62eb..8aba426a32908 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c

[ ... ]

> @@ -517,9 +517,23 @@ bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *g=
stage)
>  	if (gstage_level_to_page_size(gstage, level, &page_size))
>  		return false;
> =20
> -	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++)
> +	for (i =3D 0; i < kvm_riscv_gstage_pgd_size / sizeof(pte_t); i++) {
>  		flush |=3D kvm_riscv_gstage_op_pte(gstage, i * page_size, &pgd[i],
>  						 level, GSTAGE_OP_CLEAR);
> +		if (gstage->flush_tlbs && gstage->yield && may_block &&
> +		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
> +			if (flush) {
> +				gstage->flush_tlbs(gstage->kvm);
> +				flush =3D false;
> +			}
> +			gstage->yield(gstage->kvm);
> +		}
> +	}

[Severity: Medium]
Can kvm_riscv_gstage_unmap_all() still hold kvm->mmu_lock across the entire
teardown on Sv48x4 and Sv57x4?

The yield check runs only once per top-level PGD entry after
kvm_riscv_gstage_op_pte() has recursively cleared the whole subtree under
pgd[i] without yielding.  On 64-bit hosts, kvm_riscv_gstage_mode_detect()
prefers Sv57x4 and Sv48x4, where one PGD entry covers 256 TiB or 512 GiB.

For any VM with guest physical memory below 512 GiB on Sv48x4 (or 256 TiB
on Sv57x4), all mappings sit under pgd[0], so the full teardown runs in one
uninterrupted write_lock(&kvm->mmu_lock) critical section.  Destroying a VM
with large 4 KiB-mapped RAM can still cause softlockups or RCU stalls.

Yielding at a finer granularity inside the page-table walk (such as PMD or
PUD boundaries), or releasing kvm->mmu_lock after detaching the PGD and
flushing TLBs to use cond_resched() locklessly, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121017.2781=
650-1-anup.patel@oss.qualcomm.com?part=3D2
