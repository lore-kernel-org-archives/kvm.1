Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796784700;
	b=paTGzrLtRub2jB9G/GpD9f8cJhDq4Km0O+sQGMnzBlX5m98g5vcpjI5YKR/LpRhYIMfh
	 diZsqryU4p3jwu7vez4VUoCwtHLbv59As+Fw1ZP68Z2CeYClC5Ydv+EHEmmgxdwn7sarc
	 eZxymhjMKMaz+o+TzW7dvM6CJ70Z37zoxNddL2DGYREwIV46zVtrPcXFTQzTr2Q3pTVJq
	 2TeW4XZiZ1OT2+eYU/qYo+J10nT5qlzVbkcflL+43uFZTR4m9a6S2EGWD2LmaZhfQbmvO
	 o0rdL2SYKkGBZ6m6AS377hBLr4tDuFuDfs+DH//BRbYPdyTtZv5gw/JN82/HDojRs+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784700;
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
	bh=1xJtrXkt34GDe0e7SjzGGvQzGyzlQk65dXFa5ow6xwA=;
	b=wuAYROsE/9Z8X3uhBggzRIDe4M4trDoDlKHs3lSl+YwpVfeUqgtPH8ArIFWRDBqAS0yH
	 YPl/77xCEcWmMegxzw+mYT7U6eHxJ7SYTe8R0BW3bYNn+BcyWWKxTfcrKX9PW02BX9k3r
	 3MpM12nCjc6m3/bOFiwGbYQTXyEU0QCEGWV20DDZnKASvYgwVpekWFAYXei5nu7+W6/1A
	 Klp//bv5VwPsIEGqskv2m/GTycDd56TU98qWbbiwEOHF/4MM6LQmklnYkGHqoqG+4NPU8
	 3AjBodp7oWyZp+LkOunDj1z1uSEMthJU4J0OgH27ya9EWLWnKNbdhR6Ak6CJIXaNwdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bhqxrswk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.47
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010047.outbound.protection.outlook.com [52.101.46.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F73B606A32D;
	Wed,  9 Dec 2026 02:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F73B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bhqxrswk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DC9U23ysyJIiaY+3IiQeHLLl26mbcT8l3iQx3atjEfc1oxj7lX+dLs9paBBplbvPa0QkLDQDirCyuWu/gk1sDUTg0T6geqFbvZ69xWR6msVHiIkFi2hAmIwNAx/9YohI1jZZjT4WJqcaYshEBTISx+wzX1qxyQ9qpos0tV7MXMk47LXre/8n7aj8JmtgJBG10QpD0hN/BeFwcPfwMXPKXDcIb4j7SPXKKnpdgNAcbhu2Lg6tJ2TnjZGhzMeyqzUgxiOkQBD2cxgDVLzfVvj2kDkfbsWsR6uaXyQY9I7zOGCnpFLGAazr3o8fPPTWNqTXXibhirFqxbCQUxrEKif00A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1xJtrXkt34GDe0e7SjzGGvQzGyzlQk65dXFa5ow6xwA=;
 b=nNsxNyOIaeTIqfb1ZaEnm+MyAW4rvbGydJElT5fxUT/vDveVaXDyb1JgEAtPXa9YD0IQrr+R2ssxarFX33cy1khCYFlgFOd+Rm/U0S1nLESfgvBgrdxjMqafTSHYSU4DYCiDcjeRkujwqfMk6eMW0HUO9S0HL9gNJGk5D1bAqfPA4bbWE6s0MP9vYlgVaoF13GRY5CKQTODEmLyIU1e8Z3XeTDNVQZKCXOl4OeWV12iDFr/b0QcpjVJ4GHe59RCZXB/J7/KjkqsZRfpkWD/6DXHprTKMRrQiUjGvx1/T07FoW1Ld6sQR787TWjS4/5qXXofdCF3qFrXu3Vri2YYuLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1xJtrXkt34GDe0e7SjzGGvQzGyzlQk65dXFa5ow6xwA=;
 b=bhqxrswkI9zkBGQLME7z7BlmnS2mAdgrLMXJZ7Grm5afe037uWbYS0l18Ddya25x3CrDxVEgSfC+0Ae6I/+baabAqcKrFfXioP3EMNzisOHqX4aNHXbsOarvrOfYxwWhCkqvFaXoEzZW0NcPRp5qjb7i92F/F85LSXB8w0cvRaRFwxeUtNXyQNstWiM2PDiE/gLpuG0ey7VpPLD2u15oTXhIrXcLPN2KVelaoKPAweC8QddouZpT8vhxtOxszHGeR3wamo2AleoI6qzBUdFJOgd5YUoiPXfiar+ToXHeP9qN0+H6gbKhpJeeOAxE4Yp5d/iiCfaG8T29NLuHAIyS1g==
Received: from BN0PR04CA0053.namprd04.prod.outlook.com (2603:10b6:408:e8::28)
 by CY5PR12MB6275.namprd12.prod.outlook.com (2603:10b6:930:20::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:51:21 +0000
Received: from BN7PEPF00000094.namprd03.prod.outlook.com
 (2603:10b6:408:e8:cafe::57) by BN0PR04CA0053.outlook.office365.com
 (2603:10b6:408:e8::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:51:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF00000094.mail.protection.outlook.com (10.167.245.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:51:20 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 18:50:58 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 18:50:56 -0800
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
Subject: [PATCH 1/2] vfio/pci: let a variant driver report the size of a BAR
Date: Tue, 8 Dec 2026 18:50:12 -0800
Message-ID: <20261209025018.1786193-2-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000094:EE_|CY5PR12MB6275:EE_
X-MS-Office365-Filtering-Correlation-Id: 38ae17d5-2f00-4ffb-508b-08df559f4e14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925022911599003|260925021311599003|56012099006|260925021911599003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4TONG5jmTzvMRJc+nXatCyB6fHVyRNLl52JE18JSTwzuYRYRGfg7R/+wxi8lYMKB8Uaa/J2WT9GDWmM+u905/qgQ7xNh04FozhhmdphPDNCrI4eDa6DcEmj2Z23z20rFggA/tDaXZZEWN4/GXNaMlIMjPgciZ9vFPBIGf37WyTVhOz4p/Vjol86HQu0tEObicF3A/o8Nois8RPZ1mNHmo1moZx4vx7arFRs4bIUc0UXm2Z2JFCQTWKye5gTFuf+B1s0Dnn9assSMRSt6YeElmk5qim6VazBZNnHYcqMghocSSD9gqfBQfdIBxtyAPPynDcMV9PerfQA7juLD0PBqjv7VNuL9xjoYJNPQDJWxV+Hya2J78i2HXAVtw7t2aFUEqeyvu/PD/epOH1J885HvBkkt1rkpNzMmMp68MIZcotiUu7cQZeaU3K/hiQz0o4kSpQIoy2HnmOKWHqgbUwiRWWBzC7W8Cl4iS81BETD+/VYzd4O6s/aP6rBfNbUg+pvI0jx7bYyhDcLioFuBKPiDQtHhsLCYhPw/Of30Afvt/j0z2wE6TALPeKjvz1UCBAuMGq1nM4EaBph0XCoqZrDU7FSQ8CE0yggdUTGpEbbhE2pvoNcLj+tKa+dkT4r6UBW7aTYnFPip8lRndf0tIn+hWkoPwrY5R5VCSbplisjX0ioEvopl8ykUyqVcmanrJBHj0e34vnOuPy/yYcqNm0U+6Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(56012099006)(260925021911599003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rmDkRUfCJLKUJuWwecfojNeR8X3SUwNw5bhUVjEBv//aIxE2d8xPU3lpg/TQ6IKjDCLW1k8+1XMo2fUKSD505oFAd6KutGKy4F5BK0uqhgkncWac+Lf8EQV8D7W1SyfSWAqr9ggsSldsiMK9VPo+Kokd7cSob3MUZLkoGmKSmC8b+vvd/NCoq0WrkpMXr0ZpFMHvEErxXcFLbkaUsNMtGh2m9kG01lTPYHWFuLKsyzjyvY0i2dmJtlxHtyHp0M/P+BejAN5jUubS9pfh2lS/lmUpcxjCWfXKkkMstUy3rmBtBycLccfJ2dxv23nKnoEnGsgRvKvGpGSMcJSpTiEu+eIT55rghaZU8dByY+oOG5h3n9MQfDvSveCIRxNixqCQEyeChORPaKkps5KmUSS4/7WYViA+7x+1mKnUnRrOxZop0ZxxMSoPfvTV3EKyY7HP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:51:20.6175
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38ae17d5-2f00-4ffb-508b-08df559f4e14
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000094.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6275

A variant driver may present a device whose BAR is smaller than the
BAR of the hardware. hisi_acc_vfio_pci hides the migration control
registers in the upper half of BAR2. The NVIDIA vGPU, whose driver is
in review, is another example: the size of its framebuffer BAR depends
on the vGPU type.

Today a variant driver has to intercept the region info, read, write
and mmap itself to do that, and the BAR sizing in the configuration
space, ioeventfd and dma-buf export still use the size of the hardware.

Add a get_bar_len() callback to struct vfio_pci_device_ops. A variant
driver that implements it returns its own size for a BAR, and the core
uses that size instead of the size of the PCI resource in its handling
of the standard BARs, including the default dma-buf export.

The variant driver then no longer has to intercept the region info,
read, write and mmap. It only reports the size, and the core uses it
for the presentation of the BAR and for access bounds, including the
BAR sizing in the configuration space and ioeventfd.

Suggested-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c |  7 ++++---
 drivers/vfio/pci/vfio_pci_core.c   |  9 ++++++---
 drivers/vfio/pci/vfio_pci_dmabuf.c |  2 +-
 drivers/vfio/pci/vfio_pci_rdwr.c   |  5 ++---
 include/linux/vfio_pci_core.h      | 20 ++++++++++++++++++++
 5 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 9914f3ac69ae..d709a4c2e691 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -474,7 +474,7 @@ static void vfio_bar_fixup(struct vfio_pci_core_device *vdev)
 	struct pci_dev *pdev = vdev->pdev;
 	int i;
 	__le32 *vbar;
-	u64 mask;
+	u64 mask, len;
 
 	if (!vdev->bardirty)
 		return;
@@ -484,12 +484,13 @@ static void vfio_bar_fixup(struct vfio_pci_core_device *vdev)
 	for (i = 0; i < PCI_STD_NUM_BARS; i++, vbar++) {
 		int bar = i + PCI_STD_RESOURCES;
 
-		if (!pci_resource_start(pdev, bar)) {
+		len = vfio_pci_bar_len(vdev, bar);
+		if (!pci_resource_start(pdev, bar) || !len) {
 			*vbar = 0; /* Unmapped by host = unimplemented to user */
 			continue;
 		}
 
-		mask = ~(pci_resource_len(pdev, bar) - 1);
+		mask = ~(len - 1);
 
 		*vbar &= cpu_to_le32((u32)mask);
 		*vbar |= vfio_generate_bar_flags(pdev, bar);
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 511dcb49d2f6..03e12b1e4363 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -219,6 +219,10 @@ static void vfio_pci_probe_mmaps(struct vfio_pci_core_device *vdev)
 		if (!resource_size(res))
 			goto no_mmap;
 
+		/* The variant driver presents this BAR as not implemented */
+		if (!vfio_pci_bar_len(vdev, bar))
+			goto no_mmap;
+
 		if (resource_size(res) >= PAGE_SIZE) {
 			vdev->bar_mmap_supported[bar] = true;
 			continue;
@@ -1134,7 +1138,7 @@ int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
 		break;
 	case VFIO_PCI_BAR0_REGION_INDEX ... VFIO_PCI_BAR5_REGION_INDEX:
 		info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
-		info->size = pci_resource_len(pdev, info->index);
+		info->size = vfio_pci_bar_len(vdev, info->index);
 		if (!info->size) {
 			info->flags = 0;
 			break;
@@ -1806,7 +1810,6 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
 {
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
-	struct pci_dev *pdev = vdev->pdev;
 	unsigned int index;
 	u64 phys_len, req_len, pgoff, req_start;
 	void __iomem *bar_io;
@@ -1833,7 +1836,7 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
 	if (!vdev->bar_mmap_supported[index])
 		return -EINVAL;
 
-	phys_len = PAGE_ALIGN(pci_resource_len(pdev, index));
+	phys_len = PAGE_ALIGN(vfio_pci_bar_len(vdev, index));
 	req_len = vma->vm_end - vma->vm_start;
 	pgoff = vma->vm_pgoff &
 		((1U << (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT)) - 1);
diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
index c16f460c01d6..cdaf4c711687 100644
--- a/drivers/vfio/pci/vfio_pci_dmabuf.c
+++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
@@ -185,7 +185,7 @@ int vfio_pci_core_get_dmabuf_phys(struct vfio_pci_core_device *vdev,
 	return vfio_pci_core_fill_phys_vec(
 		phys_vec, dma_ranges, nr_ranges,
 		pci_resource_start(pdev, region_index),
-		pci_resource_len(pdev, region_index));
+		vfio_pci_bar_len(vdev, region_index));
 }
 EXPORT_SYMBOL_GPL(vfio_pci_core_get_dmabuf_phys);
 
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index df8848087681..f1ff5d9cce7e 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -212,7 +212,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	enum vfio_pci_io_width max_width = VFIO_PCI_IO_WIDTH_8;
 
 	if (pci_resource_start(pdev, bar))
-		end = pci_resource_len(pdev, bar);
+		end = vfio_pci_bar_len(vdev, bar);
 	else if (bar == PCI_ROM_RESOURCE && pdev->rom && pdev->romlen)
 		end = roundup_pow_of_two(pdev->romlen);
 	else
@@ -404,7 +404,6 @@ static void vfio_pci_ioeventfd_thread(void *opaque, void *unused)
 int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 		       uint64_t data, int count, int fd)
 {
-	struct pci_dev *pdev = vdev->pdev;
 	loff_t pos = offset & VFIO_PCI_OFFSET_MASK;
 	int ret, bar = VFIO_PCI_OFFSET_TO_INDEX(offset);
 	struct vfio_pci_ioeventfd *ioeventfd;
@@ -414,7 +413,7 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 	if (bar > VFIO_PCI_BAR5_REGION_INDEX)
 		return -EINVAL;
 
-	if (pos + count > pci_resource_len(pdev, bar))
+	if (pos + count > vfio_pci_bar_len(vdev, bar))
 		return -EINVAL;
 
 	/* Disallow ioeventfds working around MSI-X table writes */
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737..c20151aee94c 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -66,6 +66,12 @@ struct vfio_pci_device_ops {
 			       struct phys_vec *phys_vec,
 			       struct vfio_region_dma_range *dma_ranges,
 			       size_t nr_ranges);
+	/*
+	 * Optional, BAR length presented to userspace. Not checked: resource
+	 * size, zero or a smaller power of two >= PAGE_SIZE; fixed while open.
+	 */
+	resource_size_t (*get_bar_len)(struct vfio_pci_core_device *vdev,
+				       int bar);
 };
 
 #if IS_ENABLED(CONFIG_VFIO_PCI_DMABUF)
@@ -256,6 +262,20 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *vdev, unsigned int bar)
 	return vdev->barmap[bar];
 }
 
+/*
+ * Length of a standard BAR as presented to userspace: the variant driver's
+ * get_bar_len() if it has one, otherwise the length of the PCI resource.
+ */
+static inline resource_size_t
+vfio_pci_bar_len(struct vfio_pci_core_device *vdev, int bar)
+{
+	if (bar < PCI_STD_NUM_BARS && vdev->pci_ops &&
+	    vdev->pci_ops->get_bar_len)
+		return vdev->pci_ops->get_bar_len(vdev, bar);
+
+	return pci_resource_len(vdev->pdev, bar);
+}
+
 int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
 				 struct phys_vec *phys);
 
-- 
2.43.7

