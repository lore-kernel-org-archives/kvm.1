Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985926;
	b=C3XuC8//LVOiq7vVBQfec5BmFxHTWUiN8v4LYffDN83ryKcCi9Ivfu7k+7zujWimkwfF
	 3IuDeLTLMNYEwrlJ+LsbGbmO91Ux5dNPF4iliUR6s2wDO/EIRkIuKYMlNr6fospHHI2/Y
	 2pOmGbrt0RjKPNh2/6Cr0rWj5lyjZ5QXiI/YiutnVPzr/DpY6NwjYONi0IObqYCfUni9G
	 PEZSJGSramQmBMYIn8UNuJji055mzUQaue9xxMFbSnsqDNo3I+zYbKi76ewq/Ist006y/
	 LoHeNEzrHCLFy7IXaRDxnPy0fK7AdX5pXx2Ziqv9/UyjZtlVV8MHch5NyjH1pvpxvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985926;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
	b=pHg3eOGFshKwRKCN9q/JSEXoDtsqTAfOh9cT6CyBv1QWYNhxF2VF1NAUbwE/vwXOGZ6c
	 HoEw5OUNKUoWKMcR+zQHm9ABxFDUed2EtgJ/HDK6Mg8ng1WbOR9COQ0RhMDFf90KJ5Qxn
	 MPqLLpcEsXkinwz9qkwT96075LeslfMovvGZVH54qhAczaiY2A9uRffID6GCmrARIgGtU
	 s/5hhQ50IPU4/5v0rLvmoAFGdV0bN32dHUwDwD67RVKfvMuXMfKDCOVsFt/cXlq1ZSyxJ
	 lK1/cnWT8WuNNpxv7hHWIC0ai2zTUKANxceAgYcomhMR/kmsIJDsFL4+43RFflVZsiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Mk/tfu5W";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t6sn5PJz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BC3606A327
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BC3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mk/tfu5W;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t6sn5PJz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
	b=Mk/tfu5WxfkrrMKP744ioCxCiNnFNms/ZDtOwVUWUZysBGAtqo6EIbo4O7XwCWVsYvCXSX
	78fsbV+D+Dmc05dQtuyb1utW3IuPyJVhjUCg8pATatyYpgR/n1+kGEt0JpzpazkPhgYtdn
	qWn/Mnr5wQT6klcRPeRWADG7Y0sVYJY=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-354-ZY7K1oTtNl2Gn5k9arVGEw-1; Fri, 11 Dec 2026 10:45:22 +0000
X-MC-Unique: ZY7K1oTtNl2Gn5k9arVGEw-1
X-Mimecast-MFC-AGG-ID: ZY7K1oTtNl2Gn5k9arVGEw_1796985921
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so537788f8f.3
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796985921; x=1797590721; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
        b=t6sn5PJzCRtNc05i1LUpmLq4qTSOM+dxAk2BXWJoxtvjTw2OfIj7YmrR7mypytkMZs
         92dNloqAJ0/p6S8jR9OUTee8Zquz7RhEk/mE8XRCVbzY1L8xdI+GT06xHqcG6j5KOKJp
         NIwc7GKThlF7BWbcOVVirL+kLzdVdNVYPmKsKUP4uIxju90kbUcCLVvJQ5GX0awbGDG0
         hHQEpOkVPZA4XgXmUXSCuyNVP9LzlEMPJp2BWoJuMRs9bl8ctYlf9thpzXILgMIbz8be
         IWf+m8oHUj5wM1YDBQeQYYdRmON+9uyeGu4V27Yq+V2s2wMbWIPsGTsFn1DWIDk/d5SL
         q/Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985921; x=1797590721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jyVhzF3CJEWR/s1M9wUgeDjaCTbbSZXCW9lO9rkcJMM=;
        b=1xSEwxlRgfjA6gtDVzNUsI2FhRg5a2UVDInmJNX+721YkU8j3i4NLaabGmFRH6a3ri
         jYuwWGq4YVTVS21ngN0KNei7QAVgTIhHAzoZVCE+3Ehr/Kgjqk4xpQ4ADeaQg8UnWo2i
         Db6RD0zM6BVZ5uxpGFlRuPtTHfzb06q0FIfk77GV9wWic/L0ABnnKb3eVRfNpaytxqtG
         20wTibaiF4InNNaaiC3PASqyKSua4U9bCSrK5TiVBslTwBE6e7X4cORcCBIOn3y6G14L
         UTLi0NLCk8OQLZfRmwxtUwDzWPjmayPAodvBXWcDw9gQ8eTh1vg8Wc7f4Bq6i4MoOQ9w
         jmeQ==
