Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553460;
	b=PEg2zQcglMSEho6QIsaspj2fdzeTysOk0goz/OqaOudontX4sBdGbFqAnadYknlKuR+6
	 e+k8roWy7HqNWzepbgqVwsvnjYTJI47EvaQg6uFGFk2nibVyFIrgC/dUJ/jvE08M/On6I
	 WuPp66K3b5dOgxJb/pxjkB3dM0/t/JtcXQgivQSOvRUAxSXokrKiIflmFeZmLz++yh+mS
	 kuBmauigXFjjhOcAa91bTNpxqVLspFoAUTVGAz6Q1sdtWbW2G2MZPEneh34jD28GEeTwd
	 3dARFjkUniWEc3djMuQA4mQhftNKmVytxrRCK2uXvpptCeD3WJTgHSilaZI1TPKQOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
	b=4q6nRTb9HCS7jFVDgrr0/GucO2d/ztpjXdfS2LIxLObXq/xv4lLieO02iz6Ab4Nvdk96
	 eS+0G/a9yTaHtO3JlxJHaq+3rnuLT8zMit7Spd0y7ETNzw6UMFe7+itQysekpNEdW/pA7
	 aqM/VibwrzWqUjiecUOsYFWSdn3Gc1w2uY5NSOt5Cl6ghOAbLumsu1X1ksiYyhrpaTGGJ
	 eh4yd8s/ZrXlw4/8hNdINc2gpKc3Pt3pdbmrcMjyuu2WlTEN52Glr8JkttRk6a0tI1hlP
	 WuAFFPsHMGb7XCH+N1WMbuNfEIyZbVxQgN1Th2ssLHfWzAW4deIgmahFC1KVl+dz82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGtZPiUY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F33606A682
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 14:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F33606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGtZPiUY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so43602355e9.0
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 06:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553458; x=1799158258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
        b=RGtZPiUYBGIeEMOESfPrYzf45fQTnmmZteW2dVHmQX7J45znP0m983GZ4ThQA0BO2e
         lSLI9xDjItW3bAyQlVD+BR5eSBnj8ena0uFlhyVMkMka9uL8OH5Yg/ROUeR6vmlo9IqC
         mPxjyDw4J7ktgmfmCIA3TcHF/1tLvZ/LebJCAj8XCGZBqtj03GrHU8/zXyLRMsYqp52S
         0b2P0BbB6jBImjUf2wDlDgF9LMGR6csc1KIFQKFge/NRIGdy1Z0wfflBNq0P+5gUkhpZ
         G13dDbn49Nt8tzDMfopZUibjCqr3IAFpmYx7gas9GQ+apwu3D741goZNDnKC2pEZEOvj
         eP3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553458; x=1799158258;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
        b=hMLD1sfHYXpnOf+wCGzV8++HKdbu1ACwmlOkxC/HXfNp6iX6+XVOGvZq7V4k6XdLxg
         eQPh8c4CS3LE5OUDPEqknk7ZsTdEmkCKT2z5zlyoopmuW3gexMVJyD/dYFlEuSFfDyDl
         8UOG5cBZagcQx025GrcdaRyvJ8ki03lYeLYdqH1kVXCqMcIAvnl/+/OOsItOYAOeqln+
         qA17W/x6dOJertRnuNDI8mQzFfVreMMh9rDgXXRZDkUFuWHuXa/PhFXyippW+1EBYJ0C
         52CM+nYDp/WnfivCXgSPv7GV85htfV4NBPW1OanjKzc5KUIO627PUxB7WLyqTXOq3UEo
         PueA==
X-Forwarded-Encrypted: i=1; AL+hErF3svu46Edflu8/Zot/W+EQW3uH0KYVhBkTwYcbqVmL3udLCQ+rei5xebV8sNo7a9r7uJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9YpnsLGK4X4SLYryeL42BoUt4ZFPVwU2kG7M8bMv6b04UNbNo
	U8sgnfkjjFDtpAdwmqG6mNL9xhAThnolg6N9sflcbMhO3+AvxWps5vkI
X-Gm-Gg: AZFdTZfIvLks+zied2pFA87kzbTtX7tQGQOo1iGijfWWO83+D8wPOmTWFQ1/xf5BtzR
	Y45qSV9m2wyYMxIs2SwEyiO/1Y5yvVCQB5W91m97DRo6ME5OX37vgFxsJVtOMIUINFKGtZ+Hxb0
	P1CLj3OOdJoM/CyKXP3X3HWO7KpI8KJiBzmBzQ5OCy0qqzqTcsKDyMrBzZDNmQHPcdwHiPGYBlV
	E4SM9GiwKPDCD+VUgwEJcliR379RgltafjfYuokx+NziQ7LVmX2zeUwo4cSeAV+tVJXmelfQcPZ
	h6JdjnJ84nptoOSFWaZoK699yIq8CoMOon25GQdX2lsGhTqLvcUm6CYzjgE+QDo2VS77MlLzk88
	Y0voJjcMx+SG431TpPinnLmyOTNRYxgIfARhStmJOTi57ACsuQcdszJi9xbe2N+8CJl7j2r5CHp
	18EEs0Rn7U8nc53Bo5Yxlz4axWPk2gTYpPLcBlT40sPWtiVT3eRb6hwLuhrBx1hYtnFf2+pX5jD
	+J4DFyoGMmYATSdN9PZxib5xLC8ipiaum9tx+aEBusJBiMmpTmuiin8zaj56ryPYx5lvfbOAfag
	JJ40yjX3Hgprk7LdGSRzBBWm788dV6xvbmKwpQ8Nr4m01/0i7vc5fK/4nx1E
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr274955165e9.22.1798553458026;
        Tue, 29 Dec 2026 06:10:58 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm391774205e9.9.2026.12.29.06.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 06:10:57 -0800 (PST)
Message-ID: <69986266-09e2-4114-951c-865ba9814156@gmail.com>
Date: Tue, 29 Dec 2026 17:10:56 +0300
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
To: Jakub Kicinski <kuba@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
 <20261228145114.299232ff@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <20261228145114.299232ff@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/29/26 01:51, Jakub Kicinski wrote:
> On Mon, 28 Dec 2026 16:51:19 +0300 Ömer Mete Kaya wrote:
>> Subject: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
> 
> Please don't tag vhost changes as [net] unless you specify a reason why
> they should go via netdev and not virtio tree.

Okay I thought net.c should go to net like virtio_net.c, thanks for the
info.
