Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959628;
	b=fHQiJ59Nnz0fS9X9E0e1J/XbhtKlPjzXG3ZEKuhf69DW0A4SDYvEdrptxn7IaQXYaj84
	 ePfdksUIomm0J3oB/mFye4eaNNRbcGdYQKlKOBT5nqtK/As4MzhdlzZ62dUKjJcwMrt3q
	 c82C3fsMuVO0YmgkoaZXWWhJjJdTm7wR1FFki5Rlr+rKCAQY1dzbZLOj0KJCUI7qknp6/
	 sLTlXAGbxfAtT48Ams0AV+jcnE3pdvoH6kVWu25QUfHaiBWLO//OLX2f+zu4hjXqKE9w4
	 t82AyKaCDPONwQ6acRUJZ+awBZh21Kx1n6EY3PvwethiuzMvrz3n2V3TFoIKTp0Ebug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959628;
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
	bh=W9FYZMz2bgbGJrUJKl4S2d4TR/9Eve10j8J52YpPKAE=;
	b=uy85Q6s0tfjfEid9VPeANX0FV053mK8zh307LoBcO9xzEz1U5xq6J0h/aqx45iHPwNbN
	 8qP7XkZOdAomshivQ86U/+LLHQGlWfUkFa2OedUdL4Yr3wiCkOVXcjDnEXdYZ8sKGmtVF
	 auz1PNidoEA68BkfgHmQHHJYpnvcAiUu7jYRM0I54OxXDsqvmWS/6NlQ4rKoWEHT6cVrg
	 ZWlJ8YNvg7fVCBzBaTr6XIlD+rlBPTnc+/Q5AsE0kL6BIAHOn1XwhrPA+q8WO5odYV3QJ
	 clnORAFUZ6BkWGfMvT8FjMHEMdOPahRAA5rHiuPlQIK+qnA7+oelan1ghQZwf476xUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ld7BxMkN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788D5606A330;
	Fri, 11 Dec 2026 03:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788D5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ld7BxMkN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959627; x=1828495627;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=u9E4wa7hGN5pRMlAX30biZuMSH2zE493QVG4qHTgK2A=;
  b=ld7BxMkN8btAvT5G7BKbJDunzzrHxanvjxhw/8ssT5mQeCG1a5pGCxcv
   pPrIZmjk7jjkOop7MPolNIJHc+Y5Cf0F8+YLM6kkR1XR7h28Yk+LyHVaG
   qUMbW6M8E+7+R7hBk12vpDVJiWwFIbD8NoPls9zmnzgAlNNpO6BwtdstF
   FZ/+RmM+vMYqw94GIpR9ktBR78w5tBn2+fH6ZzdkYFZRb8EpFwivIef85
   M2H2QDSr6RjIM5jJ8Ank3YdOIxDwneFK33Sty0UALnuhK6zT8sB9QN7Kx
   v7epZDC8iIt24IYnWX7N3wlqoee4ocTzgCRWiHO4wIJYKVEM3YnqrBc60
   Q==;
