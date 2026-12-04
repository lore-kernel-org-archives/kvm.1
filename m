Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408527;
	b=TzcQPu4qZ6TiVpgsYkb5DJUnoGlVsjcmL+70tArAAapAOZfLaD+rEiwC0dO3Ui9s1omX
	 lrP3q1E/nTYQ9ohF9N3wTq6E5DxrLWeq+eXR7E8rCuEkPIeQ/i/2iVEssy/z1DnnQ6zGd
	 J3Wb5kXTD3CgHXYNIo/Bk6gfBZhmOYA+e8MecQBbSdetWkWqrr9rX/xDHpco/3xD6lqpw
	 D13MmIHNWk3W/UM8w6/bScad4bLiOHnv1WXvujGuAdT5awJy6YroOjsK/vbJcq2Cbcigz
	 AOTAnmWG2ZsFm7tQmB/BMjD0yZQn6s6qDDNQgDKCJSGiDbrklc0zt0ttKoTMXQeMm0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408527;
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
	bh=cJJcNQqYDz9M467WBOJ3PD2s3mM0seoEATS9ybZRuGQ=;
	b=28xusUUr4dzXPjkv9D80c/aOLt1XjeaCPmd6YvlSYiwIbf2jPqvdhTgDz4GdNO2BxgRG
	 OsJo7ZutyCVTmrPooROnvsGsUR0iOqMdrsod0JzNmpbYy7idSpgTEul774IjvCydDhum4
	 afH2gHLpAnYf4Rx5VgSZb74JRTk49V/wel5FOUHF0sxZaXrX/UsK7kCjliLHRdfxmBVLY
	 j1tpeZ3Zu26rsKyEChM8QNk2TjmbxmGrMXSDIzBPFE1WLLsJa4lFVIyHV0jVYpyE5WFU7
	 V0ik6jdALyWSi/Aokh65eokK1xYVtlfES/JOaLE0JyKk8vXbP1ya+2E/u5krXwz4NzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjtIYwNO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A799B606A6B2;
	Fri,  4 Dec 2026 18:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A799B606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjtIYwNO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408527; x=1827944527;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=cJJcNQqYDz9M467WBOJ3PD2s3mM0seoEATS9ybZRuGQ=;
  b=XjtIYwNO1i81RG4TbL4WSAYYCZxS5aVYkFOHzdpp3fQlszAk/4w34jJI
   wHtLFGrxGBoReyLqKkhwDixaBLLqttOmezRr81t+P62GMRPetyH0MWl1h
   5M71FdkTWEDDtFI6XoOU7o2ELgg3aqliLARkiB/nlfw3YcP3v/HLuN4iv
   hhiQhN9nEDvXOHB/5TeiW5uzRXQr4Iq177tVa+CgyI7m/aFM7ClcoK8Fe
   qocjjBJEhdm1VCvYqoQcoBxoMyv71vg7N1DV8O6YwHqoqrUW7wwPpkKSA
   1KtzBm74RCiUdjOZHsliGI7PKZGngPKqL0oZ6bL6RZL8MhyhUiYexbtMl
   w==;
