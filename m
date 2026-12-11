Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=L3PRfweMmPQTTsntAOdSjdmU7PQs/CWFlhjG+XF3PKnBhIOsVpJXR6mCF+fXZAWLy3Ks
	 Ti/Z93jXDvae1NaRJdZGn5BUjh7kkJg2CMUIF+KdVYJjZESjoauJfOdgAcH1JLbT9MBL7
	 rQSgm5CjAq6bwUDtikkhx5hcVuZGIKnL3St2kkF3bDN7JTg3RieTw3BQhiWze1ugSjT29
	 TXe1twrAWGNuOB23TA57es+v9bcRzPxgz7bpOM4/qz8sAVTJKgTjX7lBXX/JLSeHgi11E
	 NjQPtviiganj3qWHkIuACqnDKc3jITKgO3yOiQY2+ilZv+EtlYuuNaBnvOnyvYW1iEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=mhROcs0/ziLbqwbDz3pCh/yqGJ6VuNJvqEUPF3A844uOjrIDEV2o8gx/sXKEKNSoJ99F
	 zLjrnESOlQJZUfK33qERUWTiY1Svk7VpmI7o9r8DSb6wOYPU0UNDQ2qmPvldC5M0/BA/K
	 4aw7FJ7BbrwyMWRto0tlLAkePkPCUKH2F08z4j8GNyA6hzmL2xb/qZhvZeA8RIPdp2SWE
	 8FkMwDETeS5Z12uK/0P8sg+k6oCpxvZiJ3QrY8/zrh1MWxsVOaxGfcRbcxlipwqt4SEVG
	 Zt6D/Tf5MBEoDh9V9dY2E9m9/qBGTC6RdgROHTKVn77KHYmwBEgfBYlbDl5iy+gN+pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4093606A331
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4093606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55410acdb0so163494266b.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=Y3pUtsHvcoDuCX8SBSfVFyxpfCoSxkcUp/bNEqz8qNA7sFAr8njndf692Dz1GKogzU
         cWRo682ynAHGJE2MWEVXpMruHRLvsmLBeyCudn517AWfKdE3zZsC+DEB4pjXBOPI1+GL
         f6e/xMku8+jcavzTWmrvRMZw0JEpLV4V3ZdI1TA1Ns21uUTkajCh9ni6A6JXA+SvSv1p
         WQ7VpQDahJb8k4KUeD9x3MGQ29d/x2DFbtM8v6yDo3nbj97/qRC+Y8RNC6PK7Dajf2Zj
         NcRnXlS/QU1fjt87VOFgA0rtnQSwfyFaFI+jqKzV1rRbscAilcGr+cUpvLyJuY7AIS/e
         83yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=ELMEb5YikSJSO8uFhYTW2Uz5cuKblV1H8O6irvTAmKE=;
        b=qglRNK/15Zyea8uSRxwCgjgS05oc2YHINtuZgRHz78jfRtKIO3sK/Pf4vey9nnCmww
         UL2LuFcU3cv2MA095wiK2WD05lElYh3ayNhZ+8NHf+b9RoR2+vsJtH/QAhMOdN3z+WV/
         4jVZV09Ymbp6AFcrcsQix95T/L2oU3LM5X2moxpzzq289+Y00a4CU2yioTQtA2oA8oRm
         wAXYukARZZNKeQYUWzPbG9L2axVofEJ61ijUPJ6Cb+5BEqPZgFIaDOFhOjqyLPq+8JGt
         DleAkKjkRjzGCquYH5R8Nz1Ou/yQCVajiJPcyb9Cxs8Z4eQIDpHFpVCicI9r87dr4v/A
         gl0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=U9Q0DoCOXYJ5J9FkjGlfF4cLs9OCXgG1upLTdDEc64lZg6O/CGqZMQ+A/RUdL0GlEK
         hnouMp5xdw2ffarPnZXetbRUBFeeaZcn8hbJsPBDg8VBvU10rX3Diz/4wsHrD2VBN/on
         0yejEqRPHMuW0dVd6LRn5oLYb8YPZgow9KLvQVQqtCouCRr2DVAy4h6Rq8X9yoVHo4la
         QYOH3qfAgIRaexJI2tZPYu73ClPDfAvP9qfk48V8UqXoiYwuFMrxOZhuckAAX26Gc2tJ
         FTUe6ETF3Rnt4ASZtIbfqSpodq47G9TNGgJzGAXDt1wXNW5XS/NNalKksNija6iHxat8
         D/lA==
X-Forwarded-Encrypted: i=1; AL+hErEZC8jH6qCNa8lzeUAiPhhVO/2bhkPBj5Uko689IhG7hiwJ4C6ZfbdNzPtKQoler9TN6Ow=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qrS5ER38Np1K6lkofaNsZo4MA+ys1SBQF/WFMsuklF2z2lJ15
	nGTWz+28o17xs48evZuFPoD/2liLe7KeOmWLYmGImbwo3TVjkgtPhKEVac5olxK9A82qaHVbbzl
	ZnqeSlmAcLa1tzD77D+SnW3Ygt/w849iwi8csG9n/
X-Gm-Gg: AZFdTZd46ZAsQXS1uWhJrXW/xI2M3f8Gemj4uZ1CAdSOjPeMbeK8qtQ2sQ5CRPZlOov
	itxE71F8xOmXMnR0xNU/3kUbccyrzi/gNfozr064eVDW3nUi501h53mrB2RKdf64ASQDKHvHgfZ
	lbKRENrbPYTtJp5AeDxKwNa3jlCqshvAs4xCJV0+X1ao4J1qK8E72yrgaHe6DK7lRaG8OG8z+mF
	0omqiFaN5zYBNjCdHs23AwbP4acyj4ihGM8chkbSKxce6ptTDKyn+WOKlSMFtmSNIPf8Sv7+FnK
	2LC9z1/OK7oXWzfN4B0z8ArtaQO5eNAZqRDRMz8EDsGSDMvellKg/4R3qBCF+YhePbJMpt4Mbf0
	C1vwrrJbeSPRiiieOTzXlHm4rdjm48Gy5u3jBC1sDlpx1N4B2y7JyBN+qH9bH1nYUP023KElPXE
	yYj2Tb71s5xnQEORBEqepipZuR88br7tYdV+rojus+CWB0jtbmgqUs0IbZBSs+t1OdiF43Y571Q
	JYXx2ju8P/iM3RSqBZwyRySHgIu407zichHwHyVylKIXLu4bFyHDXZ+
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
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
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
