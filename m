Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986487;
	b=xZcKdz1uhKyvGqpWR8LUxTErXZ+saFxuireGJEbP6WcCLZoAHvkvo1m541T5pprvYZCB
	 m7egyYbMNHo71ryK83FlARrXkxraN5ma3CSY8JpZjIXGescO45P2mVOtT1d3dOYkw3v+m
	 hPXoGG8t3lFzLWUkBYya1iT/crFYNHqOhQptJjl4G4iGmSKOHLVBNnTIRThH+IvyqR1W+
	 DEqgsDi9OGq4jYSph/4jaecSYd7w0DmIQ1LAph4qtbe1KOrJI0LYwkHcBTPU17WHUeEG2
	 pEHVuIqWqdxAn3uMRuXH2SKn3CnsEdpjT3PSTkh4AmETVwCJT9VYkPnEcajnlBjQrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986487;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
	b=5fKT1nsZ+OLm2WuzJ+BTQLjlQW4FXakpuMS2eLOF4P359Mb7rcvraQumVvFEib5EpO75
	 NaYLnNdxfCu1JkO4Kb8I+lrlRUaFCZ1kb0fudrbjAN9DSdeR0g6erN17OxxNvPZgWKYGp
	 YPrKqAgco1+P06RXWiyTDTL6FJ3K1c1ol3ydUVD3Wb3se8KG6Jsd9VfSW/o9xO37txmwK
	 kGu6J6TV/7zSWaVbs4r+g+tQnP82I4BhWwqZGoAoDd+qgadNdE5AFJvMhZvJO0cFgGaZw
	 m+jy+J1Pc1sJhlsGl12fMa7sWpG8No3dQR1J2yXj2LDp8RGOaL1fAILDD0Z7mf0T7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BASzQn3l;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I0hTJhlX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF5C606A327
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF5C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BASzQn3l;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I0hTJhlX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986486;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
	b=BASzQn3lgi3cMbR9e8RTbh2WqJCaCccoXBvTWgDLokEfyhkmMKf1ekvTwbzhsEPIigi/5p
	sZRh3i06hOdquHlrxZXIdqaUSxIm2EYRLhXqGLJoTPin9g7/UOGX7xQejN7NoB6l+oRK8L
	WwjZrmP2hVKMEYefFkswpNwKqm6hdmw=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-450-UlBYkD9jOXegWhwo0MPtjg-1; Fri, 11 Dec 2026 10:54:42 +0000
X-MC-Unique: UlBYkD9jOXegWhwo0MPtjg-1
X-Mimecast-MFC-AGG-ID: UlBYkD9jOXegWhwo0MPtjg_1796986481
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so5011975e9.2
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986481; x=1797591281; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
        b=I0hTJhlXkOEX8xjQF9zso9Sgrkd585iSlY2i0CBgzVuok/dMuQ3n6zrJYj2rLl19nt
         ZzR1MTT6xxZbwKhDB/I69YkiyqlKafWki4m+5UZoA8qZTnqlozW2+XJu6fduzq5Dnpe1
         OA7AKwr1wWkhYRI+I9EWcVAAH3dNgs0f07J9Je4b1EmM03TXwLZTT5OWGa5TIOWlNPml
         QdrMrcrNwATaInOzn7mllKFqZInmCRW7u+Y7IZgV3cBk1tjoYhVrJGPYliKOBgYyZI6M
         13hfqOdWzv5mB31d1zoMRbGYpwjQtNdR05gTKatjbFfP4ae4ysGxXWCxTyUUSyX65yBv
         v+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986481; x=1797591281;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7VSRKh+XwPpElZEBX25Ht64jTxxZnshagfqlh6wihJY=;
        b=lQHghSD262lOu85ckFe4zarJzxvsIs/GoKqijUKAbxp1iuVq2LJ+gZU8TDpL2SUXn1
         MqOJONu9Iz2WzuQ5ACH9yEm2PlImeVVuX9t++PeaZHJlXq18EjDCMxtSHhZznd58CnSQ
         Wp6FOrf/6mgOT81JRJFVyyXJyyfczwTaYsYk/q4bmUXuo5YzIsJnnWNM/qQExpUh8w5S
         yB2bhM084oGukeuCmwI+0m6gApoFvBoTkvVoXUFc0kvK5r0L5/C79s2c5FD2J/4Zfm/x
         hAC6pwvjg2b0fzAYTXMQKsisvH6DYtoVCwQB4xPBsS5ziGvTQXwRO1+SPzjjJ7pi1BJZ
         scbg==
X-Forwarded-Encrypted: i=1; AL+hErH3S3JqPkcuKZbiaDocRM/xqsnLxe+sS74gX8bu7l5IG3YFWcC5kcKoDKnz7OU+6LRoAFU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ro9YGPhmVv6J9rgwalu4xpmZNu+Jn98ydObQlqXMAlLLf0hZE
	Mey5zWX0Z2N+0n85tPf4P4mqa244ynQb9wmsYOUNN319hRN/D2SrMSHljDZvjRWEgl+sPn/dpAX
	NlAUcLHzRGpJg6K57kejEUZTBxlKQrCtjZ9Sowuo0SLp2P7P3nZOYmg==
X-Gm-Gg: AZFdTZdi44csbvg5AIGJ1IaEUZDindAKOW8692U7Oqa4ErJ4OL87IzjOcmnKQeGw+W9
	ePiqr7qUBAf3F8qUqgtvdxTA2ofk66sHsIbhmtxRpw5L20gqIVlrrv+BVMVRCEuaDloLGa339jD
	Z8dgzRvQJvQJN/u+bTIWO16y372PbPezt42kFtGRZndeSJPc+y7AQ+twYo02KpfGZ4GJGmPL1oh
	cXlr+//LxC5E89sHT1HEPaesxBBGCDyJyyhsF+Oj6AAmdr+hS9DfBnmHiZw4LPE83CbDfqrBl5b
	6cDC0Kw6qDLWt/PTJNA6apRhXds+xbxcrgu91jgOlZUgodq0no55O+grwJCnD3QiNa73GMCf0RQ
	7wcoRuEMX4Ck1DPWxWG0aTIjWHXtRa1CAce93ht8GSAegGvN+864glA==
X-Received: by 2002:a05:600c:3b12:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc29f6044dmr29520685e9.15.1796986481436;
        Fri, 11 Dec 2026 02:54:41 -0800 (PST)
X-Received: by 2002:a05:600c:3b12:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc29f6044dmr29520295e9.15.1796986480967;
        Fri, 11 Dec 2026 02:54:40 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70df31sm57634515e9.2.2026.12.11.02.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:39 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:37 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 4/5] vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
Message-ID: <axvWZFlDD4k8dS63@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>

On Wed, Dec 09, 2026 at 11:35:52AM -0700, Jens Axboe wrote:
>Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
>don't wait for the device and vq locks when writing one. Set
>FMODE_NOWAIT on the device file so io_uring can attempt both inline.
>
>Cc: Stefan Hajnoczi <stefanha@redhat.com>
>Cc: Stefano Garzarella <sgarzare@redhat.com>
>Cc: Bobby Eshleman <bobbyeshleman@meta.com>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/vsock.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

