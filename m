Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408519;
	b=ajGr5f1I9Minj2n6Pqe1TfrVOhYBXNeuvFF3I2T+q8EIi9BT1B6EvkmjjE6iwdSw9Uh9
	 bNc0g2J6rLVTDl5XSwhe17ZODh3CjGSrLakuExctcKExq41QPQq1teOuemwf4aNw7a5N/
	 QfEY28OiVY6dl4MgxGc/Ekjj3b5kWOljf1KPu13sx3Fd/HbUr0vzSXnSFX8KDwXqaqdCs
	 VXiT7megm2+RiYwO3F0En2b3aawr9HPlWBwp/A3+fW6WaPT84iOZkEZYWzIUn6zQF11jO
	 LPoh2A33RAA2HSwaZdoL6TunpyOnAsQ+7k7gy3apEVPLYlkYjGa5xbo00QLN+ye0z0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408519;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=HDYsLogSuB5UMxFF90R+wDXx0x719wvNskbJOjaUtcA=;
	b=e7zN8sViy619+nHUzJO8D7g3ma1AXrADEWaIoQ8/vC3g/jvK+jG1eINxXeOQr//Zoyjb
	 uFDumpv4JZJl0luRJponXQ4V5vgQEZNtejCBd0wmqPS5OtCZ1WF1CfAAySCDTdVm8FBVX
	 Rl1QPraEfXqCf9c1R2zkT6iGSUZvC1fURCQRDwKo/+XUfS8poSLkug8WNnU5KUE2+0cOY
	 fpt2+LpA6+I1EItyORgjehrTHjvrB+AH127/BRVtEtiKtS/7djdoDVK1fDqkPRQHyKbi2
	 OoyhWu9tfgVk4p6QjpSH3zZx9FCvG02J+xZ+LVsdRp+4XrLquJ2JO0/yYiB+zfrqbkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R+9ehebd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA80606A6A1;
	Fri,  4 Dec 2026 18:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA80606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R+9ehebd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408519; x=1827944519;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=HDYsLogSuB5UMxFF90R+wDXx0x719wvNskbJOjaUtcA=;
  b=R+9ehebd/xaOJCsMWZDW7EFaBO55m8oE4CBpHvk6MQGnusKT2E8FthSe
   uLbDeiNb4OMbbtOnyNvr/71H68mjOVLotKAS8OXxLJav2ec2rP+3QbGbm
   GG9em64Z+4CVDJdTeHIfoRUAFZHCWIto5W452wfq48CH2G+3hIsfMrXTc
   f9Qvd6iTSPsKIiGe98wKT4zn3IOh9YUlFI0QrTt9Ud5+uSJTupxZ5UnVX
   L6AfatidZU3kekCegr56vtFeBv5oMRimsL/dEP0PxVl7PO3t2xlWtX/R1
   fNLG2bfqXmBAiuyzQIWsIIjJWJcBwqQYJfJfMazr0mb21PeWLo9JasRrP
   Q==;
