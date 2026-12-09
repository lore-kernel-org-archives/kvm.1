Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841362;
	b=qoyO5yM1qZy0piSa5OY7k/Ob3B2W64SL8wzzo72d/PmHU4VjFaVtO2jlusZ/q5QI97eZ
	 EddhUrEexPDlvHv4IRZgSDQ3z1rN2CeTtl6far+1BtJl1p3MVJP7UQyES7dvg3WPGnuzJ
	 x0Zvb4Jda4j3ewbaffL58mefpX/DbK7yTCSYUC1pNeOd8q5wHhxhX5YP93O5+exexS2P2
	 E+qMtbK5iLzV88er7dnFzoUzFllVLhcVNQYK/4xL/x0XVBnITzyIf/AV+j6jO59YGmuDR
	 4NU4mNmij8BQTGijgl0yth3UtiXF5RUeWsg4RaAw3LGO0z74rlv5srSECNKzVLtHR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
	b=JUba9VohxRyfYtG5m7nmNEuHAyAIxBvE5PSMCxy2DytGtdb2LgKux0ojF2m8Lhc9fkCQ
	 C8/GD2Up+JJJwcRKUEHNe5VMqoS3jXcAy0dj7lmg0E1IPcu9pSJHFJSfAzTaZgpqQM8HT
	 UXWnkGAOkSfLorrjVSwRKw+f8LWvrL7UA8hDd2VmFKMOvuz1QDlRM/eUfF4l79WJysHra
	 8Flb4zubzTI9UTbYpMgSUkhprmN5pKjHDN9klYRq1oEqKhuWLkjUSphrjBFnyK55OzANk
	 cfCZ1VYL16xBnRKXuMQQiQKDD15f6t9v5wHozJS/GxXtR5ny+iG3R5tyM2vTL5K9PYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RYULem8C;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499A0606A329
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 18:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499A0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RYULem8C
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ad2c6491fso94259eaf.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 10:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841361; x=1797446161; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
        b=RYULem8CDqydEVsr19FgEGe8vJn/VL2Frv+cWAJNnNrj2GqP/9ckCmQB22zDjB2Lqh
         dhY8M6rS9W+7IGh7uvtj/+jOFfHSxkvA8nRWuuvoWnZ7XDVx6raOfbwmNZGNadaGPm89
         m96LMggbZgs/ijYXq/tJFttQy5Gys4tI+vOXXE6gjhKSfQGmGTh2naLQknUSlfk7s4IV
         plHvQKG9jHNiHXfQm3etvMPmb2EIf81+girNhchLjNtaVpYf3Lubgpi9gdnDNBiJ1c9W
         zWzb6BxheHspmmmDV1lbCHytkA9nXJzafaeBfErYFqFq/YRBy7uVsh9zwZREixghnWce
         mmhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841361; x=1797446161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAcj0g2i7tW/L3jkBSjheQQ0fAscQzVO20EmqgRlfJ4=;
        b=P0CoIyBN9BjwfudnEdGPVBquxUA3xJ+rQIbenKYC3Lnai6TW9aS7o0D4dqqKvhpQtT
         nE1YSW3052NMQvGvyOzHgx5pJhjeRaevuusoO5e9RqTRIfnIjjEBd5yzpeCoVX+j1fLy
         0rMqhFoFlB7f0n3l1JoHY9AmF6EZTLEy0vkGzhETnOYSxNCfTLYLvZmvqtDUAgb9XHuc
         dR6588tLTHPU5DOukLIFORIg0zRy8zFRJpMfRsCigXR6SlaZ2Azcf8sJmx3RsaMdivbT
         HhdrC9CMedq48y7vG/KMOEAVLT3haPBuWUlMLBnbETLZXihJTmiROaTUnLHSuJc+FcBY
         fDLQ==
X-Forwarded-Encrypted: i=1; AL+hErFkgK3CV+1E9FxaN+jAig0K9AZYgMRM9zTj0By/lcq7teINP6g9JRLAjGL6CKUf5/LC6ug=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N8HbolSGt57+akVt3q+RTpn7qw+0SVn1Yz1pdLNRKg0zwIQ22
	78qj0Gw8OQPT585PE9VKXZd4Y67f0I4esTGFYLzid8zgwtlKcYYWaxEJYWi2PXLUqcY=
X-Gm-Gg: AZFdTZc9Qk85jne4HsXJn5TF0P5zxgOMiSYqjUkfcY4r4n+AAfnIeT9kncDH+IPIIJM
	wyZ6g3aErW5agEIbdVeBhMLM5iLNqDXhqS1nCp7H6oxecdDIY97B1oCgN/hke0uzASDDktMPRdl
	T/f+F+Q8iwNP34WKBptN5rbFHB028KqzG+cTRaFs7SN6yCe4P/78sBZJM7ziHDMyFaNig78LBHG
	pk60qPrFiLwU3yHu14nxpc7+DyfDkZAT9L3rWg4GfZ9fHnLN4ApBg4BFlWsfnYMXMacY7W95+yN
	UoqYWa4J7p46X4GSppK8pSru/n/X25q2Igh2ysUu0P6IHgbBgWK13IMMFc7z4PfEOnhcwKzIIdv
	ied3Ul2vttQ/o8epTM7coh+8C6R/kqBjfwZGRJGei6GxXvmbionxqMzdHpz7iuHCWHfFYiOtyVq
	k783lfYDzPePKwyQX0e+sEpR4aiwNYEtUWLPX29anWCIo3gGQnPkuc4Or7bLO75/aDkPF60+/B+
	hmJJeNg8yVVExMeH1zpK4NMPbiA7rxsQWsR+BEpjXLL1TsCWNSD0K9+JMVl4L1NC1I96PElSfnO
	zgE1WPSstQFjECV598M4fHt17c2YbxEarfnghGLii74MAHxElwGBgBGWX3qKYe1V0lYUnvwlr1M
	ox6pcAVKc1+P2gOKKiuA8P4MN58z+7Kh3FFrWmQe/zQ/aGXK3eCPp7DOvLeKZoc/61bM0
X-Received: by 2002:a05:6808:c3ea:b0:4c3:cab9:2ab7 with SMTP id 5614622812f47-57faafdbf52mr286882b6e.31.1796841361339;
        Wed, 09 Dec 2026 10:36:01 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:36:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:52 -0700
Subject: [PATCH v2 4/5] vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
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
Message-Id: <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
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

Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vsock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 0a8dc5c6ca2c..641fedcfbc54 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -748,6 +748,7 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
 		       VHOST_VSOCK_WEIGHT, true, NULL);
 
 	file->private_data = vsock;
+	file->f_mode |= FMODE_NOWAIT;
 	skb_queue_head_init(&vsock->send_pkt_queue);
 	vhost_work_init(&vsock->send_pkt_work, vhost_transport_send_pkt_work);
 	return 0;
@@ -995,7 +996,8 @@ static ssize_t vhost_vsock_chr_read_iter(struct kiocb *iocb, struct iov_iter *to
 	struct file *file = iocb->ki_filp;
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
-	int noblock = file->f_flags & O_NONBLOCK;
+	int noblock = file->f_flags & O_NONBLOCK ||
+		      iocb->ki_flags & IOCB_NOWAIT;
 
 	return vhost_chr_read_iter(dev, to, noblock);
 }
@@ -1007,7 +1009,7 @@ static ssize_t vhost_vsock_chr_write_iter(struct kiocb *iocb,
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
 
-	return vhost_chr_write_iter(dev, from, false);
+	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
 }
 
 static __poll_t vhost_vsock_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0

