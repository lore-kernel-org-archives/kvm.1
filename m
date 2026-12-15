Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341508;
	b=L5P4U/PoQU+r6qZ93qvUbpYH7PxyKBd4HGGx5bbdq+eJL+L2i47pe6seMfIu15szcRO4
	 hoBAIKI/e+XyevF+H8L8RPMT3ke/UcSm3UTt5Nmkoggxtm9QAMmgTdNOH0SgLcALcWNPu
	 2lPwgewVYbm+yPkw61A7qIq4Ym+U3LnEUhcHgoBbG06zyRuPBTBBpA/h5hglbeyDLjAfV
	 4ocyil8FM9ZAsimwdKvq7ndEkmp6BM5E06RILQTNJwWUVCE9i4xgOuKGge1p2Fu3yJZvy
	 Rf5Vrg4fMLgZD8LWmikSoR9xl055Frh+O3y0ZatQAEhlLQhZqxa1oLaUyyDzQubbw+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
	b=MxSjUVP0Sggalo4wyeEG+rgVGFEyBBnG9cSJJI8BhCvuW2pVEEqAmlUWMLst4Vl+J3lQ
	 PG6Ynh6CBOTcKIB4/jLK2sChoeRzeIjue9H1Z+zay+bf5zAKK26OId/Ng3+sUwB+WY8F/
	 jNnovFLuM6XlEn5rmeyciJs3jsX8OCFqfp0fwDFrUpnwhasPnPm42fW5PwrNb3aSwXs3H
	 ibuMsTq5j/5P1IzcJCAUc+rz1ZKZukVwyrjFF2oGo7L0D+MehLmUn2w7j8EEvYGfMKTBt
	 eyHxmrlSLLgcY9RWSmB7TUmx5PElA6yRqI80hZ4qBNNlIzavXv9rcif+d5L36Y2sFSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ9KLFyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33BD606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 13:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ9KLFyH
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fc7e8596fso8002661cf.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 05:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341507; cv=none;
        d=google.com; s=arc-20260327;
        b=jHTH2Zc7CEJtv1V5VYZeXFYZ42lfdpjpl1QpgLGFYx0mDaxCh72RI12912q4jf9djH
         98lAWmzRtQDZXbQjQTp17A7JJFH7ruCGwuCqxcBlyRbC1lZbEhROLj8VSzp4P1z4hzPx
         ot3SR7nZS7uJRJfmaEe3fsuXkKWdaiKNn7D3glhYSUNCruK3V9a5Qw1WWhQ1rRJmcF+9
         n7cx8oj18oXqs/tGt+0K6bKnDXfHm+6E+jJflsvKY4sGmPb83tqJxNsJE+OM71FOgUGC
         +O0e/4bCcCfMoTHARoPp52562kA+7IV3gWq/grujlc/N+rxDiDzo7WMD621THwFp8E9+
         mgrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        fh=wV4kQx2Hrnim92swZgX1wtr2yxgHxJr8QfJYQrHbQB4=;
        b=p481G/aKhyApFCY+gHIGGECULokLpwpvF4adG3cegtD0+zBYvjW4h+Wfetg813L/Tk
         0FHIOa54dPjPBJNn+HUgK8iS2HxVwSj+vTRu3X7/tyWCakMczEzDR8jCqS9yQmzCNAjt
         dUhl3YnPfKV5Im0q8I+mzXO0nA3tP8TKiayuZUWBvXPAJZVv7xJbdBk6/315FLH6YO2t
         fwZdgXvvB4r9u3YLsd+mUpC5hGMSDo+XoxtO1m3Pk0f10UXiY3iVjX62VjkOwaJGHNg7
         aR4u8iYuhS0nCvXdvV7Pv1zApDD8Y23L+C28p9CtjpSEftHd4+CLWQK2HQw+ighyjAsJ
         Y+Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341506; x=1797946306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=TJ9KLFyHyTs0i5yazu887o4x8tsxBkCxFP7zKwZ0BBWtK88zfLHFuBUCjL0E/pNkh7
         8LrSovoHdFGeoHHwjs/K1AmIlyZjIoy04ZEBv6Hu/pxIjQdKSJvZ6M+VZjaDQ5XNbA6X
         /6+XCMuZx8gA2AYv3PvZJtAEqUbV0irELcWCfSgKBwoJj5ABOV1rcKNny58OJ0KLKWFQ
         t4KE/4oOEurE0hjEbpu3F3SIbAhfy0ULoxkhMrET8Omj5/tVdEk25+tS8sSb4MdbW01i
         Sho420nw6XmqiG3N2qe1ouDPLGtdeqEgasKXW3yXx+C+srUWw6ZtzW7z+h4o01nZvzvn
         w1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341506; x=1797946306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=bTkDuwy6+be4IRJWsgOJmNP0lMQsrI1q8vRTKhJdXzoLAFpLVHnAX06XvXjm76kfKp
         k8kY0NE+YCJDbgnF7hkJ+Wex4mTmv37L+QNJ7o5eK6P94SHINXOv9T+aktVkyRW+Sna9
         wlfbYwz8z2QHn/dkcQ7gb1ncn+iVlGAncFcvhTZ9qC/c/LV2k7ud048JCYLLBL96qOQn
         l8XdxCebnC43uCdoGoXRPsrLRCbuGZiUopQc6RcEUiR2ghJUFy2vMoKk1SQtJk0lm99O
         BgqJzLA5GpAw+qvJMh3BzarQdK9l6wKkMhgMkv8RvB4Vzvh3H16jdKtANstWZ24QncCt
         ANfA==
