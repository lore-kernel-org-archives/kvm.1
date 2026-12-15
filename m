Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330726;
	b=QQ3TObLmJijb1S+cTs2xA4dt4+9eq6R1aZL4o56dkvgPnAQALXE9NXsboY9FW7xWJDFV
	 tVxj+GxbP18YRaHhCTdp7pvYHNyQQepursLMPlZ1S9TyQs/PY9UiLIzeyQk2nwtLmQ+iA
	 +Zzgt9vE0FeAkf9yoBTZh5h1MesLKyxqliWQ/1BennY8LgDDOtRjEUDnPp27uy6WSQg4s
	 QP7ALmw3lWx7clJw2c/ijMZqK7Sw/utfqmh6mTnABJCaPtD49j3/NRVndoF1HmKI7lZ5r
	 Z9UPU9N6eNvcCijtl08NZJ4r7HioLvG9ntx8h6fu9FsCA63892pwTmvuWaNtL59F+Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330726;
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
	bh=MKHtCaDm+8Tx2J9//nckVHHFozbjcBNmC5qfvgQiMNI=;
	b=S7Oqnhm8PP0W4Pk8K7LleQKDZy9frBWTiYzXfoOJdSN3Bag/5vHCxM88DDc3r1AvUGc+
	 xa4A1DKYwFdttVtBk9ubCbQqauzrh1n5WW0DX5uZv6NEhYls0UndmL/6TycrJy48D9aBb
	 XrTUv6J9w3fVs1rMOQjRpkuowgDz29M94HuLyP69gwm8nhJlRycMvq440goYWJZC8sXBu
	 HuNDAUTqYXAIsTUjRNjskCXQfCnHp20jGdRnS40PDA0jz39i9CKKX8KGUhfxckyydRBS0
	 EsQNMglwjXUNQzzPDkuroOiV5V6rS22PEc2j7+RWaJGNZ3w5Z2cgnj8xNyGLUQZ27Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mR5l0D8q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74353606A331;
	Tue, 15 Dec 2026 10:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74353606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mR5l0D8q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797330727; x=1828866727;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=MKHtCaDm+8Tx2J9//nckVHHFozbjcBNmC5qfvgQiMNI=;
  b=mR5l0D8qkIoxEQ+5IYXGynlSq2ZOQ+rOHA5L5n94Y1nVRCG+gbmEZyrr
   g/i+p56+1cfVCJU8EpzYxvCAyERXOwo2jGiTmllG9euzMS4cR0sX/0+n/
   Tcq+hp+8s4R3NCKJUiUZunUy0SEYyMAjLR3WOhgsEVjGBI3CInH3PecOi
   b66KFM0ibo4AD0+rPfLEwQBfAKqfqp6VTfn7ECkI5uBMC4qTaFLIfV4OE
   tqc3tAXNL0aUffSYMQ5dM8W3WQIg3b+ZmrdLWkngnvWQVE9wYpxv4Wu9J
   zFGush3PMGfjp8qEoC/rUeRLNR559SUQvtoaSMYoQBW3mKaZ/P67GIwYT
   Q==;
