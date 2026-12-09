Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841356;
	b=U2KjBF57BVMPU4+AXha+M/szWjpdNe0ZweB0tFx5D4TTNXmyv+kMeZ846lnI2zuqPqEf
	 gr8wDt8r4cAbcN0R8kenhy9OPK9ttxXzolT+af7pkRS1Hk5KXZSohGQ6l9QoX04KTZSSp
	 43+D/p6x+rGHaD1PtrCQwLCog3ZXEMBA0g1jAuPTTmqtXJhEgK3VW4gz9zGoKz0rqsTNs
	 dAsMOks/I0hqlX2PO7Cz2aCf/nhedyOMDbbL7ajjy+8mfPL2xQJG6YldHeP5t/WWXHLPD
	 A36aFYB9BmhhKcm7og6g6D3Xkj/BYbu9AAJsAUDTixPdicEYzAq7XqzbZXGbhFUmK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JJ8Ab0IMLXsS8IMIKeGhJq5QUbiZD/FRANhQFSSPVLM=;
	b=0V4ZF7MpPD1PXZjKqMz/p4FJgohJZ0eq/WPrp/PBWGpVUPxT5iPRoX0kE+L4q2OmAksG
	 J4KYBNaMYo0EBbPrD2F86gUMqgHT114ATyq2A/EhrBc8dljqGrIFDTTOA1vT70kIyPyC0
	 AQY4aGTeRUm0ZhwU+oqLrOP2VwVhjII97awezdsRweA0zSAJXqdmBNzkny5HAtZ06O9v5
	 dZztgknODBnYx6pihcaUhmbgLQNEf8SySIIxOYgy7r7Th6GB5NwvrzkAX74R1QLiIb5iB
	 /kpUusI2aiFjmRkG1JT0fXQNrDqhyWpYfx1bjesuPBMn5GuZES0Vb+M8hPdrqWQoBEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lhbPNHmV;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB07606A31A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 18:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lhbPNHmV
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57728d859e9so554039b6e.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 10:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841355; x=1797446155; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JJ8Ab0IMLXsS8IMIKeGhJq5QUbiZD/FRANhQFSSPVLM=;
        b=lhbPNHmVxIuFAZB3QdtdkSGzlqv8CWC7Awk4Bs04lQQW6RNae+ypn3jn0ZSS6f43WN
         Rv4yi8sqxR2NLMsi1TpgUXDcKdZbxLV63CMGmO+zOWpfTMiaAnWrYgzWMvKbqFL1/NcK
         t00PIZelBTTlU5tRWk5e5To9SYMCZWkVq2CEO3Ooo7ai7sGZ9q3ETxYLTKReo1yRaA1X
         REftXfPHZ+apbKbgN4NvdWHEY7qhLvh8BmoCBAnvEtvCXsOjx18GUXsl9EJrzBO25uWS
         IbpzYJXHTaKLjw8y55EEaZBnuIYGPup+8uQxkjzYZnS0l54V7mVwy9rtpcTatL6tVyc6
         n+DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841355; x=1797446155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJ8Ab0IMLXsS8IMIKeGhJq5QUbiZD/FRANhQFSSPVLM=;
        b=pxkhyDcZCouRVw6i6lUhAKjhvZTr02mKq+uE6lnZ+j5FULuz7KYiuEyE+4U0aBpu/R
         KFgRQZnZccV6XUVF+BzuAj3DUIU0CWuVIP1Vxi4lVqFzhg8iqg2X/U02iLyjN9jmFAmL
         O0RKjcy2sRP2EX9n4bAPc0H26NRt/KqfL1h0Q2XkjM5VSBqrbozFLWwYDYsfbtS7Bmun
         aKUVBMEHnBvmujyzteXqOVxk4nN+UZj83yVZuMQU1tUyFMEzt+y2tkKGZBQ9M+aBRhdY
         m4xpCRZLC2YGT9Wou+dbgOn0hjpFpNUTVOEUqwapSxtiOOo4yKzYk19TrXStO3uQHzLg
         uS1w==
