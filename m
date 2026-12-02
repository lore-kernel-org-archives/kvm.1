Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235190;
	b=bcI5NJhNRChz94c2aa1iyME8OuWdFNUMrBBCZAfNNyuvClZn3w4EBnszDxLynCwO6ZS4
	 rxj4d+hgctsiLEN7XzzNT7o2f5+DzREXngzhufD5MuavMSSZYPQSZ3B2Rermu/pi+4Kpi
	 /rCf9XpXnC/ibSUy/VwDtE/ZAGenMjtmFoPo1/kkIjosIePv/PxoVawBzJI+rieioXEIb
	 A2Hmch4b66Ml6OwfBHTwEdQn49kuUwQ5ksWJcVkJt9Jm/7JSdfEzBW+aDpww0wD1ckVLQ
	 1wWl/SkaFtPlIfuYpoQxAWSM7cReocQo4GfrjsnrSbCwjx9UfTCxI1c3zdB31awEKzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
	b=lAz0b6IcqvIDnFngYUnxJ4raslS9kHcO+5Jkpe9lYK7piC3tSy4fHhLSBw/2Gt0Sg8G9
	 43rCD+j0purPT0eMEMFEA8k1BbWs4/txB5eRNqEmNHsFrmrHy522cjghq4s6D5glmtA3w
	 zPgpim+HtClWs2yFYMtA+owhZ7ThKZ7wWQwkMLXKDO++Xz2ZNARjpODxh3NQ55TL8f+gc
	 bLrIl0VnH+Xe1GZ/AHhZ89FeZUIdPIc1VjHqf/aw+OIqlS/DykCBv5S1lE2V5FxuGaOIK
	 SjeYdXxqkEC0PROvO9AmPysX7ITI3sBuABgdDu+ZOU3i4lXmxNJXaGI+Wde7RwKVOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iuQIMA7E;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30610606A32C
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30610606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iuQIMA7E
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5569551d19dso1074231cf.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235189; x=1796839989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=iuQIMA7ESz9Egu6FOxdyGpqj+QWkBLWelm3oTEAB28HlLAjOFkcmPkJg5hniPe66gk
         uttTkrvKCBf1xMfk90DK5+Ul+MG6i3tlQqCZ+rXN+IgNGJ/E3UiTSkz8kZail90Wl0np
         iMiY/y/Qod1IneFDuPkWE4bDAcG5bPDOhhxWCxXK4nwSS8YLGyE+aM0c8YSdU1wm3qUA
         bPE+6ETBxTRe2kxFKY3cjXBvq+rXURFD17PVs8cROLT2B0gJQRS2z9ZqVInkya+rWvr0
         XXFCzXcl8KPxqGpRvrU9DGNKvsDw+BrgCS8v9g52c2dFfxE2+lrN9sGmQc5CDThPnQiN
         46DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235189; x=1796839989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=r816sZHxUTVHgL6UjF3FoJbk+0UUFeI+UPCMhsnMBRp/2nro/JM73dJCrEFjJ/PnRv
         loHNSD7PmcjncJN0Ch6NNnAAl54ZvesTiynNl9BPsVaFpPoQ6Uk3KQRuQmQLG64GibrO
         nFNl+TAu+O14lN5/k4T+TZMfP56k7LUXMbtq8MVCNlGgJ7VQJ02fVj2k3HxVkkMdJVGl
         ZqK9ukODg2bHJdoJ39Rqub8Yj23bU5DfQQd5fwkgYc9gqlGE+XZHrEtVbWtDZmpXhUbd
         V9k44FUyeHRtjzi4jgok+5l3wvpo+6cF5X98pH7dA0Ze0gL7Z838Ynkk+s0M1+Tqlrmh
         3yPQ==
X-Forwarded-Encrypted: i=1; AL+hErFEgfxySDF8HVtg3NQadvly1xzB6KJXY22joVPk8YVg+iXBYax/Y8uSzYV7RD7TH5b7riY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qKD4DBIpk4gA5erbg8iXiKck8hxR5Axg/zuHz0o258EzzUtXW
	FttuUAfxGzIbeSzP1hSjMgrNh4/P7aKxowRl1gb/aRhNAvga7azzce6qdzRG4Ycm+hk=
X-Gm-Gg: AZFdTZcdk4xnuosAYTflLYrVEw5LchMkO3uy9hPXiCfOU3VgNUjrR26H0TLY+xClHYb
	nJxX/ipyiVh2Za0mBHz1U5yuwPfMyk1R+iAMtrHPgf84xJUmW6d/W2WzlW291q3oklduIckurW5
	2Ak2ZEGei1H+PpAosSbVNfBLHADtO0ul7ibYegV5Ua1s4MPchE97zoH/9envNklZBYENuIDKlPG
	xbXRLQ0nGJ1wYeMNif+qCJSkd3eOxeYDCbw6XefAbW7U7zROGw5LwCeB05H7RJgI04KDfI2/LC5
	kJ0CY6GQLafuhnI01txCwPsKJK9dnP6L/mleL5dSA0O9TtIoCju4Ux5hCIM84dqhLK6+pWQ9O2m
	+AC4q01NPLEo908eP/SdJeBgwgGf4mHZ5TLGdnZuMB3INZ4V6A8Z1lKjihZycx3npEGLPDfKIJk
	BWMngeEVonPaSpzccMHaLEqzKsXjngdaMIHbDrVW1raX5DntQ3u4gwLUjqpiOIaujSG83VKEhuZ
	MLMfDJQXBEF/WLHSOrsksfIZGpNjEkZpcOgAPfOkHbyt8+xLyaueBf8KxLQW6uX0sHypZgOEvVk
	NK2M1gkQGAdNM+Y2SguEjFCPBREafxCnt2Pw3u1W80I/CI4WMJEpDnlJpKLH7Dt5M0CKqeZPsOj
	P
X-Received: by 2002:a05:622a:e413:10b0:55c:4ffd:df8b with SMTP id d75a77b69052e-55d6fcabd6bmr530108341cf.8.1796235188990;
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm354817226d6.39.2026.12.02.10.13.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] vsock/virtio: wait for EOM before reporting SEQPACKET readable
Date: Wed,  2 Dec 2026 13:13:07 -0500
Message-ID: <20261202181307.73934-1-bugs@stellman-greene.com>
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

virtio_transport_notify_poll_in() compares queued bytes with the
receive low-water mark for every socket type, but SEQPACKET recv() only
returns a message once its EOM packet has arrived. When only the first
packet of a message larger than 64 KiB is queued, poll() and epoll
report the socket readable and a nonblocking recv() returns EAGAIN.

Use the completed-message count for SEQPACKET, as recv() does. An
incomplete message is no longer reported readable, and SO_RCVLOWAT no
longer affects SEQPACKET poll.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 693c2e04e3f1 (7.4.0-rc5) in arm64 QEMU with KASAN
over vsock loopback, with a test-only three-second delay after the
first packet: before the fix poll() and epoll reported the socket
readable while recv() returned EAGAIN, and with the fix they didn't.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/vmw_vsock/virtio_transport_common.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..d659986bb48b 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,11 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	/* A SEQPACKET message is readable only after its EOM packet arrives. */
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
-- 
2.53.0

