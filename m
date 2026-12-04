Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383308;
	b=yVqjIsbGuw/LoOhU3aE/kqihlHVv4wuDdlHBhmjJ01astl0TMoJ1Vjohi45BxuW0Y9gV
	 uL21HcWT1iSaYRvEi87VRW4vZEiXVVb7u/bOtmUnVkr1uQk+V5hNba67WnMNBBNK5tJBQ
	 hL9/gSQ20tHBngkRjmdNvOTl5S3Ntx8yHTttZcAOfSBpTWPJNTkSQvE3235xZj0o4+lNG
	 jWqEXIXz/256s97ctaB7yGEPJZ8vyhn94nf1gFV6tUT9UE4MH9XjG1RvU8UC5caC6ejOO
	 +c0N10vzpFdVjfiLEj74LYncLKH/KEyw7aVfMiIVy0oAK5xSoSCs5bsIXA+xjtaXa8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383308;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
	b=rxpTTzDcq7qQF75v8bEiVbDVRrZn9kpcVcZ3x4zF7hOOnikwiGHPuvftITCUB5bqewty
	 z9IQGv9fzgI+HH4oZwz7Y6HZA1Y0ABW7/BaLrMLOs/9yg+xSgoFDDj23T2z9WQRvjzpsY
	 MsQokpBrifQ+e4WpIsGv+e7oVc3z2CgBH0Z2wWjXKuj3bDX4q+QRxm6bDK92R1fnjY6GU
	 8faLuG//D30tO1NId7QIUpEjVn2/HPO4/UJZG2s/QayySf2qabVJWnmwMt28dNe110gtL
	 406xW1PXlj4xgs8ExzykZxModPphubou5QCsISKbFZQjoY87Jrcl0G/Qsp/FFRUZedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="a/9Yi8KD";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=msWctkBT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551BF606A32C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 11:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a/9Yi8KD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=msWctkBT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
	b=a/9Yi8KDeTpy1cpFAXIXd3UaPEfUGcvUMd+X+Vhy8NTshC5u+CcrfzTvdY1r91aCvuzlVf
	i+ahHKgf2JuUkld6vk61gO6um88UY0iqpE/BeHA1IKHrEIbWyi5PTRoz1R6mKpLMkui2D2
	krGEv+DgGth9vUW5IkqX3Yu1hVG0kJc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-630-oCXZz-NgMQyDGZqAobWZWQ-1; Fri, 4 Dec 2026 11:21:46 +0000
X-MC-Unique: oCXZz-NgMQyDGZqAobWZWQ-1
X-Mimecast-MFC-AGG-ID: oCXZz-NgMQyDGZqAobWZWQ_1796383305
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e011829easo619124f8f.3
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 03:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383305; x=1796988105; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
        b=msWctkBTXVWi7qDiOuJACWdgzDlZWcggCT6qpqWzRibLW7E2Obfh6FX+HersxrTGxY
         TXLu7n0P/6cy+5G4VBYeae2WX7TOUXevfYK2ClOD0cTTs5N1hziT36ysCkiDt89pVE/j
         xnU8XRp2BiMOP7/hauvui7IYxL/8JmOfz23Xs8qyq19sxux9UGMCmlE5FJYGqwzl4onk
         MyvyjrGonPKzGFW6ohoawoa6uDeNHcnCk2WjaS7o5c3Nxf49Hv4EZ+pQIY+Iyut3//5p
         Wx3bkgBuCk7SmQHQXD5CGBhuZjXxSSYXL5tWMiIwCePwVQp0AcyxTdpg9pHbvuvoWfTl
         xJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383305; x=1796988105;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2y1RtbDpBNklgKD94Dj3fn196eN00tnfQw8uFN0PrSY=;
        b=EPJUvGhRjfXtwXlleo1J7hKLHNWXKXbdQ/hd3g24ABYwRC5kRlGXYuumNOvZ7P0jtD
         bV0QJX0kcWL//OBJAE9a1ARUOHDwXjLM4lfd+lF3VqRjuBLvy5qnmTCkWogSGWDvPJW4
         Sb3HqiJs/SQjgSIABzq0YMjCgXyM38xavfmKhSxtfWMLEIXh2jwvxyqztQZN4Tz3fFIT
         myNUzcaYPu+hBy83VYAF8SbNNJ12A/xqiywEH4SJkdMldQsGxXm7Zpg1+4+AiToQDfSb
         CicYme3DyiIiH/qdpu35n5BDrvdj/viVTMgYm3PuSXzZE8q/APZ/ctQoPLxqkHK91ej+
         BCQw==
X-Forwarded-Encrypted: i=1; AL+hErHAMzZHfAwCCCVYbLuhFbRKwMfr9kBEtTUcnDE4h5UWxfvl0L9yvQhXUkpunJRbX2g5f4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iwje2v/hLkMZecYEOkjRY/T+vaYdWExbHIajKX2TNhR0fnmtC
	T95W/togEcVEuGn2VNhV1fQvZN8z6B5j+LOhM+GjAz3k6O847PzLTFxODOApt910BHYVLJd2qUr
	hMXSPkfGAUABrYTwx+BcTb746QTNh8rPttgZBeBf8yX2OMETseCQLYg==
