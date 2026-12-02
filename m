Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235328;
	b=qY+fRf4MqbLIgC/C4GRL93a5FYFXFF5m9lt04Mr43Zdr+hy9512JiDH4+JKlJ+bL0d6B
	 k/AD6hy+X3MCqqmevfA6BPB80cIP3Feoa3XTl8LNCz0VYXmRXAqYmrcTzqL1HzrDSAE+D
	 uWW5KcwgpJ+DapcPDLdAvH4ZqCGusBrmq1uYGs+5fcnrga5zAQE4ZpSgrjD7jFhaZZgf3
	 mTr/OxYVRpicGmS0mD1Bso3UWN7JGVsbYm3MHKr+xzvubhSd+F96WA37qQL5KjqAbjQsF
	 G5dApLZ/tEhl4egbz+XsOwcm8w+Ydp1Ohu6SS8DQUmc+wbM+kxpeW+NBUNyk5NNUGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235328;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
	b=beKxEiKNwFEz6oqaXk2vlk7PjcqW4D/mV8HFYLTrpxZLeJFtfcXp6sIyXi7bP+anzGeS
	 gIy5yNNXjHj+5pWeaBtaG+8gBQ7rGIWyeuOhftbmBekgGXnnQ/9h6YOliRUv/zy9C2VFq
	 BlR3mg1UuK+NA4qQPbb8ZPwIDcLet8y8nCJ0UfvE43v4Vf918cH3dXb9ygi1P3HRu++ty
	 k42aoEVvkzCyZvzyegDUDpya0fxUDKYuHoszvodKaUW8vvC4vAQflLtOmt79IIT7OJOt8
	 5jJeImCzvaXyRfcxq2tY34J2HOVoM+HPWW+8wMUvyvLPqbQKWbcMR7B5/LljnDgXm3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GNHuiJei;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TV4s11c2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A83606A335
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 18:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A83606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GNHuiJei;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TV4s11c2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796235326;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
	b=GNHuiJei016jMgmMBS4KF1UySktkjChn+z+bN092z1xyITBscJLKvObHRcqlbJWKhUFoMu
	XY4J4rSVUBkW/clD0Ya9ex648p86+CbQlHRhSpNXpD0VeDa4qkgPR1MuNhud63GwPAncDY
	eT9VZwrWx4pJoViF8nEDvnUVHZO0/+Y=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-319-HY8cnVD_PvSHL_IfFiSXQw-1; Wed, 2 Dec 2026 18:15:24 +0000
X-MC-Unique: HY8cnVD_PvSHL_IfFiSXQw-1
X-Mimecast-MFC-AGG-ID: HY8cnVD_PvSHL_IfFiSXQw_1796235323
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso119262765e9.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 10:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796235323; x=1796840123; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
        b=TV4s11c2DW1h77mKoIYQvlOXhrsM8QaMt2YKhBd4Mg+DasQz8Ycyc2JOPgulBPH3Ww
         EcQMPScp4vDPAV0X65kDiVL8fbLgLCo/j6zAkhSAk7a4DQnsGzFLZ93FgeC/uWQ977va
         pxydi45W0wLVoBLsKlqIUnRTghxwK1PwwLWqc5rn01fXjDBbl38N7bqLMZK1hK29QvsR
         Zi/C61z3Mw3q4Ez8nRWYIy8ye6Z0IqAy1YPMC8NrC5rgGAfEmUVyWtHT3l1g2Ac6i8e6
         nscO6shH5Pu+D0+nJVWiNGey14Te32k6VYv2Pf+eMM6EGYSA0JPXRMhjVE90GdJI5IfL
         pBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235323; x=1796840123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
        b=EcH1iOsBjX2aypq5K5AOy37S99Hjj1hvnlQ1QIvcEALxFjYPt/jN23tYVEP1qaAuuX
         5tNOcSEcP/54yF34JSriTNUmxUbil9Cfv5O0S7Y49ytw8J8AeHf5/JXL3JXaFpk2ZPGi
         lueYytOyW1YAZkPfChfA6Gf0Bkfz2fowYXQHQ2hJLuzEEYKwltlvb4BZl142GHw/4Oa8
         EuECusOjcPGWVvONQB9E5C6ohp3Mq8xPTD2XV3ADdLt8wIe+feicEEE35uCoTRS3nOsc
         vdzUyzxx1ElfhJ2gkiEcaFNFI1XPTDF+vtpjjJJpZt9WpRsZzewkUAhPGgh0V4RkKgVR
         jk2A==
X-Forwarded-Encrypted: i=1; AL+hErHh+WOwJJBOW+vKvSJ9mezege8cp/a9bB0EABQaG63qY0rcSPa+mwcn0IlW5aXB91lxa4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZUu79JeoANNKu0HF4GIC2kEviZtYNTJihvX/U567vp4ixhio8
	kGONCpu6mDEjQZjEVG5KbqbOYtD5w73u2W0okH3OqxnySKi2ueRaPwttNASfI8OeosCO5f4GWQT
	he4seGcQ0fjSyMKJUPAymwCsaqHZgR250sNpNht25/ReWNxL08MquGQ==
