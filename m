Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235167;
	b=aoT3ae1LoGA7UJHv3TD8Gbyk1cPFPLYavxY2nYrA7qEzjBahFe8EFdrPKbakOhsFQEnz
	 g+GouVf71VuvslwDwPE+n0Jgzi2sFpIUWo9ZnXyU5ygCR74xWsu94RNmNUUSpzCRjCO9a
	 +aREXegnxioaFidyyIu+6d/jEwVnonOjGuUN7WGEFiYBOo1dTkmJyvXoJFOG4BR4sLqeM
	 sbTKZoysSPCKS2XhfBIscGBUg/89CPQGJ2R+oaQ5AkErpMGHXlHYnQ3VprNVDd+tF897L
	 hbYpEYMnnzyjtiIo8OCjLicxa3gbv7Xkl1Hwc0V8vozLu1XXt82lXQTYfQ4JUZt+nEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235167;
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
	bh=VH8Mk4ULf93hvZXANNAhWtH1QvlpgYz6rjVe3P8qRjI=;
	b=OpRZD5enpFyIWvs6TgRvZMjXXc2nS+QONQyR9jqR1GLizBdWnFyEHQIrPAeZSAQ4TqnG
	 uUzBHOby0oKzdi/3D+Cgos8m5GCB8h8TiZamb+v4LUaaJYPbG3HrNS+TAC8dsgM2Roqum
	 I/255w+cI+r2tyqQhkdHNtXFa9vLX3QEJowhd7bG8oeNfyQccZmDubwZvElgk9hHhzen3
	 wewWIrgbPUKPlzWI9IL+O0EZ/h5TyaTCDeA4nBMNE/cDZ5QScngH9u+kLy5/W0O8hPkI/
	 3j8KPVe2y8j6efAjYIWV4rrl/eC58jH50+D4c7iOCzF25mbg1FEpeO8u05FWwYsiO8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzaAWloB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B545606A335;
	Wed,  2 Dec 2026 18:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B545606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NzaAWloB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796235168; x=1827771168;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=VH8Mk4ULf93hvZXANNAhWtH1QvlpgYz6rjVe3P8qRjI=;
  b=NzaAWloB4k/pKQjwuDg3YmFKA4Ss0QDFpVnBNflYvVaXx/XRnv+IEieu
   N82Nr8slVjU6bQk0MTY3u5MgHfdBhsIVvwSLiVdcbTMJ0IdcCqZQlfAbK
   d5g1omeIHVrh4HZ+tWKUtceE9A/A/bIapdtYsbfHDNFGwKwN8TE4FWOvH
   GkjFtqCegCbmDZ1Etu5IFrZMEvmbt4YUIGgiwLCvuwLh9GHR5DLgQ5OL0
   KaOJ+0BgFbcEt2UjbcBicIK0W04SFbYIQPmxVXO+MD/RGdXXBf+b6r8GP
   6XllkVLT2yi4HyBc5f/7QF3Cj425/kKgcdKcyf0iRFMjvknNxPRABtPsO
   g==;
