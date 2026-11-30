Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044654;
	b=PpIEvZtoesustEirEvXq4hgQxdJn9I2T4tM7sPovL9mpaWDeHYJfhBVaZ+JZj0WPBJUq
	 qS2xwi5SViHS1vvfyVYEEALNRiBoLXK6hbYkpdvf9MrqFnTGOXOG/DNJotd5DPDBtxBDr
	 mmmKSvp5kKJAbigsK4RSTkoGDF77ccRdFQ0j5BzLl4AY0sEo+Wsq5VK3rCdnDd8YE8s9U
	 dP3+vdE8t9mlZ7sEVcL5n5xhlr6GRuxfNfW70ztrKLWpsiBdmWovIte14qBuq5y+U6aD1
	 X3D5STptn+FCkoI+1WKqUaVVTXuqMdu99x0g/itotz3OL6DUDwk0BXEI3qIDrOMawHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2+fttonPBQr6IirPDLGjAGTFMFZrI1L3EIYCnGBQngk=;
	b=e7sflklc7qAO9HkBbvbfL3EI8sAL8Bpidzofoxg7g6L2iBT3q3X8tHsw03jQFubG92bK
	 dtFFV/ohRGVcklZeAZodDUTrNtIT7bsstZxtJGa2Ik2IK7xW0zEBVU1ZF+jH1okmTJdhU
	 p5eGViTJSdFOGFrJM/DgQgyX4wLAWUrjRezpHL1LsMPc6hUDfhQjts4dWeb7OSfZvuznC
	 CzLyvsI4y9OY2mNDyvkiio3Inpxfs3xJGgjlQIjJZuRMygvgh5dE5i8TPA3Br0dvqxZ7h
	 kJqUmV6v6sG+R1seWkU7oJ2ljr9M8iVXpSZ0e9eiaDegkTG8D53ZZKXrVSGC53LdH9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CS8NDlVS;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FAA606A327
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 13:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FAA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CS8NDlVS
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so6083938f8f.3
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 05:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796044652; x=1796649452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2+fttonPBQr6IirPDLGjAGTFMFZrI1L3EIYCnGBQngk=;
        b=CS8NDlVSWy8OxJHBmVTtzwVGFhDC0nHM4pA4ZTYutflQqjuESB7sQ1o11KVcwdruIT
         HC5nIVKDxR6lfgh3TbLERG5E1YSQhXWUv79porwh/WyL6UefmUG5kKLHMolhLHp4+D89
         2tkpq88HeQ3Wi7hZr792OEmNpP/YbLT4DFgtVInnoJX3gD3bL4b5TFkDrqd5IRePctBE
         9h5Cv1uQ+0MO98hzYZTaO+eTWhGUc7eyTUEZV2XgJPtk+tnPqlGCeF+W8ncThj0damfQ
         1PDNx98QbYwutEfitPsaRwGoFmA0wEykOAq16fzLy3oUK9THA9gF/Sd10LH2y7nge+PQ
         49vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044652; x=1796649452;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+fttonPBQr6IirPDLGjAGTFMFZrI1L3EIYCnGBQngk=;
        b=rPcis3w0VXz3tWezs1r0hTj8BqL7tVvBcTR0v5FxPxI3cSUHUCdPiTj1klgJeM+c4r
         oadLGDs1EqcY4OfK2jVb6ttZ2suaHRqCQTaE8N8U7cyVMud3B6XMzrxYeNF5cDt++NDF
         DeCiQQTEW0UkCPZWsdwZv86YGslkJgCiCIt54teX147orPfLMIXHlz0MdnxGOCE/FX8o
         I7mMMGMYd4iBEs03cwKiHs56OdsQI+T0K3agwOpJ/E9WASy5hUQDm3Fcu9cg50LpQ9i0
         F1yk7SVWnm8BCoI3d1O36JghboWGqKOCdbSolMDKtHv1VfXT52blTFV9XIXIVej5vXFF
         fnpg==
X-Forwarded-Encrypted: i=1; AL+hErHLuRQX6rbF6lXEvgCtCDzoBYn+Wq0wLkUGVEptybjKpOvNwxzA4Zt8mHrDPhWIwsKwzQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YUV1F8VA+veopy4k1u71sjvbTNHBlX998+41CuIiS83/yEYHY
	VvcuyPv7lZkUHc9IKxujjJ4hsgmCD89f9qS/bjjYDedbgX6nDgcxsK3/8i4NF6KXBovRfrpApkq
	HE9nR
