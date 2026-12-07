Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679218;
	b=ks1qNunv5svAyygLdY2lUXydcKZxqR7OLTzNWkhmczODAumrfqgWJofzIhPtZpnbd/MF
	 sVGm8pxZN0rW3v4oQaM+LQg09dCk3F9zoY/pFOntO8eZI+kqpgP63dXT69wINT9JVPDuC
	 qetzit/MWfjAB/Ilq/ZQzwLLHb8hAhII0RxGP1t0uC7l6ulpFOMp/Z5QshGfiRYrh7mBZ
	 f0pi6uP+kNHY3SsC+x4vEb4iENyE1rC0ekcRplB/lMcWoce8R1lS7m1BdhF9ByfnbImN5
	 /rsqweQH+d6kYLe9V/EEDjl9ij0iWODuEoCwmu5UASqoJLq1qVUoJC2h6g9QZIWIM0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
	b=JGXKPpQyxvvxp3YuY2a3i1juTuUqtLjMhN08QXbPaQgZXCt8QdcqSS4zUJuq4NDDvmH3
	 Sh882rRyrk/v/mjA7PI7mOMpdg5D+H4wbcJ5ePwOIPT0u9vzo+aW2Qwq46mNMMCH92trM
	 A1nawkCPPUY9VXFaZhzD6Ly2bbPrUmueCYbQX7NS/AkiUFjjm93A3fBd5SqMpCzMoOmbl
	 n/MGP6KHVX0f7ycT/YtHHPL2zDJJaFHIq+8i8uqWuuo0VmY7xouflENE89OV/kvx1Jjsv
	 DJI6q37ehgDq8D2XPh7+bo3fDrtP8HPJMXU5Wn7azg6QQXvnLwNyi84itFEq3kKTchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=smG3mJMD;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E80606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 21:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=smG3mJMD
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so400888c88.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 13:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679217; x=1797284017; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
        b=smG3mJMDIJgo0fv2gEPgQ1N5x46ASaAH8P7DedJfFMpynr8FmXH+B9rpbQ73xI10w1
         IixlHX58DEageCZd5wBrLoN78EZoBetcJU5QjYZ682VGrRvUQRRr7lhU4s1QqF8B1p6s
         PuDTHaYcu21bb4siGZKF36+0r34r6HOaqaqyT8YNXuDZLysP93p4GxkcpGvA3HIEzkTp
         09U+dGwvvw3Hlvo1rG051hC7KOjzE5EY9F4KjvF27TjVlLC2Q1IKGfejk/IkMxCopWfu
         sm3GAQxV3V8oYkGTEP5Qp1w/J6/EAC6lJj3O9ldAR8RcoSvKg3y0RMlSADjo2tcdDnxr
         Ksgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679217; x=1797284017;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PRSqERaGlOXHtwOkdRCoh2cYP/CSSTcLilhWuyrqJoE=;
        b=RLQKMe4v/087/Ldjm0l8V5jQQi74mTBwsMuFVYuwaxRUlYRG1PpFShw+iNHiBRFr1a
         wUIFQq9AE6peoqQ3cJuXVbBFeaMe5EyW3MNzMh2LNAGgVEsA9E+taisEaYIUggWQSNN0
         GvNwAAMD8JltsgZUsn+WiHoD4B8q2La/phroXXb+Yusv4FVcOKn3pflqoLYe8pBbEF6p
         yUOBECp8aH5BsWaDYqXA+QywPVcn2+RnU0stEBGYPqunNPS1hK6jdH8Z9pBQ5J0yFM2x
         +ewjStlo1aEOGHySrVAWVeuwI7j8x5peEvabSgRtP1dL9O3XMD/7BglEQhipmeUjQP88
         z8gw==
X-Forwarded-Encrypted: i=1; AL+hErGrYBRyve1gdi9APnZqtdjSSTcg5eJiDiIL5EUAvFAUpDbBfhHkPkn99qThrnhjnBJ3u0M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xluNTs9nTnbe6TPy/St3kuFZH2ixXL0UzJobcrGA8sM1dechN
	6a8Sy35EKYJJW4qw9GGPaX1q9IPwz2xGo9BcDIrK2IK5SLV2OctUur174d3vsjcvEUA=
X-Gm-Gg: AZFdTZfLo6uJblrxs2uIZDzwMi9tCDxchuFBeZLs2EO70QyhqVHpdv0nloI4LnxKduL
	KFOMX0Gjj/OeMCM448qc6e/nspL1010gqGibyo9j2jXPZIZCitMRGBDFNg5u75LjNgqVZBlMAWo
	PM+mXeCKm61hZvQv2qj49QoWem4tGIUXyoFAnVQaM/NzTPwtyAG0AQ6y/oZxcdBURdtiw/XwkKi
	/IY0jiYjDeAALAGlTGm5jXbsUw6ykdM+y0OorKamKl0nNdMm65oNg5bI2GlcoyNhcjXkRPnoMuQ
	iIUdlvaHf8BM0qB8dDbgvC68T600j40rwst3PUHw/KHmVluL8d8tWj4UMlv/Wz6CFkLPsnk/tOp
	2ulyK5DG54SUscDntLfcbGxUeRzFEIWTIaR2nXCWGIW90nrk1HFTZbj7Ao7xoSafzSRZrdkzzQl
	O3wazlF3VR7mmNZrzVFy4N2yiF+S8A7wfSlxja6RSk9kM6nDiuIAJdVTbZbwlo8ON49LuBibFXW
	/FXrt3Kp1GpYLwuA2I6Yg/YBOxy0XTINuV9RBFX9K1EWs9LKTQuyKmgHR1Vh+HDZCRDgDvI82Sk
	HghqgfwRgusQgUKRdxeSMd1kDcPWfisLF6N7ClQxFjqxAkk2DFSjsGvCjcuP0i2Yrb2EyHUeLps
	TEe7Sol5InWyybekwC7ASpC8w8q4xm1c009bwDmYz0lb7RtGw
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b5d6fd1b65mr12270194c88.0.1796679217059;
        Mon, 07 Dec 2026 13:33:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3541430c88.5.2026.12.07.13.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/3] vhost, vduse: honor IOCB_NOWAIT on reads
Date: Mon, 07 Dec 2026 14:33:35 -0700
Message-Id: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWhERVXEYuqoWPRSqd+EnF3x
 fJbvHcBYyBkaLMLAu7E5F1CmWdgrHYzChqTQRayLmWhhPOHpih26zmKytQKG62xqSSkZA040fn
 tuv43b8OCJr4PuO8H4OtIC3AAAAA=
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

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Jens Axboe (3):
      vhost-net: honor IOCB_NOWAIT for IOTLB message reads
      vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads
      vduse: honor IOCB_NOWAIT when reading requests

 drivers/vdpa/vdpa_user/vduse_dev.c | 4 +++-
 drivers/vhost/net.c                | 4 +++-
 drivers/vhost/vsock.c              | 4 +++-
 3 files changed, 9 insertions(+), 3 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-vhost-4c67e8aae842

Best regards,
--  
Jens Axboe