X-Forwarded-Encrypted: i=1; AL+hErHOfXkwL0HmU8RCFJqbx/FmhAmg6igf6gHM93wV9kOJ7EB9KYR4l7fXZRa2mBh3diZ2qMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPGM56BgJN0b0Lx3yFD9BnRHwCd8f/eqvCTWh36MBbzFfpvIn3
	Ks1WlOMjF5eeQ/G0gpwEew7Ekvv9K8y3Lk8VW34o956XCKTOK84P3pU17pgWhMhg7ncby6cSepZ
	PPaNLFMdO2Pi5oD6j0M6trGe5ZrqipTQ=
X-Gm-Gg: AZFdTZewpFAc7J/TkkIvnN2AqJDoyI8gbI5gBNCssQ5dbD3tbkEBT2xIHFR5ZIhgdaG
	mDGwwRCFhZSAMKmEjddSZgPsWo61r/MUUWCovOcgq/lmKEycR+89vBW0sJEQhi2Uy22zyb0R/rQ
	k1bKxMnDw4Pa2B3tBdNpwrfibfUA7+dZRGs7s4xeoBNElO1mtZtlaw8apjXnbNwZ6tW0nhpXcRI
	sRPXp2nFqJAvE8NFyd1GRMzus9xC0xn9xG9BVNoFqAHqHphDoQDzixeR4apN2xSTQO0kFhK/ItH
	eJOjPZwqIExNmW7RbQxB7nCp6J46Dzpr8DwJPrFebNkDUVKJmCGQB/7eHsA7o20uT+BbTVZRZDa
	1ILx2P62gIzXDxhEpN5loxJFdudWobxPn2Bfd5sBXRUEG0eqpsUczc8ld+g==
X-Received: by 2002:ac8:6549:0:b0:536:e29:e774 with SMTP id
 d75a77b69052e-55eab5fcb1fmr171719981cf.77.1797341504605; Tue, 15 Dec 2026
 05:31:44 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025655.17892-4-physicalmtea@gmail.com> <179731547525.3136.9935476033637926237@kernel.org>
