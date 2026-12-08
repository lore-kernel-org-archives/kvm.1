Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773383;
	b=orSGs8WvrHAwctBROXdW1NDMVgkrLVlVRyrPqx04QkDC/V8bIk0PDl8ZCHn/ke7MCUtI
	 NxL3IC/e016cbrn3EPD5Gf893u+ALAx2iMvtyoWaM1AFUDtF9EdqfcwqzXFr9CZ3Y6TCr
	 p09aKEt4jfVyKD6RLJtxrYHdjYAu6BqEzkfHgvn6IKAMcRWvKAWlxTcKFAXDQS3RpRZFM
	 qOkwFzxuL1dbFGAgSQiQzFNTiIloBjHzJof+rQfkedp2Walq6w8iNlQDrwQA0J4ggdcID
	 zwX8zdoW7uJIaroCblLAgUORfYk6Ewr9rLfomgTuv0yspcQFn8/AsGu2FoUOeN7QvrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773383;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5e5R+IrbxV405f8dgGGy/UhCVp9edqy6/l1cltoQj8Y=;
	b=bnJeKgMTHLhN+iWhkXjcoPnykaZNvfWWyJAyEyFSfShxAEBu7rza9TCSnb+Q9VxscyhJ
	 /gkHOIGawJPwM0qtaWld6xcNIm5y9S0/ja4YWbWE8+nJG0dzkrTmNR53eXlXgLAQma6Eh
	 DCb+o4VtNgQbAl1hHCpy9ZIKnyY8gqnSL91Fv5ZG6VsXhhEW1ZBggRMAVh6qZ64olM+xs
	 l6wkzyPUsOJ5dmaOk/R6EbkOZMOirEWE92WEYlKSfpZJGbsZmwyGXLhX74nGPiW3LURWe
	 WTLmAoOxQ1SYfz1gt+yUYrjOxQKC+ddpUCBGyoobtJHB1ACXnFW/Pzd9LLBMQYKh2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=Hvsmk7iU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="aK/FjCWs";
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128E7606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 23:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=Hvsmk7iU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aK/FjCWs
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2CED97A01C0
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:01 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 18:43:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796773380;
	 x=1796859780; bh=5e5R+IrbxV405f8dgGGy/UhCVp9edqy6/l1cltoQj8Y=; b=
	Hvsmk7iUzKrMOQhc1/ZEME3spUiWNjnu4usBEhi9FLTK6uANp2ZMQhDVJoikDlPD
	Z8uHebtNC9XPp4y/RocNhZtopz/5mrhta2F9+sZ3FDhoms8yG7Oc6e5V0mi06Gn5
	gFj3ENXJEF3upUQBskEypbSnNbn33TqgYN9x0k3lVsj4duF+FBZHnlVqQ7Ga3fET
	9LztAeT+I571K7zlPCVvQGQgyiIIywpNve+Ywp61X11eJgxxVifF1Csu0o/QB97F
	IQzQ3W1VIVmILL42nnfrzqgfJB6mGcJIZtY/+o3hhoi2GRCwyRYgWB3PAiVnU/qz
	vlwymcY5GS87u7pj07u2VQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796773380; x=
	1796859780; bh=5e5R+IrbxV405f8dgGGy/UhCVp9edqy6/l1cltoQj8Y=; b=a
	K/FjCWsD1690g8Ggl1tZMw9KRZHSvdsJX3KWUrNj8lNMEkSxiZRCOYJZFc0ayxJq
	1tfx44N/cBSxFaBUKwAhLDZt0ugLzsU47t9iIRa0FRAyaa1ZV+y2lul0R8UINKP7
	poY7zIwVlgMO1460hDThsj4LAA6XBaWN6YlclQNFB4mw6Fn5MfnMAE207hXlFrHL
	J7sO0yy0MgYi//kTQrZWQBNNNZ7QaTHAAeY+CZbPx5EbRbY8VBBsaCMO4y9HqyyO
	Z1mKKfF4HQBasu8MfBWqd4PswgDMGKuIM5f2Qjo9y2WTIncZuHWuRQck8uQrXvUN
	AqsUXWukTwL7L8yulrXLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796773380; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MC+IMZeixuzVh8SYmQdVvFOtkFwTiyLFkHcrSSg6PUTufZK
	wols3SXeIDeBZodzP963NfLJBtMCeUHYLEp+yqQDiZFVHGXgXrCEEuylWBI8gFRX
	CI7njxi1OKHv3K5O8WljZ9aEcSAxczgk+CLrfkJFksXFsonbPzDOrhrVdPLfl5Zo
	splw7xBDd4wX5BDInrUEHBnbpNeJ7aw2VC1fhIAoBlqB4s3WF445CnW2Wcv/OWU8
	wF6Ptdtt9RED79mhTYxzkhPrZKVPDLugiCwldAYNU9Rm8ckqLGZNnN9lLRt+U048
	QRCuzaJsIP3Pi31hRFSgTSbePefYD8XdAc1vTtw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nQp7MMrRAz1+svW5zq/AcaTNqs/3XZZ5Yp5J7n0BzxA=:BdMDI7pC1VChmOgEwp7Lz2NdVVSnnZOORDWYkb5xRNg=;
