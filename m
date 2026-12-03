Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796330553;
	b=VT5RCA5w9m0NXbYw/Rjm9lb+ddYLQ1iZ8Gkz296mf2ob17tKv8vL0XgZdkPn74ceU45k
	 RL0K79L7WoahC3xbnnn4khyDaaGxJW4guqssX6YOoWBSC1cG/YAXL6fFtC9hV/zahlyf+
	 M+u+1R+xF0EHzCCZYYMD/JHyBgkpY1Y9m6B13b8XG1qV0JJa3qWiGQHnKltn9Us6G5dYt
	 AAUJ2m1fgd2dxZtI0oiUa1wq66S/D3DrSM2kVPZI0Q3p7+cZh9i1L8a8DjBRVpo8Nr5AY
	 IiT9KcJLksOoHstJ/gnK3ZmOMs5wTNGazYbzjgWA2+0EfDXiqPrw0DxoDhlX2zXVzkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330553;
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
	bh=vRtzp9ePvMMvnffJDkKYHE2y8qa1eDGeTYOgwB9sZmE=;
	b=ZmRxOcKM5rBeAaqQPOV0wC723sbjj3Cnm1wcidEZ0Bib7MgXgZk7w19kJQo9D+DDKG2b
	 a94OR/hsROgDlWaVGS9tuwJCEGkswZNbsYv2ncU6eCvrl+sGsM3/mYlFZVQMz3040Ukkm
	 5WnG+USXQWDl0pH7HAG1D05yDKvDFaagEhiEclovSWgFt2FM7fZ88A6Vl0x5tuXVBA3+x
	 RYcjY/++n+J8NRZObDtMVNSx8r+yQGqS2hBSF5kwHS7mOsHOGAoi+LTf2xz8WfXG06Ffl
	 AWiugaqnGgFFHiKMA6prU6fOSQU285Od7vGWSZNeuMGYQbiHuOfrfdT76u/ecVxSThg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDz8rzVW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D486606A32D;
	Thu,  3 Dec 2026 20:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D486606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDz8rzVW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796330553; x=1827866553;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=vRtzp9ePvMMvnffJDkKYHE2y8qa1eDGeTYOgwB9sZmE=;
  b=DDz8rzVWSR+KwZDyM0r6ZiHRnMEB6sssBXOLGaKArY3bPlrrRh+Q9JnS
   Y20/SRDWWWHHCwpAbUarKNKsZQSVWCgmBrOPW7ImBRurdkOuvxOPxMZLT
   aY3JJ5CDvI2o7qrBD4Nt6EtlRG1sY02CqtZIRmYD0MrYpdy4Zas3M4BvH
   uD3g18sRnO4oy86zLCLFvvBVpj/Zg3UOLWenJFyQdPXbdEv37V8np4wRG
   8z8tLlDfGGoum8rdm1eOADFIQS4dHDYZp63ti4GYaxjf84Cccaw7+Ilku
   6nTBgIL+0GbALhg6Dekvd+X5LldA3SsIHZ0NzBVqFibK4AbaidJDI7Hpz
   A==;
