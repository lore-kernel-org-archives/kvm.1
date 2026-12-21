Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865604;
	b=4I+DlOGoJMXGLI+guuE0/P2jLskswO1mrGpCKghag7Ag43xo3cL6+TGdvkUxLsrd4DXo
	 QBHD6lSU24z7Sg7UwbxEGLsLA6n5sbVL3N8/uCA/uMrKqiHNQbyP5nTCtV3jJyNz5vttv
	 yq5Oxqgj2HJXrAV2KrhaW8c6UmelpLo7XtOo3gEdwvGaa+jXZ9a0QDcV28b4bCcXYo2hT
	 3TXw5cLngb3qYf7Vv2Aywm7mDn3H2aEEtOAVvyXfPma01Ai+m1fTEm3RHnyeerDQCZE8V
	 sN2UnDVehcTY+LBOOnO//g16czBnuZ2hkeI9Kz4ioAX1Wa7dyUUfZ8nrLUQah88Hdzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865604;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qokf3UHx1r2GQAupiBAVyvo2hFVG+7nbu9V0xpFcwmw=;
	b=rXRaBKg0l9HAxKevFiwnksrz0lCpyNbTB2uZF9YxV9EUonXJk/yETDZ9ny3VvTHX1beF
	 Ch9SwxlcBvsalCcjt9xlBaq3sri5S9SfXIyf1s9+7MhcruQO6sSbTtrLZQgePaeiIDSC7
	 KWCcnhBDoVkvFYZ8JIO9jtl70I8jOt0+RPailrjmjH26FPckMBIkck+QvJnPlxo8r4Mts
	 8+yv8068BW9LXpu/FyDOikk11alUwV2B3GxFASLygo4g1zR3mb6ETg58lxcbI45tSQ4uz
	 qmrBd2tJ+ORerqVw5sIHxucYXSKKeDvFgjA5gO8wPD7D4hMO6lhSnrGOIrUuwMctrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=ZcAKupAG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kv2mcnJ4;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650C6606A333
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 15:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=ZcAKupAG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kv2mcnJ4
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A43B77A013A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 10:06:42 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 10:06:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797865599;
	 x=1797951999; bh=Qokf3UHx1r2GQAupiBAVyvo2hFVG+7nbu9V0xpFcwmw=; b=
	ZcAKupAGSWa3hy8R4kwAPnsO82FwQyfZuOWfKnjZN9g8OE6Mv2rGaMOLPyUOUCWY
	2qzQ04WWIg4hDEaJ7TKCQCwziy+MhJXvqcBlU4ZlkyVoVr6yPxo/BUZv83x9/N+Z
	gxJ22YKqK4z84SrO2/ftyh0Gu49vGLGDvleZ8i196vyys9K8EjPjAvsBGu4CPPMY
	pzpJiBUgpG8Br/oEHyj9SM4qfHQA+/IZVFvt1yeQmD629v4r7B+pC14XybmxfBLl
	1Gd1vly1p0I8dJO7EM1u5/wk16Zda8Abzn26q86Q8igaEjsqEUUkKce2/TNSw+zO
	6NVu4QWok4UwUIjmVLKQ+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797865599; x=
	1797951999; bh=Qokf3UHx1r2GQAupiBAVyvo2hFVG+7nbu9V0xpFcwmw=; b=k
	v2mcnJ466MRA9ag/+wRTDfENfpFrz2Ci7WSkWfVF/uGazf7TeSw0A80Ia7syyTMD
	hsRu1QdvTFtZvqH54Ih7zSe/HAfRvEo0JijNebCHZk9oyNtbDf3VFM8P/yadVhUh
	TPEfmTipb97AR8vlpjzOtvXTCemr40kWFZJ/YoEj43ektlMvKVMPKE8EgtO44MLP
	G8ZPVmC7DR5ueFPiOznXQUT1IcJX1gXhi99WQET4CFtNSNxY3GP9bE50J0Ux7B7w
	J8jOObza4I0W6xSj5FMFrPSvxL0xOe3sih/VUXlgt999WQbKPBBijq0saSXgXfuM
	hI64u1ch7SPFBgzhrextg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797865599; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MBNOGnbia84x3te6twB6EaCGyg7MILZLKeE/A4WgRhokjt+
	8WXic48LbBhpJoehfCEhtV0tpy7bKzDgf7/lePSXggKtML/3bd1hzUYoPHz0QSFA
	+pLVkpnWK9MllYEDllOO8e7ETIPeWF4/OZ5H2fTQBZtA/3jZMSUKP/ez+Id9Kprt
	FMz2QiiNLSsX7fptv7bpoCoSlPAIsyB8E8g+004OoQbP91c+5A9Vw6KgVBAF2V/q
	VBcD3lDM+DBDLCBciKBbGPhlY36DzB6vRZzdDyPUwlc2ua+YAgu8p2VxUaVOsm5P
	3CaXHs9XtEuWO8sEgHV/ILg8xJaIt/dfCA8GYQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:eQ7/GGKHgkQq91TDqsIHCP7OHEbtnD1v2x2Pl3FHWtA=:hMYIWMJ8my2/zxP+Ii4XbQ/kMWWkZr4aq4Ds6ni9uBg=;
