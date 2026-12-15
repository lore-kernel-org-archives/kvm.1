Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338590;
	b=3KdUEvVshgWVBRlTEIBiaYLWXDFLB7WP4ztBKCB/rKotVVtxG+gPvY8K17p5p8yEbvht
	 fyMqudvNcu+aQi+UAMb91oV8R77ON9pi9hesbl5auA4VrkYFdi4MH6xCZvOqXzwoniP6U
	 XYxK8AQelT7Pm6wHm9OOGOOPQg29+Cvby62xoLVI08IXLngXYEhrJ72LLkMBhwoNKFTQP
	 iKCHyAGNTbMop+se9bs8LdoVDbM6OG+8zPuPJYgPhl0CSPtfQjANF0NmCYjnb2zXubZTR
	 v4T2AB9nm4nihWrpyVd9YvnPvgPYwSbbfqp7NGWWvfDRm5tE7+eJr0SVPMLQd6uRtEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338590;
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
	bh=57ZfOXYmpevgdEU1M2PRM6Zth99ZdT/Gs2NPiMXNxwk=;
	b=vJhPHpVXtOR8Do5AG8f71FMT8GtEOhEVW4PGqcqFmeX3iIBuXVsQNJI915CBAkUOKblv
	 8P4+aPnSNboPAwhAXJpRDkahFNFLEeFmF5hvHOFfZUfKFK6YyOnkim0IXU7gjgacrUtvb
	 GcO6YI197uRaeZ3MUKjPzhXW1x5/f+nZD9Ez67eUDIamAfZBjaXInjg1r7/FsS0VkJgfw
	 VV1QH31hqU5U08WQdNzDiRi/MRxIyvURjl+YWj0zlDFylHujdHkbr1WfmSAwiqvQaNuav
	 pvYOqyHX0zcrvz3Wxyj8y43IsVqd6qqUOpoJ3wWKSJfhls5SRwN5KkaPL/pCIK+hmcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="dH8c2Y/a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7FB606A31D;
	Tue, 15 Dec 2026 12:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dH8c2Y/a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797338589; x=1828874589;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=57ZfOXYmpevgdEU1M2PRM6Zth99ZdT/Gs2NPiMXNxwk=;
  b=dH8c2Y/awzMSTQPcbXxrg930QkvVENjkU67Pwf740fQu8aVB8Gj8LqZ1
   s2SFibf4VdTxn/KFOpHIu/hgYVgGwZzNArzq6QdGCleiJYo1m2O7J8JRU
   ctSWMnQ3aY3AAnWbFJ6z3921GClQndUAij9++wFiWUPRhZRo6ZFkcdo+/
   6c/MCtq+iqtJOOITdCAOhPAn/N7cXqK34+RoaFTFPmhf/WDq/PNMuNrcE
   /keMWbGA9didb+7HqLZGgoREySyeo0IsAvRy7ss4Ovkb3a2SduZZTBNvN
   +niUBPvHTGftZ7WddrW1bvJQR59z0UPYOGDKIlogYJiAen/y8a+qV4mdL
   A==;
