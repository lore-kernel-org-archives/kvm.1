Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008032;
	b=VDnlgqP5OhHBdzi9BBtyd5Y6BK6FBpD8UDClcMfRGHb0wrYmDxsiFaKgBbOXbO7KDNTV
	 6hOiWUuLYDI48XBucEqzMeF08K6IbyCRJDZUXa6rqR/vxDp0+9xDend3kWJ4sh+YUj+iA
	 vLSz0IBjbpabygDrcJLiVxHt0X/FGOCOCBuCu28IKxaH8Dz9Bf2jD4vi79u5f1Tw6esh3
	 4Ar5P+cMH3RN4yoR/qYJzevWwT4EkhwHXoFlwgnLL6dsLbAPS+xScOQN6M9pFZljf1r63
	 EONhYRWkYs4A8p2xBA5P2P31myHdVpUWVGHJSCtrkAELl6nFv8sNYo9leizWWJPbBig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008032;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=00w3RI+Y1kz3Q0NwyLQVHx6+yuH2RClyjeQloZ7k6Kk=;
	b=CHe/yXeaH4h4SrADB2cpy9kpcOmaoEKJScMVoOOdT/D7GUyFD9mTFVJWxU6qhZ9lrbYF
	 iQuBBtpE97SBddUbDwoWG9SK5fsn0uGmmOc5Uv89kWOLZguPMWfoBqAjoA3454DMbbWb3
	 T5KL9YogZKYdy67yDrjft4mNEpH8FfXwpldand0NZ6kb9QHAI8UCb0H40fEDBihLOgIsw
	 hJ+IRQ8iSYUq/JW9gGJ3lhUnDfcuwAbHM8JNDo5rb1ETGSc67wHubg7eaWPWj34yoNg5B
	 ywxCSvn2BJeASL0E0oqYijVbswWgwMC7bdJbu9We4IdeBuYZoZV81cVuFgO/r1Kxqog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jkgzGRZN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.14
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011014.outbound.protection.outlook.com [40.93.194.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6690F606A684;
	Fri, 11 Dec 2026 16:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6690F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jkgzGRZN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sxJHFZvWW7Im7xHqfGyuOrEex0Y/i105RdrupcVrfjOKZ7wcuwlUl00t017fvF7CgqbMS55fKdBKmKutah/nrVo/98FO0pykre0THvuayB5wO4tllabsr27ju316IVJkLH6Dgzc1xerC5lcF0I5whbAAXCTokC9XZsh31XlahJgg5Xmzub9xGuczhZ2y4V3HbEhk1jVEpX6hzbxTm/4FNdOFqeHvpkkSjgeklReVo/yU4ENlkCw1IxgKGK7Eu4Sv8fSZpqElLTG/HH4z4+6DBjKPoqZEByte5GX02o3OdTFZgq03DHy+N8lbvlxj0RQoKDJ6s1LBj+mDb0oyc3zeJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00w3RI+Y1kz3Q0NwyLQVHx6+yuH2RClyjeQloZ7k6Kk=;
 b=xkrGAC87x2So3rrCNOHHTOMuNP85D6YlGLTTc4svhnTV+viWOiv2NzofsBMikQ23JEBiU8LdQ137A/zHNydF9trMic3TNGmE5u7ZpnnnzXsyJF/ijPuSpHZTABrl8oeuUlEIOo1yvX1ImmjPYcdaIu1rZ52NhOt3Um34m8Opvzw4jEALupgOhLhWYlibNX01YAqnv+k73zZGg5cCgzWCMVg+dXFt8U+jj4BowbZFBZXk3jR6r5dKfPDuidLzi8x4H+AX73yU5utLCY5lwnP1Wd8PsN5XQP/5SLvIB7CNs6XFWuGpWeyE5LLgTYhDn08pRfLWw4kSdAp3Du7IAhP2HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00w3RI+Y1kz3Q0NwyLQVHx6+yuH2RClyjeQloZ7k6Kk=;
 b=jkgzGRZNHwm/VReYCXf95XD1EMfrLp/+qqWVaAC4mpaUGr6YMy94/+DRamFtyoJcUyJ1RMHeFdFPdkwW5fSBg5peNJeAlhkcUfk4K6YN/m1srLXcr1z3jNat8pmnlL+afyw0dlZzKtyF7ABPDYsmQhmdoDNtMi8WtTwctQF0m+C86mvwRJJcCK5Pokat6n/m1ck7qWx/nUSiSmwEEadsop7eRn6ukupXsOaQRukbUuetyEb3bw37yQntxC6fqqA6oSlsKv6wu3/MVCLava5j/B9sgJRi0IM2w3J00p+HFRwhYRb9ae74mEJx0+kpGB4keQocOxD2v5L6eFXvV8WpRQ==
Received: from CH2PR10CA0017.namprd10.prod.outlook.com (2603:10b6:610:4c::27)
 by SN7PR12MB8147.namprd12.prod.outlook.com (2603:10b6:806:32e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Fri, 11 Dec
 2026 16:53:46 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:610:4c:cafe::37) by CH2PR10CA0017.outlook.office365.com
 (2603:10b6:610:4c::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 16:53:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 11 Dec 2026 16:53:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 08:53:20 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 08:53:19 -0800
From: Simon Song <xinmengs@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: Simon Song <xinmengs@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, "Kevin
 Tian" <kevin.tian@intel.com>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Longfang Liu <liulongfang@huawei.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>, Yishai Hadas
	<yishaih@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, Zhi Wang
	<zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, Manish Honap
	<mhonap@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>, Aniket Agashe
	<aniketa@nvidia.com>, Neo Jia <cjia@nvidia.com>, Kirti Wankhede
	<kwankhede@nvidia.com>, Surath Mitra <smitra@nvidia.com>, Krishnakant Jaju
	<kjaju@nvidia.com>, Alexandre Courbot <acourbot@nvidia.com>, John Hubbard
	<jhubbard@nvidia.com>
Subject: [PATCH v2 2/2] hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()
Date: Fri, 11 Dec 2026 08:52:58 -0800
Message-ID: <20261211165300.3649359-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261211165300.3649359-1-xinmengs@nvidia.com>
References: <20261211165300.3649359-1-xinmengs@nvidia.com>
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
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|SN7PR12MB8147:EE_
X-MS-Office365-Filtering-Correlation-Id: c02a6545-ec4c-44f3-78a3-08df57a7520e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261009223027099003|261022075727099003|6133799003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	/3APiWt2qgjtDbqy2sq8GR9ho28JuJ3LkbMvefs/avY65jflp/VFsPOlM4yyj+Q+MMqhR/Jwo2afgobAHTypN6NBgsBOsIMvHyuQZb/oeFvMhy3FcWpFMI7oR6vmLrcAz4GooxE29sAMcCPyVWxzxVD/CFY4jSDUAjEau0ti6zZOjar0o4z3T9neLec4NpFM0Poo8UOUjCX1hTqrKzF9SSylBOP5PBY2accApl433rRcftx25bqNd+doODrwC/x1tGht5h+aEL+jEkUnHjFxKUGN++Ic3lRzvF2ZgBwor3s7WJ3eM/NakUtabsJXST9DpxFZ5fX7P1SotD5AeNT7sZbxNzR4tkLJHYPj/3XhrqsHGYkffo09GToXAn3GL7Ovx4G3ApJ5DAzVzU7lWiYwn88dWsTDxsQf1Z6DTrYQ+2gYzissDXP9pB4ZJLsIawv5GzvYJRwXcF7iSdu2HPtAghoMdNtsPxZv5K72HhyKZeQ6lNLRMcKYqwIr3/pLcs4i1sHmVOsrN+5pUEWr69X1ityPcUcUn+ENAvtJqP6y2+lldN+PdOPypSISMldU9biwEclUuLjImc4AevYlqzFxSSN8KPmVqjovAIojjjsakHQvbn+ORgVK4InQEXm4JZA2pR43rjGw58WNZfk5K9J0kQo13mboFI+6cnNoZmUYM2n9N6s9XodPlW2N8VOVwC0b2yKgXnhNZjRKveouvD9JGw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261009223027099003)(261022075727099003)(6133799003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Xq3ejj97oNuFYwLZwHGqspsob2yWqVkHyquxJs4ijU3aOZerlhdfTN8PtkK0L96SZwFeuGxQVH2x5O9NG6XifwSrZOiSFLkr9dCWMRt8kxNLYs+v6NsUT3zYuR6jSOclRTAG3kLaSiDnP0S/QhL3Zye7eJzFDdOlppRv/dTjjxFtkCLHYzszWaz8Rg7OX4bQTPZOvdOjeWlHBxdb3s/7Jf0d5SA3GWGdr4uFPLwykb3NwdZKTI6MFyq/tJMGcTOXzGP+DHWax9QH9lgY76lh+izbYlzzL/YmiR5Xkljl16+l8zRXAzERqBl5sJFRWeDlhK9z0O2gnspjv/T9kw1tx8qO6luA642Qt0XdBnYjLYE9MaEt30m1fYfWhElzKfSRHr2pe5Nn6XrZyn4SJSQJwYyaiXMSK6m5t7XzqCVJB5BSp7r+GIEDnSSqCcCZaXTT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:53:45.6328
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c02a6545-ec4c-44f3-78a3-08df57a7520e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8147

In VF-control migration mode the upper half of BAR2 holds the
migration control registers. The driver limits the region info, read,
write and mmap to the lower half itself, but the BAR sizing that VFIO
shows in the configuration space still uses the physical size, and an
ioeventfd is accepted in the hidden half.

Report the size with get_bar_len(), so that the VFIO PCI core applies
it on these paths too, and remove the driver's own handlers. The
region flags and capabilities of BAR2 then follow the core's normal
BAR handling.

Fixes: 6abdce51af1a ("hisi_acc_vfio_pci: Restrict access to VF dev BAR2 migration region")
Suggested-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 126 +++---------------
 1 file changed, 20 insertions(+), 106 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index c82c59246a3f..dbb500a754c7 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -1212,7 +1212,7 @@ static int hisi_acc_vf_qm_init(struct hisi_acc_vf_core_device *hisi_acc_vdev)
 		 * But unnecessarily exposing the migration BAR region to the Guest
 		 * has the potential to prevent/corrupt the Guest migration. Hence,
 		 * we restrict access to the migration control space from
-		 * Guest(Please see mmap/ioctl/read/write override functions).
+		 * Guest (please see hisi_acc_get_bar_len()).
 		 *
 		 * Please note that it is OK to expose the entire VF BAR if migration
 		 * is not supported or required as this cannot affect the ACC PF
@@ -1268,122 +1268,33 @@ static struct hisi_qm *hisi_acc_get_pf_qm(struct pci_dev *pdev)
 	return !IS_ERR(pf_qm) ? pf_qm : NULL;
 }
 
-static size_t hisi_acc_get_resource_len(struct vfio_pci_core_device *vdev,
-					unsigned int index)
+static resource_size_t hisi_acc_get_bar_len(struct vfio_pci_core_device *vdev,
+					    int bar)
 {
 	struct hisi_acc_vf_core_device *hisi_acc_vdev =
-			hisi_acc_drvdata(vdev->pdev);
+		container_of(vdev, struct hisi_acc_vf_core_device, core_device);
+	resource_size_t len = pci_resource_len(vdev->pdev, bar);
 
 	/*
 	 * On the old HW_ACC_MIG_VF_CTRL mode device, the ACC VF device
 	 * BAR2 region encompasses both functional register space
 	 * and migration control register space.
 	 * only the functional region should be report to Guest.
-	 */
-	if (hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
-		return (pci_resource_len(vdev->pdev, index) >> 1);
-	/*
+	 *
 	 * On the new HW device, the migration control register
 	 * has been moved to the PF device BAR2 region.
 	 * The VF device BAR2 is entirely functional register space.
 	 */
-	return pci_resource_len(vdev->pdev, index);
-}
-
-static int hisi_acc_pci_rw_access_check(struct vfio_device *core_vdev,
-					size_t count, loff_t *ppos,
-					size_t *new_count)
-{
-	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
-	struct vfio_pci_core_device *vdev =
-		container_of(core_vdev, struct vfio_pci_core_device, vdev);
-
-	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
-		loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
-		resource_size_t end;
-
-		end = hisi_acc_get_resource_len(vdev, index);
-		/* Check if access is for migration control region */
-		if (pos >= end)
-			return -EINVAL;
-
-		*new_count = min(count, (size_t)(end - pos));
-	}
-
-	return 0;
-}
-
-static int hisi_acc_vfio_pci_mmap(struct vfio_device *core_vdev,
-				  struct vm_area_struct *vma)
-{
-	struct vfio_pci_core_device *vdev =
-		container_of(core_vdev, struct vfio_pci_core_device, vdev);
-	unsigned int index;
-
-	index = vma->vm_pgoff >> (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT);
-	if (index == VFIO_PCI_BAR2_REGION_INDEX) {
-		u64 req_len, pgoff, req_start;
-		resource_size_t end;
-
-		end = hisi_acc_get_resource_len(vdev, index);
-		req_len = vma->vm_end - vma->vm_start;
-		pgoff = vma->vm_pgoff &
-			((1U << (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT)) - 1);
-		req_start = pgoff << PAGE_SHIFT;
-
-		if (req_start + req_len > end)
-			return -EINVAL;
-	}
-
-	return vfio_pci_core_mmap(core_vdev, vma);
-}
-
-static ssize_t hisi_acc_vfio_pci_write(struct vfio_device *core_vdev,
-				       const char __user *buf, size_t count,
-				       loff_t *ppos)
-{
-	size_t new_count = count;
-	int ret;
+	if (bar == VFIO_PCI_BAR2_REGION_INDEX &&
+	    hisi_acc_vdev->drv_mode == HW_ACC_MIG_VF_CTRL)
+		return len >> 1;
 
-	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
-	if (ret)
-		return ret;
-
-	return vfio_pci_core_write(core_vdev, buf, new_count, ppos);
-}
-
-static ssize_t hisi_acc_vfio_pci_read(struct vfio_device *core_vdev,
-				      char __user *buf, size_t count,
-				      loff_t *ppos)
-{
-	size_t new_count = count;
-	int ret;
-
-	ret = hisi_acc_pci_rw_access_check(core_vdev, count, ppos, &new_count);
-	if (ret)
-		return ret;
-
-	return vfio_pci_core_read(core_vdev, buf, new_count, ppos);
+	return len;
 }
 
-static int hisi_acc_vfio_ioctl_get_region(struct vfio_device *core_vdev,
-					  struct vfio_region_info *info,
-					  struct vfio_info_cap *caps)
-{
-	struct vfio_pci_core_device *vdev =
-		container_of(core_vdev, struct vfio_pci_core_device, vdev);
-
-	if (info->index != VFIO_PCI_BAR2_REGION_INDEX)
-		return vfio_pci_ioctl_get_region_info(core_vdev, info, caps);
-
-	info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
-
-	info->size = hisi_acc_get_resource_len(vdev, info->index);
-
-	info->flags = VFIO_REGION_INFO_FLAG_READ | VFIO_REGION_INFO_FLAG_WRITE |
-		     VFIO_REGION_INFO_FLAG_MMAP;
-	return 0;
-}
+static const struct vfio_pci_device_ops hisi_acc_vfio_pci_dev_ops = {
+	.get_bar_len = hisi_acc_get_bar_len,
+};
 
 static int hisi_acc_vf_debug_check(struct seq_file *seq, struct vfio_device *vdev)
 {
@@ -1578,11 +1489,11 @@ static const struct vfio_device_ops hisi_acc_vfio_pci_migrn_ops = {
 	.open_device = hisi_acc_vfio_pci_open_device,
 	.close_device = hisi_acc_vfio_pci_close_device,
 	.ioctl = vfio_pci_core_ioctl,
-	.get_region_info_caps = hisi_acc_vfio_ioctl_get_region,
+	.get_region_info_caps = vfio_pci_ioctl_get_region_info,
 	.device_feature = vfio_pci_core_ioctl_feature,
-	.read = hisi_acc_vfio_pci_read,
-	.write = hisi_acc_vfio_pci_write,
-	.mmap = hisi_acc_vfio_pci_mmap,
+	.read = vfio_pci_core_read,
+	.write = vfio_pci_core_write,
+	.mmap = vfio_pci_core_mmap,
 	.request = vfio_pci_core_request,
 	.match = vfio_pci_core_match,
 	.match_token_uuid = vfio_pci_core_match_token_uuid,
@@ -1694,6 +1605,9 @@ static int hisi_acc_vfio_pci_probe(struct pci_dev *pdev, const struct pci_device
 		return PTR_ERR(hisi_acc_vdev);
 
 	hisi_acc_vdev->drv_mode = drv_mode;
+	/* Only the migration ops hide the migration control registers */
+	if (ops == &hisi_acc_vfio_pci_migrn_ops)
+		hisi_acc_vdev->core_device.pci_ops = &hisi_acc_vfio_pci_dev_ops;
 
 	dev_set_drvdata(&pdev->dev, hisi_acc_vdev);
 	ret = vfio_pci_core_register_device(&hisi_acc_vdev->core_device);
-- 
2.43.7

