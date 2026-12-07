Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636956;
	b=VwyRKp1FHDAITuxJtd1BmnIHtSdhzT1GnlngHiNC7WlP+pXFS7WFToc7Zvh36Uq69NyK
	 QMm/AcbL3AuNFftoi5cAobSD5XpCP6NqnLQ+dchBWNVElseiQrM4dSIFnvG56shN14I9F
	 eyrpnpPlQ3PGBQOfrus5Xidth34I28bsrKeKCAMbCiuc1EIQXwIU9RP1vdONk0XUHDdau
	 NS8mr7eIkdeOMxa7sk/M77SgYOTxvhp9ciscZ5EcG6gqstX/gmTuRgs1QBU4cFSUI5NRC
	 46YZ7XuAvwYIzKqxZV9HmPuNIwuozH1oMTlxMOukyzj7WZgnwfP8sSrmCToOxdPl3ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636956;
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
	bh=pIrk+bpD+dVD51/C0l+oODZ1MtxXSNj5jAP8CXNaPN4=;
	b=gHTLFVw+n0qCkJOrQKJZGjwEXD5s4YBJmCrXc3tw8LlahwLF5NvpGsoX+L2ol/UMloH/
	 /lVkxOFTkmp7aTAqXfDeNXPGpCpioWEhLOu8DPxv2IhmUg3zZ3m0w2x61F6t2QJLABo59
	 4GbmH0ky3p4llikdFj8z4904Fyi/3AwwJR4y/FXQ9mYo3E/ng11RjoTZP+0Jv6HsZyd/3
	 dF6sXm6oU6iP1B675nJEZnsUeEcNQ2laq/j02NI+X6Ic1byQoE77smUBMSLIxxq+hi94s
	 SRVu7a8DGYfQR3OKbEZX7cN9htx6cx9KyaTbYI0WZKb8hLCl+P2VTfqBQ/2LwVNQxPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJQ1S6pC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6125606A682
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 09:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6125606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJQ1S6pC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636955; x=1828172955;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=pIrk+bpD+dVD51/C0l+oODZ1MtxXSNj5jAP8CXNaPN4=;
  b=lJQ1S6pCPqh6Iom6SYBg3NJWZDNH7FT9Bl0GAEiJVMacmP2TL2pwRYtS
   +EnMlsyMIXAi39TZp5EcR0bbYnByRIAP/wq7hg0NJe4AAwSRSHb4qT3PU
   +zyB2+bEYxwldekF83ryh6qI2Vg+j0d+Loz8NSzv8DZWUDvdYnOxU4Uxt
   s/WU+/qw4l79hoqGJ3yrjmaVF0GDskzpRLQlI/vtA4ZTeJvFkGypFcYb1
   pzSTsOR/7+7o0DLxHZcFkY+VrafoxSFREg9B4CkZ/cgXszg3sCb8/lyxm
   xb/Sx5oGbRAIvF7hTrtgA0jpEllcgFID08NX/tYo/TcjmtgVjEITdsLWs
   Q==;
