Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468275;
	b=hqOqNEcKq4W7Jtsjb9ycEVXQPb7vmQz1LtoP7N6gWnUyRd8DOaQ0+RkU9ExROpPQmb9n
	 +2xvIWqaQAsFPbgm44M4ZWWyEVEWReLbFKldwNs6WpTeUMOCNwue1imFXx5mht/wlyAuQ
	 ofwkCtLAn0FaoxJagB2HwWsHsxJZXOr+7CsvymbGwskt/fcKazUfPJu5Z8IkARCH5wE3Z
	 4jIKCCgCDvAR4/tn+xRTwoFpQLI3TsMp3PyNE4ksTcqDG/u8csIC1XBOqPb0pvGi43rwU
	 Mj/0K2yhamI8BHyx2DzxfHZyLK8ViX8yAtehBBTIdHS7gkYvkMm4RzBKlZlReWHJqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0/uzDuUHu0dKPW8wHijNt2r8uuhdcHm2xZG+qO6TyB8=;
	b=aiLTBXidb40LaF2c1SGxFTzB4rA8x+eocSmB0LKh2hePZxC/6eRlV/YXIvQzz/udkSaU
	 aU0CIgvXbca+ls/l+gWi0WOUydDOFZWRrJdFLxSvp2aWTw9qEQydRmFk+A1IH4KvKdIhv
	 Ev47gM+wgaNmYdKNvg06I3/9RlErDJJSd/16lTC/tz1gSrjU7bwKbPhr7CzwNRksq2A+Q
	 ZFIY7vOIatj4F24PRrWk0wlAp81Nv8z8C1F4LymjAAJFbOvDzHSHFO5LTerUy7NwPkteO
	 fwcaT8QR1f+xWE7ckcpAk/IyWfpCq1GHNjYem4eyza61nXElQRj3BHzgIADIQjQ4pmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Agg03W5W;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AA7606A320
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 00:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AA7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Agg03W5W
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so25354385a.3
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 16:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797468274; x=1798073074; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/uzDuUHu0dKPW8wHijNt2r8uuhdcHm2xZG+qO6TyB8=;
        b=Agg03W5WTFTTyFadk8KwGeN43Jn1xM7vGLTuFJG2S3HuVtlOeyl/HcBLXqYcZfejiK
         rbM3IASFwRbu/+98G3yxIX40e9sPe8RifquYuPX0OJPHobs+FiVXIQ5ae7+ttOQgzxWC
         ZHG0iuCDt3G/0sao8RcfEvLIg/ClUPRPnA8yILFXqbCRbzQK5HQbalcsiva+9gsaOZlw
         AaDlaq39yjTgF3wsZfvusMSY0D2Ovh3ANwn2Mp5jkfW1RUnVa+0hfTu+iq56WAPRekzQ
         h9LXElnqlAympVkDgFVqROHgJ3uY4W7DvxK4jcwPyg/eJ58OtfaRLFD8q0HJ5Tt6noIo
         ISZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468274; x=1798073074;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/uzDuUHu0dKPW8wHijNt2r8uuhdcHm2xZG+qO6TyB8=;
        b=w4zcaL2CRK7ifuNVPUrLkCcu2hhuunDMehNfHR6zzsoGdOJsKBElmIR8VPmW/tjyVb
         pIauXAocZXksoOZEJvs4GSf5b2P0eW5jSqZ7/hYeleZVMLWUgdu2Yq0Bead7BslADIY7
         TcnfvIpSZY36lpTpLbngc0ui8kx65j6IwZsdG4/hLxqzpYTWWrlux382vuVmylkiXYfr
         f1/p7cSwu1PFYrLW8i27pYtKuvGoD6TKNWY0qWmqu+mpVgljUuNYKRg3BE1tnjR+cVz1
         shDyW7ZRRHB0LXyLmwX0sZRoyKJwJH3Rh5cXFxBy+vvtxRaNJ7JbvXvhp8mdH4acinm+
         gegA==
X-Forwarded-Encrypted: i=1; AL+hErFxj0C4IIz4abjHXtivqPyQRz+m8c45IansZEvTEvgsZvzArzR0efYthSylG4/vH9Q9lro=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgaKtFyjD8UGexYrygAMmF5VYdp1mPE9pPL8UzQBZMZU9jK4Z4
	UpBysB2wFlAfZ832Iah0g5Kcoqyn9HWxxxbUX7NBGEV0MtdjGSYABhLb7xwKN0nq+BP9QwMM6pN
	hGTifmk0UAQ==
X-Received: from qkak3-n1.prod.google.com ([2002:a05:620a:a0c3:10b0:94b:8f6:1555])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:5394:10b0:94a:ea8e:5379
 with SMTP id af79cd13be357-94f12f888f0mr8009385a.81.1797468274115; Wed, 16
 Dec 2026 16:44:34 -0800 (PST)
Date: Wed, 16 Dec 2026 19:44:33 -0500
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
Message-ID: <willemb.1b75332dc151b@google.com>
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
From: Willem de Bruijn <willemb@google.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, 
	"=?UTF-8?B?RXVnZW5pbyBQw6lyZXo=?=" <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jiaming Fan <fan.jiaming@hotmail.com>, 
	Willem de Bruijn <willemb@google.com>, Yunjian Wang <wangyunjian@huawei.com>, 
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Haishuang Yan wrote:
> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
> 
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
> 
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
> 
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).

Michael (mst): opinion on v2?

> v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
> [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/vhost/net.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645..438a0ef11a75 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
>  			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err != -ENOSPC)) {
> -				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {
> 
> base-commit: d7125270506fc835861b11c289d2202fea9fc777
> -- 
> 2.43.0
> 
> 
> 


