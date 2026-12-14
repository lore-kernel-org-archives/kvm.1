Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251261;
	b=L98n3T76Eyam717B+J7bsbIUOXBg4Y20BO6G2O6svWY1C2PwS1lRBYRBjaUjUZu+zGin
	 bqklXjGrQb4Ol//Jn0QlT+eEm1Zl49Lul71SYTvbQCQfWdN2JSmy3VujGJ5xqLLWnnZ0I
	 BmTlQbO5zHGCIKf8yrywyGPl4DJ1k5i3lkHi3UfPK3us02kITnnAr3rbKFnA+6veeRxOS
	 sUAKNPHSyTGzNG3E3RNUQpywqJeSHq+OAj3rivKoVMDvap0eYbN1PjjC5NK90ZSzXuWhm
	 1bQc33Hkm8XRVM6HTAOQTye33I0GGRHSt7CEfvIC9Iru8+oyDJfo47oUeLiDUEmFaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UDs8YaJsNua0irko1hr5yNYRafSY5bn5DdmHwfl0Y2o=;
	b=LQDE6d0VfBtaBaipPQmTu3sNcfD+UfcN2AlvVeHBZlwBXisCJzO7jdFneH47iEbZEgLW
	 NlNtW9MhNRxXZ0UJVZNisLfsTIbZ7ZFuao8HhxyVV8yp6+Ua2iTgVmhKkGTD0ZMm3KW2Y
	 fCyH6Rxcaa7INpcH//tt/exx1xuu8MQV+KOoPpBJzGBIV2m60Eb5tZJDWWpKRlQ+nViZD
	 teB1Z5qM/kCudTxxzE33NJ9x4ElyuFgY+SOEa43RZIu+VLKzDXHggeNFZPx21C9CdrM+i
	 oarGq3Oey286XkCDGukdpGOXXtkgfqMBF2rTINx2PFF+URaQjr5gdX8f1xKS9MjsUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5wxcwp3;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B949606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 12:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B949606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5wxcwp3
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f066274caeso20613555ad.2
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 04:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251261; x=1797856061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDs8YaJsNua0irko1hr5yNYRafSY5bn5DdmHwfl0Y2o=;
        b=o5wxcwp3frlD7hb74dHmBxoJPeH8Cmf/9hVbmlcscm+LN8l9HXnIXeLDAoYc09yMTx
         QQ8vMb8hndiK12NRJYxK45a4Tf0h3rlA2BOncluFpi52L+iZ6iKPaUIHNHKcX3aaRatX
         ODuon1kcqjnzZ27865ezAwr933A/VKeP1EXNLt58PLYj0Iu4jz7caQwDlePCxFxCLeiX
         jAmH7KWV4DrzPyBqgh6shyWzZGu3unBLtZxoJIRb7FbSg3j3ltWQJC3v5mIBVBGbEOIS
         LdXDMHSyB9yxVch6av+TCkC5QcyK5kyjLCahuz8AlVSnBbMXKdKwju7w3OPu19slKlyj
         ZZWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251261; x=1797856061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDs8YaJsNua0irko1hr5yNYRafSY5bn5DdmHwfl0Y2o=;
        b=gHqSEc+aFf5Jx3WScnaYOMh2DjxeEbDgf9LRByh+iuNsrJhadAbqvwt5pvuE6KeQfA
         0qD4RaFViJ0DjsbMirGJJHPsVfKjUqMXFYpmjNwC+oeM5y7pASk7DMqzihs6AwoQdFET
         wDHi1lYH1DIFvE7cc9S679vEzNcq1by6K+UP5hj0jzwLfvUcSn8JDy/poNtoEQY/JAcV
         gmq1mIlCwmSbL341nzEKpMMpln07L5SF9BfCGLeR9dUtBi5zABos53829B8ZeQRhfVtJ
         tw9XCO6qt8NKqvC/Zc5lxdlk6LV8GnP08p7K2X6q8+g0YX4lLxJWPWyahlM5JRgonCd/
         QPlA==
