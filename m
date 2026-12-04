Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796420673;
	b=waDNoaH1v01pd0caI2X8BweRVuSabdp2jRzyUMVwfS8mTduk0MRpmFW+U3nspaigZkgu
	 yLENUZw66Q5Px2Js6ZGvfj4qi7Oumojxk5w7tcK/rPHgMlc8Mhip587J4xrzDtoN4ng3x
	 ZlmWv1hx0w+AUq/XVgTfI6AhlQw0b1xbUbfdhT8XX4iUY1E38bOW1H2y/mBR5CeJ2ukrB
	 kpeit1RU+dJvfkHXDQcON7061zVCryFS2Jh2KckclK0imhePyjlf/1sJJF6pkGfPtljwq
	 eewogP4MaF+dwct3DqmC6zy8qWwx56OjUzqY8HneiRJ+ccebMhJ0vuNJg3rA2pm7T7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420673;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=i+0dM8arzKIReP5f5naY9xwqHPz7gk71Bsii0FWbApY=;
	b=NOINi0q8e4jxYCazhH/hfgpHmhSJ792SvFt7yOoemA1AgXQsBWKMvS8Cu1zdAI6TBPJM
	 GoyiahvY4LdAEEtwYN3OemaV1DNZYaYryc7uO5rAob5PUBdRS6Q+d7up4cs9Jc43O09kR
	 NQR+P0RqH5d1ybbJboyd/TDe4qZ1DOKyxuLzmnNujiIGGG0kW1RiFb6jGyTmTId3EZCL9
	 xMeoCuTZe6JdkrgvePrWsD/qFZZ1TeLQterXR/S+YqJDVQkHLBMVDzvK1M1ZUjrVRvhqt
	 v8/hzmxSkw8lyp6Be2ZWZW2meizztGpGEns3OhSF0d+mnf6BFxm73YRCTEGie5XSRBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MCf9Wf+e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D24606A322;
	Fri,  4 Dec 2026 21:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MCf9Wf+e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796420673; x=1827956673;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=i+0dM8arzKIReP5f5naY9xwqHPz7gk71Bsii0FWbApY=;
  b=MCf9Wf+eJYO4QJbL2LESKff4taAJtniZF1rRr/+fJUreFqcGL9ISVDQB
   V/9G4ffJ0D43A1pK//InLPyTRw7YhoTCcV74Hp2cwNl77Di2iKE3fV7PR
   lxDUHfYIEn2s3ZdwXV7WhFN6G1S3DJw0zuDKhO7wgAMdsjxt3LQft/Wft
   YsQrTbB6aqEN8mMY7Kj6uvhUajVqnbop4jXbu9Tmd7lMXbbRZ0FGJVyPH
   MMledNLF7HOD0r0HDpzJ439o/WttB5tx+doQnb83xefYtqV8Cs5dGWGwS
   mUWbi3bMddv3VMFWOiLi7i/S1kh2SuzDA2HFCHhqS93kcJKnT54uTke5i
   g==;
