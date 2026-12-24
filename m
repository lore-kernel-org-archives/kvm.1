Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798085443;
	b=rdOVIhgGtXMpI0FLgnDpAw5HJVYbJyHRPyYOWK9xMbFhQeTnOOHP4NhTGovxbOD1FgMD
	 1kLev7dut3sRiTxu/8IsLVw1qIVZ5CS7OrpERXFVCgashvTogQbnJFf+wwVenSP+9zhRk
	 XxlJgFDSDO49uts7hEAKCDZFjqG/hiQJLP9LI+/4Iz2a9L1ArJwRJmRIXr0XsryGye5I5
	 JffvhXFjeI7nyp3NLOu844vBJJo1+pjCyBehH2kD2DnfjDNPEumlDnzb/m4IYEojDyBpo
	 9ygSo5Y0CHX/W2GY+CR/iYm3OAAs7ugcdHyZHJSDOdEUOESFWaqKgj7cobHpr8HSnmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=VvSwdyPRjy+L7Xmcg45d4qV1xOq5oUDt+4N5V5H4HC0=;
	b=WRkAwe9C5w05L3UVFUMiozYX6LArWm1XIrN+7b/lapIqhL1eNYuU4V42aDZEY98ryio6
	 cisPb4fzSrmfnZSTrOTmA+Na45rhTA1S6HiyiXsfUD5p9fxvac6iJ+/60w0c74d6lg9sv
	 fRNpchWdaT9ASGVXDh5zq4i+AWcWee+Lgp6LSkFpcJARy1aZqlH1DMolOr2KjL/rIYHbW
	 eufw9PYSOgK4xsEvLQFKyk8E/N0cFvCrjpyae3OiSKH/i0gzGrtKjXvNIsUwjqvP7oxV/
	 L60UMuqCwiE/W54ZcJMA1WmmElJeKiyB8fwlNjUxvNdKHF1cK3BYp9Qszr3/h0monGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ihXZhJ4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7133D606A31A;
	Thu, 24 Dec 2026 04:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7133D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ihXZhJ4R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798085443; x=1829621443;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=VvSwdyPRjy+L7Xmcg45d4qV1xOq5oUDt+4N5V5H4HC0=;
  b=ihXZhJ4RIfxwDKDuGEhoKtP4Eqn6jRxHbVAV5WyMPXLpLQcNv61lf/oJ
   WcyABYu+Wc6VM5AEg2Aja9YUwHIBETR/Wcb2O8lqn1wIL3HFXey+5xg16
   QviCPwHcgML4Q8IaDT8M5Gv9Jpeuu+0d0tXsVyJh7uAktJrz50cmhxLiz
   VylR1V6IZyX2zi4Re1cJT1/+KeNKudfH3CFl4jpGNJVCAliU5lkH2wCzo
   T37O+mpPLNeJ5AdfgMbgHi3VOVrh1TLG01N0vQlOJI4dzgZCN8QeZwnOX
   bihlWN+5/mIfFTIUe4HZhxtCEETGs9UV0LfS9TqBLqMTmai+4zA/odPqd
   A==;
