Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768553;
	b=MkS0JhOoJ1yz6qxHW09a7+nByxpVw3Ytxe2BRqgsFy5nOZRVNbc3oDh/7zgdSEXVEjWB
	 WKsYxKHehvIFfKNKhhzG98HAKuMJXaCz+eTmp0DLYaKaDZFYwMD2jK+JLKX3zG7AH0lj5
	 7JNjeWK0rFjzVZ2b+mWgULxz2MY46s1hvTapE6D+b7ywmhPg3lS4GaloYeaOPN0xVZS6X
	 51QsjDubnSTShtwg9EEmj8KF7LY2pUnjX8WGLHotYeaYBEdAZquY8k9HsTAeQA8ChZ6B9
	 ghalsoAcmiAcRVR2WDMKBh9WQuCyIIK25oCj2pNzZlIEw7xCTNUKaLVKKePPlYsNFPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768553;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B6uRaDHMqyUL+YP4R+ZgrfvstBfBzL0nHL4R3Cx5evo=;
	b=Y+DmqlJOGA/is28qCPEhVW0TMLjqpc8c9iJ1LYU2eoRNuZLQ6eglOnh+Cx/yeCpFxwZV
	 u9tKu3XXpdlw3O9yqbVGe+e1ei/HJk1aXsQp/yWFMOm3YjnDaeraNAyvbNfa7QGpRO8oR
	 JBMg2kYtqrJaO7E9f45uQgUeR0AM197SN011D/QXeH0dxmV4KyhghTI2PTatGawbjbmwB
	 sBT79a2XMBCU9BU/xbQ3qjhckLqP42B0dn2cHcmXC0y+gK9BuHlCNchDuUPvpc10VrWbx
	 D46/Qz2t3JLatuflUFgeSyH+j8JfHSzkB2+4cGasdQXdnixXlTPcdNmMpyFXYeGTztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b="E5r6ER4/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2RIL4H0u;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D8D606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 22:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=E5r6ER4/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2RIL4H0u
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id BC53C1D00171
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 17:22:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 17:22:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796768551;
	 x=1796854951; bh=B6uRaDHMqyUL+YP4R+ZgrfvstBfBzL0nHL4R3Cx5evo=; b=
	E5r6ER4/gYS+ahKwrjK2XApYJhgX02AHWEtIoXKz9qOM3mLrPFWUsX6PTXyCt1IY
	pHFlWIS9D/KIP7qTz67fwfqilZj4gRVSD95e3sZZj979tWd1HKaA8uuitDR8Vh95
	6ShDHbO+A33lpJaJ1OT1gCHCC1Xgh6c1Lh2xc8ZCtACZ6YgF2nU4vItnkyrg8CKw
	SzxUzl7rO2RXth1VOFIyMw9G2pKTxvUVEpwo1ptd3ZQoRwjjIR9KZKzvr8ZE2vXl
	Z5pPxi1lmhvTcCTs1ArPpIGSr0b3eWX6p9zKr1f6OJic7/WljsyWTUSCA37wX0So
	wwnvhKEos/uHlN7Txx0w0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796768551; x=
	1796854951; bh=B6uRaDHMqyUL+YP4R+ZgrfvstBfBzL0nHL4R3Cx5evo=; b=2
	RIL4H0uh//NMObHlpMlDbUitQvG9vnh+9cSeVXkSSvKgkDrMt8XrNl5Zwk3xZJt0
	ADAuPMrzkwzuXzOFvoUarPR0q+IpH5eUDsq4/DC6t6FDMc8HmZdhkz7vdb9wis/C
	N6tiQOelG6fFf3NPqyCMnEUOZX+leM12QGnUAf+OZJ+Ogm3kijbIvrqdIIxWu3wD
	Usl3+m11jUIUWzAKGqg1ip6+ShaLd0xjgns5EF5l3s9NM70Bqzc9NNH3Fm2jQsAy
	Y0s+T2FdI76SVph6sk/qDBpozFYwwThwSEuQdsRMj79X89hzWQnjJnmPMlDN0UBs
	8qGPfOucwLV/+iBvy11kA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796768551; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Jp5SyDCv/2k69OxnMqtbAkDtymt4TslcVD4p/iI+xRDMvgr
	9bz6sSIgzDNY8rgvJnr/O3/uctlpHNccTfIAK3w0GldPAMol6cQ1Xc3pAnm6xRh4
	3a9/wkYDuPAREzloGYGIY09NbVy+Y4Kt5POQqhd95a5jnESeAzG2NEftOKPCT+/k
	pFKQFtP3n5EE7ixMFZtw89rZz6mVOUyhKJx9TD07GqeRcws+c5GHiRbx4EfH8ccH
	7OWm9uzZHVoglEFt3JivJ+wh5pHDhfFvCp5+0JrPaf7qLx/uP4/fUkGBfKXMSbLe
	u0596qPZc3ZdemD84xkE7cjOm+1I2+DXKz4hsyg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SAV7F6UEjtoKGSlQ5nBLXx2fbptj2Sjla4OAsxrl6uA=:7J44bhhZtyvjL7D6+jkzu+J4Rais3yQFV3ImpPYvOOo=;
