Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833879;
	b=5X7JDzUYnnH/mnt9LWEU/0pJiM+a1pwd4y6RrAo7kMsxraeZ9LgzWhYMJVXy7jqwRHFE
	 AMbkqCqGouwryvJ1tolVkCM2hEJo4jgElaLK20ULCyntKLHr5mep+96Px+O8aZTZ989yy
	 T1xqeddnzXGNxJUnMeXQGbKj03rECQeV5sVL6vRQ3KOqnYgbEIhg4U2to0EnNaA/it2kV
	 J4jYBzxgF8jI1BQt1ZSo3A3Q5Ig1vrzr2q3e+HMYLCaRIF5butgmLBm4v71jp9AMaCkt1
	 dOzx9aRNaiE1S7KHl9qyoLhciaUWOf5EdPet7eBbNv/Dn3fE1TGViGJ/oebC9LdTmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833879;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MuFfOe2GYi6TVorjdtPfSTGlMCgDjyznAX/wsB6xan4=;
	b=1oye6pVNpuK1iFXtzYqKyUjJOPgG2e3flBILmx0HiMQ+mti41YP9Ls+5Tx5lMwd/2IOz
	 w7D0l7MrLzVVufxIoF/RUxnhigApTX++utx+kBQ+WHEJoZYGTW+KI+XszX0/3HEI4AG9w
	 FU3aqinzJz1fNpYAb5WVF/Y1/VOPSNKGWDokjdajufaS0v1CW84XxMoyiWhzW3DrsZkxH
	 ayZ+LP6cz2T4Ej9DXGPZZ1wfzU3uKBgXt8IKwm4fGrKDnK1q8h9uG0Ds/e2lubtxNgajT
	 TXbrLmAY1mRii6gD6Dd2bFcDiB/H5AIBDHi8PvztqOx+RiUgr/Mb/dfggrw7hT+GKiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U1cGnaNz;
	arc=none smtp.remote-ip=91.218.175.213
Received: from mta0.migadu.com (out-213.mta0.migadu.com [91.218.175.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5866D606A333
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 06:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5866D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U1cGnaNz
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MuFfOe2GYi6TVorjdtPfSTGlMCgDjyznAX/wsB6xan4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797833876; v=1; x=1798438676;
 b=U1cGnaNzF809RIiPnvOsuX/XdGSW8ebu0/xqhDn/B/JXjx9CaAHoIrAbCVfAycMNtrKyjkE8
 7gQrJrwOuOYC4YP2XurcSUFHPt17rirO/FbelyCELB/lVKgDoGey/uHXlM7X4Yo1uSXVwLAOz2f
 gMMuRg/VuE00Ox+yKvIuworI=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7e9a5346f838b6f0;
	Mon, 21 Dec 2026 06:17:56 +0000
X-Mizu-Trace-ID: 7e9a5346f838b6f0
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	shunsheng1218@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
Date: Mon, 21 Dec 2026 01:17:50 -0500
Message-ID: <20261221061750.960622-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OS3PR01MB1025147507253B221DFADC180E7592@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev> <OS3PR01MB1025147507253B221DFADC180E7592@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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

On Mon, 21 Dec 2026 06:11:41 +0000, Jiaming Fan wrote:
> This makes vhost-net depend on the grace period itself, not just on
> safe worker destruction.
>
> A small suggestion: can we document that guarantee in
> vhost_dev_cleanup()? To prevent someone from accidentally damaging it
> in the future

Agreed. The patch only notes the dependency in vhost_net_release(),
while the grace period itself is the synchronize_rcu() under "if (sync)"
in vhost_workers_free(), whose comment only mentions the lockless work
queuers and the vsock RESET_OWNER path.

v2 will add there that vhost-net also relies on it to cover the
zerocopy callbacks that dropped their last ubufs reference in
vhost_net_flush(), so that it is not dropped or deferred without
another way to wait for them.

Thanks,
Qiliang