X-CSE-ConnectionGUID: 41w0TfleQSC/gS8mweMoeA==
X-CSE-MsgGUID: I/sXDU6dSoa7YlfYeCDaYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5277380"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5277380"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:42:30 -0800
X-CSE-ConnectionGUID: KpwcDeTxRGibJj6K4DzXjA==
X-CSE-MsgGUID: FGuRsyABTmayHRCsl96mDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14100456"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:42:29 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:42:28 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:42:28 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:42:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OT3V/TyPOnjaBbNV4Gz4DcPEgfn3IzobtflKfU+Ws6OfoSFcK9p1McyP+h0npX5JFrsKWyDeh2aVVR3hFYo1dFYzJB0yfYyYMFCRHcoga4aH4xmzd5MbYeeBC0cddmnnhqOgGoW0DEzACFYwqcyOQNL2E1x76FomJo0tZRWIJQA52efOabRQnwky3/d3X1b793BB4wEJtubLRt1vMRVUOO+ZRTjdyz1srZkVo9LpDxqY67r+os5QUOO+32W0i841CJbQ2GA8W5/Z2xa3SO1YO6iO8UcN6LvDflWBEXdxegxu4WBmuTFnctC7WONJOXvocqbGKfX60HxG5TtqxH8vbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vRtzp9ePvMMvnffJDkKYHE2y8qa1eDGeTYOgwB9sZmE=;
 b=swnRQ/wrbAlz1q2YAYTema8w2eabOuMSrtgsKHKnmN1CPwMT9JhdPktC2Y4pouvz3An+Yk9vo2aNugoTH7u+qOzUh66nivXkI3dMR9njfT7dEnyugIxJA+7XHzqfyxXxDRLR8D0VC2gf8mUS2s/UdMGLVL4FLmxOUGgL7ufm3lGfoaxeGkFb82Qvsz7fK08iIYhYkD2m6uG5F3H6rQ81KdkD5NEZSpZRDNmXhJMHuuixHsPKSeDzwywOMvyFy3M3FxOWCGTCYDj1iJc00JMkYe5znHU8kOzkSPpRiKCPNyFYi6n7kkuBS7WVrK6YTpDI6aWY+brp0jE+HMyAdOqzlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by DS7PR11MB6149.namprd11.prod.outlook.com (2603:10b6:8:9e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 20:42:24 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 20:42:24 +0000
Message-ID: <71d6f1e2-87b7-4ae8-8a04-01d3e1752f0a@intel.com>
Date: Thu, 3 Dec 2026 12:42:21 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] KVM: VMX: Support the secondary VM-exit controls
Content-Language: en-US
To: Chao Gao <chao.gao@intel.com>
CC: <kvm@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Binbin Wu <binbin.wu@linux.intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Zhao Liu <zhao1.liu@intel.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
 <20261203065149.2952509-2-sohil.mehta@intel.com> <axFrN_sqFkLOaCET@intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <axFrN_sqFkLOaCET@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH7P221CA0034.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::11) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|DS7PR11MB6149:EE_