X-ME-Sender: <xms:BJYYa-Opk4Umx-ySuDlMMkUL-4Ky_QD6llmNn3Y8AZO7FXDez8Fdpg>
    <xme:BJYYa2S3suU1Uvll3RYhGWKmhjU9fScF2tXdO6K5gXoyXlW7vvKQjnQApiYqykUM-
    RiHKjK_294GiFXl-SZwtl6QUwgzp4pefR_tc-zwu70HvK6bIeLDjgU>
X-ME-Received: <xmr:BJYYa8i8gYy6WvQEssP7Xd7xSUaHPaEY835uHbZoetre36-yr06K98XZLlxOJQ>
X-ME-Proxy-Cause: dmFkZTFm7OBSEKvS1xHADKoTNcdDXHxQJM88CNGKHs0N2mufRtOMnRVOsXl4AQiat7FO1v
    sPMcwmDug7bF/Dq1TAHTEjVQUiGTLuFPqPKYpWCSSkVqCfdydQhonyyOHc8kn7sLSLN9lu
    t8/d/ynhLbwvEAeBMhi7JF2O29pknEG2chO2PAZMQcHC5zyI8JPjeNz92OAZw44D37CXBi
    zOGnqmEKepA+rea1tpVvIWXkbejhUn5RzA9hXHW7shlvvWlgBRy0D/W5YZj2SqvEU6ps6g
    Qqm/xRxjLY4j/CLQ+NAGoGY1fu4sQqR+0hNnHimeQVF+AJUs+HlV3OLhf1QXmFl313q5Wj
    tGR45G2WRlCOg1+XKtXDzsI/B7sCbMDizraUXHrzoyvQZe+qp3orm4x3rotSJBsUa2Smzf
    KeY2XCAo5XxVxOzp2wZcH2r+/JofjD1M6y/kAcxBDVzc2CT6Y2yuT2Dd+MqjvUHLS2GsEh
    iolB2eJTF73wtk2G6JA32gc44ML37WuSlEBkRbVSHTv6aDILaiKcbxSB8p0EBdOggb46QH
    WY1ISwQThIQ+rADdEF3ma6TdGed2dic0lyX95NAtT+eZmrph4M6cMIlbcTs2D2boJig0Cw
    oGK4EdxCb57IVr7gRvoIzjPeAAVJz7V6C9LXweBRBCIwYZc/Hvat5Mxhah7Q
