Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892460;
	b=K4jaVvjB6ifMhn029zAPOHsA7ICw0AxusNup+SvNZPomiUPtQ9FRGYkUZuN1uf3beSlK
	 VAIT82FsDRmC83/+S9oIMMcwUqpZq5/s4FROzt7Dly3fztjkxZPVOmzUSgIlow52/pGcr
	 inMD4zsKGibDKdNo3/hPkjNB0kIYhFShWKRz1GIgEYRPBR+kPaVa2C3WBFk83LvfxuZ/O
	 lxv24dlHYnrBC4XGQx8bZAxfVR5CbdIzLfRoI4IWf7yYiqG7ypMq/5ivm/mE84RZxCtjw
	 nE6HXI6/wPCKABJxS+EU59AjYN8bxoIXEIHNd/8GLWHTdvxCHqNy6PMzOdR13wiHCfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892460;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=DZTOI1UKB81snCSyaMPRjSzhwC4IZT+w9KXswL5Pd48=;
	b=pNPYByqF3iq6w/4Da2YWLIfgl7gIMeuwEuvo8UZDHDLaZ9VhhLrnvHaa2GnMJyOkChbg
	 coP+YNTT9cnJuYkDsymPWx+IJOPL+4UXz4Y5awOAbOXFgdF+oDnhArlvMjS7zYymRei95
	 CF5EKqX3X4ecM/ftZgv9asFNIY/YO4YkCpfvgj1tVIjVN+GccDRuWJtY04stdt8Ivv6mN
	 Ps8s0a/e7ntjF0YAB97O/i4zIttHAh/10OSlSB+FFdUfEixZ8ACwNN28a/Lpp7pvGA7CX
	 THEChbwSWiIW00g2N+ohqCnpskMp1XM+S8lE8ZDxYrBLdNYk8E52k6iq+5BBxqbGkSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PcYtzDx3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C355606A323;
	Thu, 10 Dec 2026 08:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C355606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PcYtzDx3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796892460; x=1828428460;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=DZTOI1UKB81snCSyaMPRjSzhwC4IZT+w9KXswL5Pd48=;
  b=PcYtzDx3en5denWriHfXW5mmxvGZ7FxAOxtoSEQKqvIMt+SLyBXd/I/Q
   3KOxHWN1FG5jOz/A255GOHJsR4Wb+37SXo4lfOUuuMU8XVJOCQqD+u2cQ
   FE44S8orvUi+tb00Nz0sAi/ocsL0nIPLnFduJarUL2nPxJwJ4Pq7dl/rd
   LXhb1hlV5vUrZx93goZRGjLOW5bFt6Ml0kdFGR0OXCqgSh2HsWhmVhklP
   ZRmT9KghPV5dLfodNVpBxY/Quxpp3pG1lSm684gMAyLP32urljRPWFHkI
   KsFg+CeMuGgTBdu6CRQcICD75ooopzl1P0TN0yFJgXVYHQVn4Tamvu2gG
   g==;
