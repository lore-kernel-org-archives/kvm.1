Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331201;
	b=IdPI/2TuYrMQ/kyxaiIKweCYLngUoHOPO6ylqPStgcK0v5MRVRtApwIHy8r2jsRp2RE4
	 q6+qnKqFQdp1nz526NGlbWQfsfkFo2hAPlonOfSOxLFpZ+6C7VHHxOBNA0wbx0KB6aE55
	 Ip4ZVCYVTwXuyC/BRUjnPcjZJJAdh/2oytyCsc/IzZheTodcHWpwZRPqR49obZIy3s2eM
	 ztcDE3ko/hAm8tB/W3ySTpITJgLgQtKV9fFEbpkQKrqRAWLqvEz8uEbdP63m4GejN+eBX
	 vTBDOkTzTvGvRNOBQDT9ueC/TMReicNQsSt6I0vFS/bMPAKRqnlNF/v58P6JbL4gscA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331201;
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
	bh=VMdXFSQo0EraiqaJTRWYu+ETFzb4LyO21zO6SxW27+M=;
	b=fm7dtVkPHLdOl+zbEocxSpRpsOSif/a96F1YzG0G6lg9CRL6KQj+hysCF+gtsS+2gtk4
	 Yq8f0OMN4ma1adeQBt9m15hJe+XitI/iYun0UmxbCYEZFCC10CTsNRjFs0h5jLdGgfG78
	 Nn0O6Im5JgSLnQNyKtUAfSmIGjx7XodgdXThA8RLyjtVeYCtGWJs7uPVukSgNJPRCtHDf
	 rIhjz25Yv/jz8juC6OuSYkVUevkQzwUiF0NfPOu2v4S+vIbhUWULqGg1dtXMy255ZuHA8
	 0uVtzf71bfhI9C+1ireVRfnU98qIOLFnkLguOS5b03sLNA9NHdZrKHHEeNPMw8dQZ5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVqaZLG3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D7F606A31D;
	Tue, 15 Dec 2026 10:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVqaZLG3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797331201; x=1828867201;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=VMdXFSQo0EraiqaJTRWYu+ETFzb4LyO21zO6SxW27+M=;
  b=lVqaZLG3BlFRjpiPx++vRewEUL87H1iskonZCa+IozO+P3ZjY29NLyKd
   65HdAXuykxmdxukx+oHsmC562VSSDT8uTCOAavDHHePyIjEXKTn9BU7t5
   f/sMMHH4hlwV+9C3O8bQ9AAIWRnzP3jr2Gsgfvh/PsPACQN92nws8khfe
   AXFvTofZDTZ74tiVDxzU4cF1faWpJJF1rJf55cujO0w1A/teyg9No8Vpf
   NeKecYUxKMU9k/LhXoI3JX8i4/WpymXzceYnoGJNM3AwQmcBeb0WQieA1
   2J38iUX46H0DBxBVkGWs+c4hz3rcZalNhuPDJ446btY6pqoQPOBEVtXbC
   g==;