X-Forwarded-Encrypted: i=1; AL+hErHBqbmwEbebboa/TggL6CFYFO2bP/EI8jB/4E1cOgnVQRkrEqY7/znG1+QItSGmtyu3du8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiji/Y0fiXY/bcjr8z/orMauQUhPSBlFVcV/Y+u6nVzyfRSmXR
	FaIPt32PHP9lp0gaU6Usjaf+WdOCI4iuTm4v0O2LJAw/aAvTZ/vRSwqkn1QYxxIrUnjqxqvwGfj
	EU/Z68OsnQ6yUIoABUYTtzMOAVK5qDo5/TIEGRodHMoR22Jjl9zGWnQ==
X-Gm-Gg: AZFdTZdPJHPHrNLM8eWm7QA00wZXm69LqowZcA4oG+tmg9x0ucKi6nPfrN2l+4L3yZH
	m3L50+LiOa7cmnwaQSr6+WqiGQrcIBAVR8XX6VV8maXaVUtCorZN5jwxMQ2lbZT0k9NcvGRlkig
	QJYUggdmL3nFdC80WLChfTo4cM8ZqqA96BqM+5R0EJnfxUg6ewR6HIi2msDkwSKXLGXJhZ4Fub3
	uN/Y7D5eAxDQPVQRhox3j7e9kU8wRdOtN3UkTSMNPy+vf/Sa2bLyYrBlpxjXfmlXVvNjb8f56Sg
	hbpDWiry3zLJVhiSiDeO6Fq5QZ/2Eh18qL8sj5ZOsPJ9KWRjMQWFsNe569ZqIKNrJqh84Z7aT2c
	72kzF4zK+AFZYKBByeaOicpkiIAM8Ycb9DPbX3Zp9y3QVGhjbzikzRw==
X-Received: by 2002:a5d:5082:0:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e33e3b41e4mr2860309f8f.29.1796985921053;
        Fri, 11 Dec 2026 02:45:21 -0800 (PST)
X-Received: by 2002:a5d:5082:0:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e33e3b41e4mr2860279f8f.29.1796985920610;
        Fri, 11 Dec 2026 02:45:20 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm4550116f8f.57.2026.12.11.02.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:45:20 -0800 (PST)
Date: Fri, 11 Dec 2026 11:45:12 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 1/5] vhost: report the IOTLB file as writable in poll
Message-ID: <axvTxr36JSN6EH_2@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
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
In-Reply-To: <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>

On Wed, Dec 09, 2026 at 11:35:49AM -0700, Jens Axboe wrote:
>vhost_chr_poll() only ever reports EPOLLIN, for a pending IOTLB message.
>Writing an IOTLB message doesn't wait for anything, yet poll never says
>the file is writable. A caller that waits for EPOLLOUT before writing
>waits forever.
>
>io_uring is one such caller. The file doesn't have FMODE_NOWAIT set and
>isn't O_NONBLOCK, hence a write is only attempted once poll reports the
>file as writable. That never happens, and the write never completes.
>
>Always report EPOLLOUT, a write can always be done.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/vhost.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>index 241a2e2a6e24..9f145a9dc7c4 100644
>--- a/drivers/vhost/vhost.c
>+++ b/drivers/vhost/vhost.c
>@@ -1790,7 +1790,8 @@ EXPORT_SYMBOL(vhost_chr_write_iter);
> __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
> 			    poll_table *wait)
> {
>-	__poll_t mask = 0;
>+	/* a write never waits for anything, it's always possible */

nit: the write takes dev->mutex and the vq mutexes, so "never waits for
anything" could be confusing. Maybe "a write doesn't depend on any event 
poll could report"?

Anyway, I'm not asking to resend just for this. LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
