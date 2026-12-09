Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838901;
	b=CRNhtR1Dw2vT+ecpKYPrT4wJ12FRMHQT/T86TIYcfjoxbZ8tj+X0B9dy4pfXAEeWW7pm
	 tzbLG8JuLXjSiqvi0RMRX0gBEqM86e+JyqY8v4Csqv07Ye6lD5iLh8i6J4ypfUrbssyS3
	 dGVwTGh1RuSfkA7+sqgPmyWqZ+EFP2OQiE2r5KCxf/8T3sm7/PyNuPNbDg9M/K5PusDIq
	 3LucWkyIfJ/5KL+mqQhHOqztQv3V/Aj5G3g5VQwkBwZjk9U4CqHYG5GpZXTjgdV/lnbs1
	 /USC2AoclxzNdD81O7/wi0U5sX1+zZs7dxS9zOGLL5VahFynRQC10mc7JFIF4N/Wtgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
	b=jP1eh+gZPUym9G5vMDh1AQozBygXZ14Iq2q+dRjWqxlW7VDi4HOSRnKrcLQWCtEtjSAF
	 0b+LImb/OBIthMoQAAihydJOdOMK72ZKIUsD7jZElTqJZcGYRlSiKWegYMgMKDWj2bU0d
	 DUUiLU0r1wv7IZqWndFY30kYD7X9lrpQ0wM9ookApvDu4c0KY/ouZ4Wm3TO10SP9cRfG2
	 2O8lTKp4RiO6otRiLeMzY3qc1vvx3pA7lOM7WZmepwprVQFeK3KqN5vef2KWmpWLMYSBO
	 CDkFzairFzQJmBEM//h4DlQS/YjysMzEiOarLA+ZlzJGvfOOi8ll9hBJrgNy7JJwRSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C15606A329
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 17:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C15606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c54f99933e8so195146766b.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 09:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838899; cv=none;
        d=google.com; s=arc-20260327;
        b=l1Jn+a/mwOOPHb5qrqP6iYHab2WQSSLNOfpzMpL/7Xq97xgSL1fel/ZFymvW3719SU
         IH3SOypmht8xwbpZl31EStV1N239zUYmvBpFMPhI1t6JTkmS+nS/LVcW5HhCnTtjOPfg
         FJnQdKqr+woT/pRZ3CFeMwc1sEisYcD2iTRicsHwgWYfYMaXO+fYIkZ05/QMzQyT3Z2X
         mlJZwjhdW98+9jAWxE94JlUTX5dwFqCv3Xj2kT//Rh/kzOv86paKvn1xQu1pbLWFw0vv
         h/GGX3W+tlDqA2NtIMgFYkcOgGOFik33mJNWrnlXwjpDGFV28LFb682bOtOAmexcN9RM
         v07Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        fh=nUWM/5ytldM/K05XC4iAj/iBeaPQl5FvMis/h3vhye8=;
        b=ePz8id/YRF6BTmSjuQCSJlZu8zcND5MjR5T4ehhDaa+a3/35VI7aVC2JfR0xsISruQ
         /Eeaagyn7JyNadHljV473/gsXynX7IgLc6rRjJKoVXRaUD+tjGbnD7MYlgnb50PZYRq9
         D3LwqePWrW/YBa85l6CjnX6rYJkztoCZ8jK1rb+1Cm6I7Af2ErEUV8J5Zrpp28d7CHf9
         34/ZUav7JyNLnjuXHVHkK6o3bjhLdnvdg9u0dJmANwCAJRxFnG5K3cjWD+tmSlN47y+U
         A/FVynkn3ztpsjkE6tty95QpUlFbljXxKIEQXKCdCBD+2Fuh/Q3ck8uC74EAXrHsS/ti
         ut7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838899; x=1797443699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=Vfl7MlzIH1LFyK5ZnJ7yxN4G1B6KjllavLURWSiMtJUhV9/pgU5rO14XeclerA89uO
         47weJ1U9qwmJnNIiM1HU6G0xwkkJztpQB1W89ZGh2d/3vUStcYC584HfGVXFAxxBMwes
         eoAc2HfXD7Mx14CmAatnLR+TovBpqEucOG7fYrNA1Dnyksf8CaFR51X0XHY9iPmF7fv4
         yIKLgn27OeiNGer54YrvPVo/nNZHCCRaRYeKThN5Et2Ql1fAI374jiKLn17Yd2UGlCFY
         ZzrD5U6VBY+uzjauplj7NtNJ6i6AxAZWPd9ZPZDXXcKvdS31a2Xj08DrGWRlLoz8lFJg
         u2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838899; x=1797443699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=PIz82JQOFiX8eawU8l6ouwU8U0NvnDY+a3LVrsemApBU/ei4uvCp89c6FXKpO2115p
         qKIiC9W2Ailujnd0OTGXmbGKPlVobl+P+OwgJjLUYSL3qwSahwDE1xPGE0tK96ofhHT1
         oZUjrFy8UqonEgmaxtFwlK+R23qIkMHQul2VFuCKlUznapSGlrW3v6u8sP+vyyHX3w3O
         rzX38wSWtMiDtQOP0kX8an7i3iLMM2ebXyaBkhDqO5d9eSP9ePJhgxlz91uy4hyZrRo/
         HxGyXirc5kVhDys2OlDUh7MC9nR6OwogRAW7WbtSrBnAfDcKLr/ccUJhsX5KJgzZwtNT
         sUMQ==
