Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843001;
	b=i3T8NkiB+FRJBPYio4B2AtcsfEXfkgMF96AQCAFANgjIFCAidyhtM/f0hMn488B8l2s2
	 NYGsMPiQgI6lct5jwwERIyTDctQVO2UE4UQfFC7q6rN4XmmjSIx5ZLeuhLhKFS+bUfFBs
	 1Dr+xl1HeWux+TTfzu1VfX50/uq+eJJWIU409QIPznedxg1v5l54z3i26/EQNqCCihB0i
	 M+Fy2VxJDsyzJEcGD+8qw/1g+UGi6bt1LjIn2nBYyYqlAqKIgs2H24SNwEaX93kgGvSkj
	 4PwRSBTgX7sm0nSp6Nbk32dIP+3mE5YhOMGAI5r2CMLZjYsB32PhHNpfI0Pj1GMKtFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=GWrH4gW6JhTlw2VaBNXNiDoRo88uiIOivzgniMyaC/QX8+qdx5PQUe5F6YTr18+xK/lF
	 Ja7fW6PLmxNf8E9xNrJAdGLijVBVG2OwLGfzAv/6im5lpGTDtTABtbJaucbLK9Th+lvh5
	 jXMvx0WC0BuklfhsuLqQOxRfJp0Y9dfoM1Pq8+51o5gM2asrZ4EzJOyVVN5MYBLKB6xDY
	 ch5as2YNgZ+yr1GI01T4ycMk5mT1gWDTIzdMezmOTc4mhAyhrjEoInQ5ZI2NQYh7De0iB
	 ZQp6Gr1OcYdh/5id15x/ETntaYkLvHPhUE9M5QQQtaZDkxKRTPbINqjfwZAs26Glb5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A5F606A68A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A5F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5235be7be9so182788566b.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=cgw7UYNDtFhOO3tKPcdkKn+FheMEyRx87Pnz+0ZTIAGRUmJS1IjJL9Ayy8LKYjczUW
         Bka8nSUGn/+6kh2pm40j2DlenZNlaAm9JMV9Wfk2ILyYBsCSZGS11i+nuwICNHP7F/9z
         0bCxVyj3a3aNmASxpC/Y5B4ejOM1pb+/48qE0NTpe1+HSsb+1EJH+aAqT0pF8sq4kZjJ
         9q428f66blax0Wm319cXUApL9ENtSMYQ6wlyxhA5EjAEcRcoEain7KhhRXGlnH9re5n1
         mak+BYMg0EXDJESfQMo9hbsdbLwj8ENM4PJ5sB1YcAodFlyrhWlWhZ7u9NPODCOebcpj
         Oq2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=1w74A84h6d9LR/dRqnJgEL0kfjiZsjTnhGh21zHUoQA=;
        b=schzPVKpyrEpASndV0+RAxBmjIE3o5SmlynoPKKDK8XLfHzlknymIikL03PzJb9SFs
         38GNeEHsEGDj5PBQegNRuvOwYuSrsciUzRNyHsBEFBcuYFouDTPXr1KpO6wEbloVJSNT
         yhfvivMpePeGUZ/JtUO+thWFILpvLbop+efuKWxwPeH+VO7ZmngIdrAV5wavWkcSckYJ
         9sUW5GXdnuNMQWKnUuiodXhneI3AUVdqh2jydxq5zbts+Fb4OLpLTag1eNvNmTira55P
         +D/agiUDXaRwL0/cUzoLlMzz1+qn+R1UdbI4i5U2674/MpbQrybwy11AfS0XJq/9g2AM
         zyTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=HjdLr9MKrWSq4DPezMCqZxqApOG83flJp+oHL0OJ8Mo+sW1gnZcDeG+SIVKYlhn9x2
         39p2JazdFOgkXYZ5n+wKs4OjjCBmKarBrJ+eHZBL8vp6C6lT7G0qiE5CZ6smFgGueXHL
         /VbMz6lbu0JWsvl7tpn08ubxa3b8nKVkzwE3yCUWIhkYvgf/ygGlDTGCHWl1JC0Ikl2A
         2+nOuQfED1Y2gljLp2blojhJ1DTvtfJCJy1/X6UV4U3xI4LFYpwwdhOKFa8/TgvewL+m
         JMvSf2ph1FE/VZwjnUBVbg/YJBsitPdSgALpZzb2MRN8WxWMtmcIC7tFnTmm3bKCuTM3
         FD4Q==
X-Forwarded-Encrypted: i=1; AL+hErFuLpmYlioESTMjD60DP+ceOdWuqau1BNcjrvJ55M0YdtNEWvQ7SkdsPQlwFsSEYyRqdAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMZVaP0NWP6sxzyQ/JD/S5Ts1Y+punWnMBcisjBG/mFImFfV2d
	fVk1veYAhidqC2rYVnsYJigIucYq7iMAEkEaXyRvAYdAw9IHdZqlD/DYw0sxTXe5CUpxv/DkZgi
	Q1Ux9+EVCZ+l24toV553HryVPTOESXn/JPjbV8UuJ
X-Gm-Gg: AZFdTZdgYFDap+Tsj4SVp+vwFPa06A8z1Ki7nEaaR9Q9dfiP1FpGZsRYA7AU9jcjBH2
	JZI1NQQyWdsOZHN9ldCnhqSQ9eEbGyS0yqLt3YGnQgga+XE9fp9b8ghf5gT0Tjq1Zs25nadAmkw
	hkGuTfKuUV8NFthRPKFdQ6+f4hEnY6kK01dtm8gkschb1l7qdayHAwzLyhkUMTUw9K8xWsCs8zS
	yO2Vh7K5sTDlC6nIezk1/qNLp9AHCZCkP/Lp6yN4jKwQC8H1E3eM8lq04qDJdXGITPrgiOh8GRA
	Ns+n0CsjZuVIUO6XQ8YzgBJj+J6DpyelQkh9pxzibZHBTh8Qvu8KzZj9B6u0PS0nVrX5AYzB/ij
	1qFF2mRRj7rMqyGlIwuHGXjADZrmEur6o5/lUeXGdiyvlP2/4H4hTA44H9j/k/mMSugI1SY/Ka+
	kxTd55goUOVMBfbrWSOaA51TplG6Gzk00XlMPiSPETjarRG4NRzFZGTTiNTCDvRLKnn7ZWc4SMn
	qC0pTfiZqZTXbK7EGDd6FoxO9SWw5NdYA==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.
