Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938335;
	b=D4/P5NzgKV2i8DqPLHOIfI4wmnC073SIXwdIa7HG4faXutOQVV3JR9q7NbcnZPwhXwKy
	 ipLfv+swNVQi2P+FoQEgrbOOyNWCO9BzbBiF0UhTFUI2yVXqlKq+JnEs4mC1N4QtpeVYR
	 FNqeCni6hk6g4neA0R2FanP4lZccUTRx97Nkw29/UViSYQHf/d9lkvl6WZ6copKdXZYhR
	 BisUgyQRV75Y29Jf3Xu9SQPJB5iK7mX1RiQ/TMS9hCkdPg5e2DEGCtphA7x7KV1uFcj2F
	 /vyM2KNfA5EESv/F0BfhrVuDC/n+BqMK2iUEAhGT0DkCL7PZKnAusMAmOjM7UbTTS1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
	b=NKqcfwOVxn0Xw4XWMOJC/zjts0+YLby71dPHVvYeCErU5whwVhDwzdUVVlA7D/2v7tw1
	 nL4V009hllh4rp6r8PX699KDZtVrUcU8z2QgYXt42vg8gqhm/hqWY2Dqv31v58ZsA5RtO
	 /K70iOKErQptdNaBdvw4Ux3Wq5DNeeDP1Pl/Az3LhyYrIou2Fmx6wRpZo/D1NUtsEj7Zw
	 K/snxH3wZFDUrBM/FKG0xcCKnCrorytkVMGlZ4v8EPjW/dlPjBhfYqwVHuO8K8NO2mjGB
	 K/bP75AldtQCSTDa/XR0TORuPGEgsNiwfawvl4LBuxt0nAHgu0PjkKX5oITv7luGgMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNpMfJFE;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCAA606A31D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 21:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNpMfJFE
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f037bc348dso1583865ad.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 13:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938334; x=1797543134; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=GNpMfJFExkIo+A54JwUzMXMjihN0fjopqRsy0VfC9/5AoC+pn8glX//h4J83YzTo4y
         VP2FtcGEYpeL3JYBEPGoZosZVGVVyxPZrOaMVY63u5/aaTKInATS94zXbJwXDgdxia/A
         YWvrN0Vs7VKO9NMvPfkaqToqQf/wTcFGObJ7DkWg5IwJ9UaLF9QFMMiQUU179ASMiGzR
         6rE9eHL3MUhimSmJpiaXNwIWskJKbxX7JucTxTR48sYwHSg97jcSyRiAGYKJ1cEHuxTx
         ws5hQpITMs8D6iVvkdIl9P1NvTyF4+ZHfroVtKNqmFx8FxX0wWw3R9vtiWKHKnZH2NdL
         6APw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938334; x=1797543134;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=B7STLkmzkX0gQrzXJeZXTJQ5ac/ar2fKbGdrRr7HPnzHVkWm8QrJcgSYrg/+KQRtxB
         HGZwFwiRSRQxFcMoxkAJWDMUPVh/f0TTOoLMUZjpyTc31I5E1AzRnzVj4vWrIt+UiaVO
         yH+7HzD7aHU7ZHDWSCr+61QxG4wQS5qzHPxZdXxqxWodD30cL7fQJio7/xjnPdlQzWWb
         F/HjJ0KFO7Mb5Y6LbXZUueDTAhtKPItTRDTc7nHKbIrQ6NyCl7qdtVbKnBXMXCMCffWw
         Yx7rTwSr7gYdc1U7MEK4KvPW4wd+fDrED+aGSLCEkPbax9guMD/XJvbj3MjSc1UsRE5T
         D3cA==
X-Forwarded-Encrypted: i=1; AL+hErG9TH4RtXI5XmJ2s22/4Ms6B/7JiZsEYoOKjsCWexAywCBqJJ0aITdyVWgG9q1EFqN3c78=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjmkW/K3909tS2mT+KlCfl9agUTT7dreeMH3HyX39ReUC2OSDa
	yG6dxXnr/8G7pYh5Ew3wEAHpsVyNttI8O5f+3nSbcHJRXn4HaKOuGIIV9Q0O6A==
