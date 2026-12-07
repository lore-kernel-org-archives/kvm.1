Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626122;
	b=uuMBMJNpTdk2C3sEFzlI6SfzaTC3fhzCpQ1RC7DdHhDKz67CayPqjE2Q+YBNkoCpoFmK
	 1e9GYHsutIN6jE8B28gKOHWJCf9weI0+IJWeQog2/L4lyhuX15mNiz8o1l9c8qnJBwI8T
	 ZKidwPE8+mLAKRJRg4+l1gEq1SkirSKeZa+8rheO4Nzf7uqPQOcrbXyGWySPyQ6vmXbWD
	 a00hBYBDrPUd8Ltx6dk5liL5hi9FjzpjQ37R1H+EUlhCSUKgsmqcB8A3wH8qvMDMphLV2
	 6QzF65HAYr5mh9IzcGT2BD5f/yBfufp5fiPdrX4s8Slq7lAeh0+/K657KjzT69tJdMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Sgk1Wv/A3EO8zItBLViyZNI4SLCtuGt18f5Ojd8NB9U=;
	b=ae6GokxW5SqpcJQszNSCyqCX1F4VanD5mADxxWY2pQxOx0zMrNuV8x4ETfdsfV51J+ks
	 bVAfOCYgi/T1bvk+uSX/dDd1HnPqWjVb5muK5bZ0rrrVc/ZEYbcZfOL63yzzTbARJbjwQ
	 CZj/IvKLAB5KU1x1Uu/fWKd6+zMeFEeLLX3ebEtc8ZDHYMLtLvLO5VtSyMGkZx1zdMyWb
	 HPZQ7Pef916/m0VslwVtTnRrGHI0koug4bgblJEswXcMcx5cfiNDKkMD3j/xA/HPAYwWi
	 /MGh4f+kHAlt05ndUEma+PIkwUhegECVKpP4aY26rFucj47gA52xdd492dezBsM1nrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAHZTQ6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A27606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAHZTQ6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944311F0093B;
	Mon,  7 Dec 2026 06:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626121;
	bh=Sgk1Wv/A3EO8zItBLViyZNI4SLCtuGt18f5Ojd8NB9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CAHZTQ6F5SXAswme0J1DibIaB+lxIS4HOZWd6Qks/gQXoiwtyfE1tNZCxLCrwT+Uw
	 ys1vb/mio+OhnmTHmGKDLoqqJfWXgaPi4stuD72/6NESv1piQ56jD8rZrhUebHNLTi
	 mPv7fJxm2lcVUUHx/ZG+IivyVfefwkHBXUXcGhPNUfg4hp168evM8GJ7doJBcXIPlV
	 tRe1Iqt70RTvdZlHs3kobkVbJOIVQz0IJeIM0alHvV4jgEa4Ey6KCKTqFM16ZiNR9x
	 4lt+UjDXQzb+VLCUQtpJHifu9IoSqw4AXtLxMMy05N2tge38sTNjXDBPrRdnzw9r5Q
	 pa5RcCTg45/4A==
Message-ID: <sashiko-outbox-253418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] KVM: nVMX: Check the event injected into the HLT
 state on nested VM-Enter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zihui Guo" <youzih27@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261207063522.3605425-4-youzih27@gmail.com>
References: <20261207063522.3605425-1-youzih27@gmail.com>
 <20261207063522.3605425-4-youzih27@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:48:41 +0000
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
- [Low] KVM: nVMX: inaccurate vmcs02 sync claim in
  nested_check_guest_non_reg_state()
--

commit 3dd6d53efc88ad8b845ed476171496c50d591faa
Author: Zihui Guo <youzih27@gmail.com>

KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter

This commit adds a nested VM-entry consistency check rejecting injected
events not allowed in the HLT activity state when a nested run is pending.

> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
> index fe7dce3879b87..af6d9f64f9202 100644
> --- a/arch/x86/kvm/vmx/nested.c
> +++ b/arch/x86/kvm/vmx/nested.c

[ ... ]

> @@ -3293,6 +3312,18 @@ static int nested_check_guest_non_reg_state(struct=
 vmcs12 *vmcs12)
>  	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) !=3D 0))
>  		return -EINVAL;
> =20
> +	/*
> +	 * The valid bit of vm_entry_intr_info_field stays set until the next
> +	 * nested VM-Exit, while the activity state is synced from vmcs02 when
> +	 * nested state is saved. Check the injected event only on VM-Enter,
> +	 * not when restoring an L2 that halted after the event was delivered.
> +	 */

[Severity: Low]
This comment and the commit message state that vmcs12->guest_activity_state
is synced from vmcs02 when nested state is saved, whereas
sync_vmcs02_to_vmcs12() derives it from vcpu->arch.mp_state.

Should both the comment and the commit message say vcpu->arch.mp_state
instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207063522.3605=
425-1-youzih27@gmail.com?part=3D3
