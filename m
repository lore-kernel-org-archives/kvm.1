Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663218;
	b=KJt54+vnpi3d2eK/QDt1GXBDcLXHoA2tWd9s+837tV/LmRHkuvkOqu4fQq3rB9FeRPdx
	 1XxCIu8CtwLF87VaBZKpAdhg6Ovsfquo43p3ZCl4HjolX+/kgqqx0fevMX/njo1doUtWT
	 CxJ2PmF6WKEHr0GXVMNEacERB5WaYkjjxI8NQ9zvLDueWAr3XUJ+77oeMfnuJHM4zygNE
	 4KKpiBNHCPZRHfuAu0wxv5v5HlXXlKsip/KpMjEsAena35mnZE1EA2wKkAlRAd4aqmx/I
	 A79ouFcGI9ylkZjYNz/N4G9oOFGhmdGJvqI+0B8HusRUjMffBNEzGQiJahxT8l8+j6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
	b=Kiil5/3d1YN+l3Mw1a+vOT2CqCo6M0YumG+Oahspd+kpbiujPsp1Wvm0ZUCUWHSxypje
	 JFHjIhm+kaZjR190EEJRYGDyGHMqcCrG2+6UbG7b9wKVoA3LnEvq0t5s2nZlri+jeYfmw
	 xIDQaUDWrQGcjI2KPf45xcg7X/euoTj+d6ZQDKc7aptXfF4WB+ulviM57ps4p67Aiye5b
	 uU80WhcELFKDBCCJjHpFYaPGIcrvIm6AegZUSbsn8AyqK6+Jn1rqj2UqH56H78k+Pq5oa
	 uYLOARRyUTBQnRAxfDgq59V+KDFQCny5ltMlsQMrS6xWHT3whhEcwdChSY/IRO85AEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uckm52Rb;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8D5606A31F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 17:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uckm52Rb
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1692666a12.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 09:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663217; x=1797268017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
        b=Uckm52RbdIT8U0EclnhGnqW6dB1m+xEUQH4NX2NiWrhk/+TT3VMtIIfJwAq/u5heZH
         ras2mIPCmIhXO0/AVV1ysNbYSw59S86IEp4+F8/K3G7gBFn80Z7hhHwgXLU/v4o/A10J
         p5aAa6WcpzBjVOhOYonM1kIK8A6qonqkSRPLbPDuul+bwIQOCuKbYYxglolYJlnc66Gy
         DbtSj9ZpxyKdKncGgXA6tlIeW4A4nKXhnL4NVQ/JreRCdOi7J+gZq2pffcZ4TWLculsW
         5t1KpKwpokrj+2i+pJnZZxkpJnhB7Wmj55EMti4365RpFZNOXvyavnkva1Qpy2kXlh51
         oYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663217; x=1797268017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2aKPemrH47IwxSFRpjbfH9Dn6HJ9zgnvwspSkG8s3w=;
        b=vYfpa9e06aCck16clCX3W52qhOlaymFnGU9YbulYlswckUyinDeH6aQdPofNwPgBFx
         bRnmWe0ICi0RsDPoPhJbv2FznxHcZpFub65y6XKFkEIUzKgeHd6bxmaFRP9yu1LeuDeZ
         Hwsqk0lKJbc5iPOol9037W6/8o/sRcz+0Nmjyd7aR++ZiRhfdrwRh7bpqylqgxEnLNI/
         2MnSPJ+0k19D1eUaWfQpChZ+uaw7md0oYbQd3IzcMHWNa9mL5W9CptKn0H71s3UIp2Ke
         Oxr2jeaPnRyTc1VEoBBOkPLClwSOhB2M4zF/1cQG4uiiAerJJ0ZSWPchV0vNEmuXPaC5
         ShhQ==
X-Forwarded-Encrypted: i=1; AL+hErEGFx9sQeV8Su2KbMMqt6bt9H3JZsw/0Ame+Wr6DHQ0HPWFHOmM6bN/cN72bx5XRnfx8As=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DNNx3FxeemgEzwUMcvWXWfQtUw+P156DB5FmQFyH7ShLjLvxG
	z0bXLZCjBTQf/5K437dGxfeGJl6CenbKwOPLeZB/gYta+RwIF5ra8OK/
