Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893110;
	b=NbpkNGShnGja50plMSFbE0XlPlGD8NrO3TsDumtfJJMQqIge4FBVH4vFTVbycIyJvKxY
	 TISmGnWayN6mA7zZpwKNV8/jOkzkhfhd8AMrASBRZ7DJsSn0HOOLr5YRcNYC8Ni9/JzOs
	 3p/Swv7D2egYwHKkDXebKqj9B76f9X5dJ98FhnVmpVs5cxBJOZh4UXmonQLFjNZJO7hW2
	 FV/2/6FW5LCsF5PJRZ+xrV5AbGYD3SiiX7jt9R5g+564DRtNfgLnoyYu0p07LbQXO3E8i
	 WlaSGsFzo5rk1H+WET5nNRn6zsFza6GL24lCEIXBYyWwinCZkNlgizu22kJdKNYtCpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893110;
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
	bh=jQLYLYrw4J6gvDy0yf9TgKnSX8oEAFRtyOyAT2XSYlc=;
	b=WNu673eVDjSgppehMN/qDEJ3RGVWHon4sNsJY33437GASnnBgjBITNLaof2LRzXpm8be
	 6jnhfiXNYrVnfFfQ+t7e5wElR+IOWL7kNSXwBndXB++b01nt6JYLO3STbz8cANydPetnG
	 yntZsPtY8T6HBwTwmNM7PQvNcs11wfpu6brHifc4KfKusVlf29VtM25Q1V9IMy5a5nlAP
	 v5cUGAYCmUxqbac0vE/HARGwXL5PgH1ez68TiDxmobKzxRh0dlMcSi8s+UYCApbI1FqxZ
	 4NCIaTVjcutdcmoj55RhpJN55lRnoV1jiVCBlL9R0abJBRYb1Vksjm9dYDoeXEierUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kW5yDtc3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894F4606A31A;
	Thu, 10 Dec 2026 08:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kW5yDtc3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796893110; x=1828429110;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=jQLYLYrw4J6gvDy0yf9TgKnSX8oEAFRtyOyAT2XSYlc=;
  b=kW5yDtc3Rsp1uczJvW6bb8ZzZQtd+XpMmPzs+39nXuPHK2DRL1yB1Orf
   b0RgXHNHOcL5llNdhtuoFFxAiURnESjOjsrx8het8VlVs8ce8cjkO0QIF
   2jGt/TAJSVa1R5L+n8arnTtjvrbiR+irXfBcw51PIhlqhykoG3rzCwbuG
   StiCi7/aPn1fUVqPUbUlpxd7V+iey8LwVuuPg8KHHl4+qfc6J48vLpEl/
   DP8NztUnRtWwrAIX/j1LZyF8FzxxO9r28qwJU685wmolOFFbC8HGAnWnZ
   I+mYr+lgdH7VfdX1L7/uulyn3iIvztheZkNGWSwjW+QjVFW7oid+drDPP
   w==;
