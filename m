Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841359;
	b=a1BgqK6s1v46BGRJB5NU0BcH9ws+su/jxbAXGYCJYGwQosKhSKQ+tykhZp+6I9qVkBwl
	 XJtbRg0KAmX01rmIeM3J+a3k3O5YttPlpjW9+THwnShVqTFu3ZNKOUaFfG3RZ7wqkIx+3
	 74n8Kmpik6tpLTG3FH9O77uiq1bm/Y2DQIcGxR0xNjf93x11AaYMveYxlMkQrtaDKfelb
	 LAVtoM4KaFXQpn9BlFYD4M8f78rXfGhTYwMO1VNOEuO4NQhOJckWHKPUNn86U91I0wi4k
	 dsox32ricV/UQpfRHwI+lG6q5+un4FzBVGrhnX+rbAFEqRI/qYMpLYyJaQs/CsmwKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
	b=YPkqJiz9Lzt33OZ0OO8taCpwjFFhsfJuJTCtBjpTIuTq95+b1nE6/ocLcINPh9SgH6sK
	 eXNkryWRJVfygZOd4RUfVEJu/2WQ3IEGvTnTM3MIjYY+Q9qcoRj9N+zENWlh6QHEeyyIZ
	 WVA/SCRFjglAiLgBWjvZYOR/Aj1jUGzDc59YO8m0s30KHWafyb7MNRfJa0kZRltEeHxS2
	 5xNWaPkuC2dNms38fiEi/gAVDG+T3IqnhxbAe1j7r6OEuApBnsqKtKFBNMPhAJlhb0b59
	 M7P+8A0kooG4DNCmFOBIv5PSNFhe8Y6YIYoUDOWas2acG9xgakHVi3muXynOCmYrzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HUTyUHn5;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F07606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 18:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F07606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HUTyUHn5
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4a77761ff8aso821355fac.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 10:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841358; x=1797446158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
        b=HUTyUHn5yQfRh9LYqOpWpFEbO+sC7cFacPcD9NyoBK+uVF41fVBQ6mS/Z+2VCg3xle
         0DkrY0JHh7beC3t1ygM05dK8mYfhcAVcVDfZoacY4u3Sk6mgH33UPpWAgka9yB6isLPw
         M8onzeCDyRgxalcFMt/yCtzwhwcqrVC98fQmlK2RLfhiEF0SYoaFUP03vqFU7Vv+Eb+r
         CJr/scYWNetL9WVkycPvBarT6CePzPrFQjF+03PN/VFkw0ENK5szGcSRLUEAlTUIKUVX
         Ddbvd8fz2ba6ZF067T8mwyXDYmj3leCClAm7FNdJnlB2un/zIvKvQoD6DwqoW5BCtNWH
         PNmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841358; x=1797446158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Fd0qNS+pQFsdMyCS5PTI8fKEjhN70nTL6iM3gD25GA=;
        b=vfQsK5drLfvEkpg9kDo8RpfjDOf4heONsjtOl/mTqaS8nT9W2FclklkHuNUNtgTfm9
         7QwZj1rkf9mw0CJcJNGXw7n13WHMAtLUayNADlWi7CSlpjtfDnlFVNtNb3lNLY3iomos
         24OH8hqjlV7t5+kfkS4NmNNND2apFlPR5O8GnEQIMkQ5nCsOifj7DPTyrUQE6PZOutDp
         06+LOsAobyezA6EbdTdNha87kV6kLNc6FrcHTcbo/UjX1PqUgzvS2xJHlzPaXLIinwHt
         dvDCoTGuRUistc8L0WJNoxb05gxm223dsA8R+8Pz0oE9gm28nJUjbU8Bcsp8lZehnoVs
         dw+A==
X-Forwarded-Encrypted: i=1; AL+hErFpyHGGRpV2MvDgG/K3Vvv6+1tkBYpkULZgoUJtasB/W9vHjKWD8QSpOW1IZsOtMu1VNUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1BntBpoWDd7YuOz5PHGxJaLrHdR141fAcD9ZomeKTwUs/KT2I
	3vciY+/e115ZAeA588y4rCn/DKh+ulUZkhbowuppiG8ESEh0EA3h/g3WBkksxBms6Fc=
X-Gm-Gg: AZFdTZeY0lHnzOoQlCfSKjjwfM/Tu5jUjPi44ArLmLl7Ju7izoXRdElhc8aNeLx1gKb
	Jqe6TMb/bASG5hryJLL+slG/7Qqy6tDEgc6UWmnGjXlEDci28p+/eKMwKoTXzAevnsoXPgPy83b
	hI5D5ME0zVt9Na9m/ANuk7JZXK/V9yGjdG8aqdsGTKALNqxie54CJ5OGD8cD2st1VQRGImYl15H
	p4wEizpDBOWJNreq+hZeoYDx12f8jWtHBAeN08hwUze2w0F9c9o6SPjnPJDqH6rAAdTXmZn/hSt
	ON3wGdKMMLEal5e4j+JISpYjHKQKcUMMtmHhwCKDuUo+849Mr0awpCGBTqcwz0YoNwze4KLBuG0
	1XCptzk2qs/kwZlx5pOo3WqXZm3FwfsxcYx3iR2p6Vn199vBvDnExwAkzbZSmfhKCRc8taPz4zL
	wNr3OYnjB+gMj9PIYQBgGXeQ/ho+RtlmOwQAUxyj8rnTDJqNWqYXsNnUELm/kOAoG7EEKuBCu66
	E2eNR12ikMaYdaRccNUcd/AWJs7+o4gG1hwgemQ/NYnxMe8QYIVColPs6QWUrAiFTZcr25QKIZc
	vQwDjzw6aG7Yanpmmqb7HuSNX5oFVxU38aztRX5zTjHutwCtSQKMsI5VyEcMsZ6hRBKUp74MXN8
	SDiC3+vo4OXkX6lAZS1KMn478AsZfpIkmT8X4nit8YNzbjtc=
X-Received: by 2002:a05:6808:14ca:b0:573:b33c:1e6a with SMTP id 5614622812f47-57f93e39b58mr2948444b6e.12.1796841358026;
        Wed, 09 Dec 2026 10:35:58 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:51 -0700
Subject: [PATCH v2 3/5] vhost-net: honor IOCB_NOWAIT for IOTLB messages
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and
don't wait for the device and vq locks when writing one. Set
FMODE_NOWAIT on the device file so io_uring can attempt both inline.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 8612f050185d..93b5fa34dd48 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1398,6 +1398,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 			vqs[VHOST_NET_VQ_RX]);
 
 	f->private_data = n;
+	f->f_mode |= FMODE_NOWAIT;
 	page_frag_cache_init(&n->pf_cache);
 
 	return 0;
@@ -1852,7 +1853,8 @@ static ssize_t vhost_net_chr_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	struct file *file = iocb->ki_filp;
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }
@@ -1864,7 +1866,7 @@ static ssize_t vhost_net_chr_write_iter(struct kiocb *iocb,
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
 
-	return vhost_chr_write_iter(dev, from, false);
+	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
 }
 
 static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0