X-Forwarded-Encrypted: i=1; AL+hErHrs4+en6T1LAPLOC9LD9yk4rbQMichyZKZGHh33nuoh0PTI2E9r14mZnzrbUFV5K2HKhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+DuRsCeQLtzkLpPItDijcD10/Zeod4+f5Wc767CRMjndYRtl2
	+3habZenGcQ0GfaQrwkiO4t4zDTWWJHwBrBAfTOhNi1eFGb4tAvg7ptMVrS0VkWCtYG/htBSJ6R
	32zlgpUJIl1wA6lKg06Hg03wG9S5yRsQ+aOVKsBrT
X-Gm-Gg: AZFdTZeHwnNOCRyLLi8CmpL804J8nPigpas84vb6M3P9UqaO6G3nSmyg1xqWk9Fb8RF
	g/CzyQFGVsJRudFoJiDmVSyyt6SvZ2xf6FpxEvaEpdCpDTuEvwOuJRWrO0sbnFth2OL7AYp9mpK
	U2Uec+UmX7CNik8149SiM+F3uv80FaSwx2fHMJdTrX3HWjzeiWgJTvpxj0aERRoBvjh1EJOryco
	w35X0w2OBOkqNxJmV5YPJRBdBKmdbPhSwo/HxwZMg01K/v+QeBjACcvsmE1SzrwU6sd87nlujQB
	KuTHh/S7FkItLAcCiY8R+YLi66iHXAbZvulmH0OTJYOYeylBXHViVOV+yTgRaBm8VzzD4OnWJbZ
	ZlZ1aoKBIMe/PHUtrBgZup+jaUOGXXRtZYFOpPz7nq1Itb/4fq9Tuar70siI1BPasjOAgpncXTJ
	hUqDUV6HFC0KZliDKFgec6j+BgAWA6NKEX6Qbv3/4RtVPbrwo957TKghBpPjcH8aWs9Y8/5QPID
	BoHoUBnyDIQjOvchKzPlsQ6/eD6w3XraQ==
X-Received: by 2002:a17:907:934e:b0:c50:79a1:2a9f with SMTP id
 a640c23a62f3a-c5596244316mr271070566b.38.1796838898980; Wed, 09 Dec 2026
 09:54:58 -0800 (PST)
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
 <20261209163830.476066-10-jthoughton@google.com> <sashiko-outbox-259234@kernel.org>
In-Reply-To: <sashiko-outbox-259234@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:54:21 -0500
X-Gm-Features: Aa3M54pCYXiDLJBQrV4Ml3gTPukSUT2SJWN0QzkNzyhqTSwa-NxLLKwaMAuj3Dc
Message-ID: <CADrL8HUMn5RMdTCUM_yE=HpqLp=uzgncmdajX-OikTw70vLBbA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] uaccess: uaccess_without_mm() calls empty exported helper under
>   CONFIG_BUG=3Dn
> - [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
>   re-inlined
> --
>
> commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Move the NULL mm warning out of line
>
> This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
> a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
> lib/usercopy.c.
>
> > diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> > index 067f919e47321..bb8f5a111b3f4 100644
> > --- a/include/linux/uaccess.h
> > +++ b/include/linux/uaccess.h
> > @@ -25,9 +25,15 @@
> >   * that keeps user addresses belonging to a specific mm must check
> >   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> >   */
> > +void __cold uaccess_warn_without_mm(void);
> > +
> >  static __always_inline bool uaccess_without_mm(void)
> >  {
> > -     return WARN_ON_ONCE(!current->mm);
> > +     if (likely(current->mm))
> > +             return false;
> > +     /* Warn out of line to keep inlined user copies small. */
> > +     uaccess_warn_without_mm();
> > +     return true;
> >  }
>
> [Severity: Low]
> Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls t=
o
> an empty uaccess_warn_without_mm()?
>
> Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
> with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a ca=
ll
> to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
> exports a no-op function and ksymtab entry.
>
> Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
> include/linux/ucopysize.h, and wrapping the definition and export under
> CONFIG_BUG would avoid this.

Reluctantly... okay. It's a small extra diff that I don't like, but
sure, I'll add it in v4 (unless someone tells me not to).

>
> > diff --git a/lib/usercopy.c b/lib/usercopy.c
> > index 9146c729c47ac..3d547ecb74df0 100644
> > --- a/lib/usercopy.c
> > +++ b/lib/usercopy.c
> > @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const v=
oid *from, unsigned long n)
> >  EXPORT_SYMBOL(_copy_to_user);
> >  #endif
> >
> > +void __cold uaccess_warn_without_mm(void)
> > +{
> > +     WARN_ON_ONCE(1);
> > +}
> > +EXPORT_SYMBOL(uaccess_warn_without_mm);
>
> [Severity: Low]
> Can the compiler still re-inline uaccess_warn_without_mm() since it is
> only marked __cold and lacks noinline?
>
> __cold does not forbid inlining (and expands to nothing on GCC when
> CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
> EXPORT_SYMBOL() does not prevent direct-call inlining.
>
> Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
> to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c=
,
> re-inlining would duplicate __bug_table entries and defeat the size
> savings.
>
> Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
> of line.

Thanks, but I think __cold is right. If the compiler wants to inline
it anyway, that's fine. There's no real need to override that decision
IMO.
