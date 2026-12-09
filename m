Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841352;
	b=FuH/bZLMyudrgSV6bTxoDPi68NeSpmBvTO3t3pkYGY4jNRGDxENotk7jWVggX98uQIPR
	 lbPkfT+MWMlwLQ+N3tMhjgl5e6uU0My0lLcSEGmNMT5A228SZJl/9BvdhfF/mtxWLz8ZB
	 uHqm0Pea5IJvXxGN+DWV+vwU1mhe3tNiTJiixs/UXpEHuoxJuXYnMm9QwbT3vHG8bXEU0
	 IIsy74k+XcEbUBed13G/E9W6KOpANEcCWrhmQRwtAXLomyO58QKkYFyIGsTJRn+N7jduU
	 0TvwEiUORiNB3LZIGs5UkpEfOGAFP5vm1pJu8Tdq47LF+4Zqw0q8tE30O4sjtGh+rHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
	b=Bbjkuq2FbvjbzRBkVd+BKUlLU9ni3McqIxuZNXWM/gws0ocb/eY1hJ37H6zIAfgNrpSQ
	 CHCmgoW2zBoxRJjRsm30VzOp+SGXwe9kHXsQYq5zD9SpFXBhfsFTnJH0yZxN085wiLLjs
	 NykGd9ed9D4f3TelwxuAN8nA07VW2WCP+F02llJJONZKL+KLq/NSMVWtQBAGwMenhLe5Y
	 OdzzwU75nzTptpWJCQT88nYuWjqFdN09QHKQ+sDYi8KKrwcrHX1fUNayswRWDoe28Pm4y
	 KR3b7MDAExDXAB3GihHqGVlCNClEfc9jIxitrMBCIHzuUtWQSbDv0had5S+FTS5FbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EYiwD6NK;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71A0606A323
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 18:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71A0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EYiwD6NK
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-51f2e9e6987so96700b6e.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 10:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841351; x=1797446151; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
        b=EYiwD6NKDYh2u5s7Y/flbh2Ews8cMQXwsmhRZihYYm6AvFtFzptMe+z0vBb/eGv0bw
         dxCSHMDgtRgjKneJIEDXswpqK0wxL9CJxo6tuo0O7AcfGN2Tp5BqLQrn4ZYKceEj1mX2
         SiGASoRo/7UMjC6QNxU1jXSe7UfwFg1BGx6Dxu58xII5kYOGgMF8GEyG2Pl/MU4Hmna+
         DC3JzTRKFm/LvDhUQrScy0UT83HTwbip6nvTSdMia4l0lE68MYsBmKB4A+gJMpL2DVoQ
         U05H+AklrKPq1EZix9R8TfYEMcXG8tIjbgA4/6Jqjfhlf8+jB2+0zaNGFG/IE/Jx3tVy
         PIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841351; x=1797446151;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DPiFQfS/m5NYF8VLC7ghazRjX87ro0qFE7L3ZP6CxX4=;
        b=wRQmM0GkkZfoaVLO1PsFzOJ1U5aCo8BDLwTKg3VgDHsscuvJZsHEW7lXiwXATGQN9p
         Jddbi7Rc3cQuu4AFP9+VZ7DeCUkbyGwQJyl3VmyVIY1VgJKYj7O8CX3b7PNSSrgip1u6
         qbCWmTYcwksClP222Mlu14/udmEKSSXnIMZqWKCLENi5nEr99EPRdK0TmPR/DWBf3NA5
         EBQ42wuHi+5M5wNciRPEou52U18UvBlTZWRjdX89mvOVT2LMIQktNCYi6OYlSDCUjwmh
         POQAMw05NCFhJxf4hDDPH/PAvXjEF3RvFzlpHExGHE8OiRm27C+1A7vXDq1pGg/Ghcs3
         5GNA==
X-Forwarded-Encrypted: i=1; AL+hErHKs6sfAAgX43dYMV9eIRo3GUG23RmWT34g8s9QYunQFHkyU2KtTDsHaPb4xtXGEMHVqVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YkvFnJkEfZLjaBQQohBfkaytJRXTjJ95t6BN7xhpugQsiOxy0
	NgfkmWaQvFGO1FiraJ3qFXCL4Xd/+d2ZK1Ec7IynKOgN4O+GzWFE+Fa3JTv3IrOOdlU=