X-ME-Sender: <xms:JoMYa-nMxvnleEYVo9IBMTTu5fKjPyNFMPEMC1tnDH7HB4A8fnOyTw>
    <xme:JoMYa2gDOnlUTrY-CsI5X6XYDyOsF9d0ygcoaYV0JuGOFEIBp0CDV5ZsxhaeEFTCm
    qxKViHz20g5DxS3tcGEjZVo1HpUBavnwOir6jH5aewrbiAik9TfBpMP>
X-ME-Received: <xmr:JoMYa623V1j4dGkmxd5h9V4ZhXJgTjQuzu6mXXHkqvHrmhLEirTnv6POZx0MJQ>
X-ME-Proxy-Cause: dmFkZTFddx8LACpG8KrR7K1tjxHU/DPEGCWvpoP5b+nnj3erJxIAVoiDhYzGg2W3+zKIiC
    I3RX9S3jKHrmTXMbFyr4Q48Zv15+k/5ps7iVpVmMTzAU3mRYpabHC6OZqvwR7Wv46WzsMY
    sTpLWqmb7QI0XM+ii3VE2v/Rc/GlnCNt6cEJlhKLx4gEe4CZla3KwE3l3I0N2ogYtejqOF
    PCz5dgq4r5FIKUrZnsaPcVLIRKaIgpbla2dDwXc2HYLTOMQFF8IhfJRDrVsOq1sdYWMahQ
    zTo26sBg7mpznAVKEK2P8mdfICK7dNFEpjLh7tHhiUyNEgG7Nj1HzfGqbRgwmXJUXsqdkn
    3ULbKJ9kfvB/K/5kPPJqR65jqQrRsSd5iCSiN/4FLrNxa6ejPHTu/SjOyh9OjB4k/7h/uu
    wkKhkF1UaQT9L7wXHXMe/0Eb+PRduWo1tTecKtrVQaCbGY44LQrUId+9oRr30iynIChp2y
    pwaiGNjVv50G2P6FwX6hSx0PvaESBoWy1+SNX9qrAqEMFnj+jH3vdjOgCYpjLYqkyXmo+L
    mgoQ+U6+YYdBBQFAVIhKnruY8q1blGAu6fp31K9r3zUqfNi21nYxagT8NLOgs5rzYwS5gd
    +ObuxWpYYxCfNFG7hI2gfg3dnR4mFEQyMLsQ5hpGnXacnnKAyWHxFV5cYb2w
X-ME-Proxy: <xmx:JoMYa3ICKBjHE68DOellr7Dx5Cn1vvXNe02Pc21GrmnmA6AD2Q6asw>
    <xmx:JoMYayzSLcwAbeHdD-VvD2JmxozvgSeR6oq7T62_SKK8wP_WiKMz8g>
    <xmx:JoMYa9X_TpHdWA1D3fv_fN9xE-uBI_lBQQdvsF-fmW7y_541Tn4X-g>
    <xmx:JoMYa6gJZfonOdula6wT_LKQRZcGj47fv7La7W9Ho8wAYbu3wsz28g>
    <xmx:J4MYaw4VBc5XI6PQcUBrxFss8Il0HVTYvIeRZZBWABeYHfBitJjWPGw1>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:22:29 -0500 (EST)
