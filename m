Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614691;
	b=uqVLcxIKOH1JHTCfTn9zof6nkRIfU83ncuiWrWkDgFzA30jeSYJqMHdbhda1M26M9hJj
	 +k7Hy5dkn98L+6g3WlnBbuSpXlyn1Pu/jHY2Gql0Xqwfe/+/oMt8MhInHuOwU5cBa5Kgt
	 a1RdKv81n5tREQvURfjg17COztAihbiMaQyONfdiMCis7kmMB6r3B3trK+xXQEAWYlsyk
	 wKF1XeQlK+TJd9/Q9bjiLXMMx2gnQImKLEROJ86i1b6x15F9c8pXn2MDuRuyHDrOOdd9n
	 iMnQtiBIwosbkZ8e63HP44+519F9wNQonsr7Si+bPVKUm2TGMwCy4NuNnqO1I9CtkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614691;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=LKX9iPk0LAptD9k6HMrbDhieiLFMjlA5rLyO40sHcD4=;
	b=LxlVxsciQpfZ07qlceZZvU7bXOMS//9o6Ubv5tC7SGyfHMnY+HNaHsrYQcStzBDxtQ7M
	 ime7NDh2E7fcM9USKOYJYBVO1tJF2yO6wWe89VCQcKpoxIcKdsQeIVWLnaYxD66fGDSQj
	 OD4z6aaprMR4hrg3A//q8tFNn+cB/BpULoTOrICGHxxNJIEFrYVy5Jo1MhACepbg8RthO
	 8ccw4LvOmLT3wYXMMysok/5T0Kit7pUV0gjxsCkuFE66NzBiBkyU6HphRVC+ukIm3Upd1
	 ABPaBjXvxxwpZwnvOwmda54svtmsGOdEA+n/Sbjb98wO366US0lTyMxKuZJzSOXlQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HYH1nkcD;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A383606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 03:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A383606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HYH1nkcD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=LK
	X9iPk0LAptD9k6HMrbDhieiLFMjlA5rLyO40sHcD4=; b=HYH1nkcDfMVw7VmsOB
	ayGj12d/B/YQNCwQGxRXLb9OuZh/8QZbwqpXbwhBFWZsgUM7LPwkTjm5mJq+MXC2
	ku8LZJHej+cFy2HqLinxc2rZApuwrieKhuQ7rGaRNRKZpHHTl7huYezdokOJlNxm
	i/XyTI8CtIMOi1eUiZ1PXXzXM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDnQhoIKhZrz4r9Jg--.57829S2;
	Mon, 07 Dec 2026 11:37:46 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: liulongfang@huawei.com,
	jgg@ziepe.ca,
	yishaih@nvidia.com,
	skolothumtho@nvidia.com,
	kevin.tian@intel.com,
	alex@shazbot.org
Cc: kvm@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] vfio/hisilicon: Fix migration file leak on stop_copy failure
Date: Mon,  7 Dec 2026 11:37:42 +0800
Message-Id: <20261207033742.3974208-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PSgvCgDnQhoIKhZrz4r9Jg--.57829S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtF4rKF1DKFyUKrW5AF4kCrg_yoWDWFX_Gw
	13uF1UGrW7tFyYq3Wa9ry3WryFvasxXanayF1SgFnxt345Jr4Yqr97ZrsxGry8Ww43Ar45
	Grs2yF1Skr9xJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRubyCUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7grsW2sWKgpQ4gAA38

When open is true in hisi_acc_vf_stop_copy(), a newly opened migration
file is leaked if vf_qm_state_save() fails. Fix this by calling fput()
on the error path.

Fixes: d9a871e4a143 ("hisi_acc_vfio_pci: Introduce support for PRE_COPY state transitions")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index c82c59246a3f..a2e5a59b4cdf 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -973,8 +973,11 @@ hisi_acc_vf_stop_copy(struct hisi_acc_vf_core_device *hisi_acc_vdev, bool open)
 	}
 
 	ret = vf_qm_state_save(hisi_acc_vdev, migf);
-	if (ret)
+	if (ret) {
+		if (open)
+			fput(migf->filp);
 		return ERR_PTR(ret);
+	}
 
 	return open ? migf : NULL;
 }
-- 
2.25.1

