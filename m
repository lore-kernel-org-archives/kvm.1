Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797065308;
	b=JvaAR97nNjYdPvhCURmFOhtqnsM9szuDoyHvCkKvOEQ67UbkGIl7SEMJFFjMVpJtRBuF
	 pK4MJ1p1HNmVj/8B+fXbk1X+S1oTH2ABRQI04y8ZrHKUEEmtc83oCruZA9VOcd4h6oaSE
	 RErihqdeJQX+t3vJPObChVF3fxE27t1WksBM2rdJW1myuw50DX/8YmiIbcnOssmxQBs9W
	 v58FD1XaZZ42Iha8MraPVqwv2SU7+n6OQ9SWTbMFFuU3guokoNqSpIKoAOFpOEgKDWdRU
	 X1vzzYO42h5USW3Sn9N7veBUAKtvPX56JtCel3RGhUnhHAlq+5JcdPjX8DB0lSRlgLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065308;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
	b=uJ95tY6Go+lX14jYj10IYftZH1czagfjXacGk64VfbuOi7JuR6pQgQRH+tXhBeoid+du
	 EE/Hudd3LZxTwa9Y5HdlB5Gi0s9t2WmgJRJ7OKywWXF9RuFpBtXomca9a+1VksegaVnUT
	 x4iZVEX+4enB49aU9HhNtStBAllThCDJwqaTNKC6sthHToiMTQCNvHGcgGF9u3ZRhV0Va
	 cgJMj/XUlQrII+85bvSYcDrC8clupSehOOPp+S1SMqOncYvb6BrmPU1aBrK6WOxe/A9Fg
	 8zh5NzXLjEn8FABSf2wjfhc0pv2AYWDrCBP2TfM3EQUNF9QhPRs7MRdWdikau2jYw+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zp4r9xFH;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TaQTUg7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F602606A32D
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F602606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zp4r9xFH;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TaQTUg7+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797065307;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
	b=Zp4r9xFHTpdHb8zqtTBPfM8djPyGNF34ldTEXiVA6eB05MECcqdEW0Mwq0Ohaz0e0txM9n
	I701ZZGKmN4ACqGeAZsDZT0E0uRWP4TUY+G4DlQTTUKZZUYOU2XykRRgdESOZHds91UoAK
	uAokc7vc9Y0iNp7kLzCbJwhcAmd2tF8=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-118-Eny4KJ9VNGyB8K2jzn6gKw-1; Sat, 12 Dec 2026 08:48:24 +0000
