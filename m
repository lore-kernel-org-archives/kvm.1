Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351786;
	b=0LrKDxMqHQ0VpWXz4L6hXCiZE9V5CsnOtir4yC90vmUtCN/BpAENon3YhX3v/hNtI5hO
	 LT6dyO9GIb0JwMleVQFPHcat/1Rj1u7BgZWhPni358Pj0SUz2C0J5/XV2tmXj7FY/3zPj
	 2QhrI9MuyPKQaqIR5wfjKPw87cIOU3GCxA68iWPc8s/bC3zYUCIYLtN9C3t8vnyJH7fKs
	 EGoZ6cumn4glpZYJIhQ3fhJ6a1cGpOmjlBfFqrRElIWEBGEVa1/UWSfJ63aK+u3UJrtdN
	 WNg/KUK0r2mWrDeu3+MCM0qaa8QWs6zXRpxiVIfrk9dZPitYeCPbAc6/33hteZRLq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351786;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=4YmViqcP1sOMELnyd3BFkAZSH4Zg8ZfsfbR/6Uc141ZArzXGRQ4xsaQkPKk5FeKVDyBl
	 nq3KJX13PvtjJbxFbBTL01zEcl1eGIBHgQrd3C3gjkGsRsqb5GDOsL1gxROrLs1L6SFEl
	 IGXgRjFEkNVxWfMClCbPvemV8LGMx+clMtKp/BSq0r1vD5kKXkGaPV/AjWh6GZxQPwsr7
	 M1QOS80zIeQBESvsWNb7TyU8xvvKfBI9zf9M1peIeFTbaVyQctAgDp5Tf5Ub+ZQRJNFTX
	 2dQABC/aqDZ4yRhQCjYyt/o8MXjDaCPjOTeDp3TfStsigyUo2H1ikbDeJ9BEs0EqVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="WE/vLqXe";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZBzBVg0f;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6530606A338
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6530606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WE/vLqXe;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZBzBVg0f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797351784;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=WE/vLqXep6/MGUcVmHJZF5z+yRsjvRafcsHv9a7OXlMbpnyLPVqR0esjHMUkKaOXpuXl01
	zsDg+1TKtvwqsGVgx8GxVI8JZVQMzdxdNQPuyneElP7xkZm4yhqQayWIwlz/lMUjzAQ6/F
	kfGJJHq+05fpLPH3BA1zGHr3wXQnvPM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-137-8f39KqFyM1eWXalabd7Yrg-1; Tue, 15 Dec 2026 16:23:03 +0000
X-MC-Unique: 8f39KqFyM1eWXalabd7Yrg-1
X-Mimecast-MFC-AGG-ID: 8f39KqFyM1eWXalabd7Yrg_1797351782
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so718498f8f.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 08:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797351782; x=1797956582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
        b=ZBzBVg0fuOkTaDWN164jHNByE7cdMXQwjNneIJ0HhNOeTIF4YnESjQSmzHJs+L79dO
         tSBI5Uh3DyG1XgxoGJNmUT7Q1IT1vH7QpMI3fbvcgxMYhSQUKa53Dyqnw38DAYbV/npH
         JZQn8ckMcnUqtkBHQnLfCeh4ZY/Lm8oLOjxwm8UtWJLrN8p1TYnEYfKsYfDObZN7Rdpz
         TtikD1asir3gy0Ig8xJb6/WUHo4IlaiUHzZZRYLeibAHxmMgSLieBmItA8jJi2VkzOBe
         kxHLlZ/EZUwBDsfH4C8KT+WM2LUDDGX7yMztHLLXoVU66Lj0HKR8RVcNU2eqChdsipdn
         ZYLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351782; x=1797956582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
        b=inK6WRa4AtZVuuooATFFe7WsWJ7oQy0guqSYtCebrcaHE8r5nlWjQdbKbBklza77GK
         Pgzi17y8I+m82bqQoB+4OwgcPk/hw26kQa7cMde+Z9+XQ3GNmTyXlHDOAu7qfh9hJFun
         eNkKfJdLbp8jVqcB9ayiUCZNwg1fKuqwi+WIBKHUdCOn1PJQJ+598xrbRDb7WafeOOif
         K7UFgNNxurFhRVOtLeIAYu6K64y6gIP3PJFPdepJoUbbM7CzZWQGCWoWYpfCsPIBF4qX
         oF8+WPwWMfc2fdAcS/arJi57R+iCfVxm2KUU06SxC4PVkR1IzVDzzlsxyuR0bvTRFI27
         asrg==
