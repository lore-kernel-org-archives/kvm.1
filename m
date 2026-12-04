Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411222;
	b=UKog7Rz8UDn6Uw1bSsw+VlwVOZyt/x5cVelUm/s+SxDR7qQAma9ndNrBXfmogzHwBZfS
	 4TzDNmFPzLgZqIEorDbalxbcJKyCGHPxCX0pZJlCC66zRIQey6YPQphsIuiwEU7xk0RIN
	 FcgjaScXx4wkHT6BBXjq+Y97WRUuiEf5jf45MuVn9N9/73Hpd9+uBjOH50gNWzeHUNEEC
	 LAfzrxa1e0zkD1JYoqZ6e4kPEmI7C7YfS5W0HB0xKKSk1/c/4GRCFkGp4yJHT5MCz9XQf
	 xew2M17XlsFCK9I/QTeYitCGKsIHM+mCxOS4WLbj6FOpq7uWtSzw6Bds4O8uZqdNWuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KrTODhfQaaQ8t330V4DLGmmgzLD21Ef6nUb3UIfSPXM=;
	b=KeGWfIf8E44dMPMjn+a57MWMd+EDu+lvnSpz3no0pmGK/QnaeQSgJnclM5sOoaL3sm35
	 tWMObkTEAqp2npSU28TSimW42+X+fNqDdG0bLlum5QnfI1st1IImJfAiXd6+AU976KelB
	 SUhKSJCznXZYVeJNrQtwR5+CCJpDelwfpK3Qo9EySzN6tWX4ZSVq2A1EdMgX4vkndK5Mx
	 dRWSbtgEszV3ihaKVfCNhlTwlpwg7lMaLdP814G2iUm+Vj5xJmMIrDCLJeroO0RFl+7c/
	 L92uxPvsPwhV85zhCrk2HPCRSAjkgi9JIOucpttlvLoxJTuuc+oLqiABqBNLeqkZPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=M7NFtcnX;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E2E606A32D;
	Fri,  4 Dec 2026 19:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=M7NFtcnX
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZYcL-004wOn-LI; Fri, 04 Dec 2026 20:06:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=KrTODhfQaaQ8t330V4DLGmmgzLD21Ef6nUb3UIfSPXM=; b=M7NFtcnX5zRechfJrQg6ORNk9q
	A7ktlJTXR6pjzXyw/Qfebq0YceaiAzDpGD4DJ/BiL10Ls/GaKlyZ3lz/w66mfLhTjMsA9/Nf528Ye
	cEZzFwRTdrLyTeTQSSZtdHmRHW6K9Kn7KoPIV13C+YvC/qO+pw1M+OkAal+ZqAVhKeLDTwKR7bwxH
	CO2dgspRw9p+va692MAWWb+LOd9JwV8Ne9vbEpnBABsxvXel3kIoAIz7s1xaYMp/Vlx4TlprTQo2y
	wu+lM+l8f5bH1pt+8rcIAKr91/7o+lAk6LwhzHAq14x8Tx+gwld8Y0tIy7a0exwXHYWZ0TKD3zrTh
	Yf5YIeqQ==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZYcA-0008FK-Kc; Fri, 04 Dec 2026 20:06:38 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZYc9-0044Vm-TQ;
	Fri, 04 Dec 2026 20:06:38 +0100
Message-ID: <170b397a-0ccb-43d0-9405-a496f873309d@rbox.co>
Date: Fri, 4 Dec 2026 20:06:36 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net-next v8 5/7] vsock/virtio: support guest device
 network namespace
To: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Donald Hunter
 <donald.hunter@gmail.com>, Eric Dumazet <edumazet@kernel.org>,
 George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>,
 Dmitry Torokhov <dtor@vmware.com>, Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, sargun@sargun.me,
 jlinbox@meta.com, Bobby Eshleman <bobbyeshleman@gmail.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-5-5fff852d325b@meta.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261130-vsock-guest-ns-v8-5-5fff852d325b@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 02:06, Bobby Eshleman wrote:

>  bool virtio_transport_stream_allow(struct vsock_sock *vsk, u32 cid, u32 port)
>  {
> -	return vsock_net_mode_global(vsk);
> +	return vsock_g2h_net_reachable(sock_net(sk_vsock(vsk)));
>  }

> @@ -616,7 +619,7 @@ virtio_transport_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
>  	struct virtio_vsock *vsock;
>  	bool seqpacket_allow;
>  
> -	if (!vsock_net_mode_global(vsk))
> +	if (!vsock_g2h_net_reachable(sock_net(sk_vsock(vsk))))
>  		return false;

I was comparing this with other transports and noticed

static bool vsock_loopback_stream_allow(struct vsock_sock *vsk, u32 cid,
					u32 port)
{
	return true;
}

static bool
vsock_loopback_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
{
	return vsock_net_mode_global(vsk);
}

If I'm not mistaken, local-mode same-ns loopback stream is allowed, but
seqpacket is not. Just checking, was this the intention?

thanks,
Michal
