Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137033;
	b=dM+RvCey7OExQH7jvqbeDOWzcjJIgBTmxB68mgqDL621KcDE1EONSDr1KklN1nEgd7e7
	 V5m5JNpbUlLEbY1ArSJTeodbr89LF0aKEi372plbRgCv4k1B4/K7q6QF7Sg+A9sRqJ645
	 Y48fLr5g8eTAUxRk+xs3WlBCpFtRZeovFN2Q7N2/qTX36Qw9N88Hxr2gpq2H83PFZkfqv
	 uBZy+D4PxvmLpMD/HFk23gUQoW60+8gc5D7ZJfUsAOh7EGGDPllUuzhYwLqcs77JOsJ4C
	 EXFWNy1gMMrYeNwkz62aVLXm8aCyVi2NzhSiFuIA3KrAHooak7jM7dcbYpWpM+Q8wVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137033;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
	b=S3ZfOli/Q9lgYyzW4CH7easBMpuZ9Yfl3trKeY7q78swb2noTE9wzYkKF6z+QJJuB249
	 4PwkoWokJCgM3eckVYmk2WwvcHPKt1xF1VhQst5EJQlBCGwV6COudfMce4reTjhjgn/Gp
	 5WxNHpCqC7N65BeuzBOLazm9egQgxNLTe1Pp99O3dPGJryRhka9aLw8DABLhMt8oNnnxI
	 yGj0a7VnhOoIrXwmNb8Q95ukZxWDT8HO4MP2PJ7YrOFIZniqAdtHsuvVm4vbV3IO5+wHR
	 XjtrVSw81cSyMJ6xfQjnYgq1X6x4wYVc/a0AK8canCEpqKrlhCPV8barveqjA2eS0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjtWgWFy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VJDFFMC8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80938606A68A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 14:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80938606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjtWgWFy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VJDFFMC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796137031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
	b=HjtWgWFyVbOpuKXwSXRFJaU0Nmul0bWrT9u31hBS/H/5kuTttQf/KZM4/7gDUYM1LhJP28
	MGK5WGG+tSfOUbEEoQ3fsBg4DPG03TeMDnqzlM7tcV7UEj0Jf6GdOmpEaJd7G0IlsKO4qF
	6y0iBOeCEEuVJRncJFaRfiq5KU6lDC4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-197-6EFCsoHdNLyQUdIUjXGSXA-1; Tue, 1 Dec 2026 14:57:07 +0000
X-MC-Unique: 6EFCsoHdNLyQUdIUjXGSXA-1
X-Mimecast-MFC-AGG-ID: 6EFCsoHdNLyQUdIUjXGSXA_1796137026
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a68703d177so5860616f8f.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 06:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796137026; x=1796741826; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
        b=VJDFFMC80PUeEz+X0WxtHJtzXftmWmutywtDy0BnYnRWkALPutaz8RD8v9sfcvLu9g
         DY0M3LHhDqgiLDRhjaQeygu/YuVaNkwQ3I29RZW7L97qkMPs7DFvPspfEohkTXNoQwxQ
         k3vBr3uJqSwbemV8RF61IFYCwliacGt4UQ3Q0mQAaUSZBwnarQNCUsL+GAVUcVk0YvYo
         JxYYxIp2XDoXdB3UDfHAnxn+E1e/HIUHVIQ/10g2woxLJ0ywOdE8PZGdm2enOaCAJhMu
         p5jrkv8/mSimbi4emqVcb277t/3+MBIacJTaYRGcdvVZXptCcJCrmBd8XX1f0kHab8gw
         ks+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137026; x=1796741826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
        b=tXjKm8ixP5HMvD+flAD25wXrpCdxVXx3TlJuphUkpOJaDt4f5jYCSd6eymTnd/wGuw
         zT/qLTtoUwlP34UWhg7Z/Elc6rCnMx4ytdXR9Ad2NBMb0zcbPqJu769CXW8T5oENe5XM
         /kWgYKqvjLQAS2ZIR2LT5OlihHyKfKVKpDZefn+QJhVSt752q9WxuU2Gtr5bDUmUVbEw
         iw4dbzbN4sNzT2VrN0kcy+JYs+qvEAvmLpz5hvklHUHps5sR2Y6U1/1vQnkmxFcFGklP
         bP1ajg3szrFIrwZgmKvZo+e0u7szkUlfd2QSGQsz8ECz0oFJ72HyzMmt7o7j4FAuCdi/
         Ml9g==
X-Forwarded-Encrypted: i=1; AL+hErG9zPusXNKmzIlmpOW3+hIpUzriB3zEfBsk2NipFfpD55rkiwr+ijXwvmOAvZ7GkIamZpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qXDz6w9iLO1FNE/nl7vyPjXV9OHibm/ZnZ53z7+u2m7Nh6M/m
	H82HBUDonJsK8lROUXnU6saEsUzfeh8lyMj4RsuPSw9vLtoW0Wpu/sI/Q4bjwisNBCvUxaNgMFu
	4x9aBFB/z0Wu8nS28OvuAdzwjTWoS+OmktVr7o05Lwa1GhnwcU86nig==
