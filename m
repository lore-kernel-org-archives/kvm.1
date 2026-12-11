Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797009666;
	b=Zg858pHM6MCExqzvZhpHTNiXtdsD9xShOXm45o+EKYZ5wZFSnYacz7r9Ru8woatWJ5TT
	 zripEgg8hVvqNb4kG31Obe0xLEvmQBWst4ixFBPikmg8wks8yoPUXOBm7lrMkzOT3AomB
	 bAr8c4L3V2EFBA04IGDliZQ1dISetoMN+cxcA+ZbLMuY9BUocl4asKijtn4nwfhhjYH3H
	 WAHV1mxADDB0U88fbR9tAnWjKoIhRQs27P516N7LJsXcUot8vnZ4TF+92xMvqlwgxUWmD
	 D1DwNrUOZYDrpqh0TlByQcU10fxsl8RDk7y40wLUWFC5wg2KGzn95q15k190bKjhX4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=2WnS2T18rQzdPqdpRcQoAXvm68eXoWvXBTDOmRQxiR/cWjZlWpLSAYByej5NmSj2rjFP
	 OlKChMpQGl+0E1mUIaB1tpI93Hm8O3o+6o4kPiBfCsDFcDFjGGd3krSFW6xqP+xlxhfJU
	 pC5s7YxzEmMRZB3rpjDqF564tlKC1DnFVcFpEStNUwsalanCdpAX8BnB4/3c8Lnq1uOeS
	 20fEPXVEPe8cgy/TqYpON3t5/3Cp1VVqPPF0SgkD6y4zjl5Kx+aROWlzxLa0E18Z8H7vx
	 7QJH0fTyzhrEkpvkEjLGqtYnS/UlOTrZsVWtIXwlWD2OpREcBWM5JEW4DuSFY7/Dekg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=fail smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AA6606A32E
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AA6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so190052366b.3
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=TXOmLd1luz1Mm7sf2AZb1M9TaAJYdwyNliJYcxFjnSIadfbpV1z1WAH9XBe0a5L6OG
         RzlBjR5vm+90jGXLehhyWJOiSdvchZL70KKe4QnJ0dIbosKifkvdW+NLsoOOFNjoMlRu
         M9Vj+2MWvjy48++81nkwi27LMPWrTHqRMjv/FRfFA6jRWxZdAbyCmOFJeXOtIVB4nOkM
         y+CDYl+pj/cTVOdp/fcEPnQk3oj+Lsq2Ti34JDzK81sklqzDasofBmxu2ub3+Fs2pVJ6
         tkrN1A3lKp63rlbeLbwea1NyzX5W97kGwDnSUkDOVTlur21X1slGlL6c/QHFbOa+6Wep
         PknA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=8gxgG8LxrPWKsRjV+oaZAIK9vVVkkYRmUgfCRm4CiC0=;
        b=p3WNfANy/xY2zJnnj32kNrGZU/AJfLIe1ov+blEWr9UT1DxpGYe6YthDkGy6wuKcxK
         E04nOgmfoWs7Ik42FlHL6k7BGrlEVXz6sUNQ/o29jJDORILTAVKcLZUHWpyuw0ImGOjR
         BB9V5dn6VqGTIxYWGwuIGTN25vHKAiDurY8wHUL+r4Wdi1y4DDxD1/3n2jJj9n7krOXW
         0wVU3DIV2z+fYcOhUlxiuVC16IaUsOnBZcYD3YaEP/yvx6leDnHGHw5Kc9tFft04+VfU
         NhSA/Yt/cu3pbj8cvc/BbQWWbvRs62pod+NE+bA5Lg0yrzz225kpDPfq5TAeI7EmwKUl
         H0fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=W0mfzk6grFv6mikkKl24N4SjqNRpZpSDCBpGtunkqy8Q/QWCPKx44MoBmbwplUJr0J
         5x9XBcu66jOp4sUBF1nptyPt/Cmms0ymlp8jDK7GAx9Wb1Jrg7UfO2BP6ien+rGYXLgC
         8Z901gsFpNNJjBkMM1J15Q6SUDuyI3ULkW7AGWTFIbJcmaigKx3HaCakMcgrbk9pG0Ay
         qZ8wwR/7rkMlx4r0UgEKlcIOpnmvCSp3V92d7RH2d1oJp+apC9Vj2E9aifBqDsN0wWGe
         QJHZwgZ8L32H1wUyY7HQLd1pe65wsJMHRkE2r7abVKfSrhLw34x1OVXXTXfo6UopaGbK
         l19g==
X-Forwarded-Encrypted: i=1; AL+hErHCq+vIJ4lF4fwHeWCZTY66YnmSB63K1XDeLAQjiIHQg47p1SHZWysjhT55ey5CY0QgpVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqDEK9hQKs2yaf/N3Se5huzkZWouumxO6HffzrA8fvZMXdQQyt
	9xz0yS22Vdlkc4bQglmTYlJvf1qsCcgTTwCpF1wVAVmf7eXhJ9RdXPYzW6/DVR2hjYg3sL7jalj
	sEm6zY5OGrspHFcLj0W3YdU2vgjnSNBPAUapJO9Si
X-Gm-Gg: AZFdTZeew8xtsL1EfFM0yTXm7XAwTj34XLCSVPqC13z8JtSSoUjbsfd3BmaYlGVhAZ8
	NDCQqLvxPy1FdFLbTcbtxq7wun9byejmxYTSPnJf/0Qf75m0fqYo0e28Xa1WH2UEhCGhZCuxzrP
	2BJBw02cDc3eHoLKNEEBNkw4wphd2g1oh+pvag0XuU2WwQWBxAXfvGAYKlSPHeUMIFNgTKqjudn
	+3FmVi9kZXN7phJ7EYxrQgHzMwxbdbNxXUuOrvt64SWH5RUNSK9OI8iXUZ+QkECpdB/NZWetyrl
	TLd3pbsar90XbeYMXl6C1iVkpAe4+iM4lRYxApHcTkJh4JeuD9Hz6TBFavzIVKKuekJhB2rA8IE
	ib67nsRQ67Z+Zjl9e/onkpRxx1SmpJ/in2UZkZijhmGkWbaSX90XSRnGYQkgaNV9YmDiGQD0jej
	46WUMJg7FT+scdYLx1sMLzsfTFIqInrnrrd7t376OhhrdzWBGiCtqDBY1776gxVtIpkRnLLEkA8
	miiJ+rvP9W+6CPol8Gs6zZA7Ka6Pi/+nw==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