X-CSE-ConnectionGUID: dyKXx8CTSk+q9H8Xauec0Q==
X-CSE-MsgGUID: aasqOGN3RSOIELGbc+jHpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5401646"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5401646"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:49:15 -0800
X-CSE-ConnectionGUID: d+5RWhJTQdSRozXU31fJ0g==
X-CSE-MsgGUID: fQ1OFtgzQgq1YUeckC7QNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14522435"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:49:16 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:49:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 01:49:14 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:49:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sC90EO+6O65slSFRomt8KNgK8MjGO1+7NDbJt/nFNVeRxj3P+ZlKKwC7RdM+TCOuiGiOIlXSN6Uxa/CwlyvRZMMMv/pjqd2qcT2zd46gAZbSjG6Z/6xrRpxSn2KDRRAao0JUL18BiRip8tADKxC9QvrPiEVN/nBWqeXvJV/Cw5DAtsRvLWv2wCCmw/YzaKqzUeXr5aJ6wR65Fq66GMDZqm7vpIK2LiIgk8nosy4sXezXCAAEZMSc7oOCY16H4hhRDiuo7nVM9eA+dGIGa5HYJE/utgJfkwJacFqvQ/5bS/y0RHjH548CIpNXP2a5TKZQiG04X9ty3NY5wsEdA/Y2kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pIrk+bpD+dVD51/C0l+oODZ1MtxXSNj5jAP8CXNaPN4=;
 b=gNImGRs/ikP6Pb31a1vXMEvuB/McwTGKlSBEVu9QbuWT3oFIK58oyCWx8gpdyorAJ0cfB75mbr16L+WWctn5KcAjqIKKyJIuaQtNVGaiFdOPN+Jzsk1PqXqyEka5NJOJ4aIxy5qOq1sjtxTa6mUi2C66MxmKVWRW+JWA5QBl8RCeIJiQ1HIlxBjdA0McLAloHkQAtYR+isDgtR+vVUpjptn0aoozP1hBFapr/nBB6K0cJ5K8IlULmYQTDve6X9UXNthDshnWeVnt8/2MW2Bq34vBJ/36uaCDGOANFLFSTWa0cfW/YmkFS3kU1sgEXBscnxI5itar1X63oEcFVhThxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH8PR11MB7967.namprd11.prod.outlook.com
 (2603:10b6:510:25e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:49:05 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:49:05 +0000
Date: Mon, 7 Dec 2026 01:49:03 -0800
From: Peter Fang <peter.fang@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <axaBD4yjKU7MmPVN@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <sashiko-outbox-250449@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250449@kernel.org>
X-ClientProxiedBy: SJ2PR07CA0018.namprd07.prod.outlook.com
 (2603:10b6:a03:505::22) To CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8)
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH8PR11MB7967:EE_
X-MS-Office365-Filtering-Correlation-Id: b160c7b5-774c-4214-593a-08df544754b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102124527099003|261102123227099003|261022075727099003|261022105027099003|261022113327099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: eSQBOKrZ+h+8wo2K+gs7ypcjTmy/tS/7BQvcqTiYwJcbrnRRQCD1qkX/82OjuZiuBQNU8NaZ0x3erbLnKdKeonUoKUFNkZXDzm55Rq/5Kzf9uMobLE7d21LXlDueCXk22X/PePzkfxqqCW29Xc2Aap5YDvMqD+ZuKnOFuzRGyvkVvwDAOOSjE7kf7BKe501SfJ30PKTZdcvrfLx8Hr1Yw+xr0/zEYI5W+JNnDPXRUdOUS1LZeFYfrFxLFFf54XRMuQ5QfASBx53HE6V6KehYm9DWy94KaGJlY1ZdV33wPGetjPsHcCUri2letUMuwH/DBfT72O5y6btvlrw+WmLYy3PEUlp4i6SIEwJd8FFNI0/t79Kj+3azvQe9MmJ3c7SsBWKYywPOQ9ze/ovZPtYpkNtpFTolmkotmbw5JvdxA3p8g/shjy3kQHoIZtGqIaL2J4iJ9Z210hcss7HV7RzXkpEtFFMne9LkEBwqpxNIoKJl4iu1DnGQxTia/VSidn2rh9P9OnX2DJNzCefkBgFrWHwvQWiYQQrF7v/SRK3J2mg4y/3X/B1EQZTVFZPXgqnsC0k3BuJnn1D4GH1FY2TMOnSCnhnqMp1tx1+Q8F3HZ3krq6nn1OcFSLeqgOR2axulxGVVZXyzjgPFcWzR/evZ5bWZ76Euz1qN5w6A7N2Zh/U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102124527099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hwFNW3/ZrejtUTYGXoEKuLm+jN7I3erpxmeAaElxDcFvdwQ1c24cM8HcvuU6?=
 =?us-ascii?Q?ZatwKS1PYQiwVuE+eS3XKdKMk3ZJgFqOZY0V3C0fuX/vwyHp2u3JldFqBYmb?=
 =?us-ascii?Q?3dtDwHyK1NGdpmPQWIAlmVVVzdttmgFgb68Oq3RIkOzHdroEpDu7DY4UYO2c?=
 =?us-ascii?Q?BJzxioAR0B5Wn60bTRDq+T2XBgvirfeU6LzHTRQVr2137azgItNE9bjnfFYj?=
 =?us-ascii?Q?1WmUTByxnSFvN1GWcMezbZL9Kzkr+ELKDXkDmYepSrHUg3dDBzxJ2lWAcrj5?=
 =?us-ascii?Q?sEXPOZ2fbnHQTwc42W6T195f+Ya6CGsSudvue2SqFaVKDS25o3ro5/tpwU1B?=
 =?us-ascii?Q?VwCWU5I3mlxNDMdOWoHFbFm5pyEmGFyal8muyMB1g9ryw/MtajcOFA/RMWbc?=
 =?us-ascii?Q?O4TvPTPBXEj1ThZ+5ABx4/ZZ4N1izqc/PwsjyqMd1EfWFtSg6djcizTaTWhk?=
 =?us-ascii?Q?ic0ZGrT57xEZwYlCTXzlcxU9g9CiVtlFYTFORGa/rtF/dxzZRlAvk8q3uj3Q?=
 =?us-ascii?Q?psSn9MLNI8u1vX3KAe8nl4lN4uY0yoeuv/X07foI/kHlm83ZgrZPSuhPQia5?=
 =?us-ascii?Q?bxlhLlyR8/Wp8kXAv/Vp9Glns69i8s4vyZZeHSospoq6WyXNPHzNGu19gGMq?=
 =?us-ascii?Q?ykHxkyG95lVKgbLB9nqfEUoS2p/uroZU6pNtM/b2G/svueCdbYRBcmsLeqhX?=
 =?us-ascii?Q?tSkugXpdknD2jfp8s42a5GDeV9veK+YluwCbl5Bq7FZUjxLOVkYmIxsFthSg?=
 =?us-ascii?Q?tqk1GgzbZh7nb1t2CiADCd0xr2Y5GIZFY/ILFG3K0i+v8E0/uufZRpTlkekm?=
 =?us-ascii?Q?fABhKW6oiD471gXUCmYlOWwkihdCzyoJCL8Gq+LsE0TwkMFEtOtQNc6+wmsC?=
 =?us-ascii?Q?qtUbqsbLZLB08/yTC6MasKYgEy9LFqL6FefyWgDm4EXK3zSduXCNW38T8Hha?=
 =?us-ascii?Q?awyc0BeSQUES23i3t6QYAEYrgbuV8W5V3ojqFBI7iyCsRyO+jCSNSgeNQIou?=
 =?us-ascii?Q?MpC1vD7Vfm9cQWdi2PH2gA6B6PqFYfofiOJ7HgvQRR7SQMpC1wrWCWCeycxD?=
 =?us-ascii?Q?eza569zhOjwH2kCPRULhV8abi4I7Z7G84q0j0W3YuKGhT9wVzSTfIOZoKcIv?=
 =?us-ascii?Q?cqf44z5dALeiGCm9OO0fz4AFSzXG/x/9IwMDp/gYAUyaadOpyz+WTLFfQtet?=
 =?us-ascii?Q?IGXyHFVKDhHGv5+8LLuTs/hgiztO1sU4Ac1+ZqvtqaaK4tEqDrSK8HUFZgJ2?=
 =?us-ascii?Q?/9J4eSs24tI4g15euYx1rjl5AbHTXZOaWpnVjuY5GIR+ighuS/7fAUh0BaPD?=
 =?us-ascii?Q?qV89KncWVDFP7CmCyuJkmoGbRPy0XOvyn8amXMonL9CwtIdKcK+abO/nuTFd?=
 =?us-ascii?Q?ONesc1DfawfKlhH6eaQsulZmWHTrgVS60INT9ULYX545ub6rBaxD7hVjEQdP?=
 =?us-ascii?Q?kWRzvzhfpzNwjDjxW76vdbCPSO9oFIPwpyedJlEWVlblJWSVJHnW3+JKiS80?=
 =?us-ascii?Q?KXAION5uqnjiI/f047FrocXUv4rJDNdQDUq97qqgFWAKmu84EU2V+ojVrjay?=
 =?us-ascii?Q?+j1+VWI/R11xr/teWwTLKxEZx6gzhBFrSbglmQ0C7UEwrOyHaiminXw6qWHX?=
 =?us-ascii?Q?+ZgVSNpZnmycDp/SWf7nTVIPZe60D92Ap4jIloY5iyrLYHgFo/jIJHNEJB30?=
 =?us-ascii?Q?AZNReE2xtYlS5UZ05/ANfvKzj1rkSdVT9hmePUfD8Ds6ORY9NhySrsafOYxF?=
 =?us-ascii?Q?PCsqqQDVHA=3D=3D?=
