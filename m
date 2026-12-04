Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426165;
	b=nf+e3M1VaE0FOSz5DDDHGOSoBj9HuxA9gK0hMBOGFz13eZOC7o10tmeUI+ZaLJCsxtbf
	 dE6+dFrze+EzBeoqit8QrUR36pw8GU5hJo84cjbMRNq1gbDcIVELfMc3MGkXHWgCHqgQ+
	 2p28E57hNPips7U0VeSWEsHQrYrl7bZm37scXoiMJ2rJeSuw1F4f2a5j4l8s43YR4BW2q
	 YKLDwsHsyHWFzrl70/Lx0VSEJCRrmaZCJXrAIL3BCGKtKrF5O88zZZ4+iO7mWbUC0n5p4
	 EW3KbxBscKSt9M2mLcl2EbIHLqcYEs/3JHurh0YYCzy64NaxThM6eUURiavr+M3A38Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426165;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9YX0GXT05oTQ4ot8uOnLFKGEEgnQDx/shv8PAQDkwsY=;
	b=pP0NN5AYnxktBaL79XrWHey9+2d6BQNHR249gvp+DTKB0+a63CbxJsBTgl5rEvxrR4Wr
	 esVFH7pZgo8bw4V/c/G9SYsVle+fGD48ZkFa1xi/XDPjctR45yain4uQCtSzrOGjBolOO
	 lDVkGdML8/IfUAL6JyyzeWgf4Bde1LZt0O9Ig7gxqbJQjnc129oAdxmY/PcCTUZQ90BJY
	 lH0qbXurMcw6bsb10xEXtVQeTIcuuaeqqblR8sRa1nsha0Q99/jRsMy5luzLOuLFIWfpr
	 78lBCsL2bS6ZMrkFn0aNGjfk9UBNZq6i8xUBErd1A/5ArwKcJnP2McQC36JNe+vNZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=FRTRceda;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vUTMSKKv;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27383606A33D
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 23:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27383606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=FRTRceda;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vUTMSKKv
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7D3CA7A012F
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:16:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Fri, 04 Dec 2026 18:16:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796426163;
	 x=1796512563; bh=9YX0GXT05oTQ4ot8uOnLFKGEEgnQDx/shv8PAQDkwsY=; b=
	FRTRcedaAe/UY/0wMBCvr8Qpm1VdO572FrrXGw/b3zeksjOz6Qte8WUhQB77jKLV
	eji/DiSNR2xVZV8m5twS+eG8ZP9y1L1CGghsQ9eLuK6Bwkm42nL6vkP0MUZbnLea
	j4ZGVjt8Bqg5XAI9wcjKQGCIIV8YpCLPaoEomPrSQsnWl7M+XTrbumPXTJRTmT2h
	qNRAKyvLYy0HfEnOtO2iRKeqbCAuJp2nK2vZAs5Zj6sBs3Phi2hY17jrL9pU/h10
	k15hAub6RW74YpA/cYyEmW/dTnL69r3U1uLkBHrJdEgaTf2MJfWgbYrIfGz1qbhI
	dDs766JT5YSZ56H7ZNupJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796426163; x=
	1796512563; bh=9YX0GXT05oTQ4ot8uOnLFKGEEgnQDx/shv8PAQDkwsY=; b=v
	UTMSKKvFXtOX252tffpErwFoXWKCqf7ig3zc1JGg9RLyaK460EYcrDbCoLOiksO8
	C+aOPUC/w2Vc+ydBh1hPfbARiYSz1kO7jSmSFejRPKT6eYCwqb1Suc44pNSBkuLE
	8j0qyHOzeZl22Gw7itRPgh7h7MRYqXwHh0ehMrbnYde8a4SqeWAz8WHVZLEMuER9
	J+PO2rGqCU9xJfkPUdq42U0IWpDqPxLszCzuZmiEUT8R92q7zf07l+rrWLMJpzA3
	eGL/2u4KThEUkJtNV4kinAJ3o7tE+XQAoWdL5G55NyKNtLTlV+o2MePpf7kgpxwq
	N/eY/JwboA0I7mCOdWVpA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796426163; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:B2CdPOifazRON5wveyqVHEMPjxZImf+5QVrji8a5Y6f3IFw
	TNVvpkdfdbZbCImP1By+PyDtkK6Cd36v4BzOgasjfG8mdQvDPyBnsL6IHn5zBFD8
	EXaPwHz+PxD8f96d0l4ROIz7A26vdOUoDl3nUrMZSVdKR0YKAfMPabFCcg3Ph1fd
	4uVvypl2DJgF2u1eQECeeAZrxvkie7+VY7fHza2UKKgoHT0cAEc2+5mIzR3MLa/q
	p2a0/13Sw90v7w79M0/BLGRvYX9s+iPOFYwRJOtM91xHuGMd8qI1sQBdnP9QD5PA
	E//ezLRQoOoihd+r3FGAru0KKH4g/jhcdBcRaFQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ra+hRtH/91A+NpOHa7L+UwHMjAojsMMzTNlWURKTJio=:0PPjo473LpMDpLrOMYQh7V8kdvRDo/cZnmEyd5jAq1g=;
X-ME-Sender: <xms:s0kTaySpl5pzTBx8D4TNRPyMDY7cLEsxNYkbZYgOwCr7yFZujovPHw>
    <xme:s0kTazovnjAA6TVLFomN55-2VIQHOQbszbIQQbAj5YIP1FakVG3bwNhO69H6k3I4b
    EMlxhB9eP9kXETTbWZRvVxHXcKfeNbs8tWakuM4yHWy_D-S_wTQ2A>
