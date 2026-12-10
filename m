Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864144;
	b=H9SbaIKTu9/rG5zPHbDqgX02vjoXmiYWsE77gS1XqNP0O23iCY7AQy+oWMSCSW2aWWiV
	 8252quahp96SJ3B1j8ljWq/jx+aEwC/JIyj1px4MVo9VhiLZd/3k+uOhFYogGWP70iYIl
	 gM2bacjOvpUUSKDf73/95Z/70a7g/nNyctWs/JEIe3wSFBAsOlxc90ER+V3etY69FETq2
	 m8ewZOpyhi2yJP0NhA6VQt8b0xZVbr1sHBCAfHkyiOYeuZuZJV0eZVpdV+1sfxCQdTXF8
	 fmykXJt/jjaNrJ5Mrtyy/7cY10drjfKdevg2+ny7pdUhQwuQlypbGQUz8mpcphSVziQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864144;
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
	bh=IElr9gvdEEza+zDrNvKn/Wzv3+e6JTxJHeT9LGfuJvc=;
	b=wL4hnnXzYkxaSKDIxiLdacoHfnExvBKmb6Q+mNUcG7HMKROTzIMXUsSKf12HFyug366h
	 rRxMxZJ+TdUOYG04TsBmAv0HMXra1hqYuOmNA+rEEUtJvkBEMxAPVuR7lM9/VG/Yt3yqX
	 B7wCcH90K4QmEOhXiVEATC8caPbFPE9CYe1FziYFwV5U8+OHxWtKtkEpt5zdb1tDYlwwl
	 0/N76Mullftw2HYF/5t26Sigz44RmCv2+jkGAwaOX0PCSHDqG2f9CkK2uNnKAbFUgOsbL
	 3YIKdztFjiwkfkou62kaKiJa3pjOjCOW72u7mp0PBoU1zljqQpLt4lctJ4IMnPgRYrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=far2krer;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25D8606A31A;
	Thu, 10 Dec 2026 00:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=far2krer
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796864144; x=1828400144;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=IElr9gvdEEza+zDrNvKn/Wzv3+e6JTxJHeT9LGfuJvc=;
  b=far2krere1jOyQdV2GDmVLhJLkgfkTvxIvlDBWaTtDs8tImbPxld7JBo
   y/TW5B0fZmy6mf24eP9plaXn6ZmWaPYlg407ylqs3OUfVHtqTYaAlJH6q
   b3KE8NsZda1yeERDuCyj0j9TJvEUsUjYGq/eAgIVqz4r53w8hFB1SwGu/
   UwByHiWDLOyUYGYjyWMV9GqnaegsAQlrXxvcZL1h48ovahhDmMjd+1tMy
   ZwP+p4fAqziKNDGOmjMixvJNo1WKiYoR/LLBLMD1KhsNmPPl868zi1Xgm
   dH8hLpnxZa/06HZ6Amuw84i8RfcJ7onO3ATeS0RxgjN/5QfKjIa6VND/A
   Q==;
