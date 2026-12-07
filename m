Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605349;
	b=GLV5i2KK9CMJFDRqX4b1qJ+iEViZPHVtt3EsUMA3hiO8xlJfLEvqX6T8cgBM+6QpS6fE
	 iWOxzLUbWVuKWBRBRSdyeB1JhOZNx6JGc5h2SbYH8KLAKuSilVTSMsIm44gd/YrpKGkqY
	 W6uHJhmtbc2SR3oh6OhoIyHKF5Ex06LbtS7RX0n8AzqZzUZRcA5XAFfhuBLGZEuY9vWkm
	 Z0ONAtkTAYi4PPRVWuXDPUPR8/JeEP8AQMlglGyT8vbuHyLaDIsAKi6gx6Dh05cwVklrU
	 1IWELNqLB32Vkpg2cLrg7PwD5DE22agpbkJUy5219VO+E1rVFjaHfibzFJCtB+rF/bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:To:CC:References:From:In-Reply-To:Content-Type:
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
	bh=6liDdVYdZTJQzdr9RoG2YT6J/A9L3uM1nGEi9OVI3pk=;
	b=gB+pG85knNg1kW8h8gUmsn4Xs7nVv9dbdot9erCLRZ81u9jMKLfAxzOfckBZhxv1owXQ
	 aIdVp+uSTwhrBfeQaU6mJZUfTIOXAJQKJ2bE82EUOnDoIgGCnDxBfIBawpw0TuJgEuaYl
	 pJexr9VHnJPVJ2pSrS+7s1stzpil3qS3bAF0VyrFgBVqoP8D0jRoofapEuvF7JRKrsrH8
	 9k6FGqS7ip1psMOtO5IcPV6+6oSBcagQol+1zVHwCtwCkoLHxPJph1GpI/gzgg/YtLDpL
	 wHNCwN8AXWmP14i8aUYTyib0BoV+dbaR5+ucvejxHMGYs0Y+6HcvjmbRLHPLueft14A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="IbbrS/x6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D233F606A31F;
	Mon,  7 Dec 2026 01:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D233F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IbbrS/x6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605349; x=1828141349;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6liDdVYdZTJQzdr9RoG2YT6J/A9L3uM1nGEi9OVI3pk=;
  b=IbbrS/x6ZGzPYtw/F95tcP+i7eRC32wxAkPLpOxT11aXtR1ZJ2VIqeg0
   fzX9LxXP6fZbgBykxNF+1KaiWt/pVzgDH1AaKfsf+czAaSThIBs0Pv+CW
   zS6CkoFWl5075+5MaxSXt7/Pd0G3EX+5qx+o5gdg72zbu2CUTktgBvCEH
   QRnVBEhm+WsviHhmXKzqqXYAzSHHCW0uYbpKNSqcCEM3tBMIcQf1NvnLI
   9rB3Fr8W80IaDwmG/LzvS/KWLhZXMkVs2YCUrFNIB0KpuL4RmgYYREj0p
   RpNxPR8AtXc8rcn3aEIkH4ZQox8lraeVz0etw4kqPSyJBSFSYomBxx/gH
   g==;
