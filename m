Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235149;
	b=dMS8RnzAjjhHdJiaeyaJTsxU766QCQdg8OaGADrm35uHW/BSsBeTNqcFD+vZWor5XPns
	 vsKGsqX92DP3GzsZ6ZOVX73fBwCs19aRl2YSkkynXNd3t306gT3jhYrzGzL0eaRdqjEbU
	 nI/2uvQTzld8VDlABe4v4KJI59CXWsEolQyZQ3qpj6Jzb0bV61VjGeBl4W13BTNiFwbgw
	 mAODVpM8oxy0C7gxnEeNJ8wbP1Bf7zuvBW7CdDeKsu3TlheI25IOrZXPvFwdMJjX2h1pF
	 Ujr3oBJk1mHC7mHAKpLIkgZl4Eb49ZOT1bvfsk2iLL/ek5NvGsZ3K9ShTZhiTLIiExQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235149;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=JqmmBpk8l5r62MoJTO+Ju/eHZLb0vjhT5TOSiEdh/kQ=;
	b=g9YXtAWQ6v1WnyUEjoV4xnedCOqwwDaa02zvt1Ts7s6c8sNzbQYaxbO8Q89umHQ9CNU9
	 ChqBl+CF69u6Lfw9LZXo/t4hay0HOQJpLOf1JuPUoRKtPrRRA7oDlZrNutTB2zHP8eTCJ
	 roesUrJGqBUPrtiVFgkzXm9bqgtBrWer/XbLBmjaNRvt4YEG2taF2Jco7dD5fG58NkyuE
	 akWkGG1i7Ky2K3buk1zy2z8jgpbbZt6Kdu6qhAbrjYPfnFSrNZg0dl4DWIR3S9N740pMo
	 /8LvXNO+NgWycxshur7Or+KesE+BxOECN8X3esKjUdXMtVjDdWSBiiau+lhoyNakXCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Obe+y0Gv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2C5606A33B;
	Wed,  2 Dec 2026 18:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2C5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Obe+y0Gv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796235150; x=1827771150;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JqmmBpk8l5r62MoJTO+Ju/eHZLb0vjhT5TOSiEdh/kQ=;
  b=Obe+y0Gv7uIq3j0Kb8HiV7Xr4eMWSNBj7zqUNNZ82DHPzhINmSoNGWv7
   X9dTk3Y+lmFUuyqCTyJFVr9B1UhAXlJvBEFKR7Rspz0USu3EAm4Q0KHwO
   PewQHT89YghFUUxuZO/biPE0ioerLbNQ2tj3vyd35xD6cjYGWGetEgWy1
   TkGyScVKJfDEOdO600tvXgoulOz+uA8q8AIzzFFqTQTvzPOoZXT5fN2HR
   6hteflH4ZAqH3oTEZoCB/CFJbGtNqWq8p5z2vxcHl9Wtv14Nd1LMbLbr7
   Bd2AKseYojJ0BzyOGKvyy/vF4NoOq4nB+Z07LZ6VojpSLd+7jauPkocSu
   w==;