X-CSE-ConnectionGUID: WFM6fIozS02eAVTsu73G0Q==
X-CSE-MsgGUID: 9MHxuw8GQo64lWNAWtLX+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="100688"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="100688"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:27:07 -0800
X-CSE-ConnectionGUID: 6Al+YcWbSvCywBoaRumitg==
X-CSE-MsgGUID: b6QrCkWUQFylxmrG11BCYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15550952"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:27:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:27:06 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:27:06 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.69) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:27:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PCBlYQqZec+jNS+AhdBjyStIWZhArQDKmXeEW5kUVnftRw9afgnVPJ9yVDYYMv0HG4o7e+/qB5fLVmb4i8Ud8jx9RovxvUs8Zk0anh4Ei9sHPQcVyoX47NWmwpTxYMsxAn+/ByKDjmDjzFpWRT/DKvksJ347R8zdP65q+k+KvV5+OnInWxExGSbpoGenwdwTorJwqSYm69ZqjZHwa+xve846Lwe3LFnkcnd+BUXh1FOyqOxLEOb7DN/VARKR2rFmj42yTlE9TEWopMhQ/dUiL4sMXEOCinVJVYGSNkYh5/jOFY5sZ0lC3is4MWk/33XPaiTZ3yeWJ0zGC3eHXpFIJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W9FYZMz2bgbGJrUJKl4S2d4TR/9Eve10j8J52YpPKAE=;
 b=ia7rwrNEm7dsbdiJ9yE2VUgCJWf8bT58UJCKEeOf7jAS7fxHxpkV0cJy2jWldkcXy49ZCGJIzIJfw+wd25/1rzfBivkwJ4k1It6kOGZs9YaVMVbPsR7f8dTlkkhJrcuSNyBZrUY/K41ZY8gWqwVRKkzBhltliA0nhM+5JspvEpAS//43qaRXMlEq5fzkPO1HpSNk6lVRD7iKLMjG0JCbHs4psdR54/Ubqotktuf8GNTNBUy68U/Y//ypHKGUuC8RjxvPqaHUrE7tQTp5yWT0ucqVFv0MQTmGwZqgzy7y80VI002TLr19FmvDbINOfiUjE8J/eO0HxSsXCyTWDdAAyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH8PR11MB6877.namprd11.prod.outlook.com
 (2603:10b6:510:22b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 03:27:00 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:27:00 +0000
Date: Thu, 10 Dec 2026 19:26:57 -0800
From: Peter Fang <peter.fang@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Jason Gunthorpe <jgg@nvidia.com>, Tony Lindgren
	<tony.lindgren@linux.intel.com>, Chao Gao <chao.gao@intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <axttgROKUMxHzECu@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SJ0PR13CA0110.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::25) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH8PR11MB6877:EE_
