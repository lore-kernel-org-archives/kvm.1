Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667508;
	b=ccYDL6/of4AQFkkb+WokIUxReI+nQg9xytclFTnxuoM4vjNVGnRk4yD5n7366u3MFX55
	 M/sLysHLY9L11MDH+50JAiFw4gGMZUS7aTfpTH0NFpqKsknjLVePkqhgss2zv06M6YB+F
	 3JzXenO8iqPkI9G8SNquAmk97p2E2dD+8Qb9kTMVLaVTI/M76XYckWQHh8tTg5EdcALdZ
	 vdUryDVscOagxt5AP95z7egS8NoJDjBc4tQD84R1JCl4maYei4bPmmJMd+CeerkvlSQst
	 6QIJMTf+2WpPqTHZeRCK7/u27q4RNSIQIXoP7XRFBXyKdU1o2C5rHemZDmps1HCszMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667508;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Mutt-Fcc;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=Wa5Q6AExJaQpLZJhVVXiBkf/4KxbcXs1p4dawxuF9x3Ds+MybkQmYCEpb5DRuamxiQm+
	 GdIEp06cArktaqw6OEQ51AkU97VHoHp7LKysQwa3h5FTS6TK/y6whJkP6f7WDZK8jpbVp
	 kKeKScYYbmlKLQFydOFjWZJTRDU2aeiNuSY9ovcXUVQwwL8FD6/GYlddMy6cqBJwqIwev
	 yxyjLS3Cg3Mzp89EzeofQBkTNLK+iXcNg5qkBO3i+QuWqr6ZktWNETMZv/0LoQpov4C1m
	 XzO5dhsebFfMBFx8wrjqmsdVzbsPQrcMYnKu7Z5bg5EoQSS21EEUhagO/FTKQA/WwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3lCv+jk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EWx1gqZP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D74606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 21:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3lCv+jk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EWx1gqZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798667506;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=I3lCv+jkxeTA049y80cx4UYuR/l8aRDyh99p+CffNq3f+RgIscEDY5HCs0Nw6gURWhS6BW
	XzmRUCiduniV3W4Oyu4n/1gogiPizuXUrBPZpqNONI7x+ZN5fDZtFJlQHqE0EAtRH8+ueB
	A0NYCFZabZ0qwyFDMcVXT7Uj36gG8os=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-479-JJE1gqC8NYaZ2yulbW7P1g-1; Wed, 30 Dec 2026 21:51:44 +0000
X-MC-Unique: JJE1gqC8NYaZ2yulbW7P1g-1
X-Mimecast-MFC-AGG-ID: JJE1gqC8NYaZ2yulbW7P1g_1798667504
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f1420ef40dso3356873f8f.3
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 13:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798667503; x=1799272303; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
        b=EWx1gqZPIywe35RtPeqiUIFe1StyMO7eEA5lea7NBmDwo5Os9iBQfYT5ANZELZPcFk
         YtgmsefjyV5eBFebO9n2nrwJujmbNReAKpx6bBfvOyeKbFEkIVxcHKXU9ApTW9nUZTIQ
         Qc6uOSqHsHTusIZ92UXpqYjGFkDE1T8A0uYWsM49xBLKkZkl+nmnlzCWHWeUVO36lVH0
         qlwz+2hODY5Ta0suigSDrNsVHPDOBhjDIbRwErwSGLFkmm3gwSDZBNnMnLvlbjPuygFN
         QPIyIKg+mDhpshIpvur6uUTU/9/kkee1tkLt9CyNAJi2yxO9wVl6O2QUtLTsmU5kADaG
         4Qsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667503; x=1799272303;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
        b=NNY/uUF3NUjO5XONk/Se/G+HMRAX5baR23nldvOZ7NvwjlCEfyY9XF+SOX4JhstFbU
         lGMLpF8a7bCZb+ugnr7UTwnfBcgs1dU//4e2QR8ItH9aIBk/4/sIvAwXKQ67IvrvO2mA
         mGf/z6+Ix0C9uhQHbyYCIShWTgHiBCXZrHE68FIwHVnOYN3/5q5w8/V7SKp6ZAS9SVul
         awmAv6vO5EB/QkzBLHDWlx91sRbWc2acTnmPpckbc0Si1TPMTv1jk+3zQ5VUQxsfVucq
         ABYQMhsEwPYHVL6TCC47yMPXVg+x4YD1TOaNrVRa7szauGRJPV62+YB+vRKosndjj4QX
         e7gA==
