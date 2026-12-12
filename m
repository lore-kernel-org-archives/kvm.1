Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057479;
	b=4U2Aq1C0vp+NaE8Fv5ItnlrGhXU3OfgmizZmxGxwq/4UcttmORE8S314tA/eloUMT+yp
	 +tApsgYHqdeaG43vuJUifLgvprwRHXSeXNzj5iUNQ4MOxPVzd7llJV2+yJEChmXnvcKd9
	 BGNBWdPLwe5tSkek5BqAgvHWlfanmo/5j1NEzF8TMC7xvcwYo/lccXk+cb6jkSlYckZra
	 lWdL0wLjZCe23NSN8r6I3znAqkRUgPu8Vxxg3LDqNfkgPErIbl4NmosnZ75BALAJr87T1
	 Z5PS1Rd3N70TWyI9C9LqLtCQQihGeFPB6Aqx8ABjrS7Zq0xQSq6INWlDtDE0/m+r+VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057479;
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
	bh=aXJ+sKTcGa+rzQv2NkK+YMJbjk7OKD5IThH8Foe27gs=;
	b=DnUrpnSQ51jcpsWiKYONg2zj0ZcnbgEScXW7Ib9n2et8+dh9xHnZnVZJjWLOC6ojX58f
	 d83yLXzk02QXRWodYTNwLWhP4asJ8P/uqGxL8c9WCxg8dqFvBDYKQdxoyURGeW9WGJP4I
	 578Z1uHahTD+2oBhP5tAA7elkmL6zNepOVeBopl5+1Gtyp3MqxAdBelz1TOiG32tP1xbn
	 geTvdoP1K841oLb9RJJVOa5yVHnFVxchvTAWAenUuuz0I1fXpUZ8d4PEAMv5zYqDg96w+
	 G9azINBp0bfQLeFFjJ2WhfYkOX/70u8uvlXaQJj4p2rSRb/88HWq7mbwDN7t/eJHUXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nod9mO1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95793606A31A;
	Sat, 12 Dec 2026 06:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95793606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nod9mO1G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797057479; x=1828593479;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=aXJ+sKTcGa+rzQv2NkK+YMJbjk7OKD5IThH8Foe27gs=;
  b=nod9mO1Gw8zqXh63EukscIbCM2nl0y4J6QMn6I7uebSoe/rGJke1q2uT
   SNQBJc6+xl4+4RZCW+UPLnR21Yn6nG9XK9Pxbb1qgyO+ykyATE2k9VoCK
   NqdW61i1/hUT+J7uaVcVp9EJvxanmKY0mwNB6rL9eGyW9Q179hLZkRR69
   4Aw9BrJjSXJWW5OBaZQH9h9QuPhewzBULgxDJmAsuY3xTIXWDZDLIWFez
   ovBWQy+yKUSq7VoDb02F7QDovNfChuWb/CZBqpGJd4UuP0cJ2POh3aCKm
   1W2tKphODYn3yLJsGg/q8VKMkjkJbeUV9PMo1QbPqy5Z1Krq4vfcxjwGa
   Q==;
