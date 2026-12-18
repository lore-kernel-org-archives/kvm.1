Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569991;
	b=lN5oUa1HOnTsD3p01wVfDF28kjA0NaYi63LefBZG+i4hjE3tC6TMXpHSjHIxjvil+QZA
	 +4U4Dflg6Sllodo3KR1CJvWMECDtkXf6Za+RIKQyVsTTtBoo3NoJ3aS++sMtGp8cLO0Cf
	 cERy/dxUToRN90xQVDZs31nfbXFmtK2R10zYP1ydIcWa8e3frWgOsWdhkg5JfSm3XbfHB
	 +bk/NwRUUjsmpuLzyuGByCNpMpNHAa7gJvDOS0jrmCvzf+AEznvwP8Xc/C2931ZL0EiPN
	 JAZ14Oy6vRMFDY8W7rrVliTN6TuvwCb4IgWGgVKYEZya2/+JaT0R9mjQ5iWbtTxu39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LkURYk1a59lpeAPeo0l//EV1T0Migoiqh8DZE2DADLI=;
	b=zt7dK82dq8/P8wyQp6aSpe4HVjYQS6U8L8JfDqsrOCd0ygQ4u8EmvzzviZD7jE0MwlCh
	 pNIf7RwmtvNPz4gFjqz4wWzLMJf36irY/iMhPGEXD4kHIGXE8b6VSwyUFOAcrkAO7w9sB
	 kwa6TxcMJygOl63GpGjvOQ4TBvB0Li8swd+AsGvB+X7ofa1w4oI+S6ZitwWj0n8ALIVBG
	 BY/bPDtPX3S9TkTpoyhFkRJPV9Qg1Yc0vvH0suJewrJkFA4PnrtUUu15o3UZ/E3Qy9iiU
	 urrAkf1x6JmiGR4tI7vu19OLiQChuVVLpp4MVtbG11SJIlno2Gye2jjHuy2Lfpd26BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=hCXLB8K1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0IqzN64n;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CBE606A31D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 04:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=hCXLB8K1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0IqzN64n
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8B47414001D9
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 23:59:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 23:59:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797569989;
	 x=1797656389; bh=LkURYk1a59lpeAPeo0l//EV1T0Migoiqh8DZE2DADLI=; b=
	hCXLB8K1sDFCUOxHUBQIg8LcTNDgOwI0c9jBp1CzEg+UnLmvLBSMAgp9TAs7k4Js
	lBSyYt94IHKNM7bPE2BSZMaYNhi2unTHqcl0vFGx5YI8bJ9Vthcf3OjjvAisCdt0
	4X45RrhQ0GR8Uf19X9fTc+WgfDlbh/b48UZYhMYdjZ05gJV2x5XbKkX6+PXvRhsD
	D9XHknKKizY1D4H+6gaiqgAmJN1mgsArtUrhisrKRJ/jfwqpONwfwvoNSV2RTJ6b
	WjT+pG/ULMlJTP4yHDJfTkvbQkYNQgCYdSUIVo7nd16d3ryIKg2UXEuHCtmh/+FK
	z14Ams76GyheOdoB2hS3YQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797569989; x=
	1797656389; bh=LkURYk1a59lpeAPeo0l//EV1T0Migoiqh8DZE2DADLI=; b=0
	IqzN64nH4BxjDKBzFVjrgoUSjC0d2owqmYiDSIMN7b8hl7WD9IQMTi04VXmryd26
	lKQSgbwD5tdej7Lbaf2SaqZVhRqbmL8ewM77qo6oBGT0kszZhLUeZy77R2LqcHA8
	b3UcjzH9IO9INLGZ0Dcp1LQuBYeT8vFtjMO40cHmWrGCQx+iy5c1Y6aTw53TPm6V
	kDqyA4+Fdw89EFadQ7JMXwgBNg4MXyG2SiLtbArFe718f1YOQuU0fgizJRFYbiJR
	JcHC4sEsOad8YOKGzAXXb5ihqgSvd1ngTzpDmmrq3uqwGgh4NiO76RSMTZUONfLE
	Re+ONGxeC630VNUdK4c6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797569989; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Rm+w9H0f9+JFiFFFodBGuUYh7+bT3ERZstm8P1eU/h3AQ1S
	4kqpT9nLJqnVAFaLQspqs40wfkox/HmiLHbR+ndjYgujx/St/8KwU/jY+kNsoTxB
	aVKpjmisqQSkPvbBcMWobA2+gsecLk7ckneQicTf58FAxQPGzocN2TDegyJbvjou
	vBodxIXpA9DhlkgXjUQDc17FH45GPuKM6o3O6cpEIGMfux/gebuNQGs0dUdQNngl
	TG9AXWXvH4T09dYU1UXWZ6cBS1L5ofWdX/ero1AoCiQrHo684giIUI7IuT+NwNdv
	JvG7ZT2VbQDzSWyrA6SedEqBmSm7FX+ebx9PWog==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2aWMxoY5JIbSW1PGVspM3Kom3HpCf6GybbxQs2EFD6M=:GS2kUYKaplHODHe4Xk5w+GO91NOxNEhqnIdb5GJhxDw=;
X-ME-Sender: <xms:xb0ka3mfIod9GhSukTOMV1iTrf9JrUzjph3fkNyqrWqNu81h00xImA>
    <xme:xb0kax1dv_mPljs7YQC9UdPLMbdRKbV6rpilLM2F1I_o_uLP_Mo8Z18Q2ZKGLlOaL
    SI2-SgygvSFgk5Cu2KinR7zvNFDPtujVXXQBoX5xxPqgFBrrDy-5xA>