X-MS-Office365-Filtering-Correlation-Id: ef017d68-a8a8-47a0-8ceb-08df517defd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|7416014|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: F4vAMLfoVtpI8HGygy1tpbQhTv58M9dCNDw3bDL+AcHC7mnIXFWoSKcOKHci65s4A46g+FnY8/ZvDv9HBgP3TSiCu9E3pyQ3VWp4SkzLulwoGAkNaBjYQucO5/0NxcEj1twivPEo11VuUkqA5OcXhGePlYHWzb6RCU9eODOEn7Ab3kMd1DlPJfYVjSayGPc4Zd2yynj9VFuFypMHCqEBJmAXX+NDWhMdqmNpPJJALcFPaL3w6uQE4aQ1BDq7e2g6118/nZldyAj1De+1rkKwdlo4JwKX5COitB/ym7lu3r/iMVoVUg4dXRll7uoQrrbJUJHaNTAOjQDdrG1S8QUVj2RTaVr7GK4cqdvL8EL9MAjJeQZ519ScOOsmo279CLn/ZgfvoxivHOldMB7TnJY+K3liA/IuqZ1hC4KPCfL8US6s1n7P3f3oBMj457u8AVM4Q2/bY/FLWkfriN/UAr5dLWEqM0cJeVUTJlP2+LQu7tSttaBbD8fRbDye2CdMJswk4IV6U8JomMApL55hi8ySy9GLk9ZxiaJcE2GfLKeeN6OtsYzi8T0upRwcT7K1O+NmCOboS6rZlbCBgayRwER90eVnfDT+znWMEypbUJj3iMiV3p23Ljh0/P2e4XKPOL0+
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SllYWGJLQXdIVDNMMW50d0VIKytxWDFRbFFsbVlWa2xJeHFLd0Z0TE4rOENB?=
 =?utf-8?B?cmxSeE1ab0ZiNVJSaUMwdXVZaUZDU1JTcDZJbVdqZ2ZlSFYxclR4QlFSMFFH?=
 =?utf-8?B?ZjZpVWVuS1l2MjVGVjBQYndYTFA1a2VSMTUrRWdWdHNJVjlhRW4vczREREM5?=
 =?utf-8?B?V25Cd1ZnbWhUWVc5S0NCemp0TXBPUHpXSGw4RnRxWVNRSXZndXlialEvSzdO?=
 =?utf-8?B?NWF0WGVMOXl5cmVZdU84T1hPREhtbDdvZUw4UEpjQ2tJQlNNRU85ekVDOUZL?=
 =?utf-8?B?dE9HNlhwMmxTTFJkaVk1UEx1bU5pTk1VeFduTzdoa1UvYWQrM1IrdXc1QTg0?=
 =?utf-8?B?WDRiNkFMRHkwZldjeFJhS0tDcjdWZVNEVUdDMlJLRTViTS9KeHBheUt3WFZD?=
 =?utf-8?B?eEpDRTRlelo5NXlYRFV6MTk1RVJmLzJnbTJwWUMzWFk3Tzk2dUk4M0QrWS9w?=
 =?utf-8?B?ZHQ2enA1YnM2cU5SOWp5dUZtNTZXZVZ0SGhXYW9ybjQ4M2xoRVBuK0VKaWNR?=
 =?utf-8?B?Z2JnZTBYczk0RmlGdllSUU9DUXNqRTc5cjFZMnRYYy9sVmN6TmtpalNZWlkv?=
 =?utf-8?B?R0JtajU1aTlTN0lVc3M2UXdIQW5Gc2VNamk4L1g0VzM1VWF0MEdqV0VXZGlZ?=
 =?utf-8?B?dmZEZm5JWGJ3SVBtcmFJdE9xbXFMczdBRkhJclhvSFdJWWtpUG5EY3g2NWps?=
 =?utf-8?B?aWtHY1lPck50STFXQ2hrSVdYejhia0RtbFlVOEo3TkRWQ0NOd25vZ0FOS0NK?=
 =?utf-8?B?cWlwa1RZVkNEYWRoK3lJRy9YSTNIbHN5V0YzdXNyZmhxbTJxWGp5WUt5MnZ5?=
 =?utf-8?B?R1FkbytYU3ZuR0V1Z1RJd0szVkhMNFlaUmZmaG0yWStEd1lsMkZJcG9sT1JL?=
 =?utf-8?B?aHVKT3ZseFU1QzNaWFl4VnUyUmhQMmx5QnAvSkFhS0RJcEN6L0pQS0g3NmVM?=
 =?utf-8?B?aW5FOGJyZlBDRk5QQzVGMFNYSCttdStIcjdVREVOUnZCdUZBeG42MU1MQjE2?=
 =?utf-8?B?RGdsMlNyM3MwbXpkdUZqVWJ3N202QWFTZ3QrNXFIZERFMUlabVhxeFBjY3pt?=
 =?utf-8?B?Q0ZQYjA1TFRRQXV3RzFiaGs2dFBPSTA1MUl6SzBOLzhqZG5XYnYxZnpvWkpl?=
 =?utf-8?B?K1I1WnQrV3VndzljUU5KNUxYeitoampFNWwwNGJ3a25qRkFOdjNPd01GN0Nv?=
 =?utf-8?B?K1FyMzBCWDVQU0Z6NnJLQmpROXVUSWVNSUhhVGpwa1pxVkN2Q0dZY2lhTEhD?=
 =?utf-8?B?Yzc2eWRZK3ZJUEdxQVZkaW03R3pCbkZSc3FiZ1RzQy9OUnVTSmMvYk10bHdi?=
 =?utf-8?B?MlFyTzh0Y3lQOG5GQkZEMzZWZ0Njd21KVW4wQ2x4TGZrUE9MVTUrc01DNEFx?=
 =?utf-8?B?VFhHcWtHSVhMU2cyZFFKS0tyS3Z0US9JRWZWRkdZZVRMdHdZc0xFK05DbXBx?=
 =?utf-8?B?OEk0a08xVkJEWDljejFaZ0YrK211bHlFRUR6SVJUcVUvVC9kdnZjVGlEdWRz?=
 =?utf-8?B?VjdFNXZJSFRucmkzZnZieWREZ1lsbExyT2Rucm82dHJPRVc3WUowbTFpenNH?=
 =?utf-8?B?ek9CVk52Z0xZbTZ3V2psOTlBZjBqNVNwblozTWMxcE53eUJjczhGd3hHT2Rh?=
 =?utf-8?B?UDJjVXdWaXlVMjdLeEpLSU5zZDQvWk5BeDc2bnZiR0tRMVlUa1lCSjlRRDRp?=
 =?utf-8?B?ZnlCeEdxVWkvU1o1UjV0dmZjZm0zV1MwdDMyRGc1d2YxNUYzVUlpdkl1WFFP?=
 =?utf-8?B?NTBUS3pBTFBDbFlyWEpXbis3WXJHL0JUNXJpQWFhTlBTUU5IWjh5em5nMnVi?=
 =?utf-8?B?cUdkUmE0M1krUlFlRnUvdCtrczNBTzRJenkxdkZHN04yeWFkaGYvWHUzZ3dR?=
 =?utf-8?B?VVBzN0wyd2hHSnFmZmtRNG1LSHdEczJxVkRVREZMWFpJeWxVK2hSc2d4Qmpk?=
 =?utf-8?B?aUxqVWlVQjFFWlhXdFVlZ3hqS0xuL1UraEhCYmpLa3dNaXNibmVSQk91b0lQ?=
 =?utf-8?B?NFdzanVjTGZUVEwraTFWM3ROUitjWUJwRm8yYVRMMXBJRjV6NCtFVS9GQW01?=
 =?utf-8?B?VjZwTUZUb3YzVlltQ29yM1VQdUJLZW8zVXN3MkxvMGlSMk5way9ZRkp4ZjdR?=
 =?utf-8?B?Uk5wWFFWZnpQa2NubnhnU00zRXJYSHpjRG1YSldrLzExYWhaTGVJWk9IQys4?=
 =?utf-8?B?ZXg1NTdLUUlZQ21UcS80S21qVnZmczZESGw1OXZXZjVzUzZZaDcwcVgzSmpa?=
 =?utf-8?B?ZnlrL2tpMGc5Lzgzd2xIRS9RSFdMZDhqeVNyejRpS0VVeHBQUGVPNU00MFFG?=
 =?utf-8?B?UWhnZVRWdDV1ZXdlQ3pJSy9ENmMvODJaY0I0N3dicFZEMlpNSkJMQT09?=
