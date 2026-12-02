Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228627;
	b=3SCEQ9t69LzkEPtUTYmJo9rouxA93FRqLTJZm36ItjvAqpi/zZL6d0aoJKh9KWW3wEWL
	 y7o8crfEZ8Bn2X8xAkKV8uA5/QIxAGCtK2EoihPjLR2X9VXCbilZqvMGF9a7aED6GWWk7
	 BVQirGG0jwYd78IaPmEI9bLt3iTk1A9IAyB7lhaWPBORfNv3ypyM947MZn/fVxI7wSMZ+
	 oYv7HKvcpxvSz5KwLajnj2EUSbXfXqi6aXL7RPzBC0rueplS9lbyKGwxJpNuY9c6V9jbC
	 BBl5Ro1s9LcJEY2InR4Z1EuFvaudlOuBChDBFWYergJVzub26wvEq/OqXAnB4f59jLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
	b=ML5t032Ki74DCvg1KvOp1ZxycAIkv0+vRvqUABRTALlmXg/upmAEoqt5dDAH/YKLKAgF
	 T1XmRnSwBnEFF5Ubb0oV/W/30qHokoesuLMi6MBPRr0WL7+fDWQWIB4zBkTaYYKtSHW45
	 /x/39zwxNqJ9m/Pjwdt4/MZv5NRApNWMO9QIXFXSkDyqEkoa/SlKauKB9JU5Ut3xPxcpn
	 DA8Xum96ZsMTsOeUC2bWSexuvBXjuqEBWWX1vrp6ryNqNs802xWOukbFROudApou7UGzm
	 2VllQVmOIxThjxI5C32AEjKwdmRM3yvTDgK81UA/UgFCHd2JekbMamQbPM06+Dt2tUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZQyUo9G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A6D606A325
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 16:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A6D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZQyUo9G
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51d016c75dso896900966b.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 08:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228625; cv=none;
        d=google.com; s=arc-20260327;
        b=Y1a6x5SIPmTYTMnYsUYYmuLUxAIlnRyImILNJCLsKS3237PEvZevRYbVlfPwb10Ots
         ft1VxSGT7rZMHENxu6jniZKK3EoUaN7rqbQQlHSoF56YS8YGGpj9bcoj5b5LJtEV0B0S
         GbyyjZaoF++v6gOGqAGmv1W8xD0f2Vz3UGoeJMVTMZa05812eE4fNIXustlkZ+vDh2/K
         Vou3pUlqR/nv7nQh1hDIEKiWeGTsB1sR490QYXCaeCcVl3ANMZca3Q95Qj6dwj740c49
         NwDSjsVsFt205zbUEjUufKgRlg0k5zv+F/y14gg6ngBgaK3MIbruHh+At9y1UXAIDqGC
         LnbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        fh=kA/yhLB1PZq7cG91ItR2pMer5FRMecHI8WEOT5JL1QM=;
        b=P/E2oKd4N4oD+A2f7+GDu2mhBPyhJk1zVxG+RqGixteW/7t3Y2+GyyXAxOYWrk7BZ7
         RYHCgeNzdCp/DduIjuu1sWhbI3V0yIDT6ofj7gMLNCwagRg9RlN0lFnza7PizhHS3Qtv
         zISL33Q5RMRfBfEO5iB7Xc0tLW1r6/hBA9Tme68zeLf/IFevnq/pg79xVe3uCOSHrbHH
         SsAB2yMhbwZUbqpX4PaesPM+Ah0tDnFZ8NyOpO5Hab1hHMsjT7pFk5MHlnFsbZ4E0YCX
         0yDTSrgtOhObSKoVMKLne3PLcffbGmiF1vr8gAkgqPo+1nyjTDMwVvwyXyW2//lHNiPJ
         MQWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228625; x=1796833425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=eZQyUo9GfF5u/laLG7Sv+uLvbNMgAs+Jy2cSyTDc07Gt0/tb/XTKFocTht3Oi2Jeod
         RVV4i86qcOm39YPHT00Wu7atP1niklcp7UGN651LFE2z9AMzx4mT4NYoTVxhdg+xEEbn
         BDxC+FUnbOOKrbZrhB7IO+RMbouA+qAIZvXuVEaLgA0m4I8cbzVz5BRaVdME5pkiTTUI
         jztlG8XtqK2V0eMYnrOMiJzQnvlKL8+IyzKoVtpog97VkfSMh1gLbbdqmPr0Tn/XSGxZ
         2li16DyZCoQSsmdmKbHDvpip82y1T4JNKUfTDpVhLpLRnvoqYmAZFNvh1Lujh6EOuO3O
         JElg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228625; x=1796833425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=Sg0/Tx/atlT66ehwYpp9I8gvZynN2zUxqll9UTpG4bBeF6ht52qJPvK09ay4awpfN8
         0VabTjLyqpfeBNT79xIjtzKx6V1rsaUfOM8eAGfKuGhIOIgKw5iZ2WoT1ncwHhH91fbP
         0mGmWmlumHnxRmGDSrTowedLWPnd2Ot5IoEh4u1TP8xVgh6M7/Sdjee/N/LkKBcgPpeq
         idDPLIh2AqEPPBBo2Jw0ZJC+s8VQAE3QONaZvcWmky8VbHOnFk/9iAt5IUl0iehweEXx
         n6n19XT8DhXOiz3IkjIiCwnWjd10d11T/+8odIlot1XexAkpbRGBzfkLrElwPgPxCQ4z
         JsBg==