X-CSE-ConnectionGUID: xleTIVr8RxWc2sU9WFY1Ow==
X-CSE-MsgGUID: Iw/W0QWVTze/8h9QS9sYxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6292137"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6292137"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:43:08 -0800
X-CSE-ConnectionGUID: d9HzAPrtTSCx8buoOYayiA==
X-CSE-MsgGUID: pxjhXsKeRgKZRdEoo/0K2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17113347"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:43:08 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:43:07 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 04:43:07 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.58) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:43:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GmMpRXzkANhn13XtYRUYU12v0vXF4hWnkO+OmdgtsyKKudf8C0yeeYoff9Z7JN/TZH9IE8k9rCVXgJrEcflpelsRCqAECZZu0nXb7xa5b0KZfs0A1BaMP6L5U9f/rY71BiXuhNFYyd14tKiQMiZOZyzs5goac5eHUhRDFUHPWHe7XulloLUNviN8l4FFzb3ajj6+XTYV+x+NquI858m3lnqGOdm9YV9JWCJSaBp6OlaTqNGo7P4wdXyEV0AsAe2xsjdNo0TWnrp9IHRe4nu9Fa2fzUbkw04Y5SXHrtxYlQpwuJjHkICjyWTUSVe3BOc5HrgngC7Awp7VlQ0dsyNaiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=57ZfOXYmpevgdEU1M2PRM6Zth99ZdT/Gs2NPiMXNxwk=;
 b=sJNBFUXiLTmzmNLCnWvHpc9pOpKKt+pbUEZYkSU2zQSAfH4zqr643t/6qvZliwObGyfdmNIJa1dAKlnb1VyCOCpAO6Mk3/BOX6JEBM5RuspkZoQ6XAjkfEQ5mFlunkb/mYIZe8a9ljZVYVvTlTLH7wv8xE6IlatxY1FhYMf7ehyWTN6tLs6l98DqUdiB2zJ8m5CFjR8o/GePIqvMylZCFX3VE1qa2mM5zTu//NoyDxu/x5Ml8+HFDIRDgvIuXJdXsG+b+4Jc19ao5+nU1rUstAL7eNjpSZpx6tCnTG4oD4dZ3M2x9fcNaVRsKDCcd8keBV0aIDwt/PSX/2QaALBMNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DM3PPF4AE904FD9.namprd11.prod.outlook.com (2603:10b6:f:fc00::f1d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 12:42:59 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 12:42:59 +0000
