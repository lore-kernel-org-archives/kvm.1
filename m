Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044626;
	b=2THMz3sfsW+cYI80DT3vpzO4S8rlrLfY7mt4WeNL/qOHPhTPDLbk57Ny1cOBWNAq/4n7
	 QtZ+1iW/gKqD0aVTlZOPHQWMion/UdXS5pGz8OoB+0vDkgqZJWcvq0xtfklOYu3X/yc13
	 /RecGo4Rn/N5M1lloC0M4lUnjM259Sz/gHl9CpuYYaavObNzyK4YhW5fdmxIDrbgRKLnx
	 i4/cQ7ZhEDmcDZFRzvZnrsJOuu+Glv4jUZxENud/dKGsOKCoYwJIKt3h52xF9pdmR2Wuw
	 AFW43D3lPycm+utQROVq36wcz9LPflo6Em34jFFk7oqZ7OeYq8z5v5QPPqQSnwMw7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m2ymVcNa+NJdeZijCBjVDeukeet/UiYN1QAW8+/UiOY=;
	b=EHOymLXUUG1NsZpSF8nPTSIb+52RihD3QUWhIWxuTQ+u2OyPr/CzeP92r376E4orO6/L
	 iVN2osHpqHcLfg07DtmoqArrzWA2T1QhIyp1zu5XkhgfV5oNcBEWnIBsw46omxUoHlK9u
	 qvjgdelxiGqC9dWukwAgUnZ2iK8QuPzI3kqCyCJ6qpNCLX2MZTGtrIvjWZlUOjJOZ8vd8
	 o9kWa8leNjGoO091x8YAyFJ6Ey68FlP9uAkkTGi9thDtxvCIo9LnjJW/ByH04mrXcFcLe
	 ptf4UIgxpqtHRYvc2mgzORSeOO9sLrZGUdzQzjaBlCJpfhlT1dfCsz6tfZ8D7V/HWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yzwj6WXc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529C4606A332
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 13:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 529C4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yzwj6WXc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so99731345e9.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 05:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796044625; x=1796649425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2ymVcNa+NJdeZijCBjVDeukeet/UiYN1QAW8+/UiOY=;
        b=yzwj6WXcxp3I7YWOfYeDbmyE2f6gZ6A351cQohu/nYwiSz2I5GnA0o8ZB+DVfd624N
         cEtt7FSo0ThN0ED4a9TkEHa0gI6Wy0DQnc7XvJgti64GU1dyqJBlDDNGCjQtubdqgmsn
         oqNTMvu+MtEo254BJmFZmnP0+tdcuLoAx1+af6y//oCXItRFiT/9YCskOTc514OiLHTv
         EVgs9yDovxdRc+rKOEgIG9MbkMz5E04qcS7v9N5oY5Y8KRPR0jUOgKOjX90u8SYvWUck
         mWTn/7IgWStleqDNk6uPWm/Q3mZsq0XHlOD7bFgPZNomXC+Nex37q0tp4cG0EetpXQAZ
         EBCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044625; x=1796649425;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2ymVcNa+NJdeZijCBjVDeukeet/UiYN1QAW8+/UiOY=;
        b=kswoCxmGr7UaOZt1fjTwIo/T1kro/xM8q7/veFPwV3nZRrgADgf/e0Qg84vvaxYCzr
         qJnfs2CiZQNI9FF1jJhCrNrnmGm+ljpL4R6p5nFsND3SBRUqIx2W3WCMcFNCLsi3Q46E
         +2/CY5tpPdHJfFrXFeMT7fjg/AXa6DRHRJgA/kfHxpUDZ9a8mmqg5ZRYeZ38j0WBUua+
         DSPTqRDQDYvFlEqZLNStUy5OevPFpSweElMSVjvjsg5XUzzKrfFoLsBOVj8KgHQD5pZj
         LpkdtFPxw134M11CRdJRv9USPB8LiS+HY+5BQgsDW2R/awIHZp++JM6iheeKSetByz1C
         2K4Q==
X-Forwarded-Encrypted: i=1; AL+hErEYl5T4gRU7UVIeARsvzKiFJHAYidsqgflhSsrYgSgbe9fuukQaHqH1xdl+ZCvTJtEkTW4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IelIozXVTt5Auf8ItV7S9dsDeClsgrIFBEUp2osS9C6mm+HNL
	r51ILh+qMdnzfXsfe7EKwF31DwoC3EqTIay0ffES2GHcEOlMFB7uQFfbYpT+9esCaxA=
