Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499898;
	b=GsY8dNV27pN+MljtD7Hcmk708b/o9rqOyeIxxn7t347R3KByNIhCCtqUQJap7NVstSpj
	 rcsYOgp88U+3igGIwscifKn01qDn1GejqHKBWZejIw/ERqIZUy8xnhYPA5fL8ydRF6i3d
	 pkC6IPNDjug4JfapgMTHnuLL5qSmLUjjM8ioPsDfl/6wzMDKIq4ORPouK3IItIAYI8Jp8
	 25rQ36LkZrurhcevX4oMwAvEfCGzkzJwZfO6rEkDojVgcrBpmVrwCW7mgzEULT9CyKQQ3
	 AhaBZuj7j8yNw770gd7WA4qWf5l+b3iycHtQq0DUu/6iAOL1JAf2DYIKD/ezaQbwv5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499898;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
	b=Hqt0LXQ0B5azkN9+xUdiUH/RgXV/d4O0OQyATpDLTYgqIidChEqWPe5GBrEOpPtn52Fj
	 JapmtOLEerXTYL8Aul9X0+hyxNRdSkr9Kj/k0c5JqJMDLvgY/07NYE37YEdCtMRIWGiKF
	 y0u5FH9M3Aa15Dy/cnrXSSn4//3kR2F0OOo8zEgcjKGuIfJNG+LKenawaJEzeA/gwuug3
	 NeBHxsuwd0KFiAKe417Xps0rbQzqLSpQUKOORXqaQG61RKOUIqx6f6wpdsrbsYs4wRUqH
	 zhPUFaG9CODT+5cnN3g2Dmt7ZcCaI5GCzCSaT+QJWBJHZkCUVTei160KLV8XMYsUr0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AmlbCVPF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jUEuFs5G;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD5F606A331
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 09:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD5F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AmlbCVPF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jUEuFs5G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797499897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
	b=AmlbCVPFaGvIFruD9MBCEshj1ag8QBWfb+EmAQECL76ksVMEeYsPBaQebvqobJds0WMGC2
	rB+wdFN/fJzyd0K+n9Hz5k8YOGHbPxD+rj07Y2jv13+d1amdjnGW6Vxki8C5autxX0uArS
	UVm2S3vbctKx6ldcO3rcgvvG195ppF8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-231-kVt5xxCTMHuBK8p5kNcs-Q-1; Thu, 17 Dec 2026 09:31:35 +0000
X-MC-Unique: kVt5xxCTMHuBK8p5kNcs-Q-1
X-Mimecast-MFC-AGG-ID: kVt5xxCTMHuBK8p5kNcs-Q_1797499894
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ec47f25787so147841f8f.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 01:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797499894; x=1798104694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
        b=jUEuFs5GwUdlQUwlu9R545ViyHq7SIKS0/cZ0GOcy31z75AvVhq2G8F7zbPr+J3WD0
         7dGACCpD5YWPx0XxV96UbZkA6qpGTxY6rJHcP8H+c9m8uudxBVkfDIhOHmCOHHBY/1BX
         GuhbyQNz9n5PDYA/LWmZkOJq9ughnSkOIXiUUVBQ+KR5aOwu2dthdO28j8544iA21F5h
         h5QmyugiEZEMLrB16xMRQocTBRSC72hdhkT36xqpZDuZxDY9jf+kCiltBcxhICkU3JjS
         OEop9wu0707elVFSWCKuPEtnhYtOc5zGMF6jfLIkZ99hi2GYjUwOR43T1e/SaEpcVndX
         045Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499894; x=1798104694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjfUWRYItVVeEZrxNnAy52GIn2PtgopHj50/glULCSc=;
        b=B60jGzN1aPwUNCPvfSGpCjzIaTiWoVV3Jn4PWNz10tqfIJTrRLddE512Oi6s0WyMOb
         s762BWHp2iCOVapvpKGZliHWAd2b5JhaCminyWGMzqg0tyk/fnflTt0g/HGVEZtxZVIk
         4P/NPq79uH/uVOPj+z179Wdm1sA4b8kgh1FC4F0fWxDm6cxoDw5buzC+gAzgga08lRoS
         bZDBedKBBMbOUesTBPm6usut9Vd76dTdTVxSJ6hO75Zgt954m81IbH6U9WifT881NSQ4
         kPfVSrOxPioVeqF72nvEpIhWPOq+lI9/R+9Z0Hs+XFu62LSP8L6HlhaTLBxSgGK1bO6I
         6N+g==