Date: Tue, 15 Dec 2026 20:42:46 +0800
From: Chao Gao <chao.gao@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: <x86@kernel.org>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Kiryl Shutsemau <kas@kernel.org>, "Rick
 Edgecombe" <rick.p.edgecombe@intel.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, <dave.hansen@intel.com>,
	<kvm@vger.kernel.org>, <yilun.xu@intel.com>, <xiaoyao.li@intel.com>,
	<sohil.mehta@intel.com>, <adrian.hunter@intel.com>,
	<kishen.maloor@intel.com>, <tony.lindgren@linux.intel.com>,
	<peter.fang@intel.com>, <baolu.lu@linux.intel.com>,
	<zhenzhong.duan@intel.com>, <artem.bityutskiy@linux.intel.com>,
	<nik.borisov@suse.com>
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Message-ID: <ayE1xuBUUXGVYTTG@intel.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
X-ClientProxiedBy: SG2PR02CA0132.apcprd02.prod.outlook.com
 (2603:1096:4:188::15) To IA0PR11MB8380.namprd11.prod.outlook.com
 (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DM3PPF4AE904FD9:EE_
X-MS-Office365-Filtering-Correlation-Id: 32a90d45-ee3e-4f51-f94b-08df5aa8f379
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|7416014|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261102124527099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: NInciVBxMeyBaJ4uiz+prTcYrR9R25+aoFTGQtFOfNFwI+3ZvZUvMu23b6k46fqIE66WCXqydHhwp+nggCNScwxrqJYx3C23FZleBRRUxz1MY3qofCrL4QseqLkMY+cykPR5mY3vhOJyN9QZxXXqzQjv5Zc7H1pCb2bd5/ZY3UZTbK6PRDpp2OTSNnA1F3BN71VbQ+9BguPOl/D5JFlM4ukSR6O54O02vBWdrCaNuTP9MSrKolu6EhjxlEmWFt64LGRpuBwoWk39SJZjfvGq1O8ZYnYyjUdTIRt48epdtjyT2I3glEr4Zh8zO34n0UdOHqMYZkc3i8me/y+JPFMYPSAtKJrq1Qi1CDtL3epTwBXHaGRvY4s9BPZm0milVRWoTSbzshBlcDszAuM4hLU2nCgtfQC8AJDUKWAESbhqEeWGfUP65HrtyAQmY6WRBo6jwnbPnR1YIz1T+eFY+re5m2Jlih0sSB5+UoweutIKr2zzz45p0XYEAwM6nS4J7Yhpl+03OCsqBlfW/t2mxvVkEYUrolAGC+EcG7yFZfVyRybNoJ5bXQrJOXtcFQ/SVuJFIMs/Qxd3xviAYLtGe1pzDdWBK6cQ6hlmPRLLANZpA2ZuDQOBAgVxVTw/g7Q9DocmiXvBt0h91gYMwxBmEgJSee6UPM2B5zeuidKPl1YJDU0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261102124527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?he2V55vQWDj/iLocVvRRymGCBsHlK2Xh3b3WgcC+kCBL2wERonGRBPK3C3Xj?=
 =?us-ascii?Q?kOW/213PkhqpB8c+NmpkJ3GAvjLN+F6/SKxJ8tWZvdQc2N3gLDkXXw/1XDeJ?=
 =?us-ascii?Q?ArokJknjuVx8NaNzrfdiIZu7vvg/oeFlfhIIid3UVjnCC2ctTAV87Asc2DCM?=
 =?us-ascii?Q?JRsCpvFJfUaoIr5pH3A4+IXUdtkEv/BuRz3HayL5K+YRcuSMk5lRVAw6Gifz?=
 =?us-ascii?Q?+FvjZYG0JPOhpf6otWkO9luRs7M2wQulk8gwVrEcbJlzB5Y9pdHpcv/UztoT?=
 =?us-ascii?Q?mARyuHZk75s8NoGzkuPDSSfu3SWhFAsIXIEFMDP6wf1+EwUoVGsuHUv98DpR?=
 =?us-ascii?Q?Y6k05uYbmPue577NJutFUFTOxKzei7nooYOYio5Qx0Bf95W1egH8Wr4/NL+1?=
 =?us-ascii?Q?5za9gDGp4uABXg/ianj3qAJ3qmAhgOs/E48RlHyPoLUd7sl9MtKsapeEp4pe?=
 =?us-ascii?Q?DoLADZ3S4+bFaZQIy2R9JNUbtO7EcfljJPYUTuzTS7qHYm4h/fYJVWT3+7p7?=
 =?us-ascii?Q?vyAv+bxvl/ZNT57BcC1xzPBUtPNg/YOswvmHs6ttdxJtJs1Qg5BGYdoLwy2p?=
 =?us-ascii?Q?0hHdCmbE2HEoRbEGkM0+zsVSaM0VNPmcQBl0ps9xt41xDVh3vNTrYFoVXTiX?=
 =?us-ascii?Q?tkGB1BXBRcgtWpFkG2X10t2oTkyztwPqSJlNYPpoyTU1LoMlziOFmUPm8F42?=
 =?us-ascii?Q?JiQM6nChZfKydB3QiZaAOtf84lQruOSSbRkrS+HxhQ0AeTrQ7wtk0FPqr94R?=
 =?us-ascii?Q?YG/eo1JqhIK22Fkrgdk7xk4KrzAzJTXxcClDFJU7n21X5qyfinVLLMRwPa0+?=
 =?us-ascii?Q?dlWbC3ZjP/huyFOdkGAOLJG2akWjXMflLTfHG3MrTY/7K5hLBejE/c4RblYM?=
 =?us-ascii?Q?8dl+d+oJaFzaJBBxOjIEiIAKPna314CYuKE7pqNY+VYZDEVgpbyjmAroBCp2?=
 =?us-ascii?Q?BL/SyXJaAFJZ5FegwPuBO9t8yxHSueKQVV1fu8qMB0TvhjJdWpLuXIB447Jo?=
 =?us-ascii?Q?aryNlPSsNhhHirkhA1ipNMNjxIW1AIzH3ddCgCIr4QySco/0pPJmjWuowXyA?=
 =?us-ascii?Q?HcdIytbxyUWG+5ZqD5asetqbTU2vy9kS7WJZlKI0/YIwlGFh4GlK/0RJdpS2?=
 =?us-ascii?Q?jmbIUtTaiSkvMR4KdoBCETGN/rWoT7Gv8nzqtKc8t4LYjhO3SKnAY3jiTWEc?=
 =?us-ascii?Q?8ztU9+jFZrihJvKR5vzi8dKcafOFpytHtkYCfUTgswwQAqHnD7xhwGvE+u7g?=
 =?us-ascii?Q?XIN9yWv5puM6B2az4VdM0+34gFUn3wsNxW7Vv2b9hyLpnWpTuWAorsuYTkcI?=
 =?us-ascii?Q?AN8OYINROZsiN9YvtESG4MfK+T/GaivUz32ZHpfGvKqQKoXacXuyELY4VKzD?=
 =?us-ascii?Q?LzfZbQspGPBr/IllgFPHlsthCcho2bArjxU3aCWljs76yvXTWvnG8IHiYSqp?=
 =?us-ascii?Q?mfvuwnj1+5Wpz6qLhPkF/u/QJOX66+ctOoleJxv4s5/jpGNF+ckjJuTR5djS?=
 =?us-ascii?Q?qaQPRiJKV+jTQqjhxXb2lJ/dWlqOhKxb6TIEhgGUH4MvYnTyedhbj8AeVh8g?=
 =?us-ascii?Q?y60MEZhz8I0UIGwgYg6bMbTY9lVcibNjGB8izCo5qmT5xUri4iqT+e2592AW?=
 =?us-ascii?Q?4qCyf7EGiS2RqDT8l5LNNEIc/JVKfrYnq8IqBPn+CIR5kAogNlGrZKWkYBx7?=
 =?us-ascii?Q?9pOiQPkrO6ZfYs2NnRbcuTCxn0xGH+Hmy0S8RZCEe5wHrmBTkptfujBgjgfr?=
 =?us-ascii?Q?q1u3w64EUw=3D=3D?=
X-Exchange-RoutingPolicyChecked: QrtOiX38WrD63k58Z58KujAJdS/8Ee/rZcUwGmGWzWvNnI6yXIurr1gXWjKlRKEG9An6XkQBC1LP5xMs+A1npK6AaKKBf+k1H3cdw2fxUvpOM8cwMzWeV39yHpubpbX0Tv0qdLwdD7mv5Q8MuI9ZR+RKSM0AbQAt8nANsPAnAu91pufeYIGCP+jrJWFDYvbG1CU2Ij7liZAAeh75yA1wVWC6BltE0jgMWyMBN/rlZLBQJmmXD4dol1YLmWpfhGmKkl/TPOdIDK8N0k4t+YTd0j/GiaHTXBpU8AcV8pJbSlLplwmeuqltYriQqu2z4uZyb5x4L+LxQbFoerIZfutTTA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 32a90d45-ee3e-4f51-f94b-08df5aa8f379
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:42:59.7470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k2Lcd0rQB5GE1KtwFnz5ilcdA5GSagsAEy3meSxdzkTqOb+IHi2N74Swi4xi4M2lZVm6CgTZdbcFSsThH2NxIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF4AE904FD9
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 12:43:28PM +0800, Xu Yilun wrote:
>The TDX module uses PAMT to track some state for private pages. The
>memory for the extensions needs PAMT backing because the TDX module
>transitions it to private pages when accepting it.
>
>The Dynamic PAMT (DPAMT) feature allows saving memory by allocating
>4KB-level PAMT dynamically. The kernel must install DPAMT before adding
>any 4KB pages to the TDX module when DPAMT is enabled.

>Although the
>memory for the extensions is tens of megabytes and the kernel allocates
>it in a large chunk, the TDX module accepts it in the form of an HPA
>array, which specifies each page at 4KB granularity. Thus, the memory
>is subject to this requirement.

I think this part can be shorter. How about:

  The TDX module accepts the memory for the extensions as a list of
  4KB pages, so the kernel must install DPAMT for each of them.

>However, TDX continues to struggle with large patchsets to enable new
>features. Doing DPAMT maintenance for this new type of memory further
>complicates the initial patchset. A parallel kernel change [1] gives
>users the option to switch DPAMT on/off, which simplifies the initial
>support for TDX module extensions (and other upcoming TDX features) by
>starting without DPAMT.

We don't need to mention "TDX continues to struggle with ...". I believe
it matters to Rick's DPAMT cmdline patch, not to this one. Just:

  Since DPAMT will be off by default [1], leave installing DPAMT for
  this memory as future work to keep the initial support for the
  extensions small.

>That said, don't worry about bisectability because the extensions can't
>be enabled yet until some subsequent kernel change enables a feature
>that uses them.

I don't see how this patch could break bisectability. I think this
paragraph can be dropped.

Apart from the changelog nits,

Reviewed-by: Chao Gao <chao.gao@intel.com>
