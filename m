Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408731;
	b=W+F3StzLf9folGUFhZRF4UaFTXW77HzOQTPKb1V/rgL+4wG5GgiWgWW+5fvKIEpZlwz4
	 tQHHWoiZR/76RUqCAlK8I4dOR+Pu/VUd1l4+FM/iiH2nfzHNQf8xJVXhOkJFx4FRxAuA4
	 OPJnfkDk4hr/KTo2KiStbaMHPiEGDVKidx4HNt8lADARKvYItUeGR1hh/d4IPoKag96+/
	 rNUAmmLnALQt/QNbIiq3oFLsvkQilwyvwQUpvd+0/1FNbkUJpRvFMbVPwsT5ffyVRYBnT
	 l1LPRneDanJRvHqdzdUMbT4Um+KURadbagV6psG7rHFSBjp0yQBN2BLlqew+z56fK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408731;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
	b=gI5XMXnEy7qRN6yw8kTsNxCLVgT0SPyBApWvsp8BQ7Dqo/6ftkG8CoGGrO7KM6twz+3O
	 n6G2eGYZguzHJfOXWxEic3hsrGgRhIGL1BLyub50/SBUfyO488cuQGYvZSQEg4XQV/4eu
	 qKv7gc8LOC8C3D6fR+3bOrZ210moXAp+PqhvexwVAUZ2ARyU1qhd8EedS4C9XWjJkI+Dd
	 q9kKJJCj2m30rXL705J9JbkpiP4IY8i3JFA+OFPc6lxwUF0U3ocQYHLOnvmTnC4ovqzRE
	 q1mVCZ466hkqNNcsW+QEcvyy34cRSBefHunswTDPzEJ/SdoGh4ojsxZLj4mw8FypqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VyBOyfTb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=V8MhKhs1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93637606A33E
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 08:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93637606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VyBOyfTb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=V8MhKhs1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797408729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
	b=VyBOyfTb/L8jhCG85U70W8Kv9cnO2gz18tz2090Y3OI6zCKmMJ/5S+ZT3cI8T8rJFXmyxX
	ThMtxfKE8FIRazs9aduV76Lg3d9yFtBwmAzJywjaARwcLtn3gUaxfNKfkITh1yCfetHEJS
	p18vX0R8tH4gAW+weWHNBV+oTzYpjeU=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-265-Dl_UO0YnOBqdPTj0s00utA-1; Wed, 16 Dec 2026 08:12:07 +0000
X-MC-Unique: Dl_UO0YnOBqdPTj0s00utA-1
X-Mimecast-MFC-AGG-ID: Dl_UO0YnOBqdPTj0s00utA_1797408727
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso1414104f8f.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 00:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797408726; x=1798013526; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
        b=V8MhKhs1udyQtwGeBpyydgRxav/ok9kOUmzE7pdUpzOd42HF+tZ3EVVUJ+gd0y4SJU
         0W5Nuxkp9moySRezJJKXhMJQPlcDMnnTvpJ+uFzVDWN5dlFYi5ZNxixO0mlQd4xO3Kef
         ajQTvJHZrAvVGfmoz2D+F34O0fYfaJhYMLSMaoycO2b1OIAcqe0f7fDgBB1UVkic55sT
         3ikn25wlOP7YprEt9PiScV01gQ/IvT+f12suh5YHGuUTdLk8+u0UQ7aGNNu9nIkuS5gk
         AUsGSGCs/xlp75/VlNeXTjAIo1R0u+Q/8Mw4XM9YWpXZ/CYMrxs/QGMIaP/Pgp24awRg
         EAZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408726; x=1798013526;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
        b=TRaR1mhOpmY7gUHfEm5sZvlzvbh87uNASPZLIrriah64FjiqMmYFKsLnDo5ebUMzsT
         Wvw/8RTAc8CyiNiooST0RHtSLNvRfpId1gB0ETGCWyxR2QKTbpS4g3WN+5rBmO1xZVAe
         WbtGAy3PmPq0A4FLr+1q5vJb3IB8N0awhjchRw5YDVGRpyHRWH4utglHQL+y/3WbbMse
         KrpwweF48NddVd7DQkTXCFw6etJJ/JTr82TRFcYRhxNf9wUhDb2TAOb40zuQC6gzo3QS
         ouzTcdMKJ2vBUwJ7xWp79bIxUhb/Tc0Tqxjy4N2FZNChNfv3OU+5czzLnNyUyITzTKmw
         4IPQ==