X-CSE-ConnectionGUID: aUgqPfQBTTmC50OiZtLdsg==
X-CSE-MsgGUID: lrupFOFvSVaGqSM4y3EejQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5801225"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801225"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:47:39 -0800
X-CSE-ConnectionGUID: WT4jrqmDTWSwRauh4ViMYw==
X-CSE-MsgGUID: U5xJaBKpRUC4JUljjoJr6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16140743"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:47:39 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:47:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:47:38 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:47:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nXnx94nnwbpx69dnXJwmwbnnJRtiTQLwygQ5JHt5vMDui+JLeeY3Qp1VZUCeFC4Ch7aK164F/a+qwjW6q9CQUqX1gwNwRnpIN1zpiKdE8kRJW9nQA9hN2Nts6OvxwVdWnQ5UWTAbxZpjgL0nqEF0f59+U8g9UgjjF7tgabh4UeLYtpg7gXqZsdJdVmtANfJCQxxn4ffbia9bBjPWOmtCckHFeMy7qgahd+Y0y9pMleQ7u3g8/9ZewH9GAuLaqunHRW9xkV6M2W7GhpjAzmG9JXrNevuIO3g+sG9S4rPuB2JcP683G8EEWWG2D6B1SJeXm8fvjWf1BBdBEFVxDxYQPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DZTOI1UKB81snCSyaMPRjSzhwC4IZT+w9KXswL5Pd48=;
 b=UH2Xrxw+aAdSgIlgUeEXGCF3eev5rkfglK/4ffqJEDlYV+V0GJ9E3Fq4WyE+uXrA3Yr373p9+qyM+vLek5w18MI5ceOFOe6WyuBcmE1mWeFv0LZmNcE3a/lRYRBnsgbvbeYxodw4hxHDYZ6M1hFlhv24DdtBRUvIK989a60mD+30zp/Tun+Uz9Rx/mksHwb04yjnb60c8ZlUweNWdjzB0VdqBogv/K/csPli3NlzMLC9rBH715XGuofhugXrhtJQYSDkka0n7d0+s0/4x7HoreNYKbu5gBQB5IL0qNx2bGhFctLqSxIBYJfg5PNf3DuDn3OzT8YRri9f7j4W+8QyMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by LY0PR11MB041356.namprd11.prod.outlook.com
 (2603:10b6:404:215::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 08:47:35 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:47:35 +0000
Date: Thu, 10 Dec 2026 00:47:32 -0800
From: Peter Fang <peter.fang@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, "kas@kernel.org"
	<kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <axpnJPkFfnrGhqsj@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <ce0b31532b3f3ba2db1de30608127146b442feb0.camel@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ce0b31532b3f3ba2db1de30608127146b442feb0.camel@intel.com>
X-ClientProxiedBy: SJ0PR13CA0222.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::17) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|LY0PR11MB041356:EE_
X-MS-Office365-Filtering-Correlation-Id: 8013c6d6-c1e7-430b-090e-08df569a3ce9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|22082099003|10067099003|18002099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: LCqgc9Ti38kJgPywEpcpy2kQUv3c0pkWZrB2tCkbgmdkPpOuMbZHg+7zEixFJuBTXdENO+Kma9qoKUhKzQAUoBWEmyZcT/iz7zDu8FfM8lZDuOQgU9bJpifzKNfZxN3tMrfQDLJaWJabmECtm85pixxq2s6k/bFxQJ0ilZCUuNqPhRpe+GHJaO/pCCUAGdurlUzEceCNiPdbfWcZNVgBu7NlGyMLthEu9OO9qW/mG3EbEu4Zsm3H+JVVRTi/hz4pzO8JnfsstSYQWTLLDbE59GNeXoIknsWTqzfTfuWRDPjHQmd4QpaFCoxtGpacfdVqWlXiT0nHcpWqz4UNhz5F2lBh3MO7K1y8YGkE7+zkTsSdobU5vx3pNxsZDWQL1bDL3nyHPauDWdmQ56T003IFhfombcfMH9PflDKNZM4yCcKUFQTwr2ZErsp15P0AZlpEnjMBrYxDMJkJZZk7QQmc9DUWo1xldiK68et1dOdJpdtUx+OR31LWVN/dyPuEab14hm5d5Fo2JowDxMKPFmaJ1BGzI1Wf4bJK68FhinUlc9OtiBINr1tsqmIUVEedikjvUznWz3z+Vr9780eG+Akg+F5cyKE2L3Mgmqkz5VV9JimgPSZ7Ja3IgvqkvAFOfVfVzGlRueSrb/4UQM9Y8TvOYa7YwMbSfxokWcWMbTMDnAA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(22082099003)(10067099003)(18002099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDA3bWFNa2ExRStKUmhRRk5QMDE5YWFmY3p5NWZqTGUrZExTZSsxN0JQTGJy?=
 =?utf-8?B?aWIxOFJzWTltWW42WGtiNno5enJnYnB6b2ZGNStEeVFQTnVxVjdYVzA4cHhI?=
 =?utf-8?B?MzNkWDF3RXJ0SVN3K1BEM2xlREtnNm9EbjQzZWx2Ri93MFd0R1g1QXRWdVll?=
 =?utf-8?B?ekRVcEZTdk9EN1JRd2U0QlZVQXlUVUZkQnptOEtpMTBxWjlyM3Vsb0lOaGxn?=
 =?utf-8?B?bDJlMW9TanJ4bU81eE1zY1pjWS9MZ2h2NDNtb1hwVUpPd3crZG5sUklrZndn?=
 =?utf-8?B?ZCtjYXEzbFk0alpEblROSkdXWWlsQkZ3M3FOTVVPcWJjcmZIdnl1cGM0WU5v?=
 =?utf-8?B?dTdHNmpnNEQyZDUyMGJYU0lkMmlEOVZjZ2kwSC9LdVh1TTRSZ0FzOGN3TjNW?=
 =?utf-8?B?SUxDTTNDNW10MGxhcVJzVUtWdEs1dEtRVG91elRhZmdrdXVmcjRMZS9neFNa?=
 =?utf-8?B?UWU1SFVoQWQ1SFBETTNOUE9abUhBM28wMmtmUW12K01DYVQvUXhISUZKai9o?=
 =?utf-8?B?bE1XdE5iTTZCR0pETGpHczBTVGpKUkJTYkFwS1BraU5UQ2RnUnlWc3hyNEo3?=
 =?utf-8?B?RXBvbVp0NlJlMGlEQVMrQTRNZXJhWEpNVy9OSnAyZjFGVGE2WjFkdGIxNDM5?=
 =?utf-8?B?USt5Vld6eHBrSHlHZ2hYRE9YamdnbHRxMHZzMzZKMCszTHM1UlFISzFuNC9I?=
 =?utf-8?B?T0piZG11NHNKZFBxdCtJdjNzR3BHeE9ON0hPbnRHdnJ1WjRpeTVwemFSZ0cr?=
 =?utf-8?B?VkplL3l4dENaSlJlTmY4ZnZNa1dUZmZzSDRJQ3FXQndOWDR1MkxDOFZCNk94?=
 =?utf-8?B?Z09ET21CMFJydnBrckQxTkhHZ2hUS3lIWkdRZ2pDQWFMbWZubGVRRURIVFM2?=
 =?utf-8?B?ay9rTDFjcDRFUmF1QzJpa1UzQVlPWjJpcEZ0NjJaWCt6K2NhV1d6cFJwMzhG?=
 =?utf-8?B?UnhUc0JhVHFTZlFTc2FUejRwNC95S3hjcmtrRDV1ZHdJQnMvWS9MZnBOSEw3?=
 =?utf-8?B?bGZFTkxuWG1CVWdMdGVUeHBQRWQ2aGRXM1ozQ3U0U1V5OUZWazJlUXd5aVRy?=
 =?utf-8?B?blJWY1FUU1FIelV0SERzQVRueW5zOG5QMnpDeFREQnlqdXhqTlZPTXZlRkg5?=
 =?utf-8?B?d2pocEhPMTJnWVRDNFNiVm5LOUJwaDdJWGxDQ3E4VlNKazZOM3JUa05tUURz?=
 =?utf-8?B?Mk0yYU9tTzBHQU9KcmlXOEtab0hpbkEwZ01ZSWdVTS9MYy93RnJ0YmVVWE4z?=
 =?utf-8?B?QlNrRDNZenBySXlQODNvcUFwekVnVnBoempEdlNOVFROdDZZNlFnc0VhOEtB?=
 =?utf-8?B?aDNEQlgrd2EyS1ZENkJlOW9ESTJaU2Q5Um1VMjFQR1V2K204ekw4czNvSk9L?=
 =?utf-8?B?WVFBNy9WNnFFcFRhLzFmUUVGU1ZkdURVOHlaUUxmQjdqTWhHbXAzdTF3YnBq?=
 =?utf-8?B?Z0hFYUg2aGE2aXJDNTFqZ1g4ZlYrcXRsdGZjWjJyc2FVY2xJblJuNGRuM3RP?=
 =?utf-8?B?ZDJ5SzZMSGtkQkNpcmwvMkJEaUpwNG4zdTlEOU5nSjlVVXRhc1V6elVwbExR?=
 =?utf-8?B?b1c2bDIreHo3REFFTnV5UDlCUmF4RGtyS0QrMTFpQytMNHN5RUdjNk1nVS9F?=
 =?utf-8?B?MkNCSXlPUFF3bGNyRVY4bGU2Q2UvZ1cxemdrLzg2Y2toSWVhWUxqWWxKQ2hr?=
 =?utf-8?B?T2N6VjBjMVRaYkt4SHVqWDM4Si9LZC8wU0pCTHY0MTZmNC9zY1MyM2ZyMmt2?=
 =?utf-8?B?OFdPU2VySEhxR3VBeVcycHl0QVE1Z1N5dkora1A4Z1FjRW1QSGN3TXFPU21Q?=
 =?utf-8?B?c28xT2k1aEMyNVZ0QUFjUmUwYjdadS9RTVZ2Y3pENE9FZlByWXNMVzI3ai9S?=
 =?utf-8?B?RHg4d2ZkVWJQZ2JmUFlOL3AvVDNXZkVIekkzeW9VVi81R2FYbGl5VUVMNy9J?=
 =?utf-8?B?aVBHMnZMMXFNeWRVNnpmNW5MZGc5bTduZDhPNUtJeE9lb1RETVZZZnV5Zk80?=
 =?utf-8?B?OG9wVm5rOXVQVnlNVTdiTnJURERzUFYrMURTdjNPekJ5TmVWUEk4NEpiVG84?=
 =?utf-8?B?NkJZYjA3RGhuSG5aWndiWjRIQzdPWjMwbi9RZ3VqdEJjWThQZ3Q4NXlFNTE5?=
 =?utf-8?B?RTc2Uk4wT3hqVmN2cG5WRmlFR2VWei8rRVk2QSt6WTEvV3cySi8rdHBOeXFM?=
 =?utf-8?B?VGRtVzFROWhxOUZFbVYxaTc4WDF6eW9sam9GL0t0bDZlaWlFTUJMcUdsY1cv?=
 =?utf-8?B?MDFzRlN5QTRvejl0OUMxUUMzbEtGMW10NXpWTkx2bDJRdzdlN21sM1hKTTFj?=
 =?utf-8?B?VDlYYmVkZGpYd3l2ekhib1N0UVN2RzM2a09JOHRmMXpvKzJtVXpXZz09?=
X-Exchange-RoutingPolicyChecked: k/4O0G1UuoSwCYL0rxvJPeLcilUeeNu46iyWDHJv9OsKsDxOFcSdDouB32jG4HVdi7IQWSx+pJ8vL0AivUkawg2a9OAlGRSCVV0tFyKeWS2IosTGROmXF5gEDCAaCw28kup24v7JiVYR8mhnM2WGBl94KpMW1+Vg1dLjLllfDOBpIn4T+mvfsv9yitUk2PWCFzVYrbHQSq6ceNOTmKy3iPcJk6lI0vu0zzWeJ2ACoyHAXrux91/9L3/XZbBLAspVYNXqeSVMfW/pp7elrkqWknLhCQyveE6dX3JCuO1jcRCA64Js1y6/PqaKvsqivbZeeSGGtPOFxPxJM3RiL/qvbw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8013c6d6-c1e7-430b-090e-08df569a3ce9
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:47:35.7801
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7MafezcK3pLcKQdbbV6LR3jauJP57RqbNuiXl+nUnCcerR41fcJTVohVoNvWP42o/DobM58jksx911o+TmI9Ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB041356
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 07:09:42AM -0800, Edgecombe, Rick P wrote:
> On Fri, 2026-12-04 at 10:18 -0800, Peter Fang wrote:
> > +	session_id = ida_alloc_range(&tdx_quoting_ida, 0,
> > +				     num_present_cpus() - 1, GFP_KERNEL);
> > +	if (session_id == -ENOSPC)
> > +		session_id = -EBUSY;
> 
> This is a bit weird.

Did you mean the "session_id = -errno" pattern, or remapping -ENOSPC to
-EBUSY?

Perhaps this looks better?

  ret = ida_alloc_range(&tdx_quoting_ida, 0, num_present_cpus() - 1,
                        GFP_KERNEL);
  if (ret == -ENOSPC)
          ret = -EBUSY;
  if (ret < 0)
          goto out_unpin_quote;

  session_id = ret;

> 
