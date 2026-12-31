Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798739740;
	b=oFvCDCQQVerpBpL7Rh4Vd/CgJgkF81mM2DigJvRc9SgWux0coEHBnmhwJ7Z8+Pf+oP3Z
	 4+ZRe4bHvMP7KfajKlsXgI+wg5afeuKds3HUBxoQ5r9r/1GZ7wA0OjpBQqt8L4h6sqjYy
	 T/BPD/ew/JrL+rXdKg+VoXWQhOy9YDss8tTpIp2tx0dV6XdqlR7Iq1s10BB+gXsuwsaO2
	 mtxV5rb1nUcKSpAn4QcbuQRWFsgeeWsPEsWbq9KxtYgt8CKdthEotAQ9pUyTMr/9/BT1O
	 La2BKPwK7o/55uSp1w6/Jt2EDUMWrEA7MRgEJkBQKK97wh8gfYeP13CfRfqNPsXwUaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
	b=2Yk69/ISmnvH7I4wVWjsCuNMmg94TXJZgsPGYMhyNrNpGJXADoo4K1sD185n6m/hcUcp
	 YZVa+KekeNOmnZn5bMHZH+DNOC5br5gjSyvXOoraUJVjWMfr++3gd+wF0KkeqpIzFGoK/
	 SgNaejufqUiI+akJauOw/0EI/ZqQrtG0H4e44h32o+BoXJeHqzpYhXtqRp1Zq6X14mPlz
	 b20OF4sZdmzTEhgSvetLYS7fVqcFGcx2gKKFhN4oaGQ+mbiWS6TBBjg0Vf5xX6Jt5/BiX
	 Do/4cCwXEGb+rHQIEBQoUmQJg0SYhTjqEKFhQx4wG35hzkIFj38GKtGyUQiYGxeNnHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnhASFLN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C613E606A68B
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 17:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C613E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnhASFLN
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681dae74a85so3069931d50.1
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 09:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739739; cv=none;
        d=google.com; s=arc-20260327;
        b=bS5blpd4ruet5O1/w/ruAA3RNT0cyq4JTjPUrGna3AF98+ohCvY34/vrYHMZjt+BLE
         V/lDvkExNyeqHiCmoqUg1Ibzr4fWyDgCXYcHKMWwWTMLJZE2US+/1PGvwlqzXvyP3Fdm
         c+0l0IYu1UsBxEYK0r/gpBahM/27IYDFFOF6FAWJdZ1d4rnXrvkAmBsrTWWfOLd6gXWM
         L+7IW7Lf1x8wdMzwvdcgrqf35+Dl7faN5zcNaJAIaph0JKqg6BRlHfZjvOMW0/xC6Nan
         /YbasY8hJ8sfnCg2KzJdyWxbjqMxD8KwsUrqroMDufCArBOG5VLVVzeF5skVLMTgNBfj
         WODg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
        fh=44gyLKc39o0jVL1oljs/awI0m0f4XWg2UiKVby+dnWc=;
        b=U7QUE4U/gVMIbtMZCe3SW0aqYLz4xYCZI3swoDyjqyfxuPOgoguIBGmHf5FKDq5ySM
         QHLSDsTDWAbzuZiInTgvd1SenC8wnQq3PgBul/t6+xLFgrj5tKW6aN4uIOhPKl0Ck9cs
         ldzOHKPUkRHrlgHRcHgjGqV1FLhOjTZE9vW4VILpU88PNjJ3kZ/7iE0JvXx63+YiANGF
         3aqIPJDVKvaMVQ10vl4JD4GgCqph5umedWuHR9MJkwC9aZmY5UJcS70XK/FneGteC3e1
         azYmxqJeiPuXniWcvzEDFNWcfTQBYIjcViv03u3wbHtrdsIPijFQSOq55439V7R3mgZ6
         XIrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739739; x=1799344539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
        b=nnhASFLNpJ1rOcZe7UOz8iHWHV02g3ol+3Rr7/kdr31zT0Oe1PDBSGETHxFiH3nnrp
         Cl0akzpEXPbjeaovcLQx2PqSm2ZZpSv2brKJ6qG1rXohW1etd6hOlaCsdk83rxNAWXaE
         hpeeV+3rO+vS0jZHKiSsrML1kXqG9iX77SZVDQKt7+9dNqr2VwuAm2bpraYGxsHBDpF8
         AQ1J+boSwPUw8xzykZufRIpRMb+jNvYVBwAKbw+2twzC3Sqgnln3rCWhHjSjaW6P2u89
         3XKy91beT66toJZiwhcwZAMzy0qVgsppFkKHVj9gQcUsPNZr+lGigGXx1wiMgXT8ieug
         9PGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739739; x=1799344539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5/uu272YW7Q5Ht4w9N8upiEjxf9A25zkNl6tGakiLJE=;
        b=tm/qsEk9Cf1/vLiEByl3aFSxrTJR/0b7+70Kuytm/IQyG/j9XYZSD5yMG948QLe4DZ
         yeKekjc/OOye5Mo35OmmNyqeDaPkoBvEIJbwteRp6OvmOSnOzIzhmPdysfrh3YtI9tPk
         38DWRCoCQYEKvyTAJ4CE+pI3ZQV5mIo7Nc0YFk+Wptr4DUN7HWhJ0QeA3F3XIHN5yiIV
         ON3W5woA20OA5RgIoQgrkcL/d4Oxzv3pmaFSZhobs7P5S+Rf3hfVgJeX6oFNG4PwzY6A
         h6cy+eCR5MvvtuK/8BAz32NuEdNblyK9PqRypBR7V7Q1cPywPo3ZM8bHqOHICZhbBJwk
         T3OA==