X-Forwarded-Encrypted: i=1; AL+hErFqec+O491x7ydIbvieOaXQVnDfk1sQia3S7YooVx3lPJHFDpC16aRWyIfhEKQW/DXFr8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qz6TZh9C1XBg6sSsaQWjfnBReGr5/wNHyuJsnVRR753f2Cvnj
	kR/8OU4wzUv3IY33k5CU67lIOgphW+yy1myDjs7fbbNLjMoqypHUQomdXagbwU9DkAL3a3d4PmP
	ruEdIFO+1Teqk5oSlggYaDT7YlR5mTENf9sl0pJaA
X-Gm-Gg: AZFdTZc4L/dXun2ceuhQqVcHymlh6jlaeaPLu2IBAH8hICc2rxzii9OwIW6yV6eT1Fm
	45K+9gdAS1/PhDNUro5ou3LqpzkX8mOXL1EfvFwCHBAiDATm9/ilgmp9UzM4G+buPDu4gpjcV6S
	CoEMyCbDGlICVOdFW3wPeGjt98naUj+m2pjuUihn6y/4s/Y2sojRa2OpZgBFZdmOdfNxX59CiOm
	D66IyrZJKpb8tf5XnN9Zc82+kZuRQP5kOcDR6KjTRuQRQMbT2nsM6+fz/H+50GDiki2asWFMf54
	aYlYKKJpXPFRkv//HZcTUL2y1lPR/pMSXEXDNRnPH4qHhYY+FF1AYkoiHfFGWjodq/awXr1iMCH
	J4gnTQ95X3Q9RQUMt/4v7Cn64p0zUQ/+iretpeHGZkGpFyXgYcagW1ndQTOnleH6v/ysaK4ff8H
	19lZ6IfLSKKlTS7J3ZcoYoJK0eUSCFgCOLLVB4dhXTAFwsDn4NQrXwsqUQNnxuKSQw+bNAja0Lf
	n+AOQZh
X-Received: by 2002:a17:906:1d47:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c513a84df53mr1996816966b.11.1796228624521; Wed, 02 Dec 2026
 08:23:44 -0800 (PST)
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
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org> <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
 <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
In-Reply-To: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:23:07 -0500
X-Gm-Features: Aa3M54rEzvucN-exrgwhQS48oEb8NB6TYWHteVRBx0lM_B4ZxbNrnUKuFgGcF1w
Message-ID: <CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4-AcysFkw@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:06=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 16:24, Dave Hansen a =C3=A9crit :
> > On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> >> Also about the masked user access path, the principle of that path is =
to
> >> be branch-less, the whole purpose was the remove the test/branch from
> >> access_ok(). With your new check it is not anymore branch-less
> >
> > Branches themselves are OK. The problem branches are around access
> > checks because they potentially allow transient execution paths to skip
> > the checking.
> >
> > In this case, the new check forces a return before any accesses happen
> > or any bounds checks are done. If the new check was incorrectly
> > speculated, we'd just have transient execution doing what the
> > *architectural* path is allowed to do today.
> >
> > I _think_ that's OK, at least from a spectre v1 perspective. But it
> > could definitely use some more eyeballs on it.
>
> Thanks for the explanation.

Hi Christophe, Dave,

Thanks for taking a look! (I didn't know that the masked access
functions were intended to avoid spectre issues... interesting.)

I am happy to go back to how v1 was doing it, putting the checks in
the routines that actually do copying (and already have branches). v1
also added the check in __scoped_user_access_begin(); I won't add that
one back.

I could put the uaccess_ok() check behind a Kconfig (that perhaps
depends on CONFIG_DEBUG_VM?). What do you think?

> >
> > I do agree with you about the code size concerns.
> >
>
> Behind the code size, my worry is that for a simple get_user() with is
> more or less a simple memory read, we end up with 3 memory reads because
> we first need to read paca->__current, then paca->__current->mm

For what it's worth, I did some text size measurements. :) From the
(quite long) cover letter:

   With defconfig + KVM, patches 10-12 grow vmlinux by +11,702 B (+0.027%)
   on x86_64 and +65,428 B (+0.15%) on arm64. v1's last patch, which moved
   he warning out of line, is dropped: it would save ~25 KB of __bug_table
   on arm64 (but add ~4 KB of text, and ~3 KB overall on x86_64), at the
   cost of warning only once system-wide, and of fuzzers like syzkaller
   reporting every such bug as a warning in the same helper, instead of
   in its caller.

I did some measurements of v1[1] as well.

                        inline WARN_ON_ONCE()    out-of-line warning
    x86_64 total       +5,884 B (+0.014%)       +9,714 B (+0.023%)
    arm64  total      +40,948 B (+0.10%)       +24,609 B (+0.06%)

I was quite surprised that v2's text size increase wasn't *that* much
more than v1's. I'm probably going to go back to v1's approach given
the feedback I've received so far, so if v1's measurements are also
concerning, let me know.

> Other point, is current->mm =3D=3D NULL the only problematic situation ? =
No
> risk to have ->mm not NULL yet not the right one ? Isn't it this that
> had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to
> guest memory if current->mm !=3D kvm->mm") ?

That's right, current->mm =3D=3D NULL not the only problematic situation;
current->mm can just be wrong. I don't think there's a good way to
check that generically. In the KVM case, the current->mm =3D=3D NULL check
would have found the bug, even though it was *also* possible that
current->mm could be non-NULL and wrong.

[1] https://lore.kernel.org/all/20261026215226.3713941-11-jthoughton@google=
.com/