In-Reply-To: <179731547525.3136.9935476033637926237@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 21:31:07 +0800
X-Gm-Features: Aa3M54rml-_ZNZGQHJp_xJZiBdcQgY6uQG9HOBXcm91GccA7Sl9C0_cTx1WE930
Message-ID: <CAJwVaMJ3coybfYQq09ZdL67Mn0LCAx=BtpL+aGyBywcpvODBSQ@mail.gmail.com>
Subject: Re: [PATCH net-next v9 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	stefanha@redhat.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] virtio_transport_rx_work() (net/vmw_vsock/virtio_transport.c)
>   now keeps lock_sock() on an established STREAM socket for up to=E2=80=
=A6
> - [Medium] When virtio_transport_rx_work() reaches the 64-packet cap, it
>   calls release_sock(batch_sk) and then, on the next iteration, takes=E2=
=80=A6
> - [Low] When the connected lookup misses,
>   virtio_transport_recv_pkt_batch() runs the same lookup twice.
>
> --
>
> vsock/virtio: amortize RX socket locking for stream packets
>
> With this commit, the guest virtio-vsock RX worker keeps the connected
> lookup reference and lock_sock() on an established STREAM socket across a
> run of up to 64 RW packets for the same flow. The batch ends on a flow
> change, non-RW traffic, a socket state change, or the 64-packet cap. A
> connected lookup miss falls back to virtio_transport_recv_pkt().
>
> > diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_tr=
ansport.c
> > index 4f9aa9c4c3aa5..a21579c4d2650 100644
> > --- a/net/vmw_vsock/virtio_transport.c
> > +++ b/net/vmw_vsock/virtio_transport.c
> > @@ -22,6 +22,12 @@
> >  #include <linux/mutex.h>
> >  #include <net/af_vsock.h>
> >
> > +/*
> > + * Bound the number of packets processed while an RX worker owns a soc=
ket
> > + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> > + */
> > +#define VIRTIO_VSOCK_RX_BATCH_MAX    64
>
> [Severity: Medium]
>
> How does this interact with the af_vsock paths that take lock_sock(sk) on
> the same socket?
>

Those paths use the same socket lock, so they can wait longer while
the RX worker processes a batch. That's the trade-off for fewer
lookups and lock/unlock calls.

The ping-pong results in the cover letter show no noticeable mean
RTT regression at 64B, 256B and 4K. These tests cover request/response
latency; they don't measure waiter latency under sustained RX load.

> Before this patch, virtio_transport_recv_pkt() took and dropped the socke=
t
> lock once per packet. Now each of these can wait for a whole batch instea=
d
> of one packet:
>
> - the connectible branch of vsock_poll()
> - vsock_connectible_sendmsg()
> - __vsock_connectible_recvmsg()
> - vsock_connectible_wait_data(), when it takes the lock again after a
>   wakeup
> - shutdown, setsockopt, getname and release
>
> VIRTIO_VSOCK_DEFAULT_RX_BUF_SIZE is SKB_WITH_OVERHEAD(1024 * 4), so 64
> packets is about 237 KB. VSOCK_DEFAULT_BUFFER_SIZE is 256 KB.
>
> One batch can therefore queue almost a full receive buffer, and fire its
> sk_data_ready() wakeups, while the woken reader is still blocked in
> lock_sock(). Credit updates driven by the reader's dequeue are delayed by
> the same amount.
>
> The commit message only covers cheaper lookup and lock/unlock. Could it
> also describe this trade-off? Latency, request/response, bidirectional or
> poll()-based results would help, since the vsock_perf poll()+read()
> receiver was replaced with a custom blocking recv() receiver.
>
> The commit message also has this table:
>
>     Fixed-syscall stress test
>     (receiver recv() size =3D sender write size; Gbit/s):
>
> At 64K it shows:
>
>            recv() calls (baseline/series): 50990/33103
>
> 2G/64K is 32768, so the series reader gets almost full-size reads. The
> recv() count is not fixed for payloads of 4K and above.
>
> Could part of the reported gain come from the reader being held off longe=
r
> and reading larger chunks, rather than only from cheaper lookup and
> locking?
>

At 4K-64K, larger reads and fewer recv() calls can contribute to the
end-to-end gain. At 64B-1K, however, both baseline and series make
1,048,577 recv() calls in the AB/BA benchmark while throughput still
increases by 91%-129%. A full batch of 64 same-flow packets needs one
connected lookup and one lock_sock()/release_sock() pair instead of 64,
so the gain is not just from fewer recv() calls.

> [ ... ]
>
> > @@ -685,11 +694,45 @@ static void virtio_transport_rx_work(struct work_=
struct *work)
>
> [ ... ]
>
> > +                     prev_batch_sk =3D batch_sk;
> > +                     if (!virtio_transport_recv_pkt_batch(&virtio_tran=
sport,
> > +                                                          skb, NULL,
> > +                                                          &batch_sk)) =
{
> > +                             batch_pkts =3D 0;
> > +                             continue;
> > +                     }
> > +
> > +                     if (batch_sk !=3D prev_batch_sk)
> > +                             batch_pkts =3D 0;
> > +
> > +                     if (++batch_pkts >=3D VIRTIO_VSOCK_RX_BATCH_MAX) =
{
> > +                             release_sock(batch_sk);
> > +                             sock_put(batch_sk);
> > +                             batch_sk =3D NULL;
> > +                             batch_pkts =3D 0;
> > +                     }
>
> [Severity: Medium]
>
> Does this cap actually let a waiting task take the socket lock?
>