X-Forwarded-Encrypted: i=1; AL+hErHnmdB9REt3hpcJBf1ym+/DL0WQ7/U4DQ30zoYnjW9a8yLrx6D8JHs2YDM100VyfF9lW7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH61Ns7XC8YYDe1K5SAwkDljOYfLW1doP7OsMjLV5GOA/0B3N3j
	sERX27gYlNlBbLdsq+nv+0I2zjxM6w2kkyMb588OkhW6MYMDKzarkZh9nth07IgFObCdqNZH/oy
	FgdFeVbpcVD2drwe9dJ0SaE2MYztBhtUza2ilerjPPq7yHY750R6AvA==
X-Gm-Gg: AZFdTZfSHpdMHlrl9GM/jLsbfm154aLToiP2SbllWJsXEXFH70gcA32pXi/naFNNvGx
	J5xmnfeY3yDwT6A2biM4+PtikFrgxUZ+0ILcqT2fcjl9niRAwqoVZoUG1oiUMY2lmYLByY9F1xR
	XhG0w90guLPSuphpFaXX7MFXH+yJyZCKHKH7I4QnfechMH+5+D2wrRVYtIb/14Tp6FjQjGOfNqS
	aYzZCRsdHXNwbQzKTAsTJag/LfCEA3flfIET7jI0DTm6HCwhOooAgNio2A3qRw4KAL/GNwx0P9b
	mqXO41tnHMY5jeXbzKQvY3Kblzrnz0BAVtEeqeJ3tdEcyNxcpG+zrReGHTKes12Mkf5iAd0lohz
	fRJN5f6lbL1vHpyxZsMBOGujoRKiQpO2zZ6LsvF8lCayokLkrrlCyXH8r64SaR3c/
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51313615e9.22.1797351781774;
        Tue, 15 Dec 2026 08:23:01 -0800 (PST)
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51312395e9.22.1797351780718;
        Tue, 15 Dec 2026 08:23:00 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286deeasm708915e9.3.2026.12.15.08.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:22:59 -0800 (PST)
Date: Tue, 15 Dec 2026 17:22:54 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayFn7OQ7GudPFapx@sgarzare-redhat>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>

On Tue, Dec 15, 2026 at 04:59:40PM +0100, Michal Luczaj wrote:
>On 12/15/26 03:47, Bobby Eshleman wrote:
>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>> vhost_vsock_reset_orphans(), which still sets sk_state to
>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>
>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>
>Right :)
>https://lore.kernel.org/netdev/20261112-transport-reset-state-fix-v1-1-5698375f52a9@rbox.co/

I saw this patch briefly this morning and told myself I'd take a closer 
look at the ML because I thought we'd already fixed it, and in fact...
Thanks for the link :-)

Why haven't we merged it? To send it to net-next?

>
>Note Stefano's R-b. I don't know, but maybe you can carry it here.

Feel free to carry it:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

@Michal but since you sent it first, feel free to resend to net-next if 
Bobby agrees. Or at least we should at a 

Co-developed-by: Michal Luczaj <mhal@rbox.co>

Thanks,
Stefano

>
>> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> ---
>> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>> ---
>Something went wrong with ---?
>
>But anyway
>Reviewed-by: Michal Luczaj <mhal@rbox.co>
>
>Thanks
>
>
