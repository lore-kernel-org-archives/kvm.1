Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498135;
	b=gNLGnx6G3ziqq6tTZy/ME3Xv2hyGzBAEYrPjm9ajYBCgczj9KO8L0D1OZE13kwqSP4BF
	 zv8g2whFJNlcBtHAE2TYc/O/+LZnF/hNCGCXQRvUc5hruSJZKJnznkJoosvdZccQMNpP6
	 1veIQgemoukDIDx3YGxdWAzLU10GbZznO/xHbBA4X+tgPXNH3KU1EbninoEOIF7ubQjqj
	 7eH4knW0zamSZ5m/fdHVO3yyLJJ2APzHrO1FyPKPMVcfy6hbIcvkfSEB/OSImB0zrlvdN
	 tKPLDGX7NgK0Cm9Wll+Efq4xSgTqCRTiYsg34/T3MFM7tbfXRJfRPdvFI3C4DnHfrfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
	b=CHqBob3IUCNKZi0PysiucXMqT5z4s8wsUo8Ynb7HFK/WrEOTj7dLDGXi8qldhDuKEyH3
	 7lFitgjt25HFuzJjMeo3N0y+yZBKRLkoYmYrDW/JcH+5oFLHB+EbtPp7I8V3yhlqezt3J
	 B1d3rxINrqxgxuXkNLcwqa9TJAT4Pi8lfN0PYYyVGjpY4vgAbYC05BjOolOFPYMYo5r4V
	 jiM09u4THmnqrhO8M8wOwV1v+0OJu0uYzHzgxqUiXmS9jdle/gIaarQr6ik8ukPcJ4HFE
	 nO5uQ8aklI37Jyv9XkKgQPXA30V6P681Vq8xGCFW1kBaIskTtRwMG0yWe2G8eJuz1Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CtAAFQp2;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94D1606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 19:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CtAAFQp2
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9215934a14cso23182386d6.0
        for <kvm@vger.kernel.org>; Sat, 05 Dec 2026 11:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796498134; x=1797102934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
        b=CtAAFQp2shGtukPK+F1U4P72+X1stTC/BlU0E+mLPsK2/JYu9IFG1YjoQbTKf5XZ90
         M2vMB32Dbz1e9/8VsTvjJE0/Jo45mdapf9cFhq9cmOVPQT6jqfYEH1JizurJADdVPr5k
         3NTfW2kzp8YD8HUkQEY5ZS5hBbramj0OutaSk70XCYmdRAZIfmOPTKMznvh3qAKIflKL
         pHbzmbGpeJUJqpHeIYh2A7EekHeF/CtH0ADn/a5GogFK27bea+/8Okd7yJ7K3TpHXDkt
         jMaPy2Ilk5Fe7SuOQYXa7CWf9n4vKvqobT1yAJ2Lz6nliuuHAPlnFqcdzCwCLXrDodLZ
         PL5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796498134; x=1797102934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
        b=LwmY7pNVXX+4I1LNcdIn6hOr6S3gzWNZkbRvRc7SDF2ObuyYVQOvGam4lUiwMsAnCa
         HLV9DJEnaOAUr0X4FivozZGCJaz3ZZvVimJF99E/csE3Q8s6xKLEI9Jl/6X57fNVYYQq
         J/5ke4gKjpgoVdopA0sBbHTC2DsLGl47O8g7lGD3bCxKZYVZAOWyYjoeDlwJ7yZbcpzQ
         a+0/OQf2IqcV0nbeR0mUhA2OUCfUDLRnISwJNx0wDF65gQMNnd1U1KYj8ce/PGVVXSoX
         1fX42yh/fUPThv1lYZgyUpnrjxp5ch43Pbkvo2aFWVpq8IGxjqTURwaNlnflkLOMAGmZ
         8NNg==
X-Forwarded-Encrypted: i=1; AL+hErGjGlGDHnWGn2e4akImITC0yOgfq/LClKuusfzuOTlVvqG8XcH34g9nVSHKbAfURThmHo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEimqz+XhJBsT2fMPH6JtyMnIXUSAe0L50TSp2MJfKI2zTpzGBq
	nvxM7lWsGTMXSHG9Fe9JZ8k2BK4kLe4E4NeCuftHFGjP8eLzkW759CULgv7aonI/v0+WgXsDTSm
	8JgpGbqw=
