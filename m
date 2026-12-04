Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405312;
	b=VzNyoLSBROmiIcOmWIL4NLH8wcTQROTYvEedICDoyUtLQ8BrTocCCoUMOdQEIqz3tXpW
	 jAdpNb7Yn1VUN1/1I3UybNzniEBdNdBdFjmIjVyjfTKkIpUY9ctuEvZm+Li9JADKiinSl
	 kqkndrge66MZxt1BZRxgt2kkL2b9hcZ/WDH3A5tz8jR23itR+pxULperB/uRPJGjTXT5P
	 3A09BqWaLU3hdga9Va4/5GzmE+erV/PNDbG/rPzADJSk+Y10+38IGZF7ximifxq1htLiT
	 5Osd4JwC4Ica+Iccp7X0ySo5dKTgarGQ/dJONXeXRwBQs2DTsEVHT/PLN0t7k0800Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405312;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sQawyx9//0BwfKr5e55AvqwIIBPz+ea45bF4eJWWl88=;
	b=1AyMk6YEM66gBgyAuw7wqd1ECxtCfX2Rel93PZ0xSM5F3hseFY2Cjp1kZhD5Ysm9HrkQ
	 ckC+9rWskMKbj3A2c8g4aXSGdHjLXDTOXvXWmszbfGfvjs/5STDbQdf4jf/ajjPyUrbvb
	 kfZpur5v0R3//+evLn0x7LefGuAMowX0l1IwR9pxzcvzQ5diExJGlF4aKlDJxfLT3KZHQ
	 dSyBKuw+ZJP17RoNsYKO1sXHNUAZdBBIczkTmZ7eNMBToJdQ74MFl0+kyi9znwaWndowh
	 jwnlMEoncirgdzj/8y7CAxAVsUqUo+rX9k+TrcCpDHIkKAEl0qlLxeJBwsJ3tpUdiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=PvTRiURO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lg79D6l0;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B26606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 17:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B26606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=PvTRiURO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lg79D6l0
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BBCA07A0138
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 12:28:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 12:28:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796405310;
	 x=1796491710; bh=sQawyx9//0BwfKr5e55AvqwIIBPz+ea45bF4eJWWl88=; b=
	PvTRiURO56F9jwZQb6TqEm4vsiVQ6hj6tpQN6GyTbTuR4Tgjq5UvttanR/mFw6Hd
	kizy6ABge7RlB38Y6ujx019C76grrL/vUDiFGhsIdUI/MVDpT7qcq9qZJ2zTJTXQ
	RI8RlkwwXJgaFkyvWjcaHilSj0hnDaY5GmAkvlX3PU6dMMxWAIIcIagkKBMvEmWM
	pnVL4TYIQXK/nXyNtEUGGA9cTFXs0xqg/ttRClgJjYiDHarcU1Vbu1OgVd6RTHxM
	Mki4f+yuw0XjCZuyGjIKauSemFDsfY4C3iv9PhEEWfUx4+bc/9rQBYdO3uATY+zO
	grFH29FDGNa0L2/7tOeO2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796405310; x=
	1796491710; bh=sQawyx9//0BwfKr5e55AvqwIIBPz+ea45bF4eJWWl88=; b=L
	g79D6l0qkp7sGUXbOngC9n8/J8W/BYqrZ5xGjMJji87CfZ/xKy1kIgQhegKviRiH
	MrOeZQiQvAGqu7N2eomRwfCq+SJlpugrK9FuoCnB+7HstydEKnwLz37gFy8nr/RX
	xXbX3BSAnyKYqYe4z9+VAiR3DrRvUJtp+C5FeXHs3ni6mToHT4ehOYzDJ70jkZcj
	zEOhrmKowNoS+cVGXxLmVnHNF97/3nAjqfQnCx1olBMR+dN5Mk6F77HpM/Nd9mTT
	4tl4rOHp784T/cGEwVhoQ/T03GHTV4FsIVSjOYjzueY8yfDIxDXALtGaA8CydUF8
	VZrrpjpYwHDQHbdXt4Odw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796405310; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:aEUVPtgWH2vHNWKOnvTYAiythOhG3ILu+8rQ+TenkYQEYV8
	2+O1hpio8+yi4FujWthGZWi1IFuO2P4/EpHprDTTrW2ke3cKINFwXSLYVYgWGJxJ
	YEEyJpdXDROX+cM4yoj1S4A5hjdES00WUrhPIs54ps3bHbq5pJ8u8VjS4qjU7uvM
	B30Pj0SAbpWrg6rf5tFoaXHvxMs+Vf97O0wFcZTiMviYJOIPhwXo+vPdCD179eyj
	/7VupFpkdbokQbaaov9VCUVTsJMIPlKUxcAjKxAb+3I2Rv6OCAWcE3pt8fHikouC
	KdMjjfKlFIi3rwJZGJysS8VPz+JNmbNFhcvEcOQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CcbfgFdre+57mFhFXeV6X7tFnqbUa7pSf1wNxTFWwlw=:ZSm9iO25nPE6eTtyJw6vyKUEwEv1+J4BJDRJS8d6384=;
