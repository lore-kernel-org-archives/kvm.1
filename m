Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053818;
	b=qUCQkOFAbNWd35mZxc7lpuMG/Bc2sTMWoYb/bDuP1eB/GMYTrGmNLupulLpj3N4Yx8Le
	 4cw7aQu/MCK68GnDai808rxTT6Q3HifNJv6+SVOA+fnFcYyzYDPoc8o+C1ohIAtpq8TOg
	 isOPO0FIPfuVfbLBMQ24ZgGs3IXPaXAHkQ1HjDxsfi6eSptqFBywt1dbFaT9URQ2yewNM
	 4WnL+AdEcU5d2EplTYBnqgneiF3fG/ortuv2FRElq1081qzp6by6SM7ElvQS6JdJNDb+F
	 kvlo1S78nNfW73bBQ/C1Y40tToyybmj91NLC17hA5jKR1+4LKNpdAm6It8Ma4/C3iKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053818;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Mutt-Fcc;
	bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
	b=Vwfv2pZ3UBxXT/S+GumuI4gKF2CkqSNIDWkPDtoCsBbx0TJAFebVp/zNKX6HPkyLmQ2d
	 gDoNLku7sPV1TsWiEaf+zPwDSEFgXxzHPgp4eJn9IO69JCr/5sJQNS2BUGBfLuag6nWwA
	 dirfP4WXIA4uNlKVoCVUQRN2MegQwB7Cg3QIWPBcpkkHMw5ccPFra6DBIBAx3HLJgzwfO
	 zmuLagGJTjutRE6yqXSeRrPqzLKHqgUgpoSc39VT2++2lZujQACBYzY7HNyVj8EgwMGqr
	 24gqy8RbO9bdimwUwzzmo13fhUbNna916diTUzBk69IdSnm/ssCp0NUw1zy4g0gH62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FLtMPwcP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="d7/F+J+t";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A164E606A32C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 15:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A164E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FLtMPwcP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d7/F+J+t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796053817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
	b=FLtMPwcPjg/dreYTbxt5FA/GwZ3gpFNWDI30A2H7OSkqu7ZOOsFf742vq3rjQi+g2qDrp0
	hj6OSQ1zrwPqElgfvOm59yptaX26JZY6RsdzBFAfWw1jEVDeYHltqyCu3kV5YVOWYfZqUo
	qKG9kpJMeTMlGYRc147ufBkoMPUq9+4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-324-8WcJKitcOV2XZ5VF8NA81w-1; Mon, 30 Nov 2026 15:50:14 +0000
X-MC-Unique: 8WcJKitcOV2XZ5VF8NA81w-1
X-Mimecast-MFC-AGG-ID: 8WcJKitcOV2XZ5VF8NA81w_1796053813
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso70188975e9.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 07:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796053813; x=1796658613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
        b=d7/F+J+tLjPQWJEOg4NNCudjTMzE+DCxVpiwOlLUk9n6oJPNhtrGLsE9LKfsYdeaob
         fS4UjtGebOo5PN6ynCeeGLc6/fFRdZLDO8lpYgiJYMhEoMMhiXn7NPk+HFT7Z+T74c+W
         NuzQhPPuzFvO3Rb4+f7NCXiX4LMQ7ppPo6BQaofH9EOGVVEjS3ru3FGl0TSPvClzs5+R
         RYkUIUeljRegvBYh31OK/s+fPBbpULDiMfJYPoUQ0y63RXRXUGYzaFpp38uFS/3Tl2IO
         jqc+Fip6sn0RsfyUbH4xbUe2XX2aTteC7zoX78kpxfVWkFErLOZYsIKL208ByjdAwzKR
         eQog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053813; x=1796658613;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
        b=kzrGVncp29lJwcivvAqrx9pVgP7703/oua68dm7ARtDjYnDAoKGmGHlbU2nZoLIhEx
         deOhudShUyViqKe78khRAaKERE2rSxOZiQdO8hwBT563LZEpVs3VdYIScgPZ6v+paauJ
         177aoKfx6QVWmuJ65C+9fdXgstkSZjZOTfX7NrimaEWxKZNDdwkzIwCfz52IJ+I/aK7E
         OsuoGK9c4kzs3iPVG5ASx0qPPSpdYo1ldToeUuAZ2OhYxoZuEtfTLRhegIiD3XLVBzV7
         daprBD/fxFwflP0yEqXlZ6EN46XR3v4aQ0oYiBoKwAD7c4HUgTBcy8yrSGWVgRlp0fhs
         Yd0Q==
X-Gm-Message-State: APuU4Z9me9aQ3HwrpcPzVUNFwejGZHdyAGkVSAl3H3BrXoeKe3pKFwBj
	e2uykt3D0/uP+D9hGRxj7YXzlaIsMJ/jGfdAKu4Iin2qVZjsVuYV0LB3+hmKwPKBD8OdHgIuxI0
	gTsjbHu18iM4MxT2ex/FZPNiRML55kqOwAr27VFB8IFp0Oik/ZNQIJw==
