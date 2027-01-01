Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832813;
	b=GvL1t9VwR0334YOdMG4OPe0FfuSvVNVOq1BOQ3KXO+J+M+79Q2rsIOSEfwliNkQyyDwn
	 ptltKjYMQpMaWX3mny9bmlhQHCmDHIN0EhDQSS5Yat4m56/0MDU85Utq/K+o4/1yEcE5E
	 4b4e39uwxG/04NE3PU78dTuy8fisOUSm6N+ZJXZ+GuMhrmyIE4g05ojhjtMsAOTOga2S8
	 ackhohBdHXvd1KJmmEYqlnOz/Z8sRXP4WOEgQ6Hl6ZHRvTCkgxpaVpGvpnJkq/5LVDI2X
	 BGy1vaA+o+E7edUp0H4YmbQ25zFPqnU0RQn+QKwwkoOEQ5IMqUkTtHJsqlx9ITdHRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
	b=S+/iSMQIx4i4IyXkImQby82lNTFW2gqNDY5SJlDCx6qlY+s8ARz2pqHoHKzc10bo219Y
	 Bu+6TeS+uy9NkIG4DnJdBAQnAOOwfW264Iv/NJhbZilvfbtJjmx8AG5TVZH5HbpQkH307
	 KxiWqN1QjDNtOoRq08/PplaY/g05DmYO95P7Aeo0JvcQAQjNArcltIqjA525wrKQpFInX
	 ceBg5DcXlTbRkFBPrqEmA+nR6Yox2tHhEyN6UVMatCJ5goU33lcub23mZbYr5JGxfGduy
	 /K778JgTuvR3YuFpk0JEiaEE3Lx5+JYXkjzX+Cgi2xb83c39Rb3hanuPX6nNfbdMT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xCS4An//";
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C039B606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 19:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C039B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCS4An//
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso69617301fa.3
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 11:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832811; x=1799437611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=xCS4An//sjac9bEL3LcCR34k86aeaHJgut9ZGAaSbxVuOY820oGHxjGLkwTpxDGrIP
         h1QJMgHz2jSZqlf6rlhlV3VetM26eRmaPX4SQWMFjaz32aqwuqWcmpozK2LjVi5wRSN7
         c2S0CJ+eu8aoVPiyxKmBhJztpLLXS6i3HR7yLnVqEp8aiN6ixqLozlNJm4S8FdgVX7va
         EuIWe7cf34KPGzvKviyJeXdUtORYwbKQRYCMTiiKRJpGwE+4znn11ll0pdmQtOb4CJx8
         S4AXsdj24VcmKk4DwR/ftidP1juu1CkN+xJaCY7vzuUZmabLUberw85eM26YM0/GslU8
         dl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832811; x=1799437611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=Ud7v/dijBplDBJcxEOITlQF6BQSZ1Pct+xf4t7hGeDsULRE3qNo5eq0N526AIrXPp1
         yEa8AMAKLip8h2fjYlvP6VaIjbaIX8ux6saq3wZubqY9YKt11+itnwrJVVRagjXY3EuR
         /4z5AemqTbFqPDzwjHOKE1tjL9BWwvAXI8fJAgQgJckUeNVXm8wz8vhoNXu7MmWuWKQx
         JXlSbxBnmgMnTUasz4IVIWarQOhgvXcKbeeUQ4mQER0VKRxlGETsvPFWtP5xmDzDzjoJ
         //3TdOzCMhmv2rCAYA3EyLW1I6M20OG5h2LqM5iwjYLGcezYTiI4Nau+LopPO391PQGe
         YukQ==
X-Forwarded-Encrypted: i=1; AL+hErGS+d+ZJMCtTysfM0qdrUdEb6j8V8hv9SLbgQTK91GYvT7xieqs1p07+PDda9exw8+jvhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDb6mPu4uORb7LVfK8RsqtaV+L8S9ZmuSgxdh03RcNfoE7f61J
	HHP23ibO7efj6yM+7UJhnl/w/tnuySrXeFT2PYV31LAygxcfHxGQbOpP
X-Gm-Gg: AZFdTZc0a6//WLSuHhqYYUdMtEAMTOnEZJ+dhFy5SkBMCWN9TT7qF4V+2MpfhrIyDSG
	sRpUZPB7XhKV7weJGd244A23l6fDx+jU9/ZabzmuSS+lPH2y8EdyHQVKl2otSoJ8yhRgzmcfcDp
	hrgSnwar+mN9g/R60OoK5yCBb25xAI+k9HgaGYUDt4tgSkKYVbjzLJ6YZEvebyrVIweOeuyVnAp
	wyCHSwnlAzAdlPlK2RYjAAqr+sU1C8JezlDnk/Y5L5dzkTzINpsBNdh4Lymy/8bZzOA7U0L2TsT
	mhTOfdTDiJOpBze464ixsBAZgPQ9RhnyX2eWUn7TkbqqpDmC+iIkheRHU1KLUJXXd2sD8UIc7yq
	1d+ugBv/3lqW/j5h31B+3LDzQ9U0wEUbZnz2xO4O9y+y3Kc1vGondW7gCSm8TnHlcQp94kYS3gA
	l1JV8is0rrjYn1RM9BBBKu2D8d8MntNIilOoFG3+WIyIYccAKG3x6rpmvjYVPO9rR9ZSLjCB6nf
	TBuzIMuiF/GE4kMcCyrWncwyG1h9yj/OaoJThfReMaSp8R75Mry7llk1hdSYV6G5jol9m9rwq+6
	LkdU5caJgwqIUkPP3Y0ENmKDJYhQOmqzmVwQ9ilKBF5273r9iQU5x6BVNDEHzEpyVX49BFrIHG5
	gWQa1u6GMRJzuROo2mRBk+domPm2+QtviTaKoaYn/Wt0hsBkQhaFflHP3sOh/VTNKRyw=
X-Received: by 2002:ac2:51d6:0:b0:5c5:7a60:92ae with SMTP id 2adb3069b0e04-5c5a3d2fc3fmr6467953e87.43.1798832810846;
        Fri, 01 Jan 2027 11:46:50 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:49 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 1/8] xsk: remove DMA requirement on xsk_pool
Date: Fri,  1 Jan 2027 21:45:31 +0200
Message-ID: <20270101194538.934666-2-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Software devices like tun access UMEM without any DMA mappings.
pool->dma_pages requirement prevents such devices from supporting AF_XDP
zerocopy mode.

Remove this check and leave DMA mapping to the driver.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

Instead of having an exception for software devices, to me it seems like
having DMA setup is the driver's responsibility and this check is
redundant. But I may be missing something, if so - please let me know.

There also was a conversation about this on the 2024 thread but it was
left undecided. Link:
    https://lore.kernel.org/netdev/75b6f7686c03519a1aaeb461618070747890143b.camel@redhat.com/
---
 net/xdp/xsk_buff_pool.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..36e5985f25a0 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -262,17 +262,10 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	if (err)
 		goto err_unreg_pool;
 
-	if (!pool->dma_pages) {
-		WARN(1, "Driver did not DMA map zero-copy buffers");
-		err = -EINVAL;
-		goto err_unreg_xsk;
-	}
 	pool->umem->zc = true;
 	pool->xdp_zc_max_segs = netdev->xdp_zc_max_segs;
 	return 0;
 
-err_unreg_xsk:
-	xp_disable_drv_zc(pool);
 err_unreg_pool:
 	if (!force_zc)
 		err = 0; /* fallback to copy mode */
-- 
2.43.0

