Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797396503;
	b=IBjNCewFu3/tCGVtXE4jt5ak3E6AqQ2n3ojWPOWKoAJAXsdXGg+AVF+Hld4AChMobsyw
	 O6PGfBQc6p++G7Gl/XiCp6Wu5qYX1gcYm3tEhmzJLhg31x4TKctmM+rAgFu5kCrxKKcOV
	 K8Je084Ky41PTjnPVxPucjxvyG8nP546R0kC4zVon8HhcXhm1YR/yWN3abQQrQsTLn8MC
	 sbdRBb6WqDWkk3lF9UBeMPvHGA9Y8hpar9zLWyMGVgy3HYGlapRHoKAcfniNpCxaZIoIc
	 cHOfBO5ByMADR0S7m8aBJEwczEz15QrOrx/GR8h6lq8ZFWzwvPdOEVBil7cK7Se9bnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396503;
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
	bh=u7TW0ZNzuoh2oZhA3oeTSXxL3MxJpwXF+aLL4dO1ZWo=;
	b=UXcinI8khhsF6MQw3T+mAXp/4mdV+NblCn6gE1eu5oLZ9G99aNIaZr1G5q8fWFpPBnqU
	 yOW2mrV+j+jhH1iKn/AiWWK6tdReB976cWtN9LsohdRE/nt3CBVGf6Z/rHgp+QZZNxmZD
	 vDJgZDKYRLLaTSm86xfMDLgdYCwhWC3EisAa63lEPwLMGXJK6/31LJd2c7ijZBXs8m98j
	 gZPTP11GQIejC1X6j4dBcHdxlhkLAJ/MQKawyIvUm+IpMytrjKILGfQhAwTKSiunVdCL2
	 QVwYoMhErbZ7804YAZmxTzfImivimGgc7+igVp8RlBwx3IG60xFQNXh1XTWbM9W+HTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DdMwdtyt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1F9606A321;
	Wed, 16 Dec 2026 04:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1F9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DdMwdtyt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797396502; x=1828932502;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=u7TW0ZNzuoh2oZhA3oeTSXxL3MxJpwXF+aLL4dO1ZWo=;
  b=DdMwdtytwrW6xUQwIb14gVt0rXrXcJGD8fT3V4Fz6FNiD+uhTJHS/J9c
   IcK5Q9xstQabjjHA9PlwtYZ2hR2GtiLCfonG69WEahMIszdCk60XEPe9s
   UncE6QFji8C423PAKdUPZgsB1+CH3RMxLLbgqcBibcCIYnWMSTZ6ZLMoZ
   DXeFSPQXnZHf1e31s05OMIMALYphCqcppzQd7zizSTA8DmTF1ao6BvN4f
   ycbp/TpHp/+poFQwIs6cCO2wRNQ9GTH7xu/O0iG2vZBie6nVqJx1V1rZ7
   v/8TI3kmLj4GUAj1ctBszv0y1boehrLIyvdANGxNqff98q6rr6m9Euwyd
   g==;