X-Gm-Gg: AZFdTZdcWB5cF1ELlUM1ZYwK9HZYque6jxKmz9LgrK6RI+avVoxxqP9RrqTPmOrBARc
	bj7+t5kFGFZ0AjRUdj9MRGLFhm9QTVPYgGaJhENcVEcHKvrPxH9WJz/AqDhOAKgFEK0Ib3qyT1b
	KnONnKDrPSBF8BtLcWo0HTawy4vg9k+rghgC5auQ6g5thUZ7t3GaQ+l6QT8x4fVr5ewX47SIsBo
	twz9TPYMe8iQTd6zh8htCY5RMBeJo8SwolA3aj6fMvU53SR6sgIFhZrRvZGpsDdobksq4cTsjTu
	o0Bj5LHOGdeP5Ov5amkcfnL5qrk/c0mNjioWSebVRbHYMBFH36URCA4iEKEndRSHy9AHsgeEIdp
	VWqyJDA1mjX7XkyNd/qn1a4grOFxi3Yybqz1ijJPQhVY=
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr721179925e9.21.1796053812687;
        Mon, 30 Nov 2026 07:50:12 -0800 (PST)
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr721178925e9.21.1796053811930;
        Mon, 30 Nov 2026 07:50:11 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm642178935e9.0.2026.11.30.07.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:50:11 -0800 (PST)
Date: Mon, 30 Nov 2026 10:50:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com,
	francesco@valla.it, gubin@cmss.chinamobile.com,
	jasowangio@gmail.com, jhubbard@nvidia.com,
	karthiproffesional@gmail.com, michael.christie@oracle.com,
	mst@redhat.com, oss.patchbox@gmail.com, sashiko-bot@kernel.org,
	shakeel.butt@linux.dev, shunsheng1218@gmail.com,
	stjepan.poljak@gmail.com,
	syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com,
	u.kleine-koenig@baylibre.com, virtualization@lists.linux.dev,
	yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com,
	zhaoguohan@kylinos.cn
Subject: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <20261130105008-mutt-send-email-mst@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Mutt-Fcc: =sent

Sadly, a bunch of issues still left. Working on testing and merging.
Notably vduse is still borken, and v3 of a fix just landed in my
inbox today (/facepalm). Doesn't seem prudent to rush it in, though.


The following changes since commit 5570a998b884c988dbe105430d7e2d8e9411e37e:

  vhost: split out-of-order used ring batches at every wrap (2026-11-12 07:44:36 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to b31ad78b6fc87209556621f615020fc02390f005:

  virtio: Release the OF node when unregistering the device (2026-11-30 10:39:43 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, tests

Just a bunch of small fixes all over the place.  Nothing stands out
much.

A new test in tools - given we had a bunch of issues around logging
discovered recently, seems prudent to just include it.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Aamir Ahmed (1):
      vhost: Run TIF_NOTIFY_RESUME work in the vhost_task loop

Gu Bin (2):
      tools/virtio/virtio-trace: fix swapped read/write label in path error
      tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Karthikeyan KS (1):
      vhost-scsi: use FOLL_PIN for DMA page pinning

Khan Zhao (1):
      tools/virtio: add a vhost dirty log test

Michael S. Tsirkin (1):
      vhost: set dirty log bits without pinning pages on x86

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Stjepan Poljak (3):
      virtio_ring: return an error pointer from vring_create_virtqueue()
      virtio_ring: reject a split ring size that is not a power of two again
      tools/virtio: vringh_test: check that a split ring must be a power of two

Uwe Kleine-König (The Capable Hub) (1):
      virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

Yaohan Li (2):
      virtio_console: defer HVC polling out of the virtqueue callback
      vhost: synchronize worker freeing on vhost-net teardown

Yige Jiang (1):
      virtio: Release the OF node when unregistering the device

Yuho Choi (2):
      virtio-mem: only mark the device ready in kdump mode with vmcore support
      vdpa/mlx5: Don't free QP buffers if destroying the QP fails

 arch/um/drivers/virtio_uml.c            |   4 +-
 arch/x86/include/asm/uaccess.h          |  23 ++
 drivers/char/virtio_console.c           |   9 +-
 drivers/s390/virtio/virtio_ccw.c        |   5 +-
 drivers/vdpa/mlx5/net/mlx5_vnet.c       |  10 +-
 drivers/vhost/net.c                     |   4 +-
 drivers/vhost/scsi.c                    |  50 ++--
 drivers/vhost/vhost.c                   |   7 +
 drivers/virtio/virtio.c                 |   4 +-
 drivers/virtio/virtio_balloon.c         |  22 +-
 drivers/virtio/virtio_mem.c             |   2 +-
 drivers/virtio/virtio_mmio.c            |   4 +-
 drivers/virtio/virtio_pci_legacy.c      |   4 +-
 drivers/virtio/virtio_pci_modern.c      |   4 +-
 drivers/virtio/virtio_ring.c            |  19 +-
 drivers/virtio/virtio_vdpa.c            |   4 +-
 include/linux/virtio_pci_legacy.h       |   2 +-
 include/linux/virtio_ring.h             |   6 +-
 kernel/vhost_task.c                     |   9 +
 tools/virtio/.gitignore                 |   1 +
 tools/virtio/Makefile                   |   7 +-
 tools/virtio/vhost_log_test.c           | 432 ++++++++++++++++++++++++++++++++
 tools/virtio/vhost_log_test.rst         |  61 +++++
 tools/virtio/virtio-trace/trace-agent.c |   2 +-
 tools/virtio/virtio_test.c              |   2 +-
 tools/virtio/vringh_test.c              |  11 +
 26 files changed, 657 insertions(+), 51 deletions(-)
 create mode 100644 tools/virtio/vhost_log_test.c
 create mode 100644 tools/virtio/vhost_log_test.rst
