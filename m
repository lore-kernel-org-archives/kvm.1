Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796784682;
	b=dG806DE3i2AgjQZKELtT79hKZARe/uKmrWNyKy72v8aTFjf9yYdL4GAMltZ/fs+Kapph
	 L6ChVep9LpIgWpLlG2YJNbdx9KSVH+Fhc4/H187oMfTlTla34qXcTAAIhCAbrXk/xtkOI
	 jwGfg5tNTMoYRcf1GdSdfL1o/KqcHuATN5Hlq6MuQbHpgwxvXXRhroQPccRWRCQHO+RMs
	 oDuInY932Ptjihp6Po17yIJDn6RCVgfmi9ltctbTCtiv+mIV5UYdwi3BeJve8O7o3/k6O
	 pun/Eh0En1h+EJeKMmv8zuQLk0v5Ru+bTOKhXwblKtqgSckjw13uSka0NNmbXrYmulw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784682;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mSJLJ2NVykakZEbo88G3ecxsMLGnHaVRyNVVhGBcc8c=;
	b=EGNZyFDyEpwc77ygc8oAdSopgK+/xBp8IVfhJj+HeQV6ms+Vy701jrMDUnkJ5Hlou/8h
	 +UKHhGRbFtcRRJBlVTTDeXlRh+ShPIVbxsN5yMmNkG7KI2ULdwaMp5o6HCFxvqkIkBpvl
	 MyhydWarK0HzEj1j1wiSfhidH/AdtYyDdq2c3SsmcR+xToMyZ0nNuPRm5uyX4QO7/eCRp
	 /0nuQk3c03Pk9wLl/MD2f52ZykQAkJ0wfyR/WJyqiNRH30tiPzO61bruzFu5640fhB8Kt
	 cJgQ0zd6yROPDgT6JBtqgUpM8iunY92RiNLgJGEC11JJ6gAVCVbJ3kbajwEc8tPAWiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NNCNEgNc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012023.outbound.protection.outlook.com [40.107.209.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CBC606A31D;
	Wed,  9 Dec 2026 02:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NNCNEgNc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OQ3gz1TxSGx9zIcen37AeVS0Ok+u+bLg3RgroUp8bFfc7h4yNgxMRRYBEa7aOcDlGolm7dukvl09yBSkfHteyKNw6SbsHbSIIzzTIeaqJbkTIxXAcXjFbywY6DfTRw0h1OWR7EYdLgjSDbOnvqPdiE6mahEmVJvTQt1/rZ+QQgQLCEjyzs81LYkES2gpb5w4e42gZRNy8bXme7Jl2MKK7M7Wt/gBu2tC3YQV4kNfEDAfztvEkABj7Zkc0N+l18VQJNxE/H2FJSC6Pvua4s+t4fuMkOwcK+parkfrhd7fyhiIUq7DuaY8qZVUk1+YEka7OneslLo1+Kcy4LtAkVYu0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mSJLJ2NVykakZEbo88G3ecxsMLGnHaVRyNVVhGBcc8c=;
 b=C+nrzQN+C0hIGUMG7k5PXFuLl+KA1QmU2rTSxPjuQ1rtEygSmkTppRlLmsjoUlxsz6Lcl9smAX4LmxsJC8ew1CMDNBmjbEmqaUFlGM2yWZtt3uS6QCcRf19/0MTut0PasQvA7JjyLS6igGbbqC7YhuQInJphBjVXSLyOSCGv63bkIW9toC6r105e6wC23famYnNXCbO/esvtFXXJVpZDV92Q2u7XrBgF4HsyHaZfF4n/FpMXaHKvqfw07D6rwlvjmUYLFkoFeUoktRBdecmQo3aEULqPy6bkjGk1leWvI/XVbStZElNc6aEvu559pBO4ObEjUTiMp+gD3PfLKQw67A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mSJLJ2NVykakZEbo88G3ecxsMLGnHaVRyNVVhGBcc8c=;
 b=NNCNEgNcN6JG+yz/xYylKLlVsPGhl0n779VxzdNcnYDg7ETb51Kr3aOYpTZKQp4v+GhMq6rpaj3MVCFdWea2mBbTbE14OG1rRKceu+iv8L8un1+Cmyrsl0/dlyowuLT7ikRlChWL12qZR5osRiWcJJMGzxAtsq8AOFyaVBIATEe4f+nrk2m0DVOc5w2eSRrHm4+GXvYIEJc+OglY3oqwNvQbTXtR3Ee/K80tr5984xz2aBZYUNBX9P587RbPKAXuFQL3KcaW6GO234w6DvLv0Cq8x4nvJN0DPKY/kmsf0HWSuFNRvxDnFmQgafaykcR4MhihIEHP5dMdJjBiddKvBQ==
Received: from BN9PR03CA0213.namprd03.prod.outlook.com (2603:10b6:408:f8::8)
 by LV1PR12MB365848.namprd12.prod.outlook.com (2603:10b6:408:50d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:51:17 +0000
Received: from BN7PEPF00000095.namprd03.prod.outlook.com
 (2603:10b6:408:f8:cafe::17) by BN9PR03CA0213.outlook.office365.com
 (2603:10b6:408:f8::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Wed, 9
 Dec 2026 02:51:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF00000095.mail.protection.outlook.com (10.167.245.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:51:17 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 18:50:56 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 18:50:55 -0800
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
Subject: [PATCH 0/2] vfio/pci: let a variant driver report the size of a BAR
Date: Tue, 8 Dec 2026 18:50:11 -0800
Message-ID: <20261209025018.1786193-1-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000095:EE_|LV1PR12MB365848:EE_
X-MS-Office365-Filtering-Correlation-Id: c12a203c-24fd-40b8-60ba-08df559f4c4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|5023799004|11063799006|6133799003|261021121427099003|261021123027099003|261009223027099003|13003099007|261102123227099003|18002099003|261102130727099003|56012099006|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9d8qLvoJii5x3QrlUKJg8W+XpQTbqWQBU2Va2Ze8FINu5WVBTkhOQatfJVf66eeSX2MeMBs+49BFNfRv6YkbGLpZNvMYZsK9dje1Ctgr+5YgA+2SnNhkE2bUXaQWNdsdwZZSWl4Yr/aPGr+WqKBXDtQRPbmLZA2LqgO1z2G4tZSpW0phZ0LX4StBehXHMnsIBG/2VgGDA1ey5nekpFnBX6PassCTd8mfes4+KENlEmv9vO1kxA1BTP0pig5mm3XYSBAaihu4y15+dHteiOSq63VrqGN1aRo5yCjzzu/7Trtu1FxhJDkKGHAIN0a87Rhar0JyLB65/t46zBn+90PZAI+pv2ZLkRdKWoTzbMh+4fYd+Jo2uOKMZhdYtEorV3qwX179Y153BeZQ1tiUhJQoZon7t5V6wlF4sRgTIo1bZI89l0OCu7j5jed2o1kIuTiGRu+/0cxtYrzV1ncU3qaNpf6m9GZg/dCZG2+gNe4cxuCQqB5BrlrEBGssT8W0fLpUFkW4Mdu7mXJYhEcoP1SWK9/8TGRg0TtYjfKL71fc1z6NMYt6MKj6d3NbGUawPAIrPv5QOyVKB89HThwId/ZmoeSzq7m+/2sQRe0BzBTy0fWY+tT8nXtMLPPQdS3jBx6QFfq3sOWlDe62s+Jwpq1PlPbA/bcHBySsMlS38AYEvOKAgILejRPn0c0eqTBMm9C4UaNDjmrin9HBu3Nv3MqawQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(5023799004)(11063799006)(6133799003)(261021121427099003)(261021123027099003)(261009223027099003)(13003099007)(261102123227099003)(18002099003)(261102130727099003)(56012099006)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Z+guxJuEMXjwyAwrdQQ97qKF24Tb7mqwLLhgoQx8CfjObpzULBHpsMfEUO2b57krKkt/sqcVNGV/1wGhgxtvaaMxVK+ljJ4prfCmw4nCFtT9DGj3TQwJFWi6TTPyFXa3sp+RJARksMVlCzNTsVaVv6NUUAb+4UCD/ov3GDRS9lCjORFbm0SI6AkDyxoqk2uTDEKNblw4ohrjsAaLbfbFq1ejciornqXy2+fYXTgH6rYnMG/fz+SG5AzWPHbACC3LjUYnalfcwLlM9gjUkEHqDxKmJfQ+gHn/pjz1qbB34zKiZRY3ZJ0wx1txCCYPry/IGUlQ6U4GMsSf7+aWh4ynWsrqM51NH4N4IWwAvTeWZFYwPbGxQPFDnFtX5Vg7ELKfSQMNydkXhlQ+5iaB95BaxaqKFBj83u/KxIHzejS0R0iMBakAH56Dn7oRXx/lkSp9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:51:17.6165
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c12a203c-24fd-40b8-60ba-08df559f4c4a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000095.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB365848

A variant driver may present a device whose BAR is smaller than the BAR
of the hardware. This series lets such a driver report the size of a BAR
through a callback, as Alex suggested off-list, and makes the VFIO PCI
core use that size wherever it handles the BAR.

The need comes from the nova-vgpu variant driver [1]. In its review Alex
asked why the driver limits BAR1 itself instead of exposing the BAR of
the VF and excluding the part the vGPU does not implement with the
per-BAR excluded ranges [2]. For a vGPU the size of the framebuffer BAR
is a property of the vGPU type. The driver learns it when it creates the
vGPU instance in open_device(), and it can be a different one at the
next open, while an excluded range has to be set before the device is
registered. It would also show the guest a BAR of the VF's size, 4 GiB
on our test system, of which the vGPU implements 256 MiB.

Patch 1 adds get_bar_len() to struct vfio_pci_device_ops and
vfio_pci_bar_len(), which the core now uses for the region info, the BAR
sizing in the configuration space, read, write, mmap, ioeventfd and the
default dma-buf export. The callback is asked about the six standard
BARs only; the ROM, which vfio_pci_bar_rw() also serves, keeps its size.

Patch 2 converts hisi_acc_vfio_pci to the callback, which Alex suggested
as a second user of the new interface next to nova-vgpu. That driver
hides the upper half of BAR2 in one mode with its own access check and
read, write, mmap and region info handlers, and its
hisi_acc_get_resource_len() is practically the callback already. The
conversion removes those handlers. The size of the BAR2 region and the
bounds of read, write and mmap do not change. It also closes two gaps:
the BAR sizing through VFIO's configuration space now shows the same
half, and an ioeventfd in the hidden half is refused. The mmap flag and
capabilities of BAR2 now come from the core.

An integration branch with the nova-vgpu driver on top of these two
patches is at [3].

[1] https://lore.kernel.org/r/20261204144900.286240-1-xinmengs@nvidia.com
[2] https://lore.kernel.org/r/20261206123843.1727988-1-mhonap@nvidia.com
[3] https://github.com/xinmengsong/linux/commits/nova-vgpu-vfio-v5-bar1-per-open-size

Simon Song (2):
  vfio/pci: let a variant driver report the size of a BAR
  hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 124 +++---------------
 drivers/vfio/pci/vfio_pci_config.c            |   7 +-
 drivers/vfio/pci/vfio_pci_core.c              |   9 +-
 drivers/vfio/pci/vfio_pci_dmabuf.c            |   2 +-
 drivers/vfio/pci/vfio_pci_rdwr.c              |   5 +-
 include/linux/vfio_pci_core.h                 |  20 +++
 6 files changed, 52 insertions(+), 115 deletions(-)


base-commit: fc7e17f25a5c45af2d5b2e377d7766d5cec16e1c
-- 
2.43.7