X-CSE-ConnectionGUID: nRS2Dxr4Q7yApdpgBDo+bg==
X-CSE-MsgGUID: 8Fe/cH7IQkOPMggExvfKew==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6492487"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6492487"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:48:21 -0800
X-CSE-ConnectionGUID: gJ2EmIEbTfWMwyK/hJsmxw==
X-CSE-MsgGUID: +/fHFSPkTZ2jKl8NSIwrIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17173311"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:48:21 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 20:48:18 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 20:48:18 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.36) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 20:48:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eo170Kk6p8nECgns2tNwedvIRqnylYwgkNygqpjCPdW4hMwFZuaWEoefi/R9MX0xzmqsW9fysFF7cGKSm7v1D18OGP2ZKLhsk8Fne7FKISvXse3/TzEqW032GzPYfoKSdpT+DPF1TV67MldfvuCRSMXI2gJG0vqVdOb889Epvz7Af3Ex68uvU9U7rYrySDBqs0BMnb7oN0C0E9o1bUIseTf7PzZjq+d5Q4Y7KQQWXbRYt48VrHeNnntDp28WhwNyVGS698yAResJChHJLso99GfLg4mOQSjs6Z2Bg1WQw+GEMe+LZsNut4Xmeui+UX1lUqyiMjq5i7c9rJBhw78+PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u7TW0ZNzuoh2oZhA3oeTSXxL3MxJpwXF+aLL4dO1ZWo=;
 b=Ze+ErnTjRRhqsAkiwsmw+TAvwkp/lnIWCtaYhqjY1AlVm5TTEQLx7dh0nOi8ROgix1WIxeH5CqolTvEAXA570J6tNPv5x0j1RuqgKDmZXO01xs+gLW1DPrNkVJX28ghQxYSwwSjiC8rCK3nAn0DtTO48VK/EsSxeR1Z4HLqdyiljWCGMKeaXYC7YMojeH3Fd1YISwt6aCiJsIVmTZ97ku7cHJGMGbriH9dQW+T4Rj8NmcZQtDDB1gVbdfmQ2XO8t7htpygU3TkVaIDnvFDSVW02SHvI7qkYN4bX/edshITPkPOE0NCqk2uyzEei4k+75Fhy/K0RbKR8kregPZDeZLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH8PR11MB8260.namprd11.prod.outlook.com
 (2603:10b6:510:1c3::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:48:14 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 04:48:14 +0000
Date: Tue, 15 Dec 2026 20:48:11 -0800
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
Subject: Re: [PATCH v3 6/8] KVM: TDX: Document KVM_TDX_GET_QUOTE
Message-ID: <ayIYC6kOpHjb0Hul@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-7-peter.fang@intel.com>
 <77408748-ac8d-4d18-8a51-a394eac53d62@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <77408748-ac8d-4d18-8a51-a394eac53d62@suse.com>
X-ClientProxiedBy: BYAPR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:a02:a8::42) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH8PR11MB8260:EE_
X-MS-Office365-Filtering-Correlation-Id: d407deee-2506-4881-e31c-08df5b2fcb6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|261021121427099003|10067099003|261102123227099003|261026121527099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 2uJjuZbU9jUgYVuvsxDKObBcZ9i5mK4O4r+6LwtgCoAiKW/LtEhhqKhtwTyMSj+o/DPivwgruNv+bHcPKt+Y/idAvKGUO+H3jlyhebPITybiLhBklTbVhpKvRNJGm9d7c9QiIHffFGqUAdMfo+3EnEbT8uDqZ95ADWohCVpQFi9kMJKvgkTA49i1P+gCpqYiHCxegGRWR755VwaVdiVMb98YglsyD3IZyBP2p1VnqhCfafzOcUUqEa7iN04t7GwuGSJD2WSZloTvXy3ws0hrUTAQX8M/Unan63jUTeEsStRThoyEx1Fh3XEu3MKzow5ad/DFTXfLjgj/PTv9i3jQf2BWXbGdCraIVua9QQ/tyRblY8h7lao/u1Pz+a78jfp6iom2ucUYIta3vmoGgQb6eqv+h1DheIBRfl3CqdSPY/dJgxhuu2hBqEa+bfi53w+n8m8XYF2TUFAZivbLfd4hYyJFTnRwW6ihiLARkCL+obkDTeE3mRYeOjBVXsF6E1/4sBmLjuf/9IaMwBwZeX8BQ8CX0nbMFmXcDH7I792HZQ+gexs83098zqer8PcTApM44PfMi4lDzR8Aut/6459VQnjhL+481MZW8l362cfZcZL9DK9PbiVZwPlBkPn96oIIjG1hsBGRcwwQMCSpUmQyo89usF/oqpZ6r3lAcaBY0Yo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(261021121427099003)(10067099003)(261102123227099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OxcbwTvL6XQgF+IxwsDxYahX6WgGBv6Q9WqP6P3pu69W6Gx0lSbijUrQIgdh?=
 =?us-ascii?Q?c4i9cybX5KJq8CqhMbPt8pKCoQd4O5huwxs/FrWpAUZZPaTx8UTr8ldtw75S?=
 =?us-ascii?Q?YyLyRwGADb46VvJ1eC58NRNQw5TdmbVi5ET74kP/OC8yr/Ca2kLPILp3sfV/?=
 =?us-ascii?Q?GjwCK4bObtxNxOHcTEX3hg/jBz5LUgvvskkbcsWP0snV9xwYuCvpGb5NFG/J?=
 =?us-ascii?Q?Yv5qe54MKl2TjhJHtYAkKi8hE46o2G4dnLRG+RyIjNcAGessORBAFhwG/n8r?=
 =?us-ascii?Q?V5QjlvG4ndn45SQ2QdB+oJsWNgdOXZpjqPj9vDu4MUEejC+fAwNi1HVE46ka?=
 =?us-ascii?Q?Fj1nJ3z0unxgi2Ngw8klCIFkMCvkKSbG3iw2OvSpX1jXRBu7P6sN7XH/jbM9?=
 =?us-ascii?Q?cNiV72GSfrsU+hurVmwiyAdFnC6252w7JxERmCza94odVROl1uVVAzq0DGY7?=
 =?us-ascii?Q?nvEN0ZCWGyygq6vV9f/5hqe2ERC8UoeSI5iv1/bsJc6vUBjweot1jML0Ldsz?=
 =?us-ascii?Q?vhDwSfYpMTkAoY7Z8y6cdtNuE1egvSMloWhviKqGzqxf2p8QA4apR5fFumBH?=
 =?us-ascii?Q?J7fm0BwkYTZqBm3vCgFwhPjE93e3zzhPQWtMf4ChfxBs1ygJebwXIEQN5TLj?=
 =?us-ascii?Q?6h3XEG+fvulmEp4me9/6R5vjzCC38IGavXqTig/VgCM9QwEr6S79hyEA017m?=
 =?us-ascii?Q?+Aiijnlonq9bJDBtksvl6YCHWR0OxdxpCAkJbZZ0+2+YRztLdcFVGbu6G3hX?=
 =?us-ascii?Q?vCaheaBrd+rBhMJBZWpZf1IBQ2QTt5zTQQ9kJfQu5okL104OnD73HhkzfRDB?=
 =?us-ascii?Q?fjCn2olB9tcuvkLuWagqPZ0FxY/9oDvLX+oAM3sMzOIxp5VJQcjynBL3DytT?=
 =?us-ascii?Q?RceVqIUPlvuqO3pJPYTHLKdh0v4feqe9EsKebWMFqxLqDog1PI2Bu9/JHPTt?=
 =?us-ascii?Q?QjxibYoJffKrCZD/iBmvrGhBrfCXb0pOMqj+i1w+v2krJGyngbLPF1olAubi?=
 =?us-ascii?Q?JIRuRLEwaidm/jV6S1MGSdd+rImjT9U6ukTNQ8ao/vDGP2pvkQYl1GcY6TMp?=
 =?us-ascii?Q?Q9RJxV6lGysE8jkZwoOyXm1LK4rAvU6DPWR7trWZj2sEL1zUBry9wNtlOoXq?=
 =?us-ascii?Q?a7cvZR4rN21yVu/K3AXnPYTBMSOGJ67sggjDxokKG13pP/o9yKlNzZTp/BPF?=
 =?us-ascii?Q?0dyKJHXKWGIl2T6bREaDfgZOrW3AmfHp/3R1dax9B/KF6cAVzvcf6GvjTYib?=
 =?us-ascii?Q?oUWxOUWSc0H3eOBmFiG9mjU782cmZ1blUbNmdA5164i2jpP+qkRXjIQepqoB?=
 =?us-ascii?Q?4XwuAQnDdZ9viEVak0bmO/8G9FY9Z1e8HTv98GU/yUqTY7inWxHCqUiMMV1Y?=
 =?us-ascii?Q?JSUqtrbFGDVAhSKurO6rsAL8f8koxhYHZ5X1idWSTcVrO5s3vjxL5Odd6jtV?=
 =?us-ascii?Q?PmGE/08pfnN2jJCMJWrjpWnsKEt4upj6SxqS3UzHck3L+um1AiRSyq4HsmnX?=
 =?us-ascii?Q?7uMD6HIthDWMao1SCNCKSM225yWbRhrBgAH+FUnIO6h3N5UGYqbkSyWzGSiq?=
 =?us-ascii?Q?P+/PW50DYs6yhCzhaYUDSY2AVdeX4T+FsCkyG0wz2cSRgDy4WYoCRnoCVXa3?=
 =?us-ascii?Q?mvhrcPXA9IKjdn+tSZAZB7DD7BlPYK67zkcg/6E0S5FpyihBePZ/uCNOYWqw?=
 =?us-ascii?Q?XHe/dD8fbd5sXWbr2X+PmSdKOKtbMn0Z+RI7I7Mt7ocAHICOJiCEOy+bTEe+?=
 =?us-ascii?Q?Urwr9ov7nQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: ix97RrBHGtaevxADZjUwspwKjw8djE5LyyS1LcYJa8qmX600YL6D4PYKLKv7XZufYtqxti/v7Vs0HyWgx3PoR95Z4uW55fbzyWbolbNqIZ1cYuxuDzGEh15NhToydrR/P1c9c/2eQisNqn749mbbW9LlnrQeaqdVtINk/K58bk4uZI4IotQZattyvXTrfhpSePr6soDRey82yC7D0taQPkhW8RfrdopEw9qf952U+PgqkagPfIuDMWIdyQle4/BMhuEHafPoR7WmUjY7RPl/J7LFH9Jfs8RD+q3umsFHnXcVvBjIsmNxo1QWyNlXm88jBKSPer0aHII+a7xi5Hzygg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d407deee-2506-4881-e31c-08df5b2fcb6c
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:48:14.5688
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 33N3Y8VFv+HcctEig673WOf+UIWDdFFJNVXFLq+7Z3Bq75MUiXeReeeT+972CPVKu/yKL8WEcEZv7X+qDDQjEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8260
X-OriginatorOrg: intel.com

On Tue, Dec 15, 2026 at 07:30:17PM +0200, Nikolay Borisov wrote:
> 
> > @@ -197,6 +203,45 @@ Complete measurement of the initial TD contents and mark it ready to run.
> >   - hw_error: must be 0
> > +KVM_TDX_GET_QUOTE
> > +-----------------
> > +:Type: vm ioctl
> > +:Returns: 0 on success, <0 on error
> > +
> > +Generate a DICE-based Quote from a TD Report.  @report_uaddr points to the
> > +TD Report, and @report_size is its size.  @quote_buf_uaddr points to the
> > +buffer for the Quote, and @quote_buf_size is its size.  On success, KVM
> > +writes the Quote to the buffer, and the size of the Quote to @quote_size.
> > +This needs to be called after KVM_TDX_FINALIZE_VM succeeds.
> > +
> > +@report_uaddr and @quote_buf_uaddr must be page-aligned, and @report_size
> > +must not exceed the size of a page.  @quote_buf_size must be at least the
> > +quote_max_size reported by KVM_TDX_CAPABILITIES.
> 
> Instead of having this "wall of text" why not create a 1 sentence
> documentation per line :
> 
> @report_uaddr - pointer to TD report. Must be Page Aligned
> @report_size - size of report. >= quote_max_size as reported by
> KVM_TDX_CAPABILITIES
> @quote_buf_uaddr - quote buffer. Must be Page Aligned

The rest of this doc is in prose, so I think sticking with that is
probably better. But I see your point. This section is a bit too
verbose. I'll try to cut it down.

> 