X-CSE-ConnectionGUID: 5VoVnWirTbihh+RROp/hmw==
X-CSE-MsgGUID: 7T34xfziRC+cHpCEzn6iNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5444812"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5444812"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:59 -0800
X-CSE-ConnectionGUID: ZgZnpmmDS2KbJjr5wSbKrQ==
X-CSE-MsgGUID: YjUAJ5gbSL6FFlBGp5RV/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14161079"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:21:57 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.50) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ixJiZ2gAJ15vJnDhG2LLW1Akrm2JZfi9Y98MvBNA2QSD2Um/I0dhaKCnqNM7lOJlsRcLcLnTMh8qFywiaADUsnb20E0DMolpNDYKA4k4XB6VhgUuEQhNNBjscazSAqKUclWa2LjfA4nsepuCNCQ0fWBgtand+bsfePlalZRCS4b7F1mbWvUwxKR9QPl4tTIkK8hfuiIKf+4kJJd4WRvBZwSMC2GKYOkoEPKZV1GYPkGJIKqjXK9D5oy9M/gq1nwXjiN9LJn+47iJ3Qu3NFCY8kk+We8rt/0Iv2X21RVhIqpBbbbwSs5+gkvdlFwFClyGrNTAQ2raa3eJUJo0/T+gzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HDYsLogSuB5UMxFF90R+wDXx0x719wvNskbJOjaUtcA=;
 b=hvFavbGp0tJaHHIMBbEt4JdGKNt4A3FHKGZmvsjT9JuemIiClvoNpd+KmELSefNSlnX0xrTNzAuWhrdsUY5JYdJIKVARiREiQQoO8Y0RH7g80AOus/aarWHeZeLeY3tHmZzxFK6VA9tUSFkdOOOAx/BgTcroBXhIBt28lAtoUV3IcYDIhI7ffe6Ty/MdgP5YGL/5VBwglwouM3og1IuflE0YcXPn1ykagk2g96bT02yb6k98e9+t9VJvqpKmplPswho/7RDI+QG2EQOS3oViWz2yc47DiWtRjC9NCVj6p/40ET3qFwaORfDqR7qWYvLdDIs16Ly/g/hYGNEAPfzeTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by MN0PR11MB6160.namprd11.prod.outlook.com
 (2603:10b6:208:3c8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:21:54 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:21:54 +0000
From: Peter Fang <peter.fang@intel.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>, <linux-kernel@vger.kernel.org>,
	<linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>, Xu Yilun
	<yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>, Tony Lindgren
	<tony.lindgren@linux.intel.com>, Chao Gao <chao.gao@intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>, Peter Fang
	<peter.fang@intel.com>
Subject: [PATCH v3 8/8] x86/virt/tdx: Add documentation for DICE-based quoting
Date: Fri,  4 Dec 2026 10:18:29 -0800
Message-ID: <20261204182022.324230-9-peter.fang@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204182022.324230-1-peter.fang@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0236.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::31) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|MN0PR11MB6160:EE_
X-MS-Office365-Filtering-Correlation-Id: 735ed208-2fbb-40e5-21b6-08df52337991
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|11063799006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|261021135927099003|10067099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: S+6yVdw1QNZ7PU4R0FcQ0zs2KJ/SsTw7uKzCTLuRxwB+fcMjgkYJ2XKmNKvjEG3oK1mrkkpBRS0GQby53P/ulp/XVhPAvzqBA6dIMi1Rq8kSOsqSmEgf9Spx1iDGIPks7tkFvaxtD+nFiJk90QosOEj22n1TxJ2MHud2TkCQVspwgDihCShfiqJ23QkagVz7oZjfYFx0YXxNVPP2H6iJTUX/s74qgIjFnZD3cMkSAb8SG2p5WhrNudiNQ0LOchcXLZ6bqu6C/BCWo7j7f0mCvhx2X1DgZpqRiAa07WbFKvU3A4a8TyM6detGU8PzCMHQuYokGGIshvvbzk59avOxYXuT1iZzBc5kzBX/47K+HoP0UqPVItbKd7iCfAudAkDRuo690thac9mq05en2H0o3cMyaYc4FmYTRllTD3PHREAJb34H49XqJmNcfArBDzd3lbl2myKlNMIypjf/wq0U8WXkuGdw8i6R/rH0fh4HL5UXh0+BqcN/nhU1VxTgo70GnGrLm4ceu6PZh9OO+bVJkDmLA9kCuheD4/UhD/YVuhNqUbJfp6NdGUlSE/C3MZrtPtLSXR9QMAhbq6BrMqGTTRCALkaMrG2cxKlxecXPeEwnewKqGrD4sEervJwwenNrynmLgzHdrHpcLE3m898qDp0C0mq4cxmzs5QdKZNvvDQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261021135927099003)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?X2PJcNxsjIu9ib1JNU2pNiXfUNDiYBy2z4W4LegkPcDN4cEy0WYnX0bS1bAd?=
 =?us-ascii?Q?SBC6QugfKqhElfVmSC4EIee3i1sRWPTRHvD9/6YfUg4uGh5QxBnlEcisbQsZ?=
 =?us-ascii?Q?os7a5fgxEvjWqzx89vJkMTsXj+K2Y/r7OT/rkupyeu3SIFhgvlwMPwzipT7u?=
 =?us-ascii?Q?jZih9AqFZQ9aRhb06rrshByI/j2AKNtdrTJ6ns1XSUcIwczwKVhC/mcPHCTD?=
 =?us-ascii?Q?QWHnY7FD4urrTYrrG+prCmrbI9ozzKL35x0CAWvhmGnoUK8hbqZI/i581TXX?=
 =?us-ascii?Q?OpMibivBKZOvptVzavm3S2+xbp4BRjKFO5q8aMTE4JSligManT8xs0eU2VVH?=
 =?us-ascii?Q?cjJIEZrnzULEYUNhY7duaO0zJe8B6klf5/vFxtrEVpJk+5z4sHMOb9v88kBM?=
 =?us-ascii?Q?QhP3atlKxRzG09MSuJmi7KQ99NP0i2ci42wRaujg1SEYqJ37L6QjCHsf4mIw?=
 =?us-ascii?Q?3oGjfux1IhjT4hAR32yE80dzkKZ/NpQJKhrV/JW4P1+XPDw0D1MhU1ByA1Ml?=
 =?us-ascii?Q?3JTJHug8OJshV45r/9Uc3V2tm40hx+A8hPrzdOeZ4oCO3hMbtow4zi+U8s1j?=
 =?us-ascii?Q?F8vqqUh52aGmRke1z0cXc5eyDDqWZxFD+yGiKmS9fgMsB2481OVloQV/VXVs?=
 =?us-ascii?Q?cbshphfO5TetpR8kZ8UNeuAezPO1mM/zsMBh34UfOYiInWvY/vN89w0cOLgU?=
 =?us-ascii?Q?8DYWeKbpHevVL2sdturRldMgFC57wvoFCuYPXz/ySgbf/9yhodxkiImux+HB?=
 =?us-ascii?Q?QEcf/yYA0WGxksejM1iGSVXjBESaUgrEKFtKtEYhxbsKm8XF26lKypqljA6n?=
 =?us-ascii?Q?xNlHYyBIiXMYJrqdmsoZFs9OGNp6btQ0zrowgATHINyrseU/hxFEAwL3ZH1B?=
 =?us-ascii?Q?2l8kV6SxQaA5bDumzxO2fv32odarU9+XCfCjEJbGBW/VgGgJbq/9AXOevmqf?=
 =?us-ascii?Q?m6iTk+ElYRtmUQb79na2lija+Lu+3uZbojVShfdH1yfQO2NG5GAHQajR5JYl?=
 =?us-ascii?Q?v3+zHFVF6GNHHqlZpeswa0BCGBJsFB8i5wkJKlk17Bv3+s36IoPdhoCMF1qX?=
 =?us-ascii?Q?XEaJre8tNGE6PIgNhCDzdpwRlZc5d5gKq2pNV0TdcVo0cyiioO/qX2gO370p?=
 =?us-ascii?Q?Bp9R2h0FJUiBe28fNGK9tip2MMjY06fLvqKwHANSTXgO5vWjzZC5VVb4gbGI?=
 =?us-ascii?Q?6eSEJWA4ipxYsZjdWFWEBRqaIf3pt2AZxHc8eNaRSQ9ifNB1glli6w4rwRnf?=
 =?us-ascii?Q?PFRwVqOocE69H4JDYG4m1jhIu6f5iDy7uyCvySzGkMWV07/MOCX2Tvm6MQJR?=
 =?us-ascii?Q?pgi0yVT0Q23egJImrlXQhGfsWC/bh0BHEdhkvsFD8PsmjaLWkd089j8r7r3f?=
 =?us-ascii?Q?+EjZdf90KBxjv8X5v3oo792ZWlOnY0vOlL+6C8uRzmdaUu67Jq28YUsrszte?=
 =?us-ascii?Q?vw1/vfN+mu4Xa0uwZiYLFCExHl5Ljkwo/AR2xLJNvQNCLCeA0iqzOHis6rq+?=
 =?us-ascii?Q?qh32eiLN4BnLnY4xItFn1piIAjhWTLJEGS0nOFsDy6Flk5Qix8viJcWsrL1Q?=
 =?us-ascii?Q?bE4QGBGKr6vVRpyND4a122vSCYhQYvAL+PagU85Vn5Vks+OwA0HrXt00GDTI?=
 =?us-ascii?Q?8TWXGUddJUMy2rnc27kfQryG6Ue1LN7wBpgyUL6hm8Gs3X9ctmm9/OsDK1wg?=
 =?us-ascii?Q?/LVcSyZ+OeeRTetUsg7Q43Qe8CKe+fr0qhA1RKLe9ht+mTz3mHb2Ye/OSlOY?=
 =?us-ascii?Q?zg+/1k67uA=3D=3D?=
