Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796885571;
	b=1TcXhEKdrZxGmI1rl5vZEjBCul7CNwEaTfp2Bw3RnO9eG3JGNU9WaSdpF+OtIUsLDBCN
	 e0m5B6axihEsMo6gxnduWDyZnu1P0sztZGJ/G7N16ol3VftiOC/5ecxyKDXrYiSNTREeq
	 cg51gvMscVEYVfFvEsoEgm4Fofo9sNVfaqrSuZyGagsE0sPm8APPiFF7J0aTtYFwiO8DQ
	 WvdyT1MwQIRDyQBY2iEil9gLcc2SteF/uQi1+pgkSP/XCUD9XVhWwjzTMB/XLQrlo5T1r
	 MoBOqk1YQK3RKwLvbqSOaHvw3KtJYnQMq40qDAJie1ph9sryoSHLZbVH9pVJP02VKuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=l20KwuzNwE7zjKRs3vaqPe/y030BwF+Pm3YFKVSvj98=;
	b=3/2mC59+L7WeqSRqdKxhKgB+aPy6t5+Xr9zKlnAOF4PPRTZDhR081ceHk9M82kC+Xd2y
	 IXzqACWDdVN5C6m/woUDU2mmVhF8KwcYyEmTACTDloydczsyILGbWjy9YxPbgdCxcbIEL
	 dpz7YumcLuQtSJCBh+pZ9dqrfoSz7slixDIsOmyPj53Lr0P6tnde+XN8JZOCcA9gojm3+
	 ZY8HqmC3U/LUG11X/bOkehqcnqATAyk8yDzFypjW75/QJBr0ZFS+gM7Fy9qCIqrXrEddk
	 u4EwflQXzfXWA3zmgNDUBs14NJ+2vab/QodtAcWhcnPalY4J3XR6KqSl8ZgSF4oirPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pz7UJTLI;
	arc=fail smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5CD606A31D;
	Thu, 10 Dec 2026 06:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pz7UJTLI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796885570; x=1828421570;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=l20KwuzNwE7zjKRs3vaqPe/y030BwF+Pm3YFKVSvj98=;
  b=Pz7UJTLIFUEr+rGONw1JzozvQg1FE95ftrFufBZ1r/FWNVjlnS4UVlnu
   J0VHUaeq1eiHs41TUF36Qnv89MGQNpmQVrCXpBfVgjNwMjcQYse8f0u1t
   TCo00GisoxnHlusjQYoK0GlDbiGT3F9cVwrAm9T34Mm0D6s84I1KXCqtH
   XvwAl1bR4oCb6JGe/c0TzPBc3pG6Mr2cwRhQ4sbUFEz7fcfV2tUIE6AHO
   VJnwWOY2kFrL7MiQA+wq7HJEO3Tv+p/kXDi7d8yOxedFGHApegZF43ivE
   gY8sLBF7P5uPGENgP7PZCpDUGyyNF3xU+yagrf/IuS6GLuv6J/HA/dG0T
   A==;
X-CSE-ConnectionGUID: tHdxnvp9SVSApJifo1n+rg==
X-CSE-MsgGUID: RpnQmND2Ti6UBBRWCV2VkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5784141"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5784141"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:52:50 -0800
X-CSE-ConnectionGUID: COeFenKjQdaKY3H4+/gHug==
X-CSE-MsgGUID: Cpue6jvuQY+ARFZubvLpoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15529993"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:52:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:52:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:52:49 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.70) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:52:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d4W7OnrEWATYiB767/m9ZRkt2FSlbK5/8sLn3lg1sUQGU5xqOHGxjVHNjzVClLZlM6B4LPbO9Z8AjKRuhGSTK6ahLGCscaMmOd1SJQDXlxsv1X4Om/IMH7EIFlcuR/ZhMj6KOFBkqZdDVgKJTJNuENtquvMcwtmPpUe++Sv3MblfivvaDLridHnSQs7iUVQTkrDaOZUTrANR1xZV1dKzvC/NM1r5exzUIVmNjxGD6Ce3r94/DxE0b0w2SpGH7AyprPBWOyc+Ri30KUi1kh6NokkZvQVOWH8gKVeviU1vOmh+cEGRoGzLBt0iLJ8vcYEZLQR1HAAtIh0Ps6rqqtD17g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l20KwuzNwE7zjKRs3vaqPe/y030BwF+Pm3YFKVSvj98=;
 b=I/la2ix8/2Wa8YwwJuv4mzye0uvMNWnw9hnEHk52NGhDvGN+sbL4Qc7VRBIV0JIHllL4yW5GMbafikNxRI+nGX2hPL/hDANO+XqG5b/9WhaOFEDbCXX4KGLfFHcMRfWh3lQ8gj89FoQJUzJjw7wK310cEg+LkpL4zsHSO+wpbcSH3WqA932rhKccxMlUkBCrKf3kS3DpK45s+dfLJxyxncIgftT/ryDRuYm36/pe7LF6aIQGRs0KxxcxR6hT+FnStECvEzvl7iL17F962Q3OA7iQV/0uxUXTumlPigMBZkqbJPT6jzT2twa9VV3Aexn+yKoKs4mtUG50keWb2z8/sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH7PR11MB8251.namprd11.prod.outlook.com
 (2603:10b6:510:1a9::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 06:52:40 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 06:52:40 +0000
Date: Wed, 9 Dec 2026 22:52:37 -0800
From: Peter Fang <peter.fang@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, "kas@kernel.org"
	<kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 3/8] KVM: TDX: Require at least one quoting session
 and thread per CPU
