Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294623;
	b=o+4hWmi7hzadYt56ZI+fno97AkjOKEeZjdLiyx/sJZG0JPdfoOt1JcpBhqhZdg8suZKY
	 Naw4DLrhx+v7G1/cNZ6FkOxaC17DYrWBSCJCYu6ByNAGdTgJx5vX8oGE15iZuPKIgWnyn
	 23SSUgAjyO+fbiF3/5o8RW00fPPBFxNXuJQe03cP/JtEDu7Dmjg8VoHgD7mM/sb2UUxBf
	 4ijcLNf302v4HC/m0NA161Q+6cCreW5scptIBbsjVTmgkm86qi88GrBhrDO0Wcyv7K51+
	 WUQm4z4oJh+/Y3V3PTXwPBQDqIEYe31FH4wOwAWwXSzK0JT9qCgo1Ampy4/LMns2GVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=zACXhCA1wSsiN3uCEFUPDZozLVjNj/dzMfEKFxSt+VudKPlGOxux7qzaP9iWvDGV6bl7
	 cQQJadx0I2Bw5uJSmvRcp3fjIwb6VZhkvSwvpnUEd1akFJ5wp22CLUEJyVPF5YQ3YAx7U
	 8tiWac9eRbe2K+ZNjYVdBVOrG3jjmLylnmUfMGKwRtFiDLmfChLWhzm05CPMeEumgIfui
	 awd5UG/cavWAOOJ8RxJWr6Q6iqSQwmMqPdS7m9mtPf7kNIXO1Os/XzfxUtbhIUG2TXjoN
	 6CzNNqoNTJRRjhlx3LDHwpfXy5GnL2RuAEZP1L8ltwJ8nyroJjOhv5QO2yfKOR4qzzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A131D606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 10:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A131D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796294622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=SPqhbny2AuEKailsQ0by0V0HcRS9EZEgFt/J+ulUnZkJnHJuN3WYxmTiMsNaJc6J87D1nf
	2YeWtBtQr5fvN/Pu9+cf9vku67TyvtdsjmIQZ6YLLSrPI9Ct9JYS+29blyIyKIIO/5lni3
	mK1FvVDpEyCwM2jNaUbemaGKPHITXRY=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-223-62Uvsyv0P-K1s2_HOhRvGQ-1; Thu, 3 Dec 2026 10:43:40 +0000
X-MC-Unique: 62Uvsyv0P-K1s2_HOhRvGQ-1
X-Mimecast-MFC-AGG-ID: 62Uvsyv0P-K1s2_HOhRvGQ_1796294619
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso1010197f8f.1
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796294619; x=1796899419; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=rexBvtzDiLKoSBqK7pf1kTxX9mgvtCbgPMpVjCN+jM/uz1XpHID5lU0hPg4xC/Qedw
         sXY+/h1YEhniVgqsuRnfNZnb3xqoAtDgrDVVj6WR2cCzWQ6yX1nbP0K1FmFi9NxyCSpG
         CBDUqtsUYkB++F6iWN7DYk5iH55U94DiOzxGu+R5najPVGM14LbKW4u/CfSYrUaKdEl8
         ZLp3U8Jq0QwRFUvDlcN8BaaBIAiHpwW3WDlxrnsoawrXl+i7xHCBA1GT86JhL0t1ZAga
         AgHPwCcnb4whr6HeRDbZ3mvG67F0cPD0R0vlnv1lNbkdkNPxilhfrJYD3vl1U2ghvShY
         GGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294619; x=1796899419;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=in3bfjuGzgE07wRiQ4BqDXKkxErOMjWrYc3H0C1yJ829nuwR5ApdEAE/QHlB+dDj8q
         lB+KIW8aV/8FP5VNiufaMKIF0R0G+Pm9nYRFcCAXyjkD5U9i8STd4oC5ZRMPh5kkT0g7
         3DJLOEZlje9LIwbqcCxmJb7jMqpiY2AyA9VYUcM+brKhv67Q8FbJxxDqXKuF/9VdpJEs
         NZ/7XJD7roLbn8fRCQQsudh1QoBs2Wwa/bXQemIVy7G4S1Mn4+BVImWpDorjShOR3nsK
         lVlrTZGWdzXuxtAefckgfiebovdttSEVOk2E8Z0PgloJUSStZcm1V31RhgA2DHsjCDk5
         XrQw==
X-Forwarded-Encrypted: i=1; AL+hErEJWbnyMjmmYqPGgEqY6fBKYyx5+9IJZBG3wu/wHRlFlsSAWtWeZ1CrmmKaSzUQuf3YKbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N68WXAuzeCwyyHUXds/olh7VQZwu1bu/Ud5ysUKU6JwCGAfXO
	Z7pd6m2vzkpqj5q4Z28PEPpReSIxwqDxTFd+068R07+sAHHbar/GXs73K2UTF4CBtGalmI6SH5U
	T/2tLmAlKoRS7KwNV89/H5dZiq8tPsoK9JNGTJWCC/k6A6/agfB2d2Q==