X-CSE-ConnectionGUID: fLLjXyETT22601FFiYbSOA==
X-CSE-MsgGUID: fx5RfuKYRyixMTnDYkV6fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5185594"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5185594"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:38 -0800
X-CSE-ConnectionGUID: J7p3zO+3RRO0j4zbGXFGVg==
X-CSE-MsgGUID: gQLie8bRQIWfmEmDDCf1kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13417647"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:37 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:12:37 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.37) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yI1i0+sQ1q8oQbCCJNp/2zfXByVw8A3qtI707qjHhXDnQKuFajxH2CCHYy/66rfost6wOv5ds1ACBG8DGal0zwm3se/lB/SjCrdguZiYaE4W+3b6SZzVXDVD8TeM7U8puiQwNSi+BimSmQn8j74FWfXOTrfLQiMKaHi9s4Wq2n/5aN9niBH9+BbXjKGGrcfQerQ9wAzjA6LEGMVc71KiipSsGljZPS7+bDJEuJBlFeH9e9O2sRhsnYylnfEkzJsXl42lHR/z8Q0T8qaX3nskzJgIyXdRhJRASWkOdM/3nh7DUCYdz5r+AHE+ciqlAMm22J3vxVqUJpziIGbIE49lyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VH8Mk4ULf93hvZXANNAhWtH1QvlpgYz6rjVe3P8qRjI=;
 b=YubgPtFI08P8iLBwikZVf9KohVykVZYMN3nKAc6r2LGDebfGKWS8y1t+ppXHV5WM/O2JYyxBlDt9bm8OO0ApgumAi/QK4bD0WYgfZG+hGM30YHm69w8Mo44W37MZehc0J1mN1j6zuhhu3WZ0myGQT0b7SHopxCkfBwbSCWcHuTbYNzvBld3QL+gZTYGkq0DSYP/RLzZ6eWZ6mSfe6LbmRWXMhRYOomWQn2Ai7GKJhEYIFZpTaQuoonshRCfBGY+y2kgd9cMzWQlUyT/JJvQZlyfcyDP0ouJaGZgM46zpTtdc3I+B8ip3EFVxr01SlnFGWi6++fNGNG/KobHrISYFSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by SJ0PR11MB4894.namprd11.prod.outlook.com
 (2603:10b6:a03:2d4::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 18:12:32 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:12:32 +0000
Message-ID: <11528fd2-7045-4184-bf27-b3b115327f7d@intel.com>
Date: Wed, 2 Dec 2026 10:12:28 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: [PATCH 2/3] KVM: VMX: Treat partial support of an entry/exit pair
 as inconsistent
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
 <20261126022743.4082392-3-sohil.mehta@intel.com>
Content-Language: en-US
In-Reply-To: <20261126022743.4082392-3-sohil.mehta@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH1PEPF0001330A.namprd07.prod.outlook.com
 (2603:10b6:518:1::19) To SA3PR11MB819107.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 121cdc8f-080d-4794-ffe8-08df509fd55a
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: n6wdwW/1MomvyxQxU3ZUtV6W3GIKQ2IIlQdzExaso2DbKitjWAm1TgTGAXdISOEiDkgdiHev1/JAY7a0/wyhaRo44LOkfY17qnyxqrXd2Y9TRUhq198fNEElepygoBiNU6rgp5823ObAAUxqzQlVaNcipbBg6ZHW9w5cLcU92jkTxjYl9beO3IEfX2IwIOPW/OnM0dS7+61bqhx/0yB0z+pZlFfTwPo1Hf0Zrv6doY7toJlc2VKR+ctY6BLgQi3skuuUQb3nnzeykn0vXl7964Af4c6eTx2Ds59uXSK9Acg6JBgYTD/8uwxnfyaxvuiJqSKeGpKnl+Brlo00wrU9TTyxrN5Jcy1wgO+1TGu5ET/suXrs7Nxj3MyAWndbZwBtziyTMXWy7xaGJ8Rq/sh/c4JriIj/TdPks0xn8BfshGhB42HvW/zJX1H5Hamc/bhcQQlAYzmoXYg2UQMfTTR8DGkxE6Mw3aLqASWcG8MlfAKNDZPHoPV8Zd9RKxL459wiH9XoSAC0pt5hiX7LcbyJQOpu7j5Ay98BJKh0ryhwwoblZH+x85msFksysGNDfoWixj4hcU+PKmmfQfM5+2VbMjjy0KgUGziZnDUUlsH/RJn1bzCGfMHPU6jBsD24kxzHJxZ+R6RLZnyr4SBYej+qs/aoD1s8a4GlfbjpciVY1VE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aDhBT1d2QlZjYUNVRHZKQ0NMT1c0K08wYkJQaGllaEVOL1JyS29JTGpGcTF1?=
 =?utf-8?B?Njkybk1VWXdOQUFUZ1dzMVV2bnEzNFFFdUlJVUN6dDNYR1Rqb3RwcVhFT3Rl?=
 =?utf-8?B?MTMzeEFBM0hIQ0lCTjRBbkdTMnRkenhqNGc4dTNqeXBja21vb1dSWEthUWVU?=
 =?utf-8?B?cDZRZit2T2NZWlB5M3plQmg1Y3ladHdYSmQ0MDlzdm5pTk40OHM3NDhJak8z?=
 =?utf-8?B?MDlmdnpSekdld3hWbFRoNWJha2RocktGd3VoTGxLVEVWUndaeTd3NzRKbWgx?=
 =?utf-8?B?ejcxRzZjNEZrVGc3bjFSbVdJcDZBZkpwZHoyUXNMb2Y0djJZbFQ0SjlsaCtK?=
 =?utf-8?B?eEc4em9Ycko3eGFkY0FHNzdiM2w5Z3ZUSGp6RE9HTUY1TDl2U0ZpMFlHYTdT?=
 =?utf-8?B?UG5kN0VubmYxMW5FTzBqMHk4dTlzNzJhcm1pbDZYanZXM2hWTjNuQlpEd2Vr?=
 =?utf-8?B?YkNpT25pc29hdnRDZFp3Znk3cStpQWl0SndudmZZTExZRDlBWUpGSGp1ZWc0?=
 =?utf-8?B?THc0TU1IcjRCdGJhcWxrZ2VnZWUwcVpDc0Q4WllLbVlkandLYWZPOGxxOW1z?=
 =?utf-8?B?WmF1VDE2UDVHajltZUJ3THJEcC9hU05xMGJIUWpEb0dTNDA5dkFINjVmdW1E?=
 =?utf-8?B?Nm9Xb3JCVVd1RTg0SUtXazdpNHpjRFo5b1M1M3NkRnRoMjc1NzNOeUc5Vmpr?=
 =?utf-8?B?aks0WTR2NkozRnoyWTZIS050cXcyYStxUWNwOGJKSGUzT3lYdEFmdFRaUXZm?=
 =?utf-8?B?MkJIM1ZIWlhMV0tDaU1Qd2xvWk8vQVRoREdiNDF0YW5FL3FWZ1cwUVdqL1g4?=
 =?utf-8?B?YU13Y2tRT3pwRVJMRzhNMUxCMTRRa01PWHYzWWhSRW8rR095MXRicDFsemJw?=
 =?utf-8?B?bDlUUlZwbUk3cGEvRXovVk8wVEt5dlRSNVVvUHR4MzBpdnYvYmJITk45MDJk?=
 =?utf-8?B?WHl1NVBEaVkyQ3E5S2pzQXkyYjMra2ZCK1hOWEFTeDdvanhpY3crditaMnQx?=
 =?utf-8?B?U0Mwd0hXbTV3OXZwSytEK3FpTXF2U1I1RVRybFQ1b0xiV2xlOXhoc1BmMHRl?=
 =?utf-8?B?eUZlMVFQRElyN1VUck9pdXBtRkwwKzVRTGowS3l5N1FNTjFleU55UisrNGF0?=
 =?utf-8?B?Uk43Z0lET056SmN6NE5YYTVnUGE1RHhkcjRPcGVjSzNMTjErQTBCNjE4MG9h?=
 =?utf-8?B?S3A2bVIzMEp1MVVJU1ZtS2V3ZFRiemZjaS9ZWFRBbkw3b1RVcStIaTJDNFB1?=
 =?utf-8?B?NmhmZUlMaXlaSmFTRmtUMnB2TlhzZDJ0V05CaE1zcTFHRURNTG4zK0trMnBo?=
 =?utf-8?B?MHYxN0NvOWFrcXBEYndDeG5aUTVwaHl0bGc0WWcrbHhUejZtUHZYOE9KVWlD?=
 =?utf-8?B?VFBJNXFSMU9EcXhldGhhUFltaFBOZnNzQzFoZmtLZE90M1lyRjBjT0NYMSsv?=
 =?utf-8?B?QWxaNHZHKzNyYzdOYUx3c2tORTY5QmY0OGFpSC94OWNldVhYQWxzNVpwLzlz?=
 =?utf-8?B?NldUSHhLTWxIazNTR1U1QXJnUTIwUXYvazgrcG1CaVJDUGVmUHdSbkZ3SGVZ?=
 =?utf-8?B?T1ZoWGRJWG9JamZrN1AyWDAzOUdMdEdnTXpwUFlDTzh4dUNzc0NoUXlWTDFp?=
 =?utf-8?B?MXZIQjMwVmx1eXBLUy9jUC90MWpqaGhDNytzSk5JZ1FKMHNvWFhkdnBCaHB5?=
 =?utf-8?B?aHp6WDczQ045dDhPbzZZSFVSTmU5YjJwTTF3L1IycHd1VzA0M3hsWEhKUlFs?=
 =?utf-8?B?Zm9hbzZqN1F0WGNWVVZsSVdMRmllcUUydm1nM21PY1RQRm1XSXlNMndCbkl0?=
 =?utf-8?B?SDF3NE16R2xTUENGVytBR3EveEtvdXZqbHhwVkNNQUVyZUhNMEhJNHY0ZFhQ?=
 =?utf-8?B?VGJKSm1WR0hPNFZQUi9ndVllNm01RXpsVGRwbnp5QXNqcTR6bTEyRlhmNHcr?=
 =?utf-8?B?ZEJqWEkyQWx5VkI2Um1yK2c0N3E5V1V2Y1h3UU5DZGwzZExtQTkrMGhWN1NG?=
 =?utf-8?B?VlFSZGVBYlVmTFUwd0xSazJCMmMxZUlJVE9RbnVxaE50MnRGeXR0S2VJSTNy?=
 =?utf-8?B?YWNXU1U0WnkzY1FKZ2hiR2wveGZ2amR0dEE2WXV2YnRSUk4wMFN3U3U4ayt4?=
 =?utf-8?B?TlM1QWdaVlV0Q3N4SFFFY2o3cU1ucG00NWluSnI2Y1A4d3pZYktKSjd6MUZH?=
 =?utf-8?B?dXVZQXdUM21zaGZ6eVI2ZUNDaHB6eGlkczcvbWxUNUN6Vml0K0RQZDF5RXR6?=
 =?utf-8?B?OXdlRE1BMFh2VnZ0K2l4aEtPT1dFV3JHZjhyR2dDeDE5am5wajlVM1F1TUhk?=
 =?utf-8?B?UWFzS0J2b2lJQ1pycklhNWFhSVE1RE1mU01nOGtVaVhpaGxvTnBFdz09?=
X-Exchange-RoutingPolicyChecked: FvZUn4Xi1DV20vJ0rAIABGJQUBkidvhJMtYg54Rg2PN1dVwycKVk0vRmQ5ebnC7aLq8HIgMpbcMMgpCjoe3gOUi44ke1tZdiXe7ejC54lGZYRLO7rKWPjfXa7Bi873eeQWVvdWncLUKyWz7mlOqldS592yRGNj6DCesKjKUmVYA8uN1JDS0XObe5V60InN+nPYoQMQCgftGNlFjo2TzHjJaHhSPjjppHFxsW6mPsZUiDQwLBIb/8qq+S8Qp6QXDeakoh9u/ygNy6pCdL9b7xeox9jRHVTcNmIvR7cC4co0X4/RY1s7l/rvK43FW7tzOdexYexVapzBkQXuPueNSoPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 121cdc8f-080d-4794-ffe8-08df509fd55a
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:12:32.0491
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UXb67WAlX1Jy8wVfEomiNSq9cF4ivAo1o5mgtWFydPcMPOThrb1Y87TGPXrH7qwpT+RFpk4qt9BMFPnRQfWoKBc6OozBxIMe2oNLGXz+0ag=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4894
X-OriginatorOrg: intel.com

On 11/25/2026 6:27 PM, Sohil Mehta wrote:
>   
> +/*
> + * A pair may consist of one entry control and several exit controls. It
> + * is consistent only if all of its controls are supported, or none of them
> + * are.
> + */
>   #define vmx_check_entry_exit_pairs(pairs, entry_controls, exit_controls)	\
>   ({										\
...
> -		if (!(entry_controls & n_ctrl) == !(exit_controls & x_ctrl))	\
> +		if ((exit_controls & x_ctrl) ==					\
> +		    ((entry_controls & n_ctrl) ? x_ctrl : 0))			\
>   			continue;						\

Nit: Since this condition is a little difficult to follow without 
explanation nearby, perhaps better to move the comment down right there.

Thanks,
Chang
