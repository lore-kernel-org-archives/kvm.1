Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757573;
	b=bNITf4UBZsRCjOd6Hoshy+CNTcgWRKSD5kg/FpiKLS8u9fpXIlnmUBbNaQo87W+p0Hb3
	 cH/5I32+7a3D0e49yuuaypG53Y8Zn3uAWjoTN4yVCt9SvLfxVYegiljUYxFoyjiZUlm6c
	 y2pNpiN+iCBa7o2eVmgM/FGdF8fbpp8IZEQY1907Yi494eFNfBpe8clLCBddfVeyQelYT
	 +8E+UW+2RoZMiLp1jJTDDP/i4PrXDkk/VpWLBvldizDHDBXkXqJJ9jtzeF/9nPQrMJPPV
	 NaKu3KGud9KW6XZuzkfTnHRNnjqE5dr4BWtnQ0TGWg7T+ajJ8dnqX/vAP82pOXBqY3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cgrSibo6an9AbaR1LuuhIGL09zdugMHxG4wQL3q6hIs=;
	b=D27fVGBJlUGcoGbvNVCt28Au38/iQ/gWh9u5/oNQSBh7mWD+0q5dg/tKXSAjc1gFALQ1
	 fEVSD7jxPqWhl/CSOiioxOgjMCl8CAzD0Is/0odeeTl0E5+pJ6bEGvSzvqLrNTQmor1gh
	 2Rx2dNz0U/vB3lc4gKaufxXaKW4yA9Rirni9FMSwewhMK212vubWrOeOZj+I0JqvLXCzK
	 9lnbp0k2dtDiEzwJp7wHlSji3URoYvdbOwoPcX8bv5Y2rwdZOGxlnuClhzH/0NXk9U0zo
	 JJwg/yWYgfvYwJFCF55eeE3ZuoFnBdU6PTLHu1YUbkeENSq5+TJ8wVm7LM/nEVIAC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvL06jGd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D16606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvL06jGd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532511F0092B;
	Tue,  8 Dec 2026 19:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757573;
	bh=cgrSibo6an9AbaR1LuuhIGL09zdugMHxG4wQL3q6hIs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZvL06jGdZCaaXo7XW8/cn+2yGinRKU9J75xLWLg6rW0V8OzbbB72vYrdo0v5NSiDt
	 3B/KI4Od48bu/3ZfqSv5dUp8JyAvCnfMm7vV09EY+E84dbtDsx1Ara9nA9TucWAk6o
	 fZ3ftx1rQ/DnegXwg2rg7qK5ksFdBKyvgQfJCAR5A8dBgPerB8V0szetUt9aOGWWp6
	 PfJVNOtAv4r2GzWTEUR7i9xovJvAVHNfH4r0Jq6jKK+mzu5jHuagE5zolwKxEVe0iJ
	 0gZ9G5/ShTnxGxNCzQKRLUhYfDHaavYG2bqKNfXdlR0E/dtAb/fbRwXz9nqOfFm9rh
	 sRZOKNmweaLxg==
Message-ID: <sashiko-outbox-257310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: x86: Skip kvm_mmu_new_pgd() in kvm_set_cr3() under
 nested TDP
Reply-To: sashiko-reviews@lists.linux.dev
To: nishikinor@gmail.com
Cc: kvm@vger.kernel.org
In-Reply-To: <CAAX1dv7OV0uKf1QkOveTaa1Ozf-QgEPKZJWPtsvg4T5X+rh1dg@mail.gmail.com>
References: <CAAX1dv7OV0uKf1QkOveTaa1Ozf-QgEPKZJWPtsvg4T5X+rh1dg@mail.gmail.com>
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
Date: Tue, 08 Dec 2026 19:19:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: x86: kvm_set_cr3() drops L2 CR3 updates under nested TDP
--

commit fe316905708f527c2861fb4e28cf47a836bc87f9
Author: nishikinor@gmail.com <nishikinor@gmail.com>

KVM: x86: Skip kvm_mmu_new_pgd() in kvm_set_cr3() under nested TDP

This commit skips kvm_mmu_new_pgd() in kvm_set_cr3() when
mmu_is_nested(vcpu) is true, so L2's CR3 is not passed to fast_pgd_switch()
on guest_mmu under nested TDP.

> diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
> index 3621f1a47d379..a71d33ff0cd1c 100644
> --- a/arch/x86/kvm/regs.c
> +++ b/arch/x86/kvm/regs.c
> @@ -336,7 +336,7 @@ int kvm_set_cr3(struct kvm_vcpu *vcpu, unsigned long =
cr3)
>  	if (is_pae_paging(vcpu) && !load_pdptrs(vcpu, cr3))
>  		return 1;
> =20
> -	if (cr3 !=3D kvm_read_cr3(vcpu))
> +	if (cr3 !=3D kvm_read_cr3(vcpu) && !mmu_is_nested(vcpu))
>  		kvm_mmu_new_pgd(vcpu, cr3);
> =20
>  	vcpu->arch.cr3 =3D cr3;

[Severity: High]
Does skipping kvm_mmu_new_pgd() here drop non-PAE L2 CR3 updates under
nested TDP?

When mmu_is_nested(vcpu) is true and PAE paging is not active,
load_pdptrs() does not run, guest_mmu.root.hpa stays valid, and
KVM_REQ_LOAD_MMU_PGD is never requested.  In vcpu_enter_guest(),
kvm_mmu_reload() then returns early and kvm_mmu_load_pgd() is skipped.

Because svm_load_mmu_pgd() and vmx_load_mmu_pgd() are the only runtime
paths that flush vcpu->arch.cr3 to vmcb->save.cr3 or vmcs.GUEST_CR3, an
L0-emulated 32-bit task switch in L2 resumes execution on the stale page
tables, and the next VM-Exit reverts vcpu->arch.cr3 back to the stale CR3.

Requesting KVM_REQ_LOAD_MMU_PGD when cr3 !=3D kvm_read_cr3(vcpu) and
mmu_is_nested(vcpu) is true would ensure the new CR3 is synced to hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAAX1dv7OV0uKf1QkOv=
eTaa1Ozf-QgEPKZJWPtsvg4T5X+rh1dg@mail.gmail.com?part=3D1