X-Gm-Message-State: AB4q+uHYev9DJr8MEF5Hb2YGDLQ0G96TezZQ3oh3S1JyroGFuycR+h/6
	Q5QVrIcZlfLYnlwgoeT7UrB9kLOu6BK7b0MKbrU+MwhblLbAPskV8Z2ttFcM6ppsaFL1n828yBL
	1j/8Pk2pMDyVWVn6YXVhhb2W0Rn4J1QauU6L9C6XWMkw+rJmD+H1CAw==
X-Gm-Gg: AZFdTZcj6mJN4AjeEpDX8HEKlkG0r1zxgVo4eEUZpAlbnFKtYOU9xMx49OiKXZLlqwr
	gvoPaOmfjhpAKl2D2XUEaz5IiVh3xNWMtqfCnpyyvA+sD0cw82Ldr05iBmPRzVdC3IH9LB95vFO
	RUP2nzRKbCYwKtMTe5Ay9aV+67an1xq4X6L330rhSlb0nCm7A8QSnJOT+tDjVl5pTB51kn+PAhz
	bFZIbUfvrpcSwzB4ZRw3emOg/wlQJu7ke1ZtSZE4eR8z4O6QNoZj28gkrvKHZUGLl/QQLOAe+EB
	AKsFSX9KaNSy5yTeXkg3twckMq247PBcygMIQapVpDBK+WYy1Y4/DmPZedw+StfbN7oFYDc2DS9
	LujT3GC1vs1K0Vk6GUIImDKE7yVe5ZVDE2KvXwL1fCHEBMB3iwGBZ
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304707f8f.57.1798667503427;
        Wed, 30 Dec 2026 13:51:43 -0800 (PST)
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304681f8f.57.1798667502902;
        Wed, 30 Dec 2026 13:51:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm66941988f8f.27.2026.12.30.13.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:51:41 -0800 (PST)
Date: Wed, 30 Dec 2026 16:51:38 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL v2] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230165138-mutt-send-email-mst@kernel.org>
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
X-Mutt-Fcc: =sent

Fixed up the missing chunks in 
      vhost: account the per-device kernel allocations to memcg
as pointed out by Linus.

Otherwise the same as v1.


The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 17761b73b318d3d4b512ec6bc22dd7199bdfe1f2:

  virtio_blk: validate zone append sector from device (2026-12-30 16:33:21 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, memcg accounting

We now correctly account the vhost kernel memory allocations to memcg,
which is the right thing to do, but of course there's always a
small risk of some misconfigured userspace somewhere breaking.

Besides, just a bunch of small fixes all over the place.  Nothing stands
out much.

Testing a bunch more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Guikun Yang (1):
      vhost/net: initialize the whole negotiated RX vnet header

Hyokyung Kim (1):
      virtio_blk: validate zone append sector from device

Jia Jia (1):
      virtio: console: fix use-after-free after failed restore

Peng Hao (2):
      vhost-net: free the zerocopy ubufs reference when a vq is reset
      vhost-net: return the descriptors of a failed TX batch

Stjepan Poljak (1):
      virtio: Remove debugfs entries when device_add() fails

Tao Cui (1):
      vhost: account the per-device kernel allocations to memcg

Yehyeong Lee (1):
      iommu/virtio: bound the probe-property walk to the probe buffer

Yuho Choi (1):
      vhost-scsi: do not validate vrings during endpoint teardown

 drivers/block/virtio_blk.c    | 65 +++++++++++++++++++++++++++++++++----------
 drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++------
 drivers/iommu/virtio-iommu.c  | 13 +++++----
 drivers/vhost/net.c           | 49 ++++++++++++++++++++++----------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/vhost/vhost.c         | 17 +++++++----
 drivers/vhost/vsock.c         |  5 ++--
 drivers/virtio/virtio.c       |  5 ++--
 9 files changed, 173 insertions(+), 77 deletions(-)
