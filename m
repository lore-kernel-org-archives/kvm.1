Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728453;
	b=4x4CwwyD0x8BkzOkG3rc8btIIaPGjc0bdEbTMbQSjeYXAC3M7KS0/eYc9ks3HkpldIY5
	 xV7VfYQthL7XKn7FhZmLjSZKV3ggay+wH1x1KDKi2lx/U1JRPwMrRJBEzQ3SdyJV8MEBA
	 r1sRjsFVlhX2389uY8/Byl9X0zqrCI/F38/Rub6cLg7gJHKkUwYgBy8Y4K1Mm0UJh95IW
	 kAOrGd8UO1az0sOERB+V2+jnR9rhf+gt5PSDoSmL5Tcu90RweBH90npo08coXRqBRnVrF
	 tTPBxnuxMBjOaXs4JyNJTf7T8+oIkV9kynZkRkvFTwjJVpsM+3KPUpvDxly1HOtp9LA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728453;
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
	bh=wG56zRC8fLrrexdDy+HFTf0u6j+bwaxZNMkBagnp5Dg=;
	b=x606rYI6FtnMkUzG4ZkfOQ88qUF564+/RBAUB4RXUDVmVpi5sI3dqpKUMz4K8NRwygll
	 CCI/b81VAj9+jCH2jA/oenhnUXy8/JO6cSJCQhuWGJNrDNx0dzxia4BAbBom/dL0ZM9c6
	 7QkR07psd5QA+7z2YkHSiNcMr/bMDvbvff437ltlOnVq6HyuuAGJUcKgDo8DA0as8yFt/
	 h6ir1GA78dHkCbdXjPzDpR/VMnGZuFQoEmNo8fSpXqmDJ0QE+e5v0JHp5NsZyoF8tbffa
	 RCdJM1As2L4Sw1iWhg8U9EnPWcT2wjEeTlX3KbTH4baWc4Vcv2Ndei2//bQUnznITeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PO4oFWyK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A351F606A31D;
	Tue,  8 Dec 2026 11:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A351F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PO4oFWyK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796728453; x=1828264453;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=wG56zRC8fLrrexdDy+HFTf0u6j+bwaxZNMkBagnp5Dg=;
  b=PO4oFWyKfaWjuiydx4SEP0Tr/VywJbR5WBt880CGmH9zwRYLhI+hmIKg
   J1uVgcYpSWrgeV5W9OkH76QXihluGls1kQmxqAaw4nnmU+9dWWSXarWYn
   hFXfp7c0sbyqt3c5KIWihpW4DpKkpdpwFQkIoEVpRgNKupJEkvqAM+xHI
   henIV1TQPaRlqnOSdaS2NdcedEjEvr3xdvMi7yqLhtjV9A5+H4zmXwXZS
   v1lhORNu1G1KeMx5tdHY2XSIHlYKpvYt4broV5uQORl0TMNnZdhwHiqxZ
   rnnBJG54MA6lZVR62MzGpMj40TrCSvgDfIPzpjyEfiBvE5KDF/V4eYpsP
   w==;
