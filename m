Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838329;
	b=e40yDIIAkVMI7qD+Onv4khx5mwUV75iVdP0CKE06/M67dQd9Io2O+viqNVa8KXGXki0g
	 AETvuCqzv3aloQ+IXC67lX+m7fYM4huDLbt084lg3qBdc5eYT4GqUd9aSHlWjgmMrsYtL
	 ulcj/UFYoS1djEYUw1Wo9+LF/HNI/ic+gc1Z6En5XbJeAlbph7Vqmu6d+ROQMitEQIipk
	 +qMmYkfP9/YeGwiWLvDu/kFtFny+ouTeCGP5YOyYD3aytUmCFrvqAVV2i3ClhmyRb+5pu
	 hggTUsP/TYdJThBvt+CpElYOhXxaOjFtcF05KTmh9geF308X/jKE5L+kGG4SoKKaDOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
	b=eMOFxxTIuUBD3yPDbK4xs7R8rzyupTJRMSG9c4pxs8iawVGAW9WIBVfjrgb6u9tA0e50
	 xm03cbnogGtcUb2gJWfDKuSb9bxVKItPlikDd4tJNAB1+lG+GW8Lo8glp3knHhlKOotqi
	 2v562tcjC10fwJUoue/N3uPaTzIWMThY0s99ADL3Mvl2Xm7F+Xr3wwtGd5kYnkL+4sv89
	 REnvSrnmmtaAmdC2I1jvaegRq0yCyxM+Mg6/XIpAbXQk0Y02DxwdP44XlX15dhJw6p0dh
	 gTZmz3DoWcxJ/gzB2TRUTfx6BXaP7svi7EauuBxldbadPUJsZIsQdwQ1r8YUx6isMYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF90606A325
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 17:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF90606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552751333so184935366b.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 09:45:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838327; cv=none;
        d=google.com; s=arc-20260327;
        b=TuZ+8DWKYIUosW2TpDXS05rZebRwb1JOLMqarnoz93Dzo4PcTyT2fQIXe68a7+Yfyx
         k+haZ7ySBIx/1vBKj+MnedoWIVaNufanRJdGTSnMmo/yIJNE3pXBrU5JUz1wmIPZLhTO
         kBDBv1ieNTaogrXPsH7aGSERschuyzYiebJ+7OYpMxkxeLU/j0p1j8db76+tWgTdf/JC
         ZKy2DM6CnDen/Mf6kAYE6dGZCMrPj3MhKgFV42AN1lv2JsEQFOXqTdI/G8p9FyZl2bba
         7CnPkLIp3ZFV+K2sE3P6ufbgrDP4BNSOxpu3hBhkQr1CQD9+N1m+lcTuo/HXjMvJYQn1
         Hcmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        fh=4u7ev3uTIFDnqTG7nt39cWseFvja9q5OJ5GejQ24rc4=;
        b=CxjsDDIOEYm2v8v6h8ccaDGVQF5eHbCD1Dntk0pimdO9Lu/tyufEWXsNwc5nQpO01u
         3M86/6IKo2u4CDMQguLyrfXnKmfBN09LHfvQZLe0+rSaxIxwCX0dYjw+uZfyVtDi1a1B
         piJPVPyA1+Z3lAiEvSncRmnxNbOTLnI1dQHCvsdSTK3YquFNqFw023aKT7qhuqPQEQ8A
         JmvcAJZUGixQzjNoBs6RHFgyeLiycOWVE55bqKNtkO1JBjZ14kDTkzpEjjazDPAgUetw
         bG5RImHwpXizuCtTOIe/O2hj3Qbb9Qk82iOSY0AjOyjC8n3uifa5eercp99ux8reaHwf
         26zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838327; x=1797443127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=DgLu3uvx/zY5tswmc335rR69zzkqCpza3RJHg+2ZeRgI6eN34SYz/OewBB+DwrKyvU
         PONQpu7zb2VcoP+oRITN57OyvLopQl5O6xAA6x4jzPA2mwgiVHGZKc5EsYgc4cR/RQ70
         hoOgUT2Aq2h98bhf8dyaWn/PgkLRa+TBxEaUJevxEEgW8/HAyRvKzEIblAchSTX7M4CP
         KFJFAhJu1lZi32T2jtIFmfH6z7Dip9sR1fM7WWchAHG3iTOaWmpsly9UVQ8i7kPH1LGp
         yGYr2z2uf06llufZT5qNJDNQLlO5+kIguyXNL/JAxHnx7qgBE2dLskPAZEIgciBRwEXk
         H3KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838327; x=1797443127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=J0R4KpDBybtP//8lqnXnn/IrlaWhtjHMdxHGlT6TWpUy4Rx9THM1aiPjlPFmGGkFcQ
         Whs4BuG7yASPWrrTPjLjrDjpwhqDCrJSYs9R+6t1ou+buRBgCJyNPhps1Z7dxlQ4i3j5
         O8C+8SdboZ2JUOCtYWnwFcf0TJaJFhHTbHj9HMputUDwBO7NKGtuxRsipPNUwhniZEF+
         BSLr9Ml83ZfVUOpP9tV/GJ6RqfKucMMEuZ5go2pp/9J7QP54p9EK7gCDxYCK8XRQOR3v
         mtsgCod6pg631OcSgRPTj2JID6HeDPdOviEpNV4OanPI4Q/IsKV7JnDlm8HoGVMRK5zK
         koXg==
