Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202406;
	b=r4uIiA06jdVzEd1Y02mfLdZRN3rfsxwaoImz2hTc6Wq/elWYnHq9dtp34Vo9tr75cBts
	 +f7vlDp4XW8OY59FE/wXAHWJxYOPg8B40S3iwhECw5Yqar38NgXSZxWWUQt02pdQ8xD5d
	 kS48YSTxKGf+t20ccuku7hf32y214Nvi/6QU8bkK92fF3rBYhnuJN+jhnsluZ9E97JMt2
	 yKhZ+va0YThisE9nnxciQTrejBaAYtnvkWCDnt6GPQ68bimfW8WazTS8NRozcaoT7BorR
	 oEMeHNiyc683j8P3GxAIph+JjB2y9jeBFsIxIk8N0unHilsVelpg2rX9kzkrp0TPvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202406;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=58+0OR09zcy3kXqZHHhq3ZZaT6fRes2GGWeXUfu+EJ4=;
	b=oWYWlr9UH/O2+aXJKc3jH/MN7QFTTLPbxiExBoTzCaRxV0soBNHmk7Isr2Z/bas7xGLs
	 pfTyAcP0CtIWPgXWZneVyTZ+mEKtTwlL3dI5b5k8CUhLg/hfpXCjxuRefceoBZg7Dy6ik
	 p+3lSnlAKgPl1Qmo5RCR+DDo0Ez6KeQtBXxZylFkdrRP+iG4Q+6G5sp2Rs/gG2wDgbE0r
	 8efpbnOYqMwwTpFnRMbPHy7QIOmvQPvS+2Mw7ALgszqyRQdehO3nfPFVRO8vI5kjOmS3X
	 lRFTfBq/krsNu/7zhLGMGyZvy05AB45HT2hfoOaz3kZFfMzzY8efhPrWkH/m4Q66eyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U1k2UWPS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YxZ6vMLj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C616606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 09:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C616606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U1k2UWPS;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YxZ6vMLj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796202404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=58+0OR09zcy3kXqZHHhq3ZZaT6fRes2GGWeXUfu+EJ4=;
	b=U1k2UWPSSVZseJVtBql6wk25SSBOcPy2EarMl7VlfUaV/akisb2FND/9A3zfhzPGbGSrcT
	SuCpL2WmNSud1gw0d9ujMuG+7sJl8uKBykwnMzikEXzjg261oV73PmapVzPWe686bF6D8+
	xq/CcYt1jw/QOwf0NUkR7/BpL7PrIbw=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-399-t0ys6kr-OvCGYmQx5TyVxA-1; Wed, 2 Dec 2026 09:06:42 +0000
X-MC-Unique: t0ys6kr-OvCGYmQx5TyVxA-1
X-Mimecast-MFC-AGG-ID: t0ys6kr-OvCGYmQx5TyVxA_1796202401
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so8568591f8f.3
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 01:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796202401; x=1796807201; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+0OR09zcy3kXqZHHhq3ZZaT6fRes2GGWeXUfu+EJ4=;
        b=YxZ6vMLj4UZfijm1tf6SSFdpBZaJMtqK9Hn620geCvPIyEwRenDzZ+PXE2oeLFAz87
         ofLT8GQVmfN4wpWEY11gfk09FXxwIf7PHUJBE8IhbMjTWAjoYgPzb4ucG1hAjj22Y+1G
         CiIxRlHacdFPH+H4Db4I/KpuO8i3EZKmXiqbYb9FPIev+F0sc99pbbbO8CRqHHkw39WX
         0ny49Pfy5e9mVR2PJaEuXdGCavEQhXXK46zK7r1OKpB5vja+9m2hn5mfTuco+aMT9uNN
         nvJXEZE0PHH/Ko8fUxy1onOZi/oRnkFv0kkuG1mPlq4Ydb/yIAM8o/32f/0vPaBfXIRR
         5a6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202401; x=1796807201;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+0OR09zcy3kXqZHHhq3ZZaT6fRes2GGWeXUfu+EJ4=;
        b=oPZr8KxYUMwSCHTubV3dVxjEwm75A//81SySkdYyLYX5ODK5Wz6zDe8YYfGtdiyQqv
         /bV5EB+8yKlN81MBu4MqlTGLt0dDe5Ve5BFfIkhaLULka7n4Q5eVnM0iqnYg9KK54KA4
         xVk1sn4cIINThkMsnTdNaF9pck0yd7qbloShnMOq3ZAGZB8TpwElDVKqI7rqGFK5fa6Z
         kZH4sp32eZxLp3hV8h31e1Pqsz9aZ+IrCjSewNNF7rw2msQMp5/O954AojF+Ra7zbWHF
         Sp+CLsCF5yu9NT/98YVOSyxlEoEH6SxfqTF5vcKICd4boFZ5JREgh0t0DpPa7THOcWSi
         R4yg==
X-Forwarded-Encrypted: i=1; AL+hErH0Dvg71v8D70a+trjFcYa/ZDb/eWSDaw/3qLwi+K77EuzT2TX4E8AN9KnfhEma4J0RcqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EqagbBi+GYnI+wZDg771S9hgtGk5f0k9uBk+VGt+zX7Lw4fLF
	AYkDAEO6o94rgOG3kft8NVyBFLY/vZ6q/nW11VGqbPfqLotsaxPOAp5Pz3R2SMksJXPqASNBO6I
	VAyGRPdzpXxAMzlesjurL6EOW2cmKKvy7Up7UUt0mUsuP0L3Z+3MNkQ==