X-Exchange-RoutingPolicyChecked: OTEBq1/rnlVSJO7jLhllv/0rnU2cMChCUW+ojGxQGNuYvfJGPMsxRMi2Wm0WGf/OyW9TVFmhpR/olslmd76bFdHwzZvmEDUYGAw3kD9IxbgaQ9FJWfDDpsntsQlV56OdMPlf7CKNt895r/fmuHwh7r12ErUSymXCSr1pbX9WZ++OIM2H3oQTH9+rhLkcwq8ZKN/fU4LBdhm0h5SMBBHUz6y+ugQOsVlPkh6iKizSJJqPU4olKjqeapbIhz5S60F7yfKI6em2HRWDm2JOWwzfdNLkop9N8rZ+cbJxQRtVTP26HFpRc9t5AVqpJdw80pce4CwzJjR1J0xwlNjokJVeOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b160c7b5-774c-4214-593a-08df544754b6
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:49:05.2311
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /6HbPrjSaaAgJLemBWbcQmwZQLORI5YduWCm1Ilx6zw5XDRXi9xm0xJNLTf4fRo9pMUvEGRKWzKtnTwGg9WVnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7967
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 06:44:00PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] x86/virt/tdx: tdx_quoting_enabled() omits
>   tdx_module_state.initialized check
> - [Low] x86/virt/tdx: tdx_quoting_enabled() unpacks struct
>   tdx_sys_info_quote fields
> --
> 
> > +/*
> > + * Read the TDX module's quoting capabilities.
> > + */
> > +bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
> > +			 u16 *num_threads)
> > +{
> > +	struct tdx_sys_info_quote sysinfo_quote;
> > +	int ret;
> > +
> > +	/* All usable add-on features are enabled at TDX init. */
> > +	if (!(get_tdx_usable_addon_features0() & TDX_FEATURES0_QUOTE))
> > +		return false;
> > +
> > +	ret = get_tdx_sys_info_quote(&sysinfo_quote);
> > +	if (ret)
> > +		return false;
> 
> [Severity: Medium]
> Should tdx_quoting_enabled() check tdx_module_state.initialized before
> reading tdx_sysinfo and issuing TDH.SYS.RD?
> 
> During a runtime TDX module update, tdx_module_shutdown() clears
> tdx_module_state.initialized without clearing tdx_sysinfo.  If
> tdx_module_run_update() fails in reinit_tdx_module_extensions(),
> tdx_module_state.initialized stays false while KVM stays active.
> 
> When TDH.SYS.RD still succeeds in that state, tdx_quoting_enabled() falsely
> returns true even though the quoting extension is uninitialized.  When
> TDH.SYS.RD fails, read_sys_metadata_field() logs three unratelimited
> pr_err() lines via seamcall_prerr_ret() on each call.
> 
> Checking !tdx_module_state.initialized at the start of tdx_quoting_enabled(),
> matching tdx_get_sysinfo(), avoids both.

After boot, tdx_quoting_enabled() is used in two places: 1) getting the
TDX capabilities and 2) quoting through the KVM ioctl

1) won't be of much help in this case because it's just a cached state.
2) can rely on the quoting failure in the module (since extensions
failed to reinitialize). So an error will be returned either way. And
-EIO (module failure) also carries 'hw_error' in the ioctl.

Runtime module update failure is observable in userspace (although not
directly observable by KVM). So userspace will see an update failure
followed by an onslaught of quoting failures. Adding the check won't
really change that. And in practice the module is probably in a somewhat
broken state already...

> 
> > +	*max_quote_size = sysinfo_quote.max_quote_size;
> > +	*num_sessions = sysinfo_quote.num_sessions;
> > +	*num_threads = sysinfo_quote.num_threads;
> > +
> > +	return true;
> > +}
> 
> [Severity: Low]
> Could tdx_quoting_enabled() take a struct tdx_sys_info_quote * directly
> instead of three separate output pointers?
> 
> struct tdx_sys_info_quote is already exposed via asm/tdx_global_metadata.h
> (included by asm/tdx.h) with these exact fields.  Passing two adjacent u16 *
> pointers (num_sessions and num_threads) makes argument-order swaps compile
> without warning and forces callers to declare unused local variables.

Hmm... I think hiding this struct probably makes this function more
KVM-friendly. But if anyone raises this it can be revisited.

> 