Message-ID: <axpMNZuf9Wv6aUVf@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-4-peter.fang@intel.com>
 <2ce9baabb7f02dca9ed10e728b7dd7ca1e070021.camel@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2ce9baabb7f02dca9ed10e728b7dd7ca1e070021.camel@intel.com>
X-ClientProxiedBy: BYAPR06CA0008.namprd06.prod.outlook.com
 (2603:10b6:a03:14b::15) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH7PR11MB8251:EE_
X-MS-Office365-Filtering-Correlation-Id: 88d92494-2968-42fc-7ec2-08df568a2eef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|18002099003|22082099003|261028144727099003|261021121427099003|261102123227099003|261022113327099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|10067099003|56012099006|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: etrK5tMUabRz+oJgy4EgjmDkfpiUUhR95D5n9zV8yd5CL8VsUgdIJ+gIgOww49WxTE1UOhg7+Swg6nOgMJsOsfCUe2YXhr8EGDM2hhH4l0bTfM33Nq16EKieSbCMCwA6gJ+/nSCps9LoilFTA9/6l6RM5C/GhJz8544e53VP82awNVXgcpniXBLKR9xpbNcslpT15+rD+kU8SJrm0ofXvbMxz7DFf3/M6hIuMavfmKnrJBLTf/k+zC1op6PBUzAyv4BxQY9D+OvPd7uLDoCSEC+s5fsKJ82CQ2nt9KoZQbZa05s1qtmLIeV7Xt+/tdmZnAIkXyw/9J/ifJ2syNshesZNUWxwgeFHoPnqAcFulGqdqdzubwhQ1KsyeqopjB9l0lmHK+9C8SY7thveeg3/A3qpycrK8TlJDhuiLivJjEVr6uDpDGGShRkQDdxZegCmi1IQxFEl3WdsQPiKDPZ9+adrk6gBQ6ZIHbu7/kie9l/QyCTtGP+j93xq6lJ0egPpFfl8SBk2/3XedOzc4OfTDURKrLJQksYxyUcIpCtlOmI4jtUGtanTPEKZtSkUpnDq65UVS/MV43DNT7cW5XRkA30y7x2gY9b4jZP8eLkT33ewTcaRlR4ToCy6PPQyPLaAz3m+B9exdFSoLdyd8b5IiXxASIltFidc9Jk7QcsiFWo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022113327099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(10067099003)(56012099006)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Zy9KRVByK1BmR0JKc0QxenFaaXl2MGF1T2tsb3g0cWVOcnVjMHJRZ2liQUFO?=
 =?utf-8?B?ZEIxZzE3NERGcjVpWUVpenBuZCsvdTdxSWNKdmgrRldtK3crdGkyb01jaXFK?=
 =?utf-8?B?b1dlQjlZTjZFM01ZWm1Zdy80R2ZhN1o2cVpjU21tY1VhcnhhaTF0Yjc0TlJr?=
 =?utf-8?B?NllaTzB4MS9QY05SZWgwVytiaEVCRE95TWE2RFE2NGErbHh5WGhNL0NUaENt?=
 =?utf-8?B?N3cyNFJtY05CZys2L2paWnpJTlhhMEZ1OXhOb1R5SDZySEMwRC9rR3Uyc0lE?=
 =?utf-8?B?Nk02NThqSTdYL3ZEMlRzeTFWeWRVMStZaDMyV2o5RHRpa1FMb1FWdVIyZ2d3?=
 =?utf-8?B?NzA2WnI1NFY0MG1rcHZYNXpQOFJoQklxVm15eVd5Wm1LWEQ5QWlMMHZVK2N1?=
 =?utf-8?B?Uk1PNWFjZWRteEFGL2VaU0dFVk5tRjJHWVNSUEszT2ZlZHlqdFNodEZZMHk1?=
 =?utf-8?B?TXlTbldmWmpqSldhT0lkMDEyRFgreWRVTW1LRmVEYXNsMWp4RVJNL3N0SmVo?=
 =?utf-8?B?aVNXMW5wZU5aYkdOcGpwK2ZvaDJmcnRRcFkwemN4Mk5HU2UrQlBmeGd1RUZ1?=
 =?utf-8?B?NDZUVjM2NWNiby95YUdpb0poc2hFS0lJaU0rQVRnWEVtZnJJcmZZd05JTjRl?=
 =?utf-8?B?dE5kOTA4eXAxWWF3TEdkblJSN2NwMTdnTWM2bWptcThGaHNJVlZnNHdNWGNE?=
 =?utf-8?B?K01nZUMvbVhKZk91a2ZwWm5VMzhyM3kyU0REbW5oMEp3WU94N1RTZ2ZTTFBM?=
 =?utf-8?B?YVluRjRNblFkcEJlcm5rSjFUK2hCRnFKVzYvUVZ0Sys2cHBUVzNhM1ZOem1u?=
 =?utf-8?B?Zk5kSDRDeUtaNVJzK3Z0Uld3RHRBK3l6R1BIWmNUcnhoSk8zL2x3anh4RkdF?=
 =?utf-8?B?S3VJb3N6b0NDTTlLWmxHVk4rZ2E2Qmt0VWFoSElPekpiRzZmemNEbExKNEFz?=
 =?utf-8?B?aVdJRTliL205SXF4VmhDNmFRL0phc0JyVmZURHl4VFAzbGlSdlMzT3ppdXZ6?=
 =?utf-8?B?ZlpWdWhXcFJ0eUxYT3R5M0lLaDVmc0loYmsxKzhwK0UrdjR0cTkvRUI5alQ1?=
 =?utf-8?B?N202VDJJQlFqWHBib1FTSFRVekpVRi93SkJ3RTFRZG9NTTVUZWhvRWgwd0Jr?=
 =?utf-8?B?OEl4ZTMrV2RqNjlDek5YOUNlZkczWkk1NFk0WXA5ckdocU9sTURWQW1lcjdT?=
 =?utf-8?B?TFZMUTVwckhQQkQwc1RMbWl6RzYvdm5LZEZ2T2JMN29PR1lDRURYcW9wbzc1?=
 =?utf-8?B?ZXlQR0RmZHl2VkhQdVFjNW91YllFcHk3bHVhOWZpdk54VGluTHFEYzZCNnd2?=
 =?utf-8?B?WUlYanZLNmNhUHJmc09BUGtUdmtLQ0JpWlpqK0RKVDRJSVZubzZ5MFY0ams5?=
 =?utf-8?B?SDNYakNBbFA5dGxtalo4TGNvcGtUbnNTelcxTyt1b25GUmx5Wk5KUDZMcXBP?=
 =?utf-8?B?S3BJVWVIa1hXV2RxUmhTeVZTMzdPWmNtaXNaK1RUNFF0dkRJaVV3WHBGSzBH?=
 =?utf-8?B?VVRyazJ0bmNOWG1RWTZCUThpUmsrdzB6cjNYVW9DNHJ6ejVySUFlSHpRcGha?=
 =?utf-8?B?STFUWUFXYmd1UTJuZC9IUzNMbEg2QXZrNjVkdXFKM0xQWjUxblFhVDNkOWNM?=
 =?utf-8?B?SmEybVlZTklYRTd4ZGxPSWJBem0yZUZMMloyVko3Q2tWenpiOHY2MUlDd3RW?=
 =?utf-8?B?K2E4K0pLK1JiUFdOdVJHTGtwK1kyZW1tcGVNaTVlODZEcG5IQzhzZFhiSnM2?=
 =?utf-8?B?Q2UwZjR0d21WRDdWbGRpcmZ0MzE5Zk5pUEYwbHFOU2JlTnJRL1VFMkVsZUNO?=
 =?utf-8?B?TUI5bFVycUtHZXJoby9NVWZyMUpWTkNHenFmV3dOdnA2WGtDejNtSkkrNGw0?=
 =?utf-8?B?TC81dGU2TjV6UTc1TFBVK2h1SlErdW5aYUtQeEtPZ2lnNUFsSTl6OFJRSkU3?=
 =?utf-8?B?Unk2VFJ3Qnh4ZGtoeDNUU21yVkN5VkM5QVBsVjU2cWpkeGhNZ3BIZkFhcTJE?=
 =?utf-8?B?V2RlTCtSLzB4MWp3Z29aUU5qdkN1YjZzQy9Sa3dxVjIwYUgvWWtLZ0Z5M1pN?=
 =?utf-8?B?V1I4WTIzMEtwNllxa2RlMHhqaU1EQzRpVzE5Y1lMNVhxcUxJUzBxUmdoYzJH?=
 =?utf-8?B?cXc4dUFtTjFwR1lPZEhhZHNVRUJDcFZCZkFFLzBYUzN2RWVkK1o5ZUdOckZa?=
 =?utf-8?B?M3VscFlMdUdOMXFDclc0OTduWHI5WWRZM2dhaHRvVk51RjRhUzVCNlo2Ty8z?=
 =?utf-8?B?KzNNY2FmNXcxbWR5QlQ0elVDSDBscEV3QVd1RS9sVXQ5VThWTVg0aGZqQ3VJ?=
 =?utf-8?B?RXJFRHZRanlRWlNtSE9aZkJYVktCRFFEZFVEeXBIUTd6SDRuNWR0Zz09?=
