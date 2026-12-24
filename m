Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153775;
	b=xLjwRNPHK+hCUyCCbLMF9EvcMt9OccC704y5ovvyX8hSWlsodeWuvxOSr4Y0+f/ckT4g
	 vkTogZIHDpdBcFANzmrnOvkgJR/ZzRYuWdBLWPd+SuInpyFrjfXhb7SXMAKUeh1OZeIlG
	 YhW8Ob1+1koM9jpyiHZ2OrYg/jEXLqRM1hXZQEsRgUvw5W7yTLzMENBZNJ0ShaM6DHVnj
	 i0SMZyE/e8IJq0dUqmYKH0rhgk2tX01e+Ik5IzQ/d+1lUycKV47D+CqVShUPONZF4yq+1
	 TTAuXKDMHDmfEjzXpocSsuG6b1kWPTrfbK7rswgZKc3CMxA/ax7H9Bw6f/3KtDqOHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153775;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
	b=CwV5kYgxP45svd2xpVJj0a90GOpmKt8SxePeOu+b2qFxbvI4pGhuNWqVU1fw/RKojQur
	 snscO3idbA9Nk92hw6NoaexZVb6Md4x5OXjCLTDFBwxKpAICeLFOWcLF84hWAX4sfpiY9
	 vssfQOaiGaAC6ZlT3MttzdIur3o/vSrgbKinbOglEucy2YBnx0JTbatLBuilVEzG/WYZR
	 1JIgLzlHKCWcrMrFHcD0jlF1gbdevlm79LeVIVf35SzC3I/+bLW6dog7SNa8PkKm//fQo
	 nKJ1Rte949FqV2nNK4eKL7IiaL1Y+A6GZdRZcfYoLKCWavF95ocfUKr2XMkPogtn0RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7yV5pxn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g9IQ59bK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2227606A321
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 23:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2227606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7yV5pxn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g9IQ59bK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798153773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
	b=U7yV5pxn+RFIMUFC0YVOgCTQVp4DcgC0Yp5FoLNXiyv6Bul8I0BpDDkEgkhgsXu4kdEK7u
	SL9pLjeo00Fz75zYECQiOA5ZAN6yAxf6KjxiGnQOgJcIBP4Rix8DDSBGdi+VtP74+/MleU
	3t4Xj+vXf6HNVTxjo4pg3fRHTaew5hM=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-658-p_VV16H-Ncmk4vNjWQAYgw-1; Thu, 24 Dec 2026 23:09:31 +0000
X-MC-Unique: p_VV16H-Ncmk4vNjWQAYgw-1
X-Mimecast-MFC-AGG-ID: p_VV16H-Ncmk4vNjWQAYgw_1798153770
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso2458200f8f.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 15:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798153770; x=1798758570; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
        b=g9IQ59bKjP1EluUOzoB3tNYnQ/5sHskJDVJV1uvXDcKfWt7W5mMwCUQn6vIpaplL7M
         pozCGar5MpzcLb/E8WqEymscmqnCvxUrDVvVoyxaMvrIjfW+2k+qzlg0bXH4ZcmQ5mIB
         LCHz/sv1m2c3dg5uN0cT/f8Fbdy65DD7tXdked1rF0Q8QvahUZvIydb8rWetrpgbornj
         7F/PMlV992tRxbsbvY3ggc/c0DTxiH4NZbCYHV9R8ltc9tAObib89g1B7DxFnTheQmhC
         D9tzSM3smzVTXMsg0gahwBis2Opj2Swc8e5ZqjLPHyHxKvX7+VHfpoVOJgHKbs9iWNJP
         NU3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153770; x=1798758570;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
        b=Yk+1FDn1YloVb4UteggbZKgW4dryktNzGVJs+YlohFLD7nuvx9BYAXkMrZyAEhh3UQ
         W5LLMjO12ABhfhiLuH1zrIxj4Cu1K1QYnTgIYZS6eCZRInPWSZm5jGaxvX7YiycHyxR2
         j0loUrx3GQbka4bT4EQM6qic2sirQ5KnHjVuj5HJEqq/WXB7fhRKewYQj0cE6LyfqBH/
         FN45mMS+57zvaFSWTW1kd6oM2h/+oFuP/GBIoMf+xVEpaPYG1k3WWpZUGX1Y1Ph/BENp
         piXZKZb9OvB+Ff874bPEY/S8NTImsuXTAqu/kFKV9G7TbAPeOBSU4yOCB/O26PL7/dWw
         hnfQ==
