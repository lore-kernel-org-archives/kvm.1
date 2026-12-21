Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812419;
	b=FW1Qv+caXvgmLNgOSxK7W0tu0bLB/QmFlVb4Cr/6BxiJEb55S/Z9xr73CFfPDVjyUCNe
	 l0+wUZn0q7wJujq0pqdoqbGYDQxKHRIlKLWRYJmJ7lsHn7Q84cykXIZxyagOVXI6b+hdF
	 w8vQWGXhWC3YMk37HvCZV6DmMN+7PxPOcbust1F+gXesVK8JZG9/aXzv0wp49qcE25bml
	 6MCuAKH0/tmGUqrhHilVRn4U/yucdor+turNt6/cA+V1wZRqvLbI8WXZKPldza3l8bxmG
	 xoH2aPzmCAP6DjgcUJRYeWth/JBRoxtLhL5oXQw7158/qw0ph9ZLDf5MtW7/YycGm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vh7BC8cEGhdC8VRQ+alVZQig3yxkjxqnb8I6eOMEgrg=;
	b=yK5/lQXFiDk+ra9+YznzVszNDJoaSA2iwomTi7J01xkiRUYFi3EFx9DHJSFtf1M9gof3
	 H75DRd9WxPkXjtZ3JpX/wz4DOvyvmWJ77MYAUVsvWeVG9BqxlUs14hW9LCNmFhzFv+DAN
	 VfPdiprcVCdoRhDp0cevc3U/xevIdU+J552Kxgmdgp5KpAgd0OBl86JjdqH2swExpMEeD
	 9nDvhxh85k4WX+V4x0d9lEOg195p8Zgl8g2pB7m98n0A7U4uzdnBxq/Y8oBvBCZ/5KsXg
	 AYm02pZSR0yzvqmEJvqJk0TIB1QzpshftDcmOfIzOi/M2WGIA7ZIS17Oe/RKUxJz7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=XL6zCHXs;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56286606A683;
	Mon, 21 Dec 2026 00:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56286606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=XL6zCHXs
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xfR8K-002V6F-Fm; Mon, 21 Dec 2026 01:20:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=vh7BC8cEGhdC8VRQ+alVZQig3yxkjxqnb8I6eOMEgrg=; b=XL6zCHXsRvQM51DrUnRiL7nNcT
	iVSgdcAU6GzHghHELPTwLUXuH26/flkLu2ME5aH45NBP+tTF8DT8at9dU98iRtU2nen/yxdvPAZ3R
	kGkL3TKpKpASGaGbuk31nPspIATCG7cPqkuTm/F8tiePiPfgkz7FR54Qc7fIR8L2wj6RnRHVyvygG
	5VD9fbBGvOI2LHRUOjMHq1NIYrfz2kS1orSKsnPvdoUALDAuWmxTCHJQQGAAbvGYzbj7LlZeU3/qw
	biWV7wi9pKNhEQPqy85g+IKOJBAxHYcm+CNjE0DsGQcMCWXGhFZbjBXmjdvSv1eKYtA0aPZ5MwVzk
	NuLiVvlg==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xfR8A-0001bo-17; Mon, 21 Dec 2026 01:19:58 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xfR7r-003hBe-A2;
	Mon, 21 Dec 2026 01:19:39 +0100
Message-ID: <829bfd20-df4b-408f-a3bb-24f9a04ebc64@rbox.co>
Date: Mon, 21 Dec 2026 01:19:37 +0100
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
Subject: Re: [PATCH net-next v9 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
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
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 04:20, Bobby Eshleman wrote:

> +static int vsock_g2h_net_assign(struct net *net, struct sk_buff *msg,
> +				struct genl_info *info)
> +{
> ...
> +	ret = -ENODEV;
> +	if (!transport_g2h) {
> +		NL_SET_ERR_MSG(extack, "no guest-to-host transport is loaded");
> +		goto unlock;
> +	}
> +
> +	ret = -EOPNOTSUPP;
> +	if (!vsock_net_assignable(transport_g2h)) {
> +		NL_SET_ERR_MSG(extack,
> +			       "the loaded guest-to-host transport does not support namespace assignment");
> +		goto unlock;
> +	}
> +
> +	if (transport_h2g && !transport_h2g->has_remote_cid) {
> +		NL_SET_ERR_MSG(extack,
> +			       "the loaded host-to-guest transport cannot check the device's CID");
> +		goto unlock;
> +	}
> +
> +	ret = -EADDRINUSE;
> +	if (transport_h2g &&
> +	    transport_h2g->has_remote_cid(net,
> +					  transport_g2h->get_local_cid())) {
> +		NL_SET_ERR_MSG(extack,
> +			       "a guest in the target namespace already uses the device's CID");
> +		goto unlock;
> +	}

I know this is stylistic, but I have to ask: is it worth pre-assigning ret
to -ERR before the actual check like that?
