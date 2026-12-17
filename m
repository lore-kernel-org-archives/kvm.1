Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529811;
	b=M+UpuWKETvX4btodfHKKKOg5meMw0LkdxrknA08MQBJndoVvxHmM5ttACW6wNep/eNO1
	 2wpY+Mfj11JmHeziqVea+ir1pX0SCafle1B9fuTP8tDYsSa1596mRMtBYMUuIAJDzxUJk
	 JxNUqiJybHb8Zq8gyBarfiftGyTvljY82LGZP1fuKoDtK1cRvhKI2kFN6M5w+2KA559h6
	 omRjp8gW0xP7QNm6FoMxwmb64L0Zlbh2dILRubIgIvDf7su/PHNLmwaDuX73yVeM3mRj5
	 zZpWs/1LoLpgo1xLxizxDiV6MYAAJqy1JDtJIr/BqK1iXcDsghFL96am6qlx48aye6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
	b=tBL8RWTHbMWgXMBokyNenuxLGUg+6IX3VmPZD6o5mubtoSsux6rVnK6/V0yeFfsJ8Kez
	 WgCrQuEI0NY3+BzBhOXhMDEdVHYRuKLgye8cGQkheMyfrHvI4JJYzg+LETbVDBwAuh893
	 5RlIH3KtSrThlCix6VTcZgpkfxZenbD00UZstJxFLWYWv2HGv1zzK+vFh3SAhcWSpblNd
	 BrtFobKEULaGEGYD5dTpbhR7wTVR8ID5RNsmmCLaB1ga3rU4e15oA5d7sMjhaoDrLOZVS
	 zXqVq2+1OJTKc06g0Jz3BWGyHB+nqCH/7zJ+86vYX7l/gyk5mXhNeQ5qHxQZ2b8mCUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=muAREHq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3231E606A337
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3231E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=muAREHq2
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5605ae666fcso35391cf.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 09:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529810; cv=none;
        d=google.com; s=arc-20260327;
        b=jvrbxJ9j7CMiajYgREtCi4uZqUIkIaZ4hsH+C3yEDuVX9x/EmLHUGsd/SC6JcMruCV
         7AClIxDulrnR/dtVy1Sq8CuP/hiy9a46MHiTJBTxCfa/GHCEHaHQEEbLnV/GVnnr7a5/
         x4igstyW0fnDTRJi7vCflkcWrp9loyTvDXG+IKjjMoHH3ERNFxUbQylI1aR9wsVokMqd
         YpxZzwDeo6jXppeQmDX2lIdQ9/QWCbx9cJnOtq64+coSCoC15VMqYwuW8CMRk9fVez48
         74wopyMGTqHaCz3FYxs6KUks3x+ENZO312BUh0L6f8N+XAdrtlfk82swqAOC5+RtRVbG
         WFHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        fh=mxYZZbkWI1gCWlVeHkSDPxpyWnYV0+zl1JaEgoeFOHg=;
        b=qWUcbj+movwLWCFCQUm9vbMN++t14YM7LL+H/zbglJy2qqPi1rCL/itDvb4KtThMp4
         TlLBBWdoJ0KnmOtvOd/shcROZ8BzTaBRsgvH6qtntewXV8mXsA6S++IoZ9sOTxdqvtvd
         MhV9LowmVa9Kb/+p9TJquHGrNu0UBhrpO75ikgLcxLwmcojsyx2n/welCQ652rAqXInq
         X9lZxfQmAn93EpsAHhh4eoZhtqFIPLlclJSNWSMO7eaQYUrmzEcCnOO7U3+0RYCxwsjU
         utzQsw3GOnauoFJ1u///NeoNd3uwRo8AfmgNFfuoPpCe6v89m++m0ZGK9d8yZH2UOzsE
         3XMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529810; x=1798134610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        b=muAREHq2g0oqdeEWoXz6DidXUMz48v5+fHxo1qtIhiXn6AkU/CtlekT8Z9HXnFUz0M
         bWdDynY6C+sD5g9nlyg911/jqjsJe/6cb0RzlLhc1Mdcju4x/zb+qX5MR27HWYacpHwE
         g2KNqcdx3p0tk/QEq6cFV6X3g2114MKYRBIsZnKWZn4+5qbwgrHQrYKqwYeO/Ilqgm0C
         OuNQ6WVho7rOubk+V+2NwZQFX3IQwm8BYqK1zO4B9ZgEUrSa6SVrQ4plh+FdKVuGQRLP
         FeIlmLyqsjy+7FlGHgAJ6TOIyhusiH8eTd1KnSJbXe/+3TADlGToUoXLnAQKsqKdZOLd
         F8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529810; x=1798134610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ye7NELJqLVHeC/zAD3H00wKlATmqRplHP/YM9n+f4OM=;
        b=1q7WvKLo1EBopyYqJl+WAS98ilNMM/RwSD8C8spIFrozvk0kLrZhRyFlXz5XB33EAp
         SuLjkMShpG0wkhn5kTQVfS7AC3yeR/xtuB0bDiZ7/VYXzm3DZ2HIsc9Q1FgHge0fvQss
         OhsWAagNWzp86Iizra7xVo1pv4EUbS/u7/kCmAYez8z2MYz2Rq9VwBcy4zd+uoL5VPtB
         7983TKeaeU+KBa6v/+kfEI+ZUKmYgB05Anf654tu1wuHqsWXYnPp7n9NruccvLPNQQtx
         60tMzO/uPBvKov9rxTgm1JnTtdLaTtWb9YlgbdnxXm4dZcxl9pICda91k/VTlDdLT8W5
         r/xA==
