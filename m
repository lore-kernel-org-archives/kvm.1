Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796327321;
	b=ArH0BhytBk6o9IMnxyhRpx+Oy28OxVMBCVXJGLIzIKwUqnK4EV9abevvr489HihZ9W4e
	 ivtGFVKAEz/0CpJtJIfc+nvCM6qHIcE5RJXApa8ZGLuHQ9zskAIkoVGDV7aJu3hu3bHoi
	 VN//kMvkE+8aUE9ZEa80tAo/RaqwDhRrCyvcmbfD8vhZr08gIiJouY0/NpcLRnLQSPZpn
	 qf+j+ngaluUQaywrZWMhnifW0R3D9v3HNltFlPVvyvuAUfOsPHWUhgqvlWrscrY+oMbdk
	 E927zW+SV5izYcCL9sTjej+yf46gKPxXDYEO2zNl18JPpcl/V1cIrFlI8X0308vQtcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327321;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:To:CC:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=7CKAKzrIkvIKq4ZGr8OPsGP4zhYX/eGehiV2WI5McaE=;
	b=vJTtcZse2RH9XxpFL4xVBvkn/+iy02vt6sWvl/4b2sTm0yk4w0e/ZtalKkXt9/giFPq0
	 DyLPAnhvLYJBiNWL3RlP7BcFEjfIyW24GKUYNJ9CTkfxNQxTmpTe+GyquymCswIiJRxum
	 ouDlPKB3BI4lVfVPdOXgyhCREQKryErzauw3UxOkcKeB/9ZNG2xD3qbZCDDebBME0WDMR
	 U3f4dIbOJk+NFT0KpjuOaJ5TZ6orp9yLajR6wi8JqjxJm091eTxs6yKxmVZjfCzZ+JaD5
	 E2843MTCagspSZLxNZrlbbZ17+P2pAxo7Sqf+xQIzO0ZD8k2q9NHYh63E6+bIcgSeYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mioP25bp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455A5606A32C;
	Thu,  3 Dec 2026 19:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455A5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mioP25bp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796327320; x=1827863320;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7CKAKzrIkvIKq4ZGr8OPsGP4zhYX/eGehiV2WI5McaE=;
  b=mioP25bpEyRTHRkgWHdE9j/rMg/Uh9jWEwa31WlXVZXdJb1ciHyqvmP0
   bGV8eOu/Zvw6YidywU/Q5XXHQX7+yXhUQHWOR6IaPUkNf/9LJVUvvaA5M
   OZB+X9cVjeejExGZ3ge71/jp8mVjOJUZ6k0h3PHrr63QnAXIlIXqMh4wf
   579b03CH8kreOtoider+j5Ut0wHBOy1+PcyybZu9Mo3W2mHRI3Sz60KHm
   AZId2XHZajs/rhBRymkFA3i3CfwTWJ3knwHFXgVEQf3G/Vh/0QLCKgSwU
   qOUyaofr7LjHfeBtFmusYJhM5JlsHW8ooUlXMnIhD5vkCVPTYOCir7Jv0
   A==;