X-Gm-Gg: AZFdTZcDc9+1Kqs5gXGscTxT55e+pmKkeR1cTtmXs0+Bf3r2OIm3jYvFaaLu/GMvVpl
	8RQjPPXQLz3DZNUsHkCY332KSZk6d74adGHVaTrXprdpEHk6OCN0i3cq8Y22ZeQpwA7ivwmr9aH
	FRploexu8kOZSL/SP/7Bl8sJUbPvtVD37yayH2pKzsTKvqaRb7PGqy8ZXAriqnP1XELqiBHkLBp
	5elKuyX3Z4QmQrR1AkWgGzCiRz4gyK2TJWUsBsRlzRKXsXM6duE7VTBuicceoYWmAzuCncgsQXc
	F0i4IINaePPLuwa9g8OYsOWKeOhgZRKphGFzZjy2XmSDt9C82TMLMmmbxAbu8AYhqDCUVIPjyqL
	1SoIhOfGvS17NyO/Q1X/Mc1rkjyqa4ni1bt0Wprg85VvXLai2ss8OVj79iqAf0/H26+f+Oj2SGd
	0Xez/OzM412mxrub8FRfkr57HE48goY2w3Pir+rgJPupl+fbJL0jcaAJs55JtYEgGfpnjMhFmUK
	au4/T9FpxDsO+qekRrWxF7+T60j6Z/XybCmjMib6pJuz3CH/JpvTksgMdssmWwezKscw3d710Fu
	R+iAKwctKimQoAPEvXEhRpvU3mSwv3+CKJkWVKEkRwKZhpN/7LfZdg8At3Vr69N2ATKsTmMBrY8
	/dg==
X-Received: by 2002:a05:6214:3384:b0:921:5577:a429 with SMTP id 6a1803df08f44-921e23bb82amr86255136d6.6.1796498133884;
        Sat, 05 Dec 2026 11:15:33 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:89b9:99c1:9dee:bcf1])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627e3sm50250686d6.8.2026.12.05.11.15.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 11:15:33 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET readable
Date: Sat,  5 Dec 2026 14:15:32 -0500
Message-ID: <20261205191532.24016-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

For SOCK_SEQPACKET, virtio_transport_notify_poll_in() checks the number
of queued bytes, so poll and epoll report the socket readable before the
packet carrying EOM has arrived, while a nonblocking recv still fails
with -EAGAIN. vsock_data_ready() also compares queued bytes with
SO_RCVLOWAT, so a complete message shorter than SO_RCVLOWAT does not
wake blocked poll or epoll waiters. Check for a complete message in
notify_poll_in() for SEQPACKET, and apply SO_RCVLOWAT in
vsock_data_ready() only to SOCK_STREAM, so SO_RCVLOWAT no longer affects
SEQPACKET readiness and each SEQPACKET packet carrying data still
triggers a data-ready callback.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Keep a data-ready callback for each packet carrying data, since v2
broke BPF sockmap verdicts on a two-fragment message, and use Bobby
Eshleman's form for the threshold.
v2: https://lore.kernel.org/all/20261203184926.10262-1-bugs@stellman-greene.com/
v1: https://lore.kernel.org/all/20261202181307.73934-1-bugs@stellman-greene.com/

Tested on net 90ae4042bd9f in arm64 QEMU with KASAN and vsock
loopback: with a test-only delay before EOM, poll/epoll reported
readable while recv returned -EAGAIN on plain net but not on v3; a
26-byte message under SO_RCVLOWAT=4096 woke poll/epoll only on v3; a
BPF sockmap verdict saw both fragments on plain net and v3 but one on
v2; vsock_test passed.

A reproducer is available on request.
 net/vmw_vsock/af_vsock.c                | 6 +++++-
 net/vmw_vsock/virtio_transport_common.c | 5 ++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..8f3daee52d45 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
 void vsock_data_ready(struct sock *sk)
 {
 	struct vsock_sock *vsk = vsock_sk(sk);
+	int target = 1;
 
-	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
+	if (sk->sk_type == SOCK_STREAM)
+		target = sk->sk_rcvlowat;
+
+	if (vsock_stream_has_data(vsk) >= target ||
 	    sock_flag(sk, SOCK_DONE))
 		sk->sk_data_ready(sk);
 }
diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..7baab79d5808 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,10 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
