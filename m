Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=MSUBO3dnM8ysa048MegIeuE2BFzKZhUnFK5TySmyYkDoqekDtv6NSLn+299ILLXJOAaR
	 bp83h+kV5wTurca1fu/MEqssE1LcL3zs9J1C8dG12xzIO5Ml8xmpR49mG4Y4b9Uy1ZW9i
	 UYy7vluqvZNp5OrT6CmPh39kPszc6OrWgq9nNKTR2xK8sGd+uCBarOXMY26hiM8jNHu6U
	 qtJyVIWLzmm8LcAtWW/EC40cx/x38XamdzszP9hkAtK6ufjcB8kalsn6gb5N9hGL+DXik
	 WIeM5QPXtkc18sVLU0EZMYbZYvjqc/8bfDGCRQejNwx607FAOfXTa+NWbarCwPiKhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=Z+lwHpA+HPmPauH8ZTcHdJo4e1q1YNrA4FAjF+4rfGLipieNECs9YcGQEgWaUbZ22cRT
	 074kmK8tEu+xE/A3Mrau3BgmN/Sb5LilyVYOfTm14bM22at4KSacxPxSUlzM5U8yzT4Iq
	 Znkhgrq+sI4RyxSfiBqe5q+dLcZZObqkVPYBCbmO9DRB3GUSoznRIJc/MOMOBZTNlQtHB
	 VTlOyqH9vTBj7vLDfwXUdePfijN2PQnqteJlNo3MD86pdnpZ7qg/xxaA3VWOXuf8hbwJ1
	 TF+nMx1Ev1yYt1SftRIzaiWiabSxrSmUQ7f8dsRf/9uGeNqfq+YzcQ0Hv+olYmTZSQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4B8606A331
	for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4B8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1241537f8f.3
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 15:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=iv0fnDO6nWqlzxf2nJT72xJ8AENP99dVNVb7kDZO4CzcF8SgUXEKO9IgfH0U98BeJE
         Lq2Gy4eQ0GTHF2T+Ih2sPRUlKniES6i4QzeXeca3P3v5hgSpXc/6pk1nEF+iDzfo2WPX
         hl0jBalN75q6WeVWG+G7ViDOj69v6tEQVYgR7csMnNYQFWG9MwqNrmmPSCxsYsvxrVVm
         NyVSHHGbJG/KxccMdiQ/EXIsBEQhcvMvRR3XEXRYxgT7eZerYbi1++h/yAja992llljV
         /o0+qm6NLwJbYsyLaKLEO8Vw+X2Z6OScfezx4RbA/6yJgRRZB6lqZvGhfbYPkEf3oROP
         BXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=azdrAVsFfdZlgg1Ekrwo3yZX1McNC7ouEHbDPCPE7jJpz2GX94o2yf5fpmqOeGVFZq
         uw/1wBKlvGDg3/qYt7izJrW9lKCQpuqm7Y+hI3udgmXJRr7SA7w/8xbIG+wJoUvPWKjx
         jIreGmpxvl6bhk/ghZDTDr39+LVXj5hTpKhFZ1crfBIMRJCUR3OFtLuBbN5XkFzX/zLd
         eAHQqn2ZowqGkDdlC3Db6bvpCK9wJPg7AiPFCNQEXB2UNMunDiOKkq2JehHXcIZpfcat
         +UudiiNaI3Rhs/vdbJ9IAq95sHghacCOQu6w5cefR8GWy1g5BRX2O5zoUIZLEqyHgQoy
         J2FA==
X-Forwarded-Encrypted: i=1; AL+hErFUWn216iyAC9Hkm9b3g5pc2vD8ukr3/P8r7WAUt+Qxb+uGwY15c7eFlkU7BpdOVpc4pBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy6qGYLbkATUCsQSREsVmE3KHvzIBkQ9KdTgMinDR7FkfWnxpU
	7kjOR8Igl0SHTTOpg+tBZp20eRUx3o70TytS7DjpEazyxLx8jSvACpUMfs3iYWjsrGU=
X-Gm-Gg: AZFdTZcYzZbcGRyb2ITTIBR5OxLpElbxWCddmPv3ezOX3AsV3lktDOZ47yRvACOwqYD
	cYKVm+hWzPz9a9Zdc1LZ9vwnnegmUaDWeYcRwqJWsCCFj0sDrFN595KzXhPXDscmTCQIOrRcOm4
	6bJ/W2RQ+g3N65TeJ2GsH+MiiMTqF1KSspp76Q+lH+s3lAqX/TUiL9DkTwk5H0df8ek7ji8W754
	M+Xz9yndRPjqVrW90T3Nd1dZ3IMD2xZ9DzNKhDVxR43VMUCUALwwmgCmfRSjpppbs6YOurYebtF
	A8dorY9OlW0ozVfBre5UGZSCBTNsnNLkt5W3/2tGCMgBFTMlIjTzGGV7i6KQ4VLgLEEEtTdh38D
	rNM8btcvO95SXQfvXwEfaoQVVSkRmH5gb5p1DbTyjiTessZLKl6rUHfZf8lDd9QaMvMh6X3A6El
	LlGtFgqHzwq2tBnDskvU4JCbEv0zxBYzRLiLdHstsPqzfUZriHKKYFWuvPaKFan3DZIr+YereCQ
	nlSd4L1k9+4h9ylBSwQLi9gAkoziUzvL5XDHaoMo0NNCRfu1Nev+9zH83T5Lv6bW8+H1RWRxndn
	WjKoiyE8flz6MJvx+ibRovGHpPXXEGl1qOv5nkdMg9tRsfBUREhZaHmh
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
