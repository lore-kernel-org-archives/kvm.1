Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832831;
	b=3iCN7J3mqSGCO9Fn6v9TbEia7FlC4z0HxXXR2uBvOjrDP1TtTpCHAWq4TIs7OrfcL/zO
	 8grBBfp/0OuRa/g8ehgfDXzTe3PXPMUrRPJb2RtB33/A0CBXRfVvInOJNQAajPfv3uOcd
	 B8kzrN2oATDxAwAP6nXlIpYtpUdsfhrY+HO7nlnNWoEwqZ29Lv/gRKUCmh9qOMAflW6El
	 oQpkRxOr1solaTW/PG/NwJ1v+vDx+lTqLnZb/kVOeQlNMTD8ogg6AHvOYvVeyhaHHTWf1
	 pkynlFT7amTO5Q1SN0o5dqSIxwstQWZiRj7Dm3JBxlOG8bbzunsuQIJCh2dkCJ4NK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
	b=r6x4JgRnWVvnLxbA6Tlg5rmp3p79nw/JlvQM+hFqM91pEm3zSKJ89Tzi/+ylMHVmxCT9
	 eH3+5zpVupBBRPiY8wPjtCfjJQDttC5Nzdax3abzieAmWHsQUjcbQVlVTGOEEWmJi2s2T
	 YK/JVHKOy/DzBoDKgsbfEHuBoUi1nCIjxASMMbo8hYxLDNn7bNXp2o12V32FKT8XziS4h
	 BjwWgYryJOtR2NNdg9AKC/XAqEaqGZaEnFFE3onuIv45cnU9uhiKZGIrLZsVY+OVm8lvg
	 vl/F5jcyAf+gf129NUPiGCPy/Aa4V12VmFMjFGuEbr31FvtTd2ZtjCfvqs94+RB2SGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3TBUvNZ;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F44606A686
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 19:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F44606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3TBUvNZ
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so5406832e87.1
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 11:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832829; x=1799437629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=t3TBUvNZt4F15Hf0PiaeSU+Nr5p8mwKc8mFDWETXN9sJLdvHDTDkpcrXtB6DgawZwj
         46wG3Pro+Hqb79QN8n4ydIo3Rx7d/KT43jE7BkMPPuHfbvd8k6PBwUPc5J5BxMg77lBR
         /VNFlHAY5t+hpZsH7p6/kd27tkyDXYb96oN6+zzc+smnm4pPr49yS18FqaGfHBnWBsR4
         43UnWGprSbVCeJYdWqyW07KeOEp/t2Gjsu10eAsVJGcAnfEDIlNGKez+oUX+wa5k6vtS
         19v9yIquoo11okb4Nj/w57pfXnUnQIBmuj8oCwXBOHD0248s/q6rWuWZthn6zMhN9kXy
         O6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832829; x=1799437629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=uuZHTw4YJwlMxYUWEmpZxoVoHeNR6TeswNhUot8025vQxw2bpNl8pCYK3Joy3L/FLJ
         Lct4EgO2i8y1cq2N2y7wUgD/KDwnJWA2QwyxrsTimtyhDJdv1MlS0dkM5Z7rVXMdev4+
         JWmguPldpfCc7HMW1JQ1JopBT5Tg62l1m/w1W/VqylzmDEFM7LWURqD2ayEmQMplY25a
         IrSvcqVNry4PVOKSvrHdM6Pw07ob0u0+3Ix05a8Jh5Djt9yozSj7imXaehKLSGkn98jo
         f9ERdmK2Nac7kLnHDuPmbSa5e0Eae0WRnBkFiKO9mF8np85ZyoqT2+qqlLwiuEzISyua
         gjhA==
X-Forwarded-Encrypted: i=1; AL+hErGiO/RcqWLUwzEVo/iNj1Qyzmlh4aqvYEc8/9wMRPuI7Mc/gPc0e/vFHFE6qZ/ugKDi8zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHWcXF4R8+HIZPU8ew+fcWJcC0J2niNe8k58Iu5qUJJ3qaO0hM
	FOhTcrROUq+UQR1CbDVd4TMaHHkFolVSe/HJr2/oazuMvTsvczNqD0gQ
X-Gm-Gg: AZFdTZcfrogr+gj759YmZ67AGCct4d1J9DTzfhMvHavZmHuPzShWIyXJklfAXy3J2MP
	Qm+hKgDhFHF0M0eA0bGR4CSJBaw2mz8253wfMUpApg5JDnpmhBSMSpLhfP6AanfbqxuIBkCOs/b
	33IMTIRVtRANumGj6GTs895+uBDTrAcZnK5EFLzWxypirgG4K/HSMKgl16Ob5eWF4PXkY9wO7p7
	sDr5WRJWGXlGepArMsXsbpBR4KejNpUnl0BggLRU52V50MqtftWot9ae9WwAA7Pf92pUjQW6Wyt
	fCwTd5BHHxZaJbPPrX03WJ1zHKNEwVV9+/W/E+h3ZMji7upwDgCgUnT0Wv70arTvxjRX56FTIKx
	nkCEzFhnrEhcM+fdjnSozmdGK+B17hfm4l7f+4GXMHYGVYA4MCnFuMRj9dGCoa0cVyrp92HDd8o
	PoYj4GBOFptJUxS2mgSBiSGBV3PeU3UNZuUts1jhTc5X2nQDrN3yOHmWhp6+0vmoZ542cfYOxec
	H2c8ynBZ+2IEdAuCRt5YUO//rk+PI2gxQV2G7nxCk2ODOXKR9qV1QZh0Ep2W1iBjaI62zMbXUb9
	/1AAk0PX2oS8WIInJxSr0MdfZaGjTRwcrYQz/GTrpIpj/A4MYWrcRpNUkLdbwKUHb25yyX6ZhsI
	7ZGiC6dNeTlDgk1MtK4x0bvj1aJlv69mhu3CAxEY96RQVGPXbSnMgGS4vulD40k/qe66OT2XrtO
	+d4PPyyaWDY6tL
X-Received: by 2002:a05:6512:304b:b0:5c7:8b41:330e with SMTP id 2adb3069b0e04-5c78b41341bmr395906e87.37.1798832829310;
        Fri, 01 Jan 2027 11:47:09 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:08 -0800 (PST)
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
Subject: [RFC PATCH net-next 8/8] tun: advertise XSK zerocopy
Date: Fri,  1 Jan 2027 21:45:38 +0200
Message-ID: <20270101194538.934666-9-janislacis06@gmail.com>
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

With AF_XDP TX zerocopy and pool teardown handling in place,
advertise NETDEV_XDP_ACT_XSK_ZEROCOPY on tap devices to allow
AF_XDP sockets to bind in zerocopy mode.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

TAP currently supports zerocopy only for TX. An RX only or
bidirectional socket can bind with XDP_ZEROCOPY and report
XDP_OPTIONS_ZEROCOPY even though XSKMAP redirects still copy
received packets into UMEM.

I am not really sure how to ensure that only TX can use zerocopy.
---
 drivers/net/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 0fee4f027010..f611f134e668 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1780,7 +1780,8 @@ static void tun_net_initialize(struct net_device *dev)
 		/* Currently tun does not support XDP, only tap does. */
 		dev->xdp_features = NETDEV_XDP_ACT_BASIC |
 				    NETDEV_XDP_ACT_REDIRECT |
-				    NETDEV_XDP_ACT_NDO_XMIT;
+				    NETDEV_XDP_ACT_NDO_XMIT |
+				    NETDEV_XDP_ACT_XSK_ZEROCOPY;
 
 		break;
 	}
-- 
2.43.0