X-ME-Sender: <xms:PvgSa7V62p-jxnIpkMeIe-TF2rD7CI4IRJMWkwnIrmGMWafI_V49ag>
    <xme:PvgSa6mdT9JbK20QGO6DzK6Sx54gKVRMwziwQmEp1N8eztTAMwViMvGSjjKHRr4af
    YSp8UGAoQKH-y7w0pejliyIiXr4SDyNt23162Pt4B-8vNhP1tB5Olk>
X-ME-Received: <xmr:PvgSa8YEQmevLeh2HI1JhQ05Ij6HZFWRxPKx2X9xiwRUQzWmr6Xe6Gt6xSR0-Q>
X-ME-Proxy-Cause: dmFkZTFikiznCWxPBn9fj66GSI7td3K4s8WYrR2rBYsiCCTf4WBTPOwpFx1+K4xvr4Dcop
    xZN0GGq36a2agqrvCjD6yA325CNpkisyaF/Agd6p4NiGRlUF/YIltdH64BgOB9wqWp3LjE
    bOMLo3Ef9FAofGHA/w5s5x1SG372BnqRdZZ1Pd7hi4cqAtXpr1cadUekIUwyfX5FDMalnV
    ZGjYjKtai/Dz+1kyRDM7eD69AHfR5nBhkpDXEVlhkIrMDi37NEBvHY+tpmX8YVImNqBDyW
    me9HCZKR7D7cqU9BYnqn5Qd9UxGlyhNuN6v8GfnmFyR5L/iYPcamkVcGl07DTvbO6HsAUc
    BKtZhSZJbMtztvGhrFGvYpKwal5KVfsWyRakHYAy2uixMEK35H7q14WfKeHk6WcsqZGAMA
    S9juUOdljci3ACJaLyXh9PtkJrrKzL1Ik9H+EIBvX5Vlt3s2DkPi9eArO6vEhk3Bz4UUxN
    mz8R5qhT2yJC7VpOnLoT1XCN4YFaakGBIx4dGR/E084e7yf/B8LRb34H+yYyB4+k50d2Gj
    IyKfZBswgiQGIz1cu2Kd07V1BB0ienj3F6PkJRLOwdKXh9UAUM1I57h2Wel48atQAOHFGF
    ZBuebQg5yvEKiJYjHaQr2fxWK2gnBUu6D0g9Z9LK9XColUMGd3C0UZ7Lx0XQ
X-ME-Proxy: <xmx:PvgSa1P6DTsikx5KUPusntbAOdmrq5PA4iIlFQqniPoOTxllAT_gXA>
    <xmx:PvgSaxZdnx_Xh8LNv2aOngsCPIN-nEXs6IyhTBAZP_JgLg0nWK-bOg>
    <xmx:PvgSaz20Wtf5dNFmuw27huR2E1heVTbFRg63_IpK0aq6ZEXY9mgMZw>
    <xmx:PvgSa3eftMX506g7i130gjFhhG7sJ_2i5SCdLkgiRupbnLi6FOIOjA>
    <xmx:PvgSa-wa4Mq82I29AYpqUSvPTAVKN6q9nGkkuJ3Ne8orODD3zo-NQmhj>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 12:28:27 -0500 (EST)
Date: Fri, 4 Dec 2026 10:28:26 -0700
From: Alex Williamson <alex@shazbot.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: tpearson@raptorengineering.com, kvm@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH] vfio/spapr: Remove the redundant TCE page containment
 check
Message-ID: <20261204102826.6541bfc6@shazbot.org>
In-Reply-To: <20261204150913.1928978-1-fuwh1120@163.com>
References: <20261204150913.1928978-1-fuwh1120@163.com>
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

On Fri,  4 Dec 2026 23:09:13 +0800
Wanhui Fu <fuwh1120@163.com> wrote:

> tce_iommu_build() uses a default DMA window with 4 KB TCE pages. A
> successfully pinned system page is at least 4 KB, so the containment
> check always succeeds for system memory. The device memory case requires
> a region registered through mm_iommu_newdev(), which has no in-tree
> callers since the removal of the NVLink2 driver.
> 
> Remove the redundant check from tce_iommu_build(). The v2 mapping path
> still needs the check because it supports larger TCE pages.
> 
> Found by self-developed static analysis tool and compile-test passed.
> 
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/vfio/vfio_iommu_spapr_tce.c | 6 ------
>  1 file changed, 6 deletions(-)
> 
> diff --git a/drivers/vfio/vfio_iommu_spapr_tce.c b/drivers/vfio/vfio_iommu_spapr_tce.c
> index 1c0eec228cc6..ea1509d93005 100644
> --- a/drivers/vfio/vfio_iommu_spapr_tce.c
> +++ b/drivers/vfio/vfio_iommu_spapr_tce.c
> @@ -512,12 +512,6 @@ static long tce_iommu_build(struct tce_container *container,
>  		if (ret)
>  			break;
>  
> -		if (!tce_page_is_contained(container->mm, hpa,
> -				tbl->it_page_shift)) {
> -			ret = -EPERM;
> -			break;
> -		}
> -
>  		hpa |= offset;
>  		dirtmp = direction;
>  		ret = iommu_tce_xchg_no_kill(container->mm, tbl, entry + i,

AIUI, this is being positioned as an untested redundancy removal, not a
fix, and with no claims of a performance enhancement, on a driver that
is very nearly dead.  I'm inclined not to bother unless someone endorses
this with a practical consideration and testing.  Thanks,

Alex
