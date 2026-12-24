Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076466;
	b=K93kKx6kije8bJin56D3YCgfOnDzlruu5/XsJDfrIiLePaKbTMsHEUjCvp5zICHa4qYD
	 i8ly0nYbOqE+LbTRpRCBWoOUZvzwzEWjmQ4bBqZzxzaBUr2s8GF47R43HfdYAhwIfawW3
	 VNn5k2GCNzcBu/+anGGADx4XX7H1F/gF0wSTgh0qfTv0J5tTWT6jjWKUg1bhb7AgnsmwB
	 V4bjNcwFAgP7xK3Yk1BjjQt32B0OpEQ2IOdFQ46+n9oH82UClFwkRcv340vl7koaOWas/
	 gwT8fyrKFgcOeJSxL5d6kzEQ2i+QCLI8LUUhQjqPIvnFwIJj4aflS8DB2Qlu27pWS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076466;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gY6ZFCwahklQxvY+3m5yKrKJKiEpmyYWDLU/1DP88/g=;
	b=q+LYkunJFDtbhFgE8ySk2fph5FGlOYrQLisijwEn0m4eI9qA5BfXllG4lt5zTh36W/ul
	 3yaJlkKb1MnPcIMP3cNMJxjhfVEca6Xu+tpLhdEDXp/UfFEOXoA/Eu3+FVXQf34Ucxv8L
	 YJsJtYsZKufxsE7J8ioSWJNVJ/6kgwcvRff2P/q7kt4gWBB1KiuJWp1ixfUfDLIoDEFfl
	 EaqnunwUkVrSdlNiHoiAYHLqrS068N/BE3pC9GJW/X0IccwKF2EulBEgYjOcw43+ujXiG
	 N8xmEzXtx1fZuJdmGb1qP2xPNh84gxCPDGLY3jmkVh1OXIDeDgwNY6nsyx+JJuJlZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C46A606A336;
	Thu, 24 Dec 2026 01:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C46A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 10c0e1a6ff3b11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a7a22cc4-12e4-4e0e-9232-d07abbbe1625,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:9bd533dfc7bd1160edb49e0154d614a1,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|123|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 10c0e1a6ff3b11f19a56ed5b684f684d-20261224
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1802012493; Thu, 24 Dec 2026 09:40:57 +0800
From: zhaoguohan@kylinos.cn
To: Alex Williamson <alex@shazbot.org>,
	David Matlack <dmatlack@google.com>
Cc: Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Khan Zhao <zhaoguohan@kylinos.cn>
Subject: [PATCH 1/2] vfio: selftests: Test binding a second cdev fd
Date: Thu, 24 Dec 2026 09:40:46 +0800
Message-ID: <20261224014047.29315-2-zhaoguohan@kylinos.cn>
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

Verify that VFIO_DEVICE_BIND_IOMMUFD on a second open of a bound cdev
fails with -EBUSY without granting access, and succeeds once the first
fd is closed.

vfio_pci_sriov_uapi_test checks that a rejected second bind preserves a
PF's vf_token, but non-SR-IOV devices have no coverage for this path or
for re-binding after close.

Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>
---
 .../selftests/vfio/vfio_iommufd_setup_test.c  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c b/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c
index f4792899fd79..7d99bcb3f2fc 100644
--- a/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c
+++ b/tools/testing/selftests/vfio/vfio_iommufd_setup_test.c
@@ -4,6 +4,7 @@
 #include <linux/vfio.h>
 #include <linux/iommufd.h>
 
+#include <errno.h>
 #include <stdint.h>
 #include <stdio.h>
 #include <sys/ioctl.h>
@@ -101,6 +102,25 @@ TEST_F(vfio_cdev, repeated_bind_fails)
 	ASSERT_NE(0, vfio_device_bind_iommufd_ioctl(self->cdev_fd, self->iommufd));
 }
 
+TEST_F(vfio_cdev, second_open_bind_ebusy)
+{
+	int cdev_fd2;
+
+	ASSERT_EQ(0, vfio_device_bind_iommufd_ioctl(self->cdev_fd, self->iommufd));
+
+	ASSERT_LE(0, (cdev_fd2 = open(cdev_path, O_RDWR, 0)));
+	EXPECT_EQ(-1, vfio_device_bind_iommufd_ioctl(cdev_fd2, self->iommufd));
+	EXPECT_EQ(EBUSY, errno);
+	ASSERT_NE(0, vfio_device_get_info_ioctl(cdev_fd2));
+	ASSERT_EQ(0, vfio_device_get_info_ioctl(self->cdev_fd));
+
+	ASSERT_EQ(0, close(self->cdev_fd));
+	self->cdev_fd = cdev_fd2;
+
+	ASSERT_EQ(0, vfio_device_bind_iommufd_ioctl(self->cdev_fd, self->iommufd));
+	ASSERT_EQ(0, vfio_device_get_info_ioctl(self->cdev_fd));
+}
+
 TEST_F(vfio_cdev, attach_detatch_pt)
 {
 	struct iommu_ioas_alloc alloc_args;
-- 
2.43.0

