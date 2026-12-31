Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709701;
	b=UBu43CjnVRXu+AiIyRU5E3HcoYyHCDCdgHiYrJ0V5kWVA9VU1YOVRg50IyxvOSyXoBqa
	 pQO7WEeBeme+vE3VoVjBJSotxlF9ZEbYa0yo+q5ixSsvry+vOyyRh8b8dJeroMVBnzgsi
	 8OeM58vq26C1mZ5aYCemHX7oDAgu4NsdJVHtv4YLvtIhDzpEMZTnrLOg7sQ3tQFKPkH/m
	 bheJ2T/hXpIoVFwSBFrz2/aWEAzqVvO8VAOlilOQ9XjE7kHWrcMuzsjftklYCqf52MsEh
	 kdjUMNtt5CZZWR2D7pMT3Kxu68X/IfPZ3C3h8Dv9xoohlNfsbGc+PHVyxAz7mOWOVKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
	b=SfUsBLSwZyU+AZmJiQx8pRBJHgFjAh2zQWj+J9piXi0Sg3zHTEH9lmbre3WwsjjIpqx8
	 vocqkv2gU8NnJ1UayAz+FzKRjk+9SUA36RPXMz6OBCstIzEdEvPE80IQryClIuEerQjKJ
	 4N9eqZzyATZCe2rCW2x3rQBQfg/BAQuIUEeEAzBsFwY7xCGMPLaBrAMAaHxtHBjZh6I5p
	 OcfU0VzlkC/okh1orDBTYzrA2h4IAMRTBcWHpdZ6N5pSFluNLQ6NrYCqLjsudaqukJ5Xd
	 TVKcspgzcIMRVoJtTdGDCOZJqopgnvFKFaVJYAxbNIesobgasUA8uSvJKCmDCz4Mm6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6kIm2lq;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7358606A31F
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 09:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7358606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6kIm2lq
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4705758f8f.1
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 01:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709699; x=1799314499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
        b=y6kIm2lqcV+i96TGNP2TqDaEt59bAZMWspTRqitnpcmUCpiBUan+jNE4nV0QSlKaqb
         WgzpkZrEVJsXwm9n9X6ngmXmsMHv9dUBp6wuLj8HUTrsfnra5YBmhFTUAn6lQTsi1UGo
         RuhQXuBXALb1efIgm8uiwzStflP5slYDk75yEo+ehIWUuAliFs6tale6N5kUBwwBEzR8
         VzG/0FMDfj/negU6dE3+JlVU3hr+kUwwLfU9JuDyEL+cYnRj9mpbo/8WAFxTpEynLpvF
         0sGjMDd2aDl19e/9ff3MLeGam0gTgBTnhJnMdl4IUfvljyG3ffm9OEJajCv4AvIYa+ix
         6+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709699; x=1799314499;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+3WeqdxLixUeuNEHVhdka3CFqriJRG5v32Zy7qt0VpA=;
        b=pQ7w/2opLadk0deHQVGuSUnsSevTRrAL80A4oWIXSscCWemETrI61DkDrWzmwkJbD8
         HZ25PYIcXrL8S5oWtlrgugn68MBZfT2+vTlwPXDG5pGSl1xisB4mV8pvMYlRXNSaMVfq
         HSaZtvBjz29gTPzA1gjkUlFAC17lO02ORIctt+1i/jgd4YmZ0hmLrWiSMxH3Vml0iBCu
         cW1AD4LSuaw9or24mgH+1dA5+B6gcvluquu0sXgw0KKoXbBFTFHNpTr/YGyGD9NKnujq
         bFH8K54yxgnkcxuL3IZDeFThTmslqFeZY+4hR0RH1WopSAiIOHIo4I8CnZi9Tzo35nqE
         fncw==
X-Gm-Message-State: AB4q+uFd0D0ukgRDF8E3eMXcJgxv9Wg/TI7AableBfs+uLuEeMlAbNxP
	pZsQ+3eS0qclabCk+YSbSMIwBPG8jemO3lvIX/7CFzdelEr5ZQPDCc/k