X-CSE-ConnectionGUID: CBcDlZIpRziy2uhf4HGw5w==
X-CSE-MsgGUID: f9wCVTjsRCOZtX6IKeErcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5300599"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5300599"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:57 -0800
X-CSE-ConnectionGUID: nIlkXUNmTWSaGDZk1WFuPg==
X-CSE-MsgGUID: LRRWqSfDSbq0Ny23Po4XLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14300039"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:57 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:56 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:21:56 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.70) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NGTKo/G/8TV1rJXiH5zjsf9zsShotdGv+oszaM3T4k8snNfrVo1Cguxeu6dDZ8No7IsQpAfd6IdyRl6QeICQq1KosQWj/V5FAKY+Qc10ixD+vRm1/f6TCDrtjeHcdr+4mT+35Ua2UYibU2t09jtjXThKMKFwN1s+A44qlxrIMsowjrTUrup5SXS4hvSG+fZxyks2heGCf24SJ3eq1mtnXOPrJpyKOKx6OZcqlXgsRQM5AlJ6B5lPjF7u72vZbVxbzRtnOB1uP9QZ5+7z5RRIF3D9y0rUwD/GdDdRx/vCTwAJZmVYVZdNML+X6LL+KKqzLOg3Iepppsr2LFQfTK6dlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cJJcNQqYDz9M467WBOJ3PD2s3mM0seoEATS9ybZRuGQ=;
 b=h36w2uGPVVGvfSYbAYiVULg8zdr37Diz8RBIniU//H6DearAWRzex90ywn81OXOYL8jKGn/5EmkN3bPA/c7ZUjwTo+/QsS1RYL0Xgn1pqRwBgWcUMpAx9FJ95wl9+A+LrDRh6+4TFYo/Pb4fTbDgPPTq2BE2+AaFXjyLs0/VLmvGP6Xd7eQT/MpIEi48mhJlykZVt8NSpfToSEplo5S04mDJPl5ghCQWWFRcW5ut7g1xbjYxuuIL+uyDzIIOeCi5mtW77m2TJgzNpWniYa8+kTk5u4Qf4dKG/QEQ9gR1vhCbwVSf+zugEWzFq+Enz1hcD+5Br8/DfFdUtwFC7GmflQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by MN0PR11MB6160.namprd11.prod.outlook.com
 (2603:10b6:208:3c8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:21:53 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:21:53 +0000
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
Subject: [PATCH v3 7/8] x86/virt/tdx: Enable the quoting extension
Date: Fri,  4 Dec 2026 10:18:28 -0800
Message-ID: <20261204182022.324230-8-peter.fang@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: ed12bc97-f032-44b1-ff5a-08df52337888
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|11063799006|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: GASK8KaE66Q4uIem5a1D/UCmnc7/Yq2xZOoNsq25hz/l2fugtQ4+SjjUiJdunHKQtJYF+Tr3FMMUefuhzg046SqGDBRINueJZ27gyxeprUYMHsJo41wJljUGpHEnSzK6llcwON6hceMoT4hSVI9gDnx6fYo+p9WriG+KvHskbgzCF+wEcWuAqaTtr/VXtfzARTnWScRseKeK3pUQsQhDgswulsR7xiqzFbI7aMcMrssAfn9VbbbjSnSkpIPH1rcPiUisT3DfV2zlUq5DyfwPTGtRJ+U+oLcuNOb7mDcHBif1dkAJFeuHZ7lPMW8+cC+/zgMh8i+vZTVag3P6SnszoEb5JgppGxFcKOFz5Kmra6gMV3s3vo5Z1DKtuxkHKghWU/rfquu4IsKDjMVAgwa4yC3YFzgPvMWB7UGfDBcjGoxwlqbCoR2ImwcxgIdClDlk3x6QefrIWjh14u9rUnx2InHwXcFib1AQNLXeaX0/bB9qsjQu/RwfgtnxKEx5GUbnddAkzq/ho8aX6/VzpOABh1/wwK5cOq51EhPfn7CXo9ikl42EsTozjwHh2fo7QOdronJSDc57w2AVPHN13uv3uahns38krKYK+TlPtf6lBWyI6Capu/gr2IaGecFMBsmW
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NVHi1uol8kPYITDb5FbQwLP/YgQ3THYB8sl5yPQURSZQZUwFBNaJkKnZ9rM5?=
 =?us-ascii?Q?y+Ln9L/1vEJIK9C8s6YpYl5iee6Rk93ia96Ec3M3nPo5jcchfP1rWpRVJcg/?=
 =?us-ascii?Q?xL6iD+ooOp1AKlDzEAgo++cJC9Brq5khH7b6kPsCWgqu0qw2Z2MYpFSp7Gf2?=
 =?us-ascii?Q?mfKP76fWqSZdV+/L7ckkYkh3K4xHpAcPMAxNOlAGCFLOtueZxiNyvN4nOY+r?=
 =?us-ascii?Q?vfD56cH+lM9qTOlOvY1oy8Hvcp39hAV+h7UvMWvmRHOjWBODi4xmxii/PyWS?=
 =?us-ascii?Q?mVGlZsRBdS/LTgguh2fRaZdcauRMfZU4qTNRLrAWb01qpFGGiyZ+XYVL3oaD?=
 =?us-ascii?Q?EK6/bQhZ81/R3/6QK7Twp812nZGrJaBZuXWJVRkNyFvqsRF8pHNbz0lObFto?=
 =?us-ascii?Q?XfCltYe4Y1a6SC+JGd7DVdKN+K1LYM8JppjoEh7rwCNXPCEdXmY2C6rHZTSj?=
 =?us-ascii?Q?+vIqvomvC46ayUd1fmGDnriPP7NVrglYB+n1Cob9XFswXWp5bnqThzd9bOR9?=
 =?us-ascii?Q?DAvxr3UkGa1EPbU7zXqW7gRf4q164syfJ5xzTnSYleHLSXNiZLbcqqgNjQiO?=
 =?us-ascii?Q?IkDlNh1DF8StZE6hzhsx29ugySOeE0jfUqwN//0hkb7/LT4hYZ0HC62zoLTe?=
 =?us-ascii?Q?96tNMdrK/beNsHC3lkpEc77oB1vhYt4310ZcAEWsklEbVmbx+4YVPLv47qO2?=
 =?us-ascii?Q?cZU4FNFtgt2PPc1fEm7QgPixQqi4EbJnLFAI/8/5nhxSIOSeGGXOKticQ/yF?=
 =?us-ascii?Q?CjGAPh6zceJmADAjjT67RljPIJrkT/s8Z1VmvYpiFuwH/dSBf3Po00RMHrs/?=
 =?us-ascii?Q?wTdtNekowozSxzv6+1lRQi12vCClOkDcwwcs8+72P1tQZJSQh8BkBMpT/ldh?=
 =?us-ascii?Q?as9Z2Zy/hhI/qOjLvH+baksC+urdrTjY9KfevJ1Vg+Sw6HkZr51sz938bxUZ?=
 =?us-ascii?Q?KmwgG5MSbDyUfjInT/ErDdBuVqCML8XWA/6RmhGk/Ddn9B+k5TQn1gka5Xpd?=
 =?us-ascii?Q?0SnNWIb1/fh6LRqW0aMyf+yVBQzp/gzLw9ii+mFPtiEY6XWBqkascKC3awqW?=
 =?us-ascii?Q?Wynp5/F7A7Fp4QTCq4E5B9bOGepSj+zKxhxyy4JxdTxG3WcXF6wHzvGNZmqd?=
 =?us-ascii?Q?X8wWNjpMNkyQz70EY9W+d7v+bIV+Efad6TLilPX6GW/DKBpZ6pVe4jULtvfA?=
 =?us-ascii?Q?GDDLtGre4e86yHkyeKJ4P3yqwQyeCRSCGstW6g+XS73nkt3+gfS9LdRZ99TY?=
 =?us-ascii?Q?Du+zztQUknvhKGUP/gPXws23Ec3/i4vUG6FG4GeQllQgBd2uyJSBolnbzBUZ?=
 =?us-ascii?Q?dNme6xtE4ctLW/lOtxMHuH5H1EbNXxK4e2bXBCdmI6YiRBViw7CVAMgsUsC2?=
 =?us-ascii?Q?fduulMykaiSXxV+obL2wUjh6s1KHZvFxv4WzQ8tWlVP3tMphr/eAXpIK9yvo?=
 =?us-ascii?Q?aUaeq+yASoXeTAj1kjBn0NgXm6zqNVH4e16oGrGQtsH04UVUK97dnfmnYyQQ?=
 =?us-ascii?Q?rh2gEfj+dFcrjnbf3k2OCLlRl3LiwZPuAXFF0wf8szpBB8c8hpWxojL+jRoC?=
 =?us-ascii?Q?9Yo6aiiKb58zP2pICvovDorZkB+phHyrC3WOrZojZkb9ITXgibBBtWsZ9X+b?=
 =?us-ascii?Q?4nxVDUjvPgZLHFVgU1EISU6dgtfg5xYWb23/Occd7B0cd++UwwYiq7Z6sRzo?=
 =?us-ascii?Q?6nrcEbxUDVCIQKJwrPiHlJg9S8+OaMOnF4N9x6mq6p1JE81ZaavdUOgAO9vX?=
 =?us-ascii?Q?72pc+oH3SA=3D=3D?=
X-Exchange-RoutingPolicyChecked: OIVyi2cKzAjTUSchyWF873C188FiHEWe7UmlFVoAApN/5Hmmz5vKtGE/grBDCvvOZBqz66n1lc9A2/pddRE1xOCPCGw0VvCDL2Vnk5Gwl90WGtEZSeXxkhP0Lb9z7CLmdw4+Xnc7mRwMPpCFF2mmRSL1CkUwFkMLnfu8PXR2pirQQBw9BFiavieTMCv/BzeITwOLuDCy/GBgM6cNX+r/VuWTbjZ7GHJkdhbVTTv5niexoI6V9vGGG7u9ydJwA3O6EFnFZ9d/5qrchrUxdit+k4KKczu87Y82s+90tV4T2WeK8V2g/fhUmhMWfa1RWIG+cZTMIcFsEJh6+DhvmhpzFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ed12bc97-f032-44b1-ff5a-08df52337888
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:21:52.9863
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mWcAMUKyn7kzry1483BovnjetPCNT7HxDFG58zR/iyakRfZ7V9Mm92E9x5/d1zndjjMDItJGYFMouu3WHRnaNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6160
X-OriginatorOrg: intel.com

The quoting extension generates TDX attestation Quotes in the TDX
module, without a separate host service. Enable this feature by
requesting it at TDX init when configuring the module.

For simplicity, when there is no Dynamic PAMT, the kernel enables every
recognizable add-on feature that the TDX module supports. So add quoting
to the list of add-on features. And once it's enabled, runtime module
updates guarantee it keeps working.

KVM expects the TDX module to support quoting on every logical CPU at
the same time. This takes about 40KB of memory per logical CPU. On a
large system with more than 1024 logical CPUs, this consumes tens of
megabytes of host RAM [1].

Signed-off-by: Peter Fang <peter.fang@intel.com>
Link: https://lore.kernel.org/all/DS4PPFA84FA90FC58F88D79B0EF19B34596E7832@DS4PPFA84FA90FC.namprd11.prod.outlook.com/ # [1]
---
v3:
 - Enable through kernel-supported add-on features.
 - Don't explicitly request quoting in TDH.SYS.UPDATE.
 - Drop the "Quoting engine" term. [Nikolay]
 - Drop Tony's Reviewed-by, as the code changed substantially.
---
 arch/x86/virt/vmx/tdx/tdx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index c958fdac3c2a6..87d7305313536 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1034,7 +1034,7 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
 #define TDX_SYS_CONFIG_DYNAMIC_PAMT	BIT(16)
 
 /* List kernel-supported add-on features0 bits here */
-#define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(0)
+#define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(TDX_FEATURES0_QUOTE)
 
 static u64 get_tdx_usable_addon_features0(void)
 {
-- 
2.53.0