X-Gm-Gg: AZFdTZfvCgT6XVLI5gh1wlCRuZ4wWKZDRBlEFbuSyafrti6O0kME41h2SOUfHeG5DxQ
	OYHGiYnP2TM9H2BThTgtXQxsTPpk4Kh9OXEAHYkOuYlQekxkuIt96GvmmTgHdye9E5DC3/OlMkF
	YvZRqA8JguY4rwKxFDw2n6dCZFY5CPXksIE+ddTe8XNlXTuU1mXRaYT5TDTZMF2Dt2OCXbbb4Wn
	Q5wR7FAZ2vWEsEx7YGIShOx4p9dK0i+LkQz1/Wpt68AmoK1HSOACdsXgsVbb32bce0Wgdk46Urp
	JQFt0XLY3Ynxh0vxVvQt2XGO8oOnet55UA8CnEN8RA/VSQWRz7uv5UeZjaXNL7a9kpOFXBQ0sh8
	jBxbUTGiTqcsoVX2WqUquJinlDL269fVl7V3tTrqbPx/PJmD4DKFb0Qt/Uk5XZHGxU/zCXbwPl3
	Glduz44IZGOnjpAA==
X-Received: by 2002:a05:6000:27c1:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4abb0f3b5bdmr47379468f8f.14.1796137026107;
        Tue, 01 Dec 2026 06:57:06 -0800 (PST)
X-Received: by 2002:a05:6000:27c1:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4abb0f3b5bdmr47379422f8f.14.1796137025567;
        Tue, 01 Dec 2026 06:57:05 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm71471716f8f.51.2026.12.01.06.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:57:04 -0800 (PST)
Date: Tue, 1 Dec 2026 15:56:58 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio Perez <eperezma@redhat.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 CID
Message-ID: <aw7fDHS1lUMOlvb2@sgarzare-redhat>
References: <179602872770.13688.17108715679213800277@126.com>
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
In-Reply-To: <179602872770.13688.17108715679213800277@126.com>

On Mon, Nov 30, 2026 at 04:52:07PM +0800, Bilal Hashim wrote:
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
>Fix this by returning early when the CID is unchanged, calling
>synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
>and re-inserting into vhost_vsock_hash, and annotating concurrent accesses
>to vsock->guest_cid with WRITE_ONCE()/READ_ONCE().
>
>Found by manual code inspection.

mmm, really, it seems related to https://lore.kernel.org/all/sashiko-outbox-222286@kernel.org/
no?

Also why mixing READ_ONCE/WRITE_ONCE in this patch?

FYI that is fixed by https://lore.kernel.org/all/20261129050514.1278990-1-phind.uet@gmail.com/

Please, sync with Nguyen about how to handle both patches. The best will 
be to have a single series, or just rebase this on top of the other 
patch that I guess is going to be merged.

Stefano

>
>Fixes: 433fc58e6bf2 ("VSOCK: Introduce vhost_vsock.ko")
>Cc: stable@vger.kernel.org
>Signed-off-by: Bilal Hashim <AeeSec@126.com>
>---
> drivers/vhost/vsock.c | 15 +++++++++++----
> 1 file changed, 11 insertions(+), 4 deletions(-)
>
>--- a/drivers/vhost/vsock.c
>+++ b/drivers/vhost/vsock.c
>@@ -78,7 +78,7 @@ static struct vhost_vsock *vhost_vsock_g
>
> 	hash_for_each_possible_rcu(vhost_vsock_hash, vsock, hash, guest_cid,
> 				   lockdep_is_held(&vhost_vsock_mutex)) {
>-		u32 other_cid = vsock->guest_cid;
>+		u32 other_cid = READ_ONCE(vsock->guest_cid);
>
> 		/* Skip instances that have no CID yet */
> 		if (other_cid == 0)
>@@ -572,7 +572,7 @@ static void vhost_vsock_handle_tx_kick(s
> 		hdr = virtio_vsock_hdr(skb);
>
> 		/* Only accept correctly addressed packets */
>-		if (le64_to_cpu(hdr->src_cid) == vsock->guest_cid &&
>+		if (le64_to_cpu(hdr->src_cid) == READ_ONCE(vsock->guest_cid) &&
> 		    le64_to_cpu(hdr->dst_cid) ==
> 		    vhost_transport_get_local_cid())
> 			virtio_transport_recv_pkt(&vhost_transport, skb,
>@@ -856,10 +856,17 @@ static int vhost_vsock_set_cid(struct vh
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
>+	}
>
>-	vsock->guest_cid = guest_cid;
>+	WRITE_ONCE(vsock->guest_cid, guest_cid);
> 	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
> 	mutex_unlock(&vhost_vsock_mutex);
>
>
>
