Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796377277;
	b=zxUKoTjZh3D6jUZ1Y9T9u37PusGnuxpz/lFvMnz4uwNSIe2fLgdbxGNlcN5TbMZeNhTu
	 VlC0O4vUI0SlspY6b2EoLZEFTX4xTPDdywMXmBYtVXOG9A1IeclWDJUZPDtbu7pgc14dl
	 dwLLx3C8+zH8hupeKL6xt7FeoDubBWexBtlMZM0AT3jEzSYyvsy4cfYblXI1MBi9kQlTK
	 tKdgUBFEqvebG8woWfHtKvPHhHsi6HXhhMhYciaGMtaK+nTbcYKXMqew1YJJakSNd73Cs
	 X++Kk32FfoTU4cuN4wR+aRGH5oREfOC+5QKT+9b2SK61bksxFDCqCdj4/U7Wpmip2IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377277;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=VLWdjB7S3eB1CmMYZhHrLUO+fdoZfZoUWcA25tzM1Sc=;
	b=Ak6GfXeWqpRO6ZbB3hV+G++rmG6iq1eAq+7Z+2d3+LS/c2RjYtb09d5YgH4EP/Pj/+jo
	 G75+H2n5/KbtFK9XQFOoymbShlvqAVJgyeqenaUuZ3p/uQtXRDkrWwXjPc2Iv5qg1OT1S
	 jgTqKjN4vkNTLxvm6i70C3r9YKLkF8TvWo58UDK79jmvEYNFI8LRSGhBaM+OrpW+cELOg
	 NZkLJr2Cf7HtVt0BSzy1P6w9XU53NICaQQq3wIQX3nIP5cNIPKlkePFssr5BqqVa0Ricf
	 7AEfZUFgK4U03qrbULMgsKojgS8K9kUNKl5wUXwJuzzCnl2W78Fvg48yl82W6hDOilg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJ3oo86F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5B7606A33F;
	Fri,  4 Dec 2026 09:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5B7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJ3oo86F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377277; x=1827913277;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=VLWdjB7S3eB1CmMYZhHrLUO+fdoZfZoUWcA25tzM1Sc=;
  b=JJ3oo86Fup2Mo/HhON2AG6hAOEUTcg5zaHr2oTqMTg/fGKeo54etJP9c
   D8qpu5pyDNXm4ecXLz73srpElmA0jbB8gF1bYVBgQE9ZLVOQ3yKQIXVBt
   Os+B2xWnJDKhJoHneC8MeZBbdW2QTk8YYSRqLx/2F1JDunX2y9Mf0W2q4
   RnsskaLXRuiWoAThpLApivX5Myxzas3ErYqoWHzhFnb4Agum40QxsjFt+
   IlqJkbAH0CgLqwxeGakSWTabne66CbfpKjH/cFFu/pyH3jG6wOXwE2cor
   G6s5jHmNvGQ3JqO7te/GuKYOlbPx9ASpwgb0C7wdAAb7+PhEUcuRV0lfv
   A==;
X-CSE-ConnectionGUID: Tz+7QMH0TNm60BXvGAhuXw==
X-CSE-MsgGUID: FuG/QniESkS6adMcYt7cPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5255268"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5255268"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:41:17 -0800
X-CSE-ConnectionGUID: 73AjqoQsSr+P7oYkylFKMw==
X-CSE-MsgGUID: rZ0Z55xfQUqinWdWSMUkVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14199800"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:41:16 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:41:15 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 01:41:15 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:41:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h4agDsrKEIugdThhMjzTtbbJ6XDfuoBQkxCSw/fjtpAyBvSwiXT+3at9rCikuqTvfZc09kjexEbIEty3PCtzp6PZqZybu+xYFpsTLBkk9QrJ+72VadkF/wEPhFDlAFL35nA6Z5PfE6LAmIE9P7t6FpNi4BXnoAphUAjQUON/WhIN50ABwjv5Tft6r30bSn+QtPVKaLGtF2Y+BHpxxBUyL/bWwCnQsMmKX1zLsZ8tFPrhjqu5Sondj7qUeNfDHyurwlayhR3/+G+rv4xkiwRUbhnFbuzKPKrGZWYsfISEu+ihqX7nLc4Kz+BnaZ6W2ytHcDhlgZrqx9mDqi4TdX+60g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VLWdjB7S3eB1CmMYZhHrLUO+fdoZfZoUWcA25tzM1Sc=;
 b=W0L1u8ldgTFn278Wmd4F+TewEzKgCLzVdDhnuV3mbsecDbVuOtE8zUZRUOjsai+zf4syvuyCQrGdW5jKPp2nWy3aUpg4uI+gqKFFpVsQMyPijGWMC+ZHs8ZFG2xJM++GSxpGU7dAjCGjb489SepB7QMJ7QH6oPf9vMuHTsSiBvDgLJNA3yo2ykKNV/W2mgeT8JXSYT9TrWR8ppE+5FFlvFCTbTm89I/q7OcDZW9boP1McjscCTOiszaRvNrBqVcsamy2IJOQIN4kLO9r7JgyI8PlKC3wxTguClNncJeeKMFVLPnbeaO8oShWK4f31UjsN+R6gZc42kniQvh7wu2tDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by SJ0PR11MB4863.namprd11.prod.outlook.com (2603:10b6:a03:2ae::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 09:41:07 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 09:41:07 +0000
Date: Fri, 4 Dec 2026 17:40:52 +0800
From: Chao Gao <chao.gao@intel.com>
To: Sohil Mehta <sohil.mehta@intel.com>
CC: <kvm@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter
 Anvin" <hpa@zytor.com>, Xin Li <xin@zytor.com>, Peter Zijlstra
	<peterz@infradead.org>, Andrew Cooper <andrew.cooper3@citrix.com>, "Tom
 Lendacky" <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>,
	Shivansh Dhiman <shivansh.dhiman@amd.com>, Neeraj Upadhyay
	<Neeraj.Upadhyay@amd.com>, David Woodhouse <dwmw@amazon.co.uk>, Binbin Wu
	<binbin.wu@linux.intel.com>, Maciej Wieczor-Retman
	<maciej.wieczor-retman@intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Yosry Ahmed <yosry@kernel.org>, David Matlack
	<dmatlack@google.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 2/4] KVM: nVMX: Don't drop an L1-injected INT1 whose
 delivery is interrupted