X-CSE-ConnectionGUID: FwteeNyAREmKNePWHI+tAA==
X-CSE-MsgGUID: VoQnUsCyTrOJvkESVHXrzg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7172243"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7172243"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:10:00 -0800
X-CSE-ConnectionGUID: kjr29pZOQVeKvUJtzO0Y5g==
X-CSE-MsgGUID: veIU2nYgRuGC4c+FhBUl6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19215734"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:09:59 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:09:58 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 20:09:58 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.45) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:09:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EZaV1oNRPPyJMR2PxOpl8I0mdtjnHgLhzVLzeGzxcYozGctJzZSXERuQpltr0lAMwa0/43c7w/9DbxtH6cdKLTiU5sD7ahKoJ/YgWgR3okV1BJ1rxMNXolKHBDbDTH4oNFmgyTiZes8wT3viqjQwZSy4u4kq4Pq5tAEXQYhSOKZ1TCUzWFbUfRi01r5xcTWLAUQlk57QXWJFy+3eJe2+92gwze754vexwpiJNODM4YHqXpAcjbWwfg9fCjgrRnz4oHPMLrzmYMmRNWNVKQrB5w7Mz2hl/x/XcL/wfZLhXsbXLbW2YJhiggLF5yTIwEMgtiNlwPb7WwDWT2rKl9JaRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VvSwdyPRjy+L7Xmcg45d4qV1xOq5oUDt+4N5V5H4HC0=;
 b=mik94eb1QKro5bFl/2lwYBtWH1ILAmA1rmFcmXcWwBlD6HbqCViogPGjnRpYIJFAdk6hNRuSeQXroB0wylIab8XN+pVHltF7bhvUXNGBE11mcQbkr1nAhJs6/Zpc/32abHRwwu27tKDCfnhXPyIf/JI+lolSrHlvYXYKH1boyL1PPmWjJRpLj1G89y9gpHrQlCKkbnrwVLhbUBh/CENA4lYNEIYCiyB4IThOITun4/nTR+6EnCH3+RsVeDvk/jWarOyz/2Nkxu0Rum1ryDK3oo4WW847lLllQFBGi8vOVeZ8gc6x2TU9J5TDz069L0H9CamIU2PTxE73RJs04L+HQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH9PR11MB016272.namprd11.prod.outlook.com
 (2603:10b6:510:3eb::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:09:53 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:09:53 +0000
Date: Wed, 23 Dec 2026 20:09:50 -0800
From: Peter Fang <peter.fang@intel.com>
To: <moe@flashbots.net>
CC: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
	<rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	Erdem Aktas <erdemaktas@google.com>, Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, <x86@kernel.org>,
	<linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH v4 1/2] virt: tdx-guest: Fix timeout detection in
 wait_for_quote_completion()
Message-ID: <ayybDtiCCcc2OATv@intel.com>
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-1-d89f26854b88@flashbots.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-tdx-guest-quote-poll-v4-1-d89f26854b88@flashbots.net>
X-ClientProxiedBy: SJ2PR07CA0012.namprd07.prod.outlook.com
 (2603:10b6:a03:505::13) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH9PR11MB016272:EE_
