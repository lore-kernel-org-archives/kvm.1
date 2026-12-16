Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451291;
	b=nujfmqP0TodRdjcCpAy+3IOaKn2xkuLqofUUl20nOjtIC30rJVWVXceh1Ia7IuHkxx57
	 Gtcw/IoduJhR4OEchV/IcGJk68b9++mUFMDJGHNg5PHpMLp8TDfiuQEQ4NCLV1X2yvvJC
	 nDrwebueL76EXwC2XLHOuFHK5axYICYM+zE4fDIBvjxxbR2Wyt+BG3c5Q/RH5QCoTslHC
	 LpVfK4OdGEZ5fbL2k5DHvz64YQTuRS2JEee6wbhEJL63AykOTTPQo3A49W/KvrfbIc2Np
	 Qap2U0AjRAWtmK0srRXiBntPsM/mczISoF4yUFGHkTawklyHW9847ToCj5BuloCLs3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
	b=5EDIznzNvymfr2otdaLYpKGRzPfR9y1NXIyBxNe7QwGihum9HefWLNmphdkwL89d5dw3
	 hf+d25vgGLdVaZ2kmfUzPOjdLie/LRky10UjHvJA04QnITsHqxRmqkN3UXlY9Rzk1v48n
	 /z7tSdVIOUw4LYoWQk5dtQ5rF58Zq6jRr13ETAl8o0Rj5n8mt573Fp17Cym3/Hx+Xmona
	 M04wtECrDbkPj/rKcmWYjoVls5OolML4PyrlKW3Ncc8vdKJe8BE6x5/DiSqo8T95H/q5U
	 f80/cRvqfRbUYQ+KJarln98xv5VUD2MNOgpiBUkFygDEsrcG3j4KdNIYPBgI6byz8yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8mwraxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CA7606A322
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S8mwraxZ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1872108f8f.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 12:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451289; cv=none;
        d=google.com; s=arc-20260327;
        b=n+C8U94BSlQy2Yag35dRlvGP0wuY5gRT+ryO7g+QTjapFMx+aVDJpiTeKikwUnJXj1
         RF5JfM3WIX8mcs1BCiwd9XBTAG4l44Xd3qi6th1jIvUcdvdaezDwPIjLR7TT+FK7+fwx
         2emeH/CHy2WCPhygPogPpzLNmeL7Ev/xf+YGrnU5qgHTZCg47JQTXGg26SWriDQJGgDZ
         81BBXDZyzyzoVk6QWoM0DqrmycYbxfiow+wP+VtJ9+3VXOQULvC5j7MESzFx0plZY/pm
         9ts2CvLxefdvkO0QMyAhc1VMoxq1VjXMgOKEjjWo8lkmwC6CPl81ocnDvjxnYxkwxq9M
         CxkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        fh=9pzEm8Z1bIN1Sg2DJHYmXDAU3uvzc5g9l9UT0OaCtw8=;
        b=TuY4rx29Et6H4M09nCjVQwSO3dZyd1jzx2+nWRO7oebWx+uCnnMwrhF+HTHaIchYOe
         pCH+VDBrcQgr/RQ2RQ4sKIHcAKTQFmfkSseyoRWwpNc/podNAoE8Uo9ZbrhNuLnlTtJq
         o46npiuaLfF9wGvUh7z2qC6SyoXNuAnpE6Z6cgrmfdeGBXAYVVlaEt6gCiCxYG6DW0Mt
         OuBGCjJK14TSxUGqMYRAiRjtzKlAhAPGNVEHOh+OT0tFRVxIpu2mtoKoa4diR7316wth
         CEvKYCZhCGbosPhzTI1SaTQnzwZn3ynZ/aPSh1lTl4nOlm4pPC4pnqSzQbV2QdxGjNZO
         KcbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797451289; x=1798056089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=S8mwraxZjScF5L+ZsVijudhWWmwhdZFfY1EhZLiRFlMve2YBz/EqPHJA8VYgPkl4Fe
         n65DcwqnQthu6zQ+1MHA0uscXw0UsFP9NHHd47PSijuv3OHfJRZ1NafFqb1XkXMOeBwq
         98T0v/c2Y1KeH3C3xWacm0UhUFT7GeqvtZmdEG2a3+SotJKFavHFUQB+EimM45jie5yx
         /IVtjdR+echb1eno43P4OUHKUCgyUgw1vdQde/iUq22pdqt6a23KV+rzaWclr1XcD5Cp
         qibtsaDIyZM/G0Q4PcdbKsEj2oEWxecyz+9t1r5NCLn9ZbHDleU0W6ck91obXXO4N4q4
         vgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451289; x=1798056089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=exfpuDHSRQK9X2VVCVGWFIFOWPipHT5/UYsjlR7fpJBvDLSuZPd8k+cNODHHLxYzfS
         VLEHqMGyUvqMVDVIqFNYW1P0CM+AyupxeEwbxSuLtetBshZi5hhdtRK2VJLfKRmoErJu
         5/o0Zbmv/O5jwpDtkvtwR+85KEMS0Qdl9exDGttZ91xWRhsNqVUTfkfVuoTdWEhtqV3y
         QP/f+Wm3JTQKioYJFipBkgn6Dqb8xXwIB2QtKbE51R7pJIZHvXoRYoZNWxT+B93X+m7t
         QRvL93typ69CIzDOCcL9ZTDAg0qxZ4vb4xm2QDd8v2vw/C12qx7lv9xb7fzcGWJpTUwe
         cnuA==