X-Forwarded-Encrypted: i=1; AL+hErFed3ht5KsSBbHCOn5wm1XjduGdwOMTztaaFjKh0eW17dch2EV6xFZ/IjXG7utkuEVg1zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVdu68SKI4Nr0qrkE8Z9AHSrxfXYd3yaygJPjBVRegoJfDs5cI
	M0ASWizcqKwadraTZC+pMBoZ/RKgqCffhByww45CRqcieVx/HnHI2z5gY/kyvgFyN5cTqBsPjQ3
	bcslDuJ+Lzxh00DgctY4RiYnqCHT3BrIWUWEcQ85h+jbE8jAeuSDuOw==
X-Gm-Gg: AZFdTZdeEL+U0AwWN5XvdUEPhowp5QgOt+2fzB+Ss4+hLLRz/j3dJij2URMmb/os8/f
	3N/sILvDHOn/om3W/JrlNEdnxbUADFhGlnHMuxAf2RwMx4r69RbIn7XDGi/LJy6eLuVEfnAPTL8
	2LE1Hys26+C8ioX6u2PQggNjC2HdESpIPdq19/2rT6c9LYIHy6g2RsFYphlkaCEriY14G6sPY/M
	3gy3+XAcvYZoD1ysYuHOyGRzFL+VTieARdO/X/LztNI2EA4eZAI/ElX6tWPJcc1xPCZjgN6bIIF
	8iclmDuAbsTUqGPvgYWtoN0QnAax1Il9bKOpSXAW1/kq8dNmSa0yoUNuLliI1zI+b2VNVkwkXXR
	fds+Ab5GrB8DUDGLrCMJrXcI4OF3GXmKwHKhwbz7i8xatLoCYcbLSYQ==
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr18365788f8f.48.1798153770415;
        Thu, 24 Dec 2026 15:09:30 -0800 (PST)
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr18365742f8f.48.1798153769954;
        Thu, 24 Dec 2026 15:09:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm14229574f8f.43.2026.12.24.15.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:09:28 -0800 (PST)
Date: Thu, 24 Dec 2026 18:09:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Liang Chen <liangchen.linux@gmail.com>,
	Heng Qi <hengqi@linux.alibaba.com>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, kvm@vger.kernel.org, kernel@pengutronix.de
Subject: Re: [PATCH net-next v5 2/9] virtio-net: zero the whole tx header
Message-ID: <20261224180632-mutt-send-email-mst@kernel.org>
References: <20261112-v6-7-topic-virtio-net-ptp-v5-0-7ab67b572f4f@pengutronix.de>
 <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>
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
In-Reply-To: <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>

On Thu, Nov 12, 2026 at 12:19:34PM +0100, Steffen Trumtrar wrote:
> xmit_skb() builds the virtio-net header either in skb->cb or in the
> headroom in front of the packet. virtio_net_hdr_tnl_from_skb() only
> clears struct virtio_net_hdr (10 bytes) and, for tunnel GSO, the hash
> fields; num_buffers is cleared only with mergeable rx buffers. With a
> larger negotiated header the remaining bytes go to the device as they
> were in skb->cb or the headroom:
> 
>   - num_buffers with VIRTIO_F_VERSION_1 but without
>     VIRTIO_NET_F_MRG_RXBUF (header size 12),
>   - hash_value, hash_report and padding with
>     VIRTIO_NET_F_HASH_REPORT (header size 20),
>   - additionally outer_th_offset and inner_nh_offset for packets
>     without tunnel GSO if a UDP tunnel GSO feature was negotiated
>     (header size 24).
> 
> Clear the whole header before filling it in. This also covers
> num_buffers, so drop the separate assignment.
> 
> The helpers still clear struct virtio_net_hdr and, for tunnel GSO, the
> hash fields themselves; that is now redundant here, but they are
> shared with tun, tap, af_packet and the UML vector driver and stay as
> they are.
> 
> Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>


so why are other users of virtio_net_hdr_tnl_from_skb not affected?

> ---
>  drivers/net/virtio_net.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index dd2c41ef6fbe7..4c740b403ad1e 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3326,14 +3326,16 @@ static int xmit_skb(struct send_queue *sq, struct sk_buff *skb, bool orphan)
>  	else
>  		hdr = &skb_vnet_common_hdr(skb)->tnl_hdr;
>  
> +	/* Fields the helper below does not fill in must not carry stale
> +	 * skb->cb or headroom bytes to the device.
> +	 */
> +	memset(hdr, 0, hdr_len);
> +
>  	if (virtio_net_hdr_tnl_from_skb(skb, hdr, vi->tx_tnl,
>  					virtio_is_little_endian(vi->vdev), 0,
>  					false, feature_hdrlen))
>  		return -EPROTO;
>  
> -	if (vi->mergeable_rx_bufs)
> -		hdr->hash_hdr.hdr.num_buffers = 0;
> -
>  	sg_init_table(sq->sg, skb_shinfo(skb)->nr_frags + (can_push ? 1 : 2));
>  	if (can_push) {
>  		__skb_push(skb, hdr_len);
> 
> -- 
> 2.56.0
