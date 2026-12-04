Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796362965;
	b=gd2ZRD5RY1FXh/FP/wlixdWEDY/9CRbJG/mJ2jfBmYR4FllAoig6q/TG3NrFaTsT6Vvl
	 ZzL9nP8v8dPRenbJ0nFq6KyKkpGRhzzToK7iBSwzJlRvj8WRI9Qxmq+kdSNICwtC4Ke0d
	 utiXuThYU9YTIPkYC7hGgHg1HyjFJvoO5lqVrP56cm8raW9pRdx5yklDMbMYI+6jJ2gbD
	 haxINSImBsOMo/wvCeSlVsfZz4JhdIQbDfRtQKUzSxnKD3QnyDMgKMfPbG19YuPQfOhND
	 yGOGi4TVKRsB6aYzjLAhnhKAAHNWVArxPpeYqQNGZH4oDL/D/ZhjQIJfpWmJOuQPJow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362965;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:From:To:CC:References:In-Reply-To:Content-Type:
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
	bh=zgi/AfyTYRvgickhIzKC/UdVIIzcljMOCPxtZDK8qgQ=;
	b=2RIV5KIZAgmDNkc1ob6DmvHeecXjsQ7j5HKvAzX4RtSw3HQet2l3jLbbIcUeGCjz4Tg0
	 BPuEUBb2a8vlQBuStDjLIzW95qu4EyoQl5mO8yIGOFCQfIj1CpIxSrZIwfkou8vA/FAK7
	 FPcDuWgWREb5JJjzalUjtMDecPeck4CdfnsodDHqsUxdO6Lc7fmA8Xjhk9SbWX4ZlGe8m
	 zdg6nhODUgrQSw9xozpoAJbD1JmDHYrUgEo60Syvh0Vcd+kcZeEK5eQAEIFxJUWdJ+pgv
	 kmo762gIFp9YaOL/i/9JqTrbkPWR3tIHjcEV6Odyri5s1I4rEv3JZ+nzkp9ug0zOumg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XrMMfTux;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE909606A32D;
	Fri,  4 Dec 2026 05:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE909606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XrMMfTux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362965; x=1827898965;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=zgi/AfyTYRvgickhIzKC/UdVIIzcljMOCPxtZDK8qgQ=;
  b=XrMMfTuxzGjPL2wHsIHVfyOafQ/96sIWYVFGUjfbhMw7IyEoTXrUw97+
   +f2SFYUwOOdyEDxi8lv70AcUpQbFzN6+vMOtGLuShMS03SKayj2j+f9lV
   JjN7puzArWtJ8tmnKVGdEsyApbt4Du8PgnLGX3EfcqCKj2NIpE6rRneqQ
   EaCdYQOHM2pPed6FQwORAgGy9uCtljQOellRLHp+epJ4X/+SAQGjAhByd
   FfE4MeoNWXlTV3dBwVG+gUTWo2HbVrCDV4QMlUAMs7k9wNvt2/gkIfZqR
   aeOxe1xAMTF3TUYOxYwk/k62YpzVni+tDGaiBUpRabWz6Uib6Lbzu8Lp/
   w==;