X-Gm-Gg: AZFdTZfvrw+bUY/avmYr8VDBwMoLPiYj3CQgAbxn0DdDfiyZhDFSTlFLjQ6gL+akj9C
	TWjc2nVnylk5CQ7NmIcUkYfiZ7yGx5KDYLnZ25HT3V5rZNt0NZWmwtk8J9fD0G1eQtNQ+WW4GQa
	J5NSlOzrtVjirYlWEQqOV/M7HOBJFMUZHMCgHJX56hLWfp/o4PS3DFaKv59Nt6W86jNMTz5WEcy
	prJRfhofg20yKXsXWWQWneWbq0shx6VsKvaNfdoY2EmLfRikk53ih8LLH9DYNwWy3CBXM1rOKa4
	0+N/YXmQCUoXRjHwjWiAm8aDdqf1kMCrU08TkPXSk35AaMiI0R1S0wfjM6QvYMFcrQM1ZxbUAH+
	9UnoT+j8+A5n6069SHBmOY8bK9EDgcbE+K62WV/Dy71AuA+3fv10KP6ujL9F2i1723x3ZzWklfM
	61/SgOyZfyQ8kc52Ybj/qXS93zIYH5qJHDViA3LdGJST+RAzpFH3lukAH4u0TrvugeNQJdEd7mu
	QcF11ZNi8Vh4TNp2i225TXi1zE0yJy16puvsZUjVCuwbQoU9DU0U3wNcWj5CBGE4I/nNle+q6jZ
	SO1WjqrXcpnFEx1Ux9vBe7GGw/nmbSlgwgOSAESSzHTv7l5RRcDMKP9jeNhwjDRm+0W6lQ==
X-Received: by 2002:a05:6000:2584:b0:4f1:4ed6:ece4 with SMTP id ffacd0b85a97d-4f14ed6ed7fmr28633845f8f.13.1798709698949;
        Thu, 31 Dec 2026 01:34:58 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm74337060f8f.23.2026.12.31.01.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:58 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v3] vhost_net: do not busy poll a virtqueue without a backend
Date: Thu, 31 Dec 2026 12:31:20 +0300
Message-ID: <20261231093431.296805-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vhost_net_busy_poll() disables and enables notifications on the paired
virtqueue without checking that its ring can be used. When polling from
the RX path it also reads the avail ring of the TX virtqueue.

The ring addresses are only validated when a backend is set, so vhost can
access a ring that is not in use or was never validated. A backend alone
is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
prefetched first, as handle_rx() and handle_tx() do for their own ring.

Leave the paired virtqueue alone in these cases and keep polling the
active one.

Found by Sashiko. Tested in QEMU, 30 runs each:

- backend on one queue only, both directions: used->flags of the idle ring
  is overwritten in all runs without this patch and in none with it
- both backends set, ring addresses of the RX queue cleared by enabling
  VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
  this patch and in none with it

Busy polling of the active queue still works in all cases.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v3:
- Also check vq_meta_prefetch() on the paired virtqueue, and do not read
  its avail ring in either direction if it is not usable

 drivers/vhost/net.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..cc92391525 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool ring_ok;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The paired ring may have no backend, or its addresses may have been
+	 * invalidated. Only poll the active virtqueue then.
+	 */
+	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
+	if (ring_ok)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 			break;
 		}
 
-		if ((sock_has_rx_data(sock) &&
+		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || ring_ok) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!ring_ok)
+		goto out;
+
 	if (poll_rx || sock_has_rx_data(sock))
 		vhost_net_busy_poll_try_queue(net, vq);
 	else if (!poll_rx) /* On tx here, sock has no rx data. */
 		vhost_enable_notify(&net->dev, rvq);
-
+out:
 	mutex_unlock(&vq->mutex);
 }
 
-- 
2.43.0