X-CSE-ConnectionGUID: Z0VfIWVmSgi+zSVHOMkMWg==
X-CSE-MsgGUID: 8h4nM4c8RAKMsfFQWq3RkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313155"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5313155"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:44:32 -0800
X-CSE-ConnectionGUID: i9hwLao2QrS/B2GN5we3eA==
X-CSE-MsgGUID: b1GNRQdmQf+fmr8oRD2OgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14222045"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:44:32 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:44:31 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 13:44:31 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:44:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b+bt/gJliYycXHLojT+6llwxq2KViePatVEsPpLey684YGHmfOSMhSO+sK2skLUfj4hSv/Kf8nznDtLKuQyD2Ne0lDp5yUXeXm6XJcPxj1cqU7nowLiBpFMajxjbfgl1gh6AzrG/qkCJ5Ns9EbsAoKrUYTzoEe7GtdSkyz6WrQosColcs38KwTRwtnbLUa4A9LxPoXm/xSqg6RF6DXeQMicEZivY43L1IF6jiZCpXSYghH0QihZvrccZU4XLgw8gWjpLgXA6jGFaUKFo0NYZ3JsOzJPIaxeENeUylMbLZaIR7YzfV5il/zgRqpezqTyHkWaqFBjsofKKeIHoaVg5Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i+0dM8arzKIReP5f5naY9xwqHPz7gk71Bsii0FWbApY=;
 b=NJBHja6nDo2cgOAmZ6OrYSiaUanJr57Uzk4TvFMcOHlyegFcQgse5B0zH8DZmHKMLXivyTKfBfxojhHWHk86GSLOJmTvk8nGQrJqnXTtfvTMty1dpc6RZUDoia1J6cjqlgOsItyAiuFQ2UxoUqeaA/6IAzydX9+ZflxXhqamme94r6DVoEajn5PX3h3XncrcI0kVYbbyAobYO+lv7Gw2tgESoJvRIJA6ENOHcsmEHOob/PJoDnhafQGUeMaTFlNUM53fAEYwsJOSKe1G0Jgp5P5DEuypVbdt+sRTs3kAkyNN29NuPlL5kLIaRCGkyTAiZhqvXbQVP23lDZoBScmKlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DS4PR11MB217768.namprd11.prod.outlook.com (2603:10b6:8:50e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 21:44:28 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 21:44:28 +0000
Message-ID: <75eabe4d-00c4-49d3-9bff-54fe9ac29eb9@intel.com>
Date: Fri, 4 Dec 2026 23:44:20 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
To: Peter Fang <peter.fang@intel.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>, "Rick
 Edgecombe" <rick.p.edgecombe@intel.com>, Sean Christopherson
	<seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>, <linux-kernel@vger.kernel.org>,
	<linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>, Xu Yilun
	<yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>, Tony Lindgren
	<tony.lindgren@linux.intel.com>, Chao Gao <chao.gao@intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Kishen Maloor <kishen.maloor@intel.com>, "Nikolay
 Borisov" <nik.borisov@suse.com>, Elena Reshetova <elena.reshetova@intel.com>,
	"Bityutskiy, Artem" <artem.bityutskiy@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261204182022.324230-2-peter.fang@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P250CA0001.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::23) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DS4PR11MB217768:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d1bc1a0-a2a9-47c2-227e-08df524fc5a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|1800799024|376014|23010399003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|10067099003|261022075727099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: VigpxKV8tAkF+gl/93ENKryveXQxlt6ChfkCpN8mLdpQ/4Ib/m94YCeV6RvJ0FDjsD0U6PbkTNZaCbvqs+on9oIXw6F88Qo8Qf/lSk6gZArfams1tvK4lEKjQpxQ1ceWKQ6fAEpGcL8K+kLMSEVlIK7xwaN/m9csToyA7lowhjMXdL7DDi9feiiRGH3WIzUI29JLGFOKoiwHO4/4lmiybTzXzxklCUDQFu1hxO5Hxe04DLcbs46YUcFDXw5nCDBcmCmOs3XkFpnhLoW1LUvOH2rD5sj4HC7yWg/XbVb1QjUbUYcxjoQtZVAB+2ZU+MOVp/nlSPjzc4k7/YrBPA+WaItPUNiZvC/gwTlTc7MnvQfHWbk9AbXZ8xZY0EPMU/3JeuwpfimcHcCH+vOhcLL/blIVF1QTCxXV3/U+HUYgOm7WSA4hZHF2FT9/0pdJtBhIi96dck/rkc6W3Oh7nqmVmCwEm5cKILQLNgGh+TU1eyqYWRjrohA1rOuHA9nKztF2FKl5ohnPvaHTDcNzEz6ARucfsADfkzNz22wWtKFu2IU41FP8hBdmeoAStBAuCmD6gN7w1KirsT3LycOpGwzlpUPNTJu6N4ycyv+aQuJx1uZDy74jYSlzwF2U/wJFPLsPyLykE1WtEJJr5fQNZvfuGRFffUfKwHY2p5v5JwyXVBE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261022075727099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmtIcklzU1lSODZIOHc4SDgyMTg5bWJRc2FIaURYYmdBK1FpV2kvMVJyc0lI?=
 =?utf-8?B?T1EvWWRJWmYwVzl0cjNXZjFSczUwS21ibWlYZEduS0NnVHRRMkNzOTFXVkJL?=
 =?utf-8?B?QWZJOEE0eW1VcWlKWWJSaENCamJCN2NwZEloRC84b0UweVNFUlVTZGVDVTRQ?=
 =?utf-8?B?cWJNOVE3d1htVk1FSUR3STk2KzZTc29VS1d4OU1QbmczMFU3T241UnZSUjBq?=
 =?utf-8?B?UW8rQWpPUWdwajlGVHJwQlFoNCtkNU5uZy8vcUowWmlvTEUzYTlQZXErdEwr?=
 =?utf-8?B?YURxSjB1dzJYTXdzeXBnLzBFZGR3N3dZeTRNUEdmNWt0bGtWbi9LRndmWVdu?=
 =?utf-8?B?cVFScGlvUDQ1WDhVYmdCaWJiZCtWVmo2RUZtTHhYbU5Pa0FvZ0ZZekRqNXR4?=
 =?utf-8?B?MzBUdTRsdnNzQnB2Y0NZQnJmeGNBbE1LeUYxS3l2dHdCMThhdjZEcHFLVVo5?=
 =?utf-8?B?MUJ6eE5hblJJRVZyU2JDVFYyaUZJRTA4VnN5cEliWE14cjAwUlhDMEhoa24w?=
 =?utf-8?B?WFJvNDhyZk9IRmlIajZ2R05iUVJtOXg3SUdKTWYvdGplaXovT1Z1eEVBRU1X?=
 =?utf-8?B?ZDc4RkNTaE5icmtCajRxaEFWbnhJalJnZ1FJcS8xNTNBQ3RuYVdDT1pLTlNV?=
 =?utf-8?B?NEwvNDh6alF4YTBYOVdYeHJKU09XSm00UlU3ZVBpOUI5NDJxNEw0aWMzOEdF?=
 =?utf-8?B?RHpaWEdaNTdzMUJyN29TZEdVZkNtUnRtS08zd1RzTE9lY1NreitIWS9oZ2tl?=
 =?utf-8?B?QkdybW45Mi9tQ0w1eGhKQU5TZ3QrYWhrdjgxUWRVTytzZmVNeUhaVUVYR0Va?=
 =?utf-8?B?cjZJOE90Vkx0Z0JxWk9xUlBoOUdBTDJ5bkJlaHFJZGRxQmdSWEE3c0hQaU90?=
 =?utf-8?B?NURRd0t2NTZwVm1MQ1NDUm9hTWZML0F0YW9pUTVjK1NFelczNy90VEptR0JS?=
 =?utf-8?B?c3gyTldXTVptRlRQZTZIam11VjVWRnVtcEx1WFZZWUlGbEt4dlVjWnNuVFFP?=
 =?utf-8?B?dFJURXhXSXJiWmRiZGpqQTlDUm1wTGYzWVdaVk8vRVJ0Tk5xdzVOc0E3b2wy?=
 =?utf-8?B?cXprcmtJOFpZZTd1TEpIRlZrODhwQ0tIWjR1SGs0bzBLeC9YL0xPSnFtNXc2?=
 =?utf-8?B?MWRSbkZ0Q2tEZk5wcHVFejAvb2ZiWnFtV3E5aG9FVXByVjBlcTJETWp3VFBz?=
 =?utf-8?B?cmxqZlgraE9rb3FsMmRIRDFKUFhUSHdLRW4xakw1OFljWVB1eTIycnpSVHhu?=
 =?utf-8?B?OG5KN3VNdzNlU2drcld1SFBOeG5qVGpmZFV6a3FHQkttZHM2SjQ5OEtZc0xl?=
 =?utf-8?B?SExEWmR6V0l4b2psQWZuWVAzYWQ3SG5EWmRZZmxKSjFnNXVzL2QwSVArUnRr?=
 =?utf-8?B?UXl3cHdOTkFXSm1ld0VhZnNpWUFGdEgvSEUxM2N0dW9aVFlnejJMR0dLNXQw?=
 =?utf-8?B?SmVwMlU2L2lVWEYyRGRIZ2ZSY2Q1dnBCNVF1Sk80QURNeUtGK01xMnltV1BH?=
 =?utf-8?B?ZVRBSjAvREZqVUxUamxQdFdHNmlKQmh1dVBXYjhBSmQyWUNWZGJiMlZYK0JQ?=
 =?utf-8?B?QThlWDVmRHprWHBVellQNEpDdmVobzVmRWEzTTZJcjljSUdPdFdEU3MrdjA4?=
 =?utf-8?B?VTgvYTl0WnlROWw4dDhWWnhXRDdnM3J0YkNQc244MDArTWJuUzh4VHVYUUVx?=
 =?utf-8?B?Umkwdi81bE9mQ0drcjFqYmpSR1pCcGhzTXFBL0xubmgrU1pZc0NNRktxUHVF?=
 =?utf-8?B?ZzcxZDl0Zkx0dEl1SW9wOWxUSGVJK0d0MWVyRWpOa1owVkdGTjlyV1FYZUwv?=
 =?utf-8?B?c1E3Rk9pN1FmQW8yWTJZUjhMSnE1eDFQY1p3SysvZXJxVGxES3FGTm1CbmFp?=
 =?utf-8?B?VU1kc2ltK3dpWFpJSklTOHVBazV5MVBxWEJmNmFabXUwTGU4dVByZ0RuZDUw?=
 =?utf-8?B?UUlQZUF1WEJmQS9WQzNlTVJ4TDVGWXFvd0F5OEZaSVorM0Q0bWJSdjRpWFRD?=
 =?utf-8?B?NmcxTnlTaXB1a1lFWDZXK3JFU1lxMVFKK2JHYXpQVStPd0c3dVd0bVVTL0hL?=
 =?utf-8?B?dWZJeThURTJUeFFaM2p0ajZFOHJGWnpWYlUwYlFiTWg0UWNCTmtvSUpJSXpu?=
 =?utf-8?B?dFZMOXRVMXdUcnE0WHJuTzdjYktKU1VuQ1RmNWNaQUtzM2k0QmNyMTgzc2U1?=
 =?utf-8?B?cHVPWi9qekxPcDFmbyt2WmRDMVJBRm03V041VjlpQ2hVODhwOU5wRXo5UzlH?=
 =?utf-8?B?ZVI4VkFsSE04NkFhS1p2OHJUeFljaG9CU2NVRFdZdjNJWndpNjN1ZWxmb3ph?=
 =?utf-8?B?MkxZTzFhTWV2emg1UXZCZmRldUNtUUFVVVBTNURMZmoxZFNSMUJpYmQ5aUhG?=
 =?utf-8?Q?iOf7R3dwFyE0RqKE=3D?=
