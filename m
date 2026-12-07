Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679219;
	b=uV41ctZhvhGdxEc4jnEoLNhEhZWXxMrLmvPGCXWJh4A7kqF1HB/g3YiLb1P5DhwvsTWX
	 efgtVY/yTQItbvvXmOSHeiLPBZ0u0+Dj3tFH/q1qbhTtxCLtNgN06I4QkN2SjPV4w/N1Q
	 3QWZvpnu8w7NpYMOTnHp53QYWnT25alTbwiR7BUsEz4tzYjW77w0a53Qf0gbcCaeZ52r7
	 gZV6uiF2pwtCbFc8CRQ0R4x+zHw278bdgFwhZVyu3EH5kWMo6cG4NDHk7jvp/CQTFNhLp
	 1daQthlVN7Ulk0bY45XI/jhIx7u4INZXkoIrFbPz96YTkI0QdfJNf2zsx7p7y5WCnWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
	b=JlROhgGn1H3Mqr4fwGVzW9/eI1kOdhicLP6qdpBgkBQPWo4S0X6e5XHH+jK/CT1MUyEP
	 0q17jxND2GgNWuPJi/wmdynyzyzrZJwZ5+K+Mb5kBoZh6noTvzJ8GCGc/8j/eoZVQKsYF
	 ENVpkcx4aKreTtHgNFU/IqYfyG/NP+26aSnhTUGdwwEqQueEFeWxFWvfoSIfV4lxnU8ja
	 57plAxO5ZpWkYTI24zOHKBtR6PB+JMCsuMMI9ApKIK98Kc71xQ6/w5juprgl9kC1CMcF4
	 nl4fNbGGuIB1nbRgCnQU5wZGmdVC4EyPflq3fD2CntFVblASLYHxGik//k4HumeBtAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eJ7+vvrO;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA967606A31C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 21:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA967606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eJ7+vvrO
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5cd9b3131so58427c88.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 13:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679218; x=1797284018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
        b=eJ7+vvrOUahS4Z+Ix54xlkcs+x9hqhWC5yAlQawN6lX/aU8VQiwGTWAETdLK3uO2aR
         yXcDsELnfXXtXx4WP/G/RqkLRfi1OxFTAtEwD3XlfzeIGaDlu4LJiCMNYU0krC494aMX
         Bi7hm+N8D3oqBdUcspYE/onbEVfFGcY0oiug5CG0m/HV4HVFbnB3Qfxpsn0BlKMxWj+z
         O7YKMagk68SxeOWm09dbhOBqs6xQAxPa2mnTBClMtgunHX2TXllrG5lWVtrcJTlXCNhC
         vCYcZG6k2+vy/4lFHPJ9N5KjfjH+C7hKnrf+A/MKgEiApn1jphdIAS3zHfnRkhI2krnn
         7w5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679218; x=1797284018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbpARixP/gYH1L8+5Fxz2VXNa55QYGJgdDU9YNMhNeQ=;
        b=npxpeTAfIF4uB8P0mZLzVyBZnbF06WV9yeKhijEOkOS1WhCFqQ1OjnM8FSv7arGORR
         SVlU73Hjb5PVc6aCzhX+s0lEfWeGdIn2DuvHvf6dAdoFx5M0lur8KLr3WQSyQzGJYttk
         fQKOxPLOIGD7UJNNgzci2YD0uD04lidDVTu0QKzD0FsJcxKnXkG1QQXVIBrwl0674BkN
         gZ6w/5WhFOWzNZDEH/FfTWJ7OGdvdmk63fnCtA2rKPUZX2YPaFWUUK/9cnlUpqF+BNgP
         qi2sBKYyJCSrcahrI01HpnUCxdwFcsBU7RLG+uQV1LOKm96yO7lE9rkRmsJDdMHyDx35
         idAQ==
X-Forwarded-Encrypted: i=1; AL+hErFz2BvRqG7+9pK5UdWCLCEBCsdLwCgk+M9V6IcUX4b4IfJ8/BNakwhJMnlT6NrsF1MFq5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hx9uqlbDSO7oI0ReYhM9uB0ahylG1kbv7wMZJaxz4YGoY4RCd
	tB99rXeRLiqfqGYM3JX1IEJUJawQXPCSafVu1iVLIgHoRg3tIrUXb3nVfCwr3tRHnXw=
X-Gm-Gg: AZFdTZd4W+C3qpTll+mioQXfA1UhaSXO2YByxnytwpZGO2ljNk4ozGVat1L1TVnzLj3
	2Kgp6YfMlQXYBy3zw5vYWWcO+JhmTHmhDrxvY0BYuPdsI2F+GHA+Ca8TC+1PX7riFWOmJqqt4QT
	p0toYT/f7S2XECgmNWgGJq3/ddjfAw7cXTrVKugbfv5ZquG7B8OOniwZZSFneEKMkK6m5IhPgyU
	4TrciqWCuAzvOeGInpLNOgspCR3DiAVAtuwj1Py84ocqCV0ZTLgIvu5ZZCL8VbBgtXL+G/kYL0/
	ZN8MYb3KalRzhAGoWrSpRqM2ovR1iZX/E63VMBZwBJAlTQbIV+CZXM/eHQ3q3kq2rjXrMoG8YD9
	DuM9LgY2Wwbdw86GIefKUS6gfcDEsjsi6HhJ2RwH0bIJ/M3P8ik00TC5HFO7myaJS658273sBs2
	WVG9KXIlX+JJgF0qqFbrjIEG3Yr7SAoY9Z+LA4xYB7imm+o1mh+EWwJ2dHbFbkM+fFP0pxAaV02
	h+RfTNvcjoJTp/KY7w8JdXitoq3fvzN9VexVrSUPrbbjsTu7hFwCsO4Ij7TCI8TIrCoNcaDhYPP
	u2a5Do+PhgmckIg/Iaz+dHZd24ZApvNESJIepBm6P9OkHt63Tyu+da1WYB0dcRxzRECiU3p8OXP
	uLqy+uungHw9aVrdNFU5RajAm8yKmv/w0uC0R1qlUbBC5FSv4
X-Received: by 2002:a05:701a:cc82:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b5f373d2cdmr723832c88.3.1796679218099;
        Mon, 07 Dec 2026 13:33:38 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:36 -0700
Subject: [PATCH 1/3] vhost-net: honor IOCB_NOWAIT for IOTLB message reads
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
Message-Id: <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
In-Reply-To: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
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

Treat IOCB_NOWAIT like O_NONBLOCK when reading IOTLB messages, and set
FMODE_NOWAIT on the device file so io_uring can attempt reads inline.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..4662cf89d119 100644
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

-- 
2.55.0