X-CSE-ConnectionGUID: PFp+jq96Q+aZBUwNua+Exw==
X-CSE-MsgGUID: 6RUhW6lpRmGSW8vx28jC9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5550956"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5550956"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:01:41 -0800
X-CSE-ConnectionGUID: L4JGA+1hQ02aggNKY7rwpQ==
X-CSE-MsgGUID: dSe358KLQi2CTvhe4FDjjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14679476"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:01:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 17:01:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 17:01:39 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.43) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 17:01:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V1YsabtBUsemHxMXyFULJZjY+fGJddDNdB6krxJe2BNmXKNzEFFStkbcqGhtrBPpF/+rkYTPaE8q/5PO2j2Rhl4XnNhsrz4m52DQQfIPXO6c0D0Wj4ytSfg0BbEyNNNs9GzSx/5JFhXIkf0ron3VMCtXlY15Xunwf0SW4JtuBTa7B2mviVC2Zc+sG7pNYLGWSj1TgPXIwZxPnRDXwxmWynvro9ceLd786ZxlW3i9J4oc+hU9Ycccl3KMAWlh03yJlw8cFUCgQ68XYRer2J30H/scKysT/v0ogmpKdARrPO7IhAxKCdBlcgeXRTROf3HZpS68be6pUfV49mCPhPJvQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6liDdVYdZTJQzdr9RoG2YT6J/A9L3uM1nGEi9OVI3pk=;
 b=RAUdgIjx9zHGKEUUwg3+eEmolN46/8bEjgld2y4tpJjtIhkTzXpk5F98+h9PcsTGl5Ks6vCTdGTwioO6EA+ChEOwjqUsS/JIFR9sVJhWrnd6ftY5lAowfH+N7jVLkxKPZ9bDSbx9o3oE0mdsUbdIQXzMWe7DgTaf+0eGjIM/9swGlx6laF43zzAiXcVDy9ZbYDm4gDG7hXMl1Ts5pw8bI2kXx1B5c7UtEvMfolzzHrJoLzJVp6i0z+SobRwCL4oj2hkKBv3MHottclk+9pJlG1LkdpHeH6LZ39gVl1PuD8bYCUreXf1eAilcmQOsO7dDD3KOCTV2GpF68f/pcjmy5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by PH0PR11MB7168.namprd11.prod.outlook.com (2603:10b6:510:1e9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:01:36 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:01:36 +0000
Message-ID: <504bca40-7e8e-4ac5-a8ee-f49f3d0d58f3@intel.com>
Date: Sun, 6 Dec 2026 17:01:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] KVM: nVMX: Don't drop an L1-injected INT1 whose
 delivery is interrupted
