Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858342;
	b=BW/Ktga8UgFXNifT5ff3sN9tana8z1uFeYHQq5LZ6PHlgZ4BmoYRhqelgeJzT6ICkJpu
	 Xr1SXFo9UUWRk9nRMkufGrLpCnY9qlRPJaecyAIGhehvNWFdwBqKjjI65+ukV/pavV1QQ
	 SKVQdbM5tX3+56ezXbFqPfjlvvOug2nLsWsvqwPO6eDEP/7oWArRvHEuqFdZxK3EMcoB9
	 2fr3Qw3P2jQg6ZGc3KLdBGSNEkiNclw4E35dTEbSV5yTEPeBAm+F9jhE3b6Z8DccV5016
	 1rJoBAcedFAp3ZujBGCe/pPpSGutD+J6YHVY5EkaRK7JzohR7varCeCdnk9er+ZquUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858342;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=dxaVWFTzcUbxR2wobLaCsewoQrUAsWc/f8lLOikE1us=;
	b=A+/bLu6ee3cRILvAFq+zvXkzq61zbTt6Kg6U++Unnn/AkKGngh1UiZPwgjPQgifzDqFk
	 frd18Z6DU6YQMxVSByz9yVsCtwXgdGFiQtLIK0Ee4EhahtYdMIa3a6Nh/6iMWnQzxhGzr
	 vfRHeu9YqS2voX64LDif8xxDRkMzRIBooo6opnLRh+d/ermpjVOClTHGXfolNvoMp7kBt
	 fDYLxR4aE2UkgaS0hPpgRtn8TLaX3uJDyI2RdVWbZsP3a5tMoWSGxS9deM8sdKzinBhLD
	 jFxMw5Dr1Y2UmTouIn51WMifuk9OR0YvwAM6yZK9uUBs7umfqKDI613FzIPt7XIZgGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=WuP2ZDvt;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IsZv33+n;
	arc=none smtp.remote-ip=54.240.11.34
Received: from a11-34.smtp-out.amazonses.com (a11-34.smtp-out.amazonses.com [54.240.11.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FA9606A683;
	Sat,  2 Jan 2027 02:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97FA9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=WuP2ZDvt;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IsZv33+n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1798858340;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=dxaVWFTzcUbxR2wobLaCsewoQrUAsWc/f8lLOikE1us=;
	b=WuP2ZDvtONTY6mBJ03mRtG9+S/wGqySwGbvyM36hkdxP6wRvEjYXRMA+UupsP9WW
	PyyI8HFX/YZ1MjZAD1yclB0uqhynEzYIcuZjhM/WnEFSLh9JBAuSJFoQ/LIsFOlhsHO
	ADQ8jBFtiqtKsv+jKmsBsydEqF7Q5CUehDeZmZUs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798858340;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=dxaVWFTzcUbxR2wobLaCsewoQrUAsWc/f8lLOikE1us=;
	b=IsZv33+n33epruCLGd5HCzweqVQAo6+zKw511gKKQo/08qJdDaFus1mDOu0SxAPR
	S47ppILJpo6h1x5h/Xh0BcTcK1qW0tUYA/Zmky18aThHQd8E0pV1prjBXbMMccj/NrG
	Qm51eQZAgrye2ZkcxNnaawKZjmVSWR/gsp25A/tY=
In-Reply-To: <20270101134009.45637-1-physicalmtea@gmail.com>
References: <20270101134009.45637-1-physicalmtea@gmail.com>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: Jia Jia <physicalmtea@gmail.com>
Cc: Stefano Garzarella <sgarzare@osdev.it>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, 
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in
 read_skb()
Message-ID: <010001a2d44ff7c4-1539f6b1-1131-4d53-bd24-2f6d0b4d3956-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Sat, 2 Jan 2027 02:52:20 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.11.34

On Fri, 01 Jan 2027 13:40:09 +0000, Jia Jia wrote:
> A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
> without changing skb->data or skb->len. If the socket is then added to
> a sockmap with an SK_SKB verdict program, a later data packet triggers
> virtio_transport_read_skb(). It passes the full skb to
> sk_psock_verdict_recv(), which ignores the vsock offset.

I can confirm this at runtime. I tested on mainline (4282ca8931bb) over
loopback, with KASAN and lockdep, and with a verdict program that returns
SK_PASS. The test reads a part of a packet, adds the socket to a sockmap,
sends 10 more bytes and compares what arrives.

Without the patch, the bytes that were already read arrive again in all
eight cases with a partial read. For example, with 400 of 1000 bytes
read, 1010 bytes arrive instead of 610.

With the patch, the data is right in all cases. This includes linear
packets and MSG_ZEROCOPY packets with page fragments, cut inside of a
page and at a page boundary.

Tested-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Thanks,
Ahmed