X-Gm-Gg: AZFdTZcV+MQCDlEJwa0QzHvIyEUmAo7skTMnZbmOhhoQKVe6vV3XxbdVcc4P/cXzmNZ
	ELmGiCUvoENKlE5WzeJQ1/87kgh48+635KJWX+v4Ou1qHIWUmK4O7C7fUXwhXG3xmkmcxicWLRH
	FO3FqbKJgjUFqmPFR8bcUHTwQgxrwrClFQeRZaOdErpbdn+gWs7FjzVIGjXtttEcTtGjC3nyhFZ
	kahNWyaOK2fBVsOOSctdyTuxUZLqVT1dXx+ssDyOqe0rv1O0MbOUDGDj26nR7XQBjJFI3hUTmQ6
	voDyTTA2ZqOQXZnln9NOxKWunpMZqyckeYajk3htWOacyNbGGw23F0TNIOp+6zEAAUMjWoJKMbr
	5zme3qA/3vVzlyLHw8f3izxxrLwe730Mce5TnanA5O4y/nWh4zHYed3W18hI4I1ON31bZCeZgZR
	RVRY5aRyODPAMreHetCU6bWUZ9Bi2v2CKz9OXAvV5oe0BxatnvcvxYoCOYwt9DgvU9s3Xe8ZMGt
	Jn2ljSLUxXNZpN9R/EUyFgQ+/D0O+PYQGWZ/Ha1dJF3GPJ8a1r9ba1LzuSRZUWK9YOT75Hro2/n
	arWk0YPvj/cGprVSzaXdfwD7
X-Received: by 2002:a17:903:1a4d:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f47bc323d5mr6009735ad.58.1796938333851;
        Thu, 10 Dec 2026 13:32:13 -0800 (PST)
Received: from localhost ([2a03:2880:ff:8::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a19b0sm1606725ad.42.2026.12.10.13.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:32:12 -0800 (PST)
Date: Thu, 10 Dec 2026 13:32:11 -0800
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
Subject: Re: [PATCH net-next v8 2/3] vsock: factor out connected socket
 matching
Message-ID: <axsaW/AI7l7o0TU2@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-3-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-3-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:48PM +0000, Jia Jia wrote:
> Extract the connected socket lookup predicate into vsock_connected_match()
> so the virtio RX batching path can reuse the same matching rules.
> 
> Keep the peer address, local port and network namespace checks unchanged.
> 
> Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> ---
>  include/net/af_vsock.h   | 10 ++++++++++
>  net/vmw_vsock/af_vsock.c |  9 ++-------
>  2 files changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
> index 5549298c1ec6b..e2fe5c0390dae 100644
> --- a/include/net/af_vsock.h
> +++ b/include/net/af_vsock.h
> @@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
>  	 */
>  	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
>  }
> +
> +static inline bool vsock_connected_match(struct vsock_sock *vsk,
> +					 const struct sockaddr_vm *src,
> +					 const struct sockaddr_vm *dst,
> +					 struct net *net)
> +{
> +	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> +	       dst->svm_port == vsk->local_addr.svm_port &&
> +	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
> +}
>  #endif /* __AF_VSOCK_H__ */
> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 44cee74519555..52640f7e15565 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
>  
>  	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
>  			    connected_table) {
> -		struct sock *sk = sk_vsock(vsk);
> -
> -		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> -		    dst->svm_port == vsk->local_addr.svm_port &&
> -		    vsock_net_check_mode(sock_net(sk), net)) {
> -			return sk;
> -		}
> +		if (vsock_connected_match(vsk, src, dst, net))
> +			return sk_vsock(vsk);
>  	}
>  
>  	return NULL;
> -- 
> 2.53.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