X-Forwarded-Encrypted: i=1; AL+hErH2xTvppWnMD/cK6srou2hkosj93LxzolC8DZNS2FhwcBK2fqTHaC516E+FST9Icq/sLG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTqGdmFYSsWzdmu+N5+YO0cLaMoHEiqgadivWIpyhtn/r5MbZ1
	KSs7E1YuMTeV9vUTjG3uTOfAiYs9sDTQDVFWyiYmF0I6LxvjqqQj+HhHr0ZrfRSKdpA4ztk+aPK
	J0Ev1vCODpRK8S9ne4DnKu0WofdXK3KvCR++tOYQN
X-Gm-Gg: AZFdTZcqqwoyUF5XtnZbRgHGaHK97ng1tf1OAv3E2rw8xvokES8RhQcGlVQTBSbveDa
	UAAqfQlW1hn6pmQzoRnse/OToyYKEocKTeIk6fcG1yBCoj723dPmoDADzlxgOq2WTiu7W1GLtYx
	bz0Gaggk3vusYby5UC6yZb/dHLzIVpFFt2mTnj+n7fEuMwgJWCtnLlfQDBpPuqBi9zSmYIHTVkA
	fOFXNWMau97ABDial/x44lC/RmSGAp/eoYRrkPCp9hSWey64HW0uAV0JG11teKB+MDQcThA+PWz
	pzlk5TP+fVz7t7t+G94HL9z4vytpqdmpcvc9WLk6EfVU61ZBeGkQVccy1BD16DWfGLl/1qQvqfl
	v2B6CVD5pB0xiwkJ5PzIYA96Sol2MrYYgYip1s+0UXEXF4UJeyEQcVJD9bDQtVs6err30dusaHy
	bl3A==
X-Received: by 2002:ac8:6f16:0:b0:560:2717:ea68 with SMTP id
 d75a77b69052e-5605ab8d8bcmr1093921cf.9.1797529809338; Thu, 17 Dec 2026
 09:50:09 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797456751.git.avagin@google.com> <20261216225235.1537849-2-avagin@google.com>
 <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
In-Reply-To: <ayPtg-4uSI4MMwsi@seanjc-mac.roam.internal>
From: Andrei Vagin <avagin@google.com>
Date: Thu, 17 Dec 2026 09:49:55 -0800
X-Gm-Features: Aa3M54ogbJ_az9cKJA9uwwmXmTaKNxK_Wes2Z-g3JKJaZHQiDSoQUu3c1KHtT6A
Message-ID: <CAEWA0a4izUuxntpiDtd42Y=gmRk9C0oLkh-gCpp85LOcXJk2Sw@mail.gmail.com>
Subject: Re: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>, Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:11=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Wed, Dec 16, 2026, Andrei Vagin wrote:
> > A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
> > initialized for the new range (generation, hva, memslot), while ghc->gp=
a
> > and ghc->len still describe the old one. The cache looks like a valid
> > cache of the old range, but every access through it fails with -EFAULT
> > until the memslot generation changes.
> >
> > This breaks callers that use ghc->gpa to decide whether the cache has t=
o
> > be re-initialized, e.g. the nVMX VMCS link pointer cache: after a faile=
d
> > init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a vali=
d
> > VMLAUNCH/VMRESUME with the old GPA.
>
> I would much rather invalidate the GPA and HVA, e.g.
>
> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 40ad39e8b1c6..3c6f50d89953 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -3557,11 +3557,11 @@ static int __kvm_gfn_to_hva_cache_init(struct kvm=
_memslots *slots,
>
>         /* Update ghc->generation before performing any error checks. */
>         ghc->generation =3D slots->generation;
> +       ghc->gpa =3D INVALID_GPA;
> +       ghc->hva =3D KVM_HVA_ERR_BAD;

We can't clobber ghc->gpa in __kvm_gfn_to_hva_cache_init(), because
kvm_{read,write}_guest_offset_cached() pass ghc->gpa back into it on a
memslot generation mismatch.

If we decide to go this way, we will need to invalidate ghc->gpa in
kvm_gfn_to_hva_cache_init(). Yosry suggested doing that too. Please
read the comment below, maybe it will convince you that leaving *ghc
untouched is actually what most callers expect.

>
> -       if (start_gfn > end_gfn) {
> -               ghc->hva =3D KVM_HVA_ERR_BAD;
> +       if (start_gfn > end_gfn)
>                 return -EINVAL;
> -       }
>
>         /*
>          * If the requested region crosses two memslots, we still
>
> > It also breaks callers that keep using the old range after a failed ini=
t,
> > e.g. the Hyper-V VP assist page after a rejected write to MSR_KVM_PV_EO=
I_EN,
> > which shares the cache.
>
> Do we care?  If we do care, overlaying the VP assist page on the PV EOI s=
truct
> is a horrific hack that shouldn't exist, and kvm_lapic_set_pv_eoi() shoul=
d be
> responsible for restoring its cache.

It isn't just the Hyper-V VP assist page: kvm_pv_enable_async_pf(),
kvm_lapic_set_pv_eoi() (even for plain MSR_KVM_PV_EOI_EN), and
kvm_lapic_set_vapic_addr() all leave their state unchanged on a failed
kvm_gfn_to_hva_cache_init() and continue using the previously active
cache. In all cases, they follow the same idea that a failing operation
shouldn't silently break an already-enabled feature.

With the current change, no callers need to be modified. Invalidating
ghc on failure would require updating multiple callers to preserve or
restore their caches, which feels like a clue that it isn't what callers
actually expect (regardless of what was originally intended :)).

I don't have a strong opinion here and am ready to rework the patch if
you think invalidating on failure is the better approach.

Thanks,
Andrei