X-Gm-Gg: AZFdTZed3Jz2/h9Jg5fdAPZHfYqP7sMjxaF34dj6bX1ddAda+FWzr3KW19Qw3r9vOAG
	B4GPcs+jGvwQI2vitKEHr19hVzUybjm+ydH8TP8Ks2QxpXEHyRyVPMGMC54GrTNEJxx7D3JxZeO
	bJEZieZysIF94+8itIj1hU53x9JdyzlhvgRWqEA9xgt7U53PctJTagelhIwsca4QdZmiyVSxXzk
	he8ja0b+8z0kdwNFD6MMDsuU5jaK+ehIYvqTp7jiJD8SOkkq9Dat4p9RJa+iXio4LsPP9AO6Y1i
	mkZWSisOl09gqvTYyaXCWHuogpYxmrZCiZmHb40kU8d/qSh5sDvbC3JnpL+YJYlA+H3UmUSai5K
	21PR2A+agEDiPTXnW60MPrtQe7kGWVzy2NH6JfQqpBXekDv0FlNNbqROriybnBPkx60zhYB+VAN
	hP6tEIs4n7xsIQJHkouG5geM3crcpOh+45Th94Y+ZMf8hEFASvPKGBtHjw14w/s42odFTkntuWS
	540ttOI+C2PyBF/Y327v+5P4OvJpOjPh+Aem71ZK0yFvXLGsoTrKaMlr6CYSasdo4+nOAdeCvia
	HRxBo5gaJwdjnum7x8YxrSkbUB4s2iIoX2KIwj+1gKSc
X-Received: by 2002:a05:6a21:4801:b0:3eb:a628:10ae with SMTP id adf61e73a8af0-4156174183amr10578601637.28.1796663217238;
        Mon, 07 Dec 2026 09:06:57 -0800 (PST)
Received: from localhost ([2a03:2880:ff:8::])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce15ab37929sm1046856a12.25.2026.12.07.09.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:06:55 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Stellman <bugs@stellman-greene.com>,
	virtualization@lists.linux.dev, kvm@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET
 readable
Message-ID: <axbnr+VfpaY1iolK@devvm29614.prn0.facebook.com>
References: <20261205191532.24016-1-bugs@stellman-greene.com>
 <sashiko-outbox-252763@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-252763@kernel.org>

On Sun, Dec 06, 2026 at 07:15:44PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vsock: vsock_data_ready() misses wakeups for 0-byte SEQPACKET
>   EOM messages
> --
> 
> commit 106a183aabbee899c69c3b97218d21d217c3c87e
> Author: Andrew Stellman <astellman@stellman-greene.com>
> 
> vsock: wait for EOM before reporting SEQPACKET readable
> 
> This commit changes virtio_transport_notify_poll_in() to check for a
> complete message via virtio_transport_seqpacket_has_data() for
> SOCK_SEQPACKET, and restricts the SO_RCVLOWAT check in vsock_data_ready()
> to SOCK_STREAM sockets.
> 
> > diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> > index 1d7d53542724f..8f3daee52d45a 100644
> > --- a/net/vmw_vsock/af_vsock.c
> > +++ b/net/vmw_vsock/af_vsock.c
> > @@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
> >  void vsock_data_ready(struct sock *sk)
> >  {
> >  	struct vsock_sock *vsk = vsock_sk(sk);
> > +	int target = 1;
> >  
> > -	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
> > +	if (sk->sk_type == SOCK_STREAM)
> > +		target = sk->sk_rcvlowat;
> > +
> > +	if (vsock_stream_has_data(vsk) >= target ||
> >  	    sock_flag(sk, SOCK_DONE))
> >  		sk->sk_data_ready(sk);
> >  }
> 
> [Severity: Medium]
> Can vsock_data_ready() miss wakeups for a zero-length SOCK_SEQPACKET
> message?
> 
> A peer such as a guest over vhost-vsock can send a zero-length
> VIRTIO_VSOCK_OP_RW packet with VIRTIO_VSOCK_SEQ_EOM on an empty receive
> queue.  virtio_transport_recv_enqueue() queues the skb and increments
> vvs->msg_count while leaving vvs->rx_bytes at 0.
> 
> virtio_transport_notify_poll_in() now reports readable because
> vvs->msg_count is non-zero, while vsock_stream_has_data() returns 0.
> vsock_data_ready() then skips sk->sk_data_ready(sk), leaving blocked
> poll/epoll waiters asleep until another packet or disconnect arrives.
> 
> Also checking vsock_connectible_has_data(vsk) > 0 for SOCK_SEQPACKET in
> vsock_data_ready() would wake waiters on zero-length EOM messages while
> keeping per-fragment callbacks for packets that carry data.

Unfortunately, I think Sashiko is right here. I think a Linux guest
won't send a zero-length message, but technically the spec does allow it
AFAICT. Since it is a small change, I think its worth doing now.

Best,
Bobby
