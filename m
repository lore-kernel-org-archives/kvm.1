Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312544;
	b=Vao6ZoioEEcKlwcJxQ6QmxQW5/gIbb5S9Qf8Q+aBkKYmBCuW/bGADkixE/mevUnR9hhx
	 4MiJFif9CISut9hLkkeku5TnPU1eiXy8Z/+kP0tlwb9bNSkDkyHoCXt/Jq+uC5WfmCCMn
	 /qREut26BoVaBAP+aF82ZKaXfaK5p/eCdWLwhjQy4Ayzze2fJaeKqCwSIeXnwG1wrjYht
	 +E5CGEXHSE9cYteL6CF92qoyKsdbARxpU89MoNyTUO+AxKXWJ/h3VExknXYHWTFyoF+VO
	 Ko3VSciILJ+dfD5ZBpcWmocMrDP1pxm5JbS2Utn5dSCSLecQe2z9D+tDLauekXKuYSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=flmS+S6mZAauN/61iFEj2yyKaAfN5Ixiy/hwtzW9Obw=;
	b=lQF2k5UipOpgFOK73AsWyXVmaMlASXCdCG+7MY48wtkgrdxKPkP1KyXBsPBgeFe8Aime
	 6VLmQ1geSjkuzNx0U8QNZcN91LcNf+Pzi2RIX3ti0T4KtMHONb3EXkyxi0ThlYhzEOeJz
	 Z91xjU4Z4u4WeHUBhnvkKcgNzl8egr+rFLs2CtFfi23ypS936KQqKNZLKyGAqFUBjj0/u
	 Bv4UaLG26vUGx+Xtau48WPX6igBugZ16SzSyUCUFLyVDY39mquUBn8yMTQjriYL048wXk
	 30f2C69v9tAwC6keaDixHB0Jzc3QShlijx+mZr6rPHf8+ATadQlW5Gu1IqZyiiOAQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h39DLz8s;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7B3606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 05:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h39DLz8s
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so220053b3a.2
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 21:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312544; x=1797917344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=flmS+S6mZAauN/61iFEj2yyKaAfN5Ixiy/hwtzW9Obw=;
        b=h39DLz8soxyWLl77uDx3K4QpRE7IRToOk3aqcGIXZHQoeUhS3Tb12lnPuuOyqZSKvm
         1CjcNdWlz3t/BcvFW36yiY14eaOEwZkXWnLmgcVuRq6XGWowkeMEuKVHeqLY2PlJyeBi
         aiSfPP9cF6n4zZe6lAKJfpaznvtpCAh66vEcVl/QdyIgcKnUmGnmimKhHKt54bQIznLR
         FO8QT4rZfSaEF8JnE6TXVA7KEw9+E4oMAq2o5X1HnR4TGu/dsb5rV1z6rAmzxaIM5w/I
         4fKGVnqTvvhHs5Y6ed9U+f9+38e42/vVORW+FGb2EZIObK5kFC7JCCjTi2aWoZTvyIRA
         7oqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312544; x=1797917344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=flmS+S6mZAauN/61iFEj2yyKaAfN5Ixiy/hwtzW9Obw=;
        b=k5WiNN+mHUQoIeomt7rdoAUc9MvYqLHapQYRlYCWVuu5ris0tb4JgTfuucxtatGfXa
         g/hnm+KcnGKflWTiP8QY1hKPFMl+aNqJdtbaWM7umqxWTJqItuTNO29gaLKKTsHkXufv
         T9f3kskCkoESOE0LkYjMViM/PRxTV21nlYZHgkd6evPXaL5+iqmjs5hft1c8qQkkmvHX
         Vmnvflzn9Fwa5oxr1ODfI3LasV10dF/mf5+OFS4RE5/k+0tmnuhUUkBLmyeKYL6HxCKA
         Y1l/k/+G8h8M7fi058WwNNB0DjnOwLglHlAFG73tpVcEcABBRE17xdyK8RroKRz+apyq
         mLLg==
X-Gm-Message-State: AB4q+uHdQSBVolDf3UThNIGrSjDHtxsSl/aOWzuNopOL792giFfAVT1p
	fHBoMo+BdaZBHPS89HnOUkNeJAluTKr8ClM+94HS0VDCG3GevszoBjKv
X-Gm-Gg: AZFdTZfAdpplqJ+GYCNbW0qYlYwS0pLsr0IALhHpACIi8QLKxETTVPk1soIKjws9jWE
	JTVpprDBGbhgiaV7c5iL9H3u1Nn30JsovG+jLrbf7+knBuCFhY07xFVSQjhWNps0yVWgueub01b
	9T8PJGWpLtCG4g4DM+4aXRGKQfm/6xwMuGCG5b7iJfN7+IQ1kivpLoJup7/bZITteVIXUg9voXS
	C9EbQBQHOBR4aQKRVmBbPf82VrHDKkSdhAfgiji0jfA/oO7V0NZ+77sZaXgMoUE9ybi3X6gztmD
	aEvGz8AsFxfvKOgrXvh4LqfMi87n59XSyQbxxqaJz3Mvr6zy382tnddcDE19IATQi0u0xXduVU6
	tcHI1vtenRfvsZUro4onIOrD+VoQZlgDJLqIGyWM9unlsdW1tLYS7uROcntWhNEEvr0n5z7QQET
	ASKdCXLVdUv7P9pHF+hnP/r5LfBIS1S8xO/FOm5VufX4cQrrIu/3WTxgQy8dimAadwUfIWeast5
	tR7iWWJWDx2oYLRmRyi8O8jUZDyEwoY4A2CkpP+0ozqZHUiIAYAhMLJSoBEKBGuo4/AuYUfc/om
	hiytwsV6/kvDNzyn2icBfRr9SAu8o82iG8xEjthaMvrBpylH5zAPxcHBahj+XhukpE9Jf/Tapqp
	AtL3bKnCFPbcXY++s3V7WuLz6hK1Ba8HDHuuaFQ==
X-Received: by 2002:a05:6a00:148c:b0:882:7bed:3b3b with SMTP id d2e1a72fcca58-8e9e9c01a36mr6652495b3a.36.1797312543720;
        Mon, 14 Dec 2026 21:29:03 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b61f2sm645371b3a.40.2026.12.14.21.29.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 21:29:03 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: mst@redhat.com,
	jasowangio@gmail.com
Cc: kvm@vger.kernel.org
Subject: [PATCH] vhost-net: return the descriptors of a failed TX batch
Date: Tue, 15 Dec 2026 13:28:59 +0800
Message-ID: <20261215052859.3959-1-flyingpeng@tencent.com>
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

When the batched sendmsg fails, vhost_tx_batch() frees the XDP pages
and resets done_idx, dropping the heads it had collected without adding
them to the used ring or discarding them. The guest never learns that
those buffers were consumed, so the TX queue loses descriptors until it
stops being refilled.

The single packet path returns descriptors on non-retryable errors the
same way, by falling through to the code that marks them used.

Fixes: 3c4cea8fa7f7 ("vhost_net: fix OoB on sendmsg() failure.")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 drivers/vhost/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 0be4192..df4896f 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -523,8 +523,10 @@ static void vhost_tx_batch(struct vhost_net *net,
 		for (i = 0; i < nvq->batched_xdp; ++i)
 			put_page(virt_to_head_page(nvq->xdp[i].data));
 		nvq->batched_xdp = 0;
-		nvq->done_idx = 0;
-		return;
+		/*
+		 * The packets were not sent, but the descriptors are
+		 * consumed: return them to the guest as used below.
+		 */
 	}
 
 signal_used:
-- 
2.43.7