X-Forwarded-Encrypted: i=1; AL+hErGJkXuM4CYj8Eb6ngbNxxPbU7QKjD9NmwpBJPibeF91Cjtbw/xGisV6UPQn+Z//cayN9No=@vger.kernel.org
X-Gm-Message-State: AB4q+uH61BNzKohetfimlg6par2bEUfMNz/pYo0Cggjuylkh0W5RTbOB
	loSxUP3eJXr2cxC/Lk/Vd19n0DPDi+qFBhHV7aWHPGCePS8GyaBenn++Osu23cfOrDl5cAcJS65
	iCJt6sbN6QiGngTV7T8T4galBbBD8CpBZWqfYnU0JH9Q1rg/aCtUvWg==
X-Gm-Gg: AZFdTZdB6R/Sl+j1m2lHdvgvFNwpWIHCl5h+itpEFAw8HEEktced7PRlAVm73rG0h8o
	UYtB+rNo8r7QnPx1ps4QH3VYT3bcO9SH1USHAo8jc1wH3mwY2ie7oLBr/tWdCw+vppmFmBeXFiC
	yy24h3DOOzTNCRPtfgpgIfoXDxWF2AHLSF/OTi+mL+RNJII4PGJ9Qt+3U7V/8l2sDHj0lB0nh0v
	9CojDSWbvJgx5SjIAPppZhkduwkzk8J+4tqaXKilLtmF3DCQeGFPJhuy2OqdnmgCweUzfyEjBDx
	MKnxYAaxUwBwPlQXLQF39BSbF5ZllsFsCSXLhKlGpddxOn6fvAg/oeN05HhVIMDzVTh8AzB+t41
	AJ1pchxOegdGgZiptCCYawDutj/ap8BRzBTTIVzLTPxfqx8WQZK2K1iby5pw9rA==
X-Received: by 2002:a05:6000:26cd:b0:4e4:e549:2317 with SMTP id ffacd0b85a97d-4ea7ecd26bemr2539496f8f.10.1797408726455;
        Wed, 16 Dec 2026 00:12:06 -0800 (PST)
X-Received: by 2002:a05:6000:26cd:b0:4e4:e549:2317 with SMTP id ffacd0b85a97d-4ea7ecd26bemr2539413f8f.10.1797408725842;
        Wed, 16 Dec 2026 00:12:05 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e8c5sm3961350f8f.18.2026.12.16.00.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:12:04 -0800 (PST)
Date: Wed, 16 Dec 2026 09:11:59 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: sashiko-reviews@lists.linux.dev, Michal Luczaj <mhal@rbox.co>, 
	Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, 
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayJGHRVDJ-4Q4jwv@sgarzare-redhat>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <sashiko-outbox-271911@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-271911@kernel.org>

On Wed, Dec 16, 2026 at 02:48:02AM +0000, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 5 potential
>issues to consider:
>- [Critical] vhost/vsock: TCP_CLOSE in reset_orphans bypasses
>  vsock_connect() guard
>- [High] vhost/vsock: missing Signed-off-by trailer placed below
>  tear-off separator
>- [High] vhost/vsock: TCP_CLOSE in vhost_vsock_reset_orphans() strands
>  rx_queue data
>- [Medium] vhost/vsock: sk_err ECONNRESET with TCP_CLOSE causes
>  inconsistent recv/poll
>- [Medium] vhost/vsock: lockless sk_state write races with recvmsg() and
>  sendmsg()
>--
>
>commit 00e46cb89929cfb3e748db26cce5bf552e669d92
>Author: Bobby Eshleman <bobbyeshleman@meta.com>
>
>> vhost/vsock: do not use SS_UNCONNECTED for sk_state in reset_orphans
>>
>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>> vhost_vsock_reset_orphans(), which still sets sk_state to
>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>
>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>>
>> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>
>[Severity: High]
>The Signed-off-by trailer was placed below the "---" separator, so it
>was stripped from the commit message when applied.  Move it above "---"
>alongside the Fixes tag.
>
>> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>> index 88a310390eb0a..fd224f7681d92 100644
>> --- a/drivers/vhost/vsock.c
>> +++ b/drivers/vhost/vsock.c
>> @@ -789,7 +789,7 @@ static void vhost_vsock_reset_orphans(struct sock *sk)
>>
>>  	sock_set_flag(sk, SOCK_DONE);
>>  	vsk->peer_shutdown = SHUTDOWN_MASK;
>> -	sk->sk_state = SS_UNCONNECTED;
>> +	sk->sk_state = TCP_CLOSE;
>>  	sk->sk_err = ECONNRESET;
>>  	sk_error_report(sk);
>>  }
>
>[Severity: Critical]
>Can setting sk->sk_state to TCP_CLOSE here bypass the once-established
>guard in vsock_connect() and corrupt vsock_connected_table?

