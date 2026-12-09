Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820605;
	b=5W0kg2jBqbtMScSm7NGcB9NRw86yvoE1/JyLZBRouwqdvJYTEPT373LNhIAXOWA+JLfr
	 axVRlQThcwp7fr+6YRKjc44nBoN/Pvk3+8lSd5J1bmk5YKCY1nx85n3EpMPbxcJr2UEM0
	 2ToXGecA57nHOvpYV7vgcrnVxk6tr4U3aqogE+dGykFx/LmWDnP66UjH3dTNOGo5QiOJG
	 niRrt3jtiN93hjjyBgfgyO9HoNiykD6fmOYnQ+798+ow+pvkcNouOp8kD3gs/T3Qc6mlF
	 eOB+OaPtodaXfVsLZ+NMZq8cp1lqrY8bDpEeowb1y7NUT6WTn9LXDdS6R0KS2kFWr2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
	b=kgoaXHyA7xejPRauCprD1sRzlDSzgDmgAqKkM4iy1BTHP9y526IsSGFWUkYWssAM99RD
	 fI377Eru0JCOef1ibpPWlIoywXyLp9LIB3sE4LQhZPr7AEhk9n2AhkxH1tgRt1rKN9kHu
	 CHf8ZBjbPyjKQuLRoJAXErvdIO/B5TKjm+MaIjgnId9NXXNMDhGqM4hERcnf3/AVNxxwf
	 Xo0XfnRCX4a4n6Y1S17CqhLG2jtI+7Fz/3P+gp8yGxlq70Ba5Wm4S2Dh6IIwaKNVzKobq
	 fCHZuNmoI6QnQ4pH8vei/QPzyyloLdT9DvYAtXpc5cBoEKq9dvSvkC5bDkeAEPTVpIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4cUD+Vk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8FF606A69A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 12:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8FF606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4cUD+Vk
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57728d87699so341971b6e.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 04:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820603; cv=none;
        d=google.com; s=arc-20260327;
        b=rpSg6Kz1RHdrGt/Blqd+WB/6e+a4/67kCSGpRgdgnih3VRh6t92UETHrhT6pJNLyB3
         C2ljFTXupeQ2V34Wk3wCY6z/Z2WE2LkbDTPHi110FbMGQFPF18YySoDOy7pIjad7jI4v
         hz0W9LWgosBdcku5k4G1iFE0zWJzMtIoFf5VgZRRGHUPTjPvuPm78rpkJzc4R3BtUrE7
         3CCQbL+2JfuzelaZ6DrypHaEtOFjKVobHG8F2FJepd2AhqJnh9xBXg8OChflRW9fM4Ao
         bRyl/i8k120NL1mMNZ2SFqpuDyCgbNpGBEQElPC6or1IQwwE3avZIy6RvWL/9u4RxOtD
         FOlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:mime-version:from:dkim-signature;
        bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
        fh=fItrUtV5UsY1KSNx1ZNnzv3miYMbODbRRQWQ18AP5Zc=;
        b=pzvKnSOA9+83sKvWtIS428EoMRp4+xWTf8bU4Eb0Vye6wtz78Y5dhy21R3LJoyyLox
         825U7ft6sSl4SBtKONgY6iES370TT1jml9KdjhC/nZZNsJu84yvhOe2dOrjx3cZLbkcH
         4pxQdqnXWUIXNQqQegfhoW0iHbXyJYjgrfYGzeT4abbK/SJ2E+xGjAlEOCSYhQNQOp2k
         rqewPLXCOFuSlt4dUHjKwVlJmcejtS7B5XAy0mHZ6eFlCloICcaybfWIWO7GZCN7ubIF
         Vr+c0PZiNtq/h6hwfiFU3vUJ/Sz5jKtLUD//xrZSpj3VpfQXrPzv2V2GWAd/zxsI2rU5
         JD3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820603; x=1797425403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
        b=o4cUD+Vk2zOfVPBTn3JAfPOa6TPgbRHE+JMHaN3hDs1I6qwjTLhw82gbtZiESe09yG
         02fBYNWX9aiZ99sBP8uMUPRWmYTEFXCdv+KLC44jhJfKQRg2ETljZPqAIDY70Vi81fg3
         FytfroLCqTA23JrCNcNF6rcz6Z3uOy30PvIO27e6cNH3JUvqadTiPMWCOH4DDArYwtLn
         qG2EaSWEe6Pyk6hB3j+2fQ7V/ylSAH+nq0lW4bpiM5lyflHa7aiKr2/PJi8BhdM9FDZ6
         rOZeFllMbLUrcC5PZseDrpeO5wZRKTzlXSDpbqWY1mMo1yii6dAPSyJQMOtwT7WgUoi/
         r17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820603; x=1797425403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
        b=fPJRaMeox9z/vbEnqJR6C6tqCbTLskgeP68/3IrxM+Jj4rjvEiJOLY/0ZANU0WsXc5
         l7KeyUdJymr7TL02Z26cRAWFNh52H+oxp78UwoMex8mHNXtUvQKUf+Fq197DvSR9NF6g
         deVULaWfKS2rVU2cSmLrcZ5RPcWwdzm2C3hosNVG5kGr7cRBLEmt6xYQmvWle6rzAUyD
         bpBKi66PQPKQLtfRdC2Q4TJn6ULpcZEh4og6q+T2FilJHW8v2XXoMEQBR9iINd+paq20
         3bhV3ctVicNXj9zNhVy5u9WI9DRiNStR9pxdWfU0QbReO/P+i1cS+UjUX+9H0itBAJAL
         eBAg==