X-Forwarded-Encrypted: i=1; AL+hErF9NNp3o+AWS1u0CEZSnlNPSyrBZizvpGeZgvpEbHv0mRvJ8tRKw2yAN2kref3S7PX5q5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGflAflr3lV8I1i/bw9dNscqfeI/XPoU1eMbmGyIOm9oDsflOij
	5PwE+Qk2gsJ6rBcc18JHp5Qy06Q2GG6VBf+UATwE/JU3rNY4Qvbd+1Eoqhg7YIZzZkA5c1XPvm8
	1XYx/vlUUZ4ivogJb1N4oZQMVyVi64bVFNUoHQPxM
X-Gm-Gg: AZFdTZckuO561jZhK4ftkLil5xjNDevGGQfdSvGiMS58tfqW6BVolgedYaGxBEcLa3M
	FAg7vAXTTwM5Lw+BPH9yJudCFrfNZmKZ6u7tyDyvdYMw7KGTkuEjVMrFqEvySCl8d1zGV/b2JOz
	/OxKeicqUNJN74geazgUk1tHGITfajgjVrYJhHCPPpojPFmEqt1kJx2l0BSaGB3MqI1us9C18HB
	udDue5Lei4eBVbBDHAegXpQcQT/zjhzdABlvR/gySe0U8QJCeGek7bV8ABE/N0+hi7Da+X8B+zq
	7tg+/YUP46NaZr3HVptT3/tR7Z6Pk+aJvQ70Y2/9EvZ4ifXKgEJJkKs81XIJUMNsXW+51vpLjk5
	aObegNqXz6kywfbD47vSAwKTqbxQhQna8nPVprjyL17IdYamzRBxd/MskK7MpMgnmPKweMq2wj8
	pKtcpSbdfRELhm7RPzPX+XYRPC4N07bavf4xCgt24apol8YcPdLSFoAcnQDxB4qb5OBbEoFh8JN
	StPYfIJi13fEDMh2CSFmxHJMRJVMfGOLQ==
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id
 a640c23a62f3a-c55965bbc23mr187453266b.30.1796838326415; Wed, 09 Dec 2026
 09:45:26 -0800 (PST)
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
 <20261209163830.476066-9-jthoughton@google.com> <sashiko-outbox-259200@kernel.org>
In-Reply-To: <sashiko-outbox-259200@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:44:49 -0500
X-Gm-Features: Aa3M54osf88nE0Xx-jlRmz2nZRSHosyDyhZ2PmU4mD82WaMsspTVdgxFVNFbaSY
Message-ID: <CADrL8HU2XkchWg3dVFi+H4AyZhQ7FVGA9nUKc4nbJ4xf4eV=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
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

On Wed, Dec 9, 2026 at 11:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
>   helpers
> --
>
> commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn on more user accesses without an mm
>
> This commit adds uaccess_without_mm() checks to strnlen_user(),
> check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.=
c
> so they warn and fail when current->mm is NULL.
>
> > diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> > index 61055cce3f421..1738abf9a6131 100644
> > --- a/lib/iov_iter.c
> > +++ b/lib/iov_iter.c
> > @@ -204,6 +204,8 @@ static __always_inline
> >  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
> >                           size_t len, void *from, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       if (access_ok(iter_to, len)) {
> >               from +=3D progress;
> >               instrument_copy_to_user(iter_to, from, len);
> > @@ -277,6 +279,8 @@ static __always_inline
> >  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t prog=
ress,
> >                                  size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_inatomic_nontemporal(to + progress, iter_fr=
om, len);
> >  }
> >
> > @@ -296,6 +300,8 @@ static __always_inline
> >  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t p=
rogress,
> >                                     size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_flushcache(to + progress, iter_from, len);
> >  }
> >
> > @@ -451,6 +457,8 @@ static __always_inline
> >  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
> >                        size_t len, void *priv, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return clear_user(iter_to, len);
> >  }
> >
>
> [Severity: Low]
> Should copy_to_user_iter_csum() in net/core/datagram.c and
> copy_from_user_iter_csum() in net/core/skbuff.c also check
> uaccess_without_mm()?

Yeah probably, but I'd prefer not to change net code unless I really
have to. I'll leave these untouched unless I get feedback otherwise.