X-CSE-ConnectionGUID: /j5rodA6Tx2TyImSECERFQ==
X-CSE-MsgGUID: 5H6yyrDRStiPUig1TGPj3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5774542"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5774542"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:55:43 -0800
X-CSE-ConnectionGUID: 8D11+tOkSh+XceI+oO3e1g==
X-CSE-MsgGUID: AhNSx7d6QDC3oUauebIEuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17076131"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:55:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 16:55:41 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 16:55:41 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.2) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 16:55:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QCNLTfDJ6CPB6MqA9sXqwvCM4iK2+S+153o118Iqf92C5h/s+qGQmX7ZxH4zZAfBAkd0ZPhIPWI17ljF4jLl2UkmPsrJa1J1N0+3qUil+LXdtNpxhw6pSi3vbvzzU+OxR0qfZ2INLUqR8b5ISzs5VdJjCip+CfZc+t2il5m8W/U11aqaJfzUugsVHixXPET5KGbXqJDRrG02Y7pZzkUItGrvTUR7OaN/xdnyclGsGnfVO9LKJZ4+4aBYei3BTF3Hnvnqepq6RrlTvtFFiN8fAaAegrPIN3L9yq0bL+j45Iv7k4qXZf8EuFXWNZd7A1FYm1/F+YUdrvzbXgpsxIaZGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IElr9gvdEEza+zDrNvKn/Wzv3+e6JTxJHeT9LGfuJvc=;
 b=TPpxAI9FO7WPzrYYobALDkPDkojHZTc7tsApQmK9vm6zu/6X2yTm/jLbJjHIO4mjPITm3qR0ba9pgYLc7PpMJLbnqgurtsld/5tZ6+5pL2nz7FcEE7aAZyoY+jSXtIPLAob7MKOBK4RAacCkI0dYXGxVxRbZ9cCOc/cTy1Y1jF//E8lbnagQ5bHKLBeXMsGtVR0UCtxiILoMJZiXOR4F6os145eKi4JC1Q51uE2rL9KYtx6/X11m9tA7jDiUoUQd5WQfnH3r+2mNUYBxzOnbppdDo6KPmmCkjFzvxYcxliPPL/xpCgPiby/5aZhm4/mEQddPoYdGXtJ27QYXR8SN8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by MW4PR11MB7054.namprd11.prod.outlook.com
 (2603:10b6:303:219::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 00:55:39 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 00:55:39 +0000
Date: Wed, 9 Dec 2026 16:55:36 -0800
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
Message-ID: <axn4iLeDdKZU2meJ@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <4278bd1e-53b5-4acb-8c49-b6788f7696ea@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4278bd1e-53b5-4acb-8c49-b6788f7696ea@suse.com>
X-ClientProxiedBy: SJ0PR13CA0060.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::35) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|MW4PR11MB7054:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a1b8a9e-8ec5-401a-aa66-08df56584ed1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|1800799024|366016|376014|5023799004|4143699003|11063799006|10067099003|22082099003|18002099003|261021121427099003|261026121527099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info: MAE38envzgtWcHfwXDbqu0xWiHk0SKQH0tF6CdBRd7UrVOo/pGAn745WVe1Tn+iWEsyqodDekgDmsrjW0rnMSW4Ep75ev1cyftuIUmD7RZGKeqk67EQQJ0IKExWbierV4JXpNrEMl538oYZVFa2bj/PJufCat5A1hpfUgmoG+uFT4jABRghL+YGP5yYOT//POqqoOJbbRLryK4+6klR/k+wjb13FKoqYeGH5d5m9zRwj/BDVODIdP4bRjtxdRLR5GhZoVpg7ZkL+4ISjJufs2fC8CawrBmPqDzInzHEvl47iD1chDmL1Jt6bYm72ICWrStIXcICHg8MXRo84ERV17UWKHUA+T7Xcvmjm9fR0EqdhebI1x5vqYwAaJ8pZ9PqOmTH+GW6wYOJmK4+ZXY3wg82KB8+LA8usGuf1jJkMxEzix8/ZI/XOzw3rmTji616ZnraEFvPQCZj33MgmyNrsUNRKAajYUePYZpABKOMAEcC2VGkkyjdnpK1Qwvwgvbs8TsiTvAIJhdqcsxlV1LGjCzwonm/MOBPvWXzao4eFUK4uAqarpYZBNejrCwY8DLbHDK5Hxk8o/QIjdTKIYK3Fv7/c+z5pZOb/D9IWkvrfp70Eh7FkMd2JZiG51YPr+ozstM26tUm37hV9mu9WIdQbrW0pK7GczXOst/d3+aTfuC4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(1800799024)(366016)(376014)(5023799004)(4143699003)(11063799006)(10067099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xRFpHpJALbXNipsmXmu5wYM8ANrvVOyNeK2AKADREYGrocvPY/BkJxF6q6h7?=
 =?us-ascii?Q?vouMxbRXZ4qe9mnFb1VJDJg6P/FNAqIGTxSKLyWSw+Cnb6LIw7lEl+cG/s9+?=
 =?us-ascii?Q?ugpBbNkxnKcOPyvKphnV5qTnnUewUdntsOO63YeOb4XG6tj6uGsCpkaDGluJ?=
 =?us-ascii?Q?kcCki0Fx6RVlWRKUYDo8uo7AGsdjRMPIXOOxUmPn73uzZo+z6teD9H1CIoCD?=
 =?us-ascii?Q?qktIram2JflYwFxcMutmBWU+WWzcf1KmiVGZ9EOtwYKPFK4Q6BAYh6QfX/6Z?=
 =?us-ascii?Q?7BVXKnIHW3fQX/7xeEb3V+zqvIhP+kvGkFULnsXu+BvagPNjzjSRatqLPaUU?=
 =?us-ascii?Q?OsB7girdXAdB2tdWOfSxEItnNeEtkfJkOq6g+QiqiC8HNEA5wrQc6O7qfCCq?=
 =?us-ascii?Q?pOg1HI3cWxvLY4nPzLgZBsqtEhnJJPnvzRuF7oWRJuCk6vf5l3/aDR9qlwEA?=
 =?us-ascii?Q?IPJA92yLWL7/Wt/kX2g+/fhikmLx0HptJOVc1nnwFBUh+Q02pYDcigbpc+zS?=
 =?us-ascii?Q?7pn9qfy7NueSxtxX2cWFdetCimXL5D+qQBDNP6lYzJzKVoyuZBtGoCVYP/r9?=
 =?us-ascii?Q?N9iChyOMWzl+iPYA2Eu7ecNgDwNn/BbnnQtyYo+R2ejzLtgnYPjRIoOEfzW7?=
 =?us-ascii?Q?eTM5ZvFD8xJYDbq3195GJ7bDg5fUij2mtDWMoLBPYTJL/reedt05v8t5ww2e?=
 =?us-ascii?Q?g7L9UEczGdwIcXFZs76PxDQbphDNe8EeMBypdYhZ14glI3jEkcTSNh9WzLc9?=
 =?us-ascii?Q?QMLE9C5BXOxaHEOzLHbaLJQ4hOmNbAze0tWCqUk9vOWV9dOXzYDZPC4Wjr9J?=
 =?us-ascii?Q?t4b490RQWCIGaEXKpuljM2OKgE7Kwz7BgHrwgcgdfaMCZBrJcuTSGjSOSka7?=
 =?us-ascii?Q?QtyA9iC/e5rHZ3upk/eN4BHinjw5Nc7FKB7N7ukI5F3pq3wLFjLCdwAWxXJZ?=
 =?us-ascii?Q?M9ioYxy69xpsdmdGNkvc8kez8uYV5bxsVOUfCiFBxFqp4NVRQsZ7VeG3bRNc?=
 =?us-ascii?Q?peHsjOzTfpFzyIwvlZTWxAiDWJfeXooWAsQ/fK/TGa63MrJg+/EAr9cCcSnG?=
 =?us-ascii?Q?ThcE+PAp+EZAH0LdPEZfTGlGuFGoUvV7DWPDNU5myP+lWRZtix/hMyoIATja?=
 =?us-ascii?Q?Z2AhGtzDPBmrHBGNBIc1k6f0ZDbqdPodzMLqstF+++eIy2dRgMiehKTcxU9T?=
 =?us-ascii?Q?lsTnom38levssIJu2z0CXs3ea64fhZk2ExwrqMlkbMY4hT2I94ctLQ2c27cr?=
 =?us-ascii?Q?5Y2vIqJxN7BbBp84BfhBWQxyHYowCyaM94LfN50ospzMEbGMcsPdpEbg7l4W?=
 =?us-ascii?Q?JBFokCZCzAPuj2EOIH7mgcd1gQhQPa0ixzfBi164fRN6/J4a60FjNF0rPCX1?=
 =?us-ascii?Q?vQHJ4O20VVe0SyZqTtXECYRDU+9y++z1ZvTeXwvpBB7czShOIYNLAsIJnBrd?=
 =?us-ascii?Q?o9JY9ZVHXkzOf95Z2fHFW0lq03BNF+4tEgBJ38gaV3RIcVb49oFWFp9wx9qf?=
 =?us-ascii?Q?2/kxVyU6yceAKuCreXR83zPElESOGgHqEnbg9bz5r1dCUlK+Z0R5PKpazwkK?=
 =?us-ascii?Q?JUlZrSOCAmBdOYeUAyn7/TWurTwqbAm7U9iL/Y6kfziwEPlW7y4Fz6SgHrkp?=
 =?us-ascii?Q?gDfHgQKB48FePkfNIVcb/axANcDp3khvaA16sdJXWK1AIjueLocK+M7r/Zb4?=
 =?us-ascii?Q?kDtyvLZt5tpNpppglo9xf+kBZfbLKR54f4d8P8Q820WCvDaPl2SUdC2yRWej?=
 =?us-ascii?Q?jgam2pxSXA=3D=3D?=