X-CSE-ConnectionGUID: xgQ5HLl1TgKgX0sytHQVUg==
X-CSE-MsgGUID: IHwCVhKaRMq+dUr4ucZ8nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5252965"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5252965"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:42:45 -0800
X-CSE-ConnectionGUID: gEP46SjXSP+zUbOniQRPAA==
X-CSE-MsgGUID: D7kMniqQQvysYO1WRuwq3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13856439"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:42:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:42:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 21:42:43 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.47)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:42:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XPXz+QiH63Xvb4iV/Y6r5qnBqb+Ix3L1ZW311p7cee3CKcJMyldAuyrShU159VAkOL0E5U0z7H8g9YhB8lgJhRwxQyfrzkt+9QK/O0RoJax5spu9iDGJoGiXtbIDi9SbKclNH2I2+diQdNeDidmraN2VqHX4hGKT1f2733hNSErdOiVM+WI0rJG2YiKadGgb7aN2bSnz3AfJiEpyCMFnpenLGfGu5SVCSYhuBYzI3M0SGqKaqyQZR1HjI4oCh/JbnwVw9xoL012YSmYx4M4ya9o5kXXrJTkQleBy3jwTogmVhBq91ODqCjBGrBg2pwTHjnTT8BL+dGxIUHQKb0ngjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zgi/AfyTYRvgickhIzKC/UdVIIzcljMOCPxtZDK8qgQ=;
 b=kkiRXuhxGAlLuyYpY/GQfkA7Xy6W2yQUeM4tl3UTQgBll0HGYmSKj7DSSlTO3A0h9VlrYyURo9sX4pz/F93JA5sJFKRrhVemBhVtx1FyYsm9BSkiWoeSD3opBGHnXGef19dm0GWaJxF2PIVv3dDg6sDh0J6HE6MJnHpPPrBcHx8nkOdExJREoTWjR79sztn72bL9hrK9dlGKoBsZwUZ327UhtNYQT8alXLdKV/jaXHvpwQDs7zydlsOUUPpmTsmdMhxStrgr5EvWcmXSQw02WxbT999VGFl74XghrdiOHLWtZ+7S7gwA5Vm3RumzJYw9Oa/t0Q2DwIToozLkr4o7Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by PH3PPF1BAF94C4A.namprd11.prod.outlook.com (2603:10b6:518:1::d0d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 05:42:36 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 05:42:36 +0000
Message-ID: <e3ec0472-3d65-4d3e-9050-2a5aaa4e7267@intel.com>
Date: Thu, 3 Dec 2026 21:42:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [EXTERNAL] [PATCH v10 00/28] KVM: Enable FRED support with KVM
 VMX
Content-Language: en-US
From: Sohil Mehta <sohil.mehta@intel.com>
To: David Woodhouse <dwmw2@infradead.org>, Shivansh Dhiman
	<shivansh.dhiman@amd.com>
CC: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Nikunj A
 Dadhania" <nikunj@amd.com>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Zhao Liu <zhao1.liu@intel.com>, Yosry Ahmed
	<yosry@kernel.org>, David Matlack <dmatlack@google.com>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <kvm@vger.kernel.org>, <x86@kernel.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>
References: <20260911213659.2025974-1-sohil.mehta@intel.com>
 <fcfea4a5e25a9f828de317cc2c0b133eabd91745.camel@infradead.org>
 <a41db4e4-b341-4db3-82a8-df307c2ef8f7@intel.com>
In-Reply-To: <a41db4e4-b341-4db3-82a8-df307c2ef8f7@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH8P222CA0006.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::22) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|PH3PPF1BAF94C4A:EE_
X-MS-Office365-Filtering-Correlation-Id: c41cffb2-c4b0-4ca4-ce27-08df51c96667
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: RGj0D46QIemxmugu8BxX4UgY5i4UUkPsy6kL4SG3aX1HJ85owih/vGB8UdgGI/+Lr8at7AqTl2QILtuwzopYjFCxzPp0E74kgiq94MHFYRlo58fduqL1ObQmbXEP1QzpF7tJuiaHNRU7hTUbSE4ycQpk62ClUY2yiQodLPAvugqaWWyDErPQSKLmwW3vhQe1P2ZKW4j1IMBl0TW4kQnI9nGZhBDqidEtrfJ/CpHWvNMqDSNQW20AZYzpf+fIukTcUulmRVcJTA3BDgzEcWrgldBKdvrFnyZG55pwvOHt1+lI8hN7dQzHQqvViKRWLhYXCs6v4gLcyAEs7tQSQkwWLPCf8j1y8vmsPneuCt2+H9ty+YOweEoqsC+5IA0ecxIHn3e7NF+mE4491m3rEq0+gKtXoCQoIRJOiuKpETfFcEzIoiGNWXideT7zmxWvsyHjlAOlwiz5XQBRBXR3FvK9hQ9HljzycTTJpQR5FtPC69l1yLK6ebCZ1bIJmd5ARZdERqoLoWc0hug03zzhvh2HoI/GcNDuKQHPCjIxFfSOAH+6QAoynwFe9VLzypn0m3FmCjK4uQAaw68sbopL9G9pxltOQsyqlPKOMpNhtRXd3pR/g+YCqDd9s61ml8HnksoY
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2JSV2dXYjNlL2xYUDNVRVRBZUYrRlR1ekRMcmdXb3M5NmdRU1NZdnpXRE1C?=
 =?utf-8?B?TG5sNGtCS0NHNkQxRGd0K0k0T2o2czQ2SlpWc2pUcTVrMUhyMDl6MnZJMzg0?=
 =?utf-8?B?ay9yYjZUWVJBOEpHc0MwaFBzMXZJUm1XSHR3ajBSTDk1a0l5NVpLNGg2U214?=
 =?utf-8?B?UFBhTmN1SHRGK2hiZzllV1JHclNPTjZkR1BDZU1TaVR4TVF3WE4rL1dMZVpz?=
 =?utf-8?B?dHVxOXpkZC9PRC93UitXWnpMZmlvRmVxMHEwcnZmUWxNdUlPNGYxK01xcjNC?=
 =?utf-8?B?LzJXQnI2M1AwZmtaWHBHekdmZk9wMHN1ZC85SXhIOWszNy9IT2Y3c0pUYXBa?=
 =?utf-8?B?VXlLZ0lCcFZ3V21RTzJVREJVUWo0aWYxTFVBUVpSSGRZU3lDSmNESWZWMElB?=
 =?utf-8?B?d2pheVRHOTdGVS9FaTN3SUN4U2tVY2lUdEFZZjZwNjQrWUlQZG55eHpib3lJ?=
 =?utf-8?B?QnlpVmltY2JjVnpwOGkyU1RraSs3V25TYWVnekl0VVhDbXVqM0oyN05CR3Bo?=
 =?utf-8?B?UElBRjYvbldUTkU0d3VoVUduT3dIanBHNElvWWVMSlhwTlBKK2ZhZHVveVUr?=
 =?utf-8?B?U1N3bmpUR0JTN3pGd0dxdUVmbUNrTS84TTNkK01LM1BKS0dveVJVTldmYXM1?=
 =?utf-8?B?a3kvOW9zU1F3d3M1eWNueG5VQU81WG1OdzdJZmhqbjNSMmRzUVdmR2lYWUZX?=
 =?utf-8?B?RjFBYnNCRHl4S24ycGdka0dlYXBpU2lSSEFkcUhSQUtDNVA1WDN0NG1NeGt4?=
 =?utf-8?B?NG5LdVNVa3dQZGdxY0tGcTRIejFDbEl4ZjFBcDJWUjg4dFhOWUZDcTVHUUNu?=
 =?utf-8?B?WTNhS2MrbWJ6RkNjNGd6QWlaMjBnZUNnakVhcDd2ZjdRU25PMnFqTlIvUnNC?=
 =?utf-8?B?Tng0L242WTFjQWtpekdCbWJIMlpjd3UzVktsUnJxYk4rR1BlVWgyVk1URy9Z?=
 =?utf-8?B?RVBxb3RWYkRZb0QycWZPSW5mR0tXMmZ6UEhSOUlKbVo4cVA3WUl2YkZybC9s?=
 =?utf-8?B?djV5bkQweEpsT3ZwZGZzeW9OUjRYKzNEM3lTVVRyT0J6L1ErK2R4M1hVbXlC?=
 =?utf-8?B?RDNvWFFSVG1zUXBFaFRXc1NiSnViQlQ2QXRCcDBlZkExTzltdzJhcmxpbEs5?=
 =?utf-8?B?aGFzY0wvZDZaQnF3NUw0Z1BnelV2VG9IRFptTTV5enhrNUJWOGw5Y1dsZ0RO?=
 =?utf-8?B?L1VwKy9SUHdkRk5UMVl6Z1FiblBQaEVDZ0xuYmpZd1ZxTTRpQTdLQmpRVDRY?=
 =?utf-8?B?bUZMenpvdGFoQnVRaDhPZ0h5L0hnSzRBRnptU3pJOWlnUlg3WTBOdDR5enBL?=
 =?utf-8?B?aytQZHJJMnBuOXBvUk9udnNwWmhYNzMvMWRqeGlRV1JSUlF2Rm9FRnY3YjFV?=
 =?utf-8?B?SUh5OFF2Y0Nhd0lvdTVDN3QyNWRwaEpkamZXWGhXOUc3OXJxT003b21Hd2xw?=
 =?utf-8?B?WFIrVUgrWTZiM1NxT3IxRXlrRTVwOEJvWEJUbEZJaktMZGFEZjRYeERqdnA3?=
 =?utf-8?B?OFNWWktEU3lhdnE2SW1OV3YyakdzUk1obC80TmJSOG1GMGFURWtwbW43OVFB?=
 =?utf-8?B?YlprNTRLdmgwYWxkRkdUOEg3dVZwbGVpckliTkI3WUhwY1FBM3JTZHh3a3pj?=
 =?utf-8?B?SzJhRnBtVUdVTGIybEQ5OFRvNHJ0bkVXU3VxZysrQmlmaC80RC9iWXBpOGJC?=
 =?utf-8?B?WWcybTgzb3YyK0tFc24zSk5YTDBSYnNkbXVPd1RrUURkMGlhV0xvMHVVNlNB?=
 =?utf-8?B?eVNnOUtYMlhFZnVldVhOSlA1aUYzbmhZdUJLUkRjWkMxdG5FTGN5Q1FlS3hv?=
 =?utf-8?B?YnVzMFNqUUxtUW1DS0F0c3VCV1NxdGlvNUNTYVlYUVJMK3BhRE9iSUp2aHll?=
 =?utf-8?B?OE9IRmlodkFxWXYyNjYzYWpNbUhBc3NQNWMrbnE2UERvYVozS3pidm9zREdQ?=
 =?utf-8?B?TzYzNjZFYlVaOGFmdk1Fc09yR2hMalZaZnJrbTJ0MEltUzVpbDVBSjkxN0My?=
 =?utf-8?B?K0p0cTFQWmNLdnBiR1k4STdZdjUvVFVPdG05MThwYmlqU0w2VEFLaHdZdnNN?=
 =?utf-8?B?Y1Z6eTFrY2NNQjFmNGxpdUYrd0xmQ1JrUlVaZll0ckNVb1JOSitVUmg3VnFR?=
 =?utf-8?B?c3EvQmhzR21uWjFLYjBNRUFQUW1Qc3pQalNTaGpWTlZxS3RLZ0UvY0psUXdn?=
 =?utf-8?B?L0tuSHRkRlB6WHRtSEZVWW1KditXbXZMMjNJZ1EycklveTU1enNGeE5wYSta?=
 =?utf-8?B?SzRHWVEzMlBhZmR1TUh3Uk1qeXhPeFBXaU9aNTU1YlZReVdjOWlMUEpwTWpP?=
 =?utf-8?B?Q0pRNGE0d0hwdkR4VzlSTFBtcEltRzByZ3E1SjgraDIzUEhjclBFUT09?=
