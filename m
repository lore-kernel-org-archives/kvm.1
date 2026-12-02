Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235286;
	b=A1iXcZvkcieKr87cb7X4bbVEPX/rUvVLCeadu086PKZdrinj77uyy14mozm2r2EvOaV1
	 RVyjI5Ik4TtJD4g7Zilbp7WXPGD/bFr1PBX5SjeibKSMy3SpuThLkXoUcbTUx7Sei2A7U
	 9wITPKsiDXU4+1CAEJyBZjTNz6lI2Or9qTxmcMoF+hLtzciSQvuW+NX6SyQjzfev7ifmo
	 45tWsaHsaNsy9/2RZsV33MeIzLvR9DUVwaxH59rmqHOc1DhNHXrhnAcw3ALp3ASGisuVC
	 qbhj9m24popQmjU/aDbYM9E23xbYfZNzBIYJh6O0jgYhul0VBLbkneIcVpbCDH7PGiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=tg4qSi0Dt9CAcI9vSSCYrqMkDQGDlD4sw4EVXUFNAoKiPuU/Z9W5V1FhQyPSYH6z8925
	 /o8TRgQFBK+BI/OSRZiZq9VyKnEK0clZSkmuvGdRgYjN7gQ0HTINbfhnWD+9XGSbE1v2l
	 JwFXoGpCbtZg/ZLfbAoDiGfLbWq/IVnLgBMG/btwEghQ2yt20/qFSQqRedNmNqT5cXJV+
	 NDzWnqhJkyW/QysFa20QBjNCt8vPHaXxWxRsQUXYwhOlRv1aO2MkG5vcRksT4sduzBVBW
	 R8UoCJAFmWuK9L+TzraUrpWWLXZVMKkzPD+5Oo+8fm0RiYWbBrN531zCeJex0H37fWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AF2606A32F
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c515369b627so1533505766b.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=D3I/vnmMz2SuUm4kZnbP+nW4uXlqF9e3kOgDaug+9qDBN5uBiORVfIWPA5CqW0ejvE
         zfHsJavad8FjcCs0o2lvxuuJm7lTinXh8QETb8idhi9h/73ZwJyQxnGqyvpFd71VUKik
         Df9DmYN/YflkIvChX7TTevscBuKK35j9/HE+cz61d1Vmm9ojpfqPfkdvCK+MQSf7jNdq
         AW4ecLcomdaV7gimtzHscNgjonlVAUonhucFX3bfXuKaAgyUs1lzLIeSoeUf0GqkuaOT
         sR8Pd7PCPmWCW/SS89qlKiQSm1zxftT8wYzXE1ehhpLsWG8432YTBmLNsseu1wRUHLuw
         UgGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=nbkRNeiOoy6TTGbF7L8heC5QFFRYmxnuTD0TUUjtX8s=;
        b=DzIkesQScVdoGkcxO9PJzHbbPujmzn/wbozlmJn6Rxuvll9BpOAWzBomo74mu0PrVi
         jDmT+DmK1ZANOBX+DFgoDJgRELpd58MiIrYjl8wBOZ+DFGGKOljbSeQBbmScENct2l2p
         ELb6JFGspgyewsLV8nrkWJhDt2qbBmKe8pnUkxFW/+T+jPSW8FjvkzyAOMXY2T1iA+bN
         NZh6wICvd89wtFa4OitHxiOF0t2CcDj+IvXcijq3s91JPnUKF6LIDzGFHs5OWzYXChkd
         RasTng7GnyRvdOlAZWxDwZQQ4ri0vSc9KZyupdpzcH1XeQkqz3a/dWErBkdnqlKjQGH0
         0tAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=YYk9ITxUDEt7yScb1kLMkywb3tcbjWBqbbqKIq1rOg/4RV09mgKLpUi816NOtE4/Hw
         O4qmVaqHjaAR8Szuq90+EybPdMopdfWb7i/xjF6ppdlaN8I5uxiNK9yLyLyZgmn4nrLO
         8sblJhwB0HkmzzbSvFHri2neNnkYYo8BVWaOLE8Hs3bo7CvHmLowCGlvI2F4gkuQQrVN
         0ygKsWiFLAUbhGT+WptDxNfzhrBtIYBX0yPJXJ8gqKUqSATFWQjCzbuGkVLxN8O0vFQk
         MR+5+jjrvM5zMYvjoRKCNJNtwXz2m1jlLZBGbhfbtZTJ21g44QZuc3V249GFh31EAuQG
         wWFQ==
X-Forwarded-Encrypted: i=1; AL+hErF8hUUGv/UQYQjD4cdsWmBQzhib1EnPvub7ye9jo2XQdqt0vk/JV82xr1QQ0aYysYMF908=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/hi/yN4LFVxRSqIHe0CDJNzVVeNx86xDcQR+1f9sW8gGWpwTy
	JAUaZkO0mTh3kz3jYQpDcykUZln3zW2rvEvLr8JCC53N7YbwpCpYkTnKRo8KKmFQ78VuYK7n01j
	s9M82O5PxDKlzLUYL0ywIhx+LiE0vESwxnmikoqY4
X-Gm-Gg: AZFdTZfwLNW+WKlGd3m5jYElfx5KgS7DNXRxXVYEdfR8UpPzVMGw4kT5OIOkC2XZ2P0
	1j5NzZ9/CebZZy41BShAP1Xcw6MwL4t5DGP/0J68sPqoy3bHiF0zo5f05VBgF9ktnHR3lmH5B3B
	jmFCeLatejRrU5eeHStHAraLwxXT65JEjiN3iKrF4Zmohm1PDptld5VptTDqlBvUoQYDOND8oZy
	/AW76r2ETdcqPxXN7FXEjjQweJIupjXjzj0Zd9WYRgLeWlFj8RxeWyKRDuiutDlS6KQfInDDLOb
	UkL4bdcbo50vSTQBFgpEG3LWKnErh2o4EdJO352UWz47ohQte8p1YwggkAtSu8qD1XHjH1B1ffE
	sQogS3/7ogXPasffV53Z/IYO4xxnizyvRXMXEWBydsQSxRnMWajzEAynvoOvMeLr0rz84PQk4WO
	F6jJqTfOzs3i4T82FcsT1cPZOIC0DPr6oTivzF/TSHh8jgLs5yCw+OZApDZpk6XDhnK5Ftd+4sp
	RIH6zsh
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