X-CSE-ConnectionGUID: noySQwH9QH6elLT7sxTZ3Q==
X-CSE-MsgGUID: DQv0QTPeRg2xcubX8QPcKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5319430"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5319430"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:48:39 -0800
X-CSE-ConnectionGUID: 1a2B66cJRHa17wLX1uGffQ==
X-CSE-MsgGUID: W3G+HZILR/aRWSJu7ClJJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13729923"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:48:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:48:38 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 11:48:38 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.21) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:48:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FfeO/ZsEa946jivXC8phTLpwqt5HQmHN6Wad0/cKX/crErFlJp96VX+pyqgDCsfpSdRT4wg1D8OtHwrvQUE8E7BhqEarjWubMsALcy6cBke5H7GxofJ4zhZn9OmoKPcOC7x1LsVaT92Sbef4L9r+/DfSdVPCBaeFXjStnI3auzebcnl6Z5s2/EzyGT/eSnJSLQhrSuiRIWBPwjvo/qkiPCx3ghxaOetEdrgdPvFn6wU1aIwi4VnnXOIJCRC1yF0sXCVnjd5au2Ae4SwsO0dnDbKq9hg5/snVRXnouezqAP3J/fdA9YzQ6khV5leAfge5OBHWd/Q86E0PgmgmMZ53qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7CKAKzrIkvIKq4ZGr8OPsGP4zhYX/eGehiV2WI5McaE=;
 b=l0cKGCpRju6HFquL3FyHlgvISpDx493t/jLAtiKI/zp4sOmA22thcpDKsJByZgpok64X/zdKaPpMs6X8bw29AoEckWif+3l6qMPzd17KNqjJxFoQ4Crq7uHgmf9oiM6wd31PK/QkmzMjzSELPZQc4GHg/LYsVru8+Cx8bmmWJH4/lhBtLwr6NGtskgHNEKXyTzOnn/FE5YOwJSp8SpwtThSA29JBD+YsPxZ0IEWNILoacdEliwxMunp3iJf/dcuZwpmIRaO3QuMVDd1mF7Vd2mhr/GWIrTUmaM6lg/UGqMA3R6SvO2bJebDpZ1Dsw5imIJeBQbwG3y7PEqi/7UcqbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by IA1PR11MB7320.namprd11.prod.outlook.com (2603:10b6:208:424::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 19:48:29 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 19:48:29 +0000
Message-ID: <e73dc078-7452-4eb9-8fb0-e810ff46e8e7@intel.com>
Date: Thu, 3 Dec 2026 11:48:26 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] KVM: VMX: Treat partial support of an entry/exit
 pair as inconsistent
Content-Language: en-US
To: Binbin Wu <binbin.wu@linux.intel.com>
CC: <kvm@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Zhao Liu <zhao1.liu@intel.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
 <20261203065149.2952509-3-sohil.mehta@intel.com>
 <e0df4d9e-5b6f-4f67-a455-8bfa5b207789@linux.intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <e0df4d9e-5b6f-4f67-a455-8bfa5b207789@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0205.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::30) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|IA1PR11MB7320:EE_