X-Gm-Gg: AZFdTZcplNO8r265BN/iDnkvr57P71S3ixvFMdLK2v06/2kF7F6siWlUNIqhFGrdYlY
	DGAKd7O+VtlUgrk3hH2ZmLz4LyV3QjmUwEKPxjIT8lZGsovCUoC0/yMla3B1uo6PsYWkrEJ+ZL7
	lKuSVmEeUMwGkZIlh9T8AdhbCfF2ufZ0FARsjZ0TK1/N/raCpOcd4MPKttrVjfOKx9liqYgF4/B
	Nywy36VgCu7b+uP4SH++3qYM8foMPMQj4PgipNKnmDrDu8UlEGjYYhkOs/ZTMmkfuOYijh7Kz0u
	XOTbOHh3sIElYq5nHO+btn3ESvFBPIRTnLyVGpbcFn8f7Om+LaGNYG06WZ/vp4TDYnkBfMy548D
	xGOXh20nZpzQNl25vkWMQf1h/h1JpqPtORpsZj6sOZuSRM3fQ5yYnUC4iNPYN9jFjf+BBjUD35o
	va1PAr6d1PTSNKwb4GrEI4VVCaAzcsvL5fyO2K/qypU1vN0chK63L+G9pBve261oKGsYZMiZaQI
	1aFQGV4oj2O0va+fNPw6Jh8IZA7UCMRFwTcKoqXA5LSTz7jP4uzveOc3KRhOnU+O3vbjm5DSXLh
	17e5I2kVw3t9BFzIsYj3G2wHH4KjVdgxik7OO0qVWcU2tPKZtzISDwpER94UGHNOPSyjHZ8crM5
	Tr8X3GbjLPxQnISYmF7xwH8S0PWPbHDUk5E8oAdlfGA5KYXWMZeSwGFH2r1gfKWj5LUOf
X-Received: by 2002:a05:6808:3190:b0:55b:f88d:6e8e with SMTP id 5614622812f47-57faac536cbmr295277b6e.11.1796841350788;
        Wed, 09 Dec 2026 10:35:50 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/5] vhost, vduse: honor IOCB_NOWAIT
Date: Wed, 09 Dec 2026 11:35:48 -0700
Message-Id: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU2ZkAKuvIdhUdtRRkxr2lo1h
 LtbcO3yJe+/P0OkwBThUM0QKHNk7wrgrgIzanclwbYwoERVo2yF8y/NSeTRxyQao1rqtKauQSi
 TR6ALv7fcafhxfJ5vZNLaWI2RY/Lhs/3levX+pHMtpEDsbdNrRaqVx4mCo/veTjAsy/IFnPG9U
 LoAAAA=
X-Change-ID: 20261207-nowait-vhost-4c67e8aae842
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

vhost-net and vhost-vsock IOTLB message reads and vduse request reads
only look at O_NONBLOCK when deciding whether to wait. Treat
IOCB_NOWAIT the same way and set FMODE_NOWAIT on the device files, so
RWF_NOWAIT works and io_uring can attempt these reads inline rather
than handing each one to io-wq.

FMODE_NOWAIT covers writes as well. Patch 1 fixes poll never reporting
the vhost IOTLB file as writable, which on its own keeps an io_uring
write to it from ever completing. Patch 2 lets an IOTLB message write
be done without waiting for the device and vq locks, and patches 3 and
4 then honor IOCB_NOWAIT for both directions. A vduse write doesn't
wait for anything as it is.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- New patch 1: report EPOLLOUT for the vhost IOTLB file
- New patch 2: IOTLB message writes can be done with trylocks
- vhost-net, vhost-vsock: honor IOCB_NOWAIT for writes too, rather than
  have an IOCB_NOWAIT write wait for the device and vq locks (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk

---
Jens Axboe (5):
      vhost: report the IOTLB file as writable in poll
      vhost: let an IOTLB message write be done without waiting
      vhost-net: honor IOCB_NOWAIT for IOTLB messages
      vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
      vduse: honor IOCB_NOWAIT when reading requests

 drivers/vdpa/vdpa_user/vduse_dev.c |  4 +++-
 drivers/vhost/net.c                |  6 ++++--
 drivers/vhost/vdpa.c               |  2 +-
 drivers/vhost/vhost.c              | 42 +++++++++++++++++++++++++++++++-------
 drivers/vhost/vhost.h              |  2 +-
 drivers/vhost/vsock.c              |  6 ++++--
 6 files changed, 48 insertions(+), 14 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-vhost-4c67e8aae842

Best regards,
--  
Jens Axboe