X-ME-Received: <xmr:s0kTa81SC3fBoJ_MNQa5KrhittKxWKE0ytHYNt795QkRHi_hOWc6WjgPxW4yXQ>
X-ME-Proxy-Cause: dmFkZTEJDXfIGJ6OhVVyz53jpbqQtvgTW+BJ4aw710+ycscS6QghsHk50dk7rZ3vdkXTQn
    BE3gIZvio3oyBLrv9IaxkXABtnZYb0DmoQVEp4mUzfSNwpDn+3Gk2Zr1+gNZWNV6IpHuHH
    qT9cbGXgJsKVvLRvCh+WFaipQweqRUwFeXaGB9FUuvtTQ97d6nQ/D42R2mXwhMMFX0KWO+
    N+aw05spcpoBq52XbuNFqGSJkWD7l/jrvtcRGRwOUvFbBOHXVng0b6am5CmikoRO0r/Pi0
    X/8mUmKP6Q60IDs2rZy6bBF5U4F8xh1qrgn4H/TSSAK1B6Zqxx2n8Oin/YxOb48inDgsZf
    sP6JTYat2RG81YhBUTnxLkTPwO3/lQDGhdcT1P0ngdBDc2zOvZ/X/6pBb/lSIw2GwyeY/T
    RuoR893uPHEpdjEewC1u3oFM35wr9YJvT2aoqJ4oBawVP5CeQ7oer4cfTwiPY68a86IjSk
    LXaQc/71oVgd26+c9cCmGKCqoyPzmT1wBk/ltafcZ8GWhzBoZCAdufq82ecTSGSRcGvfzr
    FSQ5hjG25b8i/caIcRj3zfd2S3t6k8ouv1ZBp7BmO/pvCNaHZKw7snuKKHsWCcOZP2+/8i
    KO7EZyvQ3G6hYE38tBJm1T4mvMnRRY9oGne3SnVYtEUiYUH9W7ktMWVyNArw
X-ME-Proxy: <xmx:s0kTay7aY7RFYeqqrANPCpD45fs3gzCMyY-mb3EHuWTRUfybHZO1vA>
    <xmx:s0kTawRzQlNKrzkPMk3PsJ1FZH-Ky5Qs9xwgaS9-0B_8XpJZzZ62Ng>
    <xmx:s0kTa_XN_th9Fit7DnU89yK0CqeOOsEYO__-H5_jPDCpsoYmk88v2g>
    <xmx:s0kTa9Fl7uspQupQCeTQmUEOj6x0dQm4yEwxe4sqmaQ_vy6igXGe3w>
    <xmx:s0kTa1N-31AbrPmYXuQZulNXtAC4jXr8rci7fHtd4QaSlWO6jclJx9Jd>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:16:01 -0500 (EST)
Date: Fri, 4 Dec 2026 16:16:00 -0700
From: Alex Williamson <alex@shazbot.org>
To: Ian Rogers <irogers@google.com>
Cc: Nipun Gupta <nipun.gupta@amd.com>, Nikhil Agarwal
 <nikhil.agarwal@amd.com>, Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian
 <kevin.tian@intel.com>, Yi Liu <yi.l.liu@intel.com>, Nathan Chancellor
 <nathan@kernel.org>, kvm@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
Message-ID: <20261204161600.5fdad8fc@shazbot.org>
In-Reply-To: <20261201172554.1402224-1-irogers@google.com>
References: <20261201172554.1402224-1-irogers@google.com>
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

On Tue,  1 Dec 2026 09:25:54 -0800
Ian Rogers <irogers@google.com> wrote:

> vfio_cdx_ops sets bind_iommufd, unbind_iommufd, and attach_ioas to the
> vfio_iommufd_physical_* helpers, but omits detach_ioas. When
> CONFIG_IOMMUFD is enabled, __vfio_register_dev() checks
> !device->ops->detach_ioas and fails registration with WARN_ON() and
> -EINVAL during vfio_cdx_probe() -> vfio_register_group_dev().
> 
> Commit 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical
> VFIO devices") added detach_ioas across the other physical VFIO drivers
> while omitting vfio_cdx_ops.
> 
> Add the missing vfio_iommufd_physical_detach_ioas callback, found with
> Clang's require_explicit_initialization attribute.
> 
> Fixes: 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical VFIO devices")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> Changes in v2:
> - Fix the Fixes tag to 9048c7341c4d ("vfio-iommufd: Add detach_ioas
>   support for physical VFIO devices") and update the failure description
>   to reflect __vfio_register_dev() failing probe with WARN_ON() and
>   -EINVAL under CONFIG_IOMMUFD=y (spotted by Sashiko).
> - Link to v1: https://lore.kernel.org/r/20261130225358.97751-1-irogers@google.com
> 
> Note: Found using Clang's require_explicit_initialization attribute;
> an AI coding assistant helped audit call sites, verify Fixes commits,
> and draft the changelog.
> 
>  drivers/vfio/cdx/main.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/vfio/cdx/main.c b/drivers/vfio/cdx/main.c
> index 28dc8c825600..8aca3538293d 100644
> --- a/drivers/vfio/cdx/main.c
> +++ b/drivers/vfio/cdx/main.c
> @@ -308,6 +308,7 @@ static const struct vfio_device_ops vfio_cdx_ops = {
>  	.bind_iommufd	= vfio_iommufd_physical_bind,
>  	.unbind_iommufd	= vfio_iommufd_physical_unbind,
>  	.attach_ioas	= vfio_iommufd_physical_attach_ioas,
> +	.detach_ioas	= vfio_iommufd_physical_detach_ioas,
>  };
>  
>  static int vfio_cdx_probe(struct cdx_device *cdx_dev)
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Applied to vfio next branch for v7.5.  Thanks,

Alex
