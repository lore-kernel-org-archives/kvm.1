Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566358;
	b=qtED2cnM01JExXcEbr6cCNcbGG1ejorfTxbXl9x50jGTVWDH3WG54xeU+cxSnJvmXNfH
	 +tDJHWH43QNXjfHXSta8XeZlW9KXY/a8qpLQZpjx1NFF8KuDm3skdBjgY7nI9zXDqmnlP
	 bw9EpwccSgWQhWRbtMOAaUM3T7cgworeyxNn6kl/2SqMbaS4zAoXnG8dy5COwCVj/987w
	 LJF+SXVRtmug7w1K4RfN1MFPmS/2WCpYX/HSuW1qWJKcmbbd9FywImtZJpYqXL2Q/fuN7
	 j2uTsIeQFPZQ5lLPMxsSsqrdbYgh7GaHqX0HKGefjHZkZVrEa89gtVKxJ0fBKpn0vQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
	b=utSWkzHUKctEtM13KZyEwZ4aYkDAMcIeTJ28HtwJ4IUUvbgtF8hIVVUGs1/eaCERv28e
	 l7qKHC6huofWArFbPn0oyCM1s1o9Zt6hJ7MWxZYxP5pa3Z/UtkSQD8Ve0HojaC8d1eBjd
	 iaZLzPLWpgX57cVb72oGCUH7q8v2/8ALlt5DJ72wCz3XUgk6iUFZ8m0UnuHZCT2L8w+P/
	 +HZy3H0xUfz7C4K6PIPTaIq1ESkIBY8Y91+CZMUZLJzD3oObEhkt+cymLWll+M06Ew9Mt
	 Frk2McDcDHG/LcpX0oxEhB1nPYSoifQtUjadjA60D9D5xyPRwZ3pWlAtSde7XqRPpRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnhaKMM1;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F913606A682
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 17:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F913606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnhaKMM1
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so5122274f8f.3
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 09:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566357; x=1799171157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
        b=xnhaKMM1iiShB7y0yjoAqQRM+P+2jBtUyeCdp7UKDs5spD9y4XNAv+D7N0kk6GKwQ7
         4uy/YuMf9lcvI28xFE4G3QzZJPOOP8smmWwqdvkXHxgtU7qALXpyNPM17003MpNB2Q0+
         4ctk+maChz6nrbjowlg9/KZXTz1euPlYSelZZaC2E7jdA5Lcv4vf+TXV+1Dg/3T+winC
         LMDyx9gGLA1WpKDC95CzUREv8icLbm/BtjVq+5HVxxPZ5QS9csYISxXWux92im8H5KAo
         TzEQAwqPI3zZExAYzTAOTyyKw6nslMMW6sDdJd1JeChMBKKgEBZgt160d1SLUpADXtFP
         HbdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566357; x=1799171157;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WMR5JqyvyFOzIJMLzsroi2cwZxOv0fLnJ08jLNHIUHo=;
        b=IzXZTQ869J12O15dbOJXEa3CiUw9QZiOJPuhjyHI8oW5AeUntp0U8I6rDxhvB0u/+d
         M0tt9dIItA8/Kcnbis6QZ9ujppS4NVcvAD6/1Ao2ds/u+m+mKTgvzm+LIft9vsJ1p1CV
         TfNIDpebzWh2G5OXuMfzdXvJ5fAKyXcA6FTHi54CmF1aE/F3VvOAKnD1uWxI75KZdFaZ
         lxMDs7/FG4gOi66aBed0iSuxl5CQB4NER9yLn0Pgpc2bu7sRgkR5BXaCgwC/2se0FQV0
         bO88VhlvIwVvmbHNzbUFYnd+HX5a8KCRCsTgzt0oQ72X34Cs1abUlMaM6jPP9FP8r6Vr
         Kv4Q==
X-Gm-Message-State: AB4q+uGVJlEzSuS0N34dymFw/WgYSMOiZ7JfH6pOzBTlElX26bQ8ySE3
	1dxX6m2/2k6IKaSKrWJgqKwZEWfZCcXI9Wzuo1I1rlRTzpptqVSz2pie