X-MS-Office365-Filtering-Correlation-Id: d18f1848-8604-4c11-b17c-08df6173c2f0
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|56012099006|11063799006|6133799003|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: BY8bgQ3czJeS1UxTWK79xrC034Bs1fj1ZtJo5c4/3LpkPyRLOKfK0N4o2AxIFaSGg/dLXUsMvcxvw8Ypj3bphmzT52LbXhcOm+/Z3jDkjcGyGE/qjXulhbI3LZcfb04GisLysd5sWdLkfyTihi8PKCWr1UdJyIOq0CQndNUO3+vM/Amlzw7r0aQgvVX7pneaDY0MJXwnfrXem3G0cfObNspPHftX/w2SprkYPyFdz5AL2y2hz6mrcv+UKK40gpZxmbzftSdNhc5ExMAWaSJKqcvGegrSDctkDuwM1SIwomtnMCvxadoFBEabiiGqVSEi6ngr4T+/6csgUx6ckGkRr6h1/6J8t/RBJB9V+qKmVo+IPuYvVEiU1EnRS6Ik+7pI6q4EpDAYfUWU6no644NPITyjtxpjH2NZC6bsNV6Bv5MqrK95VpQWKMRD62oSVFuU948RMeMe99fRV5ESFuGCqE2Y32Wpfk56sySpyMCAPOAmjYso9vr4l9n4OqPQ+IZiYKLDTmS98gpzE3uFm0NoE1i8krotxVguEq0zmzDLASO6Z82RtH+7ZF3S0arEJOAIWXOpIxqbNouDN/ne9Io0XIpJffZUHG8/G7CmmJKqFUDd7To/uxT0LHp17P5yTxBBcTn311k8WtTF7cwmDe6TxL7LaA7uu7azhz+Upqi6XAU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JYIa1djIAuohINpZ6F7zpH2GTAg0O33hlZljq+CDsQfY2XPfSGH5B23CM4Jv?=
 =?us-ascii?Q?YcCyQNfIHpSTQJZ7v/84SebOEM58atNWO3wE0K4Xto3g4Ld/7qu9toJOGlc7?=
 =?us-ascii?Q?sGa04hNmPD06SeorVpapGm/qFRW/71cto2cQ/9G/mUsdk/Tg/2FsG/jQnGoq?=
 =?us-ascii?Q?kQDsFo5PKBpwyriEznz4nUEfXIkyXuLEYcvL6tusel0MpYxDDiYV77D59bjQ?=
 =?us-ascii?Q?eMRDRFxeiLw81EUi2hqiM8InUDYmL7H6oN51BbsDAQe1s+td7yBGFcd/zXRF?=
 =?us-ascii?Q?Wbkxi3W+WATZr7BojQejwdnU6Hi2yrrncM9Q8v1HfCzxuWWCJWPjjlx757vb?=
 =?us-ascii?Q?3szidS1y7KadTFtTdmbLDvIpnrkdV1/yphjpTp2CnlH/osqO00ujf+BQcHN2?=
 =?us-ascii?Q?lW6UoenC6QSDb0gvtFoU1uAbqD7po6WadQ+a4P2OBMjKgdbxj8++YIk9ctZE?=
 =?us-ascii?Q?q4YFjcQS8kgx6Fl13NpQv5aVuxuB7UKuZWdMGZLjB+bHQeuKWMvDpDH2HrZf?=
 =?us-ascii?Q?NBNXgySYGJz5vzujZzSACNWWw2KnHgSCQXs999I24fPtGTQq9/YikIZh4J9v?=
 =?us-ascii?Q?UvCfvrYBkrFZnMhmSx8ipPDzAPf0c2mjCcpyNn550dRo7PsZnjAYg+yFLgcD?=
 =?us-ascii?Q?BuA617+5NhTntaj3NXd1uGqBk0GSuxnKlzTyZ9NYgxyqVTrPLi40i2x46iY3?=
 =?us-ascii?Q?GMaweadmBh2TvbC8DnMsPAcx7u8PtiIeXtB2aHlR7Y64pr4bG1DlbVjh6eYm?=
 =?us-ascii?Q?6kl/0PLjVRUKwjq+qlhMkyA9zEsp0hEIa91YsmPCoMgPOwA+kPddWaHCNEcg?=
 =?us-ascii?Q?oW7PG3ax5E6alXljeOon+7Bd2pVaFTerT/thp222pBP7gtUNrE5bPL2PdS/r?=
 =?us-ascii?Q?DwsYwuBTBa/aNJrqwpR/v4NKDouxeFkL94pRhqO5/GXQIn75WbBc2Jf1jgdU?=
 =?us-ascii?Q?skjOvTj0V8IDRMjutupfOcM6/niCPIZdXQ7PkA9qf/ECHf7kLKJM18TUIySR?=
 =?us-ascii?Q?9/PzlrbKzqvyEoanCr5qRYOsZQnZNo1xFC9sM/YIPzw2VGaOkmvOvdw/Xs2i?=
 =?us-ascii?Q?uBc9pOnnvlDSbV13xJeFBA8695EwXhcoJBJDLdJV4RnhavOcrccnAxoLVXpa?=
 =?us-ascii?Q?/7dbVr21967S3zTBIU4pwL3pQeSos66DnimyYhgCsAENebaq0rJZELbRw6rP?=
 =?us-ascii?Q?dVe/qLQLumOqzVuAegamTWRVHx1W2SXGesRRZJGgzNHNphj7tMyN1qRnAwRf?=
 =?us-ascii?Q?+Wle3qRNSbDYNbGiiboKFWKlZ0vbd1+3v9wB+8nEUh/Ed3wFnoVibsY5AUtB?=
 =?us-ascii?Q?qmgO4MNjl2brN4WuagMKYH6NNENfjM1ljy2yBv5mQJ+/lNrE7EguM4PldvfB?=
 =?us-ascii?Q?DSJlaoq3CjkM0karV3U0wYPTrCND+VrE2Nkl7cjgRdeRJE63CTwao58EaqIy?=
 =?us-ascii?Q?HpUL0clAsv6MaSJhi1cUmOKNcEIaOKs8vs4B75BLFqv4VI6RHKRvKEOnsZma?=
 =?us-ascii?Q?ZwJUPvTZfG+TcDHuZlGfwk+h7vpZ5nl0qYEkveWTyYJaZfy0e70Wq35bj1Je?=
 =?us-ascii?Q?OEp8UTkcCPqgho2BiHl85G6HfoFKW4aUHWv+z0voT9HMiRnG2pYwkR0IiZVu?=
 =?us-ascii?Q?Q7E/LYuaYZZuviTTw8AJZglccG8JKpxjLsHfuel1Y7T31KB083Fh6kc/ne7Q?=
 =?us-ascii?Q?cSe9nY4lN6ctldOBr1beIDBj+qFbaoUNYepp2R99fHoqNFoxRvcm5WU9duRQ?=
 =?us-ascii?Q?OZsQ8DBjsA=3D=3D?=