X-Forwarded-Encrypted: i=1; AL+hErFe8uuP+5EbajFqzv7Sxds65X+kSDEAHwoeevKDuwz/P9vnqS5Jknm9wg+LI0hNPsxZT6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfEJgp1OjpfmEp9L2cYWy/SE4ubn9SxKmXl6+laNpYIHPCzYM1
	BTUC4GbcWobNLwAxlaqeOeCfc90RTnRFEiF3Nq0UdMztLQxrNgA8kQimIqqRXJhaz89R+t6hrvz
	7RNUvqedjIBbonojnKrBSQ6M0yc5IBks=
X-Gm-Gg: AZFdTZc5icQQoogWh4foE+jETlJj1hRNlBvbxHF6Raw/Y+klCaAo7r4KD85HcvoltId
	j78qt9cuRtrsOd+Io2mHEYzGx8tdLl83BO4DdfbfmBDHdSibUoFRIx8UdlSMEnN2HFguVINnnnl
	IXHLbiXjgwMXFT9+U+96Qrmq1TxmAtps3NagnCpNt5zMbQrTyaINkCbXRgRNy1Ot0Q3hyPDGeUB
	23WDNEUxVAW5MviL7Bx0/hUtRaw4q2PspDsfuKoGXfEw/SZycTBMLOvjJZWdGUfeWdqetXXkJvp
	9KeI9BaN6CmOYuuIW+w6qoEmO+Ca2aTQsZM9vCSMemdxtZVuqxSlipdPhGj7HLdde9JLqhRpkI7
	KOpgi+5md3k4RNoKNmDp0CnJsgl5rp9rK1x1c8hd7G4Izfm5J09eq5is=
X-Received: by 2002:a05:690e:4006:b0:681:f9b0:30c7 with SMTP id
 956f58d0204a3-6820eb72bc5mr10525330d50.65.1798739738779; Thu, 31 Dec 2026
 09:55:38 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-kvm-pae-root-v1-1-ryingp@gmail.com> <sashiko-outbox-293609@kernel.org>