Content-Language: en-US
To: Chao Gao <chao.gao@intel.com>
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
References: <20261202080224.4165883-1-sohil.mehta@intel.com>
 <20261202080224.4165883-3-sohil.mehta@intel.com> <axKKpPK-3suA4ZIu@intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <axKKpPK-3suA4ZIu@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0187.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::12) To CY8PR11MB7846.namprd11.prod.outlook.com
 (2603:10b6:930:79::14)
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|PH0PR11MB7168:EE_
X-MS-Office365-Filtering-Correlation-Id: 8979b958-f4d7-42a1-c71e-08df53fda446
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: k0pSBBi5Vj+j6cj30UY01vO+FFkjDSnDOZGNTYpA71TJHlP9PNHElUOP1WzwouefNSyXfZ1mNrYXLm/N/ANcEK7QGUWHj9R0V6/RvVnwwNDl/TXjnbLuSjPluDXjWaFQ3QQ0k85v1Qot56qNri7/ufEGAf+o4zjVPjzmH86U0sblH96XV0sNlrZGcYEDh8tEYTgI7PRbqxIkG993cDYnPdzSZ2BXPALs0c9svseLdLrGn20a+S5QpY+JzOPQmfrWYloyeNlXKMGlO4YWH0IMUziZWB1j2gt9UXhjQikJF+DTPB0v6or/QyneaXkPAF9APIvvmqbbkcEEzobPuUA3ZBu6S0u37QAGAazTKzsF2P+VhgmXYE7yGZVpj0wh5MOIFSjMMXZrmMSG991yZcQO8uvkwLgnBqx80LwJUCEX5gdjZckEgRoNWz5LWw2d+gFzFp2xjVYKrorC4XRpNMX8wrqBA8Ilyr4+Eel3NcLAdU/LwVaKlxYDf+JAdQzQhoJHCxc7lj3cpEmdEboMdM383dFOoI+OWWThbkOu84x6j9GzSmJ4+sL5ek0bK9A2SLwUKAI7V0M+8UMaq3as/QfqRUZ7sA05ayNRzfCmBwBSsdinVx1P6gKUisd7jdNWwPIXNLZ7rYt5xZkSyj0v3e/VwG95E3/LEzsZzAcHYD/kzSo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZE1CRnNOUzdLWG5QcDRTaThDeWxKOEtrV0tLV1BKeUNrL0gveUsyQmdyanl1?=
 =?utf-8?B?UzM0Q3N5MVhZd1RFQk85K3FPcTdqNXM2Y29wb0QzSi94TlpuOTV0NDQwZGx6?=
 =?utf-8?B?djUvN01qK3NiZXY3SWlSUWtxdWNWakNXeXRpSkp1R0o4NTAxMWRGVnQ3dCs0?=
 =?utf-8?B?VW50SXFmaGM4Vkg4TU1oMmNGSkxYM1l3TG9MV0gzc0VubkxPbFBLcGNiWEpp?=
 =?utf-8?B?N0tacjl5cTU1SEhwNnBtK1E2eFd6SmNXaWdpeUVoWXJhOWNUbktzc3VZbzg0?=
 =?utf-8?B?R1BBS3A0WXdEQ3I3cEFkNEdsQlpMQklSV2NaK3ZPMlRoZEhxWklvWWhhRi9q?=
 =?utf-8?B?OS9qdWNKS2hoN0hIbDQwUWJ2dU1lM2ZqYzFGYW03cmhuY3NOQlRJRjlDU1ll?=
 =?utf-8?B?UDZOUUhGL0N0QnFzV0VSQUFkdkFmY2NFaTgyU3ZmdnE0cTEzUkcwUVVXR1Q1?=
 =?utf-8?B?SzVQWi9hVVFTMy8rV2NuMGgwQjFFVlNacjE3OFZRZmpCSGowU0lQSHpTd2VB?=
 =?utf-8?B?eW1NRDVDZFdILzFUMnJncGVKWGZDTHl6ZzNvSU1PM0NQUEJ5N2xwUWVjakdv?=
 =?utf-8?B?ZkJBdG5VTHVaVWU3aURpU2dQSTY3ckVidGVmNmhHWDk1cEpWdVVUaUxPd3Q2?=
 =?utf-8?B?Wk8yOTdyTzdsUWhVc2xyZExPLy9UK0E1RlJTeW0yZndJU3JMeVo4SXNEd254?=
 =?utf-8?B?SEZnNmN6Vk9CSXJRUHJZbzViT0t3YUtOc0c5dThWT0JkWlRDVU8zTUFvM0tu?=
 =?utf-8?B?NDJmd2tHWEJvc1ZIRU1mL1o0dGN6WitmczByKytaczdjZWJJbjFJb1o3RkNa?=
 =?utf-8?B?SGJjVS84anE4VVBMMjZodmhkSlM2OWtONXZpRGFIaW4ycHliZnNnKzdPYTZp?=
 =?utf-8?B?d3dscXNEMk55Z2U1RHhiRFRDbG14akU5ZFlVdjlpYTNvelFmV0tRdVpZVDhu?=
 =?utf-8?B?dkJZVllEZGcrbE5yUFlaVHV2TzR3aVowWGxlUy9VZjhXdmY4S0ZSa04zSUM5?=
 =?utf-8?B?ZkFNaFVweC9vd2F2K013Wm1sU2pMdHhVZXNuUHgxZm1hRVk5MGRGMEpNK2w2?=
 =?utf-8?B?WnpqaXNUMmVqTndYOTVzVmhwNXNwTmVsR2M4YWxzS0FFS1BwOXVqWlE1N0tv?=
 =?utf-8?B?YXdwdnlYYzg4akdMRkdKRlJoVm5vR3RlSWRYMHhWYTIyOFpWYy9CNEM5RHpj?=
 =?utf-8?B?YjhHUFM5YXVjaGl1MVVOeExKMzhhWGFBVlRXUnRDWHVCaDdzeWQvMXVtRVhq?=
 =?utf-8?B?WmRkdFd0UVJ3TExZaENKZ3pldkRTK0ZVSDVsK2hYQUo4VlJuSkpSazllR29D?=
 =?utf-8?B?NTdCV3RJcnRRYTNkYnU3cVhZSlJVQWxLby9LbzFmMU95OHlxaG5PT1k0OUxD?=
 =?utf-8?B?N2RWL3dvaWZhSDc3bDlQZ3lFUHRXS2NKeVlWNkpXanp0SWN2ZWU0a2hTVG9o?=
 =?utf-8?B?dlIxZ3JYd1EvVmNPeDdmdlU1eGZJbEdWdUFsdFZ2RmVQdHh2TjNSL0VoNmt0?=
 =?utf-8?B?WjZRMnNiVFN6bnRpcFVXb1c4QkFaQVFYSUtzalA1aTNEOTlSNG9zQWhUMWww?=
 =?utf-8?B?OXpscEdzc09XMkJoMEp2LzhmTlFXMjJRbTlYb3AwUWw4NmE1eUtUUmFmc0xk?=
 =?utf-8?B?M2ZZNWNTUUlIcmhJTnFDbWJBUmpITEpZM0lZWHNmNVduczhveVJwNGc0Si91?=
 =?utf-8?B?OG5SSTljQVJreU9oZVZadXl6NUd2ZU81c05rOXptRlZ6N2V3aFcyNHBjN0x3?=
 =?utf-8?B?VW1LODRpSVNwdTNHMlhacWNrOFJJdmZ1VEJHM2ZRdFhwZHRTRjZaNDJESHlq?=
 =?utf-8?B?M2tOSStlelIrVzBLNTcwZVIvV3QwUDdxOXFOUnhRUEN2WFFJRHpWUmY2OVlM?=
 =?utf-8?B?WmI4Qk9yTTl2SjN2NkNHQitsUHJWL3NSdW9LYzl1Vkd6d0g2dEc2UzZ4TzBM?=
 =?utf-8?B?TGd5OTRsekNOZnVmQVpnU2V2MjBwYUVmUGNLRUtaeHZud1VJa1Yvb2I3eE50?=
 =?utf-8?B?VHJTYk8yTUFsSjRUN2plYmNTWVRjelc4RFBCNUg4Q3BkVWMreDVLZEJzZVpt?=
 =?utf-8?B?ZEhVSURUZ0tQb1d2NENlTU5hOHpveDdEeHJkMGgzYXN0bDc5SGx3QnhVRUtI?=
 =?utf-8?B?ZktrYWFqZWlGWmNKbUY1RE1KMUIxU0dIYkhRWnpSWVpIbkFZVzVkVTZwaWhV?=
 =?utf-8?B?WHhIVldlVEdHNVlibmF6NTFSbStETW9wMmRnZGZyaFJxR2MwSTMvNW5yZkJi?=
 =?utf-8?B?MmluYnRoUktKV3V1UmZRY1lYUS9sZ1BXVTFKQkVrN0lOcHBxNFNlUnVFMEFn?=
 =?utf-8?B?MHBWK1NuZkR3cDZXVy9FaVpiTVdteEhDblNUVW1wM2Zjb0ZJVFpnZz09?=