The 64-packet cap bounds each uninterrupted lock hold, but it does not
guarantee handoff to a waiter; lock_sock() provides no such guarantee in
the per-packet path either. Keeping the socket locked across a batch
avoids repeated lookups and lock/unlock calls, at the cost of fewer
opportunities for other socket users to acquire the lock. Each RX worker
invocation is still bounded by the posted RX buffers, since refill only
happens at out:.

> After release_sock() here, the next loop iteration runs only these steps
> before virtio_transport_recv_pkt_batch() calls lock_sock(sk) on the same
> socket again:
>
> - virtqueue_get_buf()
> - the length checks
> - virtio_transport_deliver_tap_pkt()
> - vsock_find_connected_socket_net()
>
> lock_sock() does not hand ownership to a waiter. A task woken by
> release_sock() still has to be scheduled and recheck ownership:
>
> net/core/sock.c:__lock_sock() {
>         for (;;) {
>                 prepare_to_wait_exclusive(&sk->sk_lock.wq, &wait,
>                                         TASK_UNINTERRUPTIBLE);
>                 spin_unlock_bh(&sk->sk_lock.slock);
>                 schedule();
>                 spin_lock_bh(&sk->sk_lock.slock);
>                 if (!sock_owned_by_user(sk))
>                         break;
>         }
>         ...
> }
>
> If the RX worker already owns the lock again, the waiter goes back to
> sleep. The gap lasts about one packet's processing time, which is often
> shorter than a cross-vCPU wakeup. The loop has no cond_resched() and no
> waitqueue_active(&sk->sk_lock.wq) check.
>
> Before this patch, a waiter got this window after every packet.
>
> Can a blocked recvmsg(), close()/shutdown(), setsockopt(), or vsock
> delayed work such as close_work or connect_work now be kept out until
> rx_work finishes? That happens when the virtqueue is empty, the flow
> changes, or a non-RW packet arrives.
>
> The wait is bounded by the RX buffers posted at entry, because refill onl=
y
> happens at the out label. Even so, it can be much longer than the
> 64-packet ownership interval the commit message describes.
>
> [ ... ]
>
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/vi=
rtio_transport_common.c
> > index bebf63115b263..8764405c07c4b 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
>
> [ ... ]
>
> > @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_tra=
nsport *t,
>
> [ ... ]
>
> > +     if (!sk) {
> > +             sk =3D vsock_find_connected_socket_net(&src, &dst, net);
> > +             if (!sk)
> > +                     goto recv_pkt;
> > +
> > +             if (sk->sk_type !=3D SOCK_STREAM) {
> > +                     sock_put(sk);
> > +                     goto recv_pkt;
> > +             }
>
> [ ... ]
>
> > +recv_pkt:
> > +     virtio_transport_recv_pkt(t, skb, net);
> > +     return false;
> > +}
>
> [Severity: Low]
>
> When the connected lookup misses, or finds a socket that is not
> SOCK_STREAM, does this run the same lookup twice?
>
> virtio_transport_recv_pkt_batch()
>   vsock_find_connected_socket_net()      <- takes vsock_table_lock, misse=
s
>   virtio_transport_recv_pkt()
>     virtio_transport_find_socket()
>       vsock_find_connected_socket_net()  <- same src/dst again
>       vsock_find_bound_socket_net()
>
> So every RW/STREAM packet without a connected match takes vsock_table_loc=
k
> twice. Examples are packets for a flow that was just closed, which get an
> RST reply, and type mismatches.
>
> The commit message says a miss "falls back to the existing receive path"
> but does not mention the repeated lookup. Could the fallback skip the
> connected lookup that was already done, or could the commit message note
> it?
>

The fallback repeats the connected lookup on a miss or a
socket-type mismatch. Packets matching an active batch reuse the
socket without another table lookup.

I'd keep the existing receive path as the fallback rather than add
a parameter to virtio_transport_recv_pkt() just to skip this lookup.

> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211025655.17892-1-physicalmtea%40gmail.com
