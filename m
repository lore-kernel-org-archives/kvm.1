Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145278;
	b=X0gE3/SG8x2425JkD7w238RCXtbNEUGLO2aYtgL+DXuysHvVWevCN0Tq/bUlgxvQC9rI
	 DiFbygariad/oq/JitkN7IfH1iCdD1fsLbAFqyg8e/8pqQx4vwqWLjAMu6gGgJ3j+aLCW
	 ff2aYcVpVA6hDrW1p78GsghGYrKxTWaEC308OXCzR9osPPu8YQoyTY9Rhy0kuOqYDcvZa
	 xFM74FFSNouSkiTgxcDFMBtKaeBAZTIkZ65E4kkgFpI/9gTTK0//F/xzl0ogVdup3ggyh
	 gDPFRI77iISOY2hAGOGE8v2yAjaKR07otDSwRF9yXZAbWRlJ4DJ9j5L9+zpTQAFb+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145278;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
	b=wWzY+qG5d7E/Qo+0z9VFTkDouWphUiCr9fMwqgtAv4BW5aSLpMtZZqimiApVzdpwEttp
	 Fircb8JIq1IixF9IA1gJkq/M17HuweLAmz8F5UK4ZuPtn1F+Marp4fQvkodli3oHbstl4
	 ZdetxfuzHdR+7+6KEW0K27DceEUj7aHyT5gvK8OVbLmYr1GDihvLD0u1sHIEZx24ZKtEj
	 PqAbAs/Ui7qAFqKKMk3QXRtFpRrXJVVmvupkihgj/BZXxUVJj/bb9b8NB8zEzhL37Q+Iz
	 Wehdh7WS5rGsvvZNOdQMLUQoIUUexg2TYVGEknJUIgfqR9w1z6UIQ1tO8sQ4Nrqp5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F7wlUyqn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KgrUx3MK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0D0606A322
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F7wlUyqn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KgrUx3MK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796145276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
	b=F7wlUyqnQqW3o08Jf/0+VnKnVoEzBUVGfhcho2C/G/QJUQ1rLAYbuwiC87VeuK7+lN/Dcv
	dNVNo7C4w5O8A7fkg1ockmZPCGhdQVvxTd/VG2ofPFesY+DahD7yRgVUFEGLhP2/dzGieZ
	ztQXSX7tlZt/TKEwFik0DTPmF7rxR3Q=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-67-wZKcW5LLPxu_EqwbpE8YeA-1; Tue, 1 Dec 2026 17:14:33 +0000
X-MC-Unique: wZKcW5LLPxu_EqwbpE8YeA-1
X-Mimecast-MFC-AGG-ID: wZKcW5LLPxu_EqwbpE8YeA_1796145272
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e4d1e29f3so10122756f8f.3
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 09:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796145272; x=1796750072; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
        b=KgrUx3MKo5Fk5mtQgt0jCourwYqHbsuOmkWLqfcg9557JDh/+jPKx7wU8ZnMZrIFHZ
         zbcXc3Lsy+pyaJnsy9jrq/nVOhsJ9cd7Qvm0kXzVBl3mgRZDJnrY93LNkdo53ScZYQCj
         6ba83oPTRiA9pG0yw2cftxvGfMzrUsIhTYTJ6b7fE2HDeatataO28TaqrJwfx4/gkObH
         atwbMLGxyYqAhB5sS5Q/mGtEO2ngpQRRcU+OwWOSMvnn7jac1RcpWdf0UUs6TpqXGA0Z
         l4rwj5AC7ASgUoCgsZBNusvWfuVUl7ooIXsY15ojovSM2g7uM7Zlb2KfPobuK/f6evlX
         RhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145272; x=1796750072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
        b=ECV9l3fjyApJ3wV88H20QoeuGmFm62Pg7DgD80v0ngsYJcWI0AXpqszvqIn0I+sRMK
         RPRLKWS+v4quCf535x5kG1GAIEE40grCtsIIbsB9QqjX1rxxEqvNet3YtFip3RW1taVh
         mHWMI/LbxNFdOLnG72CTvInNoVXW6lsxNcFAvJZxn8+YJcujxPaOML/EqFxyDSSUPspQ
         0DEZW+wAjNRN1S3RM8IzdP85rdkoCmFkGX5wQECno7GkDyyTHNvk6ZER54iWhCJyxctj
         1yLcq2RoHJ/ZowBAYn0q4nb9dTIRgzbH8/UF4wW9h5WX9sD6OIypcgRiY7Lk4gj8acaj
         +Zow==