X-CSE-ConnectionGUID: I5GKTa5mRGSv/r5wAehDlQ==
X-CSE-MsgGUID: Fv51oSH5QUCzFrcYwcyQwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6233605"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6233605"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:32:06 -0800
X-CSE-ConnectionGUID: 14QpqXIaQ3aTdjbNeLlxnw==
X-CSE-MsgGUID: FVTT4wZWQaaYEGc91PjmKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16907979"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:32:06 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:32:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:32:05 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.49) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:32:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jw1vM8N9GLh3R0ekzmi+sXMUM3QoH+wT+Ql7yTWTIGUil5E/sMbpcJMwD2Zp1Sk73R+wDxuIjbibQf5dt4U6/DkSYfhRl4ISkKH/icdA0zD99d2UmeCi+1i/3iBd0sgMkUPy+Lq3O6cLSLA9VlXn0cJ1OKeGdkjTAlYD1Mnv5JHmL9XXWK519x5lRsWbDifdAyjcYrMU1GtyNLpVLgcX0Tcj0uBb6siH3zH7BK8n6U5/8A9Gy2NfV3zE/4Wme3dbrefcEWRXy0/BdfSlJxTXSIvu+8tF8hN2NVbGnUJRtcUgpoRqftM93D7/oHjoqVMoyGYmtAVG982llIC6qlZ4Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MKHtCaDm+8Tx2J9//nckVHHFozbjcBNmC5qfvgQiMNI=;
 b=oWXThZhVUzYmeh8k0HVrNIuC4fckVciDp/esl0FwCAETnyOFyAQCUGjnodfHCePCdcKX7A12NZgMiD80pUr1UKu3HqlRUqQRFUDDyCaGCwdJ7lmNtrh06hrNQU/2UUTZyMDx8VPthM9mI3WLAyYqqvFesfRSIVj//iCSoz/3kYj0orxp3Aq7CoD8fZERz2RInq9e0yA6IZIkF2TLAFkXVJsa06qaZYvqTOdK+ApJtyHcIXMohoGzqTcvFNumiMdLSKrZ5qzVpcoECfaJycgkI8c0v8bpfD1TaRRkIJtBU5hDvylH/MAEGNFqL49PdQmkAcMklzq+lYRVdAomxJgBjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by SA3PR11MB7464.namprd11.prod.outlook.com
 (2603:10b6:806:31b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 10:31:57 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 10:31:57 +0000
Date: Tue, 15 Dec 2026 02:31:49 -0800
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
Message-ID: <ayEVSVnKtGDX15un@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
 <axttgROKUMxHzECu@intel.com>
 <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
 <ayB88djf7jh5hnp8@intel.com>
 <ayEGJ8aFRxekTJ3h@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayEGJ8aFRxekTJ3h@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: BYAPR21CA0007.namprd21.prod.outlook.com
 (2603:10b6:a03:114::17) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|SA3PR11MB7464:EE_
X-MS-Office365-Filtering-Correlation-Id: 9cf45b94-357b-4df2-711d-08df5a96a512
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Li3bbv95Usyf++/yEQhMUBl3kbo8iv5SVOphERsvM6nceL7BYNGDthiwwsWtOuxlEzQstlgmdIqFMhaDJLwWWbXmrXospx/MNvWIOKuzob37vKYaUug5dOV6xU/zpWlPSma5v+ApW9V8yMjjgWfXaFtuIe48njFc5hlmr8Wyzw3p/rSZJf11eZ2V67GqfrgZy39DXi9wNXRnUN0DHsRzx/IL/FwwEWmDBJDWkWSW7JyAPgkIBH43a8NdNZOdCmQZNqXAGjiqizmEUXbhmUIpqG3FRlgxJvKcPJ7UNkgBmVuCeEcFYMP3q4uK6YLAdXsDwbIG2EpdZyR48SCAaLU1K65DbNKTa3wJzRPCwLsZQWRADMfGOTD1BSISD9266VV+ESnASqMbnuoTDmxBp8X6Sx0CIm4GUjWayGsEn32829ouhmCQiMDU6RG9A+ZMSiNFjVg6Sx+CkHQjXNf7R9l6vqBx/sVsZLpgXY8RPqnfwN95vGJGNkeF6P9hMkHkyn8PxwZpJa9W4cFgOl9H6Lo+vuv7CwixyKpC76ubQd6r+4NWDkem1xF0v3S+772LUtP7dr5MXWuaWSh32CIe9aXrbAsvl1bwdGxzhfAQa5aV3CAA/DwEeVbbNTp9Db7IY8RDHCgKZiPbWNIsd6ZAJ2C3lpw0KuVmbv++p+we+jdtuH8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?t820VC8i9QTo/H2ktY3BqtOuB6YCc0GpfYPhYHwYiVU576RfDfpQW24XR3za?=
 =?us-ascii?Q?kskEWuJLmLoCgcgLG18ai8pwZtswhb1Q+Ukx9CKBs3gpdMTT7UyL9p7/Gu1B?=
 =?us-ascii?Q?zXxV3yGMtNxN3WTHFOoT34zwFkUie7my2Pu1hdhlR6ZNkw1XK5Ou24RIJUTs?=
 =?us-ascii?Q?gNdyAItb43SzrDHcxowDuKRFFEN4Kw0k3p5ZqslV69eEwDvbEnjTdWg8vYYH?=
 =?us-ascii?Q?LhkRN6T/NfAxNlNB2VLNg8kTdYuWVq7mZQZmYVBs3PEkl0o1jzLB6+Z5ZShP?=
 =?us-ascii?Q?uGIF49vQenrX1nUb/0rOk0J7Q+MY239yHNbZnmFYPQbZsqdq+kj1tGdeUZrW?=
 =?us-ascii?Q?ett2ttGp9GU//6XcLMQMwmcRtcTB7w+PXwfGHmCNF6JccmGtVQ2SB23fUMyF?=
 =?us-ascii?Q?rG2lDdPcyd9os0R8D8aFg04Qdi/qafWYre9AOYYBL9HrkuWBZA8mi0cRp29W?=
 =?us-ascii?Q?sLgRYrnh0vde9sXVXy1RfI8AWIAvp56ibAgFsKSzPUvAJ9bCI5+uEK0uOODa?=
 =?us-ascii?Q?EcSGpIvZ+rLVLcd/gwm6e6DsIb5KNGqMGSb1qGRcqCPPgOc4qRuwUs7VdbhA?=
 =?us-ascii?Q?OuWqZEDrrCkKR0/6bM0pVrCBSPgc5VgmzimoHAwL1qoYugej8XZyEZZWs2or?=
 =?us-ascii?Q?guczMQZcCR3FNv/0SscBpRngF/+Elpi7yIgdwu10cbbd5DReifp/Eqp6ggQH?=
 =?us-ascii?Q?MfiH4+iQiWlNzBtNeAUOF1hwEe/SsS8XI7UPsUR3O07ynDjqlK+t1KGIKPZ1?=
 =?us-ascii?Q?Z2H4oPYctpOuuvXIb62sd15wP5SKK/p2l6W60NYWwEEzNIOD1JWLMsthHmCg?=
 =?us-ascii?Q?aPI/1SinJFOhPhXM4dB3OXJbhNWXXXJG+vYA6ADorJtbb0quJq5Qb8byEa/L?=
 =?us-ascii?Q?uOahWqJQbCKRZT7vwHIuwWhuYB/smyVaiHeev+u5RiOazObmz5BbLR1fQUos?=
 =?us-ascii?Q?pOyu36Qp79f2iz34IV4npSvzkZ6gOUhcvbU2nR8/XHfFwe486CpV0qxBVOnr?=
 =?us-ascii?Q?0itYDNVF3pAfDIK9b9HfZO8aHkaY4uH2nXSx4gFwlBC8REGilk+0Bmpqfklj?=
 =?us-ascii?Q?peM6xew0Ucd4+0pSSQCLbePvoxqIfVUSYn665/L7bdhpO75XRlwU72iP/zcp?=
 =?us-ascii?Q?6MMVIY2oEIJ8lPwMYzpGG7ajD6rbVLNeP9N2eL4f60TsbUISafwhwEwz6dir?=
 =?us-ascii?Q?frNU/TO8qcNj9cLMKVNWdRLnNMITVbFN3hoStmNqEffOYhjDuUErOQpqHI2K?=
 =?us-ascii?Q?72KsquTe5iHHjm+vAwdEYrEp5ZPAZAkYx73zFtyCToa8drPr/bz+eaWYzTyx?=
 =?us-ascii?Q?X5ODwWsbKoqkuKPhzxE+RCIMHnO4qhcnMuHHbD2PAY/k53NKaRgTGZWq6G09?=
 =?us-ascii?Q?MVFWbZYPIb5/epw6WY9SIrClYRnFntnVshi8AHioS2hJPr+NlGJSCRI+g6el?=
 =?us-ascii?Q?thmL2I7MiM4kXfPeOvwLbuVfKM+0ESWnUa1k/Pc1SoCEklMX3XHn3kzxOzNH?=
 =?us-ascii?Q?fRf4LYYiEts1dn0+a5XSO3K1N3LyonWV5Uki8B8rmM9KqX+IMcnOaGDktgaM?=
 =?us-ascii?Q?Kdtz6ZtV8aVtwMoTjLmgzqe2s2nAYGNtpKRcRVADUthvXCvJgoizGvCjnlbH?=
 =?us-ascii?Q?WE3I7MrT78SJ8VOp31uue0Ut342WTIwx3kk/aTkUgE3WFmv0W5qkCU1had3a?=
 =?us-ascii?Q?5tFiT7ijX9+Dh1JXGGhGjCiTBWzvhzajo88cFO1gyT5RqewzOdOVJEOt3p0l?=
 =?us-ascii?Q?v7/1wxJr4g=3D=3D?=
X-Exchange-RoutingPolicyChecked: D0QDpTdtJmOltEaLhUTWnppl/hZh8Xu4QpjJTQDCo179qQveEkuv2T8Daih4NTF/olpjhgaVfwkXVizAorqwro1EdIwLNW7ws5QorAtRU+buP4xVeB8eXNY+B2QtvEGstoSmZh88nBi+POdNWdIxB+F+qCaLnaw4YZmJjT/oCgDaMbzeQsjj1r35EX1g0nWBNeKXP6Tm4+hm5lZKmGIiLA9tCcBc+254cAoWafABtUWxulIgSvO1zOfmrt9qyzM+E+LgX9sP1t0MRHnaPNkOX3huS3IZI3aBvd7XMvJ6Ij2EgQ8Z7xqUUS7arcse9Hx3bLDUrYP/1LLdfnSNRRWjaw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cf45b94-357b-4df2-711d-08df5a96a512
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:31:57.2111
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A9cYbPSCQQ/Ddkz4gfuqQL0LB60TbXe/bkN5r/MBkNTHZqyudYQtv37hRFMQZWu58zjuLSjeK6wpoHbMNnGjZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7464
X-OriginatorOrg: intel.com

On Tue, Dec 15, 2026 at 05:19:35PM +0800, Xu Yilun wrote:
> > > 
> > > No, I'm not suggesting any TDX module change right now. I'm just asking
> > > the possibility of removing the session_id IDA management to reduce LOC,
> > > e.g.:
> > > 
> > > 	/* Explain why use hkid for session_id arg, if feasible */
> > > 	ret = tdx_quote_generate(&kvm_tdx->td, kvm_tdx->hkid, virt_to_page(report),
> > > 				 gq.report_size, quote_pages, gq.quote_buf_size,
> > > 				 &quote_size, &cmd->hw_error);
> > 
> > Oh I see. So how do you propose we map kvm_tdx->hkid to
> > [0, NUM_SESSIONS - 1]? The module doesn't always provide as many
> > sessions as the total number of available hkids. There can be more hkids
> > than the number of CPUs (the oversubscription case).
> 
> But from your description, we are not expected to play well with
> oversubscription, is it?
> 
> And from your latest reply:
> 
>  1. TDX supported sessions < num_pcpu		=> -EIO
>  2. TDX supported sessions == num_pcpu < num_vm	=> -EBUSY
> 
> Do we really have to make so many policies? I actually don't think
> userspace can understand what they mean. Can't it just be simple:
> 
>    TDX supported sessions < num_vm		=> failure

Hmm... I was under the impression that oversubscription cases don't have
to work well, but should not just fall over. But maybe this can be
improved later and I can just keep it simple.

But even if we go with "TDX supported sessions < num_vm => failure", how
would we map kvm_tdx->hkid to session ID?

> 
> > 
> > > 
> > > > But there is no hard security
> > > > requirement for a TD to only get one quote at a time (even though it's a
> > > > common design choice).
> > > 
> > > The kernel doesn't have to retain the same flexibility as the module
> > > provides. If per-TD quoting is what we want and the fw ABI doesn't stop
> > > us from doing that , we can implement our code that way, is it?
> > 
> > Same question as above.