X-CSE-ConnectionGUID: O4O48aHmTaG4T4I7U/gUAA==
X-CSE-MsgGUID: u1bov22ZTTOMxdm2dMMhqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5172278"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5172278"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:29 -0800
X-CSE-ConnectionGUID: gA4HnFZJQ7KslO/qcuj9kA==
X-CSE-MsgGUID: kPw+pR4tRJqan4dwKbUj2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13523516"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:28 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:27 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:12:27 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.21) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U5s45PW0WL1xxolA7TRgtgreeUf5fue3G3hze5iPbLTSBqnMlaSVsbIiHvDvwHSaHIV+4sRgR4H3X70cE0JfizpOEPkgBBYoZ9tAI9fpdKBtQ/CD4ljfyM979MY/PknJRNSQ4h1E7kkgiuLohqpSCUInDjO/SbfioA6N+xiqpeB6xduo1lnhvGunNzfDSVdrkotXi6BjajKLlLXNoPX6YCbq1uqOu3Vsgy0hfAQtx9RBRfpLbagUGDgMDmywm2x+T6wWQ9cCaKjB81duM67+1c8fZmr/7JKBQS6ffsGMHkI8JK5HlrU7PoBIJZdi8FNoA5OkYaKGp13t7nD9BW1eug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JqmmBpk8l5r62MoJTO+Ju/eHZLb0vjhT5TOSiEdh/kQ=;
 b=KeJTzKAjtSqcTnqc45Xb650a8BBqUnEfjwrhlAOBr8hKtxGx6FnpieyfYQQWBk27qEPcaTTO7yjjVGBZW1WYjbPEyVV6LAcRvyLiQDzE7QmPRZ8vAR9oGvfKPIGXmXk288yRRJPnpRcSdEtG0p40wk3vLncwYYkyl5VaPVyoF4iDs2rDbxpkQ+QpIsPOA+y+s8Vms7yQ3kRMU4h7hiwfCD67JLV23qDGj8RtWUDe8iv/Kg9ntohBI9ORfW0kpyFqrKx9OZeCS/ajc9DGvmDRUsn2zemxUMtT72lXoJZzow4MC0nof//Cc9aeiYzPmXLwfWoIGPH9rQR3Bv3aLfVWMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by SJ0PR11MB4894.namprd11.prod.outlook.com
 (2603:10b6:a03:2d4::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 18:12:22 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:12:22 +0000
Message-ID: <2f9ae103-99c6-4830-afcd-43715075b86c@intel.com>
Date: Wed, 2 Dec 2026 10:12:19 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: [PATCH 1/3] KVM: VMX: Add support for the secondary VM-exit
 controls
To: Sohil Mehta <sohil.mehta@intel.com>, <kvm@vger.kernel.org>
CC: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Zhao Liu <zhao1.liu@intel.com>, Jon Kohler
	<jon@nutanix.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261126022743.4082392-1-sohil.mehta@intel.com>
 <20261126022743.4082392-2-sohil.mehta@intel.com>
Content-Language: en-US
In-Reply-To: <20261126022743.4082392-2-sohil.mehta@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH7PR03CA0020.namprd03.prod.outlook.com
 (2603:10b6:510:339::29) To SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11)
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB819107:EE_|SJ0PR11MB4894:EE_
X-MS-Office365-Filtering-Correlation-Id: e354e4d1-f674-4ccd-9eb4-08df509fcf83
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 2IY+ENUNwv6wfDu4u1MPR4h2T4T3w2fiQF6Vt3/gQ/XI1WrJZoHlshoTdjuGQ7NX//trna0SVxez9g7JCqKXh+7vfGvl3xnH3hU6gWNLVZosjM634YBe3LK3v/q74FaXXlHC+XweTeuUEPNv1Bj1HlaqPYF00UKQceqifpPaeJRU5ZlKDxs9gPk96icvNqbfVgmPLPi/M38/MGpYoWJCALUR0hIgeMH2ksgCfQmUpcsiEoT895AzipOFdyi69YP95ftPF0YLeVOuG1W4XdlbSZBMh8vAymmV1A90Qoj0mix6PomCrIFiPGBV4wi+0QbywPAaePLdp32mCTvU449M2j4G6cKJlDlSK6nCqHAhozU5eIV9Tt83MbyVWRJsNsamW2qsP8jn5e1yZquZTtddDofWzmw8H4FWFOWgL0L1rad9w6auaR8ugNFI7dIJMyW0Nk/fUmgBNAi6sERL2w7sm+sb0a7G+2LZSP+6exjqhmW5lcocnd1HI+cpmY42YdvzJarQ6DRyJXTwVgTQtMjbC2FL9ERKh/H8yxqYCI3ES9j6Elc4oK4vROlI7vLgkWZPYtlNcoG8LVLr3UIaVue3JQWZNB6pvTOfyBGRSn3tE2P2DgWmn8tmvz0zAYvR8Ujm
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2s3U2Zrb2tTVW54Q3VzVTA5bVJGdVcrZWVJSElsNzI5T3U3YmJKYWVJSlhR?=
 =?utf-8?B?azJOWU5lTytOZU4xZUhLTlhhTFEwU3pPV2ZOUDl5bGRjVkZJMUh5aWJ1bmo4?=
 =?utf-8?B?Vzc1Q2p3anVNZThCZU5zRVF4NGJ0N0pMSnJSQ09kNTNJODlBUU94OEdwRWdk?=
 =?utf-8?B?cGR1YUdKVi9CZjdZcStENHBzbTdRbmduM1h1MGpRWDZvRk5jRkFIZHJhM1Jt?=
 =?utf-8?B?dkdxL0F4ZzFoZk9meWtsUk9rVTBrK1RZQi9ldDE1ZDlJTjdlcGRoOXlzdHcz?=
 =?utf-8?B?NUJLZGRCUkhhZ09NOFdrbjZEUFB2QUhtVWpTK0N5cUNaRkdVU2pld3dQTDFo?=
 =?utf-8?B?THBoRzk2QnRRZUNxQUZQZFZKbkllNHpHTmN5eEh3azErSTVKRDYycVRkUEFI?=
 =?utf-8?B?QnZNajZZRUthVVNtK2tOdG05TWpxRVhCSlNLMFhjWDVNS1FXYlhpWUx6aUVr?=
 =?utf-8?B?UFkzRTdEOWdHeXB3dG5KYzdIV003dTFZaFlJQ2g4ZzhGWm1RNTNnY1RyOU9N?=
 =?utf-8?B?emRqcW1WMURMV0htYzIrTStHNW00a2FFNHM1Mm1uc3FCMjJScE9ReUF5MHRm?=
 =?utf-8?B?ZC9sT1ZTWS9RTnNqU1F0WGs1NVNZWjZZQjlOeEZheThzanJBY3hoNVk2KzRn?=
 =?utf-8?B?Y2RHNVdKeFVqdlROUTdWSXdFQ055WXBqN3gvdUw3Rmh6Q3V3R3NCcXplNGl5?=
 =?utf-8?B?VEZrcnJCYnFPcjgzR3NxeUxZTzF6M2d6aE9sY2FQSHNka0FtRGNFOU1aVVlw?=
 =?utf-8?B?eStybTREdWtoMk9oNVptM3RCWWV5NHQ0aHRNdUxnS1prR3pId3RIWlJSUXI0?=
 =?utf-8?B?dFB4NXBnWWJCV0h5d3IwTHArb2l6a0JTS2RRME54OFpYU0ZFb2o5cTE4RWYy?=
 =?utf-8?B?U2MxaTJRLzNHRGMxVlZLWEoxamovT3FNbytFb1g1M0hRb0RsMzNlK1owaUc1?=
 =?utf-8?B?bXZyVHIxQ2RoSzdGdkUzQm5qVXVvVlBGRWZVSWRrUnpsV2xIRVpJWlZIOCt1?=
 =?utf-8?B?VWJHU1QvTUZLbENiNzdoSG1EVG05ZXQvRU9BV3dYMU12bkxMYUFGMGRvajZw?=
 =?utf-8?B?NnFSWTd6aVBXbzN4RVdqWnhWcEt4M2kvYmk4UlpxbnlXRithRFc0VXgxaDNw?=
 =?utf-8?B?SUYrTTJKMGtkb3p5ZXBpRTFpTWRENUY4NU8venRrVUF4K2NHSSs3SG1XUlEz?=
 =?utf-8?B?ZWpTcE54RzlyOEpzbENFcEpTanpMeUVGa1JiakNEbGhBcldlUWpremwzQ1Mw?=
 =?utf-8?B?WTdlQnpFaG1mUUxHeVFBYkFjbFVQNTM3eVo4ZVJacDNhT3lPTitCMnJqRFVq?=
 =?utf-8?B?V2JWeWx2TGdabGxLUFRCaHE4eXZES2FVdnBxb3hwWUczeWJ6M3dyOUxUaDRa?=
 =?utf-8?B?RXphaW42dEJEazZINVFLdzNkc0c5VDl6bnh5RGJZNjJsanFoUW8vT3hscW1M?=
 =?utf-8?B?MzVnMmhwbzNhdDFRa2hBd0lKN1dvc1hnNGhRTnFpQmFNSi9oSzNta1lndFlY?=
 =?utf-8?B?ZXlyRTB5N3R0WXRVYUNZVXZ6S1d6b2IzSnUzbGhNRjRkNjVJSFN0MjZIbzZk?=
 =?utf-8?B?SHNkdmtlUWdFV0RHL01yenRmSGtDVUZEbGJ1N1NvWDZrWFBPVVp2eFRiTDMr?=
 =?utf-8?B?WlRkUi9TQUJscDRZRWYxOStCOUJTVXQrSHU1U3JDSWlpRUZsZTFtTVR4Kysz?=
 =?utf-8?B?T2U4Y3BnUXRDNzgwVWE3ZHJTa0JwMGh5T0pLem1ydU5aZkcvMVBRQWFHY3hY?=
 =?utf-8?B?WTl4bzZqK0thVFpRa2I1MHVqdFN1enVQS2xML2hTMXp0RFVTOVBSdTBpV05q?=
 =?utf-8?B?WFBGZm04bjBaZFZvRWJlNUNtVURteXNsejBUR0xiV2wxTHVQOUx3Z1hpZWJ4?=
 =?utf-8?B?cVB2UHpyZ1lFK0N3U0FsNFlpbkd6amI0SGJCT1Q2enpRNCtnWFExUTFnYnJr?=
 =?utf-8?B?SkwxdWEwRFRobnhwS3prdzMyZzFvNGJKcFB5UzZWbjRqY2dlaXF1Y3RBZlpP?=
 =?utf-8?B?SWJjbnNkYjZSOS9lYnZEZWExZjgxNEVTWnNoOFN4aXoyYlBJYkR1Y3JBNnNE?=
 =?utf-8?B?ZXFhSmR5RGlNREhPdnFPaHQrT2hlenZ2TWJkZzhiUXNMZWxEb0tTeEJHWHFm?=
 =?utf-8?B?anlJU2kxMllpbmVFNGQrVmUzMk1BekNzdDBLNDBmT1J1ZzdYTFlZb3JHcTZS?=
 =?utf-8?B?YTk2aUZSSGNvSVVqSm03VGxscTRUNW5GTjhla3RkRzVWRzkrZ25pZ0Q5QXI3?=
 =?utf-8?B?cytQL3haSHFYb0NUZjZtU0l2ek9uZmVQOHdJLy91bHB2bWhDWm9ldXdkMHVF?=
 =?utf-8?B?WFZ6eXFSYkJleUJvT3ZQYW9pcEFnNytXS1dWNm5wd25hZ3NCUlJTQT09?=
