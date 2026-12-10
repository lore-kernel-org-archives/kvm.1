Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904422;
	b=qne31KG2nZi3QPKogWWyFxiumFIFpjyh5C7tKbER1j18ojTUiUaDtY5HS4PoZuxNiEyZ
	 8F8clc8i8kpuPfv4D1jS8nDKL/jayP1dcFEZ2Fi+UoczToeAaepWBeFc0pJo7tOSRM5Xo
	 cMIb/G24X3tH81uGJsRKcJsSqHgCvFtWhoooh8596lIFiGTIMlGiTqeBNe3isbo1be2Rb
	 5mLIuuYp1r3s3VALEByqTTnRkWNuk1+OCfQjjrtTohOcaUjc87iI+vkPebEY5mg1P0nMJ
	 GHkZxvJHu1hAjC1JcR+Gan8KJxQicQrs0PZnRRZAn3fovTQQb0FtfIWYgZnIC3XWycw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=8J1X7UlHE1qqZSGx+36ngVo64bQdd+RqNZ9BkRC2dsw=;
	b=ykRZoFEswpsyat7Z+YOrgcDXoSoJjHIuJdLBFP5I9NnnKOHyEDuHWP0QBs1PMpURGvsE
	 0xXcJZlKdgQ8utV2ToGsfXShfH471/tp2sPre06syYgYeyQ44bU9us1Yb33a8iQeKOTcG
	 WzWIDXBave7K/9gXmEslU3WVZPJeoIOzFxu8Pk5/BcQyRAlEpK5oWgGSLUYVHJvFsL4H0
	 moTWU0u6lTpCEewBu13leYmVXIoT9zcl8Vv4Jfl2JcLQ4ZpISAgMomOv3v1hvVvQjY8lK
	 iBZvW4NCHDL9i+bTUgqz+r3yNtBf5xUL5Oknwv2/uEd86w+hQPdtzU25TpmIwvbuZQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="YnBwOzU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E3C606A31D;
	Thu, 10 Dec 2026 12:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YnBwOzU/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796904422; x=1828440422;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=8J1X7UlHE1qqZSGx+36ngVo64bQdd+RqNZ9BkRC2dsw=;
  b=YnBwOzU/9itZrIIvXi7LaZ0RxajUWS4zRotBTSvRcLV3yOvjlUbSoZ20
   WOfKLUMWOWoZfD4mqyMoVs7yJPigx4ynfQYni4A8R4n4daxMpVLhd8aek
   TBcBY5DklJL5BgoUnvPjC0asDRZW/M0PEjOsA/RnjqROuu8k6EfEdQgXD
   MrAcyG9OE7Uc+c2VG0ofH+nUPnjNWfBDLSxcMb21xa1VSrlyjMj1iBBA5
   VpNF4IDgjUgDcfmiDwjvCUS6vXVmgMPOwX/gvD5GJLM1l025WZnLFhaVc
   qeqp7VoMBEnTF+92PxdRN82v5+n/lBRf5V1sR9t6oH4EjqEnCfWQPrU3E
   Q==;