X-Forwarded-Encrypted: i=1; AL+hErEGtJ3LZPG+J5iebJTqcyF92KE/caSCw7zysxKie4F1Bim804ZJ8hbqvx2ghLdQg+57Ujc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbWbH7m1TA4EElnjKhq18eLqEdxHu7lqD/Aui2UDLVrcxlkj2A
	mtkwZNdXuYw9t6olhYNQMEZNa5Z5WuIJDoBgugTOTWZayRNIUNTbUWoQa+dFAajslMJqVuFZ4Ju
	Iknigrsq9RNvvLpZbMpLA0HqB1Gu10cpXDcnx1no=
X-Gm-Gg: AZFdTZdzfSQWuE//c5jhHKbiHErE5JkWmT988bqbuktdc1fLGvhUv+9+1G/IMDRtwqM
	VX5XXgcQDvcoTkJ/cRAsnNHyDvyVIl2rUgM+exEPv/+7laU4pq1Du3Ts5gSRxRY74X7JBLF1SFv
	NheseCXI+HM/nBb2UJxqgF7vPdmWmuLmKn3bm0rmjEBpBbNEBHalozOiUKH1Laqg596t/XU/IMu
	tlbfdm2650jbIRa0LSMcdpqOVgv0JcvjLhNJtEe28jdY9G2XlGn5IB4EiUg42NpnvLlUKS1A6/B
	mOREx8tA8pzMm+APM+f7+DIimWQtw5p/bx4UhbGMxugexK+dT3hWuInbUnM3RKR9Nh/yxubRobi
	mUqs1SusJTuA4iNlEutQvC2PuKgp+lOI9EPVQXrmAZ6rFijVpjCKVA9AQL8UZZB9O5yi/avDf99
	lbdQKVuK8MMuEcKo0YykkvVnkMlftjAUwjliOVDrAflcvFOOwnKspIpn8QLO78lOjQVJGCkvJ5A
	D/XbsXyRKSw4TqxNyu5OmtweS+jSiOmEANB0cbk1HN1jHd/hxgG8vSPL1tZW6dp+RakPikuJB4=
X-Received: by 2002:a05:6000:2510:b0:4ea:2128:dd59 with SMTP id
 ffacd0b85a97d-4ea7a886b5fmr6985570f8f.6.1797451287882; Wed, 16 Dec 2026
 12:01:27 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: John Stultz <jstultz@google.com>
Date: Wed, 16 Dec 2026 12:01:15 -0800
X-Gm-Features: Aa3M54rkIHlfUMKV0wLwWaVIYOf88X2CP99RDEjAhuRZf58VFItFavR331KPmUc
Message-ID: <CANDhNCpyzQW_EC-ozoDRXnXuuyQLLqJ6CMXrB8aET1GMnwbhSg@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:11=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Dave Hansen wrote:
> > On 11/4/26 11:37, Sean Christopherson wrote:
> > > Note, this also provides meaningful hardening for SNP and TDX.  /me s=
tares intently
> > > in the direction of Dave and Boris.
> >
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.
>
> I don't care if it takes multiple rounds, but I've been working on this f=
or nearly
> two years, and have heard little more than crickets.  And I put a *lot* o=
f effort
> into ordering the patches such that the more urgent stuff is earlier in t=
he series
> and can be grabbed in stages.
>
> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time,=
 and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by eac=
h supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the result=
ing mess
> for the 10+ years that we've been piling PV hacks on top, probably precis=
ely because
> trying to properly fix anything requires touching three different types o=
f clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to fo=
rce the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively be=
en piling
> on those types of hacks for *years*, all over the place.  So yeah, disent=
angling
> that in a way that is remotely reviewable and doesn't break existing setu=
ps for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendl=
y and so
> can be taken in chunks, but in my experience, decomposing this into multi=
ple
> independent series is a fool's errand.

Hey Sean!

So first, my apologies! As someone who's been maintaining an 80+ patch
patch-series and trying to trickle changes in upstream over multiple
years (and somehow the larger series never seems to shrink!), I can
understand how difficult and tedious that can be.

But since I'm already unfortunately overwhelmed with my own work, when
a 0/50 coverletter shows up, it instantly overflows my review ability.
I can't even pretend to put it on a todo queue. :(
(And that's before I glaze over at SNP and TDX, which I have no
familiarity with - can we maybe point to the LPC discussions - I see
there have been some - on this to help ramp folks up)

Now, I'll admit to my capacity running too thin to properly justify
having my name there in the maintainers list these days (Thomas has
really been carrying all the weight for a long while, and I'd be eager
to promote others, maybe DavidW to help).

But for reviewers' sake, I'd recommend trying to go with much smaller
patch sets (a quick patch or two can often be a really nice break from
whatever of my own troubles I'm currently stumped on).

thanks
-john