X-MC-Unique: Eny4KJ9VNGyB8K2jzn6gKw-1
X-Mimecast-MFC-AGG-ID: Eny4KJ9VNGyB8K2jzn6gKw_1797065304
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so2288928a12.2
        for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 00:48:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797065304; cv=none;
        d=google.com; s=arc-20260327;
        b=BeoPifb6iPWN5YoifwXoP4HX4tbwhf8rDU8YSTSikE45fcGTmFqxLuYSKtV6xrZfWh
         lelRt1ME9eouxrx+Y1Dod56+acIbe5AqEJybOvy/evgLH5LxbD1pKjvpZcWcGhsvNpuy
         dJIcSp/Ilru2G/tcuhslqA3Xc4MzNaEe4BRVz06rk1tLf1NXCFVB6taXlxASwwkPuCUm
         z2PBhHR9ip6UbU+QdWP2wYHQRcqULY5NvsEpZw4DXr4uAGOCZBDP3Ba+wmcaP8rN2BbT
         Y3r3Hlrncr94mTruMpMigGkm46Jy5ZafAmHddOKC1eu6RLHctQfw7L3bbXYLQlI2uVLU
         YGAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        fh=D3ZPaXeBcj0s8mJbmEBYFVZ6J8oAfAB6Jl4U4kApucQ=;
        b=UyVkYDt84AVR4q/WN0Aurz2rO8ZMrSWvvk4m4xrypGHveIMQYXRG1fRrh6L854reKb
         XbGQ6mnO5bvwWRrHohdf7dtL+89gAKkTGAOVWH8SD9KYbpSBgL+m6pVmPyj3W5O8ohvc
         rlJZNVIexQI505KoUZ0pwCZ5MbLA11wOGjZiWq52ssZD3DjSYtHRjbgGoX74WPRAjiFz
         zG4Iw0/cWZyFbaJ/O83LuQ8HFFGNfam4Nlk1pv1nGHA19YUL58AEmgRwZMQl18wt8r9P
         Z95fKfP+BIggG/IoF/YD4rWzb+9I0+ZSCR45HT/QCmbrNDVCUtvRG7yi68wkWb+PZ2Z3
         vY4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797065304; x=1797670104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        b=TaQTUg7+JCj+MJ0obiq/UpfRgZqx5Tduy9mUNLuiMwkm1wPGrrWwGAXq8bla41Cv+b
         isnWlEp+oIIsMfSk0Mg78CSljXF3MvEPVAwXj1pi+Drj/sTNKxd2mRqsA+h96YvP7O9b
         Jz+7CeJLLyRTfU8M6f7cPgt3YgBkWfELXPNjd5t9L+w1qkgK4kyYfonhq9ay2Pm3SuMM
         9rD5yzS4Gylt6OYP5bIttLwnZ5qtqzV8gSlgrNfn1N5leaEGtURmpj3Z2HH3c01TiP3J
         IjhzV1sX5tsmdtrRuUjxNZqvqQkGQlFT+KMFm7+Z5fWJ2qZj8WtC4aGfXYawfDGG38Ft
         4TBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065304; x=1797670104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        b=BxIFPNJykp36tvuzES5fLrTYOMOBXCemiD7LcjaATRi0afrDMbxLQ3ijIIl4dqduNu
         dd3wb7FEWVgu32s1V5sFloxCCvEqKhBQR4+k2Hq2XyHAOd1b/VTLP8vLFTRRIMJPkGdD
         vxC+EzIP99xAh0v/5t9Y3ieflkuALVunOHfsUhpdX5uwJj+nZF3AFaIGjN55tsG7k5at
         93GwVMEYdvrGuv7y0Dmo1mTxBh728iriPQ7TaekOG+yVSSijRC4wUiAlN4si4NKgZPtN
         1yCP7wQD8NviG8C37VKaB6+D+Jwd1i9/IuS8Z76KwfjvzhkSpC6yxRAGv12BKhS8+QqA
         rL1w==
X-Gm-Message-State: APuU4Z9KjRhGYqbSgMH+HWPh9Fm3bxF731E7Alfh50uPjVhcB+i9y5gb
	QA/K35VzU8THjXaS8mS6A/9Y7QfljIWHeSat3powiv3vGrX2n4qBd4gw0Tcly0X3N+k4EVU/YqR
	UrFiOFLPKwPfLZPb8j3GIbJYlw98bvZd5E7cvQfi55z5bRtxeWxuBok42LBHDjtrjY8PUNMnEIO
	sipAWihQN60Q4LdAYkoYRYZ77v/qba
X-Gm-Gg: AZFdTZdPwoG8kVPOCYPQfwF5G1nj2cDbfevxGpJb7y/o1PtwJ9bD3jJ1hzVR/MbAb8Q
	oFRSh4F5t9JZx6ucqZhVl2QQWRJn153yn3my+5d+g/7ZWR5rvRmG+Wfd5Kn9LWjgVY1OoViwSBo
	vnL+BdcNjPxZPCNPv+4VkESbuT/T+Ieka30IuVRg/uWiIUtVHYYiwbN6N/+B3rZ5HlZeXaJSFHj
	bhr3tE2intE9cFZqtc5JsbAaNehYAkBK0PEBZkczyMgGOLrdMSOoz9Y7WdthHbggddQ5cLhR6Je
	Y5BsBe9+L5ng1GkuVJnK
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id adf61e73a8af0-422f4568144mr882887637.46.1797065303746;
        Sat, 12 Dec 2026 00:48:23 -0800 (PST)
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id
 adf61e73a8af0-422f4568144mr882876637.46.1797065303328; Sat, 12 Dec 2026
 00:48:23 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261211233048.1287415-1-pbonzini@redhat.com>
 <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