X-ME-Proxy: <xmx:BJYYa_8vaWrkTL3jco16OJ6u_ztlUti1k0o2VBRw9Es-0SCf7llxww>
    <xmx:BJYYazEABT-0IV6tL_OEJ7Ir4AOxsoNdUTY-2TRzkoihghyUm5cOxg>
    <xmx:BJYYaykfR_1ltPOsMwsvd1PiUv6tg9r2tgH9M-vZi3Nn5RnShSVMeQ>
    <xmx:BJYYa3b2VvCj8MK8m1FtFTAHjSl9txuwq2Rre1jYtWBwH8s5Mbv7mw>
    <xmx:BJYYa2yfnZumtP5wta7nPzhYVfxvdFvtmjply9PdlxnnmoNOzGsemnZy>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 18:42:59 -0500 (EST)
Date: Tue, 8 Dec 2026 16:42:57 -0700
From: Alex Williamson <alex@shazbot.org>
To: James Houghton <jthoughton@google.com>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja
 <skhawaja@google.com>, kvm@vger.kernel.org, stable@vger.kernel.org,
 alex@shazbot.org
Subject: Re: [PATCH 1/3] vfio/type1: Don't unpin pages on iommu_unmap()
 failure in vfio_iommu_replay()
Message-ID: <20261208164257.39d9b859@shazbot.org>
In-Reply-To: <20261208191945.2481980-2-jthoughton@google.com>
References: <20261208191945.2481980-1-jthoughton@google.com>
	<20261208191945.2481980-2-jthoughton@google.com>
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

On Tue,  8 Dec 2026 19:19:43 +0000
James Houghton <jthoughton@google.com> wrote:

> In vfio_iommu_replay()'s error unwind path, iommu_unmap()'s return value
> is ignored before calling vfio_unpin_pages_remote(). If iommu_unmap()
> fails or only partially unmaps the range, pages that are still mapped in
> the IOMMU get unpinned (risking DMA UAF), and because pos is not
> advanced when iommu_iova_to_phys() remains non-zero, the unwind loop
> spins indefinitely and repeatedly unpins the same pages.

But this is suggesting that there's a mapping that we can't unmap, is
that really possible?
 
> Only unpin the pages that were actually unmapped,

I can get behind that.  We could probably even trust the IOMMU to
advance pos by unmapped.

> and WARN_ON_ONCE and
> break out of the unwind loop if unmapped != size, matching the error
> handling pattern used in unmap_unpin_slow().

But the existing code already handles unmapped < size.  We step through
iova_to_phys, advancing pos, to the point where we find an entry and
continue from there.  The WARN_ON+break at the first slightly
unexpected unmap is actually reducing the robustness.

Is the better WARN_ON+break condition (!unmapped)?  Thanks,

Alex

> Fixes: aae7a75a821a ("vfio/type1: Add proper error unwind for vfio_iommu_replay()")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  drivers/vfio/vfio_iommu_type1.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
> index f7addfbe1aab..00d4d2a6e977 100644
> --- a/drivers/vfio/vfio_iommu_type1.c
> +++ b/drivers/vfio/vfio_iommu_type1.c
> @@ -1919,7 +1919,7 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
>  		while (pos < dma->size) {
>  			dma_addr_t iova = dma->iova + pos;
>  			phys_addr_t phys, p;
> -			size_t size;
> +			size_t size, unmapped;
>  			dma_addr_t i;
>  
>  			phys = iommu_iova_to_phys(domain->domain, iova);
> @@ -1938,9 +1938,14 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
>  				i += PAGE_SIZE;
>  			}
>  
> -			iommu_unmap(domain->domain, iova, size);
> -			vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
> -						size >> PAGE_SHIFT, true);
> +			unmapped = iommu_unmap(domain->domain, iova, size);
> +			if (unmapped)
> +				vfio_unpin_pages_remote(dma, iova,
> +							phys >> PAGE_SHIFT,
> +							unmapped >> PAGE_SHIFT,
> +							true);
> +			if (WARN_ON_ONCE(unmapped != size))
> +				break;
>  		}
>  	}
>  