X-Exchange-RoutingPolicyChecked: ZT7tJ6I9dKsqt8TE53IeacJq7s5MQ3xiIa05ORmHdYgRXqoBAYeshtcR2gFT+0O6xegvpDllelkDMv0C6IqojBHrzayfZ3zf9cnyPymNb7g/wXLEjmG4K1JUJsOF5P8bPwIv7mpiLVatDHQMntDmr1IHXdUmjpycwD1zKe9Jyfa+tLbb+RtJJzdhafhySvV7o9Uurnj4hwezypqcBLnsJ/9XmOy70/V+cfqKps6rHBLXKG/DzxMU7bHZnxrTYvWgOaAuUTv1BT53dk/YokhQLJm/2B/5iCoeHeh/rOHZu3U0ePTZQRs9XzXYj/FAZse+NKtFMhdzrg7PeYXhKcxutw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8979b958-f4d7-42a1-c71e-08df53fda446
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:01:35.9362
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OuTh39DTY949onNdpkvd38rrN6kllyyxEAobITeNJFQX+9arq2bqwopxDdxKw2vHr0Dds7gsTAuvKHR3EyAlqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7168
X-OriginatorOrg: intel.com

On 12/4/2026 1:40 AM, Chao Gao wrote:
> On Wed, Dec 02, 2026 at 04:02:22PM +0800, Sohil Mehta wrote:
>> diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
>> index 1a98f28651f7..6cb07873998d 100644
>> --- a/arch/x86/kvm/vmx/nested.c
>> +++ b/arch/x86/kvm/vmx/nested.c
>> @@ -3970,12 +3970,17 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
>> 		nr = vcpu->arch.exception.vector;
>> 		idt_vectoring = nr | VECTORING_INFO_VALID_MASK;
>>
>> -		if (kvm_exception_is_soft(nr)) {
>> +		if (vcpu->arch.exception.event_type == EVENT_TYPE_PRIV_SWEXC) {
>> +			vmcs12->vm_exit_instruction_len =
>> +				vcpu->arch.event_exit_inst_len;
>> +			idt_vectoring |= INTR_TYPE_PRIV_SW_EXCEPTION;
>> +		} else if (kvm_exception_is_soft(nr)) {
>> 			vmcs12->vm_exit_instruction_len =
>> 				vcpu->arch.event_exit_inst_len;
>> 			idt_vectoring |= INTR_TYPE_SOFT_EXCEPTION;
>> -		} else
>> +		} else {
>> 			idt_vectoring |= INTR_TYPE_HARD_EXCEPTION;
>> +		}
> 
> Can we derive the type in idt_vectoring from the event type?
> 
> 		idt_vectoring |= vcpu->arch.exception.event_type << 8;
> 
> And then set vm_exit_instruction_len only if the event is a software
> exception or a privileged software exception.
> 
> 		if (vcpu->arch.exception.event_type == EVENT_TYPE_PRIV_SWEXC ||
> 		    vcpu->arch.exception.event_type == EVENT_TYPE_SWEXC)
> 			vmcs12->vm_exit_instruction_len =
> 				vcpu->arch.event_exit_inst_len;
> 