X-Gm-Gg: AZFdTZcuJ1e8CseDK8CtVpMXK3fgMj/NTIlekrLaifUWINIrvznlnLgYNIrMO24FDtU
	YTfyfPQawplMB+3zev8M8zcAJk8GZgliOjWVCSeyJKFDWUsCwQxhocOG6z5VZqodufokBz9a+z0
	lctfePHp/feumqpJi2POgg0KDBXt+VcsUSWlyrjr9lv5WDO9s0Ib/6cmG9VoLfEvq7hjd/5UKBD
	CH2cLqpQkW34JfBCn4AKGOKH0C9SrPkb6OOIG8w3DQ7GnX36usRUlvqx/cD7R50Ha71tYuvQXpZ
	2HAv+XIxLZ6JjxeON1cgSyF+2nbcjGudUR1WOyxnH03jNoCHHDY1jFjBolppxYGKQG2eWPeELPf
	CREfLUDcBCsxJrZIe5cyTs3xpiXfSpxGewGGkmpQIng==
X-Received: by 2002:a05:6000:18ad:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4d1e909a6c1mr3317305f8f.30.1796383304655;
        Fri, 04 Dec 2026 03:21:44 -0800 (PST)
X-Received: by 2002:a05:6000:18ad:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4d1e909a6c1mr3317241f8f.30.1796383304129;
        Fri, 04 Dec 2026 03:21:44 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm4585850f8f.54.2026.12.04.03.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:21:43 -0800 (PST)
Date: Fri, 4 Dec 2026 06:21:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	linux-kernel@vger.kernel.org, linux-hyperv@vger.kernel.org,
	kvm@vger.kernel.org
Subject: Re: [PATCH v3 08/11] uio: Allow untainted use of driver_override
Message-ID: <20261204062100-mutt-send-email-mst@kernel.org>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
 <173102d4dbf394d75c2d8683a439d5d674b47987.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <173102d4dbf394d75c2d8683a439d5d674b47987.1796376468.git.u.kleine-koenig@baylibre.com>

On Fri, Dec 04, 2026 at 11:47:26AM +0100, Uwe Kleine-König wrote:
> uio drivers support being matched to devices using the driver_override
> mechanism. Add .support_driver_override = true to continue having
> this mechanism work for them without tainting the kernel.
> 
> Reviewed-by: Michael Kelley <mhklinux@outlook.com>
> Tested-by: Michael Kelley <mhklinux@outlook.com>   # uio_hv_generic.c change only
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>


This patch is just a technicality, if the rest is merged, this part is
ok. Without taking any position on the rest, this one:

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
>  drivers/uio/uio_dmem_genirq.c | 1 +
>  drivers/uio/uio_hv_generic.c  | 1 +
>  drivers/uio/uio_pci_generic.c | 1 +
>  drivers/uio/uio_pdrv_genirq.c | 1 +
>  4 files changed, 4 insertions(+)
> 
> diff --git a/drivers/uio/uio_dmem_genirq.c b/drivers/uio/uio_dmem_genirq.c
> index 263c1ebc2d57..71992431770e 100644
> --- a/drivers/uio/uio_dmem_genirq.c
> +++ b/drivers/uio/uio_dmem_genirq.c
> @@ -309,6 +309,7 @@ static struct platform_driver uio_dmem_genirq = {
>  	.driver = {
>  		.name = DRIVER_NAME,
>  		.of_match_table = of_match_ptr(uio_of_genirq_match),
> +		.support_driver_override = true,
>  	},
>  };
>  
> diff --git a/drivers/uio/uio_hv_generic.c b/drivers/uio/uio_hv_generic.c
> index dff92dcbb10d..255c2b5730f6 100644
> --- a/drivers/uio/uio_hv_generic.c
> +++ b/drivers/uio/uio_hv_generic.c
> @@ -407,6 +407,7 @@ static struct hv_driver hv_uio_drv = {
>  	.id_table = hv_uio_id_table,
>  	.probe = hv_uio_probe,
>  	.remove = hv_uio_remove,
> +	.driver.support_driver_override = true,
>  };
>  
>  static int __init
> diff --git a/drivers/uio/uio_pci_generic.c b/drivers/uio/uio_pci_generic.c
> index c0cab3adb7b0..9785df9fc5de 100644
> --- a/drivers/uio/uio_pci_generic.c
> +++ b/drivers/uio/uio_pci_generic.c
> @@ -140,6 +140,7 @@ static struct pci_driver uio_pci_driver = {
>  	.name = "uio_pci_generic",
>  	.id_table = NULL, /* only dynamic id's */
>  	.probe = probe,
> +	.driver.support_driver_override = true,
>  };
>  
>  module_pci_driver(uio_pci_driver);
> diff --git a/drivers/uio/uio_pdrv_genirq.c b/drivers/uio/uio_pdrv_genirq.c
> index 87e43821ab0c..022178248962 100644
> --- a/drivers/uio/uio_pdrv_genirq.c
> +++ b/drivers/uio/uio_pdrv_genirq.c
> @@ -261,6 +261,7 @@ static struct platform_driver uio_pdrv_genirq = {
>  	.driver = {
>  		.name = DRIVER_NAME,
>  		.of_match_table = of_match_ptr(uio_of_genirq_match),
> +		.support_driver_override = true,
>  	},
>  };
>  
> -- 
> 2.47.3
> 