X-Exchange-RoutingPolicyChecked: XZNxXY7pNYEYSY37pIl4pbMcFDLEzgUBMWSl6kfLD/X1ugl+0sLXXMgM0lcg/q29/Xo1xcx1XhmgsKVTa7+CCEPDynZ26tdtC12v0pD2TkhumN8c9cXqkBuS7MHMZpSfpolws/GkiN9xNIIRGXOCNtCRdRZCszIuoqk2R34/EllyYTr7kxfZcnyPSem2RCFxWq/8cYAPYjx9M6p4VruObLl1io7F6BBxrq1T4m6yZs42V3ZZOLlq93x9QHAJ2quqTfUkYs0E14mQFPlPccMLa/NtGHgObdIYikEt5jHVMb7b2u8NZc3aPwT4sNPtryGoIbOuzKxPC14WRHILUcfB/Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a1b8a9e-8ec5-401a-aa66-08df56584ed1
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:55:39.0977
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qdnrPBO0Q/GRWincbXQeA1hFsgo1D0gi4xvNdotBq0FOrCGOV6Yj2bdbZS22HpAen86V4Bh2EbEKGM/oqaT8FQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7054
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 04:35:28PM +0200, Nikolay Borisov wrote:
> > +
> > +	/* Populate the linked list. Allocate new nodes as needed. */
> > +	for (int i = 0, pages = 0; pages < num_quote_pages;
> > +	     i = (i + 1) % HPAS_PER_NODE) {
> > +		if (i == HPAS_PER_NODE - 1) {
> > +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> > +
> > +			if (!new_node) {
> > +				ret = -ENOMEM;
> > +				goto out_free_nodes;
> > +			}
> > +
> > +			/* Write the 'next' pointer. */
> > +			node_entry[i] = __pa(new_node);
> > +			node_entry = new_node;
> > +			num_nodes++;
> > +			continue;
> > +		}
> > +
> > +		node_entry[i] = page_to_phys(quote_pages[pages]);
> > +		pages++;
> > +	}
> 
> How about this:
> 
>     14         for (int i = 0, slot = 0; i < num_quote_pages; i++, slot++) {
>     13                 if (slot == HPAS_PER_NODE - 1) {
>     12                         // current node is finished, init a new one
>     11                         u64 *new_node = kmalloc(size: PAGE_SIZE, flags: GFP_KERNEL);
>     10
>      9                         if (!new_node) {
>      8                                 ret = -ENOMEM;
>      7                                 goto out_free_nodes;
>      6                         }
>      5
>      4                         /* Write the 'next' pointer. */
>      3                         node_entry[slot] = __pa(new_node);
>      2                         node_entry = new_node;
>      1                         num_nodes++;
>   2627                         slot = 0;
>      1                 }
>      2
>      3                 node_entry[slot] = page_to_phys(quote_pages[i]);
>      4         }
> 

Thanks Nikolay. This looks cleaner. However I'm thinking of rewriting
this so the loop doesn't do so many things at once. Perhaps you could
help take a look then?

> 
> <snip>
> 