X-Exchange-RoutingPolicyChecked: bA0/+lROlRld+YmpTM7UHGwFmWdGSYs1cqIV1Hyk+SzmF5dn19qjeT4pGSXzmyoZ2DVN+efVhBo5Ours2qAepysRQbZp0Iotyq+HTQF7tu9zSwoVe5cRT2ato8foySG/Bo6aWySqk4G1iOsBfyBgk5Rnk6/VnwSUur6f5bWxIjv7EbX+faO8Fdtycr2i1bGoSoDP5jv84fj9Gy66oXZHy/+tj7SPv65B0O7IUc6N7BNKMYWMWXyxBuHxc/SLQ/Igstb/AerfDX8/UVIAEa0fm5ThjEKKzaX/Ji9RipqS5jnzTuQfWTxRJ6SJgZ2R6U4UhooQpXvoxAqs7ixgaFPZGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 735ed208-2fbb-40e5-21b6-08df52337991
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:21:54.7235
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tA9EyiHaTemuaFZwo/mAB2A93qf2YKJkd66Ae8VkxJ3rwGck4cuIeBirGJTSGQAKQPg9AvF494bUK2XVexr/1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6160
X-OriginatorOrg: intel.com

The attestation section only covers quoting through the SGX enclave.
Document the TDX module's DICE-based quoting capability, and bring the
TDX guest driver's side up to date.