X-Gm-Message-State: APuU4Z/uj2I952Qo/INtU4loNqfC8bOfWPhCo+EHV/IiyQEuIGVxsRWk
	vI2qkTt2XX6BE3vIHXXfjtQOUEAUteyXuTA6fk0axbK8YgDRG4OEq7u8k988prGXjcegUZC85B+
	pmYWa1qidZ8ATlstaC0IoC+SP6y8xcfh/FnpcG00=
X-Gm-Gg: AZFdTZd9Skoa579ugPMdb9kwgOYncmmIP6hRKrgZLWQL+s4mCshWIK5smRmwiHv5zHG
	cc0wIpbaRakxD/edu4tSLxCLp3fDsMwNXuGXrQrEqxjiYCpwARsYNEQbBIEKOpw3av7cWoeFNM7
	MoaSwSkJew+dRcu8Kh136WmnnobhjHB2JAC0gHg1qAU6aOvpkEbBhty/yXNHrdykN51dO9OIY8J
	fn9IjWQ5gVoyOWu8NbC5m+HCBYIAXNyySSN20SXfdLgj9eao4QZGg1SqxgZd8kaujaksSnT5faH
	/tCRquZ3Kq9u+qJO2H68JhM/RbzAr0t5RYxeMBo7tRMVLidMT+Ji11PL+G7Wk38oantcRJiq2Cc
	VuoF2Jl9I9WeYagALpiej8BwN81umZWp/Ceu3ZwJQr6z29CIf6/VxOlb6gKOjlAye5l8HFw==
X-Received: by 2002:a05:6808:309f:b0:4f5:98d:d1ae with SMTP id
 5614622812f47-57f93f6f369mr2081943b6e.55.1796820602021; Wed, 09 Dec 2026
 04:50:02 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 04:50:01 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-258092@kernel.org>
References: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
 <sashiko-outbox-258092@kernel.org>
Date: Wed, 9 Dec 2026 04:50:01 -0800
X-Gm-Features: Aa3M54o6IEWpYftuWn_CbRgfKEyugZ2AIryLw32wCTbMY4gwn8bvdUJu34qcTOU
Message-ID: <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
Subject: Re: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hm yeah. The resume debug message can read the new clock with the old
offset. I=E2=80=99ll move it after the offset update in a v2 of this patch =
and give
folks a few days to review v1.

On Wed, Dec 9, 2026 at 12:05=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] x86/kvmclock: kvm_register_clock() logs before sched clock
>   offset restore
> --
>
> commit 81330b49062cadd8fe7b2116439dd77575590448 <(757)%20559-0448>
> Author: Brian Cosgrove <cosgroveb@gmail.com>
>
> x86/kvmclock: Preserve the scheduler clock across hibernation
>
> This commit saves the guest scheduler clock before hibernation and
> recomputes kvm_sched_clock_offset on resume after re-registering the
> primary CPU's clock page.
>
> > diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
> > index cb3d0ca1fa225..77fc35f764815 100644
> > --- a/arch/x86/kernel/kvmclock.c
> > +++ b/arch/x86/kernel/kvmclock.c
>
> [ ... ]
>
> > @@ -202,11 +207,13 @@ static void kvm_register_clock(char *txt)
> >
> >  static void kvm_save_sched_clock_state(void)
> >  {
> > +     kvm_sched_clock_saved =3D kvm_clock_read() - kvm_sched_clock_offs=
et;
> >  }
> >
> >  static void kvm_restore_sched_clock_state(void)
> >  {
> >       kvm_register_clock("primary cpu clock, resume");
> > +     kvm_sched_clock_offset =3D kvm_clock_read() - kvm_sched_clock_sav=
ed;
> >  }
>
> [Severity: Low]
> Can pr_debug() inside kvm_register_clock() log a backwards or wrapped
> timestamp on resume?
>
> kvm_register_clock() writes msr_kvm_system_time, switching CPU 0's pvti t=
o
> the new VM's clock, and immediately calls pr_debug() before
> kvm_sched_clock_offset is updated.
>
> With dynamic debug enabled for kvmclock.c and PVCLOCK_TSC_STABLE_BIT set,
> vprintk_store() -> local_clock() -> kvm_sched_clock_read() subtracts the
> stale pre-hibernation offset from the new clock value, recording a
> backwards
> or unsigned-underflowed timestamp for that message.
>
> Updating kvm_sched_clock_offset right after the wrmsrq() and before the
> pr_debug() would keep the resume log timestamp monotonic.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJ=
PGBJh_GCg@mail.gmail.com?part=3D1
>


--=20
Brian Cosgrove
