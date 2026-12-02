Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=Wvw+ODDPG5W8Lu/AZ/6QV6FgJIcWh5XHqBo9ITlWq2aGTdMYTMMlisKS5MPOuBO8dv8c
	 8KHo8rOR5F1IdUZF3ydurFCBrhMxEZc9nWFmKh9YkLTq6eBY/E958+A3FoNbBhHt27XwL
	 qAzLv+W9fkaK3AGnGKo3xhJb/Dk3w+vTbS82D+pSfHmHtsDlQsZlThEtNwD4TQzr9Ot55
	 /ZY4bUdf6FSZttr491lM6fcLUsB6C9a/RmKTdk4CuGIDtBoyMAgSiEhKQAkbtUxq5977m
	 x/npCG60FaqdTBO/4nmUhq/eu9JteqUK+pNIX60/LsUBA+/jXayyGzhnVXXc5w70Rcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=GJEWidIoHSUj3qDgyhSxLphrG9NhMHahpjYCjY5D6HXoUBLlUkCgM0MPTjyyPSg7DTID
	 n9Y9yTP1EBwUz5Psy1ppnkq8AUNgT77rSlmv5bXwwj4+pH0+zTqm7fqZLx42dbQ5BtBGj
	 bmNwdFfHlBmcjfiVveAZc8x4gf/b0OH7E4MUDlVSml8gjlXHsWI06pqYrswRRzinwRCM7
	 ilv5Csen/m8AHJ3fJn4o4UH0KLzWR3M8dHadPKFVR5TP0QPFUkY/K1HNLS12bTaormchJ
	 9AoyAMC1Msdsvyfis1aoLRhP/wBv1iY3+sdB4shMfCh63gDR0xzSopPKz7V3HO0k2vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2A0606A31A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51d158acc6so911415566b.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=HpUnxfVw+2+Bm1RzYoNzJTAKmPVmKJrSBrW0h5fKXkKU0jZKlcEyHvC8PGkD9FFqj0
         IrgJ41RvTARyg9wd3P7IACqvEh+tYknMxoqf8NWd47IKNHK2XQjxb8U9obZPcF6x2uuJ
         Fh1QHRsU8EKDCJL6KvTQmQ09xXcBxg8/42Z9+TFf/uGNsydQMFXCqSC6bNiBnUEd7uSR
         N6IeekJX0c2szcjviqEOoCmJF3HLwwcr9b+08U4s6Hu7VrSpESqQPBXu6TrPS6GwaypW
         bkL6fowL0o0DrxW0yVC/xMW+8OWssuYYIuz9IvDyyk4ISV/8ti5vwKwO5H8KA2GYCUcl
         9Jyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=BlIVyHp/FZiwgnZoUbEQ9eal43Vn50ILZBBda+LP6ak=;
        b=dQFD41VXMW1DJjD4MSw5ZcIA1BpGgJsW3hpJddGZgmiULz966YbeNmCM0KZ2OEuPRV
         s1w/FG7f6ReOuxWVeH6TIEjuNCGNUrxkfbIKNYar5mJRr/YG1su5lYauzwfDVaQJpWMz
         Rc5rNVxR0J+EECpmwU0O7r4rk1ks5m2XRA2CyhCrrQuuXPDBPFcvG0hb+EuN9hCAxxvt
         MmCHDS5lIi0jJR3iQOVeo9dXqSwolY4agXCZ9z/dWVdB1PdiTXe9X8IldcsEXnbBsU9k
         i8tqfxr/t/oMJw0yu+s6I2ekkCz9/CFTftFhajagv3/gbxvUlx4PJvK1Xl2rihd9ED57
         hRhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=xEq+VUmttc7h/B0ZhcOd0vIiaxsbN4kL9t7uYLw4ANbZiPqGzdrjEpQVNePVXH0zwl
         MjAEcg9acGDoe5zUfGzIpYhEtO9HwJfB3uE3+pJ4/xWT/ZB/65vjyT5O10HMOaP5gEp/
         L5l2iBcw3y/9QQPrrjz5sxe5YRIxYSm6PSNgQ+KSeEAAB/ChyTcfZRdXWxLj/RvbBGAM
         AHXS+BMYNqPv1Pcv9BuRJE6VRz21YjAzVBbNCKLAEb46pQFa4K2sOdulTFNS1KYXXkaF
         +YLGcdXUPV5Phb4RuAUHQIFDvTiTSpRUhObI4BPdwmX+laSFOBXuTUPIWc+YJmRArLKS
         Nf5A==
X-Forwarded-Encrypted: i=1; AL+hErGooPmGPvu0VqOqQwKvztCAzX3vsYjblevsGGRKOgCxJpMn6bHzOdcEu+2H8UVCLDIm1G0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k30JBm760YLI+0YmQyGIemNNqBqAu79DeNPVcM7itJiO/HkF9
	TIulnIyOcUS2pZl+oGUYY+VC+PZ6Dyhi7SNsXtMJWF1plv5TdW7mEuldPhSmOEuCirnr4vbMaIO
	MW2ppHsMDoj84wlhT/WTKdMskvk26dZI4HNxHGr44
X-Gm-Gg: AZFdTZccPR22dg7J3fHt5WhtTkO4ukqwOhIUY8W1hnfKfTIX4aY8qtEMCsngHhkay4m
	oRR63oKaEuty5O776CBkLRoeUDeg4f4Qopvfqa1B8rqJfUJvjc18znlsU3Ewntz9ZhMVB5nv7gY
	nNwQNWYk4K+tc3ET77C1XuGmFlcdx1fWbjlSvAtFxOzpnQ6BtzekOzzZC5bvx7qxddW0S61q3jh
	Uef7nRSp3gx31vMnaRtzmKKeI7k6UrRZIyrkaG55pGZozCDHNU2qo90TmJiLKimT5P0CIeYgRiv
	XFAlOq743BqnvHsMAwvuAKbhf2Y5Cfo7rS3ot0ed5QZ42yIna3eL4b5GxO+mz00/il+3t5tvBmm
	BORoCHQ7ll+NQr5di/g1Jd0PPIoJ2YD8HWpelXR+k+aYLJS5ormKYjLBww2gUtOUyWAX9E/UFwn
	KZgCZnZ25dVAUAWMJl6hqhIB5Ifb7aCkNmIZEVo2vrqyuU2zxMyK1md6Pfi779L3p5Zu11CIaen
	wL5qLYG
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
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
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
