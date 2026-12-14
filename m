Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246753;
	b=I+yEXvxczBrPgpO301t0BXyqK1Zz65IEEhiwWQZDVvvQ34+6/7AB/I6Vo+XsSBw53cnj
	 3HBsHmGofO0pjNVwkaz7O6MjU6EMOr1oH4xuLh9J5FdIsdeCep16/RPO+i0GEFSn7ym/+
	 5bEr3Urg0pfG0uOx8UV1+AIlUKtN2QFw+AzcAVKv1p+i9qlF6IWgxruTzn5XnV5ogNPd+
	 Ym8u+uB8pqj1pfss7AyB2TvW2Y5K7YDhMqnReazaSFmsTg7oGUs1Cd5UFl6IfxGSody9z
	 5+44ZvfWcYJUwevIEsDi7dpg3weRGleVl952eXeUHukgZc+2kvPoR1PmIa0oA6BBPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246753;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Mutt-Fcc;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=ogv2apbq5gp96e0UW7A9AJ+rmgfpKyAfzQYfBtdQCsCcXkeLd9OMakEZ1qLzFvJPhFs0
	 apwTbsL09Ww/r41kAeSz/mu4mtdVeBrLxjs1VvNj1OvFNEJRK5PIXPuSt3yCRqHj1X93p
	 VpZ7mwo2rTu+TW0fPqSbB7Qbfpp4n6VBtKD3Yvl2uEdEiv+EetJdX1PTCTsW7ndmyIJf3
	 Rb0l8DAZv09NfGx08QovUNGUvlfYk7i9l12Da1QdD0Zg/nRHTTPr1BiFSIcVplkCD7VrI
	 BzK9reutrkJzUdbIvKd8bEK9Yp6/yYC8g1hHw7Jryqn6NwKfZ6LMT4M2X988xnUq5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRyO5p5Q;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9F7606A6AC
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 11:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9F7606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRyO5p5Q;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246749;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=eRyO5p5Qk/evYs2zrDuNVhdI8r9VqBDKPBAsRVnIu2EWgJgwZLWdH8XxmnmBS444QOJF9z
	2kUf+G8E4OstbZ5aZ0YF18G2VwyRDRGrx9MLsycGm6aObtxhQFIIrjMlSlG3VXNVZvn64H
	hwNhq/Uy999fJaKHfTiJXGk9ipr0gkM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-385-p6xUZMfwMKmU6szROQf3vg-1; Mon, 14 Dec 2026 11:12:28 +0000
X-MC-Unique: p6xUZMfwMKmU6szROQf3vg-1
X-Mimecast-MFC-AGG-ID: p6xUZMfwMKmU6szROQf3vg_1797246747
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so29293625e9.0
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 03:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246747; x=1797851547; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=WFWSasFtdYN04E9bHZVlqYYZgfhwkFjhXmI4PiE0+GLzg5D9nbT4zPWD+xYF8FR729
         Kotoh8uvFGGwhCIexE8/+FamI/dOzM7gsVcUaNNaBIv6L7zzR4LD/yif9XP6YNtrL81D
         2PEO0rAKfmCg9lbFY3HxW7V56F7DE7QEPBUxIWsdDQ1FJ/FK3mT3KozPV0QSs2Pxp2pb
         HGCQRV9JxVw8haklhEC4Z87OSZHcPnE0gCRqE5ZKDI++JouoOK+2FxB7ggvDm6ntXElJ
         oLgARMshIHA9XPSwlNyjgG6wexRNwaWMkCmzCKRP5xI/a0B9lw0Q9A8yFkCFOJ8yj+sf
         2mVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246747; x=1797851547;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=XKi9Jp7kFpOvbW9dwdTtjS2rIP+WKWDjV+7PTv0o4fPfc1mSM8vOR6zp6iOuBomUEr
         0rn/87WZDWBCIYz0VF9elPW0bz5iWz7WsN+raIhKQJ2uvDBlS09uWezskbYSHkbP4uNc
         J5GivvqTnCf2ByePmm6FV5+Sl0KBoK0ST7B/FuRkmT+BOm1C/YAl7f3+HdtaOcWC5uHY
         d6Tktn9gdvdVT5/xBLYgtrHwJRa/UJYzyrbt2FVUkzROfVptSkWoDHe8rwk0Ozan8SUQ
         hQGvDnUVlk1tOhtd54KpS7DqE7HblUtnrrTlf+A3L3rnbIO21ssECswbl6NSoAsGx4us
         AjLQ==