X-Exchange-RoutingPolicyChecked: oz5+sQ2im7p8agg60EBPJSe7+/vD4RIVBxC4SxH1/c9O5K4mAvHfSyJn8hCOhMQtfbgrI97rnATW4JzpoPHD2bS0C0n0OxO/5oM3gzo0IHOROKXJqPBB2+1D31tcmp5TEY2zzjQX1MJ1xZ82kmOOeZTV1YLZs+m/mT4sxZnrrX2CvhIA4A/ossuSQbxD8K01sxjp8I86wpoqzYhPBM4JLrQoYzoTFsic1aBXXCx2lyon8SNc7wMCggB7NZZik9FI7XoFniG0kSifv41YW8Rf67RPSSIcEb6J4M4CWQ+ANoxtLsLkboYev3R50kmurf7yhtS4e8BR0NvyZo8PZ1ZKrg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ef017d68-a8a8-47a0-8ceb-08df517defd2
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:42:24.8026
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 01hgDYZ1t+Fl9mFp7KNoxC+TcWXr5xwK4+Mx1yTvyuIvv7dVnML77pN670iBKQg83yKBvBwYesBaLvCoZwaFQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6149
X-OriginatorOrg: intel.com


>> Check the secondary controls through their own entry/exit pair table.
>> Avoid using a shared table because a failed check would clear the
>> activation bit and turn off every secondary control, not just the
>> inconsistent one. The new table stays empty until the first feature adds
>> a pair.
> 
> This only matters with error_on_inconsistent_vmcs_config=0, because
> kvm_intel refuses to load on a failed check by default. Sean's reason
> in [1] is the stronger one:
> 

Good point.


> "two tables provides better separation, which makes it easier
> to follow what's going on, and avoids "polluting" every entry
> with empty fields."
> 

The "polluting" part is hard to decipher without going through the link.
I am thinking of rewording the above paragraph as:

Check the secondary controls through their own entry/exit pair table,
which stays empty until the first feature adds a pair. A shared table
would need both a primary and a secondary exit control in every row,
leaving most rows with an empty field. Two tables keep the rows simple
and easier to follow [1].

> I would use it here instead and add a link to that discussion.
> 
> [1]: https://lore.kernel.org/all/Z739wdGmk4ZuWJ8v@google.com/