X-Exchange-RoutingPolicyChecked: U9xSXXhtU/tK9oLFo4JaRhMwPYyRefT/ur9J4GUlNfqoGYduR0cm9rhb4AoPWYXWnQSXjVa+C7QCu7tT7jH63HF3Ol7GKvzRULVisy6U/40faQxElGYlz9+CY7Rk57DuTRQN8vbUCqNuB8/VoPRE8C8brll4KZb9NXXGRtKz0+YsAxbsE8ADF/FHoNxV6r07wiEEk6QzhC082X0sfzA+CB4/64ddxJpcxd9QZesixGBR/hZejHgPLFJ2J7I7TeHZBdR9T9+k8nMTVaQp9Dhz4/PjEE4j4poPgQJR8HcZxf7kjXCwy6vih/2NCfU1eKJ/agB/Cu6zZmZivUAMxJ84yQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d1bc1a0-a2a9-47c2-227e-08df524fc5a0
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:44:28.3571
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ghCMqTxa9Zea9ri0ol2J5ZpqCnHAxe2YjFgXn+t1slP9c9hEwDLjrE5og4KabpPGQ8OOLenYX3hopKYqb88twQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB217768
X-OriginatorOrg: intel.com

On 04/12/2026 20:18, Peter Fang wrote:
> +int tdx_quote_generate(struct tdx_td *td, u16 session_id,
> +		       struct page *report_page, u64 report_size,
> +		       struct page **quote_pages, u64 quote_buf_size,
> +		       u64 *quote_size, u64 *seamcall_err)
> +{
> +	int num_quote_pages, num_nodes, ret = 0;
> +	u64 *node_head, *node_entry;
> +	u64 r;
> +
> +	/*
> +	 * Pass the quote buffer to the TDX module as an HPA linked list. Each
> +	 * node holds 4KB page HPAs and the last entry points to the next node.
> +	 */
> +	node_head = kmalloc(PAGE_SIZE, GFP_KERNEL);
> +	if (!node_head)
> +		return -ENOMEM;
> +
> +	node_entry = node_head;
> +	num_quote_pages = PFN_UP(quote_buf_size);
> +	num_nodes = 1;
> +
> +	/* Populate the linked list. Allocate new nodes as needed. */
> +	for (int i = 0, pages = 0; pages < num_quote_pages;
> +	     i = (i + 1) % HPAS_PER_NODE) {
> +		if (i == HPAS_PER_NODE - 1) {
> +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> +
> +			if (!new_node) {
> +				ret = -ENOMEM;
> +				goto out_free_nodes;
> +			}
> +
> +			/* Write the 'next' pointer. */
> +			node_entry[i] = __pa(new_node);
> +			node_entry = new_node;
> +			num_nodes++;
> +			continue;
> +		}
> +
> +		node_entry[i] = page_to_phys(quote_pages[pages]);
> +		pages++;
> +	}

TDX HPA_LINKED_LIST format is used also by TDX Live Migration, so
it needs to be separate from quote functions.

