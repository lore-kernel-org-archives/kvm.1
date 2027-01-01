Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811023;
	b=zloLdxRz0RqVsCnkjHEU5pFDYTP8d54tkocY3Z6lFiaHZlSR00qCR2911Fo6OoALf+a2
	 Y70E6Y2NGORC6tbHezvC4HpsgkkEf0ZC0TqCSoUoLtU5+8vti3mjyhe2r5pvbMXz/n09v
	 s9EWOPMsNXZqUYYURZo9b6ZaLz0Un5xJc3ql7lNQ/AoAEzg/0Tpq8EC/3pbX38nL2j+5Y
	 bFfI0F+KGPhRODpkSZ0oF59Cbj/9LGT3FAp8fIu+++2DTbUgYMt2HKEiQhQtjFajYHRoU
	 1ZxdgeFFkdVSjjpD1e8+55aZzj+V9RbDQq/Q5j6k2fwnCef4RWTS5Q7sGXAouds9qAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
	b=HW7VloixsDA2CwZZRfKVHIYgUnoh9AAawxUn0YxsDm2RJCxrxAY2p+Rn6nBKQywMUbgo
	 acV/1HNddQk1lPz9/NZRjpfq3Kg6ty53MAC35WJLxNTWVzoTFYC6Cap0646xZgzkyvnGh
	 5QpSL4FByjxG71nKg02AezPK3qTp5eXQb8zOxBINsQZLaJXc32oqjzBKmUHzloZoCIbKT
	 jsBzMfqlLnztuNxnLpThOQpxE71fhaHhmyl38UcGQNp/1malKxkH+V5qnbRy77CBOkyw+
	 ll44JXBZUSl7JcZj0+8VlaBNzS861croJYqqODE4CurlvUD78J9VuRM8Xw5q+DaJuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+CtH0DW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25344606A685
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 13:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25344606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+CtH0DW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso62456055e9.3
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 05:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811021; x=1799415821; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=f+CtH0DWPQ0fAwbVm8RSxPPUt8TVaH1+M43Cwwlo7gEZrOravZ4U70n3+YHGksIrbg
         mjZ5LwEzL/Z8fLmrTwd4NTU4Wd0UWXlVpCq1mcQluzNTTM/VIBIolCKZVmWAREfnupOV
         CoehYzYxpKBbCP5FOm2fAbTV0UP9B3Gaz1vazJ5i/aY1d5pZBNZ2WbjzLS363BEtOQRi
         EpoyzqEcR4D5f/VCbg6wPlZppS0rcLFo3ml3BuWaDh9aH2/AcyrUppu5pRv+wm3HV8aR
         AfBC/GbXQQM2Y0YBRpStlgjTeNLbJuARsSF4S8SFx/Z1OVZ6MxrJiTeuQADUHizKsfY+
         CUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811021; x=1799415821;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byq7RCxjDOSYetPH+QXYfPvdSAuhi9el+7xDixjVjTg=;
        b=Vjm2o+i8Y7sRBNBb6EeqiECy/YXiSkV9ZforQOG0zuUgky2A10ZJb4EIqqQJRIOQpZ
         EvkUbHLa8VWGjj5zSwt8ne8W7PTvwjuK55d2JmEOTR6IUCwlwP+H3dZWm1VwH26E0q8U
         0tvgLkJHXeHO1s/FgYHJ8njvzpSE4wvJbaHPtB7YThxAnenIr73mKxu+CxGnYKaFYJym
         g+f0vpcJTErY/D9tZQ/V2LFqRECe+OMgQbzXVhOnqnOXiGaAxkn9VvosALjTx77rlhNz
         8vTc2rzZCQtXsis6LQOuahVFe4nwKw7ZLEJz2iS1ESeVBUNN30GNA9SLglxr+INvvFl0
         RdRA==
X-Forwarded-Encrypted: i=1; AL+hErGFZfgi76KngN0pEUaUBFYvuhrdxNYrwYf+O1WN86JifidSFpBL3iLnsk+IpW0rqlZHbOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOllm6/LkyU/hPSFxH9P0ey/GuqQyoMhEYpf7pKuRuzaBmbT85
	w/xUlqNiApz2MHsDmwh50m/uqHzl6chfYWvjFC1NQ7js/t06C8ILqhUb
X-Gm-Gg: AZFdTZcnmWm1hYN7Td2Cz9DJMHC+9F/PsqntPx1Lmla7njbrVR0zOYTaDrKhzYlAVHJ
	nsJSiVotvFhICSDPq9AFKAHrOAA8DK2ZpBZl4NqX8L1dgqoixdEyfF4i56UkMfOJIz2JkQUPuoi
	p4SEyeX2C6S9aX5fnOhmPLZ+KGeD5vVu1+IdoOWHmjU2P+r4g1Wit2iGqbutZVBACcXRgE+IkKu
	SJ5YMPIrNk96hQ62yjURNNS+NvdgwM3o00LxAIqxcPcqyIeCwSllM7DBbyKfHdEUp7S0JtZCJRg
	oovNozfXZ/C0xT8TPpK+zI7eYGKVvLim8wkYDFCBsgfHelONtu/vDpZiMAyNknp52Nb7U85uJKU
	UtNC9DRXBHyezRdUo+BIz9ipoZHI9ss/ZuAoEJWgjHFtTuZtmx9Mbcn8p/C5ok+JYS2n552T0rM
	wm+nuOYj867ZTLON2rM4HF3Xtv4OaAJCrMfGN3XKmw1iZEWIW39M3+mV6Aw2V6ACJ4olVbjnBJO
	fxuskxOWZ2dK/XoV3/ofmpSknQPf9K1h6X42hoqOmfNhEmVBGhgSr7mkTKlTSNeKNSA5Q0xd3B+
	8smFGORp8ADa0pByyfgDvoEVXfJD2YRhXo2Y+S+LMnMjiNIsqQeXICrGVTPWsWt4hkZd/z4=
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr556578925e9.8.1798811021282;
        Fri, 01 Jan 2027 05:43:41 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm363967425e9.14.2027.01.01.05.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:40 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: stable@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v4] vhost_net: do not busy poll a virtqueue without a backend
Date: Fri,  1 Jan 2027 16:41:20 +0300
Message-ID: <20270101134249.523945-2-omermetekaya0@gmail.com>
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

This corrupts guest memory in a normal setup: with poll-us set,
"ethtool -G eth0 rx N" in the guest is enough to trigger it, as reproduced
by Jiaming Fan on an unpatched host.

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
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v4:
- No code change. Add Cc: stable and the "ethtool -G" case
Changes in v3:
- Also check vq_meta_prefetch() on the paired virtqueue, and do not read
  its avail ring in either direction if it is not usable (Sashiko)
Changes in v2:
- Keep polling the active virtqueue, v1 returned early (Jiaming Fan,
  Sashiko)
v3: https://lore.kernel.org/netdev/20261231093431.296805-1-omermetekaya0@gmail.com/
v2: https://lore.kernel.org/netdev/20261229174537.576145-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228140258.290752-1-omermetekaya0@gmail.com/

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