X-Exchange-RoutingPolicyChecked: RqwksiOhV0nFDUAlf7KxhW57wdZSm1q+K8HfvnQFn8ZT7EWE/+edNnNVdrQv4EgcYuoHOlzJzxsqQMi9d57n8zm2IojU0A2BB82FxM9ZLox8Nxpg1ptBg6mKfJKoynS4775mDXKe6Gv2owLHcNQAsGB0OT2kymlwzTxpndmEFXHhZCPI0RRKRL82lzynLDEhwojWFciHP6vJT7i7Ndiy0bhwjKIcmsgx38T1xGsMYxgcLG0LU8yiZdbrzx78kEOHeEIvFlaiPIGoZdYAq1+3oS6sJlxXgMuy5KkyJcS++Z0LDr9zuxzNx0tl4mDX1TmRFR/HFTm0AdkJxfzZkTasjQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e354e4d1-f674-4ccd-9eb4-08df509fcf83
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:12:22.2295
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TfXbx76iTDM0SIKeNKyfxuHSuvURgCEXUb8uaBBwFpbqqLFV24G4axq2ZW2YfuUjLLc2in1r5TEHS/9aT3X4qn1N+yyhu+/vyV8gXlS+jxU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4894
X-OriginatorOrg: intel.com

On 11/25/2026 6:27 PM, Sohil Mehta wrote:
> From: "Xin Li (Intel)" <xin@zytor.com>
> 
> The secondary VM-exit controls are a 64-bit VMCS field for controls that
> no longer fit in the 32-bit primary field. Bit 31 of the primary VM-exit
> controls activates them. No feature KVM supports uses any of these
> controls yet, but the upcoming FRED KVM support is planning to use them.

