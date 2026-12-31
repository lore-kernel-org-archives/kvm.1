Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749112;
	b=vqTKXUs7xmaNjSa5ZSvgOPZC0E30MFZ7qwcnZfh6XH30XPaYMTA0dCCiWAsooaGh34Qe
	 eP93sSDwviy+If+7M7A0MTGYLioC982oER4ce6Tot8GV4sp93yG9n9ebHTTqU0zkUUGel
	 RmHftPpI03ZprlwY4tRnLT5FpYHOHkosIW+SlMtppofZ9pr3nashDljz7j7xHqaJ/Tkps
	 m9MRPS0VdepslK9o0FKptd/wcZwNqSaInbGlTI7WAO2jn/Nahp6wNkzE3DORalB2GFSSa
	 kYFbPRLmVqa/dmiE5Rize2tzdBN/kkxA0TKQrFH4mnCsBc0eoE1OAxiBVps42EXbKcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
	b=2FaGM2g5pVaQTd5+Mi1q4vpDw7Edn/QaWW+UtgXcjLSNsXS+XLseKutQeIvO6gF6IlvR
	 9H1xeejROMCtEXrvhF0FNRdStVjT1LImkRD6OnLVaw9IUjPLNjyFppOokdFgluBPkSnZK
	 Br5mIg34e0wyuw9IfSsf8/kEwCocfGli+ROWzBmdSXWd39W8scTHh+nHEXDk5McIqenuS
	 GQDsA1FJzPLmnEaTRrviqzpqX2764NWNpYU/nj1LVnBJg8HXWT68ssZvF/IAeyILIcbQt
	 iX6/JENdKfo4i5pT93rpOyCtg7tpMkMLAUaiGo5xdHz2E331M+Vc4wkHGJOjeQeGyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddxTrYEe;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5CB606A685
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 20:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5CB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddxTrYEe
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3567630a91.3
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 12:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749111; x=1799353911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=ddxTrYEeiDHorTqfHZXsToftaDvBgTH5p01yozrMUKc/opWWoPanxAOO4mIUFRnPKh
         +EOWRGHT2T89t087tcsBHiAwAwSmK8ssA44Tiw6IlV9sWr4sVWSBU+eitMvW68hamEm6
         MF3lD4K1tODWdUxDB6N81GA+VJGlBsoNQy7dy11eDPSpuwsgROw3ZcFKymQLGYjaMmmb
         U6d+tis2OQVTxd/CNSRxTy0xgpqPCm/Kl971di3d5J77psKu6vKxHFNboQvw+FfBY5MC
         CEk9+6EY1VQDcP7S/Mom+HG985W701LjB4QjyYMTeRd7dfRvzYoqvrbz5GDMjwhPrNUW
         1L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749111; x=1799353911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=eUZm2FA/awSHYanDhGzCLgtiA990DgAtgNbJNVSV8yDxIO/WI5hVOYg+tsZCMMX29J
         sKhk4IU3DZR0TnEvekVR5l3ulw8bB4OLUYThrQtRoC/ro53kXV/tE3sgR4il8VJv50kn
         ltD86fqXcH0BEBxbpYus+QM++oYUiFwcevHVOo05m8gLqcBaMvJ/gDicQXQ6UoXsvWAs
         avU2rECKMggd128sjXZuYX+6f4I1mx529JF5xlAT8dX7JpxG3rHbzBdYPPdc3SpcjPOF
         wIAONJ7Gu7epM7dSu+RhqLGPpRAo5m88Sau/TfWpGl40F7xZeVcYO59A/skSOBMrclOt
         FyYQ==
X-Forwarded-Encrypted: i=1; AL+hErGkvUZFfRlKS/Z2Ut1W06NhxpZt49x2EvUyJLxxFrF/SSzyMeGo4UjPooH3PHWJSsvgdTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPO9A3pp9jCqVp8dlfb+RsDKV5JKR3eyEYPtJqA9jSyJuS/vi8
	JU2TFb1J7c2fjKC1hhXu01vOBoOz1wwLT0ZKjORncCWLMsxwBVBJo1FM
X-Gm-Gg: AZFdTZfVXvp1azXlFtUr7VJvowgoSRNkOYZ1u9b6q8M0l1V2t/bkgX3/BzeXJLiwBYe
	kWxGKnxqNQHOcKgVHouxi+Sa8qMzdzgjmdf9gAdTdIpNxAWmGer1yv42DhTLIChedE4CgQ2twYc
	/rTuSGwW8GNvbCysYi13TZ/BhhbfpZPWVRB9TsrWxjCpPcDhChci2rjhornLm1TlnleNJa/+MIE
	jOzjVY8axEFU2wCT4IXp2xViezfxgC6UgzElLxLvaLNPOVHHq16AXLheHhJP1YZNuO+F20XAWZs
	U2zGx1TgpIZYDCNh3fwveZAYesmwt4hMRCu4R1Htf7CHkCXKimxFrgX+uOUZW3gQvlVoqIXkOt+
	PWWw+4j93YNI0Uoqpr8No61MyIBWyL0XSuCR51XVMmesEClkylIuZVIY/YdkGJXPLw7Z479yZju
	gMBZsbILcopX4Rh8d84QU1DmpskDzqRIQyQH6UN0DeLfuO25wmOmjoIOX7z4WAcUBThWOklTors
	qQHGlLNtRPKA5HcirZJYXkPlBnzPBxhALrG1x/C2o1xjDLBWwdZ/hT6Dm1T+06bTlzdkcsZ5aI8
	ff7suKnfR/p3rZI63x9TlgRc3N/VxBA00WA=
X-Received: by 2002:a17:90b:4c81:b0:3bc:787b:30bb with SMTP id 98e67ed59e1d1-3bc787b3225mr11428575a91.42.1798749111055;
        Thu, 31 Dec 2026 12:31:51 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm26516102a91.6.2026.12.31.12.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Fri,  1 Jan 2027 04:31:45 +0800
Message-ID: <20261231203145.3228893-1-0xbeac@gmail.com>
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

vhost_scsi_release() calls vhost_dev_cleanup(&vs->dev, false), which
skips synchronize_rcu() before vhost_workers_free() destroys the vhost
workers.  A concurrent lockless vhost_vq_work_queue() caller can have
already fetched vq->worker under rcu_read_lock() and then queue work on
the freed worker.

Pass sync=true so workers are only freed after RCU readers complete.

Fixes: 5efd97e6f0c7 ("vhost: synchronize with RCU readers when freeing workers")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff0..62c4a0e 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2448,7 +2448,7 @@ static int vhost_scsi_release(struct inode *inode, struct file *f)
 	mutex_unlock(&vs->dev.mutex);
 	vhost_scsi_clear_endpoint(vs, &t);
 	vhost_dev_stop(&vs->dev);
-	vhost_dev_cleanup(&vs->dev, false);
+	vhost_dev_cleanup(&vs->dev, true);
 	kfree(vs->dev.vqs);
 	kvfree(vs->vqs);
 	kfree(vs->old_inflight);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

