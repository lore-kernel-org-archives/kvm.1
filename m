Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534671;
	b=PFE3VuA8+6sdhlPfLniaRAs1f5Bcs162NwKZ9bHqkH7kNOBz1Zd445n6O+rx+RFzOVyq
	 lhISlCrfQoeQDclqe54AkOANU1R/QwERGECesYCmCuSnf26NJUMzz87IukDQGW9RmJ9Ou
	 XnoCRC/idPCz5PQ9s4eCLO6s0kZ2tvFv+AJ70L5yMPThC3f105TZnZF3jkDLcMgGB5w38
	 /7Sv4hrZOyzRNbB/tncjpq0XwG8DvwwpvkqR6RK5DIF83k5pK2jiX3AMd6TmLfeGWA2tE
	 H2/oo1u8+N4ZWmqZ9qZMeQDFCBpZFXhxsP2YNY5mc2/ltK0LY28Fp/ecNTNDElWE77g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
	b=2wkkFP/3X55LhuYumcE9CkSVtY2VO6laPMlYj7VXogMJ9lickPHmusb7GK9i5YZZ6q4P
	 3Ytp04F+FeEhgLYcRc9mYNQhzF5RSSwarMT5XcX/+Gj55H5+458rJRbv676buwwIHu/Qw
	 F02Tx32lBAWvkNwqjhCfFXD5O9Bf8W7/yQsG7x7auTUbk/YBhvJmrlapfyObArllYVI/7
	 JGG4/pxS+eI+Ll6LcTSphb4hLhdg6EzFtBbyMj7LsdDvWaDqx1igZfdcqBTxZ+Cy0qm5r
	 ekoeyy8RPleVlbyN4vu5OZ0s+YL6XQ7ZKadVP1Atx+IvlIK7zo1EYLKVEbohq1POmlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSirU2T;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8736606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 19:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8736606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSirU2T
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213922de73so12966856d6.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 11:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534670; x=1798139470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=oMSirU2TfnlgvoE9A6/QGvM5WoA5hOwlxH/dYkVd/yXPxGyeIm/Gnd4iL3IiSyUTsE
         E/LtuMee6fh7tGju6i/fia6MoCqIpuq7cku9laEukvlCI4o08Z4KnxEwYoEj/oty9/R6
         dNRMbiGzTKlMRsw/1YXIpqVRajqIKIcNDL0fUonQDq4DXO3CYZgCDSwfrIbynN8UQpkp
         K7NHDfM0pCTkRNFrefFKdYQGNRFS5+3Xf1woP9vK77qDOgoEuRgasqOdu3RmvFdBu/2S
         swpqdn82HXolHDnNDXzIesMHPmWeslnYYnojl0S4EZet6PAhwsaQ6mR+IsSXA03BMaW8
         abXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534670; x=1798139470;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=GM88Fx1Gf0xlcEbv7oWM7Y8+H1AjBr3jSQa1Z3mU/aUtNnLQEER7OYQOjplavO28vu
         yqz4UbDXZX+IQKoFs+lj6xao2FpbH5knTJiAN1f1vpb7DXgiW5YgQx4zH7SlKi8GfgWu
         gQbPpMEcva8R8SH1Gn13wl0i8NjpoYgV17lBcZTMP/Y8lE9rgW/bCqT74S0/JXtT0hbp
         aGFSednjWUKK39N884hh8wwBh/XrJ+JhTgao0tbs6M0b9E+sI2DDAe0OUlIE8TLca5ba
         Zf965Gy4RBN7xATrsQCUgS2qqSM2JYb4ai4QG+Dnpl7yYgfaZ1UW5F2BQhKcbJ5V8oyv
         LL0Q==
X-Gm-Message-State: AB4q+uGjVYsJO63S6ymW7Ft9HWh4Sk7ss1H2me9hB59/hkKTjP0uSnPZ
	czTeRN45IU5aGcIAV5u3NyzT8ksMp5vP29J0NYHZdkmtre/haudDC+bn
X-Gm-Gg: AZFdTZfFnc8N+UljeWeW30rwBCZ+NmP3BJCWq6aO17Tkkq37Md9Qx++IA9TDtFoFRQm
	pZg+PTD4jkvE8tSJfnx5FAArkmxA/WoObDKxgXHy3ypH0xceKVxh3f3+RtwD7vVPuHTtPkQWCXt
	MnNzjGChdKcL1vIzo0rewEIBvthidZ7ht6jzmRUdkPCR+PH6qIGlITzu3pBdOFHeiyKFcScMwNQ
	P+GWLPftYqhjePg+nbKaY4ZDs6/GTSB/rzWHY68aw9cjILJrAvRHkO4rPIbsj3JDLndo21l7eEu
	q2eLXjknneCa+CmCpEMq1c8pXWlOESHStXTXpEKekIZlo+IL26K0IdnwtakgwWQvVNnZJeNvaRz
	0iQtxA5bvXhM/heTmNfWsvDcG4sN39uQr3vxwDKOdqJs/5ASM6WVFSSVYBcAeFMqMBJsysPEK/o
	EeFHFR5/7DNaIZeOQUCmyZ5OTVlVQBzBOLrHW5OVZPz+MWv9VLcgSn8ODkCeUVmFwS79KEeUh/k
	4vOcWfODF6yz1yriJ+hBGxIESqkav3z1sNpos7ZDCwZAO0v402QWd8OjWU3O47mBoZDWo1SoX4H
	EUdLXT8CSLsQJvOi039F1/o/zY1w/5M/9/MDDJlhIpn9B6oiPlAyxcP3a6Jglz0wpwQfpMDpFzy
	TTZXGKhnUAfgyycCMgKGVBe2haw==
X-Received: by 2002:a05:622a:452:b0:536:72b4:b84a with SMTP id d75a77b69052e-56050a34fe9mr45828761cf.42.1797534669661;
        Thu, 17 Dec 2026 11:11:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d058sm51741381cf.12.2026.12.17.11.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:08 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Date: Thu, 17 Dec 2026 22:11:06 +0300
Message-ID: <20261217191106.18-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

vhost_vdpa_va_map() computes the file offset of a mapped virtual address
as:

    offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;

The shift is performed in unsigned long before being widened to u64
when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
at or above 4 GiB therefore produces a truncated map_file->offset.
VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
mapping backing an IOVA; the caller can therefore access the wrong part
of the file.

Cast vma->vm_pgoff to u64 before shifting.

Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/vhost/vdpa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index ac67e7eef7b1..ab35a3330bbb 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
 			ret = -ENOMEM;
 			break;
 		}
-		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
+		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
+			 (uaddr - vma->vm_start);
 		map_file->offset = offset;
 		map_file->file = get_file(vma->vm_file);
 		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
-- 
2.43.0