In-Reply-To: <sashiko-outbox-293609@kernel.org>
From: "R. A. Yin" <ryingp@gmail.com>
Date: Thu, 31 Dec 2026 09:55:26 -0800
X-Gm-Features: Aa3M54qmIWLEMg3rVabGxHpwmA7Btr5Rk4NLxO0Ze8tODbUtyxDJnBP7K_cXF4E
Message-ID: <CAJZZNz17XrC2VBvCszV3pde+TGYn5Rr+Vjx7a25TRUxk0jZZBA@mail.gmail.com>
Subject: Re: [PATCH] KVM: x86/mmu: Don't reuse a root if the new MMU context
 needs PAE roots
To: sashiko-reviews@lists.linux.dev
Cc: x86@kernel.org, kvm@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 9:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: x86/mmu: inaccurate comment on 32-bit nested NPT root role
> --
>
> commit 6dcecf5ec029d241552639446f9af72b1d8846dd
> Author: R. A. Yin <ryingp@gmail.com>
>
> KVM: x86/mmu: Don't reuse a root if the new MMU context needs PAE roots
>
> This commit updates fast_pgd_switch() to free the current root and skip
> searching cached roots when the new MMU context needs a special root
> (PAE or 32-bit paging), preventing a 4-level nested NPT root from being
> reused for a PAE L1 without allocating pae_root.
>
> > diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
> > index a0d608e3fceb1..a45651e04dfa5 100644
> > --- a/arch/x86/kvm/mmu/mmu.c
> > +++ b/arch/x86/kvm/mmu/mmu.c
> > @@ -5339,13 +5339,23 @@ static bool cached_root_find_without_current(st=
ruct kvm *kvm, struct kvm_mmu *mm
> >  static bool fast_pgd_switch(struct kvm *kvm, struct kvm_mmu *mmu,
> >                           gpa_t new_pgd, union kvm_mmu_page_role new_ro=
le)
> >  {
> > +     bool special_root =3D !new_role.direct &&
> > +                         mmu->w->cpu_role.base.level < PT64_ROOT_4LEVE=
L;
> > +
> >       /*
> >        * Limit reuse to 64-bit hosts+VMs without "special" roots in ord=
er to
> > -      * avoid having to deal with PDPTEs and other complexities.
> > +      * avoid having to deal with PDPTEs and other complexities.  Chec=
k both
> > +      * the current root and the new MMU context, as the root role is =
the
> > +      * same for nested NPT with 4-level and with PAE (or 32-bit) NPTs=
, i.e.
> > +      * can't be used to detect that a special root is needed.
> >        */
>
> [Severity: Low]
> Is the comment accurate about 32-bit nested NPT having the same root
> role as 4-level nested NPT?
>
> kvm_calc_cpu_role() sets role.base.has_4_byte_gpte =3D !____is_cr4_pae(re=
gs),
> which kvm_init_shadow_npt_mmu() copies into root_role.  Only
> root_role.level is shared across 4-level, PAE, and 32-bit nested NPT;
> 32-bit nested NPT has has_4_byte_gpte set, so its full root_role differs
> from 4-level and PAE nested NPT.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-kvm-pae-=
root-v1-1-ryingp@gmail.com?part=3D1

The review is right, the comment is wrong about 32-bit nested NPT because
its root role has has_4_byte_gpte set.

It is also not exact for 4-level NPT.  On a host with 5-level paging, a
4-level L1 has passthrough set in the root role, and it is the 5-level L1
that has the same root role as a PAE L1.

The code does not depend on this, as it checks the level in cpu_role.  I
will correct the comment and the changelog in v2:

  * Limit reuse to 64-bit hosts+VMs without "special" roots in order to
  * avoid having to deal with PDPTEs and other complexities.  Check both
  * the current root and the new MMU context, as the root role can't be
  * used to detect that a special root is needed, e.g. it can be the same
  * for nested NPT with 64-bit and with PAE NPTs.

I will wait for other comments before sending it.

This reply was prepared with the help of an AI (Claude).

R. A. Yin