Date: Tue, 8 Dec 2026 15:22:27 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>,
 <kjaju@nvidia.com>, <kvm@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Message-ID: <20261208152227.09903963@shazbot.org>
In-Reply-To: <20261206123637.1726947-3-mhonap@nvidia.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
	<20261206123637.1726947-3-mhonap@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 6 Dec 2026 18:06:37 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> Capability to user visible list."), user writes to every DVSEC reach
> the device. Every CXL device has the PCIe DVSEC for CXL Devices (CXL
> r4.0 Table 8-2), whether it supports CXL.cache, CXL.mem or both.
> 
> In it the user can:
> - clear Cache_Enable or Mem_Enable (sec 8.1.3.2),
> - start a CXL Reset
> - cache write back and invalidation the host does not know about
>   (sec 8.1.3.4)
> - set CONFIG_LOCK, which only a Conventional Reset clears (sec 8.1.3.6)
> - optional Test Capability DVSEC has writable fields too (sec 14.16.1)
> 
> vfio-pci gives the user no CXL.cache or CXL.mem resources. Drop writes
> to every DVSEC with the CXL vendor ID in the DVSEC writefn. Map at
> least up to the vendor ID of a DVSEC that reports a shorter length, so
> that the vendor ID is in vconfig. Reads still return the device values.
> 
> Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
> Cc: Ankit Agrawal <ankita@nvidia.com>
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 7eb174b6d5fc..44494b33ebab 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -283,6 +283,24 @@ static int vfio_raw_config_write(struct vfio_pci_core_device *vdev, int pos,
>  	return count;
>  }
>  
> +static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int pos,
> +				   int count, struct perm_bits *perm,
> +				   int offset, __le32 val)
> +{
> +	int start = pos - offset;
> +
> +	/*
> +	 * Writes to CXL DVSECs can disable CXL.mem or CXL.cache, start a CXL
> +	 * Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3); vfio-pci does not
> +	 * track this.
> +	 */
> +	if (le16_to_cpu(*(__le16 *)&vdev->vconfig[start + PCI_DVSEC_HEADER1]) ==
> +	    PCI_VENDOR_ID_CXL)
> +		return count;
> +
> +	return vfio_raw_config_write(vdev, pos, count, perm, offset, val);
> +}
> +
>  static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int pos,
>  				int count, struct perm_bits *perm,
>  				int offset, __le32 *val)
> @@ -1121,7 +1139,7 @@ int __init vfio_pci_init_perm_bits(void)
>  	ret |= init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);
>  	ret |= init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
>  	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn = vfio_raw_config_write;
> -	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_raw_config_write;
> +	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_dvsec_config_write;
>  
>  	if (ret)
>  		vfio_pci_uninit_perm_bits();
> @@ -1709,6 +1727,10 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  
>  		len = max(len, PCI_CAP_SIZEOF);
>  
> +		/* vfio_dvsec_config_write() reads the vendor ID from vconfig */
> +		if ((u8)ecap == PCI_EXT_CAP_ID_DVSEC)
> +			len = max(len, PCI_DVSEC_HEADER1 + 2);
> +

This should be in the PCI_EXT_CAP_ID_DVSEC case of vfio_ext_cap_len(),
where we could generically impose a minimum size covering HEADER2.
This chunk could actually be folded into patch 1 as part of auditing the
length sources derived from the device.

In general for the comments like the one immediately above, think about
how it reads two years from now when you don't have the implicit
dependencies between the DVSEC write function, the vendor ID, and the
vconfig all active in your brain.  The previous comment has a good
foundation, but could also go on to be explicit that as a result, we're
dropping writes.  Thanks,

Alex

>  		for (i = 0; i < len; i++) {
>  			if (likely(map[epos + i] == PCI_CAP_ID_INVALID))
>  				continue;