X-CSE-ConnectionGUID: nGE5VE3MSL2yAUp1qGIPhQ==
X-CSE-MsgGUID: ghZXeQygRse5o2sB1os5iQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5685808"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5685808"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:14:13 -0800
X-CSE-ConnectionGUID: y6pSdL/ZQJOio6nK+lge4Q==
X-CSE-MsgGUID: 0UWEyymkT3m3z1hu9xSoCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15347868"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:14:11 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:14:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 03:14:11 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.5) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 03:14:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q0p3WflGODOmVY84zFtwMkMXzxw//EzmmfDDd8JXLOC+pTk4lTS03EhrsQyL2IdqWkwwnWAgm+mA/1cIIkC8jk7TGcivZKfFN/3FQ/w8HQJfD58yVL4PmX4IXi5os+3FEK+WTiB6IPVfn29htSxA2Uzzo1M8O8w5fcpwrjSn+TtKPf5SHblbCc9gO8+BVzC0048ndvKJ8M5URw0eHmUCn80KouXDa+8iYL1yD2JpHHqN7+Bs6JQDJcBx7JCm081nCZ/laNpbMR4d//W+khg7UgxI+Vv9zjGrn2ue0x0+PYORiiSSNIO4ka0xt4TOEpFlrexqRM7UxSwSZ040buZlJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wG56zRC8fLrrexdDy+HFTf0u6j+bwaxZNMkBagnp5Dg=;
 b=QrZ7NoUYwcRisHnPgRSrz0OLIlhkqwOJEdkPq8kqTJI9GDAelR9gxCR65sxFiTPwfE9jddI5XMYX8AciZJkD6wYz3uIANkGR99JEX53y4K9T3jDajZCU4Bvjfl3D8fhqsviMOKmtEF3nLCoHMTapXgZdktUAuyiGrQ07RCr1HBMEgeI16dBrVK6W1poAe0YL/C4xgqiTV31BNCnhrHIss1sEe800kPp/zoeTeL1nW1YiAMZb3SiMpWcXe+Uh0wD7mC0wHKiFDNA834KdEVwluaWYnIrqckPIsm9DOlE951CQwCeTkadnOY8Kit55GoasMztCKAixWKS3P/Sna10aFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by DS7PR11MB7808.namprd11.prod.outlook.com
 (2603:10b6:8:ee::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 11:14:08 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:14:08 +0000
Date: Tue, 8 Dec 2026 03:14:05 -0800
From: Peter Fang <peter.fang@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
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
	Nikolay Borisov <nik.borisov@suse.com>, Elena Reshetova
	<elena.reshetova@intel.com>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <axfmfc0bYsdhLA-8@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <59e339fc-c9b9-41a3-a03e-24e3f4a35482@intel.com>
 <axZg1Kzy4lbiryju@intel.com>
 <bb58fb0a-d6b3-4d14-9d58-4650a61f5c14@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bb58fb0a-d6b3-4d14-9d58-4650a61f5c14@intel.com>
X-ClientProxiedBy: BY3PR04CA0002.namprd04.prod.outlook.com
 (2603:10b6:a03:217::7) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|DS7PR11MB7808:EE_
X-MS-Office365-Filtering-Correlation-Id: cfac1d4e-c920-4525-2d85-08df551c60c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|3023799007|22082099003|18002099003|56012099006|261021123027099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ULONXvMcccYPVBUXEckMWZV3F4glwOjyN1y5yzuj1inVQybZ5hN/XtVu+5xQ6Cd1E4wOFGUSOKagxLe3Jpu6VdNuxB9LKJvjayBgSgNTlNv99+uDn2iQJAkVUn3KqN0TJ2Ak6xNnaIsk0wsOhQRPEtS1imqqPknsss1R7X/hWlFbs+L3t6e5Vjbc96aQ7UkiP7i+aqk0GSY0j2YAT+Jdw/M1Q2OwA3tFyf+FLN6Kw7eqVNv3/1ZkNLYKOqO4Blbalnq0Cp2FyjWbaJxaZjDJyjxIqacYDDnZnpfPAIyvX2gboRxzh9//wRvqIngBZde6OgvCc/jDaIVaPEmluhJgV0I6GUPUKB0c8UkwC7RA31cJqDHbZMNaLcgNiKk7FX/T3BsGGRx+2pCNsGlmsVorqiqqcj+LvlYiTG/CzymCNIjHFVlj1SADu4CQ7x+KXFuHOk3qcCz8cKFpcmjgSMTtH3BW0+wmTwEN0lXgwgJWDcTzVYdbCTVzmX1a9rd+KCeDhRS2Bi4Uf9R9Vhndun/DTc6c16i2cEmSE/oJ6g6GUrfkfaCvucqbQyMO3SYvNm3Cdu9NjihwFinsETbyiGukviBrEAWb4LIDrHHlXby4Fyc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(3023799007)(22082099003)(18002099003)(56012099006)(261021123027099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/nt2yG81+fdxqs4xwm9yyeaJWo+4a5VsxcWwz2Mh1ixG3mrYeVmfFio5of1G?=
 =?us-ascii?Q?DqZ9PIGlylD9Ryw5sAtxUoHqvBKj4l6Ejwhc6oL/eeoc1yvnvRQK6IlI4HoI?=
 =?us-ascii?Q?mZAeCSZ1fWN2/JFTVXtH/+HsL4GZJa1UHnv4a+9eqq+J4ZQnTGV6z9Nl4LUK?=
 =?us-ascii?Q?yivnU1zZg+dOsJRQSIrnONsM5gxWLPUrO+fgodytlPNIfqyUWoN4MeRANhjO?=
 =?us-ascii?Q?Zl52Xdk0akqYsNcdsl1unQxalYY+XSmi2lFyTcyu7l8aRjMNiwWpA5rAS7AV?=
 =?us-ascii?Q?XeRCeaCErYSwTxQO4PRUfWaoUEzlp65jebAS/dFKZvTn9EdZ3TYFB3MnX6IM?=
 =?us-ascii?Q?QiD9cRjV5RdFarT7CRtvKAwlTpggKazM5kRjVv8YYhrsTzGH5evxZjL2X+sO?=
 =?us-ascii?Q?10mZbTGArDdYVmnYnAnER2eDHQex4Oh6dMsogwWTFmI36781T1KssPcuBqnV?=
 =?us-ascii?Q?OvB7sU+kshE5Ec+EKXcEtVFXYA3nDdnFN6836yEVhKvgapbDJBpuUFULDzke?=
 =?us-ascii?Q?ZHuy5seTydecmnEy4PZj4/4S8E7+a0NwcL9bwRPVYNYscjpMMqjA1xLc8mgQ?=
 =?us-ascii?Q?MgWPCozuyL3XBxyL7K2n6s1AIMgYgMmiHzVL1/RN2WqYlsNL9SJAJToQM7Xf?=
 =?us-ascii?Q?Vm6qX5A0lTdgFJrYxKRfgQ8OAxYdU4ll4eES22OLLebPu6dvaLzVr/5K+jKU?=
 =?us-ascii?Q?PhKS9VeyNSHtgiCKJpKEybHaUCjEbu3DLIKXviGrk6uP6vZyD5XRQ3seaYjX?=
 =?us-ascii?Q?JREigMMMUu0nv7fm8vxvhcGyFDRTqviteOQ0AqrYqDH7izGPRbUqPCZhsVlu?=
 =?us-ascii?Q?NqbeKaUe8R+Mb4afbiTHg/RBpVCDtiUwNvh64stYvcQ18qE6BRBaBKBwcfMY?=
 =?us-ascii?Q?UsHJ35tlc7plW45SsOb8p631m+rCp+JKNOJSQr/uKAttWd2Ht9Bfz3LbiC1r?=
 =?us-ascii?Q?rIKeERxuTniONjjFSHGR6QQU/WeBYltX4Xb5dqp83fCL13shiNau3p09H8Nu?=
 =?us-ascii?Q?M7A6iHanD7K5WmlGxJW5Vbggg1mE1AlIAjE8rNpyZakzr1srMhvD5FTY9IN7?=
 =?us-ascii?Q?xWRT5MsJ3lItSZLKJUzgaQCsxtUKD9iFiDWGoejBVawOQJ/eIppr8tKyY3fT?=
 =?us-ascii?Q?MR6QQnoWONCDEo5lWHowaWjK0npNfKzP6inTN58o14SbS6GJuL3IvDtOQg7V?=
 =?us-ascii?Q?C2Ci1OVq/OnSwLmNV/ia+9JpTha3kurJHqd4zSW51Exw5Xxc6OhgeU6dPPP0?=
 =?us-ascii?Q?Sw6ySEHaeNIFGQGha/CU2/CyS11PBTYa8WIajN6ycLD/6Ej9z2s90mTMYlkH?=
 =?us-ascii?Q?kK1PIwc9azUOsBDDKYm0sqZkz3Va9L+ufmf/bMvlh2fhaYLUxsYcovZUhv+g?=
 =?us-ascii?Q?lThyicMkhOYlNMYrJLc/3yTbt8X3MTwPJvQA0dxNS+6ZdLmERgk3ujlHNsG8?=
 =?us-ascii?Q?tSf9tV7sqZWP0WT2ts45XMS0ROGo6fdTwc16VmSz9VardRI27NqrJ+TxcGmZ?=
 =?us-ascii?Q?gzodvUf8El0WbEMgjJud90ZNf+oRDLH6VFzOoxqphaHqpF+BXG3RNimzNHoG?=
 =?us-ascii?Q?sbp/dMfnwzHVs4JrCt2pBKpCQpJ7KSHqBylyhNZNLZpw6L/H4DCqiVKTv7Ft?=
 =?us-ascii?Q?VQOAoPM/VitNHqyrmgpBwxXcbD1jmnf+eaMTAm/HWQOv4jqYQtpUFyEQpCZ4?=
 =?us-ascii?Q?LjlviZMjWfshqS3hpgH/0tXojrwtoNb/6N7Ta3JXj/nGtvZaQZWaYsQ/wAFi?=
 =?us-ascii?Q?S20EJBTHEQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: b3VV3WtBeVtIh57lmhli8oFtStP3ZsKOv9Ml+tV2dTvKDgCIo7ZVQREiRD1a0Mql1Z+sbUjjhL6NOOvhpfgfN3qI/0kg+MbxQX6IUQVaqhiPX2beqI4vtaXJG4viUc7b357yUP//CdmAA72e9eqHp6mICYTAfS0YjkcV4hQMyUJc7d8TO9dhDXU0tLESbnzPzN+0vvm/WeorEvsR0mfWt75JBN898fQIW4vi80as0z/h/chrvSeut5KMwdPwBmaRipUZGJLmmGm0Wtu5tyHRMvTJQNu7bXtwVZxXm8NOFs0O+tKc0tv5DpZ4PCqQNMvp77lGQku+KYPP2XeM2JnEOw==
X-MS-Exchange-CrossTenant-Network-Message-Id: cfac1d4e-c920-4525-2d85-08df551c60c9
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:14:08.2263
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h+yHMJ/owd/p1wlXzjHm2VdU+zl3LOktbASQbDLvABQObWAneutvKWnjy5zF7eIJiSXZ9bGvSXKQtC3qJEqQrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7808
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 11:15:37AM -0800, Dave Hansen wrote:
> On 12/6/26 23:31, Peter Fang wrote:
> > On Fri, Dec 04, 2026 at 11:15:19AM -0800, Dave Hansen wrote:
> >> On 12/4/26 10:18, Peter Fang wrote:
> >>> +	/* Populate the linked list. Allocate new nodes as needed. */
> >>> +	for (int i = 0, pages = 0; pages < num_quote_pages;
> >>> +	     i = (i + 1) % HPAS_PER_NODE) {
> >>> +		if (i == HPAS_PER_NODE - 1) {
> >>> +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> >> Did a human write this code?
> >>
> >> Do the humans on cc like this code?
> >>
> > AI review suggested some style changes (variable names, comments, etc
> > IIRC) in this function but this loop was written by me... I think I was
> > packing too much into the for conditions. I'll improve it.
> > 
> > The loop iterates until all addresses are filled into the linked list.
> > And index 'i' in the list goes from 0 -> HPAS_PER_NODE - 1 -> 0. I think
> > simplifying the loop might help.
> 
> OK, that answers question #1, but not:
> 
> Do the humans on cc like this code?
> 
> Why am I asking? If you wrote this and don't like it, then I would
> recommend listening to your instincts and working more on refining code
> until you're happier with it.
> 
> If you _like_ this, then we have a slightly more fundamental problem
> because there's a mismatch between yours and my tastes.
> 
> I kinda want you to put a stake on the ground on this one.

I tried several patterns (including a while loop, and a version that had
only one variable for the for loop) when writing v3, and didn't end up
with something I was very satisfied with. I ultimately went with a
version that tried to do several things in one code block (mainly
writing the page addresses + the next pointer), hoping to keep the
function short. So that tradeoff hurt readability.

I think the P-SEAMLDR series in flight [1] already captures some of
these design choices. And the 'struct seamldr_params' in there has a
very similar structure. So rather than trying to do everything at once,
I can make this more readable by splitting the logical chunks out:

/* The TDX module ABI accepts this struct */
struct tdx_hpa_node {
        u64 hpas[HPAS_PER_NODE];
        u64 next;
};

for (int i = 0; i < num_nodes - 1; i++) {
        /* Fill 'next'... */
}

for (int i = 0; i < num_quote_pages; i++) {
        /* Fill 'hpas'... */
}

Hopefully it reduces reviewer burden as well since these structs would
then be handled in somewhat similar patterns.

Thanks,
Peter

[1] https://lore.kernel.org/all/20261204105951.1811487-1-chao.gao@intel.com/
