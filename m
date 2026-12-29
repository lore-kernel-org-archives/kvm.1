Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566467;
	b=PJX7Go2NExhtJE+XqfMsZIhhImL9LDcoSYmp4Z4n/jIdhGePJJym3CGyRPEgvK219c4u
	 euxmikJyLnK2KpV/gIOvIvXVKs9ZshNuREJifPfafWH843fY3nmyy/IYHG+edt9dbK1Rb
	 gF4+NE5Afi5az8POnCUJympj9z7xNa2p2JNsegpawh8zvNP3Kn8w5ClISqWomPIVBPIFY
	 avFQwlOcPVPTKrPSQBcYnnRXw+dnzTvzXLR0VoW1RkQYsMGcbIXYlRrhG+yTI1SQ0boKU
	 THY98n04rA/u6Bncz6Es47BPvPesCwWV14xlBBk6f6P0k5hEXcvXjB8iZmfGcGkigUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
	b=5DJWD1ROBPQUFe5WgNxAlQCd/cgHkfz5zP1+PRILdcx4Vm20S2kuXTpRqxD3PQopTVVU
	 nKYuzqIaTkGP4fMnaZ+aHQr+3Ce7Dy9X9Xv0GVv5RB6FG3soWOO1l/dwrWNhzm1FXZ6/F
	 4PC0Sa4+FANuGNw0BVu/pttVdhnjN6tpV7lSnZG1iqTL+0a9dD/BQiDaBlQiHHT5MUkjs
	 v49oPIDimVeA3CvQdSwUbVYmSlPJ9MYHRit7++nKJCpPs3xXfNNQK/QLa0YR0KgiEghmg
	 kPxNrapeZWfeh/xyB3nRTmvJYPROer5HOEOAxH6NQe/0y7/32dJh4GSeVP9hpBDvGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MF8+eqhy;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320A0606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 17:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MF8+eqhy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso45757675e9.0
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 09:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566464; x=1799171264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
        b=MF8+eqhyI78fU7tiP86Tiwi1gdzYFxB3JMuuV5MT+gzrxvbNpLhB2URQxW7uLlMHs4
         aRGtaXi0g10+WmR8NnSfZqFqYEhiagk+U9lrGqoMjGun5AujJ3RTSs8tjrmB4w7boBM/
         lRLSPasmkkYApQLXP4kCuqE6AyEz0LzN1ZpLQw/0Q3C0Co3L9Hv9pLnwUYeoGdwmiEfw
         nonjCb0zg51xhsp7S0gkziZGeyHG3NcT97iGikrBUhgPQTlx6yFJ4/14zKBD4IC6yTVT
         cY3o+JuSHWDcDLM/YT5G03nlBL+8Z1zIvntZQ5NMue6lvonePuP23t5vC2kZoQYO/1fI
         f61g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566464; x=1799171264;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
        b=w2xphpxHkrJW2l4qLoYx2fvxV9cqPfmiWV6AUSNCam9CYdkrlbEL6NzzjFaouDIt4j
         XGxiOm/5I+HxUfVvfgoRx4qNuNuWh9LkStas96IW/yTEDj6AHwBEgHbzk0QfWrfRQQ5x
         XcQBQlhElpWnNy9zRafG6krcNMxTROWGC/LtEjkyoOVwlQW9oi0gfS/P965U0VyD2o60
         G7FJVGw0xDGynEkI8Q3qBgqAIYieBSVnBvUUG0q/MeZ/MSYgsx1ky4oAtRMVR9Cj91mS
         WdF6n21A6+QWkwQHvWPFGXYO4iDjHbNjQrSzf07943ZrwLoxJ3nxMjS93BWpb+fiR3Rx
         O8DQ==
X-Forwarded-Encrypted: i=1; AL+hErG3BSH1tIpfIXUHr7E4R4oEHjIXc5lskoj9dwEaBaYSz8OW2d6GBmPkwGuDPG/5+sNUqEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1umRwlH7xSrcLQNsq7xCFC3IEGdjxz2He7fcjt61Sc0YkcLni
	oy1G0FC7uIBmszv1FMPMLA0Jaesy8RlInLYPvz9vFai3P6Tl5DXjMNXq
