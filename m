Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797045831;
	b=GHURt2nV837LhLO4e1mxtkXQ2BOIH2RPQLGZwpI5LHZawz+FpsCWCpY09PJ0cYF7MUUb
	 +EmObdC/8U/nGfmnaWAR33+6M5fbh79St8zBEcrcvzfK29WjorH4eyMSfW3gwvkGBMZqk
	 MFeAz9/CqDHgdcT6gZ7OqO/wCtbYITuEMn0CUMB8Me94EDtGPluK2OK8EunnDLc6zbtGZ
	 mygrinwGmMumKs7SiAfOWnKY3wKyHVDROj1qiK8LLmJ+wMox9ol1M9qLysjRNALHJz9kF
	 e86MvODnR0jdMagJvDzViDauPCLMclSmPQbqBj1b02hHBpistenwx8NC//v4IzsfjYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
	b=02b5Q0d+npKeiiQhCz9l7JZ53uATekj3a/Z6/FYrOPKyYHS01vxdhMriLR7HmelAUV4c
	 yZH1e9gCCIK03Re9YD37l4ey+FmZTJQFVZPvj29Qn9YpE0I2QxTy4YgbdM4Yf3ZB9+Q7e
	 u8xgVC7mxAQXtE+59gy5CJ9uaDOhLQvy2ws9PIna/FUNIv8l4gen+moV/YfmR1NUV8xIW
	 j2M8WrrbgL4dvplYYmjsLShVsgZzHEmmDqVM2bydGx7ENE9dwcCw0LpPMHUiF994C8z20
	 mbNeXAgyhjk+mXMZb0LfrPt0rb8M9oYJTwCzKuTzZAQX2C6Cy4cCx9bMg0WVuFfNSqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPPyH3wT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7F6606A325
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 03:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7F6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPPyH3wT
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b51871c5c4so9623617b3.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 19:23:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797045829; cv=none;
        d=google.com; s=arc-20260327;
        b=bBFAD9CUafGkwtY43HKYli4baT14w44gwg8D60iEs191EYRROgssh1HvylWqOPC0bg
         b2MaZs0fu2pdhb7HkHUfS9F/sb7/CFpz4JYDfo8FypZOZ4fd8/1ldLNevPjOWV6CNPzi
         SQQPzDHHJzoUzcxCCNivETksdwwrDQU5yQfO7QGtLHtszYgeMfMNEIAKHCk/y1xY2oym
         SVQdt+qJM0WMnYXTP3FNWsGfUzRf/VKlcFgBytxf1C5og8UAU5GFgouEXYu8zjMMqwpf
         8q4GWkbzPrNtDadoORRE8zR1Hf4bDaexVx5P/7tglT4UAoalUKQUmgFXQBFQNUtxAj75
         mfuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        fh=PjJc6L9F1J6Be7chOjtpHJHhD5Yg+Iagom1MfxHiVUk=;
        b=oY2eDKDNmgEXEYCqdjrBFtGmU0XOtLkyFKBlBN64bR88nfoxN+LQckGrA0Ec+XuhSH
         c93NJS5dGgdBfJ/hucy6n3dEixF5ZxvE+dW02CgmhMzZkOV1CyM2adFh1AhhmfP9VPFd
         oE87ZKjq167myp2/6o6PcOPBtUEpH24k5ghNHGDNhrNw+Bn3/lA02LmXWK7ncoXDrBV+
         wT6UuO98ZfECCg8qglnGD5//qS58Qc0LRHC/r7WsFd+lqFH4x71s1VjtAsvpca3ntozB
         XSstvkgFFcLgoxMwUE2U5Pv7j7McH2UzzUPRR7FLd0OM4Mwyc2J07F7XxTNFsHQ1huM9
         8kkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797045829; x=1797650629; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        b=rPPyH3wTc6bjCFjKGOB3PhwT9OxLRZ07d7x25DwO3Q87lkxWg6ZU02W8GpICvIfCIf
         7GppT/cwZtiDLU+DqSEtPpX5poULbajzclfLu81YN3zTqYgi9kA+7Bgw5by9MyLKAqAw
         0UjPEge5JgRTYNIQg/WIDmiF7foiczG2f0rOvXZA94bVT1gpFZGX4morJDWPE/sS8QPU
         eFYplh7Zh+FoeSfhqBGn9iwOZJ5GIbporV1L+ZlG5ipwglaNnf0yBvnmj4y94wiZ06Z6
         EM144SWRsi1+RyKnNCpNAjkgrqxTQBeuUWqmNyO7OzUR8ijpqdvaGz3FdOycXmjQSdjY
         kXvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045829; x=1797650629;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        b=PnTZeyy862RG0mgRkQ+rUe9eqbdY95GfmgM9MEGzKX78ngjRnsaPElbiG+T4FJXX+O
         /moWbij0fkocgITbGqgXm+N+xnlk9OKYRa6uS81e3H6mEMfsNFz+Mty9Xd/eDw7ilhtB
         DJYklXqWyJ1uF2JZAkBnaX7A3xcqiRjpLMHLst8U4IodhW2pWFElXI0fKM2j+/uUwQgC
         qVzoGJAwXD3M029cg7kWIdNNz6SFmR+S11ztnqAhH0fMjNNY+uQ8k6r9ET8rAt0B+28I
         HkrKnHpegBjsEkbpvtd16OlQtLfEajK7Kw3JRzTQKNvBzIPf0DOS50b8zvTQOy3B3pau
         KK5Q==
