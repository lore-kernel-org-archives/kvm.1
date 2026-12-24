Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076465;
	b=Deq3SH1HACE59EKSyQRmBQ7ldJ7ySNJ+wQTDDmQ1hRUyNgApCe38p9v3Ioj6Z0VURKFQ
	 7JDO5ErjC+b/jzZOEnlYYJ5U5+3dcmbUmAlgyNnnA+KogXvKrPGPfURVM/BpaxASkg6tx
	 ap0pPbcxwMX3zRfKPtTzfFPE6p4wT7X3NLoc3I4Jb+ukoyoU7Aj3aqizfJcw1ZrhFZSCp
	 X/TI/5tjEqbA7+BPLOiNCE3+DVstGayER+S2eDJK8jvlZ1JVI+ipkAZuKI5JLjdJ4Xtj8
	 6SRWcLobJ4z5nEpXYZ6ry45f2LuzzDuYP5bjh/AsYbq8uWEepTLWYmvrAjzvFIUGR/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076465;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gQgxahimNRV+vhubrxWKc4ZPzPfzaIrgGexcc+oLvZk=;
	b=LY/PioSGKbwY4Y9CrQH1PXYYqtbSKoWVJb8gZ2YTFI3o5Cl/nqzfuHvKwN08lsbk+vjz
	 eokyNupDNMun+qATG9XX1PDdDFkyVnhMvOabHEnwZMm4g9agrCb/HFT9kC71UVk6Sil1K
	 Jafb3HNzjNEsl/p7lO9z7wv1vIocPhBOXlmKCVX8gOj7vGOt1pdpg3SgGGTM7BzPhHeJ7
	 4zWkLBupZ+7QPShe8lQWTD2IO3VxMiinAdiYI1G0Gg4LCPzRRFn9oNh6D5wD3wRWOf2v+
	 mFKM6EhZ34ZVtRYOO916q+JfFpyyaupGeNEjE853Qm+knF618UPTwbWqQ20KYdI0XfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E282606A334;
	Thu, 24 Dec 2026 01:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E282606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 11fd2fc0ff3b11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3cf9232c-f601-4820-bb39-1b3fd8756f8f,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:699a16400f3ba2f9711da67293a0f971,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|123|865|898,TC:nil,Content:0|15|50|99|10
	0|102|153,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:
	0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 11fd2fc0ff3b11f19a56ed5b684f684d-20261224
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 857173381; Thu, 24 Dec 2026 09:40:59 +0800
From: zhaoguohan@kylinos.cn
To: Alex Williamson <alex@shazbot.org>,
	David Matlack <dmatlack@google.com>
Cc: Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Khan Zhao <zhaoguohan@kylinos.cn>
Subject: [PATCH 2/2] vfio: selftests: Test IOMMUFD page table replacement on cdev
Date: Thu, 24 Dec 2026 09:40:47 +0800
Message-ID: <20261224014047.29315-3-zhaoguohan@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224014047.29315-1-zhaoguohan@kylinos.cn>
References: <20261224014047.29315-1-zhaoguohan@kylinos.cn>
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

From: Khan Zhao <zhaoguohan@kylinos.cn>

Verify that VFIO_DEVICE_ATTACH_IOMMUFD_PT replaces an attached IOAS
without detaching first, and that a failed replacement leaves the
original IOAS attached.

Use IOMMU_DESTROY (-EBUSY vs 0) to check which IOAS holds the
attachment. Unlike the iommufd mock replace test, this exercises
vfio_iommufd_physical_attach_ioas() on a real VFIO device.

Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
---
 .../selftests/vfio/vfio_iommufd_setup_test.c  | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c b/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c
index 7d99bcb3f2fc..b1764578d9c2 100644
--- a/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c
+++ b/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c
@@ -42,6 +42,16 @@ static int vfio_device_ioas_alloc_ioctl(int iommufd, struct iommu_ioas_alloc *al
 	return ioctl(iommufd, IOMMU_IOAS_ALLOC, alloc_args);
 }
 
+static int iommufd_destroy_ioctl(int iommufd, u32 id)
+{
+	struct iommu_destroy destroy_args = {
+		.size = sizeof(destroy_args),
+		.id = id,
+	};
+
+	return ioctl(iommufd, IOMMU_DESTROY, &destroy_args);
+}
+
 static int vfio_device_attach_iommufd_pt_ioctl(int cdev_fd, u32 pt_id)
 {
 	struct vfio_device_attach_iommufd_pt attach_args = {
@@ -131,6 +141,31 @@ TEST_F(vfio_cdev, attach_detatch_pt)
 	ASSERT_EQ(0, vfio_device_detach_iommufd_pt_ioctl(self->cdev_fd));
 }
 
+TEST_F(vfio_cdev, replace_pt)
+{
+	struct iommu_ioas_alloc ioas1, ioas2;
+
+	ASSERT_EQ(0, vfio_device_bind_iommufd_ioctl(self->cdev_fd, self->iommufd));
+	ASSERT_EQ(0, vfio_device_ioas_alloc_ioctl(self->iommufd, &ioas1));
+	ASSERT_EQ(0, vfio_device_ioas_alloc_ioctl(self->iommufd, &ioas2));
+
+	ASSERT_EQ(0, vfio_device_attach_iommufd_pt_ioctl(self->cdev_fd, ioas1.out_ioas_id));
+	ASSERT_EQ(-1, iommufd_destroy_ioctl(self->iommufd, ioas1.out_ioas_id));
+	ASSERT_EQ(EBUSY, errno);
+
+	ASSERT_NE(0, vfio_device_attach_iommufd_pt_ioctl(self->cdev_fd, UINT32_MAX));
+	ASSERT_EQ(-1, iommufd_destroy_ioctl(self->iommufd, ioas1.out_ioas_id));
+	ASSERT_EQ(EBUSY, errno);
+
+	ASSERT_EQ(0, vfio_device_attach_iommufd_pt_ioctl(self->cdev_fd, ioas2.out_ioas_id));
+	ASSERT_EQ(0, iommufd_destroy_ioctl(self->iommufd, ioas1.out_ioas_id));
+	ASSERT_EQ(-1, iommufd_destroy_ioctl(self->iommufd, ioas2.out_ioas_id));
+	ASSERT_EQ(EBUSY, errno);
+
+	ASSERT_EQ(0, vfio_device_detach_iommufd_pt_ioctl(self->cdev_fd));
+	ASSERT_EQ(0, iommufd_destroy_ioctl(self->iommufd, ioas2.out_ioas_id));
+}
+
 TEST_F(vfio_cdev, attach_invalid_pt_fails)
 {
 	ASSERT_EQ(0, vfio_device_bind_iommufd_ioctl(self->cdev_fd, self->iommufd));
-- 
2.43.0