X-Forwarded-Encrypted: i=1; AL+hErHEfXy0iUYSy+dt0pBAQMc2MtIc06xQgPo05pkxknHCGum/D/bfzA7Rmk+icHr5G48qsmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cHV4b8EWdjelu8w2Iw6LEp5tADdgDoGpDxFmDWA9pzYIdYxaF
	Gki6DVrqizBfy0qRPPCbWFo4Eqn3J6BUNV5HAQt2djh64dXU5UR3IXBAr+4u23YIu7Nyt2nMUIB
	EswujepVh+oAlP83/3y8JVHx2aLlUjo2E/i3NCikvtSLYinQFKaA8jw==
X-Gm-Gg: AZFdTZdocQwK5SiEyU0zW2S0ZZzqxs+B1UVEtAWlY/Z1zAYBsvLlgvBYmmsQvkz7hi9
	fayYh2T9Dg77ilh83/l4oP9N0m1MCMYkw/E2HZEW57PrIqpqhACHfh+WxRQWcBHpHutjxxbegYo
	9OKDTT+z3uZcu0G00gCUNsgY4oN2pf0MMJb3745kZwh25+qYHVQ4rxQjB4Kf/APa9NhHcEBY1rx
	UWsLmCVMJMeUS7PLksjFHYFkaw829JVbdlW7j/RFVqpPGrNUcfdAkCanuLxmnpe9OwgRgkL+Gwo
	kclGzPpbo+gY3u0P5kfROVJBz0J0HKtf35qobXwrJaItUu1QUJqGwBdoOKGMeLkY38vyJBJRpk0
	s+TYvBbSmmpNo2BJICdlwwYWhoRxerRa/gIbalQIeplHgOp2SVNbvT0C5ekgDEiKXYXYmEJKHDK
	s5E6MedOyj4Rm/nA==
X-Received: by 2002:a05:6000:4616:b0:4a8:714:7ae2 with SMTP id ffacd0b85a97d-4abb32a3f61mr73047877f8f.29.1796145272277;
        Tue, 01 Dec 2026 09:14:32 -0800 (PST)
X-Received: by 2002:a05:6000:4616:b0:4a8:714:7ae2 with SMTP id ffacd0b85a97d-4abb32a3f61mr73047811f8f.29.1796145271739;
        Tue, 01 Dec 2026 09:14:31 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm46949361f8f.43.2026.12.01.09.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:14:30 -0800 (PST)
Date: Tue, 1 Dec 2026 18:14:23 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Bilal Hashim <AeeSec@126.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio Perez <eperezma@redhat.com>, phind.uet@gmail.com, 
	kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost/vsock: wait for RCU grace period before
 rehashing CID
Message-ID: <aw8AB7LztgwYqBbd@sgarzare-redhat>
References: <179602872770.13688.17108715679213800277@126.com>
 <aw7fDHS1lUMOlvb2@sgarzare-redhat>
 <179614298864.2872.3567081270371906851@126.com>
 <20261201115614-mutt-send-email-mst@kernel.org>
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
In-Reply-To: <20261201115614-mutt-send-email-mst@kernel.org>

On Tue, Dec 01, 2026 at 11:58:42AM -0500, Michael S. Tsirkin wrote:
>On Wed, Dec 02, 2026 at 12:36:28AM +0800, Bilal Hashim wrote:
>> In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
>> assigned, hash_del_rcu(&vsock->hash) is immediately followed by
>> hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
>> waiting for an RCU grace period.
>>
>> Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
>> its next pointer while concurrent RCU readers in vhost_vsock_get()
>> (called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
>> vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
>> This can cause RCU readers to:
>> - jump to another hash bucket or terminate early, missing unrelated active
>>   vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
>>   to reset healthy connections or vhost_transport_send_pkt() to return
>>   -ENODEV); or
>> - loop indefinitely inside an RCU read-side critical section (RCU stall /
>>   soft lockup) when two instances in the same bucket are repeatedly
>>   rehashed via VHOST_VSOCK_SET_GUEST_CID.
>>
>> Fix this by returning early when the CID is unchanged and calling
>> synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
>> and re-inserting into vhost_vsock_hash.
>>
>> Found by manual code inspection.
>>
>> Fixes: 834e772c8db0 ("vhost/vsock: fix use-after-free in network stack callers")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Bilal Hashim <AeeSec@126.com>
>
>Some process comments:
>- pls include net/net-next [PATCH ...] to indicate the tree this is
>  against
>- send new versions as a new thread not as reply to the old one

- answer reviewer comments/questions before posting a new version

Stefano