X-ME-Received: <xmr:xb0kayrByK4Gc2cXitH9-kX72giTF3fUkrCW1BYcCbSeLKuWk7wzDOrYhDt66w>
X-ME-Proxy-Cause: dmFkZTFR6JJCXLb+1Z94WvcI144QnrqpWGGnZmH6fSYzb5EnAlrkpxNdIArXc9kDxl00jX
    PN6SmDwJO9MbfOqwV/fNi5ZoaJzywKmNUIpRWfb0ZAB0n0xDIZof942258E845dlhFYrH3
    gj3potJn9qrOyDunBLrrGoTZicEOLGk58gIevSNETTFkRHY4IFAMnCSl9vlj46bEtEYZAw
    ZcZTRB4Jb6VtkQOqdHKDUR9B0YzFIDJD/TeTghuU4viBg2IwJtCCCP7FC8IFRDJgns6hAx
    Rp2mcKSqhDq7DsaP8bekI65c72a7/4kpeTIWYYCU04ndvWKgnIOGI95PdVUao0Jo7PmlYm
    bt7csTaJhQmGJhr+q+Lvl7ddAtED4Xo7sg623qfpf0wvo9tr8D4sSITr84bjQB2asW7r7W
    Ll/82LegPsQvNTru7q2FANk1fY3npUycV6AhAS0BPjEgoHqkHePZjfY1rv+eS7YwKBMrSe
    FQwAC3H/9DAlPswdKn1ml8hf/x40jLw1Bn66aD3JUyzvxxQk1AG0wcxk+IR/8b9pF7gbPA
    kA+qrGHlC+tOHlG6BtMSn9mACm/8BOE3nSUeo1ZPA4i4PNTmm1llJPTsSCNob6tMf9fUpF
    iHgGTi/vPI+TWuzBzxXlqfj1iFQhA8Ux95lLcX+cvyI1TmrkNk6z6i+zdKoQ
X-ME-Proxy: <xmx:xb0ka-cI3iBx4JXBedP4DOiPEG1BiKTt5eZ1lKEYt6iuymVe7Hwbjw>
    <xmx:xb0kaxqKvq7w8FVGsxgfwEFVFDvxAk-IEAhImArdI922UCv_Ys49Jw>
    <xmx:xb0ka_F2wsFcp6JrVW4XgRlJaf1ly5UVpB71EQdyxYYccq77hFQ9yg>
    <xmx:xb0kaxs-wGLH-nE5FHQQKDt6ahh0s4HX5-v4nU58UKxVPSPV0ugHYw>
    <xmx:xb0kayE-nHoHWOFtWzr9fsheqSRh8hBrvgfDWahMIyr1lkiMdcnoxmg8>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 23:59:48 -0500 (EST)
Date: Thu, 17 Dec 2026 21:59:47 -0700
From: Alex Williamson <alex@shazbot.org>
To: liulongfang <liulongfang@huawei.com>
Cc: <kvm@vger.kernel.org>, alex@shazbot.org, "Simon Song (SW-GPU)"
 <xinmengs@nvidia.com>
Subject: Re: [PATCH v2 2/2] hisi_acc_vfio_pci: report the size of BAR2
 through get_bar_len()
Message-ID: <20261217215947.29c3dc31@shazbot.org>
In-Reply-To: <99337632-9406-8ebd-bfd6-0a60198cc5b9@huawei.com>
References: <20261211165300.3649359-1-xinmengs@nvidia.com>
	<20261211165300.3649359-3-xinmengs@nvidia.com>
	<20261214112338.7ffdf6e3@shazbot.org>
	<99337632-9406-8ebd-bfd6-0a60198cc5b9@huawei.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 11:56:14 +0800
liulongfang <liulongfang@huawei.com> wrote:

> On 2026/12/15 2:23, Alex Williamson wrote:
> >=20
> > Hi Longfang,
> >=20
> > This series looks good to me and offers a significant cleanup, removing
> > all the custom handling of read/write/mmap, and closing gaps in config
> > space BAR sizing and ioeventfd.  I intend to merge the vfio-pci-core
> > support for v7.5 and I'll bring this along unless you object or insist
> > on a precursor that drops ioeventfd ioctls as a stable fix.  Thanks,
> >  =20
> Sorry for the late reply. This approach has a problem. When I fixed that =
issue earlier,
> I did consider this fallback to the emulated access method.
> However, this emulation method has a limitation: it only supports
> 8-byte read/write operations. For some complex devices (such as our
> hisilicon device), a direct 16-byte read/write is required, and
> 8-byte read/write causes problems =E2=80=94 it directly leads to a
> driver-load crash: "synchronous external abort in
> hisi_qm_wait_mb_ready, ESR =3D 0x96000010, faulting instruction ldp
> (0xa9400460)."
>=20
> Therefore, this solution is incomplete.

Hi Longfang,

I'm a little lost.  My read of the changes here is that the exposed BAR
size is the same as the current mainline code, including the PAGE_SIZE
constraint for reducing the BAR size for migration.  The BAR should
therefore have the same access through mmap.

The read/write access has always used the vfio-pci-core handlers, only
bound by the reduced BAR size, now in the core rather than the variant
driver.  None of these have ever supported 16-byte access.

The ioeventfd also only supports up to 8-byte writes, but this series
is only limiting it to the exposed half of the BAR.  It's not a new
access mechanism.

The only other effect is that this change enables the emulated BAR
sizing in config space, but it's governed by the same resulting BAR
size, which appears to be identical to mainline.

Which if these is your concern, and can you identify exactly how the
device is exposed differently?  Thanks,

Alex