X-CSE-ConnectionGUID: /VUyOkjjTdWtM6d7r+R9XA==
X-CSE-MsgGUID: jIVj+Mb7TR+srG1AdrjsWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6002979"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6002979"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 22:37:58 -0800
X-CSE-ConnectionGUID: LVXPP8CUT6CZy0AFx0+hLw==
X-CSE-MsgGUID: 246gssq9Rdq4usUoNcvfcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16064493"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 22:37:59 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 22:37:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 22:37:57 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 22:37:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IuZamjsyDDMsvLSZMA20n+44g5yxaCJX3jwYUQYiz0OsO2FNf6hS7sFAYizuqwenDyNxodfwvUjF7WmnCKc5x6bT1lafW8BnTfjM2a+osCfMHKoGc33qxpYB6CAfUbJQdNlut8TlmlxvGu8psM7McOJA+WF2n8m+84f8lVG9M4u38M9G2rYLFK2MC+Fjiu8yD74uL8m7lDvBY1+8G9ixsDsthFl6GdKOVovMsOr8VFmdodQQppEJ0wvHVKFvzRD68a1bzKsoLWi7OOyoIGKVVEW+Af2jioS0+0JmcutoAUVefwt0U1IE2Er2yaLmxUGIvjsu6A28oAvrz6XRe2ObBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aXJ+sKTcGa+rzQv2NkK+YMJbjk7OKD5IThH8Foe27gs=;
 b=PC6lqh5ielO+rAPbeVQlQ8aNaROEDa39zj3DhY5TDjzhmNe4/ywOeZ/jySNFsRk7wauZnuo+eMSwMCTpr7xqzc+jCT1XFdr5s+AY5fGAuX/8yvI2Z8Lc9nhyF0j7en2EcOFLOvLoLl808+ydWKBKR4LdnQLmN3ojNrDbR0PDe6teglOC892SWZ9Cir4m1+Uax/K7lpSA6hgaz7A+LgXIRAN4rYwtqhJV4S+6Y7G0j9FboDUOmK0+S/TsS9lIbeydjDgzrWUuuVoB6ne99uTeZJQ+VotVZW8Ntwx7MPB/EA4wEzcXdeMG+g082JDSD/PtcQehF7K8E8CU0J5n8u8skg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH3PPF496D5EAB2.namprd11.prod.outlook.com
 (2603:10b6:518:1::d1c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 06:37:48 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 06:37:48 +0000
Date: Fri, 11 Dec 2026 22:37:44 -0800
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
Subject: Re: [PATCH v3 5/8] KVM: TDX: Report maximum Quote size in TDX
 capabilities
Message-ID: <axzruPPflYK5J82s@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-6-peter.fang@intel.com>
 <744be9e2-8403-437d-8689-051334753169@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <744be9e2-8403-437d-8689-051334753169@suse.com>
X-ClientProxiedBy: SJ2PR07CA0011.namprd07.prod.outlook.com
 (2603:10b6:a03:505::20) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH3PPF496D5EAB2:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d40cf16-071c-417a-7d2d-08df581a7006
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261026121527099003|56012099006|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: LiWroIE7u+nvwnBqdEH+9ISQJpfROy3fz4P/jgC04XYEnPvH0rMuC/So0s7IRm2a7pvTm1gfzPcx90sJybwpzpCg5ZGfq3Fqk6Wk9aacz9H1AbNr+Uo7Q7s0ptLGz0zUjZCBeIx0a8b5GgeyRURV799IV2ZoL44f5sGs3VP98YU03zQ7il/RuUwLxG6Ka8s9vZsP7o14Bg33NGJL7Rw3HHb9UaG/FlfPXBjqExIRQykZOHXX4mMpWl1ZFKXWOr+uRoWrp42KNFU4tY70gX8wyzXQoxrqUYl5Z3d8FHnOTQTb7Hed+d5g3Z7McH73WII92sd+Uwjb1toO24EAxJ7++Gxlt0MOp5/LLI+mGeBUGz3vXOzpJnsSvAxjJxLB0xajuGk7i4SW9nlydyejsHwHkMv4e7i4yqWTcZPv2+ZAnxxoeTbzDP0iTzMBHcr4xLcNNV5cYkQV/m7ybkNbBXzxWCMYqUsTSNYOEr4n01XdWE5Lu7JrPoWH2lUreu/d4Pv7qX9DQuih1hWPPzIfo2wYMWNg3PuZPclv4FTGbhVrU5baUwVipj8c2YE0gv+mhXTr+wNJ0uubDfgCny4mJjEA/v0P/6z35yJIIBpBzl6AP8npqRYN7rlYkXwdSR7TIwXSUkFVe5qMCl30KwwS2erSkzeRFN7pJ0SCzdKgQ+1Rrew=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261026121527099003)(56012099006)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Zn4pHjuWauyO+AyitRWZy0DcTIom3KOvcmflGW0lT8GX51Ig58W8gysXxP1w?=
 =?us-ascii?Q?Tlpt+7bH9E6sxTKWTAHR7bY0exYOwvIaFFjbHL1scbKLn029T2hM2dRLQXOB?=
 =?us-ascii?Q?z6JL8lgwLITg8s3VQz5W66MmkypCLhhZRTtE1BKCi38XcmN5KNTWYgzgymT/?=
 =?us-ascii?Q?2gvfi1Flo749XIsWU6Ch7DCjEhHlfmjIr5JQA/e2AY2eZCnGCwQutUNzDBb3?=
 =?us-ascii?Q?FW0lyI6JeJaOoWtVv+4zl/SBWdfYP7u6sKFfgLOZqD+lJvtS4IXzxOCpy5qa?=
 =?us-ascii?Q?pKOCghXMuAAmOukwCmfrqwo+7Fl8dAh15JTOi0OuuBzUtyw4+z9fJzTNm01T?=
 =?us-ascii?Q?eMzhuVaZuloUM5Ow4gFXEEnRupVs9sKUol+Yf7HJNTggMOXhZUZZsNRb0YYJ?=
 =?us-ascii?Q?uRPbUrIJBySwp8WXRh06nSR2gqCSVzJ2GT7sjHlatbCZMHddF/ZoEqfba1oX?=
 =?us-ascii?Q?c9dQgBoQfn4kL4p/ke52cIfgg0eNqPt13ICCZrav0PY2J9ozaNSSKUdwvXzl?=
 =?us-ascii?Q?9QeFptFcf9eW6sa1VI0R1oRnUS6LpiDF1MAkvmqVOkf7VXmK/J/HByROolOt?=
 =?us-ascii?Q?MzX2C8czcRkj6pvYCtdlp++HQn4ZzYFnCtxYWmfjZm/DasNvhW7rrAue+UXp?=
 =?us-ascii?Q?Ctz/u9Jdrb5Zkw2PU1mZSi08FRH8/YAr2Ca4ybF91JTn2ofKMia6c5B3vMWI?=
 =?us-ascii?Q?7EyFvyGZ0rqY0d2DPu3QlZEvCWvi8PZB3AJs8CXFlKw+sIm6lH3aiv12yODg?=
 =?us-ascii?Q?kZvH3nDeX49XF7fHpnl2GWGfJZE76C7F9aPlBW1HzyCjB6ly9dcLF0IPQpf7?=
 =?us-ascii?Q?8Gw26SwJr/KhscYWBA4nS2Ic1Y3JcGmKyYpkjYsnSbfx3D8V/8CYlInzDZoW?=
 =?us-ascii?Q?aFIy33zBxoFwF6flQa3kNB3UXal82DNOqzRJR3KNGvuRjikig9lBJ1gAR79p?=
 =?us-ascii?Q?STZ7XtjJq6tsVh/Zxnup6w5d7rqKgaH7n1H5I+O3OLIffnhCVv/nhsSgl9MS?=
 =?us-ascii?Q?n3ngUrOXfYEbByOHuJw7mKKpkp+LnDf8cZqTXPSIaLvBCghGjoL8jDZBoVm4?=
 =?us-ascii?Q?j4CbJK/zW2C8p5VkxmC1n79qnT94a8mAOO1OtShrvTZ8Ctl5GSaAhcKY9z3l?=
 =?us-ascii?Q?TicEDLyuORfDAKRNPmKd7aBaeW98nGRdtD8XxGjv5B7qiOMapoElbhPAFnIt?=
 =?us-ascii?Q?u+c/vths8M1j9pVzBYVlkyHxD80xEUrMp9ViqGFqs5vtLt18U2i/ishXLL0D?=
 =?us-ascii?Q?IFUedCURXWPpvCv5BX5Q0pg/C5HJaOXwTEcy2+QGmAwljzuNw1o4D4V27emq?=
 =?us-ascii?Q?B7dVwwz13PbPSGwcFF0w+V6T1FI2aYCBtAVJ2I3svqLgLga+R/Rv3iA4JbAg?=
 =?us-ascii?Q?uBkS+RTNhKBtAMnX9cUmklr5APUjxzpaDZ9mi3AARBGL0xdrMfFXML7gHRPs?=
 =?us-ascii?Q?u+9XKO1jvMDee8WrCEkHcrRqH51xL1r2ImMdDFa3K+uJfKqZi48gVImAbnti?=
 =?us-ascii?Q?qCEI0a1pP3w5aYHtPgHE9sgNHxWqa5Lqlm5v/VZ2Ca0Hcx1P04oJhe5H2JYB?=
 =?us-ascii?Q?IMs5W358wfFSvw/X4JbnSSon3+c/v+OkEIn+cv2NgVO/VcRXdEUGzoN+uMmg?=
 =?us-ascii?Q?geWY9DL/Fm67tZUbaUNPwr02IFWV8KmIxOy5N+OgFrrxAX5KdG/vrUJRHanP?=
 =?us-ascii?Q?GdOwaQT85ZX5KKup0DvdbJLsm4OCzqIfGF9YbAp98udtYJ0vqtJxlGVLVe47?=
 =?us-ascii?Q?HuVmAXKVYA=3D=3D?=
