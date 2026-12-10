Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938247;
	b=bsPs2rhmWBu7XxVfq4AhsJ8SGOVZNncCcCj7JqRP3DEKvWM6NRmw5tvswGO5rZ375853
	 H/4PiZhyGAOYcQyF+7hJ3Z7vZn2+wdBz3xIUTluXzz/NU9sRFWy9dHoIi0GHjxTzOo0gp
	 GxDk8TKlRaO7yXmHr8RzjaGTtg/7bVB6dRALfgy3qxIEx51JAT8ISzHzfd12KOqLUzSPr
	 HLquo4ZdIw1/yevpG83rKF1OBZ8LnVracT8fGRO2gfXVgt1+goZ6VrvqLvwMI5OIEj54l
	 1BAacZmSZx6wkV/fsqvEDZ0faAwsUGpgd15sJYCntV2HPoF7j50pQfloR971sNkDJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ag0CRMqifGILAm21OjEPRaTXte6CMjYqUwDg1QwwU04=;
	b=3Lg4HRLPFPeRJXpz2NX82UoADVgh86QTvtafdMVVTSffDfqHubkDjoZGetd2LTRuQ+9J
	 /fEaBktFon6WV/1xzM51ddUBrbwvTp9TPKkOrL8+WDN9MBleGdKHl5ZkQTdHdyNXJVABl
	 NW755QBqMtAxC7pjZxZqciCNToqPJUpmmys+dtray1zbCLSVrgy5pVVAl+rYdzVire94C
	 yKepFzC4NYXN1hCVYR/9WgKQvqaUfLlxX2sBmKG8xwVhi5Srl+EN64heIptDQqlppFXvJ
	 DwNdKhHQu3cmQhzwy6lfBVsvqC5iU0GkchQwTeOMJdWqAB2dKw2gCbBZ61MOxIca49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hl0lsLHr;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2709606A325
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 21:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2709606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hl0lsLHr
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so121007a91.3
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 13:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938246; x=1797543046; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ag0CRMqifGILAm21OjEPRaTXte6CMjYqUwDg1QwwU04=;
        b=Hl0lsLHrETwuMouWw0KVPfNA4BnLKou8D/dgz8DanIhqGiOXz3JLy6Z7vhCLZQU3eC
         pu7GGHvImv91bwvUini8mkGLe+x8qu76/3LuqvlbNceZd47k0Ij2BeCP93JFnpTmrjJi
         SnP7qtVmEXCloZDMTzjbB4oPmEbcHqJOHQsI9o+x1xCnZ2waXTHD5duABurzcVbFb2mL
         Innid1FA6w3QBymk2mZS1e6ovdL2/6Iu+o6q97mvA5nkVlG2e2KyWyJhy68jXQ0tNgxp
         E+QuM85fvsyZ2W3sXjcswFh83kg3BzqN9bWtAzblm56KrzuhmSfjLo5bOoSjRO1EkC9p
         QX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938246; x=1797543046;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ag0CRMqifGILAm21OjEPRaTXte6CMjYqUwDg1QwwU04=;
        b=x4iJ7rQBH5uUA2+VPGCFkifx2YXNgbnsesWABINZHaALZFC29rkq8J418+iG2aOIsd
         HZBFcbdqbzCg321hhmnIzr46BsXjj5K5SukXbrmkCGFQWgGFP5n6zKMOGwi08gbyD1Sg
         3MdPULwemnx77Umcg6R/aYkKKueKk2kuN+BNKtNsvxzZkOw+SvA8vh9d7+ufBl2V5WcV
         kB2M4KQryNiBkKQrZipH0eRxT9Od2SUsDNaij6QI6u1tEmdz0qKFHhRvjxN5jEB5Wcmm
         cJksGCn2mMBf1t6bA3m145URatcAB+nvzZ7a0RZQnNzpGMVPcP7umQaMeEcV50QbamqT
         prTQ==
X-Forwarded-Encrypted: i=1; AL+hErHW+6mKrgva9DQLLQVtR/ARWto5DdMKMSE9SIeNfvs4S6+Pyeg7DMYbsI7WLXPTo6D6yTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQllJKA7bq3+nHWM59S39LJrza34HMymjb9IeedfCMt9+eDit2
	yAwqOjwFEdk/PL+NrBJgPcQPsCvrqdGDDHfMq+vw8FsI4Jp4s7ixz97M
X-Gm-Gg: AZFdTZesLHvIqMy1rgJwMkkVe8VnG47H8Q8Cyxq574sxT504LiOjrxD+y6H/3faY3jr
	DnI4uHm805uksw0JhcbiKZmYPt/Pnp5JZqCxP4toXrxbmqAbe7TvaUTAWto5mf5CzE6jwTGMbHU
	Vzmhr14ZLsUQxcXvxOBH/KlgBdMpMX1XjEJ1ubx+bnnVHBOsgtDxY4/ESEtIi9kVmJ/w4KuBVoW
	RWLoJr9pfbacKhKScbC6BeRJiZcT4jSU0rJcdCAjyX4Xb6cGPwpbu+XPoWHzvDGxDJ8OMHYJAGu
	9zPdzDCYYytvKtlDICvuzA4xiuzwO/cQB3Rg9K6zQBhWKSJNLRk+CqUsdLwLq9m6Iff0apofCC4
	JWikKRqriRgnEomtolTP/nvWoPcng/BazCp+MSTI9JXJ2bONwWrEvtdNbCZkIMGwB1tqeQnldV/
	tvWqP51wCWMBaiBb4E3KhxZXr42ApHEyP/oZCvdHrjlmAi/JwSPN/klKghOD8/ZSSzHe4Ipoth6
	cCTM7Ao5R9+2+BCh2GsI/Dw7R5CqIXnLkYvZyXidUrCFda44Z/1AjtqxMfkCQmmQZnAoKoBEWqt
	gCwU+KcNaQX5imZ8PlqklNXUSw==
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr333109a91.27.1796938245760;
        Thu, 10 Dec 2026 13:30:45 -0800 (PST)
Received: from localhost ([2a03:2880:ff:73::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc207f8asm312753a91.11.2026.12.10.13.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:30:45 -0800 (PST)
Date: Thu, 10 Dec 2026 13:30:44 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Jia Jia <physicalmtea@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, kvm@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
Message-ID: <axsaBFVFrgXN/PQr@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-4-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-4-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:49PM +0000, Jia Jia wrote:
> The virtio-vsock RX worker looks up a socket and takes its lock for every
> packet. Retain the connected lookup reference and socket lock across a
> bounded run of STREAM/RW packets for one established socket.
> 
> Reuse the locked socket while packets match the same flow. Finish the
> batch on a flow change, non-RW traffic, or a change to
> the socket state or transport. A connected lookup miss falls back to the

nit: I think this transport check is gone now?

> existing receive path, which can still find a bound socket.
> 
> Limit an uninterrupted socket-lock ownership interval to 64 packets. The
> limit uses VHOST_NET_BATCH as a reference; it is a policy choice rather
> than a protocol limit.
> 
> Beyond this limit, a larger batch would only further amortize socket
> lookup and lock/unlock operations, while virtqueue work, validation,
> tracing, skb ownership, credit update, and queueing remain per-packet. I
> therefore expect diminishing returns while the uninterrupted socket-lock
> interval continues to grow, but I have not measured larger limits yet.
> 
> Only the guest virtio RX worker is changed. The benchmark exercises the
> host-sender-to-guest-receiver direction, where this worker is on the
> receive path. I have not measured the corresponding worker and socket-lock
> overhead in vhost-vsock or vsock_loopback, and they use different worker
> and locking models. Leave those paths unchanged pending separate policy
> and validation. I plan to evaluate vhost-vsock separately as follow-up
> work.
> 
> Performance:
> 
> Tested on a single-stream vsock connection (one Guest receiver thread on
> CPU0, virtio-vsock IRQ on Guest CPU1, fresh QEMU Guest per state, with 16
> accepted, balanced AB/BA pairs per payload). The host uses vhost-vsock.
> 
> For throughput, vsock_perf runs on the host as the
> sender, with a custom single-threaded Guest receiver pinned to Guest CPU0
> using blocking recv(). The table uses a 64K buffer. The virtio-vsock
> IRQ/RX worker is pinned to Guest CPU1. To normalize run times across
> payloads into a bounded, deterministic window and avoid long runs being
> skewed by host background noise or virtualization scheduling jitter,
> transfer sizes scale proportionally with the request size (64B/64M,
> 256B/256M, etc.), capped at 2G for 4K-64K. The custom receiver keeps the
> recv() size and count explicit; vsock_perf's receiver uses poll()+read().
> 
> End-to-end RX throughput
> (64K Guest recv() size, SO_RCVLOWAT=1; Gbit/s):
> 
>   payload  baseline RX  series RX  throughput change (95% CI)
>            (Gbit/s)     (Gbit/s)
>   64B          0.1212      0.2555  +110.81% [+106.99%, +114.70%]
>   256B         0.5551      1.0212  +83.95% [+79.94%, +88.06%]
>   512B         1.0568      1.8761  +77.53% [+73.02%, +82.15%]
>   1K           1.9260      3.1453  +63.31% [+58.58%, +68.17%]
>   4K           3.9497      7.5715  +91.70% [+86.36%, +97.19%]
>   8K           4.8355      8.0738  +66.97% [+62.71%, +71.33%]
>   16K          5.4708      8.0804  +47.70% [+44.61%, +50.86%]
>   64K          5.8880      8.2147  +39.52% [+35.87%, +43.26%]
> 
> Fixed-syscall stress test
> (receiver recv() size = sender write size; Gbit/s):
> 
>   payload  baseline RX  series RX  throughput change (95% CI)
>            (Gbit/s)     (Gbit/s)
>   64B          0.1435      0.2750  +91.60% [+82.19%, +101.50%]
>        recv() calls (baseline/series): 1048577/1048577
>   256B         0.4218      0.9659  +129.00% [+110.65%, +148.95%]
>        recv() calls (baseline/series): 1048577/1048577
>   512B         0.8062      1.6979  +110.60% [+94.49%, +128.04%]
>        recv() calls (baseline/series): 1048577/1048577
>   1K           1.5116      2.9585  +95.72% [+85.22%, +106.82%]
>        recv() calls (baseline/series): 1048577/1048577
>   4K           3.0190      6.3147  +109.16% [+99.17%, +119.66%]
>        recv() calls (baseline/series): 537756/525298
>   8K           4.0434      7.3899  +82.76% [+75.28%, +90.56%]
>        recv() calls (baseline/series): 276505/263947
>   16K          4.9556      8.2543  +66.56% [+61.89%, +71.38%]
>        recv() calls (baseline/series): 147233/132504
>   64K          5.8581      8.2548  +40.91% [+36.91%, +45.03%]
>        recv() calls (baseline/series): 50990/33103
> 
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> ---
>  include/linux/virtio_vsock.h            |  8 +++
>  net/vmw_vsock/virtio_transport.c        | 40 ++++++++++-
>  net/vmw_vsock/virtio_transport_common.c | 89 +++++++++++++++++++++++--
>  3 files changed, 130 insertions(+), 7 deletions(-)
> 
> diff --git a/include/linux/virtio_vsock.h b/include/linux/virtio_vsock.h
> index f91704731057e..fff7580fc543e 100644
> --- a/include/linux/virtio_vsock.h
> +++ b/include/linux/virtio_vsock.h
> @@ -282,6 +282,14 @@ void virtio_transport_destruct(struct vsock_sock *vsk);
>  
>  void virtio_transport_recv_pkt(struct virtio_transport *t,
>  			       struct sk_buff *skb, struct net *net);
> +
> +/*
> + * For length-validated STREAM/RW packets. A non-NULL *batch_sk owns a socket
> + * lock and a connected lookup reference that the caller must release.
> + */
> +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> +				     struct sk_buff *skb, struct net *net,
> +				     struct sock **batch_sk);
>  void virtio_transport_inc_tx_pkt(struct virtio_vsock_sock *vvs, struct sk_buff *skb);
>  u32 virtio_transport_get_credit(struct virtio_vsock_sock *vvs, u32 wanted);
>  void virtio_transport_put_credit(struct virtio_vsock_sock *vvs, u32 credit);
> diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> index 4f9aa9c4c3aa5..1e6215b95ab78 100644
> --- a/net/vmw_vsock/virtio_transport.c
> +++ b/net/vmw_vsock/virtio_transport.c
> @@ -22,6 +22,12 @@
>  #include <linux/mutex.h>
>  #include <net/af_vsock.h>
>  
> +/*
> + * Bound the number of packets processed while an RX worker owns a socket
> + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> + */
> +#define VIRTIO_VSOCK_RX_BATCH_MAX	64
> +
>  static struct workqueue_struct *virtio_vsock_workqueue;
>  static struct virtio_vsock __rcu *the_virtio_vsock;
>  static DEFINE_MUTEX(the_virtio_vsock_mutex); /* protects the_virtio_vsock */
> @@ -633,6 +639,8 @@ static void virtio_transport_rx_work(struct work_struct *work)
>  {
>  	struct virtio_vsock *vsock =
>  		container_of(work, struct virtio_vsock, rx_work);
> +	struct sock *batch_sk = NULL;
> +	unsigned int batch_pkts = 0;
>  	struct virtqueue *vq;
>  
>  	mutex_lock(&vsock->rx_lock);
> @@ -685,11 +693,41 @@ static void virtio_transport_rx_work(struct work_struct *work)
>  			/* Force virtio-transport into global mode since it
>  			 * does not yet support local-mode namespacing.
>  			 */
> -			virtio_transport_recv_pkt(&virtio_transport, skb, NULL);
> +			if (hdr->op != cpu_to_le16(VIRTIO_VSOCK_OP_RW) ||
> +			    hdr->type != cpu_to_le16(VIRTIO_VSOCK_TYPE_STREAM)) {
> +				if (batch_sk) {
> +					release_sock(batch_sk);
> +					sock_put(batch_sk);
> +					batch_sk = NULL;
> +					batch_pkts = 0;
> +				}
> +
> +				virtio_transport_recv_pkt(&virtio_transport,
> +							  skb, NULL);
> +				continue;
> +			}
> +
> +			if (!virtio_transport_recv_pkt_batch(&virtio_transport,
> +							     skb, NULL,
> +							     &batch_sk)) {
> +				batch_pkts = 0;
> +				continue;
> +			}
> +
> +			if (++batch_pkts >= VIRTIO_VSOCK_RX_BATCH_MAX) {
> +				release_sock(batch_sk);
> +				sock_put(batch_sk);
> +				batch_sk = NULL;
> +				batch_pkts = 0;
> +			}
>  		}
>  	} while (!virtqueue_enable_cb(vq));
>  
>  out:
> +	if (batch_sk) {
> +		release_sock(batch_sk);
> +		sock_put(batch_sk);
> +	}
>  	if (vsock->rx_buf_nr < vsock->rx_buf_max_nr / 2)
>  		virtio_vsock_rx_fill(vsock);
>  out_nofill:
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index bebf63115b263..8764405c07c4b 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1787,10 +1787,21 @@ virtio_transport_find_socket(struct sockaddr_vm *src,
>  	return sk;
>  }
>  
> +static bool
> +virtio_transport_recv_pkt_set_owner(struct sk_buff *skb, struct sock *sk)
> +{
> +	if (skb_set_owner_sk_safe(skb, sk))
> +		return true;
> +
> +	WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> +	return false;
> +}
> +
>  /*
> - * The caller holds sk's socket lock.
> + * The caller holds sk's socket lock. Return false if socket/source validation
> + * rejects the packet.
>   */
> -static void
> +static bool
>  virtio_transport_recv_pkt_locked(struct virtio_transport *t,
>  				 struct sk_buff *skb, struct sock *sk,
>  				 struct net *net)
> @@ -1813,7 +1824,7 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
>  	     !vsock_check_source(vsk, &t->transport, &src))) {
>  		(void)virtio_transport_reset_no_sock(t, skb, net);
>  		kfree_skb(skb);
> -		return;
> +		return false;
>  	}
>  
>  	space_available = virtio_transport_space_update(sk, skb);
> @@ -1846,6 +1857,8 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
>  		kfree_skb(skb);
>  		break;
>  	}
> +
> +	return true;
>  }
>  
>  /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
> @@ -1892,10 +1905,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  		goto free_pkt;
>  	}
>  
> -	if (!skb_set_owner_sk_safe(skb, sk)) {
> -		WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> +	if (!virtio_transport_recv_pkt_set_owner(skb, sk))
>  		goto free_pkt;
> -	}
>  
>  	lock_sock(sk);
>  	virtio_transport_recv_pkt_locked(t, skb, sk, net);
> @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  }
>  EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt);
>  
> +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> +				     struct sk_buff *skb, struct net *net,
> +				     struct sock **batch_sk)
> +{
> +	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> +	struct sock *sk = *batch_sk;
> +	struct sockaddr_vm src, dst;
> +
> +	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> +			le32_to_cpu(hdr->src_port));
> +	vsock_addr_init(&dst, le64_to_cpu(hdr->dst_cid),
> +			le32_to_cpu(hdr->dst_port));
> +
> +	if (sk && !vsock_connected_match(vsock_sk(sk), &src, &dst, net)) {
> +		release_sock(sk);
> +		sock_put(sk);
> +		*batch_sk = NULL;
> +		sk = NULL;
> +	}
> +
> +	if (!sk) {
> +		sk = vsock_find_connected_socket_net(&src, &dst, net);
> +		if (!sk)
> +			goto recv_pkt;
> +
> +		if (sk->sk_type != SOCK_STREAM) {
> +			sock_put(sk);
> +			goto recv_pkt;
> +		}
> +
> +		lock_sock(sk);
> +		*batch_sk = sk;
> +	}
> +
> +	trace_virtio_transport_recv_pkt(src.svm_cid, src.svm_port,
> +					dst.svm_cid, dst.svm_port,
> +					le32_to_cpu(hdr->len),
> +					le16_to_cpu(hdr->type),
> +					le16_to_cpu(hdr->op),
> +					le32_to_cpu(hdr->flags),
> +					le32_to_cpu(hdr->buf_alloc),
> +					le32_to_cpu(hdr->fwd_cnt));
> +
> +	if (!virtio_transport_recv_pkt_set_owner(skb, sk)) {
> +		kfree_skb(skb);
> +		goto release;
> +	}
> +
> +	if (!virtio_transport_recv_pkt_locked(t, skb, sk, net) ||
> +	    sk->sk_state != TCP_ESTABLISHED || sock_flag(sk, SOCK_DONE))
> +		goto release;
> +
> +	return true;
> +
> +release:
> +	release_sock(sk);
> +	sock_put(sk);
> +	*batch_sk = NULL;
> +	return false;
> +
> +recv_pkt:
> +	virtio_transport_recv_pkt(t, skb, net);
> +	return false;
> +}
> +EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt_batch);
> +
>  /* Remove skbs found in a queue that have a vsk that matches.
>   *
>   * Each skb is freed.
> -- 
> 2.53.0

This all LGTM, though I do think Sashiko's item is worth resending.

Best,
Bobby
