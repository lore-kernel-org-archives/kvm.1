Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832804;
	b=Uo1Xl6yj6+ttbmNAcsE4MntkfJE1LmfbI/5Ys9mGu4aQQnSLUOVVvt1sm6ttFG/RDPNK
	 2aGMr8bRkdTlaGtVNA8OWti6FGdJ7tkL8wptudEiXrsXKUmNGf9+0xWG9n8asJFHSEPG0
	 5QL4ZxF9j0fc+YEwOZWOLd+O6LmnBvcbXRkpKT0CetaMbzux4oyzfsNSnRzkHZ4PtWwdo
	 uEGjjtis99ze5Nuy+LfWlmFs6emezYn6p7eLBH1bxa0om3HEbVXB50ReE5r6r3Qo3q6Tk
	 xlafzRboKuPRq4kywVwh927H5aaNGPiFCtpjAMt19Byc2/mE6eNnK/Hszl2vwqJJbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
	b=F+sgCx5dmcTiNwRHd2fVRPAbbL+5KKl0jY0vBsCdZfJikfOVixMQ0OMab2Ur3R5Lgrx7
	 dBbzxRxSaa9lpi86qidu/dwpr0YaIRPPYqopEtLUYdusHCcnZD+AvNLycwQ7G4mj5NZgW
	 pX2UuaayPSyjS+mT8l9nli46CkwoR6E+dBxmIdVfnPWfRUunvG3/Vku0/iWr8WpZmue03
	 2G/Mc1TGswOuxa/KCxc74sz9oWD6bJawnuTw5gmdG0YIlNixcXOMakTG8wQowbta9xRDQ
	 jB0UgYO8ZwB6JLP7bZYQPKBQRnaleJCypb9hcytbk0GH1/iaHeuk2kxpQX3cijS8STg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdklXVUo;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA949606A683
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 19:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA949606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdklXVUo
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c9d325d1so6461409e87.1
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 11:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832802; x=1799437602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=rdklXVUoc0XRY7Lbi7TxbS8fRHm7Nuh3BXg1tLEHNciI4+esOxi9mvFprxgEZdE9hA
         NT4M7l+hwEsUUspOlf+PaJDWKyhSJUuXfph9pakFdNzxI/YOCCuBr5U1ssJIZnMv+4/Q
         k4X32SK+6XMQC6mvXsu/uyoxFNPIZR7JaMMk2Fl5U4LqL6jL/VO4KYuxV/Avi5pa/3T6
         xtmR/niNTSJarZfUagFSZEd4NJMh7l6X+zRWum1U+jeQH0HPI369sJ6L8D4h2fC+YF1C
         uoejfrAc+tE8vGQRpAVdHMGsd3lsq87/gRjtvU0ag0jsa5IpO4ZWo+SHVfL9GvKECtCh
         /YZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832802; x=1799437602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jy5y1orXpVgPrdNRGe7KGNjnteMP2ViHfEQ4ZLoxr30=;
        b=Nh2Ia9N80IWtcohZJ7KvyLefFBclAc4/XwSwRAOFbjsK2WV6hwVvFRrjCTWroaHq8x
         aN4XvdiQIVO+m6DzF7RC9An5+HOEg8YKHNFjXtrwS9NpABd0GWImvL/c7v2hlLBIBiiS
         A9jFSCSIIYaO/awziiH6MkFTMm0Z/qu55kfAQ/0O+oGnB9dzcapd5QZVigGSpD4txFrh
         jH0RPXAyfXZ8C8Abj1RPmgz7uNCsAz853H9ch/WjNoDPWkeQhhwbaHvXl6HHgQSVea2R
         VgM/spb3zClbFENK7tF6rNvKKqeiEq9FatZjgO56CDNccUw+0YfWNivMPilc0laQYdeB
         wJGw==
X-Forwarded-Encrypted: i=1; AL+hErFauYA+1PDMZbHhfJBIiagOf8zyvw7Q70Hnyw9Amsdy5ZKnOindlzZ7IbyRVLiHWUxmRd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMNsVOiHfNTLg34XPCTZJl0MnFF1Mah2byD8mK1XR18QJQYA3c
	UqRSl9M4naiXTWZ6ik1992OhuU6rvsINrG6vogdE19CkKJNMY1CH7OtW