X-Exchange-RoutingPolicyChecked: cXdJMfCUAWCYITn8QObsDIXl+Pdrl1gcB0XufbayDZb19rXVUyjqILJd+YVSW7RAkI+uL9ZeuGFYrgrhG6e0oKgRxDMdZSkkOLp2e5PDfJ3ER9KpuspbkBzRjXuPmMMdMKMtXXDovcSmdSJfJsk2p38dxMILI0XX7CEKtl6wxx5RsgvyE1Hdv6DJzibLgl0Q4KtIt9DYM3mWt5QehaoaBKO7RBlXeMt80rjjVGmqPnh8JZdBu+4Jbbtd1Cimvxgu+3Q7NwSO4jCcu6oiCHx8yPbJhMZRMFxIXP3WcWGb3qipx/VdYoUCYKYKMLOWDoeUT/YqLGbuvZ48wXyg9ubipQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d40cf16-071c-417a-7d2d-08df581a7006
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 06:37:48.3430
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wVwBe5YLGqQ00CDKATdCtCVg7cFk90C3YZnwev7yK0x7AcoA0fc69ovf9bPz+YwdA4q3luyqof7jOHakWsNmww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF496D5EAB2
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 04:58:07PM +0200, Nikolay Borisov wrote:
> 
> >   static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
> >   			     struct kvm_tdx_capabilities *caps)
> >   {
> > +	u16 quoting_sessions, quoting_threads;
> > +	u32 quoting_max_size;
> >   	int i;
> >   	caps->supported_attrs = tdx_get_supported_attrs(td_conf);
> > @@ -207,6 +209,10 @@ static int init_kvm_tdx_caps(const struct tdx_sys_info_td_conf *td_conf,
> >   	for (i = 0; i < td_conf->num_cpuid_config; i++)
> >   		td_init_cpuid_entry2(&caps->cpuid.entries[i], i);
> > +	if (tdx_quoting_enabled(&quoting_max_size, &quoting_sessions,
> > +				&quoting_threads))
> > +		caps->quote_max_size = quoting_max_size;
> 
> Those 3 members really start to look as if they have to be cached in
> tdx_sys_info in a sub-struct, similarly to how the rest of the config is
> done?

Yeah Yilun suggested the same thing in patch 2. I'll improve it. Thanks.

> 
