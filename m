Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828167;
	b=n0UToaZezkTx+kV40X4kJRYlxi6dr2NFY8njeJlvmuvzI8sypwSv6ikB7MzMeKzvWCio
	 xUb1bS0v/GoDTmgiF9bnC0w9IUx9I2NCV/D2z5z4CTlxlFbI4rXnypxu1NS/euWaZjdse
	 R08rFdziRi3ORzcVLeBhymt3EwwuBo1yFB8ICWY2aVbMcbrpxk9W7P7PyRiSwILQs5F28
	 4WMgmV2qRTVxuHcQ7ixlHR0V95Njxr5GNGcgHaMNn/akcBBlmWKs99x0jhJqYPcK6zSkZ
	 CsqLpapOUp4bjgwWH4foKAfnZg/FtKfznJ+Qhr4nC/1LKSlOYdpizrVR5vkjRG7SS6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828167;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cmPgvmDs8Qhk5mZUl8FLkT0iGymhm/36pdYzG7WXomw=;
	b=otERRNBxcIJ6MNw3p5Sn8T0fetovtc3v7yivIN7vjtOEnzeteGmdKXWWy1p2TKmK+jMf
	 NXyx5S1HJye0S25UCgK2tLlTbFq2I8hvHiaypHCG/oKHNeovHgKxdH+ftUBnI3EY6R0G3
	 SkyT+/nRT/F0vh3RqT86qtAqB+nWfCioWIl3gJk3+4ccI2OjfD/tfJTQ+KCu4w+WcUDqc
	 HmPNhdVS7UzQj1jGeB/sHNr4kmzr67dxgv6js+LABf2FTIlCNVoaWgb4x1LaQkWRwHAHI
	 4rEMcPPw3BBa15FdUVNxq/Jh4e9z+r2kXIrh+ctLLItFQJLh/dTEMzBKBJD+a5He9Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LurWj1Wc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.22
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012022.outbound.protection.outlook.com [40.107.200.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AAF606A31D;
	Wed,  9 Dec 2026 14:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3AAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LurWj1Wc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rua48WqbNHx6oSTdGXc8Pm4ErHVzpySPt6NIfBhsqyAevdmJTnw5B6s5SQ/bN5ZYBFe9G0+sjL3Rmso65XJSKsHQA6zjJGrneWDsxOVX0hTyb8Gh5QEMt3pYkTBS4Att8Z/tIReFmQfCzzwjqInazbCnU5lE2ejTWZoSXoT7kUy6Y9YtgN4/aHeyD0p3YuBTktLlKWcaXX7Tov8CPUNBbipQ+5R7/l+0bCg/ClxpGJqhJQRRbVFtssNARI4Z32g7xlEEi6aUynMJfUm2Eo9VQw52nu1GYCNdZ+cax0NAalqt9e5+0gBP+l6B3Tr763nomirDw/96h+gv1p+8ULnGPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cmPgvmDs8Qhk5mZUl8FLkT0iGymhm/36pdYzG7WXomw=;
 b=vxEr3hkf9ZdTqlguO36LCmgnEEh0ZNo3ExWaurkf0NDrpf5RBq4SN+f4Ai2gAM/n71/qKT9jpgLTknX5xePE4iw/YF/d0ESkQDxMVF4tTB8ryItEHaIqHwehm5MIf1B42E5K0vEQ6EZnV+rKJA54KSCupqDrAoW+4I10FnpRq3YUnK4PwmBFHiq+voeXQO2ViDm/vRyfGSBknU+LHrbfbFKYfgygUKjoVp4ZVUHUUaPYhHH7NsanTIwiZiUWvWYJ6YTZG1mh3wPoc7dKRnybs11GnjeMjORJ59V4DeCS2NtPsfwcEVoVz2FU+QR7n+UZaSNGEM2XTzWsjq/WaObjaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cmPgvmDs8Qhk5mZUl8FLkT0iGymhm/36pdYzG7WXomw=;
 b=LurWj1WcNiUrPRG69IzPu/DH8oiuMqHnYZL2Xbx8F78erxIywAmxQzwUgMUZR6Q5oUitKWX1LyNBFu30MLia3Leq7TvO8dLSYVWtehIylk5rUmcUw6ld8jsR8KeY0yDCUANP3ky+HqTFmLHb8aePuo5DLdhR4iztADxlmIEp7uxTeKygrjapuG3C0MHo05vCBiBRQcDq0++x42/1jSpX6/QyBkM9Cx3Xq/2oXWS5zhRNUi9RvaxIUYpN5Fi57kekGzjYIZS6bRb0AiU94DmFtdFB+nf6Zi+EmsBqbXrBTp6e2de0RR5w//PMge1xUW6vnDHa84R2f6Xfrdqxb4mR6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7657.namprd12.prod.outlook.com
 (2603:10b6:930:9d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:56:03 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:56:03 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, 
 Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: alex@shazbot.org, iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org, 
 kevin.tian@intel.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 robin.murphy@arm.com, will@kernel.org
In-Reply-To: <20261119070905.1336240-1-guanghuifeng@linux.alibaba.com>
References: <20261119070905.1336240-1-guanghuifeng@linux.alibaba.com>
Subject: Re: [PATCH v7 0/3] iommufd: Recommended reservations query and
 opt-in IOAS reservation
Message-Id: <179674375901.913386.15723077669305230591.b4-ty@b4>
Date: Tue, 08 Dec 2026 11:29:19 -0400
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT1PR01CA0040.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2e::9) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7657:EE_
X-MS-Office365-Filtering-Correlation-Id: 87b37a3a-e0ea-48b1-2ee6-08df56048b85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|10067099003|56012099006|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	xIB6Tt0C9d6R5EbSWZJBXRUeucaccXyDGJLehapYFsCisG1ciaHvrDmCX8+6feFOQhef77IMfDMGBXViUMZ2b5YZZDN6Qqf9LqnRjK7fACNRTh2E01vfnbKhGsWDjSRPxDerMbp2YzhXiDwQZyrBWU0T+05M51NvlU18xJGClwhdgreGaGfcka5vMKw7l3qioFXfTysfgknGnf7G10BBuJUh7efnJlKdrxXase8CFcR5wVxDBNanAgGxTGJPO4oni3ZU+9a0ArlaWlzrGPmrsBXbKB0tR/wKDl66SCmQFgrWvBW/SBG3r1gL/lQXZsg4UojRdN9DkAvh8/psoosaB2EI50P60CRXsJc8phkwthLd6ygJR+Z6ejocLrefCIMrKEIDyONoLVhYGH53QkBW8xzYbEP1ZYvwGO638KQgr99eOOKPmnQpU4qNt5v7eqEupzuwoUANqypuNxH6h3G9FdgpPfjGBL1xK70Ld5ZyjVJjDdhRIBRChGGMVedRG14GNcyJFojkDAWLMLZH3wsL5qgXs7uKFCWEM2g4ptdS/FzXTnK1UEWmvraxaTVxD0YlfGyjfjcZgqUo+pMng+5j2OwVuWYC80w7GHswSPTpbJ6Ze+SJbRjGcRudU8tmoOX00rucJc2uIGizfG+ou/isR0dlxir1Whn1OFhFPxud1Us=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(56012099006)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dk9qV3ZtNVQ0VVNheWhtQi9IbVJtRkVjQ3YvSlpVNnlFclpOeXd3ZFIyR2dl?=
 =?utf-8?B?QjEzc1pSU3ZES3BnZFZJd1kwUjVDOEZKclRIS0ZYUVkxT1JnRlFBaUNvbS9k?=
 =?utf-8?B?M1BTTVVXVWhZbFRzRHpHZmoyc25WbkJqdkZOOFhNS3JuUmZRb0Y0WnVtdk9i?=
 =?utf-8?B?QXJjVDVadTdKdHAxTERBSVViY0hqMzByVzA3aC9HS1BKajE5VFBkbGw4T2NE?=
 =?utf-8?B?T2lVRVVmQ2hLSGZubFdtVGRlTFpsT0kwSkx2SllkWkN1bjBjWVJLbGV1NHJF?=
 =?utf-8?B?cm8yYksyRDAzUjUzbmhuS1UwU0ZSU243aDFucUd1NnVMMGxSN01LNnBpN1RJ?=
 =?utf-8?B?ZmovM3Nwa3NFOG1zOW0yNEJKNUlVUmNjTVV4bEFMQTdUcFlkd3dCV1VlOFI3?=
 =?utf-8?B?YVlybXFaZHNxTVpIaTJIazU5NFdqQlkrdWJYV2tkN2pZYU9SbTd5VStVSkdY?=
 =?utf-8?B?UCsxMTR1dTNFSy9mZnRqM281b2JxM1JjOHBoYk1aS3Y3VGdxMGxWMUduV1Fk?=
 =?utf-8?B?UXFmRTVSeGwyVjRqVElWVkZSQUZwZ2pZYWorQXg2akxkcjd4UWk0YmtUTWtY?=
 =?utf-8?B?L2MyS0grcGMxWDBXVVVRU1hnQkJiTFpFSCsyWW5XUzFzaUZFNzFCKzI1Z0Nx?=
 =?utf-8?B?V0JES0JSWDBkSnBpWUlaa1oyZFJJaXkzbERRcis4VnNXWFRTN0hlWi9TTWh4?=
 =?utf-8?B?dHdsUElWY215UHVMZ0dnNzZpeE5laWMrcEUzNEliV1ZDekdmcVR1V1hIUDgy?=
 =?utf-8?B?N240Z0JyRzhXUVFjalk3V3F0cHFhc2JSemdCNGlTV1NGN0ZEV3Q1SVVwaTZB?=
 =?utf-8?B?K2FLbmZKVWZLTkpCQzBsd2pINFBPSUUyOU51TWV4NWR3OUtXeW82eDNhbUZE?=
 =?utf-8?B?RUQ5eGhQcWVuK1h1VUhYUk1SamY0WkJIOXNEbUErZk9KRnNRdFI3cmo4WCtw?=
 =?utf-8?B?M2NwWG5vL0lUY0lGblZndENLc1JTSkhnYW93cEo5VENjQ3l1YWVGTUJPcFh6?=
 =?utf-8?B?cDJZQnhPVXhBRk16NjJlMmxWTCt2dVNFY1orR3V5OVlxclI2MnUvY3NBYmMy?=
 =?utf-8?B?eUt1QlJFVFlHWWM5eTRyUzZHU3FQWXRBRjd0MlRPQXNxQW5MUmpHcTlrRThT?=
 =?utf-8?B?dVF2bGhVc3l4UUk1OU5CSjgzZjFOUWxNSWE0ZWg4UVZuVU1xOVFqbGFPS1Fz?=
 =?utf-8?B?dGpqblMyU0pqa1FtcFJlZ1hhTU5mU0VxQ1p4dWJXaHExQ3NCZUVmQksxNS9V?=
 =?utf-8?B?SGFDRkc3K04zdHhQR2pYZmhFN0RRM3pjaTJCQ3dlYVI1b2xaRlN3bk1xQ3lC?=
 =?utf-8?B?UzBaaTM3c05WaG9Zc2ppYnJUSDFtODZLb1ZQeFg1UkRDUDlvbHhSK2ltWlpE?=
 =?utf-8?B?YkUxY3lzbDZHUzA5WmVKL2czQ0RVRnJodEJXZklWQ3k4OEUrT0FyT2VOd0U2?=
 =?utf-8?B?b1ZVc1R0SkpFZ1hMUktVeEcwV1JpaWloR0YydTZ6ekxlcHhxdW43WlBZSGI4?=
 =?utf-8?B?Wm5CNTBkYTExVTRkNUlRS2pnKzZWUWdTMldyM0g1bnRENUduK1FFZEx1LzE5?=
 =?utf-8?B?ZVFhbjBnZ094eGJJdldDS3hxR09laFVUV3ErVncvL0RyNVZESnhWSzIwZmx4?=
 =?utf-8?B?MFFOL1pwaS9JSm8vcGRkc1MrNVhHMVhSZE96Si9XZEliaW90Nml1WkFJd3ox?=
 =?utf-8?B?WE50TW95WVRaTVdtcVF6dGd4YjdVbUd2anRybEZraUNVeUJpN1IxZm1UNTdB?=
 =?utf-8?B?bjM4L3ZESHZqbHRtaG12ZUEvUXhRRnp2dXJ3MzVsUVhWNTNmYkRjNjJjUzha?=
 =?utf-8?B?NzdZN1BUeFRkdldkNUdyRFp0RUZnbFkrVTRuS056aGhhbnY0MFpiSTY2YklS?=
 =?utf-8?B?cUNyTDI0YWI5ek5oWVdGbnV3Tmkyay9HNlZia0pZOFI2SmR3WnZIdVB4T05i?=
 =?utf-8?B?OGhBWkxBL0pHeU5SUkFxUGtlOWpMZlFzTXc3UUVmbkkvazNLSkgxZjRIaXE5?=
 =?utf-8?B?bXo1N1JOMzNIUG9sb1Y1MllkdHozOFQ2Y1ptekJGU1ZjSHNBNlNxZmdnR2Nm?=
 =?utf-8?B?cWJXTUtjZDBBWVYwNEtGdjRSODBqWHJ6SVhKVzVlb3hxZkdWUEF2YWdWN2Vs?=
 =?utf-8?B?M2hQSVBZMlQ0c3JLMXo5N1RRZkl0RGUvUjR4cWpSSy9tdm11VFVCVmpnZks4?=
 =?utf-8?B?dGVPWjJiQnN2clFKMVV4d2lZVWRoTXA3bzQ2Q3kydmlONiswMVlRMW1JL1kr?=
 =?utf-8?B?YVF4RVAwdklQcjBOOU9vN1l2SWZPbGZnK0pMSTJXQjE2MnZEOEVtUnp6Sllp?=
 =?utf-8?Q?34lqSOXEUWT6U+VDRG?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87b37a3a-e0ea-48b1-2ee6-08df56048b85
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:56:03.1373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lj3hGzcuq6bOmsTwUX2ZFq/fViqs58IaVEPZ+HZbk7NVaW09ld21cQOe2NSAIwT+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7657


On Thu, 19 Nov 2026 15:09:02 +0800, Guanghui Feng wrote:
> iommufd: Recommended reservations query and opt-in IOAS reservation
> 
> This series lets userspace learn which IOVA ranges the kernel
> recommends avoiding for a device, and optionally feed them back so
> the IOAS allocator enforces them.
> 
> The motivating case is a PCI device behind a PCIe switch: DMA using
> IOVAs that fall inside the host bridge MMIO windows may be misrouted
> as peer-to-peer traffic instead of reaching the root complex for IOMMU
> translation.  The DMA IOVA layer already avoids these windows
> internally, but passthrough userspace had no way to learn about them.
> Per commit cd2c9fcf5c66 ("iommu/dma: Move PCI window region reservation back into dma specific path.")
> this information must not be forced through the IOMMU reserved-region
> API, so the series is fully opt-in:
> 
> [...]

Applied, thanks!

[1/3] iommu: Add iommu_for_each_pci_mmio_window() iterator
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=0c7abe896523595c5ccf7ec4fdaf1b7e382ce27d
[2/3] iommufd: Add IOMMU_GET_RECOMMENDED_RESERVATIONS ioctl
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=7a8d749553d367c75803b44a25bd6215e001610a
[3/3] iommufd: Add IOMMU_IOAS_RESERVE_IOVAS ioctl
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=95158479b814bbed154b0af092daf52030327bca

Best regards,
-- 
Jason

