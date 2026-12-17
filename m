Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543722;
	b=lbsydoc+hvZ9sYRz/6kdyTDXCEdQkX3RF7Q/rQ3UeoMy60/ztTBtbgRF6Vg0tnNw4T78
	 5fXRjExyM/lygXLVys7OqFh0AKDM4eOQUxGni3864CEz45PdoQ2IUsvD3rlFKZvSFfkQc
	 TP0CihL5tFbBv7S1J8XG5iMPA93w8tpi06p2ZpKjmIgUTUwuivY9oO+xa3lZXmtKPWxC+
	 eTKbd6y7Zm2B43qLaBMoXseZ+JAAWxOeRorhBG0h77xXV3SyG49s88VbfB7yEgeQNPByZ
	 3FrHa35ddHFDz+kSW1h5zJAge+Ue0Wf3CZcdjO5oTOuet6ZaBt2CgeJCufLf7akMQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543722;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=oUaB4Tb/rSmpGWHgOXU729U/xyMZi6J/zAfA27ljwSWjieL0ZpyiKzOg5o4x65VXnXHO
	 NSinJumkZHUTkIJFo+7wRWQnWHl3UMWUsmMrkRDfJ7WUPGvJ124XnZGtR+uKEnZCvOfVH
	 +fchW/FYsM3LZfiYqjByZw6OCyXm/FV41UAH3KgLgIZGlsxNPwnrQbkmRezlRjd1Vdu3H
	 FSFJSzdX1JgWWk3SJcIo6h3AYDgWcC/HfFKCPovF+OsTHyKSIq3JkLp9XeITTQRy9Vbo6
	 +uhkPso3KZgFCqQdjPDM4yoOq4hYseCECzWND2hls9rdHmJR3Q0Lcj1h7zSV4ldP2yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZBBxJjO7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oxuazmqf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E672C606A323
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E672C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZBBxJjO7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oxuazmqf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797543721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=ZBBxJjO7tJAnYJsXZ3i/pibkABYh7+tw4bGpME46YdijoK4aRynZ/MvMPIYhcm+POJ8r+Y
	nrmqHUqGXQMJ3QgzxErfLVNAR1hr4v7RdQfRiJ30RmuPK/hJ/29rNPXKE2A368up8wwlYs
	Fso7BOfrx4/D3OZ8Jwkm9tPkAJYWPAE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-256-gau8eOS2NOyNop029QTcgg-1; Thu, 17 Dec 2026 21:41:58 +0000
X-MC-Unique: gau8eOS2NOyNop029QTcgg-1
X-Mimecast-MFC-AGG-ID: gau8eOS2NOyNop029QTcgg_1797543718
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc3a3f2161so11263495e9.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797543717; x=1798148517; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
        b=OxuazmqfgERse97nsSzEY0jao8dySphRVQheDWYRj+3lFOP1YlkMWFh3yA0TQabuWT
         B3CZ5Ft/aAaE2CWTK7/xL0Z1AllFemuUw+H6nDbIMi76Top2B/2Pmk3Px5hBpWJB1EKe
         JMEb3K+0xwiZqhRro3K9zaW5D1nRxlApAGcQKt4aKu3W64HhPILOVQG8llgRXasG3ETh
         egdY6uTF322kinOrxu7zsUv1U9kn0Ac8CEqA4dUN+7LAxg1ZklziTLWVmeG9UdnMdwVR
         OTyl5mKfOWklcsuHvOLDk+x99aC8EScKCy+gryvMV20AOLfTxJ5XsJxmcLB6jAfxNWpn
         Kdwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543717; x=1798148517;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
        b=jpFuzOGGR3Ma65N7CEUyGvu969gDEqDun5PVW7t6DnbGA9Dm6AyK37nyBhR/CFGsJ4
         RQ5q0N1WsUy8yzolrgFhB1m7EX9aLRvjuBvITTszAZ+90rAizju0PzlvPuFREXGMyjZ+
         Zsem+mPe7B0MWcDbWTMbOPcZl2UbnJbYKCpCzY/4kod7X8I3CO2zppV9xrO2kXc7Tn4f
         M/7bHausf1sAMjwEtTE1eO3aDZl8OncBWRaTysGCLAmLH6VT+MMkaCZnbPEURNrVZAup
         PXJPb/D4mLUIuTzNJZc3juJpWboR0YfyAv8OVGZqP4ie7D7PvijxKlrm9liQwaJPoo9a
         unLA==
X-Forwarded-Encrypted: i=1; AL+hErHaf5SBkxY5v2DZpYxqElbIEDYCAlzNTC0MsJMTJW/UVMi6mEdBRgDucJkIm26ZRgcKMCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFccTB6nNCwDly3zBqfdTd1bTiyv7XsRU11FHlHa13hlAozR2qA
	fdwWyQjurn+1rKmJ6axYfiWD24/uGfXr9xtl3TaRyi1NaWgA/gBPMRKZ4fxaLmI8Xvn+8YUR6w2
	wAHuHDq+oUOK9OUMbmfp4QKPOkTCExXjLsHWlDNsM+mS5Wo/v9sCiBQ==
X-Gm-Gg: AZFdTZeuTeC9ZNndF+DZ4szHpN6fUxDAWw2H/yG30kEvHx6VoIG0xB/yD33Jt9vYO0I
	rleIJBTUQ9xfTq5gTCH6EOw54nqbxA3YMVwqYgs9m27iIAMur/mSAsg+UKG/m5PxSZQkJ0xWUkH
	awZFG/IkrJxoTNnadM/LDKtP7N0jtLwxC0imQMXiBgpuVK+shd0c9zX+OAnGG9rWPo9v7nMm9x7
	pXBYwBg7na0lrGe5hYYV7rFbt1VJ3q22gKsKymvVOL9ymKfymUZvIouYKiZGpAB5E+HNx/ZNL5e
	k89eW8I19Zj1aq1Ha0x3b2j1cYMnbvUz91q3ftfpos5Uc1TFZQVWNKQlqLrE74cvfvTYIBOLJUS
	Ex5iuzSN8Fgsfu+aPmxsUBFRuItLiv5+fjQkuAmlDlaD2W4/F9bch
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766335e9.9.1797543717487;
        Thu, 17 Dec 2026 13:41:57 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766075e9.9.1797543716960;
        Thu, 17 Dec 2026 13:41:56 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm15668025f8f.8.2026.12.17.13.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:41:55 -0800 (PST)
Date: Thu, 17 Dec 2026 16:41:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Message-ID: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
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
In-Reply-To: <20261217191106.18-1-ndokutovich@gmail.com>

On Thu, Dec 17, 2026 at 10:11:06PM +0300, Nikolai Dokutovich wrote:
> vhost_vdpa_va_map() computes the file offset of a mapped virtual address
> as:
> 
>     offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> 
> The shift is performed in unsigned long before being widened to u64
> when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
> at or above 4 GiB therefore produces a truncated map_file->offset.
> VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
> VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
> mapping backing an IOVA; the caller can therefore access the wrong part
> of the file.

And? What happens then?

> Cast vma->vm_pgoff to u64 before shifting.
> 
> Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  drivers/vhost/vdpa.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index ac67e7eef7b1..ab35a3330bbb 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
>  			ret = -ENOMEM;
>  			break;
>  		}
> -		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> +		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
> +			 (uaddr - vma->vm_start);
>  		map_file->offset = offset;
>  		map_file->file = get_file(vma->vm_file);
>  		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
> -- 
> 2.43.0
> 