Good point. It makes reading this much simpler. I tried prototyping it
locally and it looks okay.

> This is much more readable than the if/else chain. The same applies to
> nested_vmx_inject_exception_vmexit() and vmx_inject_exception() below.
> 

...

>> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
>> index c27813bde407..b58518a777de 100644
>> --- a/arch/x86/kvm/x86.c
>> +++ b/arch/x86/kvm/x86.c
>> @@ -3010,12 +3010,13 @@ static void kvm_vcpu_ioctl_x86_get_vcpu_events(struct kvm_vcpu *vcpu,
>> 	 */
>> -	if (!kvm_exception_is_soft(ex->vector)) {
>> +	if (!kvm_exception_is_soft(ex->vector) &&
>> +	    ex->event_type != EVENT_TYPE_PRIV_SWEXC) {
> 
> With the event type, this becomes a check for a software exception or
> a privileged software exception.
> 
> 	ex->event_type == EVENT_TYPE_PRIV_SWEXC ||
> 	ex->event_type == EVENT_TYPE_SWEXC
> 
> That check then occurs in a few places, so we can probably add a helper
> for it.

I think this could work in most cases. Though there maybe some corner
cases. Based on some AI-assisted research, I found that a #BP is
delivered as a hardware exception for an SGX enclave => SDM (43.4.1
Behavior of INT1 and INT3 Inside an Enclave)

As KVM_SET_VCPU_EVENTS has no type field, it derives the type from the
vector. If GET reported the hardware-type #BP above, the restore would
turn it into a software exception without an instruction length.

Should we make sure the type and the vector both say "hardware exception"?

Maybe:

	ex->event_type == EVENT_TYPE_HWEXC &&
	!kvm_exception_is_soft(ex->vector)

The same check can probably be used for early payload delivery issue for
the sashiko thread.

Taking a step back, I think there are a couple of uAPI opens that need
some thought (on my part) and discussion. We have event data that the
FRED series chose to expose, but our inclination here is to not add
event type to the uAPI. This feels a little asymmetric.

I am wondering whether we should derive the event data there from the
payload as well and avoid exposing both event data and event type in the
future.