X-CSE-ConnectionGUID: qNYf1Z3PRk6m6kDKJmmExw==
X-CSE-MsgGUID: vPz+gh6QRqOn3B+NWRNfJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6234813"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6234813"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:40:00 -0800
X-CSE-ConnectionGUID: jDIjq6KfRQKh2RSpZpPvFQ==
X-CSE-MsgGUID: SZCQSmLORi25CW/Idi5bbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16910156"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:40:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:39:59 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:39:59 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.6) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:39:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IbWlkKvS0XXgRXAOBuHwzJqNHn0aMZjFhqTawzH4T8Q/01vX7bhOzkfmVTvPN0+I0iyw3U4B8N0vo9w0Kepb79mtMN2ZTDg1NhezMuo3rjk8pKI61YUNcK3vGJBkGzap77TxgxLDxQlhMImOG69l4pnHmQTJMMzPvYwJHJjyoI6kBxa4Fm0teOwArNsJtR6TXq8dQbU2t5vTrGTfC3Nbx3WqdYa7uueZ/ZCNADcgKcOAX1bw5a9ovQ2BOold1taENMbIyvp7gS52YAosRM76/qJ7ptAdSNoKC0o20ThBcrXi0iDINteW+x/k2QkkpirKP3ruFoue016TwLfVPKqh8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VMdXFSQo0EraiqaJTRWYu+ETFzb4LyO21zO6SxW27+M=;
 b=SjrPXaH03g85DfjsjzIyh2u1dbYdBztDBb+RxN6crdp6CKzBSW5v1JksqWLbjS13tX0H8pu5uKYsd4fUIvTSq6gxrv5R6xYx7V0V6NwWaEwCZZpOsOcGlRBaIPuIvAbuGHlJW2pq7aoy9Xip8WyZCJAiIiyxB2smzfmPfPSa0kQ5Yua66WnZDpFgVsQim70Do30nZD5Ay3kXqp3nR8XMCMEq8LZElsoAePRwceN4/nkwloKepWpMNdObPX8GIhd+LGubwZ5cWbvfpDLvjbMXsY8v0GikAw7vzF8cyqKlozIub5Itqfxj/gdatsHehiN5VwUEoat3kDd4TZVMhM7gFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by SA2PR11MB5129.namprd11.prod.outlook.com
 (2603:10b6:806:11f::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:39:56 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 10:39:56 +0000
Date: Tue, 15 Dec 2026 02:39:54 -0800
From: Peter Fang <peter.fang@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "kas@kernel.org" <kas@kernel.org>, "seanjc@google.com"
	<seanjc@google.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <ayEY-v6AV-wcQLSi@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
 <axpJJm3BxXQGbWhD@intel.com>
 <ax+0Qh8uHvCa8aUy@yilunxu-OptiPlex-7050>
 <ayB_cbexLHjCvL23@intel.com>
 <ayEIwXWWTfjVweLx@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayEIwXWWTfjVweLx@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SJ2PR07CA0007.namprd07.prod.outlook.com
 (2603:10b6:a03:505::12) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|SA2PR11MB5129:EE_
X-MS-Office365-Filtering-Correlation-Id: 06877ec7-aa12-425e-66b8-08df5a97c2e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|18002099003|22082099003|10067099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|261102123227099003|261102124527099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ZdS5TKydkDGi7isHMGu0fQ05FF5timdzIrqcAOqiXcaAJBOp5+jaZeBxPcdJD3sKZ6i9CrR89bMWCbwvqNlwjPz25aI6d1+CLkFXsqJZyMSoXiFmwlebiJQvaKEdi7Vt9sVlyW71EPG48pfLEeMfH+1alwG9MNHYPp8qES1jPSaIJFbLHvPgH1X+mkIYtV0aomxI5lgf1qbz37F2crLW32bgvHkzAaGDku7bhwNO/6mSamJ4k9uE2HPyDKuOn4oXx+uxE7F6CzGtdglH2gQ978sXeoodG79TzQN43qcYgdZmweFUomeO8kf/bk78hQoKvJ3YLUBTxnCmVNBoiHeXQ+mWqw639p0WLwg8Bc90fJmvVuRHMi1JDLJtwlI0/J9CSFnrNamxx2Jaxd7syqSk3Fn/GQ2koT4wEOSPrmrZIhyF2lK9Y3Mjrn4UwVYh+J3PfE1hFXdmNaQAT+7NMKAB32yio50STMhfE2a8qog9cb0cdmeCI/BOBBwjyAp/7ssD3c2JlnktMSc0XXaRrfn460W0LxP7gsez/YE9et4ERCVr5TBLCun68MwXjJjCEjCkTaXR6KuFCHbA9ghxyYzxrl9ATSpQQssFuycx2xnV+KQBU3++LiWEPnJlg2rHvlJoTIJNs1tIAE/LHKVYDdqlSKnogP8i94axTb/SPG2yg1s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261102123227099003)(261102124527099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xPdZ7SKSzN/cInWRY3tfyAgzQEv/biHG5/hGsvvMie2AJo/NKKWymn2P9Yoh?=
 =?us-ascii?Q?jfmQ1M5ezGQbuMiAoxpIoFMgfNXsEzxklUivIjgqCeprC8vxP2cF118u7Ml3?=
 =?us-ascii?Q?Lhz6bwP4NEr1YYnUakYKruc+hxJCQtQSAfvXVKTH3pxe/V0ibVcIChht2g7Q?=
 =?us-ascii?Q?4P6Hwtf9t2gL3sm+pLoF/ShxvKRdH5WNLBTYCbMWj7068hOjG7nyfn0CTqs5?=
 =?us-ascii?Q?YSZ+swwSR0VzPKDGjS39N00JulqKc+C82FasuqQWh+hbbMDCbhEAFOYvOQgy?=
 =?us-ascii?Q?aY+J14jtzMzrI0ITpyNyO5j3yhRhQI2W5kLBLyiJH2PqJCrpXAKZUHsdT2nH?=
 =?us-ascii?Q?TPkSlJq8I4tO0+dJvsYWfLHt4CqqsCxToMiBk+rK+3qyAK7hjCJWQVTd+uut?=
 =?us-ascii?Q?xdBgHl8py97kqu6AnR8MYXl52cf+lpmTgXxWmu5HjqWa5jUPJ2eG2j8DpYoq?=
 =?us-ascii?Q?UPmLJlriu99uGv14MGFAmzI/XNC6q7zsdwWYmmdd9WuSF2TRBRH6xlK1Sqpz?=
 =?us-ascii?Q?RIkolUbIEIFcNqAk6LkSjrlrsiOgipuXyJNArzpcRpbzlo12ZjBHlFRsSABP?=
 =?us-ascii?Q?Unmt4lLpRTEIE2McScG914J+TdLpQFrO7Y8IhT7IFTkstOQi30kwd1twN3dg?=
 =?us-ascii?Q?OR76mPGaaVBY1I2JSYsjDW6+Kv9Y7poWGO5Wjiu69BXkKZ6gks6SUH1Pmux1?=
 =?us-ascii?Q?JHijbmI5fMw4ClyLLJxYXPZGXgEvhDESKaqJkdUCtbsf3pPRQGxZD2Gitf0T?=
 =?us-ascii?Q?sg/jt9ke0IBaBqGrIjAukg/lcbQCmQw5i6l9yETGuXEYT5qU6oCRTIxjojpk?=
 =?us-ascii?Q?daxKle0hSFOtK/L2jQ8B66JTjBkoypPIVkeg7hrYntnYNfQKrM4e9xTJYdrZ?=
 =?us-ascii?Q?pkw0kUzEZank+MT4HLn/qZx64TpOcrzR/OYgV0gAntembCkF8qrviqbvyulO?=
 =?us-ascii?Q?mOxNuaSjElBYnJQak/7oUb4MB6rf2DsphweTxYbqquz2rCHSSChLEauzX+uB?=
 =?us-ascii?Q?S22nuOItGPWPngQNDwYuCx/lFwpfmGBOkSuis2W24lj1XTHrHS3R65ra6t7r?=
 =?us-ascii?Q?S3N9LvTOMYEukE83ywurhJLmuaQJV8gRyYUkuGOUvjNXSBgAxQxHF5WsJEiI?=
 =?us-ascii?Q?Md9Ma+aEalmK3G+B8VRAr2pamRrQb7IKSfT949Pk7IjfX/wWEMAr6kowmTZQ?=
 =?us-ascii?Q?LPc++fSc/yRXsitNG3nDsiyrjpxEg/0mOtXPwJcvYEE/DD3HUnLUvmRT8Ws0?=
 =?us-ascii?Q?GhOaUnrh9q97DNkH8U4brWiVy9iwHLQMS/lKksYovpj/uBqCenjc675Dp5GI?=
 =?us-ascii?Q?03J1K0OUX7vMMlCekVtkpqSHlkpXVioLxWUnIs7oZfidzO4nkOEETABR4ezt?=
 =?us-ascii?Q?juUP2v52N6SqgrlB0LuIcCx7KBFchrJqbVYR4zgVN1HUGvAEhVPFkojHsxsP?=
 =?us-ascii?Q?qNLBNn/JgP7Fh1489O+bqwY9ibVgqMlRn8SDnRpvYrtK3ecYIMquPptGIsdv?=
 =?us-ascii?Q?/ICeBVMNyXhdzjmcRTc9KewQQRV/WjEorEjAVThUHSqQeQUR53iDJ9bqmIwF?=
 =?us-ascii?Q?TrhtgdAEz7fxud7kxJNG7rW2hfb2HSs48tLPNWgKophmwYqwX/Bgcnqmoey+?=
 =?us-ascii?Q?Q346Ltrq4lWAYlqCeSOLFzr4MhMbLvQgKcqB+6tD0LHIaAYK4n0JeRZeNu+e?=
 =?us-ascii?Q?USiszgDOq3qXmLsEI+2O7bgO69Hp3Dd12kim89ESbH5tRcKPztIFRlxOioHZ?=
 =?us-ascii?Q?pZsYpJ9uaw=3D=3D?=
X-Exchange-RoutingPolicyChecked: KDW/3scN0UyGxbwnwTEOKPlY1K+rQHz2x/EKQCx1ePpa5S4leohcWSC2v8crq6praXuehB2SHJsD7zmZU0ewSzS0mLGu+rhB8myVDPnprUZS41GevfAqDJyy4WhOlQJsfBlN3c9l8YuLIieNrSP8ep/KiHafzrHjbM2NEcLrHOfqjdlKovftbhW/amYKrXU1ONvta1cRjmwxJC/0qctyXtmOCXQ8vGtoAUxdViVOmf40Yxk+uaIM3MqsTgv9coE+54jgVA0XCSRXokt7VZgI/2OtXWM86/yVr4BrFqhYsxyQfXzUm+25/mJj/zVuEqJ113+rQHkSAluHdvZ9f/B+HQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 06877ec7-aa12-425e-66b8-08df5a97c2e4
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:39:56.7232
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: twPy2oBVD9tLkoQy098YuDDbGViN+27B73OW4lHsIxBzk2t4VA5Y8QpoVkU7xd6e8bAB7tQh6DNaoS76ophr/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5129
X-OriginatorOrg: intel.com

On Tue, Dec 15, 2026 at 05:30:41PM +0800, Xu Yilun wrote:
> On Mon, Dec 14, 2026 at 03:44:49PM -0800, Peter Fang wrote:
> > On Mon, Dec 14, 2026 at 05:17:54PM +0800, Xu Yilun wrote:
> > > > 
> > > > I think the shape would look something like:
> > > > 
> > > > static __init int init_tdx_module(void)
> > > > {
> > > >         int ret;
> > > > 
> > > >         ret = get_tdx_sys_info(&tdx_sysinfo);
> > > >         if (ret)
> > > >                 return ret;
> > > > 
> > > >         ...
> > > > 
> > > >         ret = init_tdx_module_extensions();
> > > >         if (ret)
> > > >                 goto err_reset_pamts;
> > > > 
> > > >         get_tdx_sys_info_quote(&tdx_sysinfo.quote);
> > > > 
> > > >         pr_info("%lu KB allocated for PAMT\n", tdmrs_count_pamt_kb(&tdx_tdmr_list));
> > > > 
> > > > out_put_tdxmem:
> > > >         ...
> > > > }
> > > > 
> > > > I feel a tad uneasy about this because it leaks a bit of extension
> > > > details into the main init flow.
> > > 
> > > If we don't do that, then we need to expose a dedicated kAPI just like
> > > what tdx_quoting_enabled() is doing.
> > > 
> > > We need to explain why a dedicated kAPI is needed, punting the timing
> > > concern to KVM is not a good one. One reason in my mind is to avoid
> > > misreading the optional metadata (and get 0) when it is not supported,
> > > The reason sounds weak to me, more over it requires all following new
> > > features (e.g. Trusted I/O) work that way.
> > > 
> > > So I lean to let the TDX core cache the metadata.
> > 
> > Yeah I don't disagree. Just expressing my concerns. I haven't thought of
> > a better pattern yet. So not burdening KVM with yet another kAPI sounds
> > good to me.
> > 
> > > 
> > > > The lack of "ret =" is intentional to
> > > > cover modules that don't support quoting.
> > > 
> > > But it escapes the case where the module supports quoting but doesn't
> > > implement the quoting metadata right, which is cared by all other
> > > metadata reading.
> > 
> > Isn't that a TDX module bug though? Does the kernel need to handle it?
> 
> The kernel is already doing it that way for all other metadata, so I
> think if you want a different way, you need justification.

Oh did you mean in init_tdx_module():

        if (tdx_supports_quoting()) {
            ret = get_tdx_sys_info_quote(&tdx_sysinfo.quote);
            if (ret)
                goto err_reset_pamts;
        }

And this follows existing patterns?

> 
