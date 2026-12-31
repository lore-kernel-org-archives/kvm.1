Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717559;
	b=F6JwgzWBauf3hYA+qIbgkQCEM5CCoPgxZPtRVo032UQvqXUZ7QWK8ZCWzzH7L79gjiKO
	 jsBeOM9jPZpxCgkKZY4V4q7VTnrMHg12kKIELXz6sOgcIIwDlTxdqq6R+ojgIiLs/0/4f
	 EcDDfxpmWtcNAlTWWiiJyh/crJa1Xnbnxl/cSw8n3JJ1gbu8DxBCQ0JL9XcpL3hvhATF9
	 Xb3zFoFSPbUe8UZbQbM/hlMhUsKUENaA7rc2vTapyKLkWsjwdLAu4tn5otrWQDJA+HmYg
	 OHfFGiSj/YxPORDFuZVkzgaW+b/wB5ZH5/qINy6wgb/0DS5nvE9P04KEDDkz9zfQHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kO4wNsaR8ZvPdkmniIPbalgalyS9hOuY7U4qKMyXhGg=;
	b=yC4uSSgn5XHxdyIpPsYGHIDAZmbTXpRnigLD/F/QsfihZjUR/19nDFU0ynYLw9iqCYFL
	 gcK6/wOh021JvrtJUqCKvsYc4GJgQvKcxnT6BMgyJAY3MxXAD5GyQbaMgfPS1Lj1sX8yP
	 bxoCHYnHb3wkHBd1j3v7AiiDFCUMxdKjYsd/jIyiU6ZkNQakZ7CKB5Yc6nn0v2zftMUKJ
	 cKM62yyv0Qw2SGz3iyse1l2jmc9DV9sRvU3SMzII2CkqVl4dJnnHlmf2YJGDQ8Q9M2Jt3
	 H506Or7PT3yl60/J87ddVbbBLFWz0F9nsr/Hdq+jSbBWiP+qIml7KpEjoXatMBw+HGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9h3vDGc;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8185B606A68B
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 11:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8185B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9h3vDGc
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so65666425e9.2
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 03:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717558; x=1799322358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kO4wNsaR8ZvPdkmniIPbalgalyS9hOuY7U4qKMyXhGg=;
        b=h9h3vDGcfczen0UXBT38InE/8/hOaFNMpZDHRxtKHZFUqjNASG6DzSVGZVbNMJY9mh
         Ca6DYGZehyh4FLVN2Di95qVXHBD6BjbDWlfQR2tHoSLh0iDAvZ3atCRQgQxBGtDVXNDV
         2/tA5XUkBuS8YL28M78Z+PUNtYbJLNWDDEqRY9eja62I62Pk+B42bMvs/BDKO1GJApow
         1mxQVziYu3WoaThywcatmv6PRaCvSlNZHPyYnMpy7Qr7Ftt7Exm76da+tBr4YkNHmGol
         yyDE51eguCXxoaUTo3cvmkeWS7V7oKlTrMWTR1iWvgQHpJ3RXuYENKnwse0LzL5q9PPz
         y8oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717558; x=1799322358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kO4wNsaR8ZvPdkmniIPbalgalyS9hOuY7U4qKMyXhGg=;
        b=r71i5jnMKLRT3e4F0X4CIdIthG1z++KWXHIl4fknjng+nNWTGHTbyl/zynEzmzQp5S
         nxFd4mcfiUvoJqLPZ77eYgRcl0qN6XWFKqveYMkAZBey3vZDQpHiiIc1rjqQIMW9axIc
         xcwBHxDIaf+9YVbOCnrQhDU97PFCnvkwEM1Z/PCUPi20Fl8xaKdrefpJkXtKS0rtOESj
         SQ015vcFMcV1MfQE//gwHIhe+DoCm4tpiB7v1TnhkHYQFCoowrgaTvCt96af/eM9sDpf
         QUa2gJM7jJHKkR8TdUmNmrYnG7p3wZamE52nEOU/19hirJMPiXlcSuF2pWRXJo+BZNxJ
         1XbA==
X-Forwarded-Encrypted: i=1; AL+hErHQ24fxrU2eHNImNPA1woRMqL6al62BEHp+TrfZKU3G1aZzI8lWWCqKVto1chYNYFe6Cko=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIVe4InbF4LVU+C883wenkkTwY4PgGVtiIzbSGiIhpxJSZgDmj
	Aw5J4QX6KVMD5x+gupOZsNpi9gN8zQp5UUq73AhOTYr66wVYHx2/DEXx
X-Gm-Gg: AZFdTZfULI0He4nFgDeXzMdJDaerj3GQ3gfklpB1T/jNl5kC4ek5v6+BqBWa3tE0mRH
	JMMRExOFu7OvPzDD9bWqcDpHHlQ/SZbNOqTjadWaoW1s1kN3cb6DGg3SYSSyxK5MQL1XprlRAfg
	mjU5aRdlCRH5i1QPZLqYQoCS86C5Rh9qfCe4Uhyw4/sa5KbLjsDkWzCIm+1iE4/AFveuF6UbGgd
	7I+2bZXkt5QD3e2LaFU7mprsgPZdeQ8TsneNcjwMdjXjIJoITgfTj/KZHGtMUW5RhQoNroD8yxy
	MLu+UEV4vcYPKwwD5bKDmqUEyRjPxvAEvfHYSlsoKhwuaVyspdchsR09KJrMYkn54m425lrGowk
	IJjGRXJW049afFVOzHdVTVIubc7fM53kPdVyGJZ9SYZbSpo7xwGUHGiI+ZFUtPvxSUNn2Zz/eMM
	ZVDfvKeJ/6c+aj4D9u+Qpv5ZNOrRhla8DCx7PxtGDYlWp/j0MHA4sx4E6M3VxvpOv+ZNJ6JO5If
	VR9OZWStJeStiu0+ykcDEtKFeg9CLrTqf7hP6EpZXrqRfevcaaMOjt0/zZXhyz3ps7bTd9Pw4wv
	6p2bFeU/eTKt9mJ37C7bjvirNv+KTOoOOvHTBelXHtUKBJ1erkcMDSyWca31
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr247593125e9.11.1798717557797;
        Thu, 31 Dec 2026 03:45:57 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1718a4862sm15507001f8f.46.2026.12.31.03.45.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:45:57 -0800 (PST)
