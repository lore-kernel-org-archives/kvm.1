Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212125;
	b=SbSFoY1L34zlXkqwF8H5vUVND6Dj5MTisIsxXKifUvE0HGCgdtD9m0qFkb4RoySmVz4q
	 1MDV/TyreYVijvZistu1OMSA2jhkD/udqvWr4zz/BWlcMq2LPx7ME9oXvQf0vJDSsFk7U
	 1uwi8ZbmBj0AAlGW/nyk2rb1xSkQXH/vw2HeIC+qT5e4OCZOdPLFJeJ0spw/aTwRA+Eve
	 RczUgB/qpjZCetXzv4Z4VURL9qn4pL309ffP04uZiStQcQIR8FgEV0bz2nA3JTDAuwDB0
	 MsRxYSuwRAe3PHDrh8Z/S5bf/gQ+4vE1Dfl81eXFAvkIpCO3q4hOJP5OrT250ZGSxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=99LrTJF95PHLsKDoWoHFoD2vWfIRYEbNY6MgSpjONB4=;
	b=VVganGskgjSUsa5HxlvQDyc9vlEIC6P9etIvi/qAp4A4oPxaigY00vmZ2scXRoj7UNsZ
	 8auUiy/XJ/a83e6lJ7tcqsMdUjffI2IsP0FgU7HJnECFZq8YwFIf3CskO5H+SDjNeAzr/
	 I+gyKgNz5UlhANQ6tTCM8amxGrmvPfqkEZZA06mPv2pYlhqwbyQZoLFSJIwMAV478SkIW
	 V6R+fxb3PbDJFRbBA3TbUgpwR3axppiTrcaC61fqOsvo4iWxNjB7UMkIrGyfAhHfcu/9T
	 zMes6DSyL574iF1BXsmAVKy6w3OWGL7OJbITlSBB3SKTM8usy4iPOfmMLhtXcQtOSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+HPTf8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD66D606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+HPTf8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429171F00936;
	Mon, 14 Dec 2026 01:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212125;
	bh=99LrTJF95PHLsKDoWoHFoD2vWfIRYEbNY6MgSpjONB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R+HPTf8Xfq+myLqHDrCkEhCrUkhoDXEYJkhWo1H/IZgG745NRjRABod5ZGjoc87hz
	 2DjGfeOFj8901Q5JWkK2YhMSMTb7J+G2wrApDCtbGRdKdVYZTIw2etFu2wjUjxng3m
	 CdBYY/2wB2SmzXRPD+iLJYDvfMHyN1HoEz51HFcBi3XScljFeRCviba32m5XJJP1SM
	 Uq0KO/rUR8jJpR/eTyB23vyzknO4Vxbl2S9IpVPdOrtqU++fscp0FcKVXfOFkF8/U9
	 DJsMon9l5gqCR0rbUqIeE+c1Ci/MffqGuvdotAw5+tXzWWReQZOfqnxAroY1dhd0Cs
	 6TA68ThAFGNIA==
Message-ID: <sashiko-outbox-267580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/18] iommu/vt-d: Implement device and iommu
 preserve/unpreserve ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-8-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-8-skhawaja@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 01:35:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/vt-d: missing vendor size in iommu_hw_ser breaks
  hdr.size ABI
--

commit 498b80ca9e6a14d1ab37bb3641074eadb908f132
Author: Samiullah Khawaja <skhawaja@google.com>

iommu/vt-d: Implement device and iommu preserve/unpreserve ops

This commit adds Intel VT-d device and IOMMU preserve/unpreserve callbacks
for live update, wires them into intel_iommu_ops, and defines the
serialized Intel IOMMU state in the KHO ABI header.

> diff --git a/include/linux/kho/abi/iommu.h b/include/linux/kho/abi/iommu.h
> index c643776b292d9..e9910af7a6344 100644
> --- a/include/linux/kho/abi/iommu.h
> +++ b/include/linux/kho/abi/iommu.h

[ ... ]

> @@ -174,18 +177,44 @@ struct iommu_device_ser {
>  	u64 reserved[2];
>  } __packed;
> =20
> +/* There are maximum 256 buses, so maximum 512 context tables */
> +#define VTD_PRESERVED_BITMAP_LONGS  DIV_ROUND_UP(512, BITS_PER_LONG_LONG)
> +
> +/**
> + * struct iommu_intel_ser - Serialized state of an Intel IOMMU instance
> + * @features: Bitmask of Intel IOMMU specific features
> + * @sm_enabled: Whether the IOMMU was used in scalable mode
> + * @padding: Padding
> + * @phys_addr: Physical address of the IOMMU register base
> + * @root_table: Physical address of the root entry table
> + * @context_tables_bitmap: Bitmap representing the context tables that a=
re
> + * preserved.
> + */
> +struct iommu_intel_ser {
> +	u32 features;
> +	u8 sm_enabled;
> +	u8 padding[3];
> +	u64 phys_addr;
> +	u64 root_table;
> +	u64 context_tables_bitmap[VTD_PRESERVED_BITMAP_LONGS];
> +} __packed;
> +
>  /**
>   * struct iommu_hw_ser - Serialized state of an IOMMU instance
>   * @hdr: Common object header
>   * @token: Unique token to identify the IOMMU instance
>   * @type: IOMMU type serialized state belongs to
>   * @reserved: Reserved for future common fields.
> + * @intel: Intel specific serialization data
>   */
>  struct iommu_hw_ser {
>  	struct iommu_hdr_ser hdr;
>  	u64 token;
>  	u64 type;
>  	u64 reserved[2];
> +	union {
> +		struct iommu_intel_ser intel;
> +	};
>  } __packed;

[Severity: Medium]
Can a future kernel tell whether fields appended to struct iommu_intel_ser
were actually populated once another driver adds a larger member to the
union in struct iommu_hw_ser?

iommu_liveupdate_flb_preserve() sizes the block set to
sizeof(struct iommu_hw_ser), and iommu_ser_set_alloc() records that stride
in hdr.size.  Once a larger vendor struct is added to the union, an older
kernel writes that larger hdr.size with zeroed union padding.

A newer kernel that appends fields to struct iommu_intel_ser and checks
hdr.size would then read the zeroed padding as populated state.  Adding a
size field to struct iommu_intel_ser (or a vendor size field in
struct iommu_hw_ser) would preserve the size-based append contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D7
