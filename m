Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986499;
	b=2Ewgd12It/LBku4ySLGVAyfxI73/AXSqe+hscsvsvLm1pyW/K5q+/kfqS88uGL57Yjge
	 KKy95suSmBY1WC9PnztZkL/dV+G54ujkf09mtvoJ8C/VAogbSY4BFgO0gm0yIVsryIj0B
	 Qat2hVKr7MNFzzJi3YPP8KdCvlfwJRwDMTJKi7uKWtaz8YTIrXhAZzr3Z3cu6xOg83MkB
	 UyBvV2MROK2UnibWgcQdzbRK2SewqUwnqxMpBzcWFeOX7beCSrPoBvgo4dSkNj+BN+zSa
	 PQjvXNY9Um5wa2WRAAvURLoLzZoPRAknIKbBZui+1wQsQ0IAOwWQNZwPFhQ7AF4u7fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986499;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
	b=TeT3SqUdKdhvQ/Qh1N1Miu3HnwC/Do0PRI1HZu/GZJ9IBNoyT31DiIzT531sUyCT8GyE
	 oJAS7VBx7B6Ho1QkMnRQaU+p47aFEhebBQMwkKTE5ZN62asdJk9TmfFH2oSLC2SYGjrNV
	 JmWH1x+bKGeGRgq/2ze4dhC3QhyyT7cUP+soFid9eNN4H4bGtl7bP68vBXYEPI2SJayFi
	 qE8rrLOPKZv5DaYaBhezkzeJs7GDvTtiA8pfRMBQvMs7NgQrL/1L6+41kECyfnJPDzO6A
	 j2ecqWNwkNC7L/f0aSOD+ydX4q90ypz3EnGMpDe0G7VxgdDhSQFbs/5ytMKMFNLGmpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CrakaoA0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NMTv3dWF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A3D606A329
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A3D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CrakaoA0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NMTv3dWF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986499;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
	b=CrakaoA0PBpu4wYJ8qjFzEnY3RDkqcE00R6v/pEquZ0xp0SLr2IyRlk6kXXnshY6Up5vCF
	BR69WT83ACOkfHnhxzZo5fa6mSYuQsTaLDZnQbNVzKpwWUlK5d0qGUWBUD+t2goXwlFPAb
	48AdlFM/IXgalD8WJrrMKOM2p5M18Kc=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-303-0zuCNjMNOc-7Cw0vwE6z3Q-1; Fri, 11 Dec 2026 10:54:56 +0000
X-MC-Unique: 0zuCNjMNOc-7Cw0vwE6z3Q-1
X-Mimecast-MFC-AGG-ID: 0zuCNjMNOc-7Cw0vwE6z3Q_1796986496
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so7761225e9.3
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986495; x=1797591295; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
        b=NMTv3dWFvMnfEpd1b9sZELNKOcKazQV115BFxoKxQNUQ5dHknDDdWjY9NSIz53SY7S
         mMXMfINSDn55BdBiK/3aHIRmcaTPzAHozy6F4bhrbS1YvBmwN/7jCKoV6eoG6SF60RqY
         FpIMgyt5+zOtKc/Ai5dS2aJzLDbyTpOLCMW6hCWc1hMQLngq9KDAUONnszqUD56zkaDs
         fUkrAzF9JedHOQVdb/FQ1TfwGKI3G3kux/CoGcfz1VO7zRpBXK0OP3EWH/N3S6b44nQw
         k1W8kC0sKzdxznh2TmYxumJn3u2dIS6g55yg9HDk8Q+EmbD/ZjgPgnGwivKbbcz28uiE
         2MjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986495; x=1797591295;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fo5dPH5acgxwcfoQmLE24RJ3jV0VYcnjMp9r33Xw23M=;
        b=W4l2bxum5Uq9+ILJLIiUz769wG4BXpWSZen+DhgMLbyP550FvWBvoFxAoX0d5wIQej
         L4PN7pJ/Cj255szfxlUBaIjbF85a8wmEryVvl2DDlqS0vNvfR+GiUZ1ZpCmoj9w1WVHU
         WfwNC6o/qnHZ5QLisOc/tcMBORXtmkxV97TV6/5KfNR4wHd+RdBjJJKJmZ0A8Aj/E+00
         dFDjKh33oIcinixw1CgE4sDncPGCl+z44zhUxvqeufSrMleS/QHbe2vFlFIlfscn5QTd
         YMi8ss5rQsvvnJVUXlPvtpWgvDqqd3aqBAG0n8mZQYbLjayrBIdVqg0HgwsPmAakE1Th
         stHA==
X-Forwarded-Encrypted: i=1; AL+hErE8IUfa2PrGFput15kxb9HWUO+jhw19/AmnvzFXSTF+jZWgnodHpPO/1tRMgt7KA7j41Q0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DsxUY1cYf5SNSw75ABSQH8Q0Ec93wgRaGJawmERSi9pukCoAi
	bu7wrlIosB68qhALXLq+rygGYI0fERVdAIlYx0tKsntzm52gfhONzn96mTGxvNsPQ4glXQvm6Sr
	WVu0aQUJQwaKqK2uYh7xum17DTTdIjXDJrvtTLb051Ma8sLYWDjf39g==
X-Gm-Gg: AZFdTZeIKTpWV2wFIWKkGPpebUK1kNW18JWMY2tUlJOtNs9TSkeTTnRa6N01phfieCo
	HLF4sU+iyGtGEGcjXmADppBMRDaSZIWqF4KimPJO4FseW5t+FZXTkKHWJSaseYYsXMrA/8snaKj
	xXsPXVGajLBpi0cvm5WOcVWiUH3pJJd9y6hWc5MVhJnYt188Mz66ebGqjVk2aENQG/LfY1JMqWm
	ZusCLSeKAxHuisT9S0PCVyxS/lwchJfHjldkkfNz+woeoc/9xtvWhDphOWbZi3/8YYIFindjoct
	c6M57tWCCkfgc3QmX2vdlCttwLIah/dN3jbquiP4dzuhkrLTMrfwzmhAqGxh+xW/pvlXCLel/Nz
	xP5J2GFeAVEqy5Kh5NkECvkBOKJl8dC13Nb8L8VWa0k4EcXEiW4+5tg==
X-Received: by 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr44494995e9.0.1796986495442;
        Fri, 11 Dec 2026 02:54:55 -0800 (PST)
X-Received: by 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bc277eef4amr44494465e9.0.1796986494964;
        Fri, 11 Dec 2026 02:54:54 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm30745595e9.10.2026.12.11.02.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:53 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:51 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 3/5] vhost-net: honor IOCB_NOWAIT for IOTLB messages
Message-ID: <axvWckSMAeKF4kzO@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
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
In-Reply-To: <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>

On Wed, Dec 09, 2026 at 11:35:51AM -0700, Jens Axboe wrote:
>Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
>don't wait for the device and vq locks when writing one. Set
>FMODE_NOWAIT on the device file so io_uring can attempt both inline.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/net.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