X-Gm-Gg: AZFdTZfbm4iXDkT/ohqpfHqH0WJPicaV3ie0mc1lyev2JM0xlTWS/voe0fsDSZ+0OyY
	n4NSQpjUqgsUZbnt5fd//z3itOz95OvluLziFXwRpSnPbBhzxWlOiCjjDJcUhOmg4p/c2GZcF7N
	GZ3IiWo8C7m1fZc2KYSs9jvXplIdMSubnv6WM2bhlsaTMKswgo5APXkhE4VoeWkISWgvs+zUxzY
	CZuHG8rK9eRSMK6lPvgO42XL2pZXQgMVTGREsODFEUF7oOe7LMOcahCm/QEsCA4PtK68JV7Qvi6
	uR5WupsZ0/57TUE5W62+Rnlg9qDxOXFz0GpJKIMoR70t0TRXVWWgSZ+2UQxnuCJzTjndpNeZ2yy
	rQywtqPojdltKK750X93AnpiK9vwWQ2xMDyPze82xezwjIfYK2VXBywysxu7Rh64e0d8PN+U2xe
	O8MrhZwYZBKG96p6qLNSiY1EhcmjNG5+T17p5PIWwHBw6iQqJswuV2OroadfZ5B9zdQdlDlXrFL
	tj3Mr8OYuHnI7jOHLdCTT4ZSGeuiJjkYDX/CuRm2t/7J2xqwwv9PGXdkCF/SFsUhjKWcQoZjnLC
	xFJ8fNs6Vz3lO59IbQiQi3a35TDEDQ==
X-Received: by 2002:a05:6000:2dc6:b0:4b4:55f3:a7d2 with SMTP id ffacd0b85a97d-4b455f3ae70mr58829135f8f.54.1796044652331;
        Mon, 30 Nov 2026 05:17:32 -0800 (PST)
Received: from draig.lan ([185.124.0.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm41031678f8f.43.2026.11.30.05.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:17:31 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
	by draig.lan (Postfix) with ESMTP id 865E45F88E;
	Mon, 30 Nov 2026 13:17:30 +0000 (GMT)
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
Subject: Re: [PATCH v1 05/21] hw/i386/kvm/xen_gnttab: Fix error handling in
 xen_be_gnttab_map_refs()
In-Reply-To: <20261124232247.23169-6-dwmw2@infradead.org> (David Woodhouse's
	message of "Tue, 24 Nov 2026 23:22:31 +0000")
References: <20261124232247.23169-1-dwmw2@infradead.org>
	<20261124232247.23169-6-dwmw2@infradead.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 13:17:30 +0000
Message-ID: <87bj765uhh.fsf@draig.linaro.org>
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
> When the grant's target page cannot be mapped, the failure path calls
> gnt_unref(), which asserts that the map_track[] refcount is non-zero =E2=
=80=94
> but the refcount was only incremented after a successful mapping. Take
> the reference as soon as gnt_ref() succeeds, so the failure path stays
> balanced.
>
> Refuse writable mappings, including a write upgrade of an existing
> mapping, when the underlying memory region is read-only, and set errno
> when the upgrade fails.
>
> Fixes: b08d88e30f06 ("hw/xen: Add emulated implementation of grant table =
operations")
> Reported-by: Hui Peng <benquike@gmail.com>
> Closes: https://gitlab.com/qemu-project/qemu/-/work_items/4525

Again Resolves:

> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  hw/i386/kvm/xen_gnttab.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/hw/i386/kvm/xen_gnttab.c b/hw/i386/kvm/xen_gnttab.c
> index 85b324e62d0..26d1febac4d 100644
> --- a/hw/i386/kvm/xen_gnttab.c
> +++ b/hw/i386/kvm/xen_gnttab.c
> @@ -363,7 +363,9 @@ static void *xen_be_gnttab_map_refs(struct xengntdev_=
handle *xgt,
>      act =3D g_hash_table_lookup(xgt->active_maps, GINT_TO_POINTER(refs[0=
]));
>      if (act) {
>          if ((prot & PROT_WRITE) && !(act->prot & PROT_WRITE)) {
> -            if (gnt_ref(s, refs[0], prot) =3D=3D INVALID_GPA) {
> +            if (act->mrs.readonly ||
> +                gnt_ref(s, refs[0], prot) =3D=3D INVALID_GPA) {
> +                errno =3D EINVAL;
>                  return NULL;
>              }
>              act->prot |=3D PROT_WRITE;
> @@ -376,12 +378,19 @@ static void *xen_be_gnttab_map_refs(struct xengntde=
v_handle *xgt,
>              return NULL;
>          }
>=20=20
> +        /*
> +         * Keep the map_track[] count balanced with the gnt_unref() in t=
he
> +         * failure path below, which asserts that it never underflows.
> +         */
> +        s->map_track[refs[0]]++;
> +
>          act =3D g_new0(struct active_ref, 1);
>          act->prot =3D prot;
>          act->refcnt =3D 1;
>          act->mrs =3D memory_region_find(get_system_memory(), gpa, XEN_PA=
GE_SIZE);
>=20=20
>          if (act->mrs.mr &&
> +            !(act->mrs.readonly && (prot & PROT_WRITE)) &&
>              !int128_lt(act->mrs.size, int128_make64(XEN_PAGE_SIZE)) &&
>              memory_region_get_ram_addr(act->mrs.mr) !=3D RAM_ADDR_INVALI=
D) {
>              act->virtaddr =3D qemu_map_ram_ptr(act->mrs.mr->ram_block,
> @@ -394,7 +403,6 @@ static void *xen_be_gnttab_map_refs(struct xengntdev_=
handle *xgt,
>              return NULL;
>          }
>=20=20
> -        s->map_track[refs[0]]++;
>          g_hash_table_insert(xgt->active_maps, GINT_TO_POINTER(refs[0]), =
act);
>      }

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro
