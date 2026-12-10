Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938391;
	b=D8vNV5H9yERojQTaqiTB/bTM0+/FKt7t33RubgSP5uf7QpmehCxwCn8xU13S7k0ZL8x1
	 LP5ZsQ3CBjkrWQr2is/X3Su3bGIep1ojHUTdvf4M6SUP8FmqiMJPAQgU5qeHBu2/j6923
	 AFaOz/Ov5QgE8nvAuZazmBRZsWPbkAK/bh9k+leWvljItYQxHrnWctMxNCwHQ8UQFMK47
	 pwOaK6eWQj7CsBtth+UBC3oX8m6Xkg5uj2JTDWlcrLiySebUoijOxg1u9uxIHWyPaZd/h
	 9i9Ru3NsPLFc/rtVs8Kp57RdY7suYC1t2ZKZykqPieU81z6G8wNUvvLwvEaY1cnwAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
	b=c2+BC/twn/EaF0NPlncUfOlV666RukAeoMHEHa9KHdOvPlP2tJvqLHhID5EvtZStaph9
	 /8tc3aCwLwwVm2Blfij/HgR8KrSv7O6UqxUU71vVP2/0aCqyrZFLVeAdB6Kr/6W8bPkVZ
	 1iq4+tVoFz6jNEhSadaZmuZvcMiwWe7nHW43TcyoZ/ocT6EIkZSiP3i8ReyZKG64Uk57L
	 Yl/0WVMJMzlZGxLVT6whysYMG/KHaOGrFdEkqqyMaZu8ernUHmN/IXTA9eTh9CtPnW7wu
	 rOs4mMz77TDYW65ufy2vUEhSYq0Yjo7Uc/NWXd1SGQ+tkwGyHAso0XRovhPogd6mgkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evrBSeaM;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDBD606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 21:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evrBSeaM
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so153039a91.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 13:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938390; x=1797543190; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
        b=evrBSeaMv4J3bDHkAbgbLLIMXFHATsP37wFySDVbb1FqmgHaBg8+cUcPl4TSC0DXoD
         zZrwfubJjewIdvxPY56Ui8+pm7w3kao/u56zAqetYgE3Q83CAHB82ZTEk6xOMzAxB92n
         aEZakX+fVrsy2azNggnSCHbS8FQ2COCldeHzUcSGDEiN0dxcMGz22/39zywgjvTEzpPY
         cc7YzzOLF7fxftbAmsXjO6Em2Ki860aaO2edaOlSvEiZT5o3CpdSzPxKD3dm1JiU2f4y
         jSE8ouR2RSUkOM6D2TZHYFbLIIEIDf0Lve1IC6RjxgeP3YEx+6yJCcStE0XEtLuK1Y40
         UZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938390; x=1797543190;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
        b=2EmlgfLYFE984Gb5TXoZJkfkohCAXMf4+p8Ci8shAYzzhE3lapAHsNM06OrIzb6v0F
         lxGLI0mkOkJxppnn+M0GIM7OgiJjn0wywEgOe4lSS10vBiUEBkZZXrYsdwuMJQqSY2n3
         5nm/l/H+oTyP8Ir+2Ya2HOWd7Lwmeg5cZ0qILesM8snPgZLo12B45QQgrInUiSwHJJng
         ZKYlPzsopgKiJW8s5P652hF0TaIpprhdyzemqCyStK3Jqv+I33eDv7blcnQwN8rJ/V/v
         m7Yfmc9gxNNuf6nbDHzEw+FDAq7KzHTumqhuKw7Hq1brTnPyOo7nnMbrvTsu3N0RVdDC
         szoA==
X-Forwarded-Encrypted: i=1; AL+hErErMVun088KaSB0QK075RVE7VIPw3nX6OpqaJ2ZiHtfHee//hxBOvx0w+d3eDAOOSgwnjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4lFzWKZRI7uclPG8UIPeE3jpnoqiqf012sYXauPGVpi34d+S5
	jabdSmOoXzMe1P3K8/+uRc1M78L8mjPzpaaGwdNmq1zk588hzKILxsj+
X-Gm-Gg: AZFdTZf9Bf2RNLy/PceXFueuVjL2tpi8U/3AXF8vmICO9K1wu8U3FmQPQDDiXqn3sCT
	1ornajtjduBI2W3eqBgV6BfL5eRp057dObDF4NHcjhom8yRZdNnJdzcCXeDPVMxOxKnmZncBCWH
	LY3CyuFyHRDT2JvHBM+6gDkEnluIb0dIKXoveyrXW02izwQlt/6E8garto0BiCTcWPzegTTj9lK
	evQaVlWD00Zg7P7/z9auj4rsWst4pHs+jl3aL8LWwFasmOm4liESbLjT1D5BxXCBnme6PJn4x/e
	jxVZ6fQzzJIz/YUA/97PPL3RXMfHSzufU17L8nZGCEggjLO+MEzWUVMBteZPv99NDCHQrSVMqyV
	NDG3rHTIH0nVrohm47TUe7kHiB4LvPg+UxRfOFY5Z1NpUjUcMyrHdQqemeHA23QWwnwgZHOhrT0
	2Vmj2L7kGhtWU4MuXSFEl7xiUVKZu9fq/ybckXh7EYWDzEk0kLqxlEH32jzaLJEFjQK3fpauhbS
	nPC46uR8rR+3kikJNEouxf1KVgFa7Js9bdo7k36CHQQU4e1aeOom72JHUWXsrE9KiCJhieRoiK4
	8ZE8y4qg1C0a137kxTLttPl6RPI=
X-Received: by 2002:a17:90a:d88c:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b8ba834872mr333174a91.57.1796938389992;
        Thu, 10 Dec 2026 13:33:09 -0800 (PST)
Received: from localhost ([2a03:2880:ff:4d::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9587b34sm626059a91.16.2026.12.10.13.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:33:09 -0800 (PST)
Date: Thu, 10 Dec 2026 13:33:08 -0800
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
Subject: Re: [PATCH net-next v8 1/3] vsock/virtio: split socket lookup from
 locked RX processing
Message-ID: <axsalKPCagmKdB6c@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-2-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-2-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:47PM +0000, Jia Jia wrote:
> Split virtio_transport_recv_pkt() so socket lookup is separate from
> processing that occurs while holding the socket lock. This prepares the
> receive path to retain a looked-up socket across multiple packets in a
> later change.
> 
> Keep virtio_transport_recv_pkt() on its existing per-packet locking path.
> Pass the caller-provided network namespace to the locked helper so reset
> handling retains its existing semantics. Preserve source validation and
> failure handling.
> 
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
> ---
>  net/vmw_vsock/virtio_transport_common.c | 132 ++++++++++++++----------
>  1 file changed, 78 insertions(+), 54 deletions(-)
> 
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index f225f53ed4bab..bebf63115b263 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1774,6 +1774,80 @@ static bool virtio_transport_valid_type(u16 type)
>  	       (type == VIRTIO_VSOCK_TYPE_SEQPACKET);
>  }
>  
> +static struct sock *
> +virtio_transport_find_socket(struct sockaddr_vm *src,
> +			     struct sockaddr_vm *dst, struct net *net)
> +{
> +	struct sock *sk;
> +
> +	sk = vsock_find_connected_socket_net(src, dst, net);
> +	if (!sk)
> +		sk = vsock_find_bound_socket_net(dst, net);
> +
> +	return sk;
> +}
> +
> +/*
> + * The caller holds sk's socket lock.
> + */
> +static void
> +virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> +				 struct sk_buff *skb, struct sock *sk,
> +				 struct net *net)
> +{
> +	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> +	struct vsock_sock *vsk = vsock_sk(sk);
> +	struct sockaddr_vm src;
> +	bool space_available;
> +
> +	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> +			le32_to_cpu(hdr->src_port));
> +
> +	/*
> +	 * The socket may have been closed or reassigned after lookup but before
> +	 * its socket lock was acquired. Listener sockets have no assigned
> +	 * transport.
> +	 */
> +	if (sock_flag(sk, SOCK_DONE) ||
> +	    (sk->sk_state != TCP_LISTEN &&
> +	     !vsock_check_source(vsk, &t->transport, &src))) {
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		kfree_skb(skb);
> +		return;
> +	}
> +
> +	space_available = virtio_transport_space_update(sk, skb);
> +
> +	/* Update CID in case it has changed after a transport reset event */
> +	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
> +		vsk->local_addr.svm_cid = le64_to_cpu(hdr->dst_cid);
> +
> +	if (space_available)
> +		sk->sk_write_space(sk);
> +
> +	switch (sk->sk_state) {
> +	case TCP_LISTEN:
> +		virtio_transport_recv_listen(sk, skb, t);
> +		kfree_skb(skb);
> +		break;
> +	case TCP_SYN_SENT:
> +		virtio_transport_recv_connecting(sk, skb);
> +		kfree_skb(skb);
> +		break;
> +	case TCP_ESTABLISHED:
> +		virtio_transport_recv_connected(sk, skb);
> +		break;
> +	case TCP_CLOSING:
> +		virtio_transport_recv_disconnecting(sk, skb);
> +		kfree_skb(skb);
> +		break;
> +	default:
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		kfree_skb(skb);
> +		break;
> +	}
> +}
> +
>  /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
>   * lock.
>   */
> @@ -1782,9 +1856,7 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  {
>  	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
>  	struct sockaddr_vm src, dst;
> -	struct vsock_sock *vsk;
>  	struct sock *sk;
> -	bool space_available;
>  
>  	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
>  			le32_to_cpu(hdr->src_port));
> @@ -1808,13 +1880,10 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  	/* The socket must be in connected or bound table
>  	 * otherwise send reset back
>  	 */
> -	sk = vsock_find_connected_socket_net(&src, &dst, net);
> +	sk = virtio_transport_find_socket(&src, &dst, net);
>  	if (!sk) {
> -		sk = vsock_find_bound_socket_net(&dst, net);
> -		if (!sk) {
> -			(void)virtio_transport_reset_no_sock(t, skb, net);
> -			goto free_pkt;
> -		}
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		goto free_pkt;
>  	}
>  
>  	if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
> @@ -1828,53 +1897,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  		goto free_pkt;
>  	}
>  
> -	vsk = vsock_sk(sk);
> -
>  	lock_sock(sk);
> -
> -	/* Check if sk has been closed or assigned to another transport before
> -	 * lock_sock (note: listener sockets are not assigned to any transport)
> -	 */
> -	if (sock_flag(sk, SOCK_DONE) ||
> -	    (sk->sk_state != TCP_LISTEN &&
> -	     !vsock_check_source(vsk, &t->transport, &src))) {
> -		(void)virtio_transport_reset_no_sock(t, skb, net);
> -		release_sock(sk);
> -		sock_put(sk);
> -		goto free_pkt;
> -	}
> -
> -	space_available = virtio_transport_space_update(sk, skb);
> -
> -	/* Update CID in case it has changed after a transport reset event */
> -	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
> -		vsk->local_addr.svm_cid = dst.svm_cid;
> -
> -	if (space_available)
> -		sk->sk_write_space(sk);
> -
> -	switch (sk->sk_state) {
> -	case TCP_LISTEN:
> -		virtio_transport_recv_listen(sk, skb, t);
> -		kfree_skb(skb);
> -		break;
> -	case TCP_SYN_SENT:
> -		virtio_transport_recv_connecting(sk, skb);
> -		kfree_skb(skb);
> -		break;
> -	case TCP_ESTABLISHED:
> -		virtio_transport_recv_connected(sk, skb);
> -		break;
> -	case TCP_CLOSING:
> -		virtio_transport_recv_disconnecting(sk, skb);
> -		kfree_skb(skb);
> -		break;
> -	default:
> -		(void)virtio_transport_reset_no_sock(t, skb, net);
> -		kfree_skb(skb);
> -		break;
> -	}
> -
> +	virtio_transport_recv_pkt_locked(t, skb, sk, net);
>  	release_sock(sk);
>  
>  	/* Release refcnt obtained when we fetched this socket out of the
> -- 
> 2.53.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