X-Forwarded-Encrypted: i=1; AL+hErFvFquO3a1lOQEIR5sFZnFu68l50/RdaTvaUOKRzvdB6j+1GP1etSG1Uy4aT78THKuwBFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhV5VUau8mUEvCbMcgWzceECzIz37qlijYzGkqqQyR5l+4nBlm
	r0qd7RdFCQ+Gsk3kupD2zPrNy3HRc/qms1wcbYrhNnBA5TFTnEiBOJdX/AJIXYehX21UgyHuRfk
	oDGvIdIlr4WSWfb/VUEHDUL1DzSbxaro=
X-Gm-Gg: AZFdTZdP3+OlpHo5Q2Qz/6f/5u08creo3FbxKgbPlPXxclh1IZdUgE52LKB+043szat
	2LUW0MgLfcWDE+Oa7mWzHXVKEvT4BgI1bykaZZlD8/wFg21BKVmNMXnJKoPfZUfTYo4zgCXkoUy
	9s82lfAxcvJrBVes3iEFLqaMuTIHRQavbVcoh+90IuKZZ8ffvNEcmPklhJSxFFmO5JaOSNZ+Q8N
	uykBY7naEGUX9uIBfUnpnqzX3fJKkRhIzVtwhF/HQ18xQ0ZQDHxr8z3TNXzV748BmF9+RE194NC
	pSBm5bJMCoMZ11eO2LRKNj+8OYHh9npU1YONcEDDNIEnNczwjbWJHoaWv1qjFbScxlIuYv3viUh
	B6dNCWFomTHX62+3W3pBpcAZslZ2RIfVJBjVoGs33vyAt3Sr78f97JKDQmWq8r2FGmAKoATXdYv
	bP/fkHy1O4plF2HczqSrw8DVY=
X-Received: by 2002:a05:690c:6989:b0:8b7:5eb5:9f72 with SMTP id
 00721157ae682-8b76fd1c732mr4442627b3.22.1797045829208; Fri, 11 Dec 2026
 19:23:49 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com> <axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com>
In-Reply-To: <axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com>
From: JonathanBT <thamrinjonathan@gmail.com>
Date: Sat, 12 Dec 2026 10:23:38 +0700
X-Gm-Features: Aa3M54rffMuHiAcIGCVFomJfvbeoY1wEh_bB-4cmbFXmjrcz-t_JLQRCHFumAQw
Message-ID: <CANdk078iLKjd6tbmRhiv1omuoPRWTWqCRuaPmjQRXLsnuMnpRA@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_net=5D_vsock=2Fvirtio=3A_account_TX_skbs_to_the?=
	=?UTF-8?Q?_sender=E2=80=99s_memcg?=
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bobby,