X-Gm-Gg: AZFdTZdm0YCpSvqbeYothl6reM0nFH0X4Mc2ScqAV1smZGf9dxExXPPbjBW7HZUwir+
	Na6QXqg8ejkECg0pHQleixd/ZOihVzb6Ht6lk/d/Q3CR73pz5J4SpcZxDkWq11YAVyLn5MKAw6N
	CQWla6apzhfinIHXWIr1sZwVBYb19gdqY2GEwZDVYTeAWqRgwD/J8Qc6HeMoHX0y2k5KesM6t2I
	It6IreFFTI2SI/+ZylrZEEYNJNCJGFAs1FRuBchjz2pGRAp/xSd9HRBmxFCBqjLtSpqG9U9572q
	zomuJOYB3fpRmjHy6KlWKUdcMLdLUbjLVn/447+HTinHIiH3I6gS0L/EWOhpEUpjG6dLQq04MMH
	ixW63e+bKe3DZVD6ap8cEhUUTZ7ZFdgwZipM+25j0eWbXXA4d4tO+xnreatLto+ygfzMxrLUGz9
	FYlfd/QyJXH8q+9BAU5d5DoshC6mRPWwGJyL8QwnpcZK1VQzldDa7c811cNUsMLF0Jyl6F9E55B
	8XIEMEE9qMZo7gNZrUlmHf1oE7aPdFSJC5pLEaRt6jVWyNEKPOlCFEaJGFJe+s+RkCOIR3XszMH
	rcJGBYDxDk8dhtRI3o32T6beT2o3zoX5r1ehfSTVPm0MmTEf
X-Received: by 2002:a05:6000:240f:b0:4f1:5b83:6e2e with SMTP id ffacd0b85a97d-4f15b8370e1mr22112499f8f.6.1798566356547;
        Tue, 29 Dec 2026 09:45:56 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm50055262f8f.48.2026.12.29.09.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:45:56 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH v2] vhost_net: do not busy poll a virtqueue without a backend
Date: Tue, 29 Dec 2026 20:41:41 +0300
Message-ID: <20261229174537.576145-1-omermetekaya0@gmail.com>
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
virtqueue without checking that it has a backend. When polling from the RX
path it also reads the avail ring of the TX virtqueue. The ring addresses
are only validated when a backend is set, so vhost can access a ring that
is not in use or was never validated.

Leave the paired virtqueue alone if it has no backend and keep polling the
active one.

Found by Sashiko. Tested in QEMU with a backend on
one queue only, in both directions. used->flags of the idle ring is
overwritten in 30 of 30 runs without this patch and in none with it. With
only a TX backend, busy polling still picks up a descriptor that was
queued without a kick.

Fixes: 030881372460 ("vhost_net: basic polling support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Keep polling the active virtqueue when the paired one has no backend,
  v1 returned early (Suggested by Jiaming Fan)

 drivers/vhost/net.c |   16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f..7c09dac23d 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	unsigned long endtime;
 	struct socket *sock;
 	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
+	bool has_backend;
 
 	/* Try to hold the vq mutex of the paired virtqueue. We can't
 	 * use mutex_lock() here since we could not guarantee a
@@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 	if (!mutex_trylock(&vq->mutex))
 		return;
 
-	vhost_disable_notify(&net->dev, vq);
+	/* The ring of the paired virtqueue is only validated when a backend
+	 * is attached. Without one, poll the active virtqueue alone.
+	 */
+	has_backend = vhost_vq_get_backend(vq);
+	if (has_backend)
+		vhost_disable_notify(&net->dev, vq);
 	sock = vhost_vq_get_backend(rvq);
 
 	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
@@ -583,7 +589,8 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 		if ((sock_has_rx_data(sock) &&
 		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
-		    !vhost_vq_avail_empty(&net->dev, tvq))
+		    ((!poll_rx || has_backend) &&
+		     !vhost_vq_avail_empty(&net->dev, tvq)))
 			break;
 
 		cpu_relax();
@@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
 
 	migrate_enable();
 
+	if (!has_backend)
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