X-Forwarded-Encrypted: i=1; AL+hErEQzin6GjeuEDGgtOMoy+bvFOX9lGczeA5PlRz+UvQTcmdOqYXa/HDkY9ljJOBcnxGEbUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWfXqLuMS+e94q/PMZZW+b+tpQP1EoT9nhtOjrneixZfzKTDFh
	uCKtNw9KGr01f+hVk4AMlM3raTQV4yBWdc2Ill+Ss3vNH2bd4OB8cCfjBHEdmnEd5M4=
X-Gm-Gg: AZFdTZd6XiAsj+5iXa3k77Q4SYFMRdwbINEgxnm0+ubxFxGqwdq73TSFEip3Lnw2uFK
	TomLdsETZVM9XXAzBaeJXIYeya2EIMoBuDKSNA0AYTle7ZVd1cxh3jk+cIUmftPgpW/JrZYugFu
	BPiPDt6qdgriqWvWwdpx7fcmJG6M68RxGJa6ylI4PutnaKfJ/UI/oVbbBT+dMUUrHqKiFZc3hv4
	YcAgeIIteBUxhSAwpbj9V8e6zzwXNdFjNzM7l3vFmLHfB7Jw8biNrdv8Oa702X1IYE6ocp+wPrt
	aI0CtR/g13Xp3UbiCO4WmjRezCwtLb0s24CglJI/xlnZ+Zfq8SM3LpoDbdaiS2+SEr2d7ZlQBcQ
	tuA5t6aansh46jWdsOFjxQ8r/0qp6bQL1ZymBNitKAzLBddo/VSxSI7Mtbch45hhhVUxFoYP2Ef
	x81Iay9XdNfl81BMucBUA9Dmx0ysXgy5GADoY159nZOG0uE3AwUX1LB2kddTnv7uvFS91Cjrxh1
	oyYbSdYhposdK9M6nyNEwqRqQHKv5JCFtp4vcf8E5yoBQUu2wlCzNTfQQx1pv5ZW6LjoBNBRsiS
	vKOh1EcuYI9VeDAcwCSEm/+sLs+ZQiKNeSGyb+sobnazWVjf9yMluPlm5q/vT345fbNtzrZMey+
	8mfP/VxnvHPvk+PW6/lPia3hSaFI9Mfs6u7zyP25VWU4Zo4WVKSb+IqCqM+YiD+UAqaXF
X-Received: by 2002:a05:6808:6801:b0:57f:4406:a223 with SMTP id 5614622812f47-57f938512f9mr3199615b6e.0.1796841355661;
        Wed, 09 Dec 2026 10:35:55 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:50 -0700
Subject: [PATCH v2 2/5] vhost: let an IOTLB message write be done without
 waiting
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
Message-Id: <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>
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

Processing an IOTLB message takes dev->mutex and the mutex of every
vq, and a vq mutex is held for as long as the worker handles that vq.
Add a nowait argument to vhost_chr_write_iter(), which uses trylocks
and returns -EAGAIN if any of them is taken. Nothing else in there
waits, the IOTLB update itself is done with a GFP_ATOMIC allocation.

No functional change, all callers pass false. vhost-vdpa has its own
message handler and stays that way.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/net.c   |  2 +-
 drivers/vhost/vdpa.c  |  2 +-
 drivers/vhost/vhost.c | 39 +++++++++++++++++++++++++++++++++------
 drivers/vhost/vhost.h |  2 +-
 drivers/vhost/vsock.c |  2 +-
 5 files changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..8612f050185d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1864,7 +1864,7 @@ static ssize_t vhost_net_chr_write_iter(struct kiocb *iocb,
 	struct vhost_net *n = file->private_data;
 	struct vhost_dev *dev = &n->dev;
 
-	return vhost_chr_write_iter(dev, from);
+	return vhost_chr_write_iter(dev, from, false);
 }
 
 static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)
diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index c912ac40ca37..6622e30fcb50 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1414,7 +1414,7 @@ static ssize_t vhost_vdpa_chr_write_iter(struct kiocb *iocb,
 	struct vhost_vdpa *v = file->private_data;
 	struct vhost_dev *dev = &v->vdev;
 
-	return vhost_chr_write_iter(dev, from);
+	return vhost_chr_write_iter(dev, from, false);
 }
 
 static int vhost_vdpa_alloc_domain(struct vhost_vdpa *v)
diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 9f145a9dc7c4..0dc1d42820a1 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -1564,6 +1564,30 @@ static void vhost_dev_unlock_vqs(struct vhost_dev *d)
 		mutex_unlock(&d->vqs[i]->mutex);
 }
 
+/* Lock the device and all vqs, without waiting for any of them if @nowait */
+static int vhost_dev_lock_iotlb(struct vhost_dev *d, bool nowait)
+{
+	int i;
+
+	if (!nowait) {
+		mutex_lock(&d->mutex);
+		vhost_dev_lock_vqs(d);
+		return 0;
+	}
+
+	if (!mutex_trylock(&d->mutex))
+		return -EAGAIN;
+	for (i = 0; i < d->nvqs; i++) {
+		if (mutex_trylock(&d->vqs[i]->mutex))
+			continue;
+		while (i--)
+			mutex_unlock(&d->vqs[i]->mutex);
+		mutex_unlock(&d->mutex);
+		return -EAGAIN;
+	}
+	return 0;
+}
+
 static inline int vhost_get_avail_idx(struct vhost_virtqueue *vq)
 {
 	__virtio16 idx;
@@ -1669,15 +1693,16 @@ static bool umem_access_ok(u64 uaddr, u64 size, int access)
 }
 
 static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
-				   struct vhost_iotlb_msg *msg)
+				   struct vhost_iotlb_msg *msg, bool nowait)
 {
 	int ret = 0;
 
 	if (asid != 0)
 		return -EINVAL;
 
-	mutex_lock(&dev->mutex);
-	vhost_dev_lock_vqs(dev);
+	ret = vhost_dev_lock_iotlb(dev, nowait);
+	if (ret)
+		return ret;
 	switch (msg->type) {
 	case VHOST_IOTLB_UPDATE:
 		if (!dev->iotlb) {
@@ -1721,7 +1746,7 @@ static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
 	return ret;
 }
 ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
-			     struct iov_iter *from)
+			     struct iov_iter *from, bool nowait)
 {
 	struct vhost_iotlb_msg msg;
 	size_t offset;
@@ -1774,9 +1799,11 @@ ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
 	if (dev->msg_handler)
 		ret = dev->msg_handler(dev, asid, &msg);
 	else
-		ret = vhost_process_iotlb_msg(dev, asid, &msg);
+		ret = vhost_process_iotlb_msg(dev, asid, &msg, nowait);
 	if (ret) {
-		ret = -EFAULT;
+		/* nothing was done if the locks couldn't be had */
+		if (!nowait || ret != -EAGAIN)
+			ret = -EFAULT;
 		goto done;
 	}
 
diff --git a/drivers/vhost/vhost.h b/drivers/vhost/vhost.h
index 5a684ba5e389..2a254f89b4c7 100644
--- a/drivers/vhost/vhost.h
+++ b/drivers/vhost/vhost.h
@@ -280,7 +280,7 @@ __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
 ssize_t vhost_chr_read_iter(struct vhost_dev *dev, struct iov_iter *to,
 			    int noblock);
 ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
-			     struct iov_iter *from);
+			     struct iov_iter *from, bool nowait);
 void vhost_clear_device_iotlb(struct vhost_dev *d);
 int vhost_init_device_iotlb(struct vhost_dev *d);
 
diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0..0a8dc5c6ca2c 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -1007,7 +1007,7 @@ static ssize_t vhost_vsock_chr_write_iter(struct kiocb *iocb,
 	struct vhost_vsock *vsock = file->private_data;
 	struct vhost_dev *dev = &vsock->dev;
 
-	return vhost_chr_write_iter(dev, from);
+	return vhost_chr_write_iter(dev, from, false);
 }
 
 static __poll_t vhost_vsock_chr_poll(struct file *file, poll_table *wait)

-- 
2.55.0