X-ME-Sender: <xms:f0ApayNhK-9R8p8DlMYvta6TtIMMZf53Ab98cSW7WHOsWQauUoyCAg>
    <xme:f0Apa-YT3Ad_rzWd5-7l8dixlKG0JduiuK8W4OHj4cF5lIDWDinL42e8TgGI1F6a3
    9jMKEYMld0G0WiAGxjr8ljKZECvI0-AycH17Q2pyTpnqQvqf3K4YGY>
X-ME-Received: <xmr:f0Apa5PY7fwHZq_yxFmu0b7M7aITxT2AvDLmOryH9aTVUMh3OACNldpRwVfEaQ>
X-ME-Proxy-Cause: dmFkZTEqobTcF90xhcuEE6INedGZHXl8aeyYTVOtVY4HWExLUdRvuk6K8M2rfLcJzEicdn
    q0wjjTIjUr7WvUpbvGFt1ORdgvRTYgDz7Ae9McUKxAlCpkopoQ6nTIFo0i50HvCtXwc3Qr
    6XibA47XzBhesI3tAlyKMQ4/J30dQrwsxvtQxutoIgvEUEmCxk+YXnPJbnFrZm926n31we
    twxZIRNWfBkG4VkKmzt6StsUdYHsVGO6KquJb88X2KYNjRhEfPUN8HSohLzBgWmvbxyn3z
    Sdp+powZ+/qFdYDPyM6Fr5jYvKg8vfYVJF6JF6tvUghYdIcxu77sVbvg9riApJWGl/aUK0
    FxV9lBCKarDkPvjsQW5apPTPuVd8KPbavHjRviestQt5VIwbo3KrqLeaC8cqDRn9aDxUPL
    bdsKHn1oypdXE1HbTX0aFe93S20bKi+PGRZfkrFDxV04LafDkSPPQkSnV6G+vq/NJ9ZS39
    EQ7oOQgj9JX0HDQvPKnHlfVSF3dsTJGENisWr3aM6D1quxyVa77NkIpmc9V8y6nEV9KVy2
    uO+dQJTfVMreR4YVyiHe8nFxRsNN+HCQ2eInEcIoVZDY7vPvJ8Lk9c8QsPyX7iTC4735kb
    4x3qkdK5R8KP/1cgc1TqzSX0sSZm040/CcobE9akHGDbR+3UEpmvW/yICPtg
X-ME-Proxy: <xmx:f0Apa0Xhoe3uiHt7S2sNZfILgrlgbUZqYL6JDfbWfJkBXb-2cwmykQ>
    <xmx:f0Apa6dAsUrOPDW68ZWL1UV5y18qjI3BWv-rrjinulUetYOR_z2log>
    <xmx:f0Apa9jC4GoJOOb0DzsZHhtluunNHMgM6u143qiaRgQPCbcHnGf7IQ>
    <xmx:f0ApazhvsqmXWm80GMnSgu15UyXq2Ym18mLVv0ogDe1K8q0xRm_yeg>
    <xmx:f0Apa1XTLsG3gquz6ujzsxwdvrkbO7JwbaqpDmMxmxAQraEvrEqqujTa>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:06:37 -0500 (EST)
Date: Mon, 21 Dec 2026 08:06:35 -0700
From: Alex Williamson <alex@shazbot.org>
To: Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>, Nick
 Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
 Justin Stitt <justinstitt@google.com>, Vipin Sharma <vipinsh@google.com>,
 Raghavendra Rao Ananta <rananta@google.com>, Alex Mastro <amastro@fb.com>,
 Sean Christopherson <seanjc@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Rubin Du <rubind@nvidia.com>, Josh Hilke <jrhilke@google.com>, Shivaprasad
 G Bhat <sbhat@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>,
 kvm@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, alex@shazbot.org
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE
 v2 IOMMU support
Message-ID: <20261221080635.07eba344@shazbot.org>
In-Reply-To: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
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

On Mon, 21 Dec 2026 20:00:54 +0530
Narayana Murty N <nnmlinux@linux.ibm.com> wrote:

> The VFIO selftests currently build only for arm64 and x86, and use
> iommufd as the default IOMMU backend. PowerPC hosts using the sPAPR TCE
> IOMMU require the legacy VFIO group interface and memory registration
> before DMA mapping, and the VFIO device cdev interface is not available
> with CONFIG_SPAPR_TCE_IOMMU. The DMA address space is a default window
> plus optional dynamic DMA windows (DDW) that userspace creates and
> removes.
> 
> This series makes the selftests build and run on 64-bit PowerPC, adds
> the sPAPR TCE v2 mode of the legacy VFIO container to libvfio, and
> tests its window and mapping handling. The existing Type1 and iommufd
> modes remain supported, and variants that a host cannot use are skipped.

TBH, I don't see why we should bother with this.  SPAPR needs to move to
IOMMUFD, legacy support will eventually be phased out, we can't even
get SPAPR support for patches proposed on list[1][2].  I can't see any
reason to add 2500 more lines of code for something we're already
failing to maintain or advance.  Thanks,

Alex

[1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
[2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/
