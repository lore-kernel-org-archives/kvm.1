Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796784688;
	b=ux+7UOAXM0gf3LJ3kfBAj3OqWVbHJZ7NQ76m/cAj5j7Q/o3EMyRFyjITz7X07YiWGEA2
	 QOPPRejEWA7Nwl2JQ2evcaC9AZfq0Ql5oGEzUoAiIb/TLe3KFsubd+Y08iCViEiI3CAO5
	 Ml1qPqKis7sdiL7VFVNGRc5c3UmQvwLvJzRc6KHRcCoC2tOjRNtwgJfUjnwUPnzGy+/PP
	 SdJzeQdFOM1ZgPzpf/ythHMwCv1dt0zq5+tkKrGHnI4QSFpJGgDLWAgt5upeX3iKlNace
	 WlDYRoRwAfpID9axPYwxbEC78J0sn6YfgumYJa0cia1s3zuC3wpZpodGrGY+7EYNexw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784688;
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
	bh=JUBk9G0dbsRdrw51RR+fpa18kZsXrrxqYXotk9TMXww=;
	b=APcI9tAZHTw6ih3F9a3yGiEOiZwqCEF7MzcD2K0f7yZ892comt5j5hfV5ubma/1Ms0sb
	 sImC4LGfpLMhLiQS/zePv/M+Bt87mm9v0Gx2VArVZDwnJfVv9YJX07Wi4vjb/vruOU9Ok
	 QvG33myVHdM2W69OOebznwo/g4k16BxUEdoFqywduS1zLan9Mwx1jfnePu0FlkJGD51pD
	 WczYQMbaRCMjxb0dXBPgRSD/J/O9uViL8h4h0MejXEWHLjGeIHuGo4Fl7/iS8dclG8cwe
	 Geoc5b5L0Y3bm7SxlXxZSwKRdDs5is3GaUhcEEJ2qKCzMMoU3H+jmxrhMnpQBvKJmCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="OM1uJ/KT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.9
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011009.outbound.protection.outlook.com [52.101.57.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1EC606A32F;
	Wed,  9 Dec 2026 02:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1EC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OM1uJ/KT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RQIX+7c5zweLeBYp7FrSqhT44HjpYZfyYG3yp9sl5Q3N2WdnIrzeurgvMQIUehmw3ld/lPie81jsu4P99ASosdOhxMPYYopj/twosiMYJISGO5L/5O6Qun2zj9hwr8ibIYHl/kxwEpE7zqo2zgnqCruohJiiJ8MpvNZSdP2Phvr5uzx366OusPU/jeqiY+7kW6vZILvUCojkUYU9yfY3sM3GCjHS6kLbb3ssG1J+g+oulGrGnCMt0VqLjgTEycusesE8qSHGafqCI3yNISO2LLYErbabpaSLWOFmmhITEzfop15Z7Fz06uK93I30z6tkRf3AspFjdTLCdhNy3PqJow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JUBk9G0dbsRdrw51RR+fpa18kZsXrrxqYXotk9TMXww=;
 b=kDoLRBJIP6zujypFWxQw8PF8yd82GQwPJ1M9t0MviN8nunEMdutcjel6QsWNcaCuqC+7DW9OUZSanfjkWhOisKx+Dr/3pmnlSyfhvDcH1DVJIOEC68NPCMSVxdEeYwGyvJz7plka+SjIiYo550eJehchzkvvNSiQkdqJwqtJTIGTO0fQXA4woqk9O+sANX88aQluQ26n/XOcfbEaylRPM4fkaQCO7ifc5m08UIPRHF9d8OUvE0vmY+iYJSSKKxkqqzu+fWWLZJXV5+QkL0CJppd5WA4MTEWDZBY/ucwo3N5BmDYpuhvJWvNiXYdllL6uE3G1bTu7qyXc4aymY5UmWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JUBk9G0dbsRdrw51RR+fpa18kZsXrrxqYXotk9TMXww=;
 b=OM1uJ/KTb/2b/jVJlBiYjS6K7AuDH6BTIm2k08kTVdc8ftZa6NpbPNN+ylregj7BbICwkTPqlOed/1Xxo9Zu0yyLJF+MR744pqOPDUq1n0s8xv2rcNHvHF6thj81PdB046vmbvZ8+j2tDtYaHnGLxJ3ViHQaqCVl+3pJ0JzYhxh5pFYS0HERfVA8zL5sRfYXcC2hEbx/hx6VIwDhQs3tLRpFFblk8pAeQC5VMjkUnBDZPir64FDUbVIgqxxmR/6H8ptmfkr+1uDWBnDO/sKtGaOZTXTrCNfA/XtgZPJTK8qI+Zp78wC5HINteUnGBnHtN9DcKTnrys1wNNJ+Lvao4w==
Received: from BN9PR03CA0886.namprd03.prod.outlook.com (2603:10b6:408:13c::21)
 by DS0PR12MB7631.namprd12.prod.outlook.com (2603:10b6:8:11e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:51:22 +0000
Received: from BN7PEPF00000096.namprd03.prod.outlook.com
 (2603:10b6:408:13c:cafe::e) by BN9PR03CA0886.outlook.office365.com
 (2603:10b6:408:13c::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:51:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF00000096.mail.protection.outlook.com (10.167.245.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:51:21 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 18:50:59 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 18:50:58 -0800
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
Subject: [PATCH 2/2] hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()
Date: Tue, 8 Dec 2026 18:50:13 -0800
Message-ID: <20261209025018.1786193-3-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261209025018.1786193-1-xinmengs@nvidia.com>
References: <20261209025018.1786193-1-xinmengs@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000096:EE_|DS0PR12MB7631:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c6fcf97-a7ed-4e26-7068-08df559f4ec0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261022113327099003|261021123027099003|261022075727099003|10067099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	bkZYyMjAreSZz9X95OTbjx4WmVFDZzErHYmE0rf4lWBVekf4qygJJnqIg31aCEureloR4Xqo52DxqZDQO40a7XZVsyidmM5iHbzv/HlOZVQJwcEIVVFAk16Iug6M9nK4+wlB3Z98vPZCPkB+z8HOMKcnuJ9W0QbfHHXHV4+7STaWeK3kGi3qf+NVQRDHo2tWNCCWqSoz0CpGE6JR3QI9L5qTBkxi/3mJX2d9uXE+LhJY0gUyfM/aZJOw2O+tNWhnvrPkKDh4AYIas4ZH7Xxo37LaftVmuoRrirwq91s+FGYHmOtWuoH6ik4gtfiXoBb570OnfB+ZQhZGO2XIfRMT0k28bROns5pvicRD3oWGtDpFNg8a+maStdPgFml8KWBCmlPVGlPjmZ5qc05wCrxQxSPuZfEucAB7NdV/XXMMVMawQp5uDjYjoWp/mQNlnlw5WSVULjiHvrbHbfdEG9EYJsacLErbR+EjYkuANaXkhiSUfKCI/hdeslBRfyvohZQ8jhxcYlSGhP/b3dzyPofF5HJHZSoRAuZptwEbGDpaxKszyX8gIXKLNCC8apM4yMNrWcK9DX4BPzflkBhluWsqz79Ck21roKHVP0m09qG5n9U6qWrhT6Q/QnnXaZNERaju9VmJ0set16CydaNG99IRCqxs90Orh2dvIhGlXVht7DGYis4zajuxzvEZ6NhN4Q0l7vVYPBKqRR4VGibYzcHd6Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022113327099003)(261021123027099003)(261022075727099003)(10067099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oA8wA+d0y3Ikv7NO9gEfs+DPxuZoZO/ZkLhZcsYaMQ5WO09W7ZIVPnll5vbekrYq5TvGb7sbiIVRGPJUiTC8S3C09AUF+vmm5IpaOofmWG5RlgzeUnJiLwvekojynm17qGnZlwUv3Y4KLgFX4RMPRN6VElf7sng2JZY8aKbksZNQyg8QjAiq1rkXbYTGK80u1I3QFmLXlhAdAycnfHVWRfwOc5aIUGKBm0dN1UNBKK8zgIN4ruL9cX67z1S2WHxDhfr59s3ZGvlx6RNZJENzOG+tLABIUCpq7syP96eWt+8h2ywY6tbpQb5PPyex2bDSalvYzocORTdqRDqBobKPFUbrqVxBwUfxhwISbYVTFvHMeX2Ak65BIqK5ELT7WCM3SyBEEglVnqQzDVkV93raFIR341Htf4fwQjJcd1uBAVvktZdFoZs1KCO5aXDYDe1J
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:51:21.7481
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c6fcf97-a7ed-4e26-7068-08df559f4ec0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000096.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7631

In VF-control migration mode the upper half of BAR2 holds the
migration control registers. The driver limits the region info, read,
write and mmap to the lower half itself, but the BAR sizing that VFIO
shows in the configuration space still uses the physical size, and an
ioeventfd is accepted in the hidden half.

Report the size with get_bar_len(), so that the VFIO PCI core applies
it on these paths too, and remove the driver's own handlers. The
region flags and capabilities of BAR2 then follow the core's normal
BAR handling.

Suggested-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 124 +++---------------
 1 file changed, 19 insertions(+), 105 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index c82c59246a3f..7473abc01a25 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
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