In-Reply-To: <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Sat, 12 Dec 2026 09:48:10 +0100
X-Gm-Features: Aa3M54rbXNu6wLwbYSWXSyZWEQTQ2qfJH5lZnNH4FrMUYvu3mqKIrAHUc79IQ-I
Message-ID: <CABgObfb=cFqWzf4=k7SNJJ0tg_b9S-UZdYPUNm+kS0V55_ua4Q@mail.gmail.com>
Subject: Re: [PATCH v13 00/26] KVM: x86: Cleaning up the KVM clock mess, part 2
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	xen-devel@lists.xenproject.org, x86@kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paul Durrant <paul@xen.org>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Juergen Gross <jgross@suse.com>, Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
	Jonathan Cameron <jic23@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>, Jack Allister <jalliste@amazon.com>, 
	Dongli Zhang <dongli.zhang@oracle.com>, joe.jin@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.

 I am absolutely not against Unicode in general, but '=E2=80=94' in monospa=
ce
font looks more like an en-dash, which is why it is often styled with
spaces on the side for material destined to terminals. That looks
weird=E2=80=94the convention is to leave no spaces on the side).

Oh wait. I just learnt that in the UK it's common to use spaced *en*
dashes, sometimes with a thinner space on the side. The origin lies in
narrow newspaper columns but it is used everywhere. Maybe that is it,
as the dash would look right to you in monospace font as well.

Either way, I'll be more constructive and reply to individual patches.

Paolo

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
>
> On Sat, 2026-12-12 at 00:30 +0100, Paolo Bonzini wrote:
> > On Wed, 11 Nov 2026 10:08:56 -0800, David Woodhouse wrote:
> > > From: David Woodhouse <dwmw@amazon.co.uk>
> > >
> > > This is the second half of the KVM clock series which has been churni=
ng
> > > since about 2024. The first half=C2=B9 is upstream as of 7.4-rc1 (yay=
!).  This is
> > > the remainder =E2=80=94 the masterclock overhaul, and new API for fix=
ing migration.
> > >
> > > Sashiko is helping by finding lots of things which have been fairly h=
osed
> > > in kvmclock since its inception, as well as things I've managed to sc=
rew
> > > up for myself along the way.
> > >
> > > As of v12, a guest can no longer force the KVM clock out of masterclo=
ck
> > > mode at all. Even the old SYSTEM_TIME MSR (and that SUSE kernel from =
2006)
> > > is satisfied by updating the master clock when the MSR is rewritten.
> > >
> > > Tree: https://git.infradead.org/users/dwmw2/linux.git/shortlog/refs/h=
eads/kvmclock13
> > >
> > > v13 follows one more on-list sashiko round, a second 0day report=E2=
=81=B4, and
> > > eleven rounds of review-and-fixup with sashiko locally. Two
> > > pre-existing bugs the review flushed out are split out as standalone
> > > fixes with Fixes: tags (new patches 7 and 9), so the series is now 26
> > > patches. In detail:
> >
> > I would say Reviewed-by, but honestly the amount of asinine comments in
> > the code is preventing me from doing that.
> >
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.
>
> As for '---', we don't use trigraphs in C any more, and I don't see why
> we should use '---' or '(C)' either when we have perfectly serviceable
> '=C2=A9' and '=E2=80=94' right there easily accessible on the keyboard =
=E2=98=BA.
>
> But sure, I'll do another pass. You'll pry my emdashes out of my cold
> dead (meat) fingers though.
>
> > This is what I have:
>
> I pointed it at years of my commit comments and mailing list messages,
> and a handful of other documents I've written, and told it to build a
> 'dwmw2-voice' skill. It kind of helps, and I'll see if your additions
> make it do a better job. But again, I don't really think it wrote most
> of these. I've been writing like AI since before AI existed :)