X-Gm-Message-State: APuU4Z/kORgwoU36tTsrE38ztKILSzP2zTX2AB75KdsangUtj09O0GKr
	YtUqng7Dn36zON0N651LhbkQSFhovvh4ho3nHFI3SFLc7L6aFjhpy3PtmVw19/ZZZLJF2NyvztQ
	1HIIEcklFETJRdNJiYtaDcE7PDneRmudrQd75n4XPgGUh08SyrfjDVg==
X-Gm-Gg: AZFdTZcBFdRTurlx4cqp8QKuLOXVH3BPVQJBF6YqIh4EtWeLUr/uaXpWNYGyyF6PPi2
	sWakYzddffw+khSXuPKIflPDbT+n7bUNyrp/T6kJK3nxDQsj7Eet9cMbz/96i8N0BadMhZfazyA
	puP5WiARpwgr04L2JGdySFYcFqNqG2nROD1Q9fogI9Pps4men8Ons7pSPj2CBkviOncdJXe82pN
	8UG4zRZ3BSsUOlZwH/4afCn+DiNj+uzuCxd23F2TfQrc9pd6d/kfoGazA+aLg0zDH1gv49hPoO3
	sZ7GwyohmhPcILwpmVnZm67hfI6WKaAvqORSgXbrKBQRFl43283TT8c/P7oOlnmzFARnvWwsIaE
	b6Ri/mShFfLnZa9cSzK0HVgOaqKBOTQ+tgUIbyP5sfQ==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112516675e9.34.1797246746822;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112515995e9.34.1797246746239;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm250420455e9.6.2026.12.14.03.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 06:12:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	alexander.h.duyck@linux.intel.com, dtatulea@nvidia.com,
	eperezma@redhat.com, fangxy@xiaopeng.com, hruben@meta.com,
	ljs@kernel.org, longpareto@gmail.com, mst@redhat.com,
	ndokutovich@gmail.com, nikolai@kalinidze.me, oss.patchbox@gmail.com,
	raoxu@uniontech.com, stable@vger.kernel.org, vladimir@dfb.sh,
	xiongweimin@kylinos.cn
Subject: [GIT PULL] vhost,vdpa,virtio: fixes
Message-ID: <20261214061223-mutt-send-email-mst@kernel.org>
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

The following changes since commit 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 4d74498026f88e542cee8d8f95d6dacd8815e03c:

  nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails (2026-12-04 10:41:36 -0500)

----------------------------------------------------------------
vhost,vdpa,virtio: fixes

A bunch of vdpa fixes, in particular for a regression that made it in
-rc. Pls a couple of fixes for very old vhost/virtio bugs, but
the fixes themselves seem rather obvious.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Michael S. Tsirkin (2):
      virtio_ring: add virtqueue_enable_cb_delayed_max
      virtio_balloon: submit reported pages as individual buffers

Nikolai Dokutovich (1):
      vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Xu Rao (1):
      vhost/net: Fix receive queue test in busy poll

Yuho Choi (1):
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails

chenglong ma (2):
      vduse: reject imports backed by VDUSE domain files
      vduse: don't set VM_IO on the domain file mapping

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap

 drivers/nvdimm/virtio_pmem.c         |   1 +
 drivers/vdpa/mlx5/core/mlx5_vdpa.h   |   2 +-
 drivers/vdpa/mlx5/core/mr.c          |  23 ++++++-
 drivers/vdpa/mlx5/net/mlx5_vnet.c    |  18 +++--
 drivers/vdpa/vdpa_user/iova_domain.c |   4 +-
 drivers/vhost/net.c                  |   2 +-
 drivers/vhost/vdpa.c                 |   5 +-
 drivers/virtio/virtio_balloon.c      |  59 ++++++++++++----
 drivers/virtio/virtio_ring.c         | 127 +++++++++++++++++++++++++++++++++++
 include/linux/virtio.h               |   2 +
 include/uapi/linux/vduse.h           |   6 +-
 11 files changed, 222 insertions(+), 27 deletions(-)