Signed-off-by: Peter Fang <peter.fang@intel.com>
---
v3:
 - New patch. Split from v2 16/17 and add DICE details.
---
 Documentation/arch/x86/tdx.rst | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/Documentation/arch/x86/tdx.rst b/Documentation/arch/x86/tdx.rst
index a36ea2bd4301d..0ab1719100244 100644
--- a/Documentation/arch/x86/tdx.rst
+++ b/Documentation/arch/x86/tdx.rst
@@ -544,14 +544,25 @@ More details about the TDREPORT can be found in Intel TDX Module
 specification, section titled "TDG.MR.REPORT Leaf".
 
 After getting the TDREPORT, the second step of the attestation process
-is to send it to the Quoting Enclave (QE) to generate the Quote. TDREPORT
-by design can only be verified on the local platform as the MAC key is
-bound to the platform. To support remote verification of the TDREPORT,
-TDX leverages Intel SGX Quoting Enclave to verify the TDREPORT locally
-and convert it to a remotely verifiable Quote. Method of sending TDREPORT
+is to convert it to a Quote. TDREPORT by design can only be verified on
+the local platform as the MAC key is bound to the platform. To support
+remote verification of the TDREPORT, TDX can leverage Intel SGX Quoting
+Enclave (QE) to verify the TDREPORT locally and convert it to a remotely
+verifiable Quote in an Intel-specific format. Method of sending TDREPORT
 to QE is implementation specific. Attestation software can choose
 whatever communication channel available (i.e. vsock or TCP/IP) to
-send the TDREPORT to QE and receive the Quote.
+send the TDREPORT to QE and receive the Quote. If it uses the
+configfs-tsm ABI, the TDX guest driver asks the host for the Quote with
+TDG.VP.VMCALL<GetQuote>, as defined in TDX Guest Hypervisor Communication
+Interface specification.
+
+Alternatively, the TDX module can generate Quotes based on DICE, an
+industry standard, without a separate host service. Their certificates
+come from the platform itself rather than from Intel's servers, so there
+is no need to register the platform with Intel like there is for SGX. The
+host kernel enables quoting whenever the TDX module supports it and there
+is no Dynamic PAMT. The TDX guest driver then uses a GetQuote buffer that
+fits the largest possible Quote from the module.
 
 References
 ==========
-- 
2.53.0

