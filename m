Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128730;
	b=M6eVjiht9bmLKHgGztoPnq5Mi4+WVCLJ3yqxGzMcBJ8ZkiuwxkKN08DqOxg55CcvW8mF
	 2dwFDU2xSVyZkJdiLS1/UYrayrytMYUL5McY1eGGlsMBsKvjgrNHnjMPhyOpHyMix2p4g
	 2NmVRD9ifi4nR0/o0A2mnwU4QbMvKkaTl+23BQuTTzCY/niH7neKJfAhOXXaMkQJurGpK
	 whQTeudEIe2qQX5Xz5uFDqfj53F779cqoN6SoMIi7ONzaKg6GEmyMtBdCfzRiiubUwz94
	 lIgxOKHzwZYOjprjdRntDveD4Cp610R+aVNqlWa19ZKWmZVBllf5ruOX9hM3qfiVUpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128730;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=FMV9WCJ4FPtTsmTYkHxfFZK0fOB67qrqOKSdg7ZvHKPsJs1nJAOPPrkpoZmlE05Bh7a9
	 H0rx7Ig6fZg8a4JAuApnG/DNglXExWLJypZMc0o/xhLFTpU1WgGHgeOHVn5MwSQcjnsyb
	 WXSBOLMBubQ10UPVZj95ZtP+P3J2OR/O9Kbht7XpZRlAcQEEt2m2Gzyhryps+aGle96QB
	 61NcQStACidQNnCMbQmK+7oowH3Q6QsiUsDr7Xhd4zpOTDIq5dLCve2S2LMSJpiNlRH1g
	 rY9pRlSILrIqfQneoZ0lvFc39jfgagJJxSKI13vEmmRJNe/yOIlioPM9YFLggRcnEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HvXQod4w;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Djy9FLUP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FD8606A681
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 12:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FD8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HvXQod4w;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Djy9FLUP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796128729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
	b=HvXQod4wYhFflRhf0WGh5e5oHjwsQ30EsAoa2duPS6Zrv1qIN9lVAT5c6AxO36u+DhYhqu
	gl1oyd1iXjnrn1wteNfN/tZrcefbYcNgtDLawA0AHwiKmGcopKiwkDg7yhcRfRWpzZwVW/
	s9C+ZlWQ0mSq7EncnsNbH656JeIlxIk=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-IWv1lf25NYaFHPioJEAGrA-1; Tue, 1 Dec 2026 12:38:47 +0000
X-MC-Unique: IWv1lf25NYaFHPioJEAGrA-1
X-Mimecast-MFC-AGG-ID: IWv1lf25NYaFHPioJEAGrA_1796128726
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so91406395e9.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796128726; x=1796733526; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
        b=Djy9FLUPkl5BXVTofRNvyiNI/GK+x2Qk/vl9LFCd19X+cjav7jgESZoblsX+BG+pZB
         bW/oDfs3K5d/AgBkODwDNBBCK/PNN8bAsCvGcau+GdXOyQ+HrwPDxZJI2AU5B+2sO/au
         kNmlUpTOE9efCA1qGocBbkf4tsDvYIkSW2VC4FJqVwhWP3m7M3IFX20VbkbxVT5mRZ1G
         /1xsqd0nMeQknnzf9hB8baWuv+cNtBaGY+vYdEFkWVtjbG329mZx+EnjS40+oFEITy1/
         sfpB1uIPd/5n1Q5lO2WgBHQtZN5MUJsZvae6R0hkH867N7voLJHKO6HNGEFnpyYk4j12
         bsbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128726; x=1796733526;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka5U5Y5GS+mdXKRUnmCSL2sv4jXwi2ypAtkTvx4QAlY=;
        b=pg1Z0tYq+j5iN+5PiqHvEMUiZbSA7gAt99z/DVWL8hS9t++HoVIEfWEqu3Y3GaKVaJ
         VY6jBoKNWPA0S6M4zMbCKe6A9DCVSq1P3NhsFYjp0+ZVVcZHzF6ZLHylN0vLdXRwWf/E
         GXqWPnjBcqmxlJOl91CrDxBrFxjhLPl1jTEiZW4WewF3Ul+2sifClbLYEIhmJCQPzCZe
         KmazIrsvmoPPih5MowPg2fLIocgWruODutMk0tqm4BhkaeyGgQIw8XtO3aI5qHNpyqjn
         6YuiXRDNPgY5nMNW5IBpf7sUDoYMNI7OAvo23SDSfWoRZJLHAG7hX7hQwUFkSBWVy+Xu
         mOzA==
