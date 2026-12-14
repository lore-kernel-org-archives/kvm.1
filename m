Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251672;
	b=Lak+8Lb/IGNUxbe5iemp/O9JGnt4HU6KE165mwuYgbZKDUi8amiLSQqkZvAuYh1QvU8E
	 2A6PGrkT8dB2SVEJ7wayCVgcjIDeOSOz5lO+p1Q1aRxauqSfSeDE4cTJGWhViMldNkx+2
	 +KKNbXXcpG05wpkmNOji35sxQoqmIUJm2Qh4VSic1ezLOYFhWIoGE4GJcoClVYnV2UDEO
	 Wx8DIjkCnBBAE/U1So++pucbD3SOOwnwgubqirHBcsIhIBq1yhxafFEvFMcWaU8afi1R7
	 WOcvZXOpUPW2GvT/u7LzZlIQfXZQiijydZura8Bbk40Y5BBzGQyZ5FBuI1SiebBRZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZfrSIjNkMeaNBGcd1Izxh6hRIEfhO0gj4taFLpSvsFc=;
	b=Wf8QESh6vCNpTfF5uwyXa8we8T8UvmZbJ3ExZ8gG5eyFKP0h0xtdMnPUpUP+0CnAU7mG
	 goWa2r+hNeIEgI0kwwYAhFf7CuzpxKqMAM2Imm+5cjYOKb2XttKT9nmZK7I4ayCy7AoZa
	 /iKUa5vNdSmc/YSUbun4GTczlO4DqPJPxTMLjoON82XwZJCijmfBPa3hLjnpqGaXSEpfR
	 nvu3bAN8kvWm1uD+fdL24wIlIuec/6wHHwyoGt3Hm9xMwJueaq3C0JkPcNLNV+ZEb54jG
	 uAmJ8iE4wHlvIJIyTbNtejcL+yK9FiM8OpiRt5LrGSgL5430TeOPKJ+pU91ySA97j3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLwgLDft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D07D606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 12:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLwgLDft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4745E1F00936;
	Mon, 14 Dec 2026 12:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251672;
	bh=ZfrSIjNkMeaNBGcd1Izxh6hRIEfhO0gj4taFLpSvsFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gLwgLDftLBAzofO9pzTDT6f5ZNOb89egwYcxIN84DTPoQceAU3yQAe5g1QRBWaLkN
	 26FPhNxwaS93YDI8bCETemTCXE+M3xADTVmmFnyoHF5Ae3VOSO8jRkdmTM9a9VLGKD
	 IcdZ/QYVpupF36WKgF5Zy/d9392u1ZQP+ctL3wgx7EsluAJSMXUZY0TXDE/kG2nl2o
	 YSxO1HkvhPJcB94OGbYEVb0/CE4AUHT70hbQ+Gtiprm9GD/RUvfabsH6b0ShkXS6Ty
	 VlhDnOn0uItkr/M5FMqX96li/3X5c/LyxsbSWVhXimJZWjpsvijruh+m6eVGYZzNxu
	 IiFNp8W0S6yZA==
Message-ID: <sashiko-outbox-268527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-net: free the zerocopy ubufs reference when a vq
 is reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Hao" <flyingpenghao@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214122735.80839-1-flyingpeng@tencent.com>
References: <20261214122735.80839-1-flyingpeng@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 12:34:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vhost-net: wrong Fixes commit fe729a57c8d8 instead of
  c38e39c378f4
--

commit 37fa40b41e62783188eb5fef93712eff348bd196
Author: Peng Hao <flyingpenghao@gmail.com>

> vhost-net: free the zerocopy ubufs reference when a vq is reset
>
> vhost_net_vq_reset() clears nvq->ubufs without dropping the reference
> taken vhost_net_ubuf_alloc(), so the counter is leaked and can never
> be freed afterwards: the only free is in vhost_net_set_backend(), which
> is not reached again once the device is being torn down.
>
> Both callers, vhost_net_release() and vhost_net_reset_owner(), run
> vhost_net_flush() first, which brings the TX refcount back to 1, so the
> put completes without blocking.
>
> Reachable with experimental_zcopytx=3D1, a zerocopy backend and a VMM that
> exits or resets the device without setting the backend to -1 first, e.g.
> when it is killed.
>
> Fixes: fe729a57c8d8 ("vhost-net: Cleanup vhost_ubuf and vhost_zcopy")
> Signed-off-by: Peng Hao <flyingpeng@tencent.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?

Commit fe729a57c8d8 ("vhost-net: Cleanup vhost_ubuf and vhost_zcopy") only
renamed helpers and made them static.

The leak was introduced by c38e39c378f4 ("vhost-net: fix use-after-free in
vhost_net_flush"), which stopped freeing ubufs in
vhost_net_ubuf_put_and_wait() without freeing them in vhost_net_vq_reset().

Should this be:

  Fixes: c38e39c378f4 ("vhost-net: fix use-after-free in vhost_net_flush")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214122735.8083=
9-1-flyingpeng@tencent.com?part=3D1
