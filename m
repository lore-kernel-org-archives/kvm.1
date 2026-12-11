Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999122;
	b=ekaYF7w3UwFymGYGkqkqyCSOJG5FQMMhXxMbO7vwyC80ju/noNRL3I3x4RrEXGzjDXaA
	 TTmW3ke7Lg17RgETG3VhrmFInMkobcnvkz2fo8bhN7SoyNuNq+h0enk+OuOxu6QWUeHNA
	 WlpUqbLBOJDp8M9P8uR3QUkAWeiKRTmXtfYiZZB0w6g1GYijozPt2Tw5hEKUXqayt6f+T
	 ItrMh3/jcRa1+HU8+PDbEL1+/OoCPSGQRlINAGqusOCxQw6vT8VWsGjTyeu5wK4rfMK30
	 RrIJT+V3AM66IQpRZUAoIpnHkcYOhe6IXHuG4JQIayf6TDN75+OWkbu5qBlne/uIbyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
	b=5ZzXnDi2F0TiiB2yA/s7a+gtSGuryjFFun2TRjYYuBDCD+k/sSRrlYfoVtwBRI3zwx68
	 bvbdRjZdq8RYzAZauFKWhD/6qmZO1ep2shTeP82B0Ym1mH3kHg3/nDhxuSRSosyrZexE4
	 7x/tgt03sBz5eMQcUuSv2rL/8mLmOAekzQ4s4xX+lwRHfW4+iCeBpU/WfUu0I6GfYZW36
	 wGzCkNhNXG8xjrt4wZifyICI8tbf06odZPFGJ4R0oed/auI8Z7yUtOTKEa9HQ72A8VU83
	 4tJPqu3PZ8B7bDmFN+Z2bX4/rIZIX2wOW+qXGJlGLEr+dkefDE/7KkDO6xYiHe1V4ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0qtp6j;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BA5606A682
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BA5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0qtp6j
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df7e7f36so12221376d6.3
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 06:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999121; x=1797603921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=tO0qtp6j5MfNlOfR9Id/qtrJBt4ZaFG2UuC2PQs1+unTY9A55jlw7KDYDc8v7rvw4Y
         CN9ZimkbOCQbGmWItDOyaejH05lGdQregTomRs6yNvtPTXYBDhq7FBq6Mgz9Lg22zQS7
         nslQXOKmVArcdkzEnlAzh3bAz9B+0QPrRZ+UZoCB7t2npr5iwetKFrf2LmNGcR2GFQrb
         cFmlIi7rswckPUF13WEoRB+bfskvSOGgnFlyUUbzq1+TLXNOKsmWAum/D2e3MYtByjsR
         Ub4z9LkL/heN5P3wC5bLil0PSYzkEzGn1Je6dXWQrbRApjdAlpXxUX+cFolNXDNOqE9+
         P56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999121; x=1797603921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=LCpTYt8c0Nk590icIYEPWNVG1MM9t5dsGOlmrGc+dF17CTTnZkwS8P3Yj1ei73c/ko
         ad1KPLwK9sfRTTx2xkRYf01P7jLcV3FUjfMxL7RYVVUr8XUIw1VprM9HAxnHYNIYJPvo
         7SRCm9FeGkZonp5hX5M9+bzo9Z24/48JyjZ7AMS0OJ3JBYTv8gzUrk7e0QMgfzLHEb+q
         Il5zeY8j/P6X50gJCHYdOwQObJ6PsQA2z8beTygYPPJyUAXQOv3W1ZWWEqixbeJE2Wlv
         JdoA5pbLN1sRp+Wp0ZZB7CeHWqg5qX89qvBbKcWkXZSfcwtN3S5uQPkroN6HjhHPB08v
         kjGw==
X-Gm-Message-State: APuU4Z8doz0TsfO6WZccHeVCknjCXT5CGUijVXoyh6IUMcuQRem4CdDv
	NOo2rDCoqzrNfCNj5k3q+YX3yPt9uJ1+4lN9urEm2XY6hrJ0KxhAbywDSooauBbrLqY=
X-Gm-Gg: AZFdTZcBJ2Sq0a0TsnzQ3p+ZNlGEH+9b97xF+12haxe3bBV3223zNesdruNMZ6zqSb/
	cRdEHtpB1/2UWO4Uou8xgeDfinlXZXg0FeMXLJBrG3TTybtmDRpoOQEMkARy8VunmtWmCMGV22w
	r974KSbRdI4Jr66q/w0A5g5UEna4qQ+QJo5sKEu436QKDi3Ayb7P+8GTJd4VXi3MZzx86R5NDz1
	IIPuqAFw3CRT44sn8oIkzgfKzvg8IGC4R4+sK1t1LFWfMnaveFMjTEvu7Ex+ctnXP4f6KXN34ge
	dbA30dlU1nfym6Wj71NxppMtWoP1NZU9qn++ZvYIkBxyRBBnqSrv+QsagNSt+BDa1xzztqdyYAm
	aen+Xe5M0fEm7o7ueKA2wD2beBPBmXRaxjw2/77lBBjBO1ShRsN04hZHp9qxgd18CUnKbXU7ch4
	WvHsYVyh7M78yoFiaSbdonurvfB+uB2jguyBP2DXTGHCBLoGi4d/uHIvTRyA50ALRO292OslS6C
	2Pz5xMMyON8krooY6BulpDWy2C44oZcg0UkBiosfrCbuNEwmVy6RhVevd+ckuvHx/KD25YldsyU
	iZycRLGUBnyf4DyGETRpoI6GWlbxCkOziuGhU4731ZEjYlJ55oyynyXOKhXjHMuZdFRlgYsi
X-Received: by 2002:a05:622a:164f:b0:537:b9f5:cd69 with SMTP id d75a77b69052e-55e9913a0d4mr53422481cf.75.1796999120607;
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3efcd95sm22146616d6.36.2026.12.11.06.25.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 11 Dec 2026 09:25:19 -0500
Message-ID: <20261211142519.94248-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

With a device IOTLB, log_used() stores the segment count from
translate_desc() in ret and then reuses ret for each log_write_hva()
result. The first successful call sets ret to 0 and ends the loop, so
when dirty logging is on and a used-ring write spans more than one
device-IOTLB mapping, only the first segment is marked in the dirty log.

Keep the segment count in a separate variable.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
KASAN: with dirty logging on and a used-ring write split across two
IOTLB mappings, the second page was written but its dirty bit stayed
clear before the change and was set after it.

A reproducer is available on request.

 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..2fa4e8a46a41 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, n, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	n = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			   len, iov, 64, VHOST_ACCESS_WO);
+	if (n < 0)
+		return n;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < n; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.53.0