X-Exchange-RoutingPolicyChecked: Hy/jRD918DFZKr1fntXua3lpkqvBJTcz/3/vN2J6scYNMFOszSLxyrrBY9KE4hIH1w6z1BP5husKSWLGVqn18UcHlMS2sHSa5kobr8ntgocQXDJHqqxiKZQv38HKtVpoA5tJl8GYSj9OerxhvyrujfsvytTNFk8xvtMmObQSCFSmVL4xnlVh9qNFJ8R0UBNlqRJ5ifcCGTIUt6RZbXvf3/dUAXlMJ3sg+ifDcawZekBqqqc9okWEMtxjbXfKUXRVoiReMcDTKcRrHsJWNWJex9CCGkPLv27Gr/9e3RGh4HZqFg1SFKyqgzq19immZE++4AY83MwahiyuFyNLe1ZaWg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c41cffb2-c4b0-4ca4-ce27-08df51c96667
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 05:42:35.9786
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TvRtiNj341Z+hdPyrAIIRuL3go8X/TL7CpuVn7MbgnIICLiONa0/tyYHpFQ8qNxROfT0pSUNIyDdK+gV7oC7cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF1BAF94C4A
X-OriginatorOrg: intel.com

On 11/30/2026 10:16 PM, Sohil Mehta wrote:
> Hi David,
> 
>>> Opens
>>> -----
>>> INT1 event type: David Woodhouse shared a selftest which shows [2] KVM
>>> re-injects an intercepted ICEBP (INT1) #DB as a hardware exception, so a
>>> FRED guest reads event type 3 instead of 5. IIUC, the issue is not FRED
>>> specific but it becomes visible due to FRED. Is that understanding
>>> correct? Also, I am unsure of where the fix should reside or if a
>>> generic fix is already in the works. Any insights here would be helpful.
>>
>> That's my understanding too, yes. It doesn't *matter* what type it's
>> re-injected as, until the guest has FRED support and can actually see
>> the difference.
>>
>> So while the issue is pre-existing, it's only actually a *bug* in KVM
>> once your series lands. So I think you need to plumb the event type
>> through the KVM exception queue as an explicit field.
> 

I posted the patches at
https://lore.kernel.org/lkml/20261202080224.4165883-1-sohil.mehta@intel.com/

David, whenever you get a chance can you please take a look at the
series. Is the event type plumbing through the exception queue in line
with your expectation?

Shivansh, you asked for a generic solution for the INT1 event type issue
in the v3 SVM series [1]. Would the first patch work in that regard?

[1]:
https://lore.kernel.org/all/20260925114017.2208531-1-shivansh.dhiman@amd.com/

> 
> I am working on a couple of patches (and selftests) that track the event
> type of a queued exception and use it to requeue and re-inject as an
> ICEBP. I'll send it out in a day or two. If it looks sane, the FRED
> patches can then build on top of those.

