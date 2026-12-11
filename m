Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008032;
	b=m+zO+NXgrHgW8BwEJb6X3gPTknO4tG15ydgHjedyxgMgtKoohdnOYq7hO/elqhMedtih
	 +wNUzWhWk71uLZh3jNS0rZH2/hUsZkYZLEdY+KT+N3oa0tsr6iS1Ox2V1yq8A1dY3/DLw
	 9+VO8ycB8M1LO1VOxNVTGCSrV4xoSuoSnL1ts5CQdHXGZNq7FLrNa7VQod4avC+FA5I3O
	 WDfAdTGY91hlxi2NohaupZdnWn5e3OSbIHhqKzMZy2JzsyRI1BIfY3TDI7WNadt+8uaqm
	 34u66lnH8elkdoZNkaB5bJSNTkeB20UOyBn1C87WLCByBHKE4IpOip06rhIXELP1fQg==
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
	bh=ZxzbbAEQ+hBs+pO0fkt75P0mtUsk1JZXr5cx8h/TdeI=;
	b=LPeXjlvSr9u90+r3FWjiSW42X2tnap28/QWqCCOYCOr2WOabCNQ1iFK/c5VdD/ej/zwz
	 VSUgfm6Hw0Pq+bEmWJkhMR/SpzMWaSrcj57XfRC/172Ae/8bAWCAAyTsnbzcM6rkV26yI
	 8/ZncsWi2DIU7yqVRRHZbnn+fp0d+GVYFM9Q91/yF4uoJdNQu/RPGeKEoG6WkpHseTljJ
	 eyrKJtLaC73elEU7oUoVaTOIVZ3+4ZsQQiaz5wqSnIdsNYF65AiTtX0IrurfZV/gYnMdV
	 Lriiy8BrHNyiHa16aSU9HYbf+pc7CE566P7+76/kVfdI20SsQphw+X0UJA9whygPw9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jtqKxfd4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.29
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012029.outbound.protection.outlook.com [52.101.53.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189B8606A330;
	Fri, 11 Dec 2026 16:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jtqKxfd4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y9OJ4xb/D4jxctmKCT0M43t4WZ7KFRrmh3hWjZ2ip9fXf+MqHH65zavpuT+c9tDAOvuaz5vCCSQVyJcdIWtwQ9/rnC7xSaXwCdsR9db34tuCT7dJ/yHZg2Okhw+vGV5eZfzC+hudmTfd/mjr7uAztGfycM3XJd3ss71spB+wKaW/8DxtRrEPSiWFjB0B89Nnfk3j9eQB+TVcGpirDzaSsOh7evBOGGYuVEBnZmFw3OxnvtLC9zF7yQn0pSB55JdETvC84SMWb+oFnY9fglkeULmQXcX2FIDNlWuS/1lcfhAWoFFXcFHIuK+CVEZb7d12nsr9b0KnN3tVxZq8zMAQWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZxzbbAEQ+hBs+pO0fkt75P0mtUsk1JZXr5cx8h/TdeI=;
 b=uZ7sTkoZ4Z1y9d2tDCWqheF9LlmkOilssLE3cMJ8wJvWcTy5JKpyFycS6x3I+WrS3ZV/m2X2fci7EHUnnR6565pa0E95+AQVDckbHF6CAtV4U7C+6gsekk8IUPxl5tNiUonATY8/mXyRQPzFIkEQ66OB5C6XTLhsSnrBbiHRVSFXJsO4h36lJTLZw+JHL3CvhnUkm2iuSmXgJ4yOT6U8iw/UkZiHlGCWpYbuHQV+z/ukKZdaWhARK94u/5TX232q51xXlAVKRi+Qrrg83HYGMw3nPwx/i5E+pzttwcKQOMFDN8G4lYKX+9kVNuTwQBuzQ+0NCrGxa5BFdBUpGxmbpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZxzbbAEQ+hBs+pO0fkt75P0mtUsk1JZXr5cx8h/TdeI=;
 b=jtqKxfd479xHX79j1MFpMj536h/wpl2qg7OKiBqazZSDVpu/xOqv00GJh513ez0reeD5VpMpRoTFg8uAvZ4MjxEMQplv/68s3Rjg12i4/y3bwEbhbO6qRfd88eRoPQ1/eCO8E3y3rc17X2MYtTDm0QwVowxp2Y+PGKQM1IRG1e0GrdrA4gd+5dMuBPuCONcIk8DMj+VGc3cSloAzOk9VSAABKMn1bKEbe6MHntaS6FbYgUGw2/Fvas0l7QlG4d0ZV0ri3LEx2Gu1GnlVnzIR/FiLYwEh+DijtYBwejJPxNdpqDnM0yQ+nLmYLUwbaNzFpbw+gEVMORUkMcRfb+R7qA==
Received: from CH0PR03CA0202.namprd03.prod.outlook.com (2603:10b6:610:e4::27)
 by IA0PR12MB7530.namprd12.prod.outlook.com (2603:10b6:208:440::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 16:53:45 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:e4:cafe::a) by CH0PR03CA0202.outlook.office365.com
 (2603:10b6:610:e4::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 16:53:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 11 Dec 2026 16:53:45 +0000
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
Subject: [PATCH v2 1/2] vfio/pci: let a variant driver report the size of a BAR
Date: Fri, 11 Dec 2026 08:52:57 -0800
Message-ID: <20261211165300.3649359-2-xinmengs@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|IA0PR12MB7530:EE_
X-MS-Office365-Filtering-Correlation-Id: dde3cb0d-c750-4d7f-7ec4-08df57a751c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|5023799004|11063799006|6133799003|22082099003|18002099003|261022075727099003|10067099003|260925021311599003|261102130727099003|260925022911599003|260925021911599003|261022105027099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261026140227099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Jck/UuH8+cHWVX59CsIxxMs2EyL2JU+FixQgiLmjLZlBKYivWT+9ngTD6w4Wu2cZLybgMJidhb0NqVvkKw4nNROBIqrnVWtr+rOcnwM8RsPnCIeaoDq16RJWRhqJn3aG5268X4nP2hdZN0j2bNX8IsNODjIEx6SHBWl8lvxEsGnyH5ezgSZSgPhLEC0wOuDnSdc+CCroZBQvHJda+PIeoJH/LDGVxVcfYmMrbT4uEmaF6OBGOQgvFCPmHIkg93A7Lk02GabxLSmyThThe/Y5tyq3Qxt8ZP+A2ad30Oo48Kx+I2I2sNqE9/NcHK4EzD0MoRMpqRJunPsx0l+jHRAO0PdtHocLDhA6FhsiSnJoUx10ECgjoxjLxaOoThKGPcC/HOd9xmC2frTmuqn7hEnnuKXitCBHYFuowt2XTscQcKF/gLGXBGcHHZzZZ4XGsx4KhH8U1zCXtKunIgnSCe4nz5dDxqYplm3Qe1o22FFrGp2A6DIjzbzMX4n7MsSsuYMO6dyMRJyPBl2tO5q5iTx4DVdWtpeQ6R/VJMsr9maKPCSaRGBGKa/PVuK7wISnq1gjh5KfLpGXmm2+odcPoWkT9ENOJKL9jYAs9SjARoXVhd9H1AqXqPTra7tGxLW4lw1ib3RSHlXJg1+LMpHGQHS465vUwvwfDcVadRVWsV8jDzc9NMCgjcLkCSxg0EkxKJKejo6NOm4VIBdnsBmxIoS8bQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(5023799004)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(10067099003)(260925021311599003)(261102130727099003)(260925022911599003)(260925021911599003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026140227099003)(56012099006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xd/DM8hOjq7cHVZZEwPWoNKLQ7pJ1WyF7/YN5NoYMgGJTL/xvv+XrZIBk9lShdO0861N/gJXk3k5CjVoTnbbnKfEYyeOSe9Y1p6XCu9o/lW+vBlHtq01FpgIIyoGkefSiP7+He66DK8BVKcPgcRLtMB9kBfPhP08sfQRPXosTWmxvdoL1Y2djB98eleVwG5sLRU2eaMiXzxBSpd7olb4TxT38devyoZPgp9UghCdDLuScXNezXLkEFHkRxL5KM/Nixwj2JjONMumXR8ilOXQXFlA60TKjFGFn9BF3aei7ffqzsIEj8qw5vJQoBztvQ7dhSt3F6/8afJxT9bqAl7xwIukVC28cpZPfKlCfsQRiXS7ZVBvEsNdldTCegNPxg9D+xVpdvNW8dZ87zVbB1YXa/FQvgOEHHjL2LTW2p6AnNdo5aKbgukZI5vZ8wfUhB9H
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:53:45.1495
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dde3cb0d-c750-4d7f-7ec4-08df57a751c4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7530

A variant driver may expose a BAR smaller than the physical PCI
resource, as hisi_acc_vfio_pci does to hide migration control registers
in the upper half of BAR2.

Previously, such a driver had to intercept region info, read, write and
mmap itself, while configuration space BAR sizing, ioeventfd and dma-buf
export still used the physical resource length.

Add a get_bar_len() callback to struct vfio_pci_device_ops and use its
return value, capped at the PCI resource length, across standard BAR
handling in the VFIO PCI core. Disable mmap when a BAR is shortened to a
size that is not page aligned, so that a page-granularity mmap or DMA
mapping cannot expose the hidden part of the BAR.

Suggested-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c |  7 ++++---
 drivers/vfio/pci/vfio_pci_core.c   | 20 +++++++++++++++++---
 drivers/vfio/pci/vfio_pci_dmabuf.c |  2 +-
 drivers/vfio/pci/vfio_pci_rdwr.c   |  5 ++---
 include/linux/vfio_pci_core.h      | 26 ++++++++++++++++++++++++++
 5 files changed, 50 insertions(+), 10 deletions(-)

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
index 511dcb49d2f6..62ac6f1f3e8d 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -202,6 +202,7 @@ static void vfio_pci_probe_mmaps(struct vfio_pci_core_device *vdev)
 
 	for (i = 0; i < PCI_STD_NUM_BARS; i++) {
 		int bar = i + PCI_STD_RESOURCES;
+		resource_size_t presented_size;
 
 		res = &vdev->pdev->resource[bar];
 
@@ -219,6 +220,20 @@ static void vfio_pci_probe_mmaps(struct vfio_pci_core_device *vdev)
 		if (!resource_size(res))
 			goto no_mmap;
 
+		presented_size = vfio_pci_bar_len(vdev, bar);
+
+		/*
+		 * Skip BARs presented as unimplemented and any cases where
+		 * a BAR without a page-aligned size (sub-page or broken, non-
+		 * power-of-2) is presented and smaller than the physical
+		 * resource, risking DMA exposure of the physical BAR beyond
+		 * the presented extent.
+		 */
+		if (!presented_size ||
+		    ((presented_size & ~PAGE_MASK) &&
+		     presented_size < resource_size(res)))
+			goto no_mmap;
+
 		if (resource_size(res) >= PAGE_SIZE) {
 			vdev->bar_mmap_supported[bar] = true;
 			continue;
@@ -1134,7 +1149,7 @@ int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
 		break;
 	case VFIO_PCI_BAR0_REGION_INDEX ... VFIO_PCI_BAR5_REGION_INDEX:
 		info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
-		info->size = pci_resource_len(pdev, info->index);
+		info->size = vfio_pci_bar_len(vdev, info->index);
 		if (!info->size) {
 			info->flags = 0;
 			break;
@@ -1806,7 +1821,6 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
 {
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
-	struct pci_dev *pdev = vdev->pdev;
 	unsigned int index;
 	u64 phys_len, req_len, pgoff, req_start;
 	void __iomem *bar_io;
@@ -1833,7 +1847,7 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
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
index 2f3fa2787737..673af397dd37 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -59,6 +59,13 @@ struct vfio_pci_region {
 	u32				flags;
 };
 
+/**
+ * struct vfio_pci_device_ops - VFIO PCI variant driver callbacks
+ *
+ * @get_dmabuf_phys: Optional, fill in the physical ranges of a dma-buf export
+ * @get_bar_len: Optional, BAR length presented to userspace: zero for
+ *		 unimplemented, otherwise a power of two. Fixed while open.
+ */
 struct vfio_pci_device_ops {
 	int (*get_dmabuf_phys)(struct vfio_pci_core_device *vdev,
 			       struct p2pdma_provider **provider,
@@ -66,6 +73,8 @@ struct vfio_pci_device_ops {
 			       struct phys_vec *phys_vec,
 			       struct vfio_region_dma_range *dma_ranges,
 			       size_t nr_ranges);
+	resource_size_t (*get_bar_len)(struct vfio_pci_core_device *vdev,
+				       int bar);
 };
 
 #if IS_ENABLED(CONFIG_VFIO_PCI_DMABUF)
@@ -256,6 +265,23 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *vdev, unsigned int bar)
 	return vdev->barmap[bar];
 }
 
+/*
+ * Length of a standard BAR as presented to userspace: the variant driver's
+ * get_bar_len() if it has one, capped at the length of the PCI resource,
+ * otherwise the length of the PCI resource.
+ */
+static inline resource_size_t
+vfio_pci_bar_len(struct vfio_pci_core_device *vdev, int bar)
+{
+	resource_size_t len = pci_resource_len(vdev->pdev, bar);
+
+	if (bar < PCI_STD_NUM_BARS && vdev->pci_ops &&
+	    vdev->pci_ops->get_bar_len)
+		len = min(vdev->pci_ops->get_bar_len(vdev, bar), len);
+
+	return len;
+}
+
 int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
 				 struct phys_vec *phys);
 
-- 
2.43.7