X-Gm-Message-State: AB4q+uEJqZ05X89sNeeQCimBJw1egnyxHAM3zprpPwS6+ngZguViI4ns
	FcCGEmVl1oLZCgh67Q0UxYPpBsFTzCW2T5Ucb2cx2arb3D4MtqxQZNEu
X-Gm-Gg: AZFdTZcNAhUaGvsJFZBxrm4daTaM4+LWoU1YwpJx+ShhIx1WuV2Tj9SREn4KPLsqKg+
	gUg+x2fbrKk26VgNT9p+PwJk/vUOA/wLj/IJFb+bcQA06xyOBoJhv/qEdRwKz45OS9+R4vgDY3s
	+FDp7L4MkKX5F8xBmhe/IyJEUHNOBDjbMZ2koKwKv7WewyK1wvSyk5IDE8/4jZeuWRPXl/AviJz
	ETNjEr5vAUR5fAR3PBv6/iOPL6pRrsUc8iep7RMf8qY9NVtQ5qiE1qwcAsOBDwCV8nqlJ4VXyN8
	mM2XgyWnBxtj3hrieNJWVqSUhLOIMB4skCAm6QUSIGpN6YvdKTi4OCHuKIFC/K2TlC3e8vZfLUT
	KvGNYrp/vumPcRJ1yh5FJ3eTiA0dexhFVu9wx7Yahhn0xH11X3fzLPVQahjGeMruCXKhYtpvn+6
	2D/skIc7M//8aU/4DOcYqSZNngmjWswQHnWBlSj79mQoPpy+RLQaeLidcYQUusbIOdHnLP4YfqY
	HKkGTQbaywQv2lDA4UnAIilX9B28nLBJaEMndnpJrUmox+MfEv1mxKPFoSClxvOrktgCAPV6zls
	dpFHEJZbAA0UBm3LepEWiKgxJLglSKeqRET61JkMriboQS+bI+shdYXar7GYqZguwBv/5MSn
X-Received: by 2002:a17:903:378b:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f4a92b41demr47969305ad.11.1797251260580;
        Mon, 14 Dec 2026 04:27:40 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f58sm42491405ad.21.2026.12.14.04.27.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 04:27:39 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: mst@redhat.com,
	jasowangio@gmail.com
Cc: kvm@vger.kernel.org
Subject: [PATCH] vhost-net: free the zerocopy ubufs reference when a vq is reset
Date: Mon, 14 Dec 2026 20:27:35 +0800
Message-ID: <20261214122735.80839-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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

vhost_net_vq_reset() clears nvq->ubufs without dropping the reference
taken vhost_net_ubuf_alloc(), so the counter is leaked and can never
be freed afterwards: the only free is in vhost_net_set_backend(), which
is not reached again once the device is being torn down.

Both callers, vhost_net_release() and vhost_net_reset_owner(), run
vhost_net_flush() first, which brings the TX refcount back to 1, so the
put completes without blocking.

Reachable with experimental_zcopytx=1, a zerocopy backend and a VMM that
exits or resets the device without setting the backend to -1 first, e.g.
when it is killed.

Fixes: fe729a57c8d8 ("vhost-net: Cleanup vhost_ubuf and vhost_zcopy")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 drivers/vhost/net.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4570a4f..0be4192 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -322,6 +322,8 @@ static void vhost_net_vq_reset(struct vhost_net *n)
 	for (i = 0; i < VHOST_NET_VQ_MAX; i++) {
 		n->vqs[i].done_idx = 0;
 		n->vqs[i].upend_idx = 0;
+		if (n->vqs[i].ubufs)
+			vhost_net_ubuf_put_wait_and_free(n->vqs[i].ubufs);
 		n->vqs[i].ubufs = NULL;
 		n->vqs[i].vhost_hlen = 0;
 		n->vqs[i].sock_hlen = 0;
-- 
2.43.7

