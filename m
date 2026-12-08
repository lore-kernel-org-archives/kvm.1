Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750793;
	b=EqEFoHJOrqJrjtl8voTgp365fBLyMJIHcObwq6zXeG0pE1nEKgHaULOGwRbCxZORMOas
	 XimiwaHKT9q9MWS9ShnmR6A1X8IU1XWFfRh+h/JKj4AkXK2aVkzYmQ1c3b1lLgLwrJYhR
	 oyTQNwvng4fZInD51ZGaELeMMDofqPMZ0d3gsU1KFROmvdqmymPKXPyeIbtOTxKTzhfHG
	 ThRHabno2lfhdyjnrQj161KY/71rG2si0NJZ6KJpHCOSuEZbFP+UycM96FDnVWrfFMjDK
	 wfePDxYb0JKclNvfKGAKhxHNqv3qqXDtqehgsPiDu3eTk4h8CkWUxKBqnOlcWDkv2HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750793;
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
	bh=hzjp5IbC5FR7g0XHX55oGXQm3Jy3BMkqOKPXnIDmFXU=;
	b=O0DJ1IT+CylfVs1bjuJCzo3XQFE2TKj/BWfEfbxx1rsSPLqdE1tAT9sQGADfp5anuAZo
	 nBR0d+3F/nKC7VSC1mevXnTnduCdvCrkG6g8hDMaUE2vUlI2DbABk5sB6pIq6T0hV428L
	 oMRNf7zzwRTB3FWg5kbHc+/FC1MI7p6mZWpCc+J4RML9BrBxX0B0zrANX2HXFqoDuOt9/
	 +W3JBeUm7dJwe/yg2T5+MibuYus18mWdP0v2SXBehDDXDT4aDR8pyBvRxOAhg6wHU7lHR
	 Qgky3CTkOEsY34rfyz8jzXJhagbCsWr2h9+paKUVPpB6z8sRLFrZeTTAHEwn75qMaQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0uXimen;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F97606A31D;
	Tue,  8 Dec 2026 17:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0uXimen
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796750793; x=1828286793;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=hzjp5IbC5FR7g0XHX55oGXQm3Jy3BMkqOKPXnIDmFXU=;
  b=P0uXimenJWV6RvQzhyoU7+CdYfJJesnpoe8IPkRTdnFgtCisXAb3jzDa
   nlmgSqCD0lVMyuC5AOSd2I8DocJBVUhKEd4SiSLDArIpT1my1aUZHJBNs
   ZPlTAq+ZS/Dtb35R+shPIpU7WCtZ8h28Og2SsEEwl9BrhaLC2oYf2fN3D
   2DSkIKRr60jSiLLb7b0kDjN8oWFviACHmoBu7xDBVAi2OBd7ANf5aA+Aj
   0LsbztuNjz2WcP6UmwdjYkZ6QlhJOxtzJuW8ypGg61hOwLXF3PEVE8ZUP
   ZV5pV1ZQ3dfaPbne2qGfXfYHXaF5E1dZKmrIjzWu7moYXfB3yGfCvRZuK
   g==;
