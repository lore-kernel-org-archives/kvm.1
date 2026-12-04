Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426178;
	b=lGiB2QYpXvWsApFK7Qj4wzIZDS8TZxAMbsuSepE9FPuOB1jP4qGrn6zwejPuzMgoWpGS
	 2gPQvwslX6ZVJo+jLg55XK+JR3IBe5yAmy3PTU0pyfefv0S9UZwXI6CrzE0grY3o5PQY1
	 2PGcWxpfrlScc0Xo4XB3kiOflM80O0P5NWMYXDd5jPgEIom4S9XSZErM5lCtO1occbEuT
	 UzijExrOvYAPc06e+IFTFKQv+N33wETxZ0vnv9n3aBLoXZvpGc0a9+TKI8PmPvGgaF1cl
	 PXNxlW2VFV1/cYVlkBYaLmvRXIU3DbZGsEsMiM/u/ReyLp39EF6KmlFsGnXbXQyI5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426178;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5ypdouTZ+LSRjXoyBwYoapDQcUrK7hy8qU15jLqiieY=;
	b=MDyMccqsp+zdEYjO8drarVjPFy2kVi6W6QgA357nLKex4XOR9LrlzEMyxzNEgBWYbOeh
	 zOGMBIiLM0y8bCRqC6+r05iYFQNNYTk/8P9S/D7x5p9gZPCfzS+484h8bPVoFqTq1KXPO
	 tuvy7UuuEyXm0bZMViz0ANAgqtfYNsoCf/aUyjkTJKyUX7Uzr76lknEh0/Idw3qIzvK2Y
	 KxxVP1BlTBPSs7g7ACnTUdk4tqEWxJ4C5uib9awJ1Vk7ULDxjvG4UZbR0LUrnli56ndzN
	 kUToVRfgT1NwuIV6MmY45odLec/QRJ8FloA4lTAX+zfZhhgEWrRD+6luBMJDlfeQvVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=Wmyz4+kU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ctu6w49t;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB209606A32C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 23:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB209606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=Wmyz4+kU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ctu6w49t
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 222271D0003E
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:16:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 18:16:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796426176;
	 x=1796512576; bh=5ypdouTZ+LSRjXoyBwYoapDQcUrK7hy8qU15jLqiieY=; b=
	Wmyz4+kUp8vkrLzOt0MkhS1YkSLjb6Gs+KiKr/3AMXf/8NVZE0XBP61AAfFQGcZP
	WngJknJhJfwpLAgKPwY+tgyK6eNoT63K9fIRVS2j16/iPe/GpXaTS89Us1V4R5Rm
	O34DezgmrGBOEsBGg9+oZbhep5Cs4VtiSzMQr6FumDwBlXV+6rV6R4vGYmIdNwA5
	CCJaax5wfu6dxzaW0YYyNG9rB8ca2N8rhQCTK5emhn8qLMAwIViin7rNVRGFcvxF
	PYsqV5C/qLUI51Q79sluy3lUA2VkD2mI5xg7S0J36Ra9Pgh0Ztzw0h6WV8m/OraS
	GjJ/8lRtUlN0lu2GWFr8nw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796426176; x=
	1796512576; bh=5ypdouTZ+LSRjXoyBwYoapDQcUrK7hy8qU15jLqiieY=; b=C
	tu6w49tsL/vFBH8VUzWfveGaujPiu3L8ypJmj5KPb2rbbhT+BLGuPdLy4A5JnAtV
	Y0Y3h1kQFAfs/6/jBxBR0fZI02ckgAXqN0JcRPrZUvmenv1FFom76KFOjlQ1z6gg
	tcSUMgjtE7rJMEd0JgMPTtM35c/Pw585EUh0FyN+R22wOZD175CDjzgrDFUIHDGO
	vmS24QNPbyQvTyw3JvOeuc61LU+pWixFggvWignywtafOGKIbkHJg6h7mnFc/DSH
	pev3/BAiQFi56dkcdLDy392kLSZ06AkFXfoheTCaPw+vGEwIbZGkZvdo6qcroH/J
	o2APQesB+8WTD/9H+UQBQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796426176; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BEEE7+A/Lulvk7CIXUOKCIUbBgpaX0Zj4ny8vNJqBNvOuHj
	LqJeSgZNNTJG77oizI2I0qak5r7HjiMbJn61auhq00lscs9UTrxXiP/Fj3Vlwjj5
	sW+vAXtycg/6utMKN2utsH/ZQP1EeS3Y2KRGDz1NJNZVVsjoSE0ShcxkqWmICBer
	MI5cXDBSPb49J+TDnZwM9+PlM9eTw6/JB8h4TShNk/Yvz2GAKY5h8LUhin7DOg0h
	1qiXqeDT7WHEaG1tLKDo6pMMY2KFOU0D0SFwZl8ic1wqtoTSLx8oQRXuVwoat1ym
	VOIDokneTJaMO0f9Sl8lr7VBfHGvbT6MpiaqiCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OzYlxMwYeloW0g+sX5i164NUsRcJtHps9VzH8jSL7aM=:RrrQUECoSB+myE3KZ0drtVlWO+qqRZSSk8hTjISadkc=;
X-ME-Sender: <xms:wEkTa6dT2w6_afOihO1g1SvypY-_lv16kroHE9BAbeOqi5kO3RFfjw>
    <xme:wEkTa_r1FJ8XuV5d58-XE2-xitlfkDZZ9zLguB76sqDk1YOX_GKrXkwtaaWCszSNb
    9jGUj55cq2L5XCkqCMApGLrQAqQuIWhrLSYG5urABv6bTe6J17qzr8>