X-Exchange-RoutingPolicyChecked: RGtfXVJvkWovCz0ZKLC84UYrjY+JzSev+oy/ZEMr2H2VNg///sLmhWEjT70chszTWtHzo6uJehZugecEgh0kpflxsZyBQoUir6KBHm6LIw8tx9aEHLjSHuz+ntV+bMdNIX/DD9tpQ1XwtsWVxf/ewzzMYNXra0Eul1GDBV7XTq/pxvi/3OcnrIfusQxT35QvXu6l+yMkCztYw0/b6g4WRWRncfvcg+6U8QRtCbUwfC7QBEKD2t1RanAFkd4ykQ5ggRrEaF75BfrnrUCRchL9QtjkZ9hbZPvfr2ybkqIkwWOjKimLhnaYmlib6+9zjWeSWoxA3cIPnI21G+WOsCrR8w==
X-MS-Exchange-CrossTenant-Network-Message-Id: d18f1848-8604-4c11-b17c-08df6173c2f0
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:09:53.0483
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bWTy/xc/MxhUEan+uQCFJvfOxrQaRFcIizHWER2w9X5H7ZipOo7If5RVT6Y2p8N9/c2So6VUyGvHtuljBx09ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB016272
X-OriginatorOrg: intel.com

On Wed, Nov 25, 2026 at 02:11:50PM +0000, Moe Mahhouk via B4 Relay wrote:
> From: Moe Mahhouk <moe@flashbots.net>
> 
> wait_for_quote_completion() counts the seconds it has waited in i and
> reports a timeout when i == timeout. That gets both outcomes of the
> last second wrong:

This describes the problem by literally walking through the code and
requires the reader to dive right into the source code. I wonder if this
could be described more on a high level?

> 
> - If the request is still in flight after the last sleep, the loop
>   condition increments i once more before it fails, so the loop ends
>   with i == timeout + 1 and the function returns 0. The caller then
>   returns -EIO instead of -ETIMEDOUT, without the "GetQuote request
>   timedout" message. Before commit 0f409eaea53e ("virt: tdx-guest:
>   Return error for GetQuote failures") a timed-out request even
>   returned success with an empty Quote.
> 
> - If the VMM completes the request during the last sleep, the loop ends
>   on the status check with i == timeout, and the function returns
>   -ETIMEDOUT for a completed request, discarding the Quote.
> 
> Decide on the Quote buffer instead: the request timed out if it is
> still in flight when the wait ends.
> 