X-Gm-Gg: AZFdTZeyAmFf4fYLHsXPf8SFKkxvHrGheccnsNK2Bfa/Pt5c6puqjNDAu+nxiz7f3AK
	3PhHw2I0yckUHBUz8DObE3N70TC2yrAEBj8e+TbCEugB0b+9PTWVYaIFaiJ3DlyEuAt2DLmaZfY
	PwoFfwH4KwhTDDXxHTwwO6Fb6Zi9QBa85gLptDNgLyrUNuDj83ksiYBuMvd5/bkydjdFULeomOk
	MMWieN4IjIy7m4uiJE9Y56QGaqw6Hx72ThOZlEUSZm8MA6NduMtqv0oheYK4SAaSHpTEJUpuL0O
	AHc9aT/K668Oc+oP4rCFfCySXd512NDrjLkPeDLDeOYIVPggvyQEVCWw+7DlZiWsWm8yx9JOV2E
	zt+VeayT4FFXH8NIfwHi4/Suk+3of2JgY/AOCWM9AQUjvBj/amL9lpDFB5dlan6ktpHP3aaXjKP
	2y6DoRoO1rFcyLN4mTL78xPV6VdFSNZ75lxjUbADX1n8UFDdGG8Qy/lnf9Vpz7x5OKxq+XYHDMC
	fPmZB2xMS+Ym0AykIrWAGW7Og7CQUOEFlDJ/Qw0gOqPkdoqN2lIaSgjF4X+18n36jaWOWXJZN/f
	dq4t4Kafvl8LHu4s7K4mp+NxmXI1Df3lLg8JFb8wOg2JrR/lok9PZK/UN949
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr349745945e9.1.1798566464523;
        Tue, 29 Dec 2026 09:47:44 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm495078125e9.0.2026.12.29.09.47.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:47:44 -0800 (PST)
Message-ID: <21547b5c-995c-491e-8a30-f2f204b0cbcc@gmail.com>
Date: Tue, 29 Dec 2026 20:47:41 +0300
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
Subject: Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a
 backend
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
 <OS3PR01MB102518CC4E72478B7D38C38DCE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB102518CC4E72478B7D38C38DCE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 21:05, Jiaming Fan wrote:
>> vhost_net_busy_poll() disables and enables notifications on the paired
>> virtqueue without checking that it has a backend. The ring addresses are
>> only validated when a backend is set, so vhost can write to a ring that
>> is not in use or was never validated.
>>
>> Skip busy polling if the paired virtqueue has no backend.
> 
> Does this mean that when the paired queue has no backend, we also skip busy polling the current queue?
> 
> Is this an intentional trade-off? It could potentially increase latency for certain workloads.
> 
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>

Not intentional. With only a TX backend, v1 stops polling the TX queue
aswell. v2 only leaves the paired virtqueue alone and keeps polling. I
did not carry your Reviewed-by over because the logic changed.

Thanks for the review!

v2:
https://lore.kernel.org/all/20261229174537.576145-1-omermetekaya0@gmail.com/

> 
>> Found by Sashiko. Reproduced in QEMU with a backend on
>> the TX queue only: used->flags of the idle RX ring is overwritten without
>> this patch and stays untouched with it.
>>
>> Fixes: 030881372460 ("vhost_net: basic polling support")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/vhost/net.c | 5 +++++
>>  1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>> index 2adfe3678f76..0be4981a344d 100644
>> --- a/drivers/vhost/net.c
>> +++ b/drivers/vhost/net.c
>> @@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  	if (!mutex_trylock(&vq->mutex))
>>  		return;
>>  
>> +	if (!vhost_vq_get_backend(vq)) {
>> +		mutex_unlock(&vq->mutex);
>> +		return;
>> +	}
>> +
>>  	vhost_disable_notify(&net->dev, vq);
>>  	sock = vhost_vq_get_backend(rvq);
>>  
>> -- 
>> 2.43.0
>>
>>

