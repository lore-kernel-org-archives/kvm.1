Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409616;
	b=ilttRwu3ZK/7D9iFbtTW8sBNLYtmBoysRret1gDOsm68uDEmhenDoGtqkoywwoQk0VXx
	 +hwkQGTCC1En9M5BCuIJlUdzXEbZo82i4Q1ePi+lpKJwTnVA8QIdmKV3nv47qEaxEOtlo
	 rFQ2maLgWiEXeePs46S+wVqKHpaUN1lUVLLhFVOIs998+nKxL8vTYL6jf4cypM8+ks4zZ
	 ZK2myCh9CerVOuJMK0sS77QOeR2f8MyduqL3Ui/Fq5T3FXa21WhCW+7Brt2xmWUY1mE1z
	 KDR/GT3Hq6diiC/Eyqe1Pc7MMQ46FNHoJ2DQFzfDfUp15Dr1tGCZNo1id9zdY+XrUhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409616;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rE8rIdJZEy0pcsRGrHd4tsuFRhy1Lmue4TZNnFtcYzQ=;
	b=AVAuVOZomcsHdLTQM29EHaASYjdlkOqk3xrp+G1kzoRgHdLTnKwpMBkaGvBMMqZvkHzV
	 tITrOqswLcznBgJi0n5K0nKhcuyAAU38r+dSEeFmcNspHxEcOsH7wQjh2y1KXcSSB2M8M
	 zhfsdlphdZ3D8K/SdxdkzHH8AbkLHX2G8uvahrwurVd3eVMXZab7B/ibnNHX7yxAfyHUE
	 SJM4+pQ1F60Cg1c/C5Yd2wz2nKyUk5wm+xO00mKGZSCvvDhXyJUmDciZKfM1SGzlfvkod
	 TlHNkN83l0hUs2d8as9q/vSrWKmZNGQ0F5ywpk6orP/bRAIPXmqLpNxqtr8SqREtTCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BfvTgS2Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.26
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011026.outbound.protection.outlook.com [52.101.52.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0803606A322;
	Fri,  4 Dec 2026 18:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0803606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BfvTgS2Q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mhaw0ZOoFlyI495/2mxfqqolhjxdnfnaN/auc8H269rskhOCESSTBcrPeKeqKNfvPtfELoBgLcn0sAalvuLQ2VUbgGZk4qjGHWYWG2arJmffRoNeXdkCf2W2pOmoIXx5osIeaU99HcIyN/8SrVlLgMZwYR5ins2g2XI+zU3CaupAfJkAlVfcaeFXQbB30nDFpxpKQvfG4kkNbzl/zEkff9jw75Fx/9UmIp07reTLGRlq+BE2bG6mgTdotiYVV2dPzy9uruqZ6CtyRoVSxAPaAHORJywzbWxXXyYEblUIHKfv7DhvZlgniZD6PvOQhxXUnGbErdkETCBJC36jj4RwKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rE8rIdJZEy0pcsRGrHd4tsuFRhy1Lmue4TZNnFtcYzQ=;
 b=a6TOai5i5as7Jma8ghPrN2F4nMF0A6JpvDNKwE/9DS+q51cW9PUBf4yXXXpZwMNV/TgtY/KjAHtyidrFgYJ694e+wQ4crIvmJNBMDuptY3t4kOM1GEouCd2qQuoI/nN+p5z6D9a8YwFu95OwfAoMdxhLEA/lJr8IJ+QIKUbEnF0fk4baDCig7pbDG9PcHuZukMmmGBqmGkdsRXVcjHDeZS0k5R5f97f+6BmKZFfs2R2vh8P9gI+MYr4KhmeakS72tpFHvZGOFheaRrRqqhjpNAgkXZPg/diWkPAiHZFC5OrHiClALQ4lGfwELsf1DjknRUVrgZ1f3yUGXHs2RAujiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rE8rIdJZEy0pcsRGrHd4tsuFRhy1Lmue4TZNnFtcYzQ=;
 b=BfvTgS2QrF35xxuLZV2WgiSN+dHC6+rXdgB+mZ8/NymKHkGnKubV68DV5RdFXgbB6nhmNxxV/4a4fc/Cak5aK/gs5CLV9tZnVa6EjN4a0ZyaaV6+aDG16e37S4Ru2D5cGLK4MEBAWygXQShYQOcJCcLt620qiUlOv3T8ijR6a/luOakxF/hJGVYxN5TuHpO4W6OKs+58pmKXHWoZUJyIeq58Lhlw6aijHVmC9rOkVHNMQ6YdxQLCKkQoymdKU0jW+dQ72mrAJwvuvsWyHLX+iRlaCCWoaqXFV7OY3pGqnKvI8eLxtG4rZelkR+y4SoB/NJD9L5I3y9hWsQurREe4xA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH0PR12MB8100.namprd12.prod.outlook.com
 (2603:10b6:510:29b::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:40:10 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 18:40:10 +0000
Date: Fri, 4 Dec 2026 14:40:07 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 0/8] Enable DICE-based TDX quoting
Message-ID: <20261204184007.GF1691862@nvidia.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204182022.324230-1-peter.fang@intel.com>
X-ClientProxiedBy: SN7PR04CA0158.namprd04.prod.outlook.com
 (2603:10b6:806:125::13) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH0PR12MB8100:EE_
X-MS-Office365-Filtering-Correlation-Id: a7de4ee9-8eb9-4397-7a4a-08df52360678
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|261026121527099003|10067099003|56012099006|261022105027099003|261028144727099003|261026140227099003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	4Q8AglBNFNJSI+NGi4KgtU1R6xRidp5osmL3o0UXNbqRaIl9kXmHgNKV/cwlxF5MHPR5pfBQxCIRa0e0CCsRtsSW1VlrciALQ7laEWdQAwa2GxQwVk7EAyKDyiH4JFHVbTOA5H/4znTss+xNoujOOmXv6mgwjHcjd0KcLz3mAPDtesn71B7xJn34HFHU3MIwEoSBh92GPGgdn4nobbYeO2LZthY6hEo8aTBqFkBebTE7WxG/xyXXmND8BfMO460pQ7u6uE0jPm/e4tR/EflE1tLLJ2PHLka3JOYhu2YRZ1p1OK/JpM4YkPOG7S9rVMK6zzXnNbXxTjpwJZ3z64W63yV8hNazQK03PyeIYoiw0Z2opxfnx10m7DEXgJEZVCUty4gsiYGt4ycktjOVBXaMy8ejR6vLN3H9H+oQecafAsoXPaW5qDSRbSi/+nUWYuKHuLzdbyv9fbp1ChIX/HfX+EuELIJlgDXBHJ+8d04ByE4fPITndMOAuOd3upkxum1kiYndyIa090ShSmKFXfki1iWgl07gkHTTUeO/x2YlOzVDQWRV9nPL453F6aKNot4Ny1W7oeKMEsZ3P4iBW9dL2MI3VmneeaMZXwoChcj/OxgzyiNXkGz1kwXO2QV3Ll7ZMHqBNuuuSp45TrfLbh9i++4TYM7xhrSzxI0MaZXiC9c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(261026121527099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eWItwQL73RRnFFbDsKVEcYyGquX9YrCqxv8/2Ac6WtQ3/Tgquil+8RBCkGWJ?=
 =?us-ascii?Q?LRgqO9JIbrUGbZzSFI5umYdu/z0YAIqyp+ygvZzxBLyn7yejmCCSahX9EO+E?=
 =?us-ascii?Q?uY1224ZVaK4TZzu7yoLP/yGjGV7cZ1juZwE8XjevQAci9nk5G60J7FIA1NAZ?=
 =?us-ascii?Q?9XvXYLF2V7f/0ADfKqUz+vs/kxGEoea1RffTCT6DueZZZvbef7EBwNe2aeb6?=
 =?us-ascii?Q?bvUrPwd3oxKIudvT/v85fTDSSFbLtStheZ/e864mAmI+W8iCPcoLm7OFhg45?=
 =?us-ascii?Q?XVBLwcZhMMLfbLDG5caXCbRGIocH9dTv7fjnhX9GoOLyOyyhF3y2/vZrfuDe?=
 =?us-ascii?Q?wJ4OM7Adnjlc18Z6xyifhVH8DYRwXJRMB9+qSYPJ452i61jP6ZkCoqJS/yl3?=
 =?us-ascii?Q?af7U0PeJyjsuva5DBfusUyt9+9L6Vx+2ADxnBAiiCh9fgWCwQskuA6QY561O?=
 =?us-ascii?Q?fszHR8I11BwPJHIjerjo9KzaErnjc1AixG4HCchxhlRk89XILQAniZ8mMtT9?=
 =?us-ascii?Q?RMnXgxTHUonB3tY1mhoUOXDhJQgBe8m1YaqNQgPEBI93ovXBrERuSu33UiI3?=
 =?us-ascii?Q?tn0Dl6NWYz/sKNfHkiTuyiPYpSShIY4TY7zh9V98Q+SqDX46By1iXl2HIxGr?=
 =?us-ascii?Q?K4LBpMqWbwayX2FIJ9ImTvqryi+Nujr9gACMOLOf6yC5sZCDMgFFNvxQhDmQ?=
 =?us-ascii?Q?xZnqOsEZCjnfSI09jW/7Sc2WrZjUDxpetr/m1ELOIoC24ZRoYs7gAnnlmhaA?=
 =?us-ascii?Q?/ONyiflFywU6i3DmCkkMB3nsGdVnFhJSgRmNFN4l/w5r2EtN+UcZ5Nt4mfyG?=
 =?us-ascii?Q?7Pzsqslv/U3FGff05zLeuPm9JT9RJHXrVT12sWI13fM75GVnbIb6EQcH5joz?=
 =?us-ascii?Q?CC5iDA8ZpYRQMqHx+4IbaIcAQqD/j1r0YhXSgT1nxp/d3lw3RLnseGq1XB+r?=
 =?us-ascii?Q?+6IeJfBZtSxK5/l4yxlVS6Hqz+4/2ZibrOz9jRJUcKkWCT7PkteS9Mo7SjiM?=
 =?us-ascii?Q?RYGWio8GlgL3YRvk8uOS/UxUsZPRSciyOVTTZ/ETXxZkCXEq2Pbt+oirdNMh?=
 =?us-ascii?Q?XLYPoEx1vWMYOjmY4PBObY05OtlQsQwLsfm+nj9Wf0FGZCkB1LsNdNm2yuG4?=
 =?us-ascii?Q?nhnAEqEYs26LjH5Fvft1OqANEZUQTLfGqbkEr/zYAu0IXYEz6XQB68VZWLMe?=
 =?us-ascii?Q?4ISZCYStCgRAnmPCZUL3z3+4wJdcVhnPE1Trw03LEOrxjWLpGUQeytalBADE?=
 =?us-ascii?Q?FbHzmbQ6+FZ9VHL+DyoTUTrbhWL12wmbFtIBmJRAkknmEM8XVaK+IG/xivA0?=
 =?us-ascii?Q?4nxqFZgwpsNoYKdSJ7G/Pacvk/3u7P9xkS/CFiN+7SCcdjRK7dPNU34WkCRN?=
 =?us-ascii?Q?+j4UxX1lpvH34Ut3mmi1Mg2naC9fh7QEF4q4qq53TnnpOcCQHPqdMmc/qdT0?=
 =?us-ascii?Q?CjY9L8YsFDaOgCh9xJUgD8qrXHbVw82n7bNT4m4TpvLQHNTrzrur2LszBd+K?=
 =?us-ascii?Q?zP+8udYoO1VIgzKUXjGi/+YZ24J9fXLW0Q83lAM27Jx+/6sdYgb56bXklc8F?=
 =?us-ascii?Q?GGhcnHUgnYs/BoWdf0PJ6ALUOv0zmhhbxqBRiEN3/NljpTWrTU8O32Bmvl7p?=
 =?us-ascii?Q?NNhIU8A18gs3kytd+526nAt8UflZZNjbCPUv1L/ePECcUZRJUxPRPd8L0QsD?=
 =?us-ascii?Q?54bgRGR6rxB5pjG1s/lx6b9qGakMClqfFQ4KFTSOByJf7WaD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7de4ee9-8eb9-4397-7a4a-08df52360678
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:40:10.1162
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rhfY46HJ1I741GU7FyorDShAu0xd21JumJaxIcR9VavEmi/55iR9Q1yz6UGv9q1r
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8100

On Fri, Dec 04, 2026 at 10:18:21AM -0800, Peter Fang wrote:

> Sean suggested doing all of this quoting in the guest, with a new
> TDCALL. After some discussion [4] and a follow-up PUCK call on 9/23, the
> consensus was to go back to the host-based design and rely on the
> current GetQuote flow. Quotes signed directly by the S3M are out of
> scope for this series.

This would certainly match what the other architectures are doing,
maybe explain a bit more why Intel has to be so much more complicated?

Otherwise I don't have an issue with a design like this, there is no
useful purpose for the host to see a VM's signed quote so it is fine
for this to all be buried in KVM without involving attestation
subsystem..

Jason