X-Gm-Gg: AZFdTZcH0WqAn668KOVeK03j1i9YQuLLs9rVpdJr9aD44NQ5+Uy9m1Fw5nVp9RaDbGj
	6F8Oyy7H4xeYe0X8mNbeL/3/Xfa39pwk81iCDoJ6c2T/cg3oArluhFejLYxV79lB2hOrmzN3a+3
	OhtzhmOdFF9ZNSPGHrQH6a9hPZyLrkkogS2frV2YCzjFZKzdLF4+kQuToT8P455nC2iyDG7b6dq
	25vPb1U+IG2NmQjtm53ltgV+9/VIAcPl+otJUV7F3oc2RtTbtl8GVbCF9LtoMICh8ou/153CsE4
	cdQWHEBcHuMSIXqU6h0x6vUeRH9XQG7iY1SZKzB7InJZP5KeeRjpC+JzZ8bCh7xFxmCrQZZIQDx
	XEDqtFXa6wDkwq2jd1vYGEhMz7w4FGa2wKU4hvHFaHrTBiK49JXTMTRTOVBhRH0xlYE349jvL5d
	Pr0qSjkTl92k947Q==
X-Received: by 2002:a05:6000:402b:b0:4a4:f86e:d97 with SMTP id ffacd0b85a97d-4abaa976a91mr73060546f8f.1.1796202400924;
        Wed, 02 Dec 2026 01:06:40 -0800 (PST)
X-Received: by 2002:a05:6000:402b:b0:4a4:f86e:d97 with SMTP id ffacd0b85a97d-4abaa976a91mr73060509f8f.1.1796202400337;
        Wed, 02 Dec 2026 01:06:40 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm78356058f8f.31.2026.12.02.01.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:06:39 -0800 (PST)
Date: Wed, 2 Dec 2026 10:06:33 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio Perez <eperezma@redhat.com>, phind.uet@gmail.com, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost/vsock: wait for RCU grace period before
 rehashing CID
Message-ID: <aw_ahizdIqG-a7dt@sgarzare-redhat>
References: <179602872770.13688.17108715679213800277@126.com>
 <aw7fDHS1lUMOlvb2@sgarzare-redhat>
 <179614298864.2872.3567081270371906851@126.com>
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
In-Reply-To: <179614298864.2872.3567081270371906851@126.com>

On Wed, Dec 02, 2026 at 12:36:28AM +0800, Bilal Hashim wrote:
>In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
>assigned, hash_del_rcu(&vsock->hash) is immediately followed by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
>waiting for an RCU grace period.
>
>Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
>its next pointer while concurrent RCU readers in vhost_vsock_get()
>(called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
>vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
>This can cause RCU readers to:
>- jump to another hash bucket or terminate early, missing unrelated active
>  vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
>  to reset healthy connections or vhost_transport_send_pkt() to return
>  -ENODEV); or
>- loop indefinitely inside an RCU read-side critical section (RCU stall /
>  soft lockup) when two instances in the same bucket are repeatedly
>  rehashed via VHOST_VSOCK_SET_GUEST_CID.
>
>Fix this by returning early when the CID is unchanged and calling

Is this another optimization to be fixed in another patch?

I mean why this 2 changes should be in a single patch?

Also, this maybe can be combined when we check `other`, I mean something 
like this:

	mutex_lock(&vhost_vsock_mutex);
	other = vhost_vsock_get(guest_cid, vsock->net);
	if (other) {
                 int ret = other == vsock ? 0 : -EADDRINUSE;

                 mutex_unlock(&vhost_vsock_mutex);
                 return ret;
         }

But again, this should go in another patch IMHO.

>synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
>and re-inserting into vhost_vsock_hash.
>
>Found by manual code inspection.

Since you just ignored me on v1:

mmm, really, it seems related to 
https://lore.kernel.org/all/sashiko-outbox-222286@kernel.org/
no?

>
>Fixes: 834e772c8db0 ("vhost/vsock: fix use-after-free in network stack callers")
>Cc: stable@vger.kernel.org
>Signed-off-by: Bilal Hashim <AeeSec@126.com>
>---
>Changes in v2:
>- Drop READ_ONCE()/WRITE_ONCE() changes on vsock->guest_cid, which are
>  already addressed separately by Nguyen's patch (thanks to Stefano
>  Garzarella for pointing this out).
>- Update Fixes: tag to 834e772c8db0 ("vhost/vsock: fix use-after-free in
>  network stack callers"), which introduced vhost_vsock_hash.
>---
> drivers/vhost/vsock.c | 9 ++++++++-
> 1 file changed, 8 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>index 88a3103..622b9cc 100644
>--- a/drivers/vhost/vsock.c
>+++ b/drivers/vhost/vsock.c
>@@ -856,8 +856,15 @@ static int vhost_vsock_set_cid(struct vhost_vsock *vsock, u64 guest_cid)
> 		return -EADDRINUSE;
> 	}
>
>-	if (vsock->guest_cid)
>+	if (vsock->guest_cid == guest_cid) {
>+		mutex_unlock(&vhost_vsock_mutex);
>+		return 0;
>+	}
>+
>+	if (vsock->guest_cid) {
> 		hash_del_rcu(&vsock->hash);
>+		synchronize_rcu();

We have vhost_vsock_mutex held here, is this okay?

Stefano

>+	}
>
> 	vsock->guest_cid = guest_cid;
> 	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
>