Thanks for looking into this. vhost_vsock_alloc_skb() has the same
problem, and I've confirmed the queued skbs aren't charged to any memcg
on that path either.

It turned out to be a small change. Allocating with GFP_KERNEL_ACCOUNT
charges them to the vhost device owner's memcg (normally the VMM),
since the allocation runs in the vhost worker. Charging the receiving
socket's memcg instead would be the bigger change, so I'd leave that as
future work.

I'll send a v2 as a two-patch series with the vhost change as 2/2.

Thanks,
Jonathan


On Sat, 12 Dec 2026 at 07:04, Bobby Eshleman <bobbyeshleman@meta.com> wrote:
>
> On Fri, Dec 11, 2026 at 04:58:24PM +0700, Jonathan Bastari Thamrin via B4 Relay wrote:
> > From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> >
> > virtio_transport_alloc_skb() allocates every packet with GFP_KERNEL, so
> > the memory is not accounted to any memory cgroup. A socket's receive
> > buffer can be raised to VIRTIO_VSOCK_MAX_BUF_SIZE (4 GiB - 1) with
> > SO_VM_SOCKETS_BUFFER_SIZE, which needs no privilege, and the sender can
> > keep sending until the buffer is full. If the receiver never reads, the
> > queued skbs stay in kernel memory which the sender's cgroup never sees,
> > so an unprivileged task can hold far more memory than its memory.max
> > allows.
> >
> > Allocate using GFP_KERNEL_ACCOUNT instead, so the memory is accounted to
> > the sending task's cgroup and limited by it, as AF_UNIX and pipe buffers
> > already do. This fix doesn't add a cap so a task without a memcg limit
> > could still queue up to the buffer size per direction.
> >
> > This issue was found with the help of Claude Code and confirmed with a
> > reproducer.
> >
> > Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> > ---
> > This was found with the help of Claude Code while reviewing the vsock
> > buffer size and credit handling, and confirmed with a reproducer on
> > v6.12.121 (KASAN build). The code is unchanged in current net.
> >
> > Testing on net (7da4f133091d) and v6.12.121 with this patch:
> > - the reproducer is now stopped by the memcg OOM killer at memory.max,
> >   and memory.current follows the queued data
> > - tools/testing/vsock/vsock_test over loopback: 44/44 on net (test 33
> >   only prints a G2H transport notice) and 26/26 on v6.12.121, where all
> >   26 also pass without the patch
> > - checkpatch.pl --strict and a W=1 build are clean
> >
> > A reproducer is available. I am sending it to the vsock maintainers
> > privately.
> >
> > Not covered: skbs allocated by the vhost worker for guest to host
> > traffic, which take a different path.
> >
> > An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
> > SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
> > could break users who raise vsock buffers for throughput, so I went
> > with accounting, but I can switch if you prefer the cap.
> > ---
> >  net/vmw_vsock/virtio_transport_common.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> > index 1e762a480df49..ab90046a038c7 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
> > @@ -227,7 +227,7 @@ static struct sk_buff *virtio_transport_alloc_skb(struct virtio_vsock_pkt_info *
> >       if (!zcopy)
> >               skb_len += payload_len;
> >
> > -     skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
> > +     skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL_ACCOUNT);
> >       if (!skb)
> >               return NULL;
> >
> >
> > ---
> > base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
> > change-id: 20261211-vsock-l2-c062f141cc3e
> >
> > Best regards,
> > --
> > Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
> Makes sense to me... but I wonder if it is totally complete.
>
> If I understand correctly, this changes at least any skbs outgoing from
> the socket to be charged to the socket user's memcg. It looks like
> received skbs are not though (e.g., vhost_vsock_alloc_skb())?
>
> If that opens a can of worms, maybe it can be future work. This patch
> looks like a reasonable stop gap to the loopback issue.
>
> Best,
> Bobby
