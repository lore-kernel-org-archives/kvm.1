Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824530;
	b=16x21Qsx//uJ3E/FRaNGUVZ/cBrOlfCw0zmUF6z1shhiNXN4NqqAxKNCt+WpyXMJUWTI
	 SDONSY4tSlyPAsT7c0M0+YeiN1UFuw1YLwvAzIZZ45q4xmtMg5ktyuUM529I8TdSWVM13
	 iPYNm4dy8Oyl8A+JFitsOA/8W6G2AT9ySwCsxD2yCSK2rp6x8b7JmR3Pche3gRMK+lDkY
	 1mYmltTzFaW55vx8Ic7coTgECawvz3XIZNa4B5qCmRl+8CW9pVpfCoKkjxe2NKr3CsD3O
	 PjGBVty8fvrN+36hio5LJg8UVmI8F+P/9GhOuBUBPv1GOCec9xA2puUUO6ZRaqlOZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824530;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AuCsEoYxty7okMPBF4e2OmHHjIFFzhUr3y7T4ZxZKYg=;
	b=eQBRRKX1Z3CvX6E9GSS744QSBOg/deAVA8lvChnPiqnO5UCRVOPYZ2fF5eM56PHci6TU
	 +zVuSLxFr9M0pROQzr+0HJY8uAwSZNTGjKno6qTHwfAt5wLLebICg3T5WXEa6yUm/Cf6L
	 BfBdmVZgL1IkYbftEfew4fNyP8QN617xgJ+sWz9id3GOzGt5MwvZhsNsFOGC4WEqDryau
	 BhszjKM1KM7Mmkee32/YTtD1d8ezr4Ur3SRqCZUhRDXvzTMkoGEstrTefKQInlQ3HD92K
	 BFigs0YMh0WgpO7/mOAVhwjXrz9qq7GYuYunOPfIcolNCh3FbkGp6ne3cJAaMViR9jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DdAaRMQT;
	arc=none smtp.remote-ip=91.218.175.162
Received: from mta0.migadu.com (out-162.mta0.migadu.com [91.218.175.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58305606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58305606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DdAaRMQT
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=q3d7JGWF1zfzno//7G2dul9TNgSEiSBVtgl2vKND/VI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797824527; v=1; x=1798429327;
 b=DdAaRMQTDhzxEGvOC9zv+TbEbul8Wo/QO7BZbt0wvoAjfe5HudDIIEGGdPPjMEPFbw+vzYc+
 ygxh5P8eQLtkvLut6EVjRsqNjHuct/R09fmDGDZMolnv6fHSR4gMnT4iiOK6Ea/B694TmKAAYVM
 Edh2cRNtfdv0p3P0F6/ocp8g=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 36878adea34beef1;
	Mon, 21 Dec 2026 03:42:07 +0000
X-Mizu-Trace-ID: 36878adea34beef1
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
Date: Sun, 20 Dec 2026 22:42:01 -0500
Message-ID: <20261221034201.3484251-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179782335112.43049.1273559409760489423@gmail.com>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev> <179782335112.43049.1273559409760489423@gmail.com>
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

On Mon, 21 Dec 2026 11:22:31 +0800, Yaohan Li wrote:
> It would be helpful to explicitly mention that vhost-net initializes
> the device with use_worker=true, which ensures that the synchronous
> worker cleanup provides the required grace period.

Agreed. vhost_workers_free() returns before the grace period when
use_worker is false, so the patch relies on vhost_net_open() passing
true to vhost_dev_init(). I will say so in the next version.

> Have you also verified the existing teardown regression tests with
> zerocopy TX enabled under KASAN, in addition to the close latency
> measurements?

Yes, on a KASAN kernel with vhost_net.experimental_zcopytx=1. A test
program queues 16 TX packets on vhost-net over a multiqueue IFF_NAPI
tap whose traffic the host forwards to a dummy device with 20 ms of
netem delay, so the zerocopy skbs are still in flight when the vhost
fd is closed. A second thread detaches the tap queue with
TUNSETQUEUE/IFF_DETACH_QUEUE at a random point, so tun_queue_purge()
completes zerocopy skbs on that thread as in the scenario of
803b45f83129. A test-only udelay after the ubufs reference is dropped
in vhost_zerocopy_complete() widens the window, much like your
fault-injection module.

The last row passes sync=false to vhost_dev_cleanup() on top of this
patch, leaving no grace period at all, to show that the test reaches
the race:

  kernel                 closes  callbacks  on detaching thread  KASAN reports
  v7.4                      300       4795                 1308              0
  this patch               1800      28758                 7635              0
  this patch, sync=false    300       4791                  541             80

The reports in the last row are use-after-free in vhost_poll_queue()
and vhost_vq_work_queue(), called from vhost_zerocopy_complete() under
skb_queue_purge_reason() on the detaching thread.

Thanks,
Qiliang