X-ME-Received: <xmr:wEkTa_BqTqc8fiyOnXmsbUbZBTRenWVSdhmaEQdnZZcX4ajBwCLD5HtQ4gt7rQ>
X-ME-Proxy-Cause: dmFkZTGF/oYsCRwH6AKqsZ0DQ6mO3nQzrmD+L4t57MYj9gf5s+7tmyCbj3s8ZQHC4mWA8w
    BYr9MXKAEzs6MNQsqP3yxnHTX5vRX0MzbcMI/3F1zN9xc1aTltMKV9tHlUYtqpDfDOWJ3I
    v251dHuBl7b2W9pDbyIVNTakNw9zTPhuucOwZFqBKb4EvkLEN+ooeyR4rSCniv03+15Ikd
    pMzeSBPNHVUPhdXUMOQsjToWHex0mrBQalMxSwN16Y4VgnfCukTcFf6uJ28Jfm9k88d7z0
    OpFF7aXuxuZZ+ZAZYjL/B8nA4ckIUv96SJNG7RCE7NB7SuYbQ8zdPXFK+BRUh8TiC9KFVN
    Aa0wgTP20wxGN29weVyueebAnxeeBctrhHU+jplec6CgiIQuFt0q6SwOuIZncVTwg13F++
    JgtqE6Fs/Hf4oAwKkoyuVHiSgnWb1B/skmqCdQ9+WFpwGWVQPvBKIAshZITMgRMi7j5azh
    atyOgZvif2oskd3Sjc4dwXNyVQP+thzS+s2HYN8IusMmnJPRpaLPs6BBLMFwrWZk9kaZ00
    ccHLZuGRr4dcfhRt1FjPT1YlC3MfE52zMmbkPjSt7G8Joszf9nHNBytIGW4iRMrotCRlbA
    LrpkzsYTDmBE/kf0Tkec1QvpTi98buRpcrmqd9dL9MEqp9afT+C71PsEmR5A
X-ME-Proxy: <xmx:wEkTa8YO5ID121wxkYxG5X1-ZAv9r5Ip8SzuMMxM0IG1iFF3d7aV1Q>
    <xmx:wEkTay7B-ruxC_1z7YXzIDOhqmZjK35PNvmPak1gNicUROXxKAlqdg>
    <xmx:wEkTa9a-XNMVhRqaIkVva86B29dAhWctOVv49SJRDTEVexRTui6e_g>
    <xmx:wEkTaxhCTwgVSBAXSs9GVVuBMg4EQX6oNvsInkj9nTua9UONs8jSpQ>
    <xmx:wEkTa4B-zKBR93zmVtppaPwcBAOf4pxg1G7X8qO8YdeX2Ir2P1tRY6SX>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:16:16 -0500 (EST)
Date: Fri, 4 Dec 2026 16:16:04 -0700
From: Alex Williamson <alex@shazbot.org>
To: Jeff Barnes <jeffbarnes@linux.microsoft.com>
Cc: kvm@vger.kernel.org, stable@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH] vfio/container: hold group_lock across backend ioctl
 passthrough
Message-ID: <20261204161604.738e53ec@shazbot.org>
In-Reply-To: <20261123211025.485602-1-jeffbarnes@linux.microsoft.com>
References: <20261123211025.485602-1-jeffbarnes@linux.microsoft.com>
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

On Mon, 23 Nov 2026 16:10:25 -0500
Jeff Barnes <jeffbarnes@linux.microsoft.com> wrote:

> vfio_fops_unl_ioctl() forwards unrecognized ioctls to the IOMMU backend
> by reading container->iommu_driver and container->iommu_data and calling
> driver->ops->ioctl() without holding container->group_lock.
> 
> When the last group is detached, vfio_group_detach_container() takes
> group_lock for write, releases the backend and clears both pointers.
> An ioctl running concurrently on the container fd can therefore use
> backend state that is being torn down. With the Type1 backend, a
> VFIO_IOMMU_GET_INFO racing with the last group detach walks iommu->
> iova_list while vfio_iommu_type1_release() frees it, and faults on a
> poisoned list pointer (dead000000000100).
> 
> The other container entry points that use the backend, namely
> VFIO_CHECK_EXTENSION and VFIO_SET_IOMMU, already take group_lock.
> Do the same for the passthrough path and hold it for read across the
> backend call. This is consistent with the existing lock order, as
> backends only take their own locks (e.g. iommu->lock) below group_lock.
> 
> This patch was developed with the assistance of GitHub Copilot CLI
> (Claude Sonnet 5.5), which helped analyze the race, draft the fix and
> this description, and build-check the result. The author reviewed the
> change and tested it on a downstream 6.6 kernel.
> 
> Fixes: cba3345cc494 ("vfio: VFIO core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jeff Barnes <jeffbarnes@linux.microsoft.com>
> ---
>  drivers/vfio/container.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/vfio/container.c b/drivers/vfio/container.c
> index 003281dbf8bc..38ef3b3dd0de 100644
> --- a/drivers/vfio/container.c
> +++ b/drivers/vfio/container.c
> @@ -346,11 +346,14 @@ static long vfio_fops_unl_ioctl(struct file *filep,
>  		ret = vfio_ioctl_set_iommu(container, arg);
>  		break;
>  	default:
> +		/* Keep the backend alive until the ioctl completes. */
> +		down_read(&container->group_lock);
>  		driver = container->iommu_driver;
>  		data = container->iommu_data;
>  
>  		if (driver) /* passthrough all unrecognized ioctls */
>  			ret = driver->ops->ioctl(data, cmd, arg);
> +		up_read(&container->group_lock);
>  	}
>  
>  	return ret;

Applied to vfio next branch for v7.5.  Thanks,

Alex