X-Gm-Gg: AZFdTZekvF8xs1zkbXOI/UH0NpCWLK+Y8h1DYIDG5xJyL5HgIogiA4vQGSrhH3CGE0v
	vgYzs/sD/obOUKf7GzI7hboIMUL808Ob/ts7KSpAfXCCg1aNQtGqpElAKXgBW2jJYhJ8LU1xcht
	fcFvaxwAjUyYRQhljg2B8ZUN93RO1IRNv+MXvTYXxnkGLqP8PN5M6BiVIMpsRwGKaqSIsbGkYH7
	A6rruMwbnGcbSMssi1b50cB1+AYNHDKDEwOCyptzfNdPwNlw945sP5Hgz2PgT0pO+kYtigjwSmO
	H2ChTjAi5tNFSL/TrtwDjWz6L+PPHYyh/spfdvt8DwmiZcU2WQOYD3oZQ1k+AbFTy39QEDVRqKF
	/NBRm2ITtUvrQsKsIxENE/Lr9dHlEo9Vuan1+coNm3vyKkU3JfhY=
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577184f8f.42.1796294618767;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577138f8f.42.1796294618245;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
Received: from sgarzare-redhat ([94.32.63.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm79791226f8f.56.2026.12.03.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:36 -0800 (PST)
Date: Thu, 3 Dec 2026 11:43:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowang@redhat.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axFG8LeimFx1Zrk9@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179627895906.335073.17960904565008606745@gmail.com>

On Thu, Dec 03, 2026 at 06:22:39AM +0000, Krzysztof Woś wrote:
>vhost_vsock_set_cid() (drivers/vhost/vsock.c:832-867) updates a struct
>vhost_vsock's guest_cid and re-inserts its embedded struct hlist_node
>hash into the global 256-bucket RCU hash table vhost_vsock_hash
>(DEFINE_READ_MOSTLY_HASHTABLE(vhost_vsock_hash, 8), line 46) by calling
>hash_del_rcu(&vsock->hash) followed immediately by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) with no
>intervening synchronize_rcu() grace period.
>
>In addition:
>
>1. No early return when other == vsock: Re-invoking
>   VHOST_VSOCK_SET_GUEST_CID with the device's existing CID falls
>   through to hash_del_rcu() + hash_add_rcu() on the same bucket without
>   a grace period.
>2. Unsynchronized plain accesses to vsock->guest_cid:
>   vhost_vsock_set_cid() performs a plain store (vsock->guest_cid =
>   guest_cid;, line 862) while vhost_vsock_get() (line 81, under
>   rcu_read_lock()) and vhost_vsock_handle_tx_kick() (line 575, under
>   vq->mutex only) perform plain loads without READ_ONCE()/WRITE_ONCE().
>   (By contrast, vsock->ever_started in the same file already uses
>   READ_ONCE() at line 311 and WRITE_ONCE() at line 640.)
>
>Overwriting vsock->hash.next via hash_add_rcu() before active RCU
>readers have exited their read-side critical sections violates the core
>hlist_del_rcu() contract: readers currently positioned on the rehashed
>node are silently redirected into the destination bucket (or back to the
>head of the same bucket). As a result, concurrent lockless lookups for
>unrelated live VMs sharing the same 8-bit hash bucket can falsely return
>NULL—causing dropped packets (-ENODEV), missed cancel_pkt purges,
>erroneous ECONNRESET teardown of healthy VMs' sockets in
>vhost_vsock_reset_orphans(), or repeated/looping traversal within an
>rcu_read_lock() critical section.
>
>Fix summary:
>
>- Return 0 immediately when other == vsock (eliminates redundant
>  same-CID rehash).
>- Serialize per-device CID updates with vsock->dev.mutex.
>- When reassigning an already-hashed vsock (vsock->guest_cid != 0):
>  unlink via hash_del_rcu(), clear vsock->guest_cid to 0 (WRITE_ONCE),
>  release vhost_vsock_mutex, call synchronize_rcu(), re-check
>  vsock_find_cid(guest_cid) and (under vhost_vsock_mutex)
>  vhost_vsock_get(guest_cid, vsock->net) before re-inserting. Clearing
>  vsock->guest_cid to 0 while unlinked ensures that if the re-check
>  loses a race (-EADDRINUSE), vhost_vsock_dev_release() will not
>  double-delete &vsock->hash.
>- Use READ_ONCE()/WRITE_ONCE() for vsock->guest_cid on lockless
>  read/write paths.

1 commit for all of those fixes?

BTW it seems your LLMs are founding the same issue in the last weeks, 
so, please, before posting a patch, can you check if there are patches 
fixing the same issue?

https://lore.kernel.org/netdev/20261129050514.1278990-1-phind.uet@gmail.com/
https://lore.kernel.org/netdev/179602872770.13688.17108715679213800277@126.com/

Please test those patches already posted, and comment on them if you 
think they are not complete.

Stefano
