Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666595;
	b=susQzW44ZCKDgec28tfvJO/9SPvwfqRtJiWAmxGmxXiFHbAXVoWpUi9kx5ZWKSKwgoy6
	 jAXNbgk37Qn1LtIZcdpC7OHtHhy46p23iAWvxzGAPHajv1p5d4LN9aOwP7Lg7hxeGUSev
	 gVykT9kVzpJQEuL1vZrdAIEYnuJl7XcYi+I35fgVVxSwOrbrk9L+VcbJrOoPnMOilQm5U
	 rh5D7Hyk8zZhGhbMnazy8bfNcWAu+NtepD32NZXT/4YmqemkggrFJk9wj/WVNgsu697GD
	 pVGVuRfjwIeewJIMBYUftPnTcS94/Z1u0fEme/qnWbm7ITZni8VAOP65TGHRP132hsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666595;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=11xYramNc//QbX0P+WbY1H2/lc8V2eiotv/9kyyZ0l5Lv9uzysI+5gjI3AwNsi83pkbf
	 tV7MTItCLkOeoLUXqtgYPgxXkImJhcqol46lISJYUCl//HMGpPAc32FjV9OcVgUByXmUd
	 TQoyZ9xUGwz/44/kmO2Y43GwHti4wo2T385ZaJW49rbYUk+bBd1ptNGK79nXAhbKMa2Gu
	 x/lpXAekYzdo5RslgE7uZR5Z8RZTkCVLkKsqCXmVsiyrjFVU/ijd4bbvAxSl3jgwyDjNB
	 +OhxSOvthXE+tkqrwG2leXCAk8cP+VBDuXBbrFY6qHBNBfn8rSk7bgZAnnYem49yPuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SYRwE6Cp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DHFrslc1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C352B606A685
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 21:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C352B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SYRwE6Cp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DHFrslc1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798666593;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
	b=SYRwE6CplluHp6XzsuA6UJhwc42Z6nsGswImjQ0CuWwikkQ4tKTnNnYpsBN5iBM6wKHY1p
	CGv4/Ccux0sGIePTRa6TMJEcNWdlAvnaA2fThWNe1Pj0Uwk1jnGi4cIgrqTOMVi3y6vNdM
	FyJef5ZMl/PvZwPG4fPIzyh15JNE6QU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-626-EbPl4dLWMXSdlXAdPxDOpw-1; Wed, 30 Dec 2026 21:36:31 +0000
X-MC-Unique: EbPl4dLWMXSdlXAdPxDOpw-1
X-Mimecast-MFC-AGG-ID: EbPl4dLWMXSdlXAdPxDOpw_1798666590
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bde266c90aso42205385e9.2
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 13:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798666590; x=1799271390; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=DHFrslc1wEWxjRGHSf+tMAN/6vh0LF6JVxzlchE7qimHcDbaH/k9oRsM2BdPOI8HaP
         MR+L8PMjMaGCM8Vc9UsMzEMMzLGBJu1Rcdocm976xg98P3NFvl7ah7MSXeXS/XrbVe0H
         nfbV3DSNki+15J91XASB4AHJng1P8XMHC5ZOM6+cGIIEXjQEvSxpd766p07YbNf7UjIQ
         U6t3ffAYZqGFQzvMaTadLC4P0LztRw+fX2tkBPn5RPI15MqQnhFRpkT2tO7xgp7a+lZT
         ZyNLuHgS9NzkjmJqie/vL+1rVqXgJ9NS2S3dEi/Wa2k2d7nCXXJHI3BqXX5zUWm4b7HV
         yiAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666590; x=1799271390;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6L5Q0fKI4z5pjcXc51NNJOclcwpMVi500DxCiUw0pb0=;
        b=Ah4hT8Himk0WZrOAz/XUVAiVXozwPq2UxVGuNXKQaQVJIkNymuNppKgl39CMOrVJDY
         df7Nh2RzOgh6PmhrxxyZnMCH0LtU7ACXG/S2Ja1wzrX9MRvlWP5qjZbygWNBlm8Z/1Qc
         9uSfN/Ia3fbIGUnIKz6zFma3EHRnlco7MAlBWDnsQGXYnWdzZmI11+/LKby8kWO0FhrT
         BokvR9IBgfNlAU4W2YSAez1FrWHRLy0KGzm0bcBKmUqLxSNduY7r2BlsvPQl8VcDDvbI
         Q24LgkRclYhCw0J8J5FXyk7LQkno0njOo+etXn5Mw9PNnbn1VxRf3Fyg6j1lqI7nm5U8
         1K7g==
X-Gm-Message-State: AB4q+uG1f2xZM1kRYNLvXvtc82V8xBOFvXYLpA09FvuL43bru+6LusmN
	+KhvEzk/PtavgSHmvFjenEEjHl2++nPCX7QNpD6Qv8kpPXKC/cxo6+xC4ecIuEsrhgn/H0VKF6m
	xyctsp3sLFnbfD/J7mjR8SRYHF7C+CRddrbjPpQ7VjKMrjB983MMEJw==
X-Gm-Gg: AZFdTZdyFrVfOm6ELUc+aJQdBMBVT3nYYOHJWDLalvrSQt2eX0sobJsQVP8kTMsv2es
	I0cU/qH11m0uYNARfhz1fa/5aLF/lvtUR/QSHokj9E73qGooa4Mn2SgQGJsZv22sYWlT9W5GW8Y
	e+iqMYJVjZRWe93gVH5c+pojlS6Htnaea6zFUSM2auWQGFEFXbxE/osT7ooauDAdxHHOT1PQ5dg
	ra3iIhuMDb0pGo4qEuJ8XI5dFpKfwX67b2secnLv3o6w5gAxYFJ4DS5tUb6guALlMxQpS7wwWO5
	P4u+611G6bOyy3UjM8vO0TjUlQVOLCADST9hT2mrjHAtpykzK1+yp6VVU8olZ29FRamh5BLNGkm
	kVv7aOuuM52iyo0+zXEWWmWSmb2tZptmggmaXoP73RAIQ9YQkNKlR
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429525e9.6.1798666589463;
        Wed, 30 Dec 2026 13:36:29 -0800 (PST)
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr429429385e9.6.1798666588933;
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm957541075e9.13.2026.12.30.13.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:36:28 -0800 (PST)
Date: Wed, 30 Dec 2026 16:36:22 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230163419-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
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
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks for pointing this out, Linus.  Ugh. Somehow I dropped part of
that commit.  Question is what to do. I feel it's trivial enough to just
fix it up and re-apply, so this is what I did.

Pull v2 sent.


-- 
MST