X-Forwarded-Encrypted: i=1; AL+hErGXwkSV/uVicCbPUXMhZYBKy+T0l+g7CxsXjSDmaY6kSfXjE2ZYMERd90C2OVJEKQFQPnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOo1NR7MRN1TGD3tqYDyCRatsWR4wTzdmJPxVRyFdtHrLbI7Ha
	8MBXyd3czHed4TV1AwLRyBocq69MukpPa4alTjuk8tWaU4cqH0N0NoU3/UEN6VW42O6VVUm/IqD
	F88n1eib1h96ZffRNkKkRQyxG0/LMTIWK87efKwsRxcjbIecyX8MzGg==
X-Gm-Gg: AZFdTZeMxIHZkmmvLvndDWo3Jinpc97xdNX0iXiPHB2M8Tlz7/SO5haehBe/pggEasQ
	VpBn9c9Qd6J4CV0ML72MYvjE3MUBCnWf+65iwBME6erKthLUcbEyT9F9QHCSj89IhPejKQ0g5yx
	bb0A/4P+vA+7fs1TLUhsjbV8l6JNjgBraOMy7X/6nLqMuj0pMEg5cuwp8HdB7t889uOGUozH/As
	frsYwP9b9M8jkm+9/+ruyIoMgUsPmg9yG0s606kgXmKZ83G3CPPn9CSXJj6hk4epKaHA3y4jYzA
	UIo86wE/kNH246P8bQYp5thBBTOa0o5VudK5BivkHqf/suk9mC46snZu1qHK1CJkzeNZO99JyVR
	S1Eq83+kfSUUEJO4rZKNI80NNlFH8Cc/hhdrKCkHMhtVXf0l/GIk5lrzlcjtT3mHi2xk6OcXT70
	CVmrWt4K4wCx//+sM339HpmyE2v7ukPtIoB5nWb4zByxTTY3G++PGaW14=
X-Received: by 2002:a5d:5f45:0:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4ec1a8834f6mr2431403f8f.5.1797499894160;
        Thu, 17 Dec 2026 01:31:34 -0800 (PST)
X-Received: by 2002:a5d:5f45:0:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4ec1a8834f6mr2431376f8f.5.1797499893744;
        Thu, 17 Dec 2026 01:31:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm11167866f8f.31.2026.12.17.01.31.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:31:32 -0800 (PST)
Message-ID: <f1ebbb11-0556-4a83-882c-b5890ce097a2@redhat.com>
Date: Thu, 17 Dec 2026 10:31:29 +0100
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
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
To: Willem de Bruijn <willemb@google.com>,
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, Jiaming Fan <fan.jiaming@hotmail.com>,
 Yunjian Wang <wangyunjian@huawei.com>, Zhao Gongyi
 <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
 <willemb.1b75332dc151b@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <willemb.1b75332dc151b@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 01:44, Willem de Bruijn wrote:
> Haishuang Yan wrote:
>> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
>> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
>> e.g. one with a bad virtio-net header, is then retried forever and the
>> TX queue stalls, while on the sendmsg() path tun rejects the same packet
>> and vhost drops it.
>>
>> Drop it in the batch path too. -ENOMEM still falls back to the single
>> packet path.
>>
>> Found by code review. Tested with a bad packet followed by a good one on
>> /dev/vhost-net: the queue stalled before, both packets complete after.
>>
>> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
>> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
>> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
>> ---
>> v2:
>> - Drop patch 1, the oversized frame is now rejected in tun [1].
>> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>>    vhost_tx_batch() call before the drop (Sashiko).
> 
> Michael (mst): opinion on v2?
According to v1 discussion:

https://lore.kernel.org/netdev/20261208044922-mutt-send-email-mst@kernel.org/#t

this looks like net-next material, am I correct?

Also sashiko noted a potential behavior change/regression:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com

which looks avoidable.

/P

  this looks
