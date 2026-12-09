Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=WP+cU9Fc2zXp+wLtlsO379X9PvazfZwuCv4DDrMqOgwOyZxXZxvTwbnsxHGNm1lTACuc
	 dXvsZLXc/kx9/L/igSe7ZiTmebX5Y/kKL04gRqZHu/0tvYjc8FjTdS83YFvEGmYqJKGa5
	 w8PA+8OORdL2PBTQOmOi4FsTYfNsWjdOE1XQsUl1Oj6PF8F64lmsippD/4jeyBlqHyxdU
	 vnoixS68h2ztFTdXg0eK0g0Mq80FOzTaGZ6HfiPSM0AlIfVnQJFITpkl+Im/EFquCqyG9
	 jxLXDjjXzlhRKV+HW3IS9HhWPDmuYcL6Oyb8v5/Y5cO3aqbHvILZVoI0E71J63RUiGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=AFye75ou/Scq7lhVn+FITGy0iFqVXpIVExG0gNVolFtloF3RKiZ6S8TVF+xBvPOuoG1j
	 4NuBeKnlTHpIzLDXSq2lsctRwWjEf2VJ/qnSF4h0yeEAS+k+fI8r1broa2GHJ5rLLdFuX
	 1NPipf+WfqJxjqQjv2+rVX/oydcvlBtFG4na8WBshnF1v5K3kobRPjhtc3kI4ZcSQ8Tcv
	 AJUIK5v5eDCI8RhqHIvMuiE7VOXgjIYnbti7nzdKrcW1838izIYpxyUvLtIbxdyBn91xB
	 0K7SSJhLu8UX6Hdk47KmYtBvKK1MzLbnREFtLQ65375prN+0/BTiG7GJqnHLmlyrn4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5420606A330
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5420606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5273da69b9so217526266b.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=pRfUp7RaXlb6aqIs0TXILbhOyn26I6AxKHeGruCMmFgsRIaU7VqYcjVUqT9t1XAA23
         lxTCrPkWdnqhPelAkwA+gklvqtAVy/1DF90sV128J3ExmKnjuFfP4b8s7hGcBi6rEFKL
         q7vPy9hnxUT/CRGc1eaRSITSBYM6r6lvO9viY5Jhe4nj9CCu995CkcGsP4+aRtli4gFG
         GdWEbYnJiRi1dQQdbZHyge8fx4wmRxBxmMIha/xasvS2lqZ7gW2scg25BQCZIs93uspw
         WJBpUhGo6GHVKCgVwwbB+mZ0GHbr2yW8dzOrIf5haVVpP/KGsOs5rDmmVFScUvSCSo0O
         13Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=v3z/tFn/JaGMqzH7+kr7qpivL6z2VohGa8dVYglDRRI=;
        b=fzwcrxSp6nSi/WNXrFnILMIwAWHdosBxGpveJVrFG6G/f5dftE2BU/5Dx6X4+z4Y1H
         9OZ5RrEBGRAQ3Sa1ez09mlZNE5RL7Oy7dLPbV7QCld4kCr9hfxZCMIOcKsGSMyDkrE8N
         LELFmc6Rdhu3mWrJ3YgpTxMoW0g6vhdhKi3H7UbaQ+y15XmV0TJej9zdVTK143rkoV2m
         /GWqJpztAgr+OpkbpCBleYd3WThLejHoFgaOv729R73zxZFn4HlG41aqZo88A/mSFNsy
         e9d6JWxe0A6LRipXBjHSaHWfNZ8NilsOWr/XQphBcdSa4UhPljOPWcRQxfPph2Zj3pRA
         udvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=adHA0ABoMkCUKTJX2cpKfnqUDDASM+QZo83ZTfBoecWmiswOwvhnP8EJJC4VxWG4el
         1eFsmO8AqB2/BUSdyP+dt16KGURtwCQyrnWe41g6mfrFHxxLQvcUYaNIQEMwPBdPo9+W
         wrwcMorNaIovz7zqNBoCAkNCrGd0a3VMmqnJz0cz/CdUbOtdQfOAeYFYbRjWG/iuCxSX
         I8QxT6J4ZX3sKJSstCdDPadXm+HJ6CFIreQXWGpvj64eZ9jD8WR7KDR/KLxmpFIpOP9z
         sk/MTBk68JJmlfepryXajDaC6SySjn9+w1IZIkuvl0bDmN56JVKBkiEEoBZwXIGbnMso
         Qi9Q==
X-Forwarded-Encrypted: i=1; AL+hErGfOum8se+CNOS37RLLXa4ue/0dXQOROj8A9dNLk/LHUXJ55rE9njI0uz14PQyOV4tJm2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Zg3eUYSJNqsexfS1CixwIK/Bb4w1XTnT6lAg/1P80yc1UuvKm
	YVYdUOdvDmx48x9ZBebvNzzCL8AOm43CgaVqNm8sQ05lR36TcBOc6ucS3Uiz1yqN4cgZeOD4Y78
	daU2UcGJ++1DquYVy56x2mPJ/b5jtbdwJZtKckFWu
X-Gm-Gg: AZFdTZeVJSBSkRsRfwNJetcCEp05wdU16SczyRSdWX07WPLexMF32TInumvlmMuzBUc
	lpMxC8CsDs7s2bKJMsF7oKnP8IsdVqFfeEbG+CiSqMZVQRcw3beZzwbNPmycOH+B8DKUDjECVpo
	1KnLiMFCyQx7FjJvDNAMh8lOnZyIGJ+DNe5Ku99o2BqoP6GxJZ46i/6OZr4F7qUDGUJdsWJ97db
	RUzcQFDkbnlZBGDan5Nrw7IY+IEdMb6IZBU0UV+DGuXOf9Ia5wO7uAxGuUAGTLbrgnXpSOMgnV2
	lNfMRcdlcEsUVpdOq+D5dx/dtDTpQ2It64mgAoektVv7P1R/bym0+P+lvgBql+yOy0qBWa0hFc3
	nVKDouLmEfrk62XyDWP/5elKIdMN4AVxx9oDo+YfgaOphZ2e/mtqwDMPoM1+j9u/RksvkOZ/xS+
	44wS22t9K8XE+VXwgwX3K2UQiC4o6cKdvSDAo4PX/ZFZLmiAN5s63FQIfD7byEwxWHuCbnaFzTV
	SRtGAyyqHOU3Bl8E5Sixmob2LH+J0JQbX6kZqz9ewBcvtt3LUxv
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