X-Gm-Gg: AZFdTZe9iUvr/rio5WaqOXUZMksWQ2awoakz0xJedkS5vTDAyD9FraE57XZHl9CI1vn
	5I6Al5JgJayxEFnKjtJyJ+k4ud9HQ0zB97mWdAgINEqmUqYdSZA6JHuTWN5OgnaqJ4bVf5Q1mSg
	9oUAZhAnJ+Z+ZslR2xid3m0cRxYCjV6cFsUMn5yU8hbsElGhbxE1zDyTTeSQTNsoLFIR0oFebOo
	ApoVJCBiALujZpBg5Krj5w2AQzf8sc5CDU/EkULZWNj+gWyvp9vvy4h4yldS4m6VCAGlk4uBWfO
	az6lr6XZR6+Hmc3mVpVB8/Fj1D9h12hHDwQhzMMKPKBK174hX3c7OtWpUVWg9r4WudtbgqC7H1l
	4xIaNDTzFFgmH/hbqmIRFFEl1VcAig6mRE0qz1G88mTv0HKm3v6enIOM/Z5UynPnJIhjf5ggX+N
	q2GJpIULLg7mmP/A==
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr859953935e9.35.1796235323071;
        Wed, 02 Dec 2026 10:15:23 -0800 (PST)
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr859953395e9.35.1796235322550;
        Wed, 02 Dec 2026 10:15:22 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ceb834dfc5sm646625f8f.40.2026.12.02.10.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:15:20 -0800 (PST)
Date: Wed, 2 Dec 2026 19:15:14 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Donald Hunter <donald.hunter@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>, George Zhang <georgezhang@vmware.com>, 
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com, 
	Bobby Eshleman <bobbyeshleman@gmail.com>
Subject: Re: [PATCH net-next v8 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <axBfZ6dAEoqFJVBY@sgarzare-redhat>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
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
In-Reply-To: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>

On Mon, Nov 30, 2026 at 05:06:48PM -0800, Bobby Eshleman wrote:
>vsock network namespaces let a host put each VM in a namespace of its
>own. A guest has no equivalent yet. It has a single G2H device that
>cannot be assigned to a network namespace.
>
>This series lets a guest move that device into a network namespace. A
>new generic netlink family, "vsock", supports the command
>VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
>by fd or PID, or else to the namespace the request was sent from. The
>namespace's existing ns_mode then decides who may use it: a "global"
>namespace shares the device with every other global namespace, and a
>"local" namespace keeps the host connection to itself. The device starts
>out in the initial namespace, so until the command is issued global
>namespaces see no change, and local namespaces still cannot use it.
>There is no explicit unassign as assigning the device back to the
>initial namespace is equivalent.
>
>The command requires CAP_NET_ADMIN in the initial user namespace, so
>that an unprivileged user namespace cannot claim the device.
>
>Connections that can no longer reach the device after a move are reset,
>so that a namespace which has lost access cannot keep using a socket it
>opened while it still had access. They are reset the same way as when
>the device is removed, so to the old namespace a move looks like an
>unplug. The assignment holds a reference on the namespace, so deleting
>that namespace does not move the device; only another assignment does.
>
>Because a move looks like an unplug, swept sockets share two known
>issues with unplug and replug: connect() can fail with ECONNRESET and
>leave the socket SS_CONNECTED, and shutdown() and credit updates can
>still be sent once the device is reachable again. These will be
>addressed in a separate series.
>
>A socket swept while connect() sleeps hits the same connect() vs reset
>race as on unplug, which is fixed separately in net. This series builds
>and applies without it:
>https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
>
>Transports opt in through a new netns_assign_allow flag. Only
>virtio-vsock sets it here, because it is the only guest transport
>that I am able to test against.
>
>Based off of Stefano's original series:
>https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
>
>Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
>Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
>Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>---
>Changes in v8:
>- When the device moves to a netns that can no longer reach it, model
>  the behavior after a device unplug instead of a peer RST. This
>  simplifies the code by reusing vsock_for_each_connected_socket() and
>  dropping the lock_sock() sweep, vsock_g2h_assign_mutex and the
>  SOCK_DONE/peer_shutdown/TCP_CLOSING juggling
>- Drop cancel_pkt() of swept sockets, so purged skbs no longer leave
>  vvs->bytes_unsent elevated (Sashiko)
>- Swept sockets now behave as after an unplug: recv() returns -ENOTCONN
>  rather than EOF, and SIOCINQ may report bytes that recv() can no longer
>  read (fixing that requires recvmsg() to drain regardless of socket
>  state)
>- Fix stale comments
>- Rebased to latest net-next, the tap netns fix is now merged
>- Link to v7: https://lore.kernel.org/r/20261117-vsock-guest-ns-v7-0-7e522ea9dd9b@meta.com
>

Aaaaa, I tried spending time today to review this, but I failed, sorry 
:-(

FYI I'll be travelling till Dec 8, so on Dec 9 this will be my 
priority.

Sorry about that!
Stefano
