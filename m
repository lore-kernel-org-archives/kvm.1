Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462437;
	b=dEG1P44vauH9Qo9VbcI4yS5oGSp3qXl93ONqmUZLYInxi9vse++v9leVvp3uuWX0pg6v
	 rF3dEmb/d1YL3LMi37yAmfvVTAKPASlTrTKD2vNUJGhG2ROSddsK+SkoA3Od355ff3Bf7
	 Y5Pyx1w1oMqW1hc9o/l0esp+N6BMhygTMfO/CtaYV/xEBfZxYBWQtJFGvhSxuZr9LlI0m
	 N9qOlBT1qVxkXHy8JGwNujLFqf2D4HiCq8iq5/dfLtLvfsCHoGOidF3au7kk/tuLZGbc9
	 oQQ1SJzdmxWTqaYbd6Yl0zqbDKjuPkAqjFVnVuGV75Jky059YxNYdV+46TZRmyyMPow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DcbD30M+Ny3Xs0DzIochgdSjHI3qhc2qGl4Jnes79AI=;
	b=VHLceJ8zmvqXqGjflkG3XRjZRvCo2H1r337FiZFmSExPZx0DyXEnlocmDGeNphs7HMIo
	 /LzPFMTfBMbAzCyC7wvsSdzqOKQZdBJp7SXSUSZenMLBa4ah5v6dM4L2ywedvpjXpcccg
	 s3dPbQDnsYeLtdhs/ci35KkxbBX6iRlIMAyQKu/TPicQWbh1t/pK0DbpXnx41JWtwBdd1
	 8zrSKAZ+ruFELqZnv2PDFLRNQsF0yful0KihWMEq8g/9e/+Vo5uUwrszkpl61DU6osXFg
	 TczlnwfclHs2BlZFcte1lYjzAlKSK644sBQpXWTslwddwTGjoFn0Wm10LMzEHOmFJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGQ4IWjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3FE606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 23:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGQ4IWjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8552F1F00936;
	Wed, 16 Dec 2026 23:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797462437;
	bh=DcbD30M+Ny3Xs0DzIochgdSjHI3qhc2qGl4Jnes79AI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FGQ4IWjrHoGF1laYyk5haeEzHeSNCW9pnWbh3VaKKlPfsVIgvHqcTHRGvePrpKnFY
	 3dteP9BDTORjDMZab8erNChR7hJ+kCcnf3QRqbjyi5QiobXNHO5454oAwiOonK0lQa
	 0dZQQV+Uuw04XUEYYTiFO4nv6uhJRKZtjIC+MlWajILmnIvKfzsAPPUskdudvbtPge
	 oyDzn3gTF0j6zVbbAjFbXYVoMc+AYbzfVX0PhY6rJ5y3YHpjDm1ObqByDxK0u75fAO
	 pn+ZKaFyHziSxStshWaboat9uXSA+3XW9RBrUbpp/zn04idomP0H+bQDXvl4Q1CjGt
	 eyMQfeyWbY32w==
Message-ID: <sashiko-outbox-274148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] LoongArch: KVM: Disable preemption while updating
 steal-time cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Vagin" <avagin@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261216225235.1537849-1-avagin@google.com>
References: <cover.1797456751.git.avagin@google.com>
 <20261216225235.1537849-1-avagin@google.com>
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
Date: Wed, 16 Dec 2026 23:07:17 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] LoongArch: KVM: missing user_access_begin() in
  kvm_update_stolen_time() [1]
--

commit 450b20eb90b6bfbd0b6e2e675cf8722713f1f382
Author: Andrei Vagin <avagin@google.com>

LoongArch: KVM: Disable preemption while updating steal-time cache

This commit disables preemption around updating and snapshotting the
steal-time gfn-to-hva cache in kvm_update_stolen_time(), and passes the
snapshotted memslot and local gpa to mark_page_dirty_in_slot().

> diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
> index 76afd386abd2d..32042e65fa122 100644
> --- a/arch/loongarch/kvm/vcpu.c
> +++ b/arch/loongarch/kvm/vcpu.c

[ ... ]

> @@ -164,15 +165,24 @@ static void kvm_update_stolen_time(struct kvm_vcpu =
*vcpu)
>  		return;
> =20
>  	gpa &=3D KVM_STEAL_PHYS_MASK;
> +	/*
> +	 * Disable preemption while updating and snapshotting @ghc so that
> +	 * kvm_sched_out() -> kvm_vcpu_set_pv_preempted() cannot observe a
> +	 * partially updated cache or invalidate it before we read its fields.
> +	 */
> +	preempt_disable();
>  	slots =3D kvm_memslots(vcpu->kvm);
>  	if (slots->generation !=3D ghc->generation || gpa !=3D ghc->gpa) {
>  		if (kvm_gfn_to_hva_cache_init(vcpu->kvm, ghc, gpa, sizeof(*st))) {
>  			ghc->gpa =3D INVALID_GPA;
> +			preempt_enable();
>  			return;
>  		}
>  	}
> -
>  	st =3D (struct kvm_steal_time __user *)ghc->hva;
> +	memslot =3D ghc->memslot;
> +	preempt_enable();
> +
>  	if (kvm_guest_has_pv_feature(vcpu, KVM_FEATURE_PREEMPT)) {
>  		unsafe_put_user(0, &st->preempted, out);
>  		vcpu->arch.st.preempted =3D 0;

[Severity: High]
This problem wasn't introduced by this patch, but should the unsafe uaccess
calls [1] in kvm_update_stolen_time() and kvm_vcpu_set_pv_preempted()
be wrapped in user_access_begin() and user_access_end()?

Both functions call unsafe_put_user() or unsafe_get_user() on st without
establishing a user-access block.  Without user_access_begin(), access_ok()
is skipped and hardware user-access protections remain active, which can
fault in the host kernel when updating guest steal time or preemption state.

[1] https://sashiko.dev/#/bug/linux-be227b2a-3d74-4818-98d3-aef23d665c6e

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797456751.gi=
t.avagin@google.com?part=3D1
