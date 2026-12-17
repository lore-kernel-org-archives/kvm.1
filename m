Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503530;
	b=Nh4Utxoe1NlH8t5Gn6vQFEhAh9ji0EL/T9fLPhQvTX07eK7hWK0iL0wjvuRb6mMtaCep
	 Iok2RhYGXXO7OHYDLDdviNOSSZPu6BORC6IMdSY9Em96zdqJyIvvbDDXV8fASNX2sBpQu
	 dc34eAP5EPC96k2OPoD4mDyKzO/hoQbwEyKU15dJdUy9jjOz4ssnrwsaXrzzJbueqdfNM
	 sqIgh0u9V/E4V57qSJFZ5ofif3cfgX6zBL58Y2Salzh4ysY1XTVjFla50+iL1oeX9PO8b
	 Ve0y6iD7Epsa30gYEytR44B4TyCDaNxRjw9OtXeinVJdCFUT2EKbsrEz/MlydUIMc+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
	b=GvHCpYy1M/r5MiBZUqwzG0AG5SfTQlVqDmXLunfiQcvrT5IldfR7esi0rYeIP3QWmaKP
	 ZIUwEAdnQ3sc4Zpyzy+jU96BhFHF+v2+jIk9TIgRsA12dpOlsCb/R2zK0UNs9/WgETW7z
	 ep66pdKg8qjaSQIFrL+xuREDsbfVGlv+1Z7v43PIMsDLMJ6kDnxqOKlkIHmW38tbzgE79
	 uevdMUqcFY9HDzsxCEfYcd8X6eRC3qHbvYGDdfdh1z6rNewUIazuZvCgmPcPjNdRXbCyl
	 xmYML5uupWsPvR7FB/UT0IplnZC8KjLZvO+6f50/uLPcWKZxgJFM1mj7FpTZZXleXyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMitIuK0;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB83606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMitIuK0
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec2361c706so277471f8f.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503528; x=1798108328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=HMitIuK0NWKmLK+EKl2iWS0O+e/WO/2lDEsWLRpA3lRa0TH1E4wYreAJF+Ts98Uill
         kB0Eajy2I2vkq1y0NVnExVrqAJb226EWeU9O1UIZO1DLtwspjXjU9rJqvZqfNtNLwtva
         q3Wz5v0L22vjm4xPsKaTM/EoeLY8I2YGTBu+KEcRnXogGXZ8waaMz+Ecxy1Y45Bht9oJ
         mEguQ97zbSQ4jA01GSeP5Ilvq/0yzrIlgMwzfDAbAwNpxHuYxeOEDRGeYfbN7kTJG4jk
         CSj87kDgn+MVqzFlybhqOYLIUdGa/j7r/TYyNqA+P/1GzI7UUejdFbvxc4Ou0crJKLzH
         BItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503528; x=1798108328;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=XpFVHTJWdbyJc7ecIhkuUnrveoYkccJGD2+vyvfvlofKo1YP46hvyBQ0rc/GyFfYY/
         B1MWlU6k6mFes69YGUwYd53SdF3VvGMDjxql0AdJC4gVGDJXShAReG2v89HeZtd6fLZN
         q08hLTufnFcOOLp40vUTXmPUBhbMFNyo+zxTHgLidm+NBleIA4Xg6eumISjFyoLnnNZL
         JXc19JwgVLLd59oCGu/yJzQC7zlouw3yzGen1UzEj63UfBBxRUK09sZ9vm6AUGyuHic/
         v2HieHBdO7d0SnOHDHA5i8RW+hhkKRxIzc3JL04lwWC9B1llOHbgBwcvT2BdlwDGGs+T
         4cIg==
X-Forwarded-Encrypted: i=1; AL+hErE32RBrmxewL3oUklDntxMzGdKoO1OvsABo7qxjIvqB7GXJOAL5/aV+P5qnNqun28M6RXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbGolOv7qgaRzJPq8NXOuN5hxS6DXEQ880TAwOizszwdu2w3cz
	dShrrZfU1Rsds9faFa5Bk5aX+iy27NCAh02q5PIeSkGDx9kxYPYTGfmM
X-Gm-Gg: AZFdTZerOxSdXzKqFdtUI4lJpCeXppQPjF2xI9pI2yr7UTUgBoeb2ObK3eNUlZF8bMn
	xI/HK3WpdooxgjC+FmJLfgainIQCzHNVjZXQw1ri0TcnjVA70rHpEYXc0xQVHIARVA1L7kfhXNG
	Rtg5qfMriTBaR33sItdwmoef6nzEWrrLQbYFkktg5K6xk68l2y1EcLqf6SPNG2QMCUIWzl2FKlw
	pSFafNuXLdfBtggJGpjhwi1TOeL9LK0cogb4ZmyansCpjtVOQW2rzHhMirU4kwGpInVW04U7sMr
	D1u77LSCDjIhMk49aCC74l13iLWpZuLmG+ElWdq/60DUTJhQ3NR1Ao7G6Y0afnUquMK92BXnlwL
	c/5fWUzVzpP+lkRokB5qgXkd0tzNXB9wuq/jXZE3Kh3YgK5eluRnvWCMG17dL9jyZTbJAm+yp4v
	jwtIgf0hCHHutx4UatVslQ55Z8AjRDfjlqilr1ZxDtEF6GS/n70pdfEikN9thTjZR1idxd4StLU
	CfEfoJCZMf1/ekg4/wqRGG+FtbIXFWJ6/grFMhm5E40+CsgMUuFf5VXh3bUUvYJcgjIJhgBFoDV
	nBj7lrAGYLrDAoJTowMvmK9Sy5rEy66FcLm+LYcMAR7EAGXLA7TMDzGslBbWq5dQOriuSFtdSmh
	6KqaAaOK1y60RJ5K72ZBdNrdfs9cQdmAi
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr22206545e9.4.1797503527930;
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm255897575e9.2.2026.12.17.02.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Date: Thu, 17 Dec 2026 10:32:06 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jiaming Fan
 <fan.jiaming@hotmail.com>, Willem de Bruijn <willemb@google.com>, Yunjian
 Wang <wangyunjian@huawei.com>, Zhao Gongyi <zhaogongyi@bytedance.com>,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217103206.556b7e76@pumpkin>
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 23:58:38 -0800
Haishuang Yan <yanhaishuang@cmss.chinamobile.com> wrote:

> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
> 
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
> 
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
> 
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).
> 
> v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
> [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/vhost/net.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645..438a0ef11a75 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
>  			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err != -ENOSPC)) {
> -				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {

There is no point using unlikely() there.
Not only is it already an error path but the compiler can't actually generate
a 'fall through' path for the 'likely' case.
A 'likely' on the !err check higher up would make sense.

David

> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {
> 
> base-commit: d7125270506fc835861b11c289d2202fea9fc777