X-CSE-ConnectionGUID: v7+6vh46R0uabbUO0YWplw==
X-CSE-MsgGUID: WGfPPCKJTWem99I4Sbm1dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5749513"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5749513"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:07:00 -0800
X-CSE-ConnectionGUID: qr5xbCLnTd+2Jwk4qTJJ9A==
X-CSE-MsgGUID: n/3lSjFQSUKll3FZSdJhYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15987356"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:07:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:06:59 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:06:59 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.51) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:06:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h7fLGe7/RkWSeNHDn/AVfWDfMcHwyJXU75PwW5C6zwofog+LRLKKIgDpR48s7VLK8GFiHdeIkTQlu6/LZFsQn3Wpj6pIhbgIXkYT0AhSf8ehebuzBxj2D2i6TrH8uGKgKY4VYOBBkNc2OY5b14AB4TzhCHPVBQtyVAXYciUA6tg+wjnqzaiPSkrie2nhjLBEelkshDXL8MYibjw+V+Jrco8Xw9G0f36ez8v4zVRngYKGVH9Y7pL9OEQGsXGZ3V6OnRxdjsesPPCzlBm8/TD4OiwtC0ZmNcddSisvT1rgW39iHHMhhY3KRXI02jAdGM+Fscth2ILav8WRYKdELG5YVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8J1X7UlHE1qqZSGx+36ngVo64bQdd+RqNZ9BkRC2dsw=;
 b=EywaJBzcbxgN6KFJTXBoBDDa+zAKIoipyKk4Vsket8Qb/tsgKrU2lwNA0SVN9jlpGQ/uZlAny920Wp/r+TE9B2f7IFDkz4JALJPhcohTOz7E/02v+EIXREi4C8+q2mXuOCmeCkrUpkymsEZZipUEsgJ2TAGpfjSa8mGX4seEc4zRmXoGy7YyWRgqk6eOvuUgaR+kNAKHxYYLVjcHMRThQQRTKTHIf2e7L0aT43QH2bEFu6+k2ZTAk46g4pHNE7rz9Y9bC2m9LoqhDNdipbVADqT+Sz1ejcc+GuAuDCNxrVfQIp/klOk5a26AZtO6PNu7ErBIXdJoSXBJThHXM5WThw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by SN7PR11MB7976.namprd11.prod.outlook.com (2603:10b6:806:2ec::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:06:51 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:06:51 +0000
Date: Thu, 10 Dec 2026 20:06:39 +0800
From: Chao Gao <chao.gao@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
CC: <x86@kernel.org>, <linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <yilun.xu@intel.com>,
	<arjan.van.de.ven@intel.com>, <binbin.wu@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, "H. Peter Anvin"
	<hpa@zytor.com>
Subject: Re: [PATCH v5 0/2] TDX: P-SEAMLDR: Support large TDX modules and
 sigstructs
Message-ID: <axqVz7ti6X2Wd2X2@intel.com>
References: <20261209083305.15163-1-chao.gao@intel.com>
 <2c3a581d-5b08-4455-bb16-bb783ae8401f@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2c3a581d-5b08-4455-bb16-bb783ae8401f@intel.com>
X-ClientProxiedBy: SG2PR01CA0188.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::10) To IA0PR11MB8380.namprd11.prod.outlook.com
 (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|SN7PR11MB7976:EE_
X-MS-Office365-Filtering-Correlation-Id: 60385446-d449-4ba7-6e62-08df56b612f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|5023799004|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261021135927099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: cUdjN6AUoWIUBwv+m5Qhzc+sEh2Vrk/SJpWiACOUIszFzOhR11Cv9B5v1P1ca0/ZSr6i9XzTPlERHBf4pro0Y1Z+fYam+Zdh2yT75G0f2paQz/WK176xDgMyjwJdCguUHJTEANEg6wDRzZQaNX+iASGQ+65szoOlDOE0zPRaR1CULeT7xIpZ1cWhh7oPovsCV2qipQKNmvNguhusBm2docwUOhnbB197Guxrle0X5OL1MBsQxQ83eGhQIN0Iz7WDkwYSO2fSArxAnN2gsryq0JmxyQ7xAHcFjA/3yJbVZ77TOxZu6bols9hxunN9XJf5MsVewcUXWz+NNcxmbWCViV4Yzu9FBu4aNkY1lWu1GRCVUJhVwh6L6yAg1NHkh40QXXSno1GQdHlYPpiJ8Rb/B7/v+AuHm3jHi4uF2Qmq62nx4/NKBGNLlh855ftzHgWF+2fOGSltuZ6h7RcX1kr1imJhqHnOzRmZej51KLzTvBdeSRepdR9XxvhS3g1If3FOzwpWC+PB4M1eA6KbjgU/KdC60TkscO3KIGPIl99vHrwy6xFebyDBiUaKIuBJin07/7sC9JjhHgcch41pWsqdg13ET9+cIlq60kr5OPtBjxY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021135927099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9Hpyt82pnJbTNpoZ+sIy6JUr/VJmlMBDuy15vo2+hsur8qzBdJ7WHDcHpx2U?=
 =?us-ascii?Q?SBRwyUV6HG2BtnPXQa5lQFeYwXiHF3+27I375d4D9kKsSxbvDa1gr8ip+jmi?=
 =?us-ascii?Q?yLv3mqVIs1L8B9N5cX1AUoi6ijj9h8DFpByJVonPMF+eK/bzKkPejo6RbTGA?=
 =?us-ascii?Q?oLjRYYUu1bryJ8IEd2cQys6on41gRIo9Sq3SXjWOIGQ3YQgx+HT1vYb91xeR?=
 =?us-ascii?Q?VayhJRsPna4roVFuwwAo97FneT7U0mIC2w30xJOXXxxwkRCFpzOCmD6eHgHm?=
 =?us-ascii?Q?0MsmrSwAp3KHlxJkKGWWB89Tm17egUgkSk9Pes69fTlTGEWtvxjSNf5UdHuG?=
 =?us-ascii?Q?cEhkp5zUME2uyOfTzQmXXA5cZPUEYHrLDNNsJY+MjDPE8omkd+cua5gvBH9G?=
 =?us-ascii?Q?+USAOL7Lsryq3YI8wB8CW7NReWvSJycgILHoMBvRTNWCqr5CQX9c1Fan/CHC?=
 =?us-ascii?Q?sTRJhMzOuywXFCe1C3xyQ6kdkAMd6Wgty4pe/PMu6l6k/UBho64pLfBgbOLH?=
 =?us-ascii?Q?yiJ7bxal63CRaTD5QeAPEMUtHOPkspsJpBnHbt7CFQ0qeB9NTjJDAdS7g+tU?=
 =?us-ascii?Q?zxS1NIVSFQLTp9bYm2zpX1/xYv9APMiUWruVzM/frU7swQLiYlAPMPTaM8L6?=
 =?us-ascii?Q?ff79S9H5CJRuQ1qTBWOqGzSPxVo0UdJmWvJV5sCQESuUJL1BvH4JC9TqqLIk?=
 =?us-ascii?Q?D5wstSljQWzx0mxPO7dLOvsPYuvjRPBanHJrSQ731u4sdWZ223vBgTREpr2h?=
 =?us-ascii?Q?0A/eEdglhDoT9QC+dVONxaeQnDKKodH+4Ok3oRJVY6vWcJINZ1yKOrIY+Bwl?=
 =?us-ascii?Q?taR5uRm0kYAM2ARUq8oeQMJQeS075/TAKPwTgma3YlznEb08mTy2NfIHAC9J?=
 =?us-ascii?Q?3frEtCSdwVI8EKx1TwyfD+fuVHGpBsdLCgI37KeWUWl763gQPP3ZV/DXPHw9?=
 =?us-ascii?Q?ftbQhMF+p5gMSSfgknlVl2GkYUfCkTcEuqjL7KWTD9KMahZzo0usHHlH+Jm/?=
 =?us-ascii?Q?zaIEcW5f4mYAliXai74v/I+O38F9vKBzRhWH2sUIdmhw4mt3cX2gaCrkizCh?=
 =?us-ascii?Q?kJ7afj87CYpj9rbIWW/qyv0P7OanD2RY0Ue/gdY+a1DxhEt6bj9Z8XDAd6ow?=
 =?us-ascii?Q?Yn4nr+WhWEtTrxcNaOrZnNHvmmwkBUdN4MgZHoUaNokmje+p1uONd7VuSvlH?=
 =?us-ascii?Q?CL4tMJEeg8B4zCm806hdFQHRgXtbXDCpn1CeiLqQdqzZ0mVo2nQQxVjSjpu4?=
 =?us-ascii?Q?dCEfn/uVw1yA8a+YU0eAlEAhQ4ah7wyaVd/M1VrceQlXUkz3Q+o+niV9h7UV?=
 =?us-ascii?Q?eaGatLYa5G2PsclYrXRchXUzDcNVmzXHEvGsdZvxg4/ntsb6VfSMpm8k06D7?=
 =?us-ascii?Q?hVIPB5uLNKyMZibS17uTGpxfOwkVGXjHc7+/dOmbP0Ez8G6/zXSzovEk9M4B?=
 =?us-ascii?Q?sZ1F405jqK5n0daWHD1yjZjr1SNAE2OPJUMvm9ntBsJ8DhHGJ9wT/rkrb92J?=
 =?us-ascii?Q?yZCeCXAgaaNwvDnJidXnRF5ZOkmZmBnpPn98GMSSw3U1z+Xx3g4qsyYKuzJ/?=
 =?us-ascii?Q?k5e+F0SzHyStv6obefDiAdaSIrreBEmisal5jyiEQlAGHEbrGfnhw/cAoRlY?=
 =?us-ascii?Q?ymgNCtxAu+gJhjnG0uGZbT4rQSb/wyBD6Q+KJse1GvvK2hGQVcsKLcSdoLxc?=
 =?us-ascii?Q?BkxwfjBhvhAARYjKOCXbcJpgGJkaZt5FOGAM2Tkohq3inZbjV8BYKkybCDZs?=
 =?us-ascii?Q?sVjew8S1BA=3D=3D?=
X-Exchange-RoutingPolicyChecked: FnPmUt2bHjd7B7G+9pFAi6EwvnS1tNhbwLE9gw2ytp98jQSWpzMnuEZyDCycwXDbbreaBcqojg+Bz8SO1RMndHUVuqoNEb3T8nSFv4o/sX2igdIi1Uc+tJvE7cCT8UXtCTp5PxWnuRmkIe/Y/FJKgrfeJE/GPzx5Py9is2dBFX4TsIhCOShGVFH3KD9HeXRKFZ06wcImiBNDb539WeE4GRynA5Mnk4VqzK8WraKMmH/3kokqKUSHkO+GYJE5iHS+YEg3cwO5SnUGIU6c9eEhusWLUVP5rrfoYWLdqeu8yseMQDk53Bkq5aFUrukvXe4lVN/cV3hZ6Uu/CFRcvVO+gw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 60385446-d449-4ba7-6e62-08df56b612f3
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:06:51.5197
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2ushykjhy4elC10mk57KXNCYrtzPgPXJa6aP1fQq0aJ35kfu6BsJuyJTVxnY+Cpr5cFG0KR7n2bzZjp9G8RVMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7976
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 04:08:32PM -0800, Dave Hansen wrote:
>Hi Chao,

Hi Dave,

Thanks a lot for the review and for doing the rework.

>
>I mentioned some of this in our internal chat, but I'll put it here for
>posterity. This series still needs work. It's trying to do too much in
>one patch, and it is conflating two very different things:
>
> 1. The TDX P-SEAMLDR module loading ABI
>and
> 2. The Linux kernel allocation policy for the P-SEAMLDR API buffers

Agreed, I sensed that too. The 'struct seamldr_params' I defined is
not really the ABI. It is just Linux's way of representing it. But I
underestimated how much the distinction mattered. My bad.

>
>I really want those concepts to be separate.
>
>The _main_ thing this does is introduce a structure just for the
>allocation policy. Who needs ASCII art when you have this:
>
>struct seamldr_alloc {
>        struct seamldr_params    root;
>        struct seamldr_tail_page tail_pages[SEAMLDR_ALLOC_TAIL_PAGES];
>} __packed;
>
>That makes the data structures plain enough that even my tiny brain can
>understand their layout.
>
>Here's a patch set that fixes those things it was <gasp> 100%
>hand-coded, without any help from an LLM. How quaint, eh? It compiles on
>one config. Here's a tag:
>
>> https://git.kernel.org/pub/scm/linux/kernel/git/daveh/devel.git/log/?h=bigseamldr
>
>This is not a masterpiece. It's still a little rickety and bounces
>around conceptually quite a bit. But I *MASSIVELY* prefer this to doing
>everything in a single patch. It's the best I could do in a morning.

That branch looks great. I like it much better than the single patch.

>
>The single patch tries to solve about 10 different problems at once and
>dance around all of them. The broken-out series tackles them much more
>sequentially.

Yes. I now realize I could have split the single patch into at least three.
My own changelog already listed the steps:

  Redefine 'struct seamldr_params' as a multi-page structure. ...
  Fill the structure in accordingly and raise the maximum number of
  module pages.

The broken-out series does each of them in a separate patch. The trick
I like most is starting with a zero-sized tail page array, building
everything around it one patch at a time, and only then bumping the
number of tail pages.

>
>Any chance you would be interested in adopting something similar to this
>approach for your next submission?

Sure. I have tested your branch and will post it as v6.

>
>Arjan also had some ideas that the code that manages the population of
>the head and tail arrays could be unified. I'm less sold on this part,
>but here is -- in contrast to the rest of this pile and to prove I'm not
>a luddite -- a vibe coded stab at that:
>
>https://hansen.beer/~dave/intel/unify-populate_module_pa_list.patch

Arjan's idea is a nice one, but I would like to keep this series
minimal, so I will not include the unification patch in v6.
