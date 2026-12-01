Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113177;
	b=bhJ1uBKkaovx/vQnJlijp/6E8OhlsUaxNqaayurNhFoujh12CPnq1hpQ8dZdWKzagyHS
	 LQwTkT3m3TJyeDMHcfFnBc5wjkKjGHwwjiHXok+k0n7EzzhpOdwAuWqaq4mXfWz6QK9RI
	 BX4mAMrYxtCuFXZDisRu44HlGmswI+bJ52unMBshZPhHpuNixUU9za0lDg7ECUDkaK2f4
	 CEVigMyYtlx/JPBdjEjwPGpesBCi/75XvTi95jTrx854GDSw8FTqAlNuPRSHe1utoO2Ww
	 qsw8LYrJzHHcniauNQj51UAXLdqGEHoXFdbJM+VOHeffbtL2wFxze27g6vJojcY0OoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=FV/2Kxx6ksJzGsfZXQbmH+VW5RhVozkfZ8btQYZKaDBM03uRbAUc7TGv/im0omKrikr8
	 c1eQPm23nwgPwdpD800f9sDOv8eSDahyByU709H0NGVCNFepd/gMMqFwI6bn3yaKY7LKv
	 6ByUmxO406fYmLS568KF9Gw/MAmkbj1QWjNbj/MSIwtskLBtC80jGZv3IcTI+dga4zkkF
	 FGEiKi1HkAHRziZFnTWXToDONtwTjeiv/KdH2qJzQUpPdpg5RMzoqRqjylACtRgUIGeFu
	 9y/tNEnX3ZQ+SrKGq8IKqAaW/psg6C/PaJC4H7tdlQd7aTxEJC54BuTY9xe8+swyisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RpVagOv/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pzMrxQWW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A328E606A338
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 08:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A328E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RpVagOv/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pzMrxQWW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796113175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
	b=RpVagOv/Kkx/K94yY2tTUS0IKx7vndOlzYtZBLmeQsmDb59gcvoM9yZe3OVM4+GXICz+m9
	UaBKvR4vBiSDz/aewGSeOMOy5Ma1DwvUaRMnU87wotN/bwMLYvK27qpZSMjNK5NLqUjiXr
	O0pPouA5cOLTHuhOBKknt4fjkFO3JJg=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-205-qJgS--XjPB6aIB4Sh3EAXA-1; Tue, 1 Dec 2026 08:19:33 +0000
X-MC-Unique: qJgS--XjPB6aIB4Sh3EAXA-1
X-Mimecast-MFC-AGG-ID: qJgS--XjPB6aIB4Sh3EAXA_1796113173
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba856092dso40392415e9.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 00:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796113172; x=1796717972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
        b=pzMrxQWWSVqXUdqzQfboz8LDgIwz2HKW1d1626EZMMImYuNqHREiuoPwCwxtFxwMJb
         CPmO6XVLGXqamZKrsda23VGH74YRXgprWn+0ANXA4VmD6DDYRRnGGwh8S0qZkeWOZ9E/
         emeyCJrwUHv1SdZLhSTLj3GWHrw8znl9LRCmFSJdjhXPCiSkCykdhsEXmXSyns7ZJSLh
         nNGQQUA9TvMCrV15OnLCRtPZqppxZfcdJL8yHVRCrUpNR1psS6WqqEYrg6eRrT4Svifg
         kru2COvHJ4P2HNBCIYdTIc/8Y+eR519iGc1TGCZWUQPea0Q9GlGaYqK+Ql62+JRsduRA
         HQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113172; x=1796717972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTcjvRSDytQ0ENoQI7q3CLkcj9aQIlmnR2tQFUVuZgM=;
        b=FdyjkB2yO8CtZJPLjzqz0COpxSqIB/ePeaYjV/kKsw//Ve28+dhqFtJy8UazL8E1SO
         Xtk9QKLqPiYYcYcj91eaB+TLo0Sc1tRJoVZSa4ss0f/qcAQAfIdtpdas4/PMW12enrwi
         1dOLf4ziI+KxXtqhnUwqUATiGyHwB+RKebZeGjN836qP3uukAHOwJeC51Ozhtf2+Mq1K
         YcDnixuTK75YBiTnpPMgF7WVHpL51Dry41zN0SGeCkeC6PLG4G/Mvad58E5GrcsRZFgz
         69L0tGGiHMZjUkM7T517KgagJs/9/QpWJsyXk/s1oj/1D8qx3ojOBa225cW3KMs3rBIi
         rOSQ==
X-Forwarded-Encrypted: i=1; AL+hErFWygCSU/uT5V6u22zJnRjgcccqpslFJoUnD4TJSdw23/zzSL+31JZvzqeFXegfWh+DvPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aWbz1+f5efOPxIFCKqkwV66XvHjkNBXfm1pLQoKyc0wDdq1mw
	8HCMEW/ImLkQn5qpFtcaenKNwDpWbCRnyxMvNvSQLCjq1qBg46EoFBAhmL/aLb6ty7IetXpwrCE
	NNwcOeho2c6FmZYg+9+tYvWL550l09EX9eMzpW/AMYL7CU/2effV4XQ==
X-Gm-Gg: AZFdTZfv3h5fC6gb7okVHSVmoII5E7jWqS0W3nG2K4P0b49tULoZnTNlXLfm3FKdokQ
	E4/R5Dw2hrP1dLx3iBWBl5A8LkzyVEOXt+8dYbiwSc/7HIcmQVKwNk98SYya8XWjScSvODPcNCz
	OfK5Zi4UoiI0GyBEqrz7uNDn9VCMdMP1Z/rg43E6j/eiPS1PZ+sTW/n95kmNGESWKiM+cibgpE+
	Y7iV2dbVblDA9j6ufwUS8091YcNOnvFFdptP8adVYG+r3HlHqbiyuNa9n51uiWpvLUa/RJsGW99
	Tfqk6ZSQsFcbH2v1+wSSO99l/BIyYVVzedDHFTaZsPqdpnYXqfQceGVF5C8cUnGL94CBV6vx7Wg
	a1pqopHna+cKPBuHdmRnOg6IX1AHDuBUYraSoINeJ6iyXk9OvFW8LKbSz1btwJiNOTKlMGrSCth
	Ib0w1mlLsaG7YVHg==
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755878995e9.13.1796113172520;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr755878465e9.13.1796113172029;
        Tue, 01 Dec 2026 00:19:32 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1822827495e9.4.2026.12.01.00.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:19:31 -0800 (PST)
Date: Tue, 1 Dec 2026 09:19:25 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <aw6C274rBngi0Xy_@sgarzare-redhat>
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

Yeah. I'm happy I convinced you, I'm sure we'll do great :-)

Thanks!

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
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
> 