Message-ID: <2b4432c7-f492-413c-adbb-fd630fc35bff@gmail.com>
Date: Thu, 31 Dec 2026 14:45:55 +0300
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
Subject: Re: [PATCH v3] vhost_net: do not busy poll a virtqueue without a
 backend
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261231093431.296805-1-omermetekaya0@gmail.com>
 <OS3PR01MB10251BE22A23870BF6C6A8092E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <cd487c8e-79a8-4bb1-97e2-268e5088859a@gmail.com>
 <OS3PR01MB1025151175E87349AF5D0F934E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB1025151175E87349AF5D0F934E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 14:38, Jiaming Fan wrote:
>>
>>
>> On 12/31/26 14:13, Jiaming Fan wrote:
>>>> vhost_net_busy_poll() disables and enables notifications on the paired
>>>> virtqueue without checking that its ring can be used. When polling from
>>>> the RX path it also reads the avail ring of the TX virtqueue.
>>>>
>>>> The ring addresses are only validated when a backend is set, so vhost can
>>>> access a ring that is not in use or was never validated. A backend alone
>>>> is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
>>>> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
>>>> prefetched first, as handle_rx() and handle_tx() do for their own ring.
>>>>
>>>> Leave the paired virtqueue alone in these cases and keep polling the
>>>> active one.
>>>>
>>>> Found by Sashiko. Tested in QEMU, 30 runs each:
>>>>
>>>> - backend on one queue only, both directions: used->flags of the idle ring
>>>>   is overwritten in all runs without this patch and in none with it
>>>> - both backends set, ring addresses of the RX queue cleared by enabling
>>>>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
>>>>   this patch and in none with it
>>>>
>>>> Busy polling of the active queue still works in all cases.
>>>>
>>>> Fixes: 030881372460 ("vhost_net: basic polling support")
>>> I replied to v2 by mistake, the Cc: stable comment applies to v3 too:
>>> https://lore.kernel.org/all/OS3PR01MB1025169B28D8DE0157E19E476E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com/
>> You are right, but they still do backport when I dont Cc: stable, and
>> when I did put that for once they told me its overkill, I am not exactly
>> sure when to put it or not so... 
> I remembered that rst: `fix a real bug that bothers people`, this is a mem corruption by normal user setup with poll-us set
> 
> I think the "ethtool -G" example can be included in the commit message, so that maintainers can understand the reason for backport。

Makes sense, I will do that. Thanks!

>> Looks like some bots/automation handles
>> it. But yeah I should still add it when it is an "important" fix so I
>> can put that and resend after 24h if its not applied yet, thanks for
>> reminding.
>>
>> Cheers.
>>
>>>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>>>> ---
>>>> Changes in v3:
>>>> - Also check vq_meta_prefetch() on the paired virtqueue, and do not read
>>>>   its avail ring in either direction if it is not usable
>>>>
>>>>  drivers/vhost/net.c |   18 ++++++++++++++----
>>>>  1 file changed, 14 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>>>> index 2adfe3678f..cc92391525 100644
>>>> --- a/drivers/vhost/net.c
>>>> +++ b/drivers/vhost/net.c
>>>> @@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  	unsigned long endtime;
>>>>  	struct socket *sock;
>>>>  	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
>>>> +	bool ring_ok;
>>>>  
>>>>  	/* Try to hold the vq mutex of the paired virtqueue. We can't
>>>>  	 * use mutex_lock() here since we could not guarantee a
>>>> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  	if (!mutex_trylock(&vq->mutex))
>>>>  		return;
>>>>  
>>>> -	vhost_disable_notify(&net->dev, vq);
>>>> +	/* The paired ring may have no backend, or its addresses may have been
>>>> +	 * invalidated. Only poll the active virtqueue then.
>>>> +	 */
>>>> +	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
>>>> +	if (ring_ok)
>>>> +		vhost_disable_notify(&net->dev, vq);
>>>>  	sock = vhost_vq_get_backend(rvq);
>>>>  
>>>>  	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
>>>> @@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  			break;
>>>>  		}
>>>>  
>>>> -		if ((sock_has_rx_data(sock) &&
>>>> +		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
>>>>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
>>>> -		    !vhost_vq_avail_empty(&net->dev, tvq))
>>>> +		    ((!poll_rx || ring_ok) &&
>>>> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
>>>>  			break;
>>>>  
>>>>  		cpu_relax();
>>>> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  
>>>>  	migrate_enable();
>>>>  
>>>> +	if (!ring_ok)
>>>> +		goto out;
>>>> +
>>>>  	if (poll_rx || sock_has_rx_data(sock))
>>>>  		vhost_net_busy_poll_try_queue(net, vq);
>>>>  	else if (!poll_rx) /* On tx here, sock has no rx data. */
>>>>  		vhost_enable_notify(&net->dev, rvq);
>>>> -
>>>> +out:
>>>>  	mutex_unlock(&vq->mutex);
>>>>  }
>>>>  
>>>> -- 
>>>> 2.43.0
>>>>
>>
>>