X-Forwarded-Encrypted: i=1; AL+hErEyoOuzw1nlB3uBzm7y9M67OMHn5skgQAt1UlZOtbM+lYkIkJNf7pkPuBc2qmADAre1n+4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TMc9YpFSAAuzFDUUsPhHPgGKyPffeSn6YwgLIH4h8txq4S9p8
	RUTzssGKuXAfxVXY8rydNWmcJe/5Uwbtx10FIapisR6HNAhIRmc+59DNNtWnU/D3B8VtRhQcjU3
	i3Dfh0PXZd/xVtYu4egDgPAiGE1DsVq6aJ9XqjDmO9mrNiLuj/v43Ag==
X-Gm-Gg: AZFdTZfocTMrZrYofKWoUDSXFmjZzIdpzlZq2ZW33pO6I9ocId7VNef0JfZqAWiLPeu
	jsxzOmz8CHlP9pGLdOqH7xIbLW+qPVh3C7H07/XWuBSnzd7AhiKVCBdEdrNnVUDKgKvUyHUwIkU
	HHywKSD7+zR57rx1V9pF2iFqJqgKmoin9EbhOcRFjPjz7ZcDMGoSHyfh7ku6yQRutZSFTXQZEEl
	FdL+CCFlrejPpuXj+HlHltotWf/JaA8Zf57L4FzX3Lfp4I2V9maVmWC0ntPVGAdNYpYyn4qoBYe
	Sa6xtTWYe6PD/jHJsL3kpT3cYLVB1jy5na2HmfEF0OPvHZ7jPenq7sm32Tc7+a7QZZ8mnfQt4F/
	WthaKdJQAqwtzz8Yi+d2etotEcf8DhCOTSwbpXR8ygg==
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712682595e9.10.1796128725692;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id 5b1f17b1804b1-4bb887fe8f1mr712681795e9.10.1796128725098;
        Tue, 01 Dec 2026 04:38:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1245966345e9.6.2026.12.01.04.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:44 -0800 (PST)
Date: Tue, 1 Dec 2026 07:38:41 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <20261201073815-mutt-send-email-mst@kernel.org>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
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
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>


Acked-by: Michael S. Tsirkin <mst@redhat.com>

Thanks Bobby for volunteering to help with this effort!

> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9336fa93ce38..5d7e26b383e2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29628,7 +29628,7 @@ F:	virt/lib/
>  VIRTIO AND VHOST VSOCK DRIVER
>  M:	Stefan Hajnoczi <stefanha@redhat.com>
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	kvm@vger.kernel.org
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
> @@ -29945,7 +29945,7 @@ F:	drivers/media/test-drivers/vivid/*
>  
>  VM SOCKETS (AF_VSOCK)
>  M:	Stefano Garzarella <sgarzare@redhat.com>
> -R:	Bobby Eshleman <bobbyeshleman@meta.com>
> +M:	Bobby Eshleman <bobbyeshleman@meta.com>
>  L:	virtualization@lists.linux.dev
>  L:	netdev@vger.kernel.org
>  S:	Maintained
> 
> ---
> base-commit: ac4607255f45f64654ba7dbacc26ffcdef21576f
> change-id: 20261130-maintainers-9e211de44e69
> 
> Best regards,
> -- 
> Bobby Eshleman <bobbyeshleman@meta.com>
