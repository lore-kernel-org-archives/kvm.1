Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=ys7VuqKcNCLfOwoZv+F901pEWuZlXd9Z4mNTg9IZFqhR0cK6DocWy2OkqW1eH+PhrA4n
	 ekapQ74GJyqj9XpE1lO6k5wEBPSraP5HoypXehM5xPikkJfOQSd0BM0Gsdt39bf2ZN21D
	 3+rPDD7DeZahBl4U+6jDNiPksUjZcWklTZuZvPv+0V+dBtXomrxgCLrW6YTaNQOZ+c5Z2
	 NKzXN+hB/3CdWJFLxGoNygFz8IA4bcJriXWIsjFlTYyQZEBg0bM/UZoKcMiVuUA1/rekn
	 SNX972UZiJJWUL+JUP6uUVGgmW28iDCr0sH2v5t6F9Pqo7MD5XRhwj2/ryg3oPm7F3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=R8nmNa6AmxkIOCGrQ6E4p6s2RIcWCb9m1tB9T8yTvYIxIA9wPcNkbBxdd7Vpte2sO4qx
	 Tew4kyC7OYOvD9rOAmR6wJ15Sfr/f4lp5bvy+RvKcsV4IyIJcnF7zH4Ch4HzqWLXLn3iy
	 iwNNTK7Hcv6a/oxgOtjBslIj5rmiBn+YB4jzvQmXa5UcHkq3Klaa9URQFhadnflMVkECT
	 WsJRyvpH0ZVh4WOgFFGWv+EOwpwV6PwXYbaNDgIslygg39gxi+ssyobPW79vW6Q61JLHp
	 ntJi1ch40t+/zFmGZkAnxrlmqUXOYkUkntGZl/1zkXfvx0m1ikWrgjyZ2kPJn14s3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83B6606A335
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 23:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83B6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=Okbg6FGtMm9RR81MjxarWRXdQgl73tBKX3ZuuFsGAOM/tlOjmlyBrKt8AhjTOAzQ6d6Kfq
	EssQIARnr/uT20z8LPXvo9iy9vaNiXVt1eEj4ZwtvD8Nu1Z7H0XgaJjhj3Lk7ChoFfwiO7
	3jpC7JZcQTMo32XjMVCbp+puLGDYym0=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195-PcQU_WNvN0ewlSEskex2YQ-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: PcQU_WNvN0ewlSEskex2YQ-1
X-Mimecast-MFC-AGG-ID: PcQU_WNvN0ewlSEskex2YQ_1797809425
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso32276695e9.3
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797809425; x=1798414225; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=iDNZzVhjOFxQCZzEp5Ai+CtmiLDLXzfdIb+IdyCtgCsJoCQIV/3YM8XXGkN+sEQ8iB
         T6I8vZ6EI/6enU8m98VqnZ9Zj+j807Oa28Becjl1lHOBjiLuMayvWh4CkMbAoVhwr3vh
         n0mKrcsjTZvoUW0UuaFQPGnygbCxQLzw1OtqXufG8a8h/e+PBEpm1a42Z80ghA3CzBJw
         /7v9zE3NFM7yK962KHap7wQ9/IgNyVhQkBt6hFCFY/L/jF1AIk8EUkJIrhxfgIDWmqGj
         yzvoBjD5X+Yy401oxfFn3BVELYmuaKEQcT2Uyca13ir0czzgDv2CSkfBQIkbdj/zzgfc
         D7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=vT4OrV8q/qKhzPp5Ad6MWL8ZtZiZRsbdtPUBGFSC580soBOOtkxCGdf5VSwuyKJpf5
         N6HchIGT5gHjOP2KwblwrBtmosmfAfVBNrOF7AVf32NELcOE4A+FlahZ1AhBq58ckOl+
         V69R0ebKVUt4uKCS++vHGiPy5/IbXUPCIi+PqHgR2saK1H/WJR6HNxFa/SYUZOei86SE
         s7f5Gtl6QiU9it8Nj+LNgQmBjcpF7N95L+Mb7eVTNd8BT1GLnJLMBUMtlrL/YkTrOcoF
         o60mRffzTPV//BwgO/2+uYSzk3fdNZ5IVuLiQMC7/cMOLV3EJSwOC9unP7uF3a9fXIrF
         zAcw==
X-Forwarded-Encrypted: i=1; AL+hErEVWqeFdVTWQrMdKplUidJcF3Tnur+tLJxBs+AudvQyJk5gDp5XFPQTolYBK+FGdPrmm1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH75m1kHUKDe2xLRSGViY/m94/ZwCqM77wgb+QykwslxUp5jjRP
	dKSYWMvH6F3yGhamX2IwgaNQZ6eIKJ3vTmDA9YF0/LCecvArqGakV5RGmpMGazer7PzmJXAf4wJ
	ZeqMAnJTJYgBoD4Gbk0MDglr848XXDafXj15uVJFfiOKZuflYc/wVdw==
X-Gm-Gg: AZFdTZcHQVgXX7wfMHG3xpKNZqZN2n2wpAK1tPMEMhSR8u/aE4m2KFblDiUnjDdmG3h
	Kof3ka0IGu6RKUiYVQZySEg0F6v4r3aWRs2AShAsT0PZhAoAPNsbwSaXwP6cqYv0IXAiKo76fO0
	iKOloYPjt0TCLrLhXXLBKO3rp1O88gKLwU+hb0XpjvyA1ALwUhhpfW74I9zTm6xh0UsE6WdXSq/
	sjhj0Qok0LVoYkTZRDukHmr9XcUcQLqPodg4RlnWskIetMLQlJaIxy8/yYCGDzghcPSgvXmkVyE
	7nDZYDIuqZGRlCEZS1ZPttBFpbYMwjmmmAXnJmfTUN9YU0fYqZzSY1mBtFb2WIGYE4ddmXB6OmV
	IwxKz7nr7XMqmnxIMxEX/squesOA6V+0/kGq/yrqfGMALv1SBCbXryA==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281945e9.10.1797809424821;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
