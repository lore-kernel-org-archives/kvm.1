Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499506;
	b=PhjClVEH4n4cMehBlNeRwkGjQGScsOz8fxfWcbn0FUpUAWHjxWW9OT9EXiM5mXTXH1oT
	 bYZl+AfXa8JkIQNkEy5ww+brcM/e+Pxy22lxfz9j/Ma7z9/LEhHY5ijMFrPqhKeQ4xTCR
	 RwTy19NYUV0Jb8ZuZSDzMP8OmoowUZd2kU1c298CnDqCCPYoDDQmYM8vwzHqk7bdvJrB7
	 Ha0/kQp4IFR4OlfwxvnwkHGDO3T8gNXCDfevaTw36HXw90yPRuTuMvWuP4INFIcyAh1mu
	 aOdL0Ds7Z0JuXNx/p0GFbwM4sTk3IZYMzyJ7b1K2V2XpccIjEb/ECv64ZDlL7UJLzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499506;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=2tMeO3B81jZyNq9gEuJ2oeFaED3jDhx5eBJzbQdAEYrRXfx1zuDATVn1hupVUejw2C31
	 AmSFm4QD/j/7gcPyjhqRnh2et497y+hftFlxk31pE56zeUB4Wvo9NaxYxlOtyX7s2lflj
	 EU/HiGT4Va9dBslTiyR/Oy+1aUYTVj8zMv4x2NIo20B2+zIYUTo8vzcDNqQPKaZaQLO7v
	 4XpK5atGUdOJC5v3RRs0foisvLukeRPu/MPpIWbOBoKODkez5GK7crDbgjmB/Wh2eIDw1
	 UpWGYiPDUdbPlkDFZ6Bzg+JubfCRG29OlD6N5bI70sHDEd6vM+tg19wm2+AgBbErglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=By0xZfyJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GSjpJSPp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3849606A33D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 09:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3849606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=By0xZfyJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GSjpJSPp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797499504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=By0xZfyJUcRbleU2go5cpasGKZm8Q+ziwrEB7qVKfkxqe9TldtM2yidn0at/O5ecqhTwhr
	Yjh550nIZmwcoXrUCJ1Qyc63u8E7n92hhc53Om+CB0cHJBmh4Fyzm5l/xwO6qOuLd8LRwd
	JNXOYqdEcSNq4mMjlikWn6LxG5+SFWQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-616-12QDOWThOti82QP0t_NhnA-1; Thu, 17 Dec 2026 09:25:01 +0000
X-MC-Unique: 12QDOWThOti82QP0t_NhnA-1
X-Mimecast-MFC-AGG-ID: 12QDOWThOti82QP0t_NhnA_1797499500
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso5348075e9.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 01:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797499500; x=1798104300; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
        b=GSjpJSPptQGNnskGsRhhJ/Cn0VTy9M0/8sB7M15/8UxeR/KKtK1nzHgNwMYj4j8pyo
         hk6QL3FofOLLVEEdftGGmQ8HglJ7AgUdcGYZZ3lh2x0d92jrNN0xNYbVpkt9Tv84Fi5Q
         eHa0cAug9gczaRdb45NPDzs2MsekvcAx265NwxkXHJOTHTsD39Qd11aZWSMNw4And4IX
         wQybONvCdzsVjUECrRZ/DeTG9Oo/DFQ+nPdGAuLHzq2hqoBVtzVxISJ+uhC1Ww2+iXHt
         n/BVe8zDQ5DLRiOHtWaajBLTj8TXkwUXQsw4jY2nVmeuD3x2XmDFZsQd3a89yyj7CkOS
         5BmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499500; x=1798104300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
        b=2xeWl+ngJ/OkAnEaxGRspJDV5bKF+rVJn4bTTvcNFUQ9IeKZ0HVMTiA98aE/3b92PH
         kpc9eb/Zq7aH3rZwqNLfPvz5kfH2cJ9y9uFHg8PUXWJrpWzt7x9LbRaiZsjUiAlMoGmO
         elyntNZ5xT0T3erYKa9WoT9PoLlDQKpboAPyISqSHZ3w72M5TZ7FmhP9rkVwgGwBxdtp
         0ahtxP8/7oL24Pzmpj5rh8OABqAP7mhnafGRgjxWNLkH6kABlQmHnBpKb3barrTJmjKc
         xIdS9o/e7CsyAUoEOxk1/rmGwDCEcltHANovdA+y3QPCUoQPWnHw88JR30Q6z0/h1WPQ
         Q4/g==
X-Forwarded-Encrypted: i=1; AL+hErGUArSaaWZ6MCr7CNLJLXqKiu1Tf4l9HBVpbQFfnNvIW+015xleEX766L/R+Rj+66lEzz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Iki7zmYtfvmygmUTO5i67A5K98IlOg+YAEq0Ajry5rtcgDft
	LxmAwwopAD9FtTL8T1t9iD/D87kU4pdPTpovalG9iHB/Yh36HIHWknG5mJS44XwwG/o1Iv/kgom
	TQdIkfLef+bwg7xAI7gXTZmbPr9QcXLAx6oveY0OUBP1iJi8w84Lrwg==
X-Gm-Gg: AZFdTZc/YOLRLi6s2+rJET8gTIVejE6/3ssiTra5+Ee2JOwfXA+Y2OgudZzVSIhahD8
	FI+Bz3jRHmii9OaZeegBdTxXm47HLuZPcc+Dvn7yLd/cHL4QP5AnRST4DgX+WS+aAkQFfDmuJhc
	LCDr+0VbAHkseiNPhi0CaagsLvDR8v5QFJOl2+2XQW01TJRcIZGlFxaTBO+NAvqzZXkK3iqCKjH
	E0tG/TfoOpdEpCVSuvotrktebptvWAaZWPVNa6l6I8Fe1KiH7C+iwC145xjQfgReLZr5aOB049Z
	OagcroCv7kB3QxdV0iC7v6YcaIG3DTolIaQVAVESgFzALCsOY6GmUkJIrFAzHPjPO3NYppDFwQW
	+poCx6nOgLxt4qqH3jl+mBPKv6jlz3bcODTa8hsywRSwWAmM1Olxs
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313815e9.4.1797499499581;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313285e9.4.1797499499028;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm87028295e9.2.2026.12.17.01.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:24:57 -0800 (PST)
Date: Thu, 17 Dec 2026 04:24:54 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217040410-mutt-send-email-mst@kernel.org>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>

On Tue, Dec 08, 2026 at 11:58:38PM -0800, Haishuang Yan wrote:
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


More like dc9c9e72ff3b?

> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).
> 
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

The only issue is that we have an existing buglet:
sendmsg failures are retried but they increment the
dropped counter in tun.

With this, it will happen more on -ENOMEM.


How to fix that? Probably a sendmsg flag saying "do not increment
on ENOMEM"?




> base-commit: d7125270506fc835861b11c289d2202fea9fc777
> -- 
> 2.43.0
> 
> 
> 