X-Gm-Gg: AZFdTZeeDmYqwZrDl6ltFIV53Qfrtl0ElRbcUoqxplrZ3I8i8Bn2E+1nPKoUPCoamvF
	qr7CMNM+VGa434YQCf1ZGdAhdjTMQjWOPcVVckmFQuv2WFm49mKUi4mmIQ7wZbGJRL4LZu+qh4W
	NoDBlK0MdbFn6d06PCOR7eb6FA6diclqGSlcR1Pdo32bGhD6lfe8JcktUFPs+9OZsSya54Bu+kg
	g3ROtfE54HoKlAl3RROUb5a6P5eF3wkTnEbsyv3mU7e9lJ21PHuyA6Yp7joUWPDavAlz+/uN1bj
	+JVEJyoxCnYnhDYJPgbqf0doVOnjUhhLlnoJhKJmJlG6E6NqaYcpD7GEGBWnN+thV5pW0f/Bty9
	SUL45nbuVGAmQRS1z8d9Asy3jcLB3wiFJxV4st6McWnALGIbuftFoN9i+Q8Dncpq2ATfAUo3EgK
	BsU2u+rLavRNFSf3WrG2IVYntWIyBQPnijXcGbMEVmr2dF6YW4YRyO1I7cjag4kecWFXB1/0IRI
	bU5xPR4dAyksg4mWHFi029nSdVZ4vT/LUGUGpuBqLLRNWK0wfQYL3meUrC9dGq/5bvsjX4jtJnn
	ZDnhCXLojmSU6mqQUmV4r4XTzWipS+p7UJ5dMxTBmE5aDbuAV/jP7p0efjDehb/+AFZD1X+UiHa
	l6NWWAPw+vztakY3THjslOUhxc/GLierzbBGZT4rTwLV8aQjrPd4Jk65KhCf28NyJwUA=
X-Received: by 2002:a05:6512:110f:b0:5c5:51ef:285b with SMTP id 2adb3069b0e04-5c5a3ae519cmr7253480e87.4.1798832801597;
        Fri, 01 Jan 2027 11:46:41 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:39 -0800 (PST)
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
Subject: [RFC PATCH net-next 0/8] tun: add AF_XDP TX zerocopy support for tap
Date: Fri,  1 Jan 2027 21:45:30 +0200
Message-ID: <20270101194538.934666-1-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series implements AF_XDP zerocopy support for the tap driver. Some
inspiration was taken from an old patch (and comments on it) by
Yunjian Wang <wangyunjian@huawei.com>.
Link to the patch:
    https://lore.kernel.org/netdev/1709118356-133960-1-git-send-email-wangyunjian@huawei.com/

Performance testing was done on an AMD Ryzen 5 5600X host running
Linux 7.4.0-rc7+ and QEMU 8.2.2. The guest ran Linux 6.8.0-155-generic
with two vCPUs and a single virtio_net queue pair.

The host ran xdpsock with the following flags:

    `xdpsock --txonly -i <IFACE> -s {64|512|1024} -b <BATCH_SIZE>
                -N {-z|-c} -d 13`

The guest ran `xdp-bench <IFACE> drop` to measure pure
throughput.

For single-packet batches, zerocopy improves throughput by up to 278%.
For batch sizes of 32 and above, the improvement ranges from 28% to 44%.

Zerocopy throughput remains relatively insensitive to batch size
across all tested packet sizes.

Full benchmark result table in Mpps:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.82 | 3.02 | +266% | 0.79 | 2.97 | +278% | 0.76 | 2.86 | +277% |
|     8 | 2.03 | 3.00 |  +48% | 1.88 | 2.96 |  +57% | 1.70 | 2.85 |  +67% |
|    16 | 2.09 | 2.97 |  +42% | 2.06 | 2.96 |  +44% | 1.93 | 2.85 |  +48% |
|    32 | 2.20 | 2.96 |  +35% | 2.13 | 2.95 |  +39% | 2.00 | 2.86 |  +43% |
|    64 | 2.22 | 2.88 |  +30% | 2.12 | 2.96 |  +39% | 2.00 | 2.85 |  +43% |
|   128 | 2.17 | 2.77 |  +28% | 2.13 | 2.96 |  +39% | 1.99 | 2.86 |  +44% |
|   256 | 2.16 | 2.95 |  +36% | 2.13 | 2.97 |  +39% | 2.00 | 2.86 |  +43% |
+-------+------+------+-------+------+------+-------+------+------+-------+

Janis Edvarts Lacis (8):
  xsk: remove DMA requirement on xsk_pool
  net: add NETDEV_XSK_POOL_DISABLE notification
  tun: prepare for xdp descriptors in the ring
  tun: add XSK descriptor consumption and completion
  tun: add XSK pool management
  tun: retry XSK TX when ring space becomes available
  vhost_net: drop xdp descriptors on pool disable
  tun: advertise XSK zerocopy

 drivers/net/tun.c         | 434 +++++++++++++++++++++++++++++++++++++-
 drivers/vhost/net.c       |  81 ++++++-
 include/linux/if_tun.h    |  50 ++++-
 include/linux/netdevice.h |   1 +
 net/core/dev.c            |   2 +-
 net/core/lock_debug.c     |   1 +
 net/xdp/xsk_buff_pool.c   |   7 -
 7 files changed, 559 insertions(+), 17 deletions(-)

-- 
2.43.0