X-CSE-ConnectionGUID: Quprr3FjR8+ulLNfb5L2kQ==
X-CSE-MsgGUID: wx+bDFRSTbiLSvQINo2bug==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5591891"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5591891"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:26:32 -0800
X-CSE-ConnectionGUID: BhchrWRERrCBtTA1x1bGMQ==
X-CSE-MsgGUID: U+naRqdqQ7eYGhgrFtw/cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15338429"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:26:32 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:26:30 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 09:26:30 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.51) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:26:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lefJaYdDWoGAGDVakW/dw9QJ6y+CMKYIKoHAND3My5eNw8VYxMZllbQbI6J3zJnWca+BtDdP670w1q/z5m7+s7To+NkeHwiSWELEIA15c0NsiRhJ3/3jHOm56mCO76e862lyfIFUrxRBthsF8O3CC553vnWdwOlAF8B8O9l2tY3bcd8z6q8jE0BXQMOVvB1XXkJbVXCalLSKti0K3AjoBhyHHD4XwLFIOMxOBVNjKj7Kwlx+6mkKbs43UP4NjTlpIzkAXQM9aRq2/QyLqZpRsoFrpj6mESqrab0onF5IONClYMMVzL0/MZuKIUOWMkS/uzYrBFP62jt3ddgpTbqeow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hzjp5IbC5FR7g0XHX55oGXQm3Jy3BMkqOKPXnIDmFXU=;
 b=l36s9L9QmfQqMTGe6iQ7JplNKK3AT3vTm8nlQy3RTsacsOJrFaw4XPr9Jr09jPSWnXXDzAas1VWZszVQkemMVGaqGpvCxSrdT5ex3QOsLW5ezQh6asUlfFeLnK1+8cRMelcw/kwVauii5YIOjyPDYKsO6F08lIK1cS8EXrCTynmawvnMdG2F9l+EipNVsuBRwnmDKgfNGtpgz8YE0L0aT6YIC93ofyA2R90yk+8hyLUarG2Nl8qdORyv/+36sBylSYQq8p1ZmRnyv4D/8UyjG9X8/rZ+mn1oLlPi3Ir0aNQZmy8Qcq00wD3dBUo9oH4u1bMDDegKgb4t5dRppvwfYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by BL1PR11MB6027.namprd11.prod.outlook.com
 (2603:10b6:208:392::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:26:28 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:26:28 +0000
Date: Tue, 8 Dec 2026 09:26:24 -0800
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
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <axg9wNKRALLGTS9J@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <axe0r5ICpmAG9ILA@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axe0r5ICpmAG9ILA@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SJ0PR05CA0068.namprd05.prod.outlook.com
 (2603:10b6:a03:332::13) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|BL1PR11MB6027:EE_
X-MS-Office365-Filtering-Correlation-Id: e209991c-4ab4-46c3-75b9-08df5550644f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|10067099003|261026121527099003|56012099006|261102130727099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: yyDZhkWEcNBfIVDOqASpxaV67Icp1Pr5GTxyNFarN8b6PwGWgE2ytTpD3U1xZI2o9NCBUyKai/qi5e8J4VG9pCCUVeBvSYS+i4ugCS8WyA0lD+zbUAer25hyVgM9HIufMgOQTKFAgtFfVHhzZARiIxoIIKwcKhXwW6A0nYTMdfLPtTBkf8mtE97woWZmlkb7+Xq6ENEsk+6ySYX3VO4AIxTAnjz++Vd8jFGwXvQgpc/7howaTqkb1jrUDU5t02USx/5d+lDgsZW9vlqZYxvb/AqQCuxgU6xCXvvBn+rQ+3pteR7tIsvWQQGqzuDXHfQ42OpKBtiZUyMRCJVL1ZoQp7eGR+FxTZQD7S9QNL3VfbHYChlc4Ku0QY/22BVt3qwRcvi4a83Sqh1rTVu018PFCDZNtzUwosRv+zc1/CW1gl33GWAZVL7nkg/IMj6H/ay7DYalw7lq75wrIVI3noRX0dU0Wwq0uYcKmYU2wdoz3x7w0l/g7NKraKJelzD4H89EZfcz5m5qOB8WqiNfekQZi5QOtTVLpM8y1aytKSqG9Jo4qmAQ1ogXAq8JUaCNUy+uCYClddM6ZLZnA58VqtxTEvbroxP+wZNBXzKKlpypmsTfCcIQEC6MDLC0t5bsLJAj3y3r3M2SWiLrlX9hlHpJFlRUa+K/HcSJBinuIKh2Tqw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026121527099003)(56012099006)(261102130727099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ltsDqIs8AKmmwOhMYST9385wXwfmheVKQue2WAl8jS2BRfTn8RijyKI1Mhjt?=
 =?us-ascii?Q?4nUOsUMOvHi9bRxHilSzNDQrtpiwlNx8sSre3MzOsmh4oc4e35xSumW+T1Kf?=
 =?us-ascii?Q?7XlPPl+HGXYsrmJlRCqOVtRCXFqJ6FTdrDHMyPSg/7vCreg9YseWhreQU8SB?=
 =?us-ascii?Q?3OMw0auMX55l2Gpk5p4EMalZpAEo+hXDE+d3woiHJD1FcePqRrYgoD5P9/Zm?=
 =?us-ascii?Q?q+F2Ak9tvu/TTMb22ekBd91LHog2/6v3bX17SSLUyzYwSuIxhw858k/W9zX/?=
 =?us-ascii?Q?2kWtlx5vUOab/N2kV7tLOs9QpzfmQ/WkPrtGP7ibECLpBUtJ2jxSXJAJxV4A?=
 =?us-ascii?Q?i4LG8DWzvGopbgJUKRloR+yYMs5GKS9ze2vPHuKDAlSVyAJWKCX/xlPRN/fk?=
 =?us-ascii?Q?Ik5hZpNaWwFJSxL2MhA9G0id6NtChSTV/Bz0YO8YFT2Dci77iLtdteSZMP+4?=
 =?us-ascii?Q?s1efczPkkVEykufMyySezp6wSoDmdNYyQc2cn+fD0osIiXuTp5w8K+mXBseP?=
 =?us-ascii?Q?ZgPv2KLWe35roPMe/U0mXj81XFn6CFsEZjddbykG2ZDv0j9mtWQPZ9oMVJz+?=
 =?us-ascii?Q?FmSAhz0kuGPayqkvDsip/qaLZIFSC/WSrrLz1Ldl3Gr7CGZqayaA2m92cgL9?=
 =?us-ascii?Q?B+GII8te4rrpKWRavk8IOtL5Foc81JTVWsFOXhgoh4iBjCFeFZWLJQlqOf78?=
 =?us-ascii?Q?svO6AbM8Lmx5l/F/s4hg8KBcdN32+BOM/7kUiKqdwXn95FvV0gMfLlsqL4ve?=
 =?us-ascii?Q?fr7yu7+qFIOa755Wwl+IkcajEYk7ti/QCtQTaU+1VIke8j+F3UYoBPFddqst?=
 =?us-ascii?Q?tGJoxFQDy78WIaUPytdbPxd6dRldYWGqFNa+jW1v50BjijNalUtWMQdmcG0X?=
 =?us-ascii?Q?pfz7rxlLQEwZjDJjKdIV7ColbWnKKS9Ds+poffxnqOzCO6LXxQQaAqGn9iXY?=
 =?us-ascii?Q?IVoAD/lE+6S05dErmAgqegeVRsFaWK+VVover2+tvECLoC+FViTLArlfxGfk?=
 =?us-ascii?Q?EVk2p6Af/IMNz2JV1K8re6NBmWDNA7KLDmIzvkO2dV0GA3Hun4S9h4TWnxAp?=
 =?us-ascii?Q?pD/obEgmvbRMk+kggvw9l03cr9eFVzAa0+/DypgniPlEHIO6Sd/TtA5yiW+I?=
 =?us-ascii?Q?86+X+WtM5+l+DKzjulvV4HW4xrx2PgS32wPyV/0x6eyJs9TIQp/z4fGq+TAe?=
 =?us-ascii?Q?JZ+mgZosXkbtC9EP9duuzIkjeNBZ7VkhgqN13fsOapr8ZPZreLuevtCrp/Xy?=
 =?us-ascii?Q?IzVuaahGp455d1dJECKHuibnGiPtYSiaJ+23VCf6grDeZB+P6cO+yFnhB5Fn?=
 =?us-ascii?Q?A6qJQRYAs86bBo8bGXOMJw311lF6oh3BT8+i4sLdk2bHJBt3hKgC5SDK7NfO?=
 =?us-ascii?Q?zSLW8WWGbeg8gM/Rpmuc671+Y1bK0vGYbPA1oli2v3WXPFgNl2AzLxKotCzM?=
 =?us-ascii?Q?wo8aqXn8Gou4ETrUd7ITqHJ98u/Y9FuDXAwUyC4klFKazwQcoGqn+TeImi23?=
 =?us-ascii?Q?fyU1Aufx4UxjWAbH7sc/ZcRxrhoL9A5ijIZFKxpYhr8yWX4KDBP8oCjlQefU?=
 =?us-ascii?Q?VEoBB7/HVLczJY/Kk+QWTNtr1vJaCIF4lVuDUDPyqXWxS431HBDk3qIgRIPk?=
 =?us-ascii?Q?bAPelWlW8dn1RKpe89JVQ14p1MKFU26IRYPY/7jOemdcaG13JMOIG6+7VUW4?=
 =?us-ascii?Q?3H5Hj685YcHphxg/gnSFWh1I3Jd/2YFIlb9tUdyiBNQdCXT98v/qFs9HwFHk?=
 =?us-ascii?Q?aclzW8buPw=3D=3D?=
X-Exchange-RoutingPolicyChecked: dnxNexDhYbILVfKJBM9t3gUaC0EQnGKBkMyPs5d2iq20KX0oZV9YhZHv7xLXpWMqM/XKO6v/VPkcR7k4TPflp8gJDPGooNPKeBLkAMiKlAjx9BX5JaWuZU9h6N0INt4dCgK4pF8IZ/t26ashWed5gmvPoEfa1nUmgV13rOxntKZ3gvfWHnA0qZU7YhepMcyM/EQHud/OpCNxOs3w+DOElptPc0Gb8JWn8aG5eUqXk1wG+cL7K564g5wS+vuAig91vq/XxdP2/snkctuWisur/v5p/J68qvYzTUGOuoFSJnQJPCPzyjdCBy0cEyOQZjcnkiK+fGWCu7VpzDhL1kiVww==
X-MS-Exchange-CrossTenant-Network-Message-Id: e209991c-4ab4-46c3-75b9-08df5550644f
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:26:27.9890
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vnsYLeUIJf/M8mN/HXnYqqT+LScS2U3PRm0rzY3cUtLTdEjf7BaLWcqsYKQ0j2Kvvjz0bZrjubVBNp3ByTBIyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB6027
X-OriginatorOrg: intel.com

On Tue, Dec 08, 2026 at 03:41:35PM +0800, Xu Yilun wrote:
> > +/*
> > + * Read the TDX module's quoting capabilities.
> > + */
> > +bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
> > +			 u16 *num_threads)
> 
> Is the function wierd? The name reads like a supported or not query, but
> it does "Read the TDX module's quoting capabilities".

