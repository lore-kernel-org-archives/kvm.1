Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079245;
	b=NeAFSoq7aehRa53KuTfcsW5b9y+DW/D9LGwiCy65EerGEDNoqOm/9DXFNV+1ryH7raQD
	 iP1iK12BMp3veJwWV/CiIBzPMbhazCZB3pbv9BmEr+yr5gGzEHhiWRKvvu8F0Q8+h4tDN
	 FUwqb7umfxaoCPzW/PjPDYIg8NGDn5Bl+0T4MaQwbXJ1t48X8WSfeEhIwKIh+FzwRnrzt
	 Lh6PexBw5ryEVo8eF51ZRa6v91M8dBYOHphXs2JEdx0gCnOdDilZUV6dCA+fR/nNzUr17
	 d71V6UYBGjVS5kt6nkyDisDCjAmiOty6/Y2yvl7NrdeFKofpk82douAZ2oKgNMKEMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yUsE8TEvtiwPWOhBl53lKJDjKHa9fNK9apiAwce4wvg=;
	b=3fCWyL9s81/qleTyYdyqi9Hk5fnJgU27dP4IYYZeaNDeXXRyU0UGg+YVAlk8zdULmfpn
	 K1q7s35ylu1pM1LetLOAwvFR7O1bsY7xAumw0FvVlf5xBS1MAkJr4DcusdysU9ahyOce4
	 UoCPuhw+hV4vCOnI9QOZ06hPOFVxpVsw2MbaLwUcJ9HZ3+UAuyyNRoG96pJXhdEl/OM6s
	 9M9sMnhTbG5n7slXJh/dna5pxd8mawM96LqsVYIp6QnRRwbzZu9rH4vW1jTRKsIpukXwQ
	 DUANl/jdKXzWWy4Dhiq/xEoMohPeWJybROT6GTwolzKr1utcz42GGmBV3jQLGQjY6rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YYDhkmmy;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4651606A32C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 22:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4651606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YYDhkmmy
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so10593103eec.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079244; x=1796684044; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUsE8TEvtiwPWOhBl53lKJDjKHa9fNK9apiAwce4wvg=;
        b=YYDhkmmyvl1xvSnvf0epnghb0NeKVaEuYBMzW5iobcHzy1Edus45/jFg1m6Vfx0Hc1
         pixOid63uA4tsGI6eseGCoo67Jt+4JHEJ4QpDp7Dxn3jb4TVQzgdK8Ahc/JyrrEdnCdO
         Iskih4Q0OrDvRcFrXnCC+0HUmVgy36ZP0piDgmMzvrUUJqLej0G8iqTY6ardn8gWdscd
         leX7TXMlRq6okBFPVZNPNc2c3UAjWDO4MkL1ZJ5oJJVN+kw3Ky0pzx7JjZZO3mzgrGqk
         dlpBMwV3QIge2UN2cJ0X7nC2H9YgJfDOGNCmn/UUOExNq/8XwUFx6xCGnrWTtx64C0sp
         oudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079244; x=1796684044;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUsE8TEvtiwPWOhBl53lKJDjKHa9fNK9apiAwce4wvg=;
        b=OTMbjDwdHTl3EBT02/UIb34UihIsO7PKr8NvpGrWNr3/krOBVi5hiR+A1LfHVziub1
         JYFNKiDvL59p3tP8DT/EqGx7G94rnUVoFXhzkAQxH/rLTjGWzbOXRvs7ihM6iDJWZgXw
         OKrMjLi5R7f/eB5ohfP2/gWtdvqZ+wCunKNUQz3ZUYqubU+9G77MbPSsk7lDuaBiaLKK
         B7XsJZl9Rh5M4rtwLeZ6OFsJ2C1A5reCD/X/5x1AdOIjapUUgbW3yazhI5T1HIenn5Iz
         QFhKyrmkRQr1W6oMRhburFnOH9YHuvYV1k3B+dBIPBySHdH30p5ls9yeBkt2QkdNlkDG
         SlEg==
X-Forwarded-Encrypted: i=1; AL+hErGIXSf4yMpIzEJ0VwSy3tjDisETRr8D+KM9PlSpsNJ0yt1wdwww3IvZybbLVXyejNejUsw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HXLX7flBw8Iswg/+dr2bvGAXAEtc27l9f56Lh/rlFW3Q2/IEw
	r9TuYohVDU09LuwcEgHrpLhQQvNmHdTA+vDmdLpieWwlN/g7jrG4mflZTICfIUQKYwyvQ7Tl3bp
	w98EtmWw2hw==
X-Received: from dycmv4.prod.google.com ([2002:a05:693c:2804:b0:387:16a9:be02])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e9d9:10b0:386:ce20:31c6
 with SMTP id 5a478bee46e88-386ce20334emr21674618eec.29.1796079243729; Mon, 30
 Nov 2026 14:54:03 -0800 (PST)
Date: Mon, 30 Nov 2026 14:53:58 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225358.97751-1-irogers@google.com>
Subject: [PATCH] vfio/cdx: Fix missing detach_ioas op
From: Ian Rogers <irogers@google.com>
To: Alex Williamson <alex@shazbot.org>, Nipun Gupta <nipun.gupta@amd.com>, 
	Nikhil Agarwal <nikhil.agarwal@amd.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	Nathan Chancellor <nathan@kernel.org>, kvm@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

vfio_cdx_ops sets bind_iommufd, unbind_iommufd, and attach_ioas to the
vfio_iommufd_physical_* helpers, but omits detach_ioas. Both
vfio_df_ioctl_detach_pt() and the error path in
vfio_df_ioctl_attach_pt() invoke device->ops->detach_ioas(device)
unconditionally, causing a NULL pointer dereference if an IOAS is
detached on a VFIO CDX cdev.

Add the missing vfio_iommufd_physical_detach_ioas callback, found with
Clang's require_explicit_initialization attribute.

Fixes: 234489ac5613 ("vfio/cdx: add support for CDX bus")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/vfio/cdx/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/vfio/cdx/main.c b/drivers/vfio/cdx/main.c
index 28dc8c825600..8aca3538293d 100644
--- a/drivers/vfio/cdx/main.c
+++ b/drivers/vfio/cdx/main.c
@@ -308,6 +308,7 @@ static const struct vfio_device_ops vfio_cdx_ops = {
 	.bind_iommufd	= vfio_iommufd_physical_bind,
 	.unbind_iommufd	= vfio_iommufd_physical_unbind,
 	.attach_ioas	= vfio_iommufd_physical_attach_ioas,
+	.detach_ioas	= vfio_iommufd_physical_detach_ioas,
 };
 
 static int vfio_cdx_probe(struct cdx_device *cdx_dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