X-MS-Office365-Filtering-Correlation-Id: 79ea72c1-de71-44c1-d773-08df51766717
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|22082099003|56012099006|261028144727099003|261026140227099003|261022105027099003|10067099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: /vj4uGH2G0qgabOjhE0m9rbTHuDlRuhkegd360P9E2EWeAiRM5trNSLom297xKMPDbr0bl8TR+FAfgmB99827HJV5QHT+v2DPNOlva1pf7lW2vwUjsLJFN8jXHbySvn2TpEpeSi92o+BDjAUKld6eK1Wbdd39Bp/6EdCep60NGZYIgQsUQxOBCmYP8BKrUS2f0aa4BFELgTNE+N95co0UdoCzM2850sU8L5OUD7rrXMwgPnJxyZ3Dz6hQRONSID6dsOlx24m56Ty8KJFQ34QtyrFx3dA7+dVcthmZKs3riSTEleAPJGh0xlgS/txRC9WxyYJIBj58RD7xSel7Rwno00bEZUcQj6bwICK9T/amaomYx0Kr/XMSYQbqxZ76gkDnwplvHkn67FTlwi8b09MG11f6qEN+/HMLMu76CkU23BR6lSLhQ5jAGkTS8RtAh75uS2morzMG1UY86cCCt1bVwdFBs7qeKS6ERLkp79PzNckazegk7B3dQ1wa7FJR3RxTJ5HwZ591/FiwfYEWFfM3vj4getk2WoW+VrOXe4ElsCqAj0EoGzrlKPDieNYqRxJmYZ/yWGCqvXpbKVbeb/nHN7ejqmrCgnajh7t47c054g6ERjub8YzEjZKMBuN84Dfat4Nt5DcN0K22sBli5vLsTSP1PMzdDypjTEqaB+PC9I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(22082099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003)(4143699003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TkQ0VElINDhVMmxtVWJ2Slg1bW5jaDdlcDFjZHFwdmpDSGdtU2lobjlNNEtB?=
 =?utf-8?B?NkptS1RvNUcxcWYxb2dzSEdHMVBmcE10WVJKK1k0Uld6aWJaM3A0UWlUeFBt?=
 =?utf-8?B?L1ZGbkU1aW8xYU5yaGNTcFN2WmQwc3g4YWhDUTVXb2dwdG5qenR4aERIM0JW?=
 =?utf-8?B?VUlRY3lmM3F5UnI3WEt0ZWJZWVBnMHUrb2c3Y1dWVHpTU2FQRWZ5VnNlcWFQ?=
 =?utf-8?B?eEU0eWNwdnFpK1YxcjZ5TXkxaTRVc2ovVzZHSi9sdjk3c0lKWU0veHRkRHNV?=
 =?utf-8?B?NUhFRWladXlRRHh1TWZaa3YxU3Mwbkp3bWVBeVhPNTlubElsdVpFUkhXM3dx?=
 =?utf-8?B?cnFhRUhFcmFiUTdqeUpXYy9JQWRRWW0rZHlaQTM4RmRwS3F5aGFLS1c1ZW5y?=
 =?utf-8?B?cTMyamNxc0VpV0RGUzBPdmtubXFjWW1GT2k4V1NRWGJiU1VCSzRhakZ1VzNl?=
 =?utf-8?B?bWwzYU42UjlTbDJ0NTJnTmg1QTBta05WSVZMR1FnSWNpc2Y5VllHUnovZXBn?=
 =?utf-8?B?SEgxS1hJMkhuemZTS1c3OG5iUTBOd0s2TmovRlNLKy9NaG8zV2hKaGU1Sm5Y?=
 =?utf-8?B?MTdPdVE2M3JVR3B6cU0raHNIWmdrYjVvdXJCd2xCbGlBQzVKVkJmYWdtR0Z1?=
 =?utf-8?B?RlJnRFNydURSQ09oMU1mVHV2elorR3N2VUpYN2ZpRm5DSVBUM0FDSlprZzlS?=
 =?utf-8?B?QTdxNmpuUXBmYUZDMTVQd1Ywb2dCZzhLQ2FLSzNsMzhUMVJmbVFkS2xzYUh6?=
 =?utf-8?B?dGZsTmE0NWhXbzJ1R1prSWVocmZCT3F1YU13d3pOdzVXclZYNFhDMUt3V2dr?=
 =?utf-8?B?MG9CRmVlYzBnWVFOOFhWclJLN1RnQUw1eG1qaUhmUFdScnc4T3pZb2krTFZK?=
 =?utf-8?B?c2JWV2hHRDAyYi95TlN2YmZ0Z084U3VqSVdjN1VRM1Ayb3Z2UTZVR25IQU5v?=
 =?utf-8?B?ZWMzaEMwMWFFOGF6ZEVIRERWdXp5dWp4VWNhMlRlMkhxN0llN0NNeGRFT1Nw?=
 =?utf-8?B?V3RGNFphK1J2NjQ2ejR2MGJ1R0Y2VHdBL1RKdDNIbzU5bWJJRjZYQXhwT3ND?=
 =?utf-8?B?dys3V0tFM3V2ckNISGFpNUwvOHN3YWw5MGxYSzg4OVVLSURKMDdxZ0NXa2hF?=
 =?utf-8?B?cXZpMGViYWFPNEg4dWlWeFZXTU9qVE9NNXV5RENPemJmRGJjWGxhalJTSTE3?=
 =?utf-8?B?L2FOeFBuM0tsM05pektaMGZhNzJpRTBJalZjai81eDVlRWI0aHZuQmZVd01C?=
 =?utf-8?B?dXFVNHQwZDMzaGw4cjB3TWV5Z0Y2Vmd2RjV1RklxTnRZSWhLUW41R21wdTlW?=
 =?utf-8?B?L3lCK1M5UURpSzN2S0M4L0FzTXpSeEkyaWhyMXE1MVZld2EvWW5lYVFGTnVE?=
 =?utf-8?B?RmlGZkhjNjFMTlFoR3NJN2tTSDdGSjVVWG9mK0p6a0ZtTXVrRm9Sak9oWFVL?=
 =?utf-8?B?ZjRLRHJsb2tjdHR6VGx5TC8rUW9Lb0lOUUNQbGRmQUVsbldOVU4vT3hTRGIw?=
 =?utf-8?B?SXl3UkNzOVdlNnZDMUtUN0dYVUZqeHQ4ZEJNbFdKZTNFZ2RuWWtrMWxJcGJa?=
 =?utf-8?B?ZXVYSitxWXR1Kzl2ZEorZjg1SllCakNmYjIxZ3RwVnNaOTVVM2VRKzhnV0hK?=
 =?utf-8?B?WDE3djFhVFNhK2JWMTFVMjNlTXRSeHBGMmFURTZoNzd6b3lGdTBNdkhKYlNH?=
 =?utf-8?B?RGNnc3d6emhoZmRHWC9ZbFVvWkZxOUEwcnpzaDVOSFJza1gyQWw3S1YvK0RK?=
 =?utf-8?B?cjVCRFFkRURjU0E1QUJQNmhyaXFDdUtnK0ViWkR3UmJLQWdkQi9GNHlsK2Yx?=
 =?utf-8?B?Qmh3WENPK0F5UElBd1Q0ZGc0Nm5LTTBEVDNVVmlTVGx1ZFdjT3VPdkEzanNm?=
 =?utf-8?B?cnFtYjZzTy8rWkNMZVZoeWZkRCs1ZEJnMEE0MkUxdzFZVWtUNCtNZGJpbFZy?=
 =?utf-8?B?QnZreDdMaGdOUUcxMkNTSDJGSngrM01ZMEVwMG1LbXBqYk03YjZ2U2M5a05o?=
 =?utf-8?B?N2MwWjJxc3YwMkVRMFdiZEpJQlFVaXExWUJqcG9wcUc3aDJ4dVlOQ3g1YU1l?=
 =?utf-8?B?K3FvREJVMEMxOG9zZEgrZHpsRVdwWUNJZTVRcnNORTMwakxwb2hRSmd5SHdI?=
 =?utf-8?B?cFZVb1p4WjN2REFLQVpERk9DNTNZRXZBUGt5a0FnaEpudzZna0tZR3RFV2Qy?=
 =?utf-8?B?Mjc0UmM1eENwekdzYXhUNEZ0b0xSOG1OWDJrcjFwcnFleWZzMkVoQk5wZCtn?=
 =?utf-8?B?YS9kYnk5U2E1WmFONkxnTU5sV0hqdVdTbU9lRlVDRHZYWldBQk40SWZMSjd2?=
 =?utf-8?B?WGk2YnRtZGVsdlpYd0NQYjRaZXJHa2ozQ2hkempnK1BWRW5MZzJMUT09?=
X-Exchange-RoutingPolicyChecked: AXPaGPjk16rgFzh+9o8fwBt59kBYr/L6swfXJJfTpY63jEhiXuNjL888lEpO9XMMALAqnJkQzOrrdpAhLk3M883MMvpk9hHdJII205Y2S/X3mqwKMBjJ6uEbpPK0guw5X4V4mh03w1cyb5y+9ZMphPu6UtnBzjnhCKNApUpe6Gmy+0IIFLjY/vVD+YXA+3HHZkWo1xsDppYMWWAUYTQmWBGYmNGs0DRE7q+of0PnaV5hU+KCsfRB5cpyT+SJ68nr+jKWjNQND3XhKm023eG53xS15c5mNYiEDAwpfL4Fja+mbU3W6oBWEiVFHFTUqF9WKbQKdp2OL6HDkZ12t+7itA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 79ea72c1-de71-44c1-d773-08df51766717
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:48:28.9732
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s8fiJ929EkTq8hPv9xzOMpo2s9ZAcl0BSyGRg8KvFla4AOxK8g4YxRA0PrHwcslQqpeMEfiFEAHaJVjjuRtbRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7320
X-OriginatorOrg: intel.com

On 12/3/2026 6:22 AM, Binbin Wu wrote:
> I feel this sentence is a bit loose.
> If there is a new version,  how about:
> In the future, FRED will use both exit controls: VM-entry loads the guest
> FRED state, and VM-exit saves the guest state and loads the host state.
> 

You are right. To avoid giving the impression that this patch is unique
to FRED, I did not include the details. Though a couple of extra words
won't hurt. Will include them in the next version.


> Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>

Thanks!
