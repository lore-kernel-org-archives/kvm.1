Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008031;
	b=hYehjauG7nnT4nlA/gnpUEukLocymbfoRWZzBXpLU9UT9OWASxMx7NQpOK4dyadJ8wAp
	 MOtRjmcgCFUKQfj16SiUhnzSB2XzYW9bQFoiCqLs1+o569oeqlNty9GNIL64jOwny5XgL
	 lTEYVKF7fvZnrgwbL+XFAedxDmUJDOS6Dg8hVvnapPYlU4zXimTSFqhv3A3vnPuTQmgP9
	 0HZC8cYi7IE3RmnjGqXjUzEW933Asjh38RJjsm5d2Z/QYzx661qTvS2aXSyAxD4yPp7a5
	 YewFCY0p9e2Hri5QkAVS6v7vvWZAmdbFHU6dUzAGg5Psl7qXRHGy7+utxWm0XQ13QnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008031;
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
	bh=jKMlPOwLVveZNwGEnKxpFcIVFFeOG0WyCPmNJvdLYUI=;
	b=nrGxQGFqXgACdTnliWPpCpcLrat/7HoONzuJrGhxO5HnVN3yfzQYdhxZAmh1W0B5b6qq
	 1fXmdKVi9xLM56in8GMmB43wLwrI2snNB46O/CZWI8/uwsxuvvdnjWp8s2Ut0N1ZFiWEZ
	 kTMBmC5CCWubkGeH0n8YhBxU5bWwsnuaTSVrBIIYAIqc2Mol4tCVyDiFcUOC3ZJ3BioMS
	 lY0ahW7+gGnHBX6j7J87Ot9OY1c1FFZsTdda6JGZ/f3mSAzc6wp//1HmYV7uHAxn2vEzt
	 PTpV5uz1iuU5T0j4lIT+s0o4EZujHSGf+AeaGFA2zRopj0pSqyZlXMURivRjO1ciz9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BrQprGGu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.47
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011047.outbound.protection.outlook.com [40.93.194.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D345606A31D;
	Fri, 11 Dec 2026 16:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D345606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BrQprGGu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A8XpmkrX0ifx1MMpB7R3QOdIffwYEgnBZkYWb0KFv3zy8x06b17g+j4Sfu9+OYOPiRxwaKf0GAmAWKYdZSF3lirJ+iwdhO5E6dAVQ0sukL5+M8v7xijfsIJ+97RGNxHLnEp7J1kTX0kkNP1PeiChrmTgXdPnMDV710UX6n3QGAbmPh8D/rXPg799zihiKWkPkVfKA6M0SX8zueSPSJwVevdlldckNj5/P+WNPVC1EA/rXjz5SV1asGr7a2Sdi7jsajRXiCq2/udwRoBbMPhO0VDQ0PSMmQ8Y0ZYo+5pRAlt4AWVPYPRiWJRswJcAZH1I9/egRJhKFsd0rM4IR2GGUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jKMlPOwLVveZNwGEnKxpFcIVFFeOG0WyCPmNJvdLYUI=;
 b=ypDkENXU637PYJ4P83dNk0F70VTkTqSII/58tiwbE04CPV8pWiH3673QUdTLWA+nR7ganGT4+CDrQQQRXrInTfwJ/LQtIc5x3wcSWtxG3gzQwMDhZ9f2j6jbYC/8Bi3B0/CLFUv3uxJOVCXGdwg19d0Fs+y6Q5wYDBIMypHDWIXaBaxSqbfFZICj8m+SxqmwOjaIhlvnuOIq+MYD5WJJJRI6IxD05FO1w6vo2fGV6hUtDKsOZxMpF0m65dyBXuna/g42hsvupPdZ3HGpF0iG78fTQTa+haM20+yAQ5c/cYx11MzCRlufltPqHCnoTLMOzStDPaBcCvf02ACFUqjq0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jKMlPOwLVveZNwGEnKxpFcIVFFeOG0WyCPmNJvdLYUI=;
 b=BrQprGGu9RE2rDG2REJDkxCozvd1q1CALGe1M6VHDVDR9sYdyMr4oBx/HI8UC5sBeFSikPadl9PkoKINHdBPzo+zUFOwVfcE3SiRxTIVQfMUKBI7CYavrVz/rAntaSwX06AfmQPRuJ4TniRY0Q7WFGmUl0gpxAjykBvIpvZnmPouDBjzYsnQZgZjnVssD+z+bgzqQd/HfgrOfwACItQm+xmFyphd1kdv/jMEN/e8ehKsjE4xIKbl0FFzFnt+6dhkekupppyg2w2bm3tdWC3lvMSid8mVFK5xfoHld1QViYh+qdGPzxaiocgFBmkCV7IhMESgy4WtMlrKEdFRy2l2QA==
Received: from CH3P221CA0014.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::34)
 by IA0PR12MB7776.namprd12.prod.outlook.com (2603:10b6:208:430::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:53:44 +0000
Received: from CH7PEPF00000017.namprd21.prod.outlook.com
 (2603:10b6:610:1e7:cafe::6e) by CH3P221CA0014.outlook.office365.com
 (2603:10b6:610:1e7::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 16:53:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH7PEPF00000017.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 11 Dec 2026 16:53:44 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 08:53:19 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 08:53:18 -0800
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
Subject: [PATCH v2 0/2] vfio/pci: let a variant driver report the size of a BAR
Date: Fri, 11 Dec 2026 08:52:56 -0800
Message-ID: <20261211165300.3649359-1-xinmengs@nvidia.com>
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000017:EE_|IA0PR12MB7776:EE_
X-MS-Office365-Filtering-Correlation-Id: b0962219-dcd5-473c-fd65-08df57a7516e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|11063799006|13003099007|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	lGDJSN7Bmx6XTZNMQRHxPPIr8OMmM1E1QzjZg4C5Fs4RSeAmXS0iQLXRb8ZXyjg5UaNfTgCeBKWkpeaNHQYaw0BXubnLws4OrvRLkRkTxoMjtJLtSlQtRlupgRm7GZXKU5eSpCsH2202BukCGhORNpwt2XTjOKahL45/m0y9SXLOxaANOCoU5UtGhEfp2u0nOj+05yHI13w0s6XXvQrv6as5+jMDErl6WWWtlY7MnG68u5ULs9/a+vw86zOTMcri4FeLCFkCf0p40u8+75J1fibVTySWEsEy/yX4EWr0zWUrPNNKeKbiK+4iH9HI0xjTi0NFMWVqL6Qp3GPOG8vHN9pZZSL2BcuMm5svGoxOE1oBnz4TD4hiurH0xgNelUnOaFzvfvnIGX2WcmkOE6jsIboK+TrEVZpu7zfrEQvHrw/180g5lgtwpe+7x5Cwquxg2j5bjAPJZZRPqvpQdQOz1n5fnzNNjt9rCBFmHKBWsWR78oAp2O8qBlR5vv8dPvqxizCRZatkyGGGTpIPHmpE2I+BL3P/HOGPIv/8akyBeRuN8edASkMaqFPcuAq7f7nuXAf1FNXnQFEpeYY3e4hm6Qof/TuoA+4/hlZ2VNN8WBmewgDTlcgv1qqCyYzDBZO0iyCdtl9rk+QNJDLLipzt+2uppVGBf7IwbFiiHFFugkvcfndazjNsC8aGjiqvSB4VVJ/zz4XoKJtkR0fDFSgohg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(11063799006)(13003099007)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bzHeOqv/43YLJ91tpR6jVBq7J93svuh1esHkRfbyZk3ypMUlSbtpkSaYD0+goi4XbDLLVjtwPS1sDVDU8c7fN4RipvB/gGWirN8MYgfurVwsV7cwBmBC//7XixS4uSIJSTK+fFeW6wVUryAuz4q8UPxpySvU4MkDBHfomreBF3UYnxorwfGunnCCI/611bVpYve6FHq9E/DnMm07vkZyanz1h5CuF//ENzDnXYcmyFXP3XA7SrATPMc9c5G0DPvt1cBVGofbMuHktNA1a6AZuaqNjlJ54hSMmByTkPJO73XSxLAqn+FNmwKE4Op3hONAf9IjkZ7POR1Fpqr4bLtcOflAuWXq4B0W/D+SFv6RakWzQ1Eps2YHvESZyhK1BrgR6KMv/pan6zswwMoCha0wL9bmApKyUc+gA8uOzmvJt8ckgo5Nj0fCRMHxOcXtB/w1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:53:44.5882
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b0962219-dcd5-473c-fd65-08df57a7516e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000017.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7776

A variant driver may present a BAR smaller than the physical PCI
resource. This series adds a callback to report the presented BAR size
and converts hisi_acc_vfio_pci to use it.

The motivation is the nova-vgpu variant driver [1], whose framebuffer
BAR size depends on the vGPU type assigned at open. The Rust binding for
this callback is the last patch of [2]. The series is based on the next
branch of the vfio tree.

Changes since v1 [3]:

* Cap the length that get_bar_len() returns at the PCI resource length
  (Alex).
* Disable mmap when a BAR is shortened to a size that is not page
  aligned (Alex).
* Document struct vfio_pci_device_ops in kerneldoc and drop the
  page-size minimum for get_bar_len() (Alex).
* Add the Fixes tag to the hisi_acc patch (Alex) and update a stale
  comment that named the removed handlers.

[1] https://lore.kernel.org/r/20261204144900.286240-1-xinmengs@nvidia.com
[2] https://lore.kernel.org/r/20261210154611.2648364-1-xinmengs@nvidia.com
[3] https://lore.kernel.org/r/20261209025018.1786193-1-xinmengs@nvidia.com

Simon Song (2):
  vfio/pci: let a variant driver report the size of a BAR
  hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 126 +++---------------
 drivers/vfio/pci/vfio_pci_config.c            |   7 +-
 drivers/vfio/pci/vfio_pci_core.c              |  20 ++-
 drivers/vfio/pci/vfio_pci_dmabuf.c            |   2 +-
 drivers/vfio/pci/vfio_pci_rdwr.c              |   5 +-
 include/linux/vfio_pci_core.h                 |  26 ++++
 6 files changed, 70 insertions(+), 116 deletions(-)


base-commit: fc7e17f25a5c45af2d5b2e377d7766d5cec16e1c
-- 
2.43.7