X-Exchange-RoutingPolicyChecked: SRChnr59t15SvPTJNomynz3TIsMMir7LiRSNzEluze93cBxyAd5rixfG9qMiKsQ/UDGU0qrZf+8miHls4GeLp9+lnNxVsuodDtidasWGVX4Typr5C9Kf78NIlQ5vARqLx9qVdQ+F8dxqahHlw3Tsqxa/KhU9g+Qp2YS+ehufXR/QwZ7A7AjSt4aDKV0m7LwC99DnatpXLzA4qY1g+lmmjZc99v/lWpgnsipAC1B6KfqaVPAnkNWAH+X0bT48DqzfSGW82JjFc0lSJqEztf2v47ipp2I2B/xBiBYruQ/xCIqJmc4ARzLBG097SLSSFU8W7W5DpfcJTgUz1jJAFfHK6g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 88d92494-2968-42fc-7ec2-08df568a2eef
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:52:40.3833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zgFpUvkE8Nws9Vd2HxBeVBMRwk8oyEf1UiPZMOzXVL7BwCmr9Zr+lN2VUh/WREhKer+gC/5KkvVneHyO23BOHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8251
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 07:21:25AM -0800, Edgecombe, Rick P wrote:
> On Fri, 2026-12-04 at 10:18 -0800, Peter Fang wrote:
> > +	/*
> > +	 * KVM only allows one quoting session per TD. Make sure a free
> > session
> > +	 * is always available as long as there is no oversubscription of
> > TDs,
> > +	 * i.e. no more TDs than logical CPUs, and that a quoting thread can
> > +	 * always be scheduled on any logical CPU.
> > +	 */
> > +	if (tdx_quoting_enabled(&quoting_max_size, &quoting_sessions,
> > +				&quoting_threads)) {
> > +		if (quoting_sessions < num_present_cpus()) {
> > +			pr_err("Disable TDX: QUOTING_NUM_SESSIONS (%u)
> > smaller than number of logical CPUs (%u).\n",
> > +			       quoting_sessions, num_present_cpus());
> > +			return -EINVAL;
> > +		}
> > +		if (quoting_threads < num_present_cpus()) {
> > +			pr_err("Disable TDX: QUOTING_NUM_THREADS (%u) smaller
> > than number of logical CPUs (%u).\n",
> > +			       quoting_threads, num_present_cpus());
> > +			return -EINVAL;
> > +		}
> > +	}
> > +
> 
> This strikes me as trying to validate the TDX module. From some offline chatting
> with Peter, if the TDX module does not support the number of threads Linux
> requires, nothing bad will happen. Userspace will get a busy error. So how about

Just to be precise, userspace would get a -EIO if it tries to start more
quoting sessions than the module can handle in this case (sorry I gave
the wrong info). -EBUSY can only appear when TDs are oversubscribed,
which is expected uABI behavior. -EIO looks to me like a telltale sign
that something is wrong with the module.

> we just call the limited support modules this is worrying about as buggy and
> then drop this patch.

Sounds good to me.