X-CSE-ConnectionGUID: qVUQiki0Q4ujv0ZuzobX7w==
X-CSE-MsgGUID: rWhbTaZpSiub8BZhIqhCcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5788667"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5788667"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:58:18 -0800
X-CSE-ConnectionGUID: AvPT05kjRv+Ghwm4d4ghxA==
X-CSE-MsgGUID: 4Jz75bVKT0qxp2xFHsE74w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15559916"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:58:17 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:58:16 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:58:16 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:58:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K+xhffMXPrETodXV8z2iGdrKCeeKTDHavygU4zT0491YG4754IjRMAj6ZFiWmmxG3ODIe8XMNLfxktcEgnSbkpBfYD+CWiqHnS3Y4BAPw7s3ihKttYnJlGfSrslVREGE+ola+XZz1hu1GHeTfj5ldV9DxL1dxMaVXQ1UgN9foEqx+R0vN92cEixHHWuB/SH8daPp9RPYmK3EsIdJIsYFclplJTftFbsZYZ7EUBp2UQ7ZVMHNpYO9CbJ5gIKrABF4+j0bWMuvLqJ9HGE4MpKW/18X5MvoaaDW6cSL8U7rhY//J7dkn7rzg//sYlVD2hedwrHFb616W2yQy9jH5Gj0KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jQLYLYrw4J6gvDy0yf9TgKnSX8oEAFRtyOyAT2XSYlc=;
 b=uVrXrCidCBOt4Jgm6rpBQYtUnsBjYLu+hPfIqBTFVaYeixOi2tp1vJeft8F+XLnt6LCgagqhmG0SJSwD+6hIzYqssZLLxg/1k2e+9unH2sP1haUUohjTbm25Z3GcdVbCCLCPN325LuVwY1pW1kuQbsjxmJ5fWD29pgAzCRyEG+q0/tcHK3DV6aBmwdbT0E1sX6pDg7qBSBZ0PXaSBE+4/VFTNOR3bPKWE7CjzAw6sVlfeRW66YDdyzcvbngS5Q08icuakFQaLCyBCj7dUCzmdj6s4ZSQZkRxGlW3N7xuxt97+xzIBKjwaFg+ySX98rxQYFsQc8Ux589QNRCweiw6kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by DSWPR11MB9824.namprd11.prod.outlook.com
 (2603:10b6:8:4e0::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 08:58:14 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:58:14 +0000
Date: Thu, 10 Dec 2026 00:58:11 -0800
From: Peter Fang <peter.fang@intel.com>
To: Nikolay Borisov <nik.borisov@suse.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe
	<jgg@nvidia.com>, Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
	<chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>, "Adrian
 Hunter" <adrian.hunter@intel.com>, Kishen Maloor <kishen.maloor@intel.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <axppoytHNiFfCqGF@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <4278bd1e-53b5-4acb-8c49-b6788f7696ea@suse.com>
 <axn4iLeDdKZU2meJ@intel.com>
 <0fd26786-0697-41e8-a0f0-1bfaea95783a@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0fd26786-0697-41e8-a0f0-1bfaea95783a@suse.com>
X-ClientProxiedBy: BYAPR07CA0108.namprd07.prod.outlook.com
 (2603:10b6:a03:60::39) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|DSWPR11MB9824:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e8fc481-e44e-4cf1-51f6-08df569bb986
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|10067099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003|18002099003|22082099003|4143699003|11063799006|56012099006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: TWGDil0dowgDk3m4toTdKejj3voPAiHG9RPbipRfjVOhQ9Yh1gEKhRgfAmfuoCR8ejOjEUfWF3A6gX9nyIB72o6ViSReHHDlUtVYqJQqCVXp1UESv/d9NRWIOFrOdFkeW1wkFqO1t+KJIYdqtyNhAjue1bOUEs83TkHdSByV4C2Ltt7YOsWkWjy1v2pwxx3VvTyF6kk8IvSRWzjnvwxbu21sR5dL13OmUm5EEkg6eSA8SLMozjVXAQggOMx/mGtzDiFj5ezn4yZqWaEvSc+q/RUPFfMPnU4KXbm9RT6wbM2eUQO07aMAUfbji+JYk9axVZ5fs7a6oAuGvNl38KVys0Avwk0dkIuqFBQZpHRYdfQY5HjUC3V4Bd1d/kWIUvsFumN3cKz7taf9I2Eza7+xglgRHPAjpJQEcQ2YMG/mPQSX713jBfJPYHw4JzLqfM6oBafgGrOte0ULKMSSq7ojBI2SO6t657gMx/G4ReJrfL3aZ85lsD+oLmD+qLJ5rgw+S5Q6eW/pFFnGtr+JiRq/c3sTc2u23t+NgSuvavUUztcxT2qDEnB04FwxcKNosXUtc0Jpql2gUiXoTo3nmmkx+cK/U63+l+UClq/lDwNCwBbcqGEqgRIcDsbzS08ITMCt+CFsgIV7lCfJUgqkAA6DcjjQ2WVtrE6EOjtOpEHR6wc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(10067099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(11063799006)(56012099006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gHJk8JxvhMXm1OR6UjBgalb3VVY6HCRXaPZl7ljLNLRaTpofKYAYX+lAi8jS?=
 =?us-ascii?Q?kWX8DyMdRPHNQF6mQgQIVxflx+E72BSNNC0i+DsmfPxKsI86hZBXlcEHdZx9?=
 =?us-ascii?Q?zNp3h7bxj4+91sDffc7kHFKb3/t1xTAXTxxCUfY87++ytNisXbTNEHCCCudI?=
 =?us-ascii?Q?frsUcHcHdRf5LALwnRwf9LD2OQTA6lyrc9muYFwme+7zbw1ITqeGuPlztYow?=
 =?us-ascii?Q?3VFCxcLbR4pLrWGfqk52f1disCyKUPF205GUg0VEe3Vd1nynqFRcsQCLSuPO?=
 =?us-ascii?Q?dNNRd6B2lMLxiJVGi/9IAVnfNSHh6KKf/ZuXnQG2+aqka8ZU1sT/pGrgyOFO?=
 =?us-ascii?Q?Xw/q+VmSl6vDyE2APmoEL1ye2XrHZ1EVEUPGGJ49O0pBZ6oJfHC8aTsKVGe6?=
 =?us-ascii?Q?56M3xLK9igeOVaaPte3XT49vogo5q6RLReLXM0AWegpGR9PtnTfkA0qHxERs?=
 =?us-ascii?Q?CN6swuxe2TkzzQR5462FomytCLIaxjNX3t951SFdom3f3XrLx9VcVHOODmkX?=
 =?us-ascii?Q?pB+UOqa07u/9JBMIR6mf6+q0GyJ1UaJskzpnI+myS+JGyfwiSnzm0TIX4tBL?=
 =?us-ascii?Q?W7/frYtbRYEcDljUgbrdyx3k0jxBHxwBb5RQ7Dg0yc5Yc8hRZvIBjQRrxvab?=
 =?us-ascii?Q?2CPetsK3LU9ZryqBSOiEtqrBdqbEYoPPlVF5UPX0MMGb5A8Vq3owHtZJ4goS?=
 =?us-ascii?Q?KIJhvcj2wEEsu2pDgKiwtMWAd8xEGm212BOfN/iBD79QEBsXO207JK/ODWec?=
 =?us-ascii?Q?LzXQwchu07DEQImUilszIafb0et3JiLxdIDCzosbD+oMfDqsSp6J6Awlr9fG?=
 =?us-ascii?Q?lIwCEYjM5Y/yzSV0yYQVQ1MaAslk9ne+3Q2BaT9hAGScwuuxouGWYXxac8cs?=
 =?us-ascii?Q?BLYvNGdrk+L3cb6h7m1NPsfxp8CYkUuKCOKGWF3Q/maNJEnuFhYBmY7TuzK+?=
 =?us-ascii?Q?INcXr6JQLOueZwCWjMhf7/g9M3AgmRX65R+FdWTEX9Txj+Q9EvCQmYSfb5ua?=
 =?us-ascii?Q?OvaW6GZxzBNWunsLbOe3HX0oeWTIg5OefwSR6CGTImcBWS42wbQGgrlVALrV?=
 =?us-ascii?Q?2HnjtIIarrguWzZmW5dl4kK9LLOPB7a4sZng+8FRQpOq5elResmr3OwY3RHe?=
 =?us-ascii?Q?2tTmu7GjnjDW2nXIgPZmoWgmgWMUq2PY14U/EXoh2FpVhQIpBR4xecDdPrJv?=
 =?us-ascii?Q?i0Sp5v01Odmj3ip+lqAcw/DAcoVJ9GbG9JdJ1OsxRFgpCHif+gA3hozbO4X+?=
 =?us-ascii?Q?wl6pka7PDuhErEhyxWKOpNpxwfg9o2JqcmPicUKj+oMnzDB0tVS5v1R+lT87?=
 =?us-ascii?Q?mZEpZ/kMgaONmnJSLWQHe38WBpUV11y8Zlf5nyXOfUucJHG0/gMYUSoQis4F?=
 =?us-ascii?Q?mFsRW5U96TA5xLrGyeDIE63XZAXFrninsV6l5tPHJ2LfbNUoM7hAlpmttaCZ?=
 =?us-ascii?Q?pKRwnjtOiTkCgO5mX35nfX6mFijsOJ7dpAuV/nsRJhyuYs8r9qeJeYN8YJtZ?=
 =?us-ascii?Q?QHmf++eUYyQf8ZPB2kB8l4KxfA3ent/FqDA5194dQ9gYfnsjNoqON0qnvRfd?=
 =?us-ascii?Q?tifdw/5TWcNvLKH1+SW4sP2XKwDBPKsqWpvB0Nq5dJDeDkN7CWAsXDTnldas?=
 =?us-ascii?Q?ANLckzpHnIuS+3CE4MHkE+bv01BHRKZoJ10K57km3fWO9ihRp+OuSkTiMy9c?=
 =?us-ascii?Q?BfAgQikwx4UCLMnrrQtjtLchA9rQKZsFWhCEVzN+JYaZAIOET352Iy6kM+eT?=
 =?us-ascii?Q?zzUSKPVEAA=3D=3D?=
X-Exchange-RoutingPolicyChecked: WxavaulMMSc5wj3zLV54EnFmBhPnEOxpKzNqFDl470W9PztFSvas4ORLReFn8J/IZcjRXRqCdARX8wLj/sK1n5XfMxyxGwolEVgwVFZDXC0ZE9q3MhIennQDDigKTaZ+qgbDJlaQB/eEmAtoNMq51QO3uKV1PrbyfU4jZTxvbNc/QdItmLXM9VpovuCP94ibq+JxlYCuGfLk9OJ8bmobO3fWxacakd0mIJ4MuFOceQYRw6h1OyYEyYoRPaAepTPSymT2rE2S/PR8HpxGJ+GnIwojdBweCAZPIzwB17LcItdiYvVPY1cSutZvOM6aL9GoOzFUD8i3bb3UbQ0WcI48Sw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e8fc481-e44e-4cf1-51f6-08df569bb986
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:58:14.3439
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kJHlC0LEDG3BeNUQaxJ+QiWOOHriB8pV1mE7WD2QzBquRMX0Bf1bAHFsKgVxe10fviCnp+5kw2GmPRYLUou2AA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9824
X-OriginatorOrg: intel.com

On Thu, Dec 10, 2026 at 08:42:41AM +0200, Nikolay Borisov wrote:
> > > 
> > > How about this:
> > > 
> > >      14         for (int i = 0, slot = 0; i < num_quote_pages; i++, slot++) {
> > >      13                 if (slot == HPAS_PER_NODE - 1) {
> > >      12                         // current node is finished, init a new one
> > >      11                         u64 *new_node = kmalloc(size: PAGE_SIZE, flags: GFP_KERNEL);
> > >      10
> > >       9                         if (!new_node) {
> > >       8                                 ret = -ENOMEM;
> > >       7                                 goto out_free_nodes;
> > >       6                         }
> > >       5
> > >       4                         /* Write the 'next' pointer. */
> > >       3                         node_entry[slot] = __pa(new_node);
> > >       2                         node_entry = new_node;
> > >       1                         num_nodes++;
> > >    2627                         slot = 0;
> > >       1                 }
> > >       2
> > >       3                 node_entry[slot] = page_to_phys(quote_pages[i]);
> > >       4         }
> > > 
> > 
> > Thanks Nikolay. This looks cleaner. However I'm thinking of rewriting
> > this so the loop doesn't do so many things at once. Perhaps you could
> > help take a look then?
> > 
> 
> Sure, let's see what you arrive at. But looking at this loop (not because I
> have written it) it seems the intention is clear:
> 
> 1. We have to iterate num_quote_pages in total
> 2. For every HPAS_PER_NODE - we allocate a new node
> 3. The gist, which is assigning a page address is a single line.
> 
> I don't see how this can be simplified further without introducing function
> calls which imo will hamper readability because you'd have to jump across
> functions. But in any case let's see what you arrive at and what others have
> to say.

Thank you! I think Dave was saying that this doesn't fit the tip style.
So I want to make it more readable, maybe in several smaller chunks.

> 