This reads more like background explaining what the secondary controls
are than a description of what the patch actually does, so looks
misaligned with the guidline in:

   https://docs.kernel.org/process/maintainer-kvm-x86.html

   Changelog
   ... lead with a short blurb on the actual changes, and then follow up
   with the context and background.

Based on what I understood, perhaps something like:

   Support the new 64-bit secondary VM-exit controls in VMCS
   configuration and its shadow data. Activate the controls in vmcs01
   whenever hardware supports them, and copy them into vmcs02.

I also think the subject could be simply:

   KVM: nVMX: Support the secondary VM-exit controls

...
> Copy the controls into vmcs02 as well. vmcs02 inherits the activation
> bit from vmcs01, so without the copy it would run with the secondary
> controls active but empty. That is harmless while every bit is clear.
> Once a feature sets one, though, L2 would run with it silently off,
> leaving the host with L2's state after a VM exit.

Just to clarify: so, you resolved by copying into vmcs02; otherwise, the
issue there, right?

> +static u64 vmx_get_initial_secondary_vmexit_ctrl(void)
> +{
> +	return vmcs_config.vmexit_2nd_ctrl;
> +}
> +
...
> +	if (cpu_has_secondary_vmexit_ctrls())
> +		secondary_vm_exit_controls_set(vmx, vmx_get_initial_secondary_vmexit_ctrl());

I was wondering back in V10 why the wrapper is necessary without
any gating there. This seems readable to me:

   secondary_vm_exit_controls_set(vmx, vmcs_config.vmexit_2nd_ctrl);

Thanks,
Chang