Good point... How about something like tdx_get_quoting_capabilities()
(since there is already a tdx_get_capabilities() in KVM) that returns an
int?

> 
> And why we need this helper, can't the user just call
> get_tdx_sys_info_quote()?

tdx_global_metadata.c is internal to core TDX, so there needs to be some
type of wrapper around it I think.

> 
> > +{
> > +	struct tdx_sys_info_quote sysinfo_quote;
> > +	int ret;
> > +
> > +	/* All usable add-on features are enabled at TDX init. */
> > +	if (!(get_tdx_usable_addon_features0() & TDX_FEATURES0_QUOTE))
> > +		return false;
> 
> IIUC you want to know if quote is enabled, but previously we use
> 
>   tdx_supports_dynamic_pamt()
>   tdx_supports_runtime_update()
> 
> A difference is that quote is an add-on feature that needs to be
> explicitly enabled. But now we enable all add-on features that kernel &
> the module both support, then the following pattern still works:
> 
>   static inline bool tdx_supports_quote(const struct tdx_sys_info *sysinfo)
>   {
> 	return sysinfo->features.tdx_features0 & TDX_FEATURES0_QUOTE;
>   }
> 
> My preference is, we don't introduce more concepts to TDX feature
> drivers, e.g. supported and enabled, supported but disabled, ...
> 
> And if you want to mutual exclusion with DPAMT:
> 
>   static inline bool tdx_supports_quote(const struct tdx_sys_info *sysinfo)
>   {
> 	if (tdx_supports_dynamic_pamt())
> 		return false;
> 
>         return sysinfo->features.tdx_features0 & TDX_FEATURES0_QUOTE;
>   }

I see. So if I use tdx_get_quoting_capabilities() as the exported
function, would you still prefer that I add tdx_supports_quoting() with
the DPAMT check inside? So something like:

int tdx_get_quoting_capabilities()
{
        if (!tdx_supports_quoting())
                return -ENODEV;
        ...

        return 0;
}

Or just inline it into this function since there's only one user?

> 
> Thanks.
> 