X-MS-Office365-Filtering-Correlation-Id: 352da316-e754-49a1-1e75-08df57369e41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|22082099003|18002099003|261026121527099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261028144727099003|261026140227099003|261102123227099003|11063799006|56012099006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info: R6riVQq5geyMu3NbgEizLzCwaFw/r3A7VFRFbfrTnmFpTb6hFDYldp1bS5R/zlYbF54RylxjiTxChbZQH/Mja8FYIYmZ3PpEzlyoy8Wn9dJPVCHBqbvb13FbuWetUYGnJoXw7QEJ1FmgaeuwBPvSMVXdy4/qHVQiu32l5/AHHz+CjVwzNneQFmMIGpUgwPfss2Ov6FQczjTlB9QSpWss20A8QVlBajGR64xoQRyTUZIvQUmbjWhIm8zp1Cqb/s1PIyqIvHl6cO97H3tVcN8MhrlgYHydNwUdKgq7N4gfnhNFLGiRqEnW46TgNnH/VRLVoWOxw37LjCUZhAMNypouL1C/m0tcXNNZrmjbsqGH9IESEBbDe+lrT3Rln4+xdXqHsIgWs3tBlmjS8y+p5K+ZP+DwK23q4ZbIamBxWN4vvvNIluZvCw4xPpISXLxK4VZ/2LAoXNgNbPqB9vwjCVTrj9U9e3L9njaWFiRmPurLRK0kbjRQyJ0V/dK18tYi/y0qnj9duV5iaqsQ0B3FoiyeHLXq25LH4ALvYBtr1vsFJ/7Ka/+KYZ+AzorcKFGZ11FtIT3TkrHNzT97+YykGVkTCZISRNq/t2DtwPvNpE71GOWdzLKZhv/8yk6GWrXMhK3nKQVvjXu3t2ZJzY7kalthZLDDNC/R1/t9N7la00lac7s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(22082099003)(18002099003)(261026121527099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uvqvsqPuVtCRmwMu/wdrmVHVBHsVv2uJ4VKwRQrbKiVFlskdPdXcdGarjsXv?=
 =?us-ascii?Q?mqb+J4fVorrCYz7VUxW1yvWNEt3g7hMtrURByywrtTLBNI6qdnvbP6VJJBLw?=
 =?us-ascii?Q?uTNsQM0O77Imsn1B8On5V8XSMKZB5qzxf84tdPv7XOA9G6wfqRQWJyc+UN6Q?=
 =?us-ascii?Q?3tydFUn6gkJwObkpXN9natVbwuyjLD6U6cBwocXSOXMO8lCLmVuAPHIvhgdE?=
 =?us-ascii?Q?Eyb2amJG+vrUuNdic1pyRrjKWjjadpqykEYqjO005kVRTWpsK2750XUo+p8G?=
 =?us-ascii?Q?X6xrKih9SomIQ/WCYeqMcqQntaDQT5iuVxHGr5Ed0PrMPhAXT/TeaohzeFw9?=
 =?us-ascii?Q?McVvxIPfg8ncZofmPrbfbM2BngKkzr30SFoOkW8TQJBechVPg83f3mGwolak?=
 =?us-ascii?Q?TYZE/UsVnPpwEKOlToJqWPSiXxRZqI1glQQs3tj/JqybVbmXkZmquZnVz56T?=
 =?us-ascii?Q?xEu/kVUarnXAMIh9abD2AaN90rAYCDDUJV8S3jZhS8kVRVE8bcBS2iwnIWBx?=
 =?us-ascii?Q?23Min7sN5TWynVrREuzxPHNjUPaO3fIfcW0lGNldz1V06wDj67UFCKywHE+y?=
 =?us-ascii?Q?vaftK+cZQxNoXK8Z5EgWPzvLMCUY/Fm3eKur6ddsz3rBHg58NZH2UcXFjXxK?=
 =?us-ascii?Q?vxazmUc+bhCdgkvmAmsHwEnGjz2A3a1Xz2j88IaMGoUSBp6Sd4MmYjeN22sz?=
 =?us-ascii?Q?EVzVX316qW4WKS13pz8CEJho9V5cHSB8kq7Gt3lO0hF1DEVlU6JlhQzOaqYp?=
 =?us-ascii?Q?HvyV9qZ/9hWFUqYEdsbqwXFB1yd6JpKubIGfLeS3zq8lZrpvV4/lOnivnNIl?=
 =?us-ascii?Q?ncecI6jvjoN4V8XUEuagQ73gt5m9ZGtZiwiocf4/xV49qdiBZctUEtOE2tbr?=
 =?us-ascii?Q?Acv/DJMlF8LafvMD5g1GSNvOSkiVSuqB1F6E1Mzb5baF3clguH9pMY7yfo9T?=
 =?us-ascii?Q?mk+SYrfvgloQuqd/TSGtUX3S0WvcTNhHH/RE+2PMYqXzrvWajZOhpc9ekj3+?=
 =?us-ascii?Q?fjdfoEEakEJUTwYSYou0CJSJNhY9KJbqCEKhiYs9w9ZYRorgI2D2MzUvaqmu?=
 =?us-ascii?Q?q6VG3TmyP4LkFHU/GSdpvboFbTOVWHFDYtfGO/kDfigJctYC04ErsY+00lNe?=
 =?us-ascii?Q?Y+b85zieG/r7KENno9T/1fXxK8RT5X4S1/zLwuXsOWXtr4/BWGTfdN5wMfi+?=
 =?us-ascii?Q?4kAR4ulFhLFnAEqAjyYQEdRHeMHQ0U4vpnveNiR+1XFDJDvLXVrg/kL3vLlE?=
 =?us-ascii?Q?ZSOKn6ZucPpBiTcAqFUt9iSMTuGyIQeeUckEtURM3Z1JoYyaN/xSljyvUXAq?=
 =?us-ascii?Q?o5Rb2N5xlqt0lQoWddvh5u8t2jybbhijJz5q/f8Yj+q5AAa0pRa3TFCPIzcF?=
 =?us-ascii?Q?RatuAFC7wuhMqRQx39wcJvT76mvpIRUPzUqC9+Wy80yZBtmlo2aRFxSYamgc?=
 =?us-ascii?Q?rWCXpnOOp5SsRq67rm3nWXeFi/ENzk8ijWJ1YylJqYU7WJgxN5KxjFAk9DGd?=
 =?us-ascii?Q?MF3+Aeb+Ryrd9A551AM4PucRVISMmbNl2KdpFyDjhcc2ichLhhY23Xdtj75U?=
 =?us-ascii?Q?G6xEebfeajkqQiqJS84NtvVzx1Y12NNAuKvTQ/p3wLhr2kIJo/9h+v9ETQ6f?=
 =?us-ascii?Q?QSRR7WWu2rOqnGiv3I8qT7h1mkHiiCv6KuWHvN3y4lNnSUCPDbCsVI5yio8d?=
 =?us-ascii?Q?984GaasE3nTVA5C6UG4IuYE/BlPMtKK5B4at11hlqjuHkurR4/Bv1Dlzr3GL?=
 =?us-ascii?Q?UXSDeoX57g=3D=3D?=
X-Exchange-RoutingPolicyChecked: Gns6YmU8TCeqdGf1BeRX4Az/JRT0PCMjjUkwQZY2dEx8y0V/pE9HeiR6pYGhvFr1VbJ17RS0t/6M40YX9ff/acYOjoDJa2JBaq7BoBIN2XJLM6qbFutuGLFoxqcu4EWS8LbvnjjEyxAgMSl9kqRdWq1Ngj0ibO0p2amDaIaDTC7z9dCPKZPgLl2jhcCdJX6lUoyQJc/A35FqUllfnOfyShiN9pdnGMzeG4gyorF6yrXNrNyBwRSFe8MmY+cOK8DaYXx8VoR+D8X51LPezvkBFRxkqanILCgdigxzieZmrhTPWN7ilrqyA4u3zsacGAMNfl7uUvTMZ7RGnDxPnwBRgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 352da316-e754-49a1-1e75-08df57369e41
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:27:00.5896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b9Y7bPXTrbO2Ur/qQknnRcfvFucabGJiUNZN7hakrrqLqCxzRlORwrFyztZPPH1M3wt38zLEZoIqJ9PCezBYRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6877
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 12:26:07AM +0800, Xu Yilun wrote:
> > > 
> > > Why does the TDX module expect the host to provide the session_id, and
> > > given that the host just picks an arbitrary value and frees it anyway,
> > > what's the point of needing/choosing the argument?
> > 
> > My mental model is that sessions are a global resource in the TDX
> > module, and the session ID points to a slot inside the module. We
> > actually discussed having the module allocate states internally or
> > having the guest provide state pages in the TDG thread [1]. But now we
> > are returning to the host-based approach so the kernel does the session
> > allocation. In theory you could have more than one session per TD but
> > it's not a common case.
> 
> The changelog says the kernel only allow one Quote request per TD at a
> time. So I'm wondering if we really need a dedicate ida to manage the
> session_id. Why not leverage some existing TD identifier? kvm_tdx->hkid?

Hmm... That was an effort to protect the uABI so that a greedy TD
wouldn't be able to make other TDs wait. For example a userspace VMM
could in theory flood the kernel with quoting ioctls (even if there is
no guest vCPU asking for a quote). So to me it feels more like an
implementation choice. Using kvm_tdx->hkid (or any per-TD identifier) is
an interesting idea. I think the tradeoff is that it puts a new
restriction in the quoting architecture. But there is no hard security
requirement for a TD to only get one quote at a time (even though it's a
common design choice).

> 