This seems fixed now that we have a2966c7be52f ("vsock: only undo 
SS_CONNECTING when connect() fails") right?

>
>After VIRTIO_VSOCK_OP_RESPONSE, virtio_transport_recv_connecting() sets
>TCP_ESTABLISHED and inserts vsk into vsock_connected_table.  If
>vhost_vsock_dev_release() runs before vsock_connect() rechecks sk_state,
>TCP_CLOSE misses the guard and resets sock->state to SS_UNCONNECTED:
>
>CPU0                              CPU1
>vsock_connect()
>  schedule_timeout()
>  (OP_RESPONSE sets TCP_ESTABLISHED,
>   adds vsk to vsock_connected_table)
>                                  vhost_vsock_dev_release()
>                                    vhost_vsock_reset_orphans()
>                                      sk->sk_state = TCP_CLOSE
>  if (sk_state == TCP_ESTABLISHED ||
>      sk_state == TCP_CLOSING)    <-- missed
>  sock->state = SS_UNCONNECTED    <-- still in vsock_connected_table
>
>Retrying a non-blocking connect() on vhost_transport followed by
>shutdown() clears SOCK_DONE while vsk is still linked, so a second
>VIRTIO_VSOCK_OP_RESPONSE calls list_add() again on vsk->connected_table,
>corrupting the list and leaking a socket refcount.
>
>Retrying connect() on a different transport frees vsk->trans before
>vhost_vsock_stop() and vhost_vsock_flush() drain in-flight TX skbs,
>causing a use-after-free or NULL pointer dereference in
>virtio_transport_consume_skb_sent().
>
>Because sock->state is back to SS_UNCONNECTED, listen() also succeeds
>while vsk remains in vsock_connected_table with a transport assigned.
>
>[Severity: High]
>Does unconditionally setting sk->sk_state to TCP_CLOSE here strand unread
>data in vvs->rx_queue?

This seems introduced by mistake when we switched to TCP states.

Should we do something similar to virtio_transport_do_close() and change 
the state only once nothing is left to read?

>
>In __vsock_connectible_recvmsg(), sk->sk_state != TCP_ESTABLISHED with
>SOCK_DONE set returns 0 (EOF) immediately without draining vvs->rx_queue.
>If a guest writes data and exits before host userspace calls recv(), the
>buffered bytes are lost while SIOCINQ and poll() still report them.
>
>By contrast, virtio_transport_do_close() only transitions sk_state when
>vsock_stream_has_data(vsk) <= 0 so queued data can still be read first.
>
>[Severity: Medium]
>Does leaving sk->sk_err = ECONNRESET here contradict the commit message
>and leave EPOLLERR permanently latched?

Pre-existing?

>
>A SOCK_STREAM thread already blocked in vsock_connectible_wait_data() has
>passed the sk_state check, so sk_error_report(sk) wakes it and
>__vsock_stream_recvmsg() still returns -ECONNRESET rather than EOF,
>unlike VIRTIO_VSOCK_OP_RST which does not set sk->sk_err.
>
>Meanwhile, a post-reset recv() takes the TCP_CLOSE early exit in
>__vsock_connectible_recvmsg() and returns 0 without consuming sk->sk_err,
>leaving vsock_poll() reporting EPOLLERR indefinitely.
>
>[Severity: Medium]
>Can the lockless write to sk->sk_state race with vsock_connectible_sendmsg()
>and __vsock_connectible_recvmsg() and return spurious -ENOTCONN errors?

Ditto?

Thanks,
Stefano

>
>vhost_vsock_reset_orphans() runs under vsock_table_lock without
>lock_sock(sk).  Previously SS_UNCONNECTED matched TCP_ESTABLISHED, so the
>store did not change an established socket's state, but writing TCP_CLOSE
>now races with lock_sock(sk) holders:
>
>CPU0                              CPU1
>                                  vsock_connectible_sendmsg()
>                                    lock_sock(sk)
>                                    peer_shutdown & RCV_SHUTDOWN == 0
>vhost_vsock_reset_orphans()
>  vsk->peer_shutdown =
>    SHUTDOWN_MASK
>  sk->sk_state = TCP_CLOSE
>                                    sk->sk_state != TCP_ESTABLISHED
>                                    return -ENOTCONN  <-- instead of -EPIPE
>
>In __vsock_connectible_recvmsg(), the lack of barriers between
>sock_set_flag(sk, SOCK_DONE) and sk->sk_state = TCP_CLOSE also allows a
>weakly ordered CPU to see TCP_CLOSE before SOCK_DONE and return -ENOTCONN
>instead of EOF.
>
>Because vhost_vsock_dev_release() calls vhost_vsock_reset_orphans() before
>vhost_vsock_stop() and vhost_vsock_flush(), virtio_transport_recv_pkt() can
>also read and write sk->sk_state concurrently.
>
>-- 
>Sashiko AI review · https://sashiko.dev/#/patchset/20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com?part=1
>