Message-ID: <axKKpPK-3suA4ZIu@intel.com>
References: <20261202080224.4165883-1-sohil.mehta@intel.com>
 <20261202080224.4165883-3-sohil.mehta@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202080224.4165883-3-sohil.mehta@intel.com>
X-ClientProxiedBy: SG2P153CA0042.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::11)
 To IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|SJ0PR11MB4863:EE_
X-MS-Office365-Filtering-Correlation-Id: eaad337d-39c6-4aea-d33f-08df51eab880
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|366016|23010399003|376014|18002099003|22082099003|56012099006|261026140227099003|261102123227099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: PM+KG7Nzznjutji1Gv260sfNqVmvYyqHJckOb/TTTazcwbc2/8/SeuLDTM2D1MRabSI/TexgEQXzZvec4AhJ2oKHFZPJWRbh4J6TBEwc5zC7teWb+UDbAvWZjXKunFpaok3ssh+j0wqMqi7/s7v7vBhy0liwJl0IFBazMG4UIaCvtq/0t9+lGil7bZDVsxqbbuGUGQ2YiBJElKv5zwJMo2JVh8L4z6k7exPv/kP0Hw3j7rstXC6cIHcDWLItbqfrTfmcNHBcWbcqogD0KBi6rGjg2CsuAmZFgVZYQUH6+ZOwvr5jpf8FFKvOvuPFn3NeGsrvJTSPeGj5NgzDIi8UrnmPi1I+B4Yj7dAU4SJ0BO+RGU1pC1h0brjD6NawL7AwQkL3CUFG1xs7Z3Pon5TqfpTn0IPx5twRzP5e7Yf1OzkTCeMygCxh/Uf9Fce4uxy90z4Pk8MAfgXKHjmm8ARBmQyw5I72AGSftyhPcx94a6+CKDhDDNA4z5enS9kMYWO6RPeFLHi68PfRlFCtPyVBGXIcw+TG01ucuijah0UmFp/qJfhwn2AHqeLMEUlobQQjHcL8lZqxQdxcB6tr35WVoGhB9IFDrnzVajZd7mkxxe6O8KxxRIBFqijfJmbBm5fPGZuBT+sJ/Sn1apXnVcj/nfD9kqJ3NuPlKLvpkJ+qfGk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(23010399003)(376014)(18002099003)(22082099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?b01Vw2aT3ccuVwvnfgukaI6s26OfWVyyq9Taj5bZH2YmDYYslnJA5wkRE3Fh?=
 =?us-ascii?Q?4Rp0/YlLm0GlhbZIMPweH90LqJewmFTj+e/DUnXiJIwYZWvJ2HmEtaUvNEqu?=
 =?us-ascii?Q?qwjAw2CaPwouWKTAOD1xDDgEe4xEMSyK/5zl/vjCTJSHWq7+t9gMoo20EOrA?=
 =?us-ascii?Q?jed+jASlom0UUIkaZH/3/y0UIV85carH4xxdtcuYWa8jooUt22uHvv09+yDR?=
 =?us-ascii?Q?p+4oUBV9Nh5Oyn7hKmbuV3Z0GmKBdgb17GEnjztMijMACaWXZg7cl6YucINQ?=
 =?us-ascii?Q?NffXQQ1W9BzKYHtY9orScx2/ApoiqJjIHsrNoJAy5Tq5vYqm38HHGbJEt+ds?=
 =?us-ascii?Q?0vDAxHydqOHm76JQE/rYmdxlhgvW6I9xDHIdRt+wDbZm2A/mpw2e9wZSmKvI?=
 =?us-ascii?Q?cUz5k68PMp0kHurwwfHIX0uqGQmxXqtkJCcJnK8oNCltLwXqm2csrXXOURVC?=
 =?us-ascii?Q?o3xJfgCDg1HxnMSK/Fgkj36KzEhVdv7TGANvr1QAg/AH/j/TG+PtpOKCxSKq?=
 =?us-ascii?Q?dol0jwt3rZN978xTE+i+W2tlkDx4i9FSmGEi9i9Gg+30fn0qWNzastTRciYs?=
 =?us-ascii?Q?8PwQps0pV5xTKGJc6SEEmYhJ+ZKYmu9yXzq+6SUFC2AxuKxiyqH/00ikzR0Q?=
 =?us-ascii?Q?gHL4tvuKsBi7jEnlwthdRFx1swJ6E/ykUBzwNhJ1DN8jaCcQ2AC2vRBxrmf4?=
 =?us-ascii?Q?cHi/Q/3UYl4fN+Zg+lBl6S2qqDvoeq4P8AIsU4gskQkbsENbQ+zv6K36GZiG?=
 =?us-ascii?Q?AasvqpQNQmVxHkuJEA4pQk+g8dC6/vAhl12FvZLafJTL5b8pHqYPgd2Zd+Oc?=
 =?us-ascii?Q?j0eOrCAEH2S0nBLKHslZktCt2NjxVo3VQfIzaY32tRFiKjP89hPS8bX/MDlq?=
 =?us-ascii?Q?vMy/0lD+8j2V2eN0A8tokglX2vKhCeQVIId7J7Xa8n+8Ff5yahBNSNAR4AG5?=
 =?us-ascii?Q?TNTqay0QEe+ssebImbzfnZZCRg+/Q6U/tlpRyZdUgy+Eak0dByf0bBfKAfsR?=
 =?us-ascii?Q?fDQUxIWIEaYBvB0B/F0Lntqw/FE9IF5c2eNhZaZIBZqzO+TS6oc4obj921Uw?=
 =?us-ascii?Q?BKaETjocgjXW/7/HaR9F32BxXMci3NC8NfYdq9M3ooYCusKCpjZYILhJeF27?=
 =?us-ascii?Q?XfNyIbgcfT6VjI8GyxmqtJPZpAtkOlttEJGSefDHWEPjzbgLd19H/bVF4B5z?=
 =?us-ascii?Q?LpR/f2YIH7M5q0/KIs3YrOBelyjDjFUVpdMPwKLXNha7RtPvBZGvQUUwHM7D?=
 =?us-ascii?Q?cgzqc7F5S+2WHkTwnzHNTQ3d4Ip0aa7rgDOJ4pAB1Zq8XZCwgXnZ+wH64kDW?=
 =?us-ascii?Q?raaRJQ9nQIZSC3t7fKHy8qYJmdGTL/urL8qPMqCzTiy6b3Unjv0x/ZbC6duV?=
 =?us-ascii?Q?mKcn/jjjl2fW2YoQxvod5aAQUfSgf3SidJ8X6QOEBqLncCZwnVAwrU/au2xF?=
 =?us-ascii?Q?Y4SkDgriuYfy+/aI3vzbRJxE5Fzuuzn3m0iYB2Z/Ht5CMns7WaWqT8DrG9AK?=
 =?us-ascii?Q?dnf3aIPsxrrwG88J8+q7I4KZauUKn4YV4HKkHlPi49OrX3CQivljNv2A9Skl?=
 =?us-ascii?Q?VYA2i+pWgzR9GIQguBG3UjkXs23jVIrfTwWoSzhQFKaf7yyJkf5+5RgugPMD?=
 =?us-ascii?Q?R+vgZs0j5OzcwfonSrd+3WJTwDWCnOIBzI+kRd+WKJP8QFPzRscKe92aPCvS?=
 =?us-ascii?Q?hzO6XU9ETsjBZcwiCjRuH+5w3O+YSculnTaLhIQ5o+atxtNd7Peywxht8XBt?=
 =?us-ascii?Q?nKZ6uIrzaA=3D=3D?=
X-Exchange-RoutingPolicyChecked: I6P/FJ2vdZVWwF50S8G/q1yM1fmPvM4MUJ8Jn4ejJVftkAgjYGJygacOBXCcDlukwiQJdgNKEHcR/54HbxSx9L6zTp/9AUsGwfE7Y8z3MQuQx22VWXoEvmUh+t4mPwM3Y+Oz/x2+64LwSFGQOuZOITd/a5SPZljqbRjt8n9OrQV14su9tiCtvabbusBfG/SQ5jXNlTM72iIvMKcxe7HhHaZtBWTt3ruECnhU2lmQif0VkecXdi/NJsO/CQjj1k/8NbbQxTT0FlljCK6FQLY0TxgUxu7hCsIp+Pik+EYbyHgwDIueMXa62DP/3HwdyOPVPKGw18+D6Mn8vjQ823eKow==
X-MS-Exchange-CrossTenant-Network-Message-Id: eaad337d-39c6-4aea-d33f-08df51eab880
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:41:07.3951
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7aPcEdToE+GGOzxTgc/ciGkANxfWwEjLY8GmCKOxD2Uk7XZwvXBFo/4nbJePocOdhBs1ls/G2gY9Za/dIoJmxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4863
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 04:02:22PM +0800, Sohil Mehta wrote:
>diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
>index 1a98f28651f7..6cb07873998d 100644
>--- a/arch/x86/kvm/vmx/nested.c
>+++ b/arch/x86/kvm/vmx/nested.c
>@@ -3970,12 +3970,17 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
> 		nr = vcpu->arch.exception.vector;
> 		idt_vectoring = nr | VECTORING_INFO_VALID_MASK;
> 
>-		if (kvm_exception_is_soft(nr)) {
>+		if (vcpu->arch.exception.event_type == EVENT_TYPE_PRIV_SWEXC) {
>+			vmcs12->vm_exit_instruction_len =
>+				vcpu->arch.event_exit_inst_len;
>+			idt_vectoring |= INTR_TYPE_PRIV_SW_EXCEPTION;
>+		} else if (kvm_exception_is_soft(nr)) {
> 			vmcs12->vm_exit_instruction_len =
> 				vcpu->arch.event_exit_inst_len;
> 			idt_vectoring |= INTR_TYPE_SOFT_EXCEPTION;
>-		} else
>+		} else {
> 			idt_vectoring |= INTR_TYPE_HARD_EXCEPTION;
>+		}

Can we derive the type in idt_vectoring from the event type?

		idt_vectoring |= vcpu->arch.exception.event_type << 8;

And then set vm_exit_instruction_len only if the event is a software
exception or a privileged software exception.

		if (vcpu->arch.exception.event_type == EVENT_TYPE_PRIV_SWEXC ||
		    vcpu->arch.exception.event_type == EVENT_TYPE_SWEXC)
			vmcs12->vm_exit_instruction_len =
				vcpu->arch.event_exit_inst_len;

This is much more readable than the if/else chain. The same applies to
nested_vmx_inject_exception_vmexit() and vmx_inject_exception() below.

>diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
>index a6c0e8ccdfad..fdc531a61fd3 100644
>--- a/arch/x86/kvm/vmx/vmx.c
>+++ b/arch/x86/kvm/vmx/vmx.c
>@@ -1973,12 +1973,18 @@ void vmx_inject_exception(struct kvm_vcpu *vcpu)
> 
> 	WARN_ON_ONCE(vmx->vt.emulation_required);
> 
>-	if (kvm_exception_is_soft(ex->vector)) {
>+	/* L1 can inject a privileged software exception with any vector. */

If the event type is the only source of the type here, you don't need
to worry about the order of the event type and vector checks, and this
comment can go.

>+	if (ex->event_type == EVENT_TYPE_PRIV_SWEXC) {
>+		vmcs_write32(VM_ENTRY_INSTRUCTION_LEN,
>+			     vmx->vcpu.arch.event_exit_inst_len);
>+		intr_info |= INTR_TYPE_PRIV_SW_EXCEPTION;
>+	} else if (kvm_exception_is_soft(ex->vector)) {

>diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
>index c27813bde407..b58518a777de 100644
>--- a/arch/x86/kvm/x86.c
>+++ b/arch/x86/kvm/x86.c
>@@ -3010,12 +3010,13 @@ static void kvm_vcpu_ioctl_x86_get_vcpu_events(struct kvm_vcpu *vcpu,
> 	 */
>-	if (!kvm_exception_is_soft(ex->vector)) {
>+	if (!kvm_exception_is_soft(ex->vector) &&
>+	    ex->event_type != EVENT_TYPE_PRIV_SWEXC) {

With the event type, this becomes a check for a software exception or
a privileged software exception.

	ex->event_type == EVENT_TYPE_PRIV_SWEXC ||
	ex->event_type == EVENT_TYPE_SWEXC

That check then occurs in a few places, so we can probably add a helper
for it.