X-Gm-Gg: AZFdTZd1fnvb28ZgTt5eWo9kN3Oi4XxWFa/mV+oROr2W8TBKhXSYwqUWaeYDlDhMtm5
	wCFQi1cp70C3flF5SRxsxDGmlOL403PtoqumrGRC/XjC0oP1LKr8RRE6lys0Ae4QpvSPTDiANI/
	g12U8lwhoqRPL/i5NVnnjJlr1J8ypa9jqFt44R5xncShP3McL3RrkKYt0isZRZCtu8W5/5oFAad
	1vwG63Nz2y60y8WPiIX9zomaikANg0IJkwEiN/tdXJrHlHOCf1A8r4QLdlSmq96I+Sinid8659A
	0ymapLXT/hpXlVLD1f9o9S8XPwKPlfEyAljoptalseIAN3lpfzenORXH0JZEa4lxRGamZddCS+l
	Ub/HAjoHuiSMaLdfa6jwmBlwg1/7eB1ptC4nZv94jfHofXySvUv5yhIbYSwhSEhFITQnUL3lOvt
	M6lj53BV8BdhI6Dzi/wnoD86vw/m5ugn2drpZElOMS56KfzW2Wr+GAISz/MuCWYqzjBiVZQzI85
	DKoZKQJo2pDh8QHmsrnXiru107L0nV3kUGmS/G87piv59Brhk1Ro1xgGcXP9PBk4KwvnQ5eNLMj
	IYM/KKj0bkmmpIqecvtZGIJ+JTga
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr713735365e9.16.1796044624662;
        Mon, 30 Nov 2026 05:17:04 -0800 (PST)
Received: from draig.lan ([185.124.0.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm209449825e9.2.2026.11.30.05.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:17:03 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
	by draig.lan (Postfix) with ESMTP id 80CB15F88E;
	Mon, 30 Nov 2026 13:17:02 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: David Woodhouse <dwmw2@infradead.org>
Cc: qemu-devel@nongnu.org,  xen-devel@lists.xenproject.org,
  kvm@vger.kernel.org,  Paolo Bonzini <pbonzini@redhat.com>,  Peter Maydell
 <peter.maydell@linaro.org>,  Paul Durrant <paul@xen.org>,  Stefano
 Stabellini <sstabellini@kernel.org>,  Anthony PERARD
 <anthony@xenproject.org>,  "Edgar E . Iglesias"
 <edgar.iglesias@gmail.com>,  "Michael S . Tsirkin" <mst@redhat.com>,
  Richard Henderson <richard.henderson@linaro.org>,  Marcelo Tosatti
 <mtosatti@redhat.com>,  =?utf-8?Q?Marc-Andr=C3=A9?= Lureau
 <marcandre.lureau@redhat.com>,
  Jason Wang <jasowangio@gmail.com>,  Hui Peng <benquike@gmail.com>,  Mark
 Syms <mark.syms@citrix.com>,  Feifan Qian <bea1e@proton.me>,  David
 Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v1 01/21] hw/xen: Fix partial request header handling in
 emulated XenStore
In-Reply-To: <20261124232247.23169-2-dwmw2@infradead.org> (David Woodhouse's
	message of "Tue, 24 Nov 2026 23:22:27 +0000")
References: <20261124232247.23169-1-dwmw2@infradead.org>
	<20261124232247.23169-2-dwmw2@infradead.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 13:17:02 +0000
Message-ID: <87h5gy5ui9.fsf@draig.linaro.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

David Woodhouse <dwmw2@infradead.org> writes:

> From: David Woodhouse <dwmw@amazon.co.uk>
>
> When a XenStore request header is only partially received, QEMU copies
> XENSTORE_HEADER_SIZE bytes instead of only the remaining header bytes.
>
> Fix the length calculation to copy only the missing part of the header.
>
> Closes: https://gitlab.com/qemu-project/qemu/-/work_items/3644

Should be Resolves:

> Fixes: f3341e7b915 ("hw/xen: Add basic ring handling to xenstore")
> Fixes: CVE-2026-61403
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  hw/i386/kvm/xen_xenstore.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/i386/kvm/xen_xenstore.c b/hw/i386/kvm/xen_xenstore.c
> index 0dc0edf3bfd..7d6d6d5cbb7 100644
> --- a/hw/i386/kvm/xen_xenstore.c
> +++ b/hw/i386/kvm/xen_xenstore.c
> @@ -1218,7 +1218,7 @@ static unsigned int get_req(XenXenstoreState *s)
>=20=20
>      if (s->req_offset < XENSTORE_HEADER_SIZE) {
>          void *ptr =3D s->req_data + s->req_offset;
> -        unsigned int len =3D XENSTORE_HEADER_SIZE;
> +        unsigned int len =3D XENSTORE_HEADER_SIZE - s->req_offset;
>          unsigned int copylen =3D copy_from_ring(s, ptr, len);
>=20=20
>          copied +=3D copylen;

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro
