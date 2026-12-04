Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408509;
	b=s/1rZB5XpIEO7AiQ3G+P2SbMkPkBk36//pXOPGIQVp3pc2MlayM6M0iI5ylpoOh1eo2L
	 G4RXNsec6EqNNPup08XHGsA1cYjQB2XrWb9sA47vB5ePXdb6QLjl0wYQrI01oYe1O3jxp
	 BzRFJMFMHyQIvAECr/s5s8kKpFdimhfaqtG6OCO/DYXOlgle5IDLDd1m04oLnXSqim2Si
	 Bh4EfbDgIsJiofFX4IE2PyZh+n23Vjp1zFpg80vNt4hxtgTNxg1OJjIO4sIoC3gT9UmPN
	 e/TGaUKZV9rNCWdo9foiOPZyEXHspNC7YyG/7jASnIlwTZ3CPayxzXVmR44Ziox0Dzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408509;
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
	bh=Dygr5j1IxJddhclAnVM4FHu4ifbMwAPykRUG0YJjbic=;
	b=pfIEhXzI3gp2KyF9XVOrmeny0LCstNpTc2tgjFRIGmhu6NhD8PPdGZm1/OQKVEibwoIl
	 mbzhC5W4/FqnWfPp4IZkR8es1wHMDK+yUqjt8VGe31NlwY4u2H+4dKNK8lAlNpatw9GBJ
	 yNueEcaQNViSjiNDsefmjYkE5+nC5yFKqXpwBUSQXqZnPiDUoDFUPxrXSfTrQBwmH+KeI
	 gJHF/AFQekpXy/tzm9qo+sjhyFIY4tf1M+Uu4Djc+HUgWkFWFr3e0tOxeAUm9KdwAMcwZ
	 VKpfcNp1OMdKkNz64NieP20f8AFKNf5mUGBnHGGbCNWu5M5p9kolERlHpbZaORsVL0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NXODy5hB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63267606A322;
	Fri,  4 Dec 2026 18:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63267606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NXODy5hB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408509; x=1827944509;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=Dygr5j1IxJddhclAnVM4FHu4ifbMwAPykRUG0YJjbic=;
  b=NXODy5hBf/Su/9DYsfeOUd/+bEWSQO0zDcx7krZgpSUbWiXJQer5Ja6K
   vMkiypxls29qR5XstLfgrhz/vZ4ltg83CFQyp6vKw/g98tKWHu2uo6SWe
   COla5fWV8xowyqotMygTXwJmDBbwyLqd0TenIqRmYKPRsxJWW86t9xW8N
   cMqouahB767HaspNz9wdGRTAKI7hzCEWSSrDOUTc/RiKXajvrunW7TuDE
   rvNNWhUqYmGtChFPrctDWJQgvJQJ7BRHuKzZ2aK5NYKTdzU4GLCwcUn4g
   tmgvb2J/LqcJjhAMclWnexZE0zTiBlcadk10FpQejfBezPFPqVPhWRMUS
   g==;
X-CSE-ConnectionGUID: KVSc/kDgQS2FT9HsZfhCzw==
X-CSE-MsgGUID: vLiVPbWoSgKGm+jra+fN8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5284221"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5284221"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:48 -0800
X-CSE-ConnectionGUID: cAejETzIRAi6jLcFmzhpgg==
X-CSE-MsgGUID: vFywQo5vQmKyx0KkUHa2KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13962552"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:21:46 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.49) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BwA/Yki//bAVZEcsqRSf4ma9Z52H3z0Bnz2yULBmTtQGO3CRF9hn6tpcxKZTKphlJuW7bJ2CTOqJ2f/dTXFhgo8GMwm37rMa2XbEsOyEKMcFMzYb0iklJ+zsgP0lLk4XbhWQ+4tIzIPcF+CrIsoLNC4qNzRBq1vpzV6l5rb4SFkYiVImub0EjQudJ7hjFgcezY6qnUyIsYv/VUkPfNbGhwguphcr96UU4srTMZa+qRMfz3LUoaPrkoQY0f3suQ+JewyIuy2moLPadtRXD0rbsQgiIDagkvi4XvashV3OfBGmAlXZQwoTb8WSQw5NpdfSLQR1X/nYJ3cbSE5Hz/AOXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dygr5j1IxJddhclAnVM4FHu4ifbMwAPykRUG0YJjbic=;
 b=hJ0Op0MJrQsmFzQu4V/j4UqlcIfKtmLIW/CLGKl6chzipMvBrGuSw2maK0a9WVGMdRvNeNJu2/p820956TFrKvmTdQqSemJv0eotQf01b15Yq9psaa9w1ESiR8anOhtwID4Hos7DNXOWFtNRfHgTjHcnAVkWcn3qTej8xNwxHAnr2tNv46XPq/pLbIZn5EEw8HFqyWeYYvgifrM0tH4TTLCbznG3OFDNR3XHeJJvoElJt6kx3X+iEpsHO4yBNfZje2XUd7StzinI8HSZV+yR/TTqNAuzqHaXWoiktBHHJ1FXFCuLEikgJoSewXxrKGjsqPJfXybH0x17XbJzhmToXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by SJ2PR11MB8345.namprd11.prod.outlook.com
 (2603:10b6:a03:53c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:21:42 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:21:41 +0000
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
Subject: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Date: Fri,  4 Dec 2026 10:18:22 -0800
Message-ID: <20261204182022.324230-2-peter.fang@intel.com>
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|SJ2PR11MB8345:EE_
X-MS-Office365-Filtering-Correlation-Id: c1ee935c-03d6-45e1-cc55-08df523371e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261102130727099003|261026140227099003|261022113327099003|261028144727099003|261022075727099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: AAcUboxbZdOTN7+vExm51e9DRFUX4NPoBNblaRBEfpv7TnBx+rKhqIb4SKvbHU+m4bnxLrNWNxNwWPIANpedc1e0yzJl+cXcFm1IOoFUOfLvWa+kZZ5lIUmTV/URpztmTRJvejU3uHVUNYZKJ5TJ1tP5RN6+GCg+i8rJ3T2a0y6qLDrq+dl1pk+dziYbMCa/9U7ZC3vPwC8tb7bE0qCFapSnyb6DL9bmIdU1Zi/ZVQNnTGOsSQfgVOY4zjcEb+thHkvbEDQHfVbZj3+kmGiXEtczcnKvTSIUEdI1D5SMCsvGO/aQ1Mzog0hNUtV1A5ofm8m0zQEbUz0xiiflfTGk3gKoYor2whAMIU97J63QojuCAN9vxaBl4jt6ltZqYdU8NBoRfgS//xU7w7FSTAGhj4k8v9MLKkKD+rdkP1QdUaFliqO29xohBsoDLd/jrAacRDy7r2gBswvfJgY5E8y8tlFXlTERg06bG0Mjo/nAf5ZUUQlAN6NDd7+n+1VR13HD6EXybF+5HU/E4cJjzn53Ai7xWlb0v/4qf5CICmk3xhXPgDYEM3vjksnDb/LikFEkx3YSzX1UVyP478ykxjNkijZ+++/DUeVLIVUklAXqnp5rR0vQKCzKqU5YKRAaLnSwXWaORoTr23dWp/OggSA+olQktVV/wFN+s2WilSBiwKo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261102130727099003)(261026140227099003)(261022113327099003)(261028144727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0sUWjxXaP34XQoPbJdxTdINjLwKdCq0pFsT8Ze81eYYJTEuHlOGKL9DzNppB?=
 =?us-ascii?Q?36WmkRv9UQYGe05A4uRRV0roktdqCO//1Yc+YvvRPSlvDEQeN7fO0uc53vex?=
 =?us-ascii?Q?JkxcKVwEBc6EbWvr1tRkhAYJXpGqfQtbMn9gd2mPJGpDtV9Uwf57+aY8H+eQ?=
 =?us-ascii?Q?2c98J9z2Rl6/rM8etsFxz9b/HW0/jfDzYaPY2Vwi2xvAGlr6l4Gq0KA0Miie?=
 =?us-ascii?Q?tWCE5ZQn7rYxsvZToQ/5a+ALu7h8KhRCMNcnwYb9ohk53FQe/ObOIaXHYzV3?=
 =?us-ascii?Q?GnR1PaUn1Ysgop98q3rMHifOHr4xEBHZXeYaGpvqntTv+DqvgFW0NnLt8bb9?=
 =?us-ascii?Q?84BLDetEI8pSQ5t21E3HJMWLg6VGnR/uOXoEGzEjd14FN7vJHk3CGku6dYrV?=
 =?us-ascii?Q?q9QdSkLaKJIdBQldq8F09js5IyLZg7l5erSdorZ05fbuQrwlJVENPpDO8t4h?=
 =?us-ascii?Q?isHySqJROTncbat7lrfmwZwd/NgxRKEx276wf6hITy+6Z5eXLFD6LFMKcd8E?=
 =?us-ascii?Q?8Q8tFU/DiFGAWubFNfEcGQZAjLVlhBD40ppRya1ow6b2gVPJ4MoEpAD7BO7s?=
 =?us-ascii?Q?wO2drOMu/bOIyVJI8VAm+1nY2DsMa8BGCJNLxEFoAbG5M09EjuWJ06lTlQBZ?=
 =?us-ascii?Q?onhdi4BeDQjksVYOfkd9B9gtEPcGKdaZI4u3u3XOb4lFgcn0H6fCifK5A18u?=
 =?us-ascii?Q?5epo8Kj7uATbLJC+0EBS8a6UvOQablVxLxLqOclif+XRbT3lHah8sFdo4xC7?=
 =?us-ascii?Q?CJXownxq1rPBLC1HF59V+hR3rMrww//Zkn4DTCNnp6E4g4AmDodXfbieKoqt?=
 =?us-ascii?Q?dDqIIEeZONKnKaeDKG2jW3U/jt7PYW8zQEFLOj6Gy+VRzAag+FYtbZOzToi+?=
 =?us-ascii?Q?P3k0iwvqtCta1z4LAYY368bI2I4m5u4iYbyDebok3jJRlyQg4bWdbe83PQlR?=
 =?us-ascii?Q?XWV65J7FHCu6V35Vi27bAN0atpqWMi0ChPzkVeWHtjd0tEmoHdEywMvGftjH?=
 =?us-ascii?Q?HWEsVYzC9H4asEgKfzd8Dz/3uwBeM89qg2MbtlamC4fCAIHDlbV/W5jlhE9y?=
 =?us-ascii?Q?FMQP1QDNgpZOE9iyC+ia9PCPXjVUJBYb44iS93IiFUUUJQRwaCaB1bA90nn9?=
 =?us-ascii?Q?QsDUl+2UxDNhX4dsrLLgote9Ze7ZeOSOekeEsXwv6C8uu3L+flcHaxoq2FGZ?=
 =?us-ascii?Q?Al3hivYpK+ntm0W7fA85RePYWTfh8v8UqvlkL+Z5YQEnBj+TPPLmoTcTO1ak?=
 =?us-ascii?Q?5KsMA9Mg4jC7doipUNNjz1apu+VHrFSRY8lWiyZKN0Tn1k0Twslyc/0rp0y6?=
 =?us-ascii?Q?UyQ3hFOt8KIAcuUmAMEJjYDO4lHiOQOUJSqoAGfGQH0SWcbfXJWjPMZAcaiv?=
 =?us-ascii?Q?hX9l4hAAPxqbQ6NlRVYih/W6c1guXXNbNrKNZOTsFobnojVSuJHaG6MNVq19?=
 =?us-ascii?Q?xXBJGmGaHd/rMxYX4Z5uQqzSOJkTHoInUUarCdEoRxT5zkRhs5r6Ui29STis?=
 =?us-ascii?Q?Z9u2PW6joz91KywD6Bs9yPCOv5VV5SPb794efHZuWe3AaETSe8onlSvq+OlA?=
 =?us-ascii?Q?G5DBRNkX+htl7guyBItyb9I/jROm69PXlOzViBmindllhenfxBx6Httfq/Jy?=
 =?us-ascii?Q?PkgKXz+uBXuLyHtR5iirTwwvxanCnrovjOWUiKRFAl3EIYnXl7GO6Km7tyaP?=
 =?us-ascii?Q?jPjyRwRu5ECNlWSx+ilolGbwD1JdSk7xJnbaeQK8wHUKhxL7f+tYAa/bjwoW?=
 =?us-ascii?Q?UJmoHdAOqQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: YOKJ2o9pWD9/XtebSTC5rftCB5bA4acxxOVs//GpaKAgx96y+z8oMOlxaWIMu3cQ4K8XSFUK8Js6Mnyohv1XtAYw++xiVFt7U4mE2o5dk2OWECSl1mD6j89kUlegeF4P30Hk2Lhfarx+1uHs1GJINAiNEaFr8b3TteDyTwvTlDatr59GTpPRM822elekjvxRfXWoFLwxSO6VNd8cW/mvxvELhcbA1dKa1TsqJ3nrHrX7fFrV27KAnKA2C8t17R/p+yzlms/2aDZCp2/PIyqAiprl3dSmdlB7IqIcPy3RcZ1RQmpXVLmhhwSDppP+GyGGiVUiwuwdVw7NRIICSUNDQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c1ee935c-03d6-45e1-cc55-08df523371e7
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:21:41.8790
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sHE+TTs9u2WOXj5n9HOVkN2pWYCAwVoFZjdFiRE83rm9GcoTqFMNRlvR697kCVXbPRUWbqddFTN5V8Ik64RXHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8345
X-OriginatorOrg: intel.com

During TDX attestation, the TDX guest asks the host for a signed,
verifiable report (a "Quote"). With the quoting extension, the TDX
module generates the Quote and returns it in host pages.

Provide an interface for it. The SEAMCALL (TDH.QUOTE.GET) takes the host
pages in a custom linked list format. Each node is a page-sized array
holding the physical addresses of these pages. The last entry in a node
is the 'next' pointer. See [1] for details.

Each Quote request needs its own session in the TDX module. Only a
limited number of sessions are available. Let KVM manage the sessions by
assigning a session ID and a Quote buffer to each request. This avoids
resource sharing between these requests.

[1] Intel TDX Module ABI specification, Section "Physical Memory
    Management Types"

Signed-off-by: Peter Fang <peter.fang@intel.com>
---
v3:
 - Redesign the interface. Drop the global Quote buffer and its mutex,
   and let KVM pass in the Quote buffer pages. [Sean, Dave, Rick, Tony]
 - Use kmalloc() for the linked list nodes, plus cleanups. [Nikolay]
 - Take a session ID so KVM can generate Quotes concurrently.
 - Drop DEFAULT_QUOTE_ID and use [63:32] = 0 for the default quote type.
---
 arch/x86/include/asm/tdx.h  |  4 ++
 arch/x86/virt/vmx/tdx/tdx.c | 96 +++++++++++++++++++++++++++++++++++++
 arch/x86/virt/vmx/tdx/tdx.h |  1 +
 3 files changed, 101 insertions(+)

diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
index 89e7628796b00..22946d910a6f2 100644
--- a/arch/x86/include/asm/tdx.h
+++ b/arch/x86/include/asm/tdx.h
@@ -202,6 +202,10 @@ u64 tdh_mem_page_remove(struct tdx_td *td, u64 gpa, enum pg_level level, u64 *ex
 u64 tdh_phymem_cache_wb(bool resume);
 u64 tdh_phymem_page_wbinvd_tdr(struct tdx_td *td);
 u64 tdh_phymem_page_wbinvd_hkid(u64 hkid, kvm_pfn_t pfn);
+int tdx_quote_generate(struct tdx_td *td, u16 session_id,
+		       struct page *report_page, u64 report_size,
+		       struct page **quote_pages, u64 quote_buf_size,
+		       u64 *quote_size, u64 *seamcall_err);
 #else
 static inline void tdx_init(void) { }
 static inline u32 tdx_get_nr_guest_keyids(void) { return 0; }
diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index dbe17a136dced..39f280190b73d 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -2529,6 +2529,102 @@ void tdx_free_control_page(struct page *page)
 }
 EXPORT_SYMBOL_FOR_KVM(tdx_free_control_page);
 
+static u64 tdx_quote_get(struct tdx_td *td, u16 session_id,
+			 struct page *report_page, u64 report_size,
+			 u64 *quote_hpa_list, u64 quote_buf_size,
+			 u64 *quote_size)
+{
+	struct tdx_module_args args = {
+		.rcx = tdx_tdr_pa(td),
+		/* RDX[63:32] == 0 means the TDX module picks the quote type. */
+		.rdx = session_id,
+		.r8 = page_to_phys(report_page),
+		.r9 = report_size,
+		.r10 = __pa(quote_hpa_list),
+		.r11 = quote_buf_size,
+	};
+	u64 r;
+
+	do {
+		r = seamcall_ret(TDH_QUOTE_GET, &args);
+	} while (r == TDX_INTERRUPTED_RESUMABLE);
+
+	*quote_size = args.rcx;
+
+	return r;
+}
+
+#define HPAS_PER_NODE			(PAGE_SIZE / sizeof(u64))
+
+/*
+ * Convert a local report to a remotely verifiable quote. The caller
+ * allocates a free session ID.
+ *
+ * Returns 0 on success, -ENOMEM on allocation failure, or -EIO if the
+ * SEAMCALL fails, with the TDX module's error code in seamcall_err.
+ */
+int tdx_quote_generate(struct tdx_td *td, u16 session_id,
+		       struct page *report_page, u64 report_size,
+		       struct page **quote_pages, u64 quote_buf_size,
+		       u64 *quote_size, u64 *seamcall_err)
+{
+	int num_quote_pages, num_nodes, ret = 0;
+	u64 *node_head, *node_entry;
+	u64 r;
+
+	/*
+	 * Pass the quote buffer to the TDX module as an HPA linked list. Each
+	 * node holds 4KB page HPAs and the last entry points to the next node.
+	 */
+	node_head = kmalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!node_head)
+		return -ENOMEM;
+
+	node_entry = node_head;
+	num_quote_pages = PFN_UP(quote_buf_size);
+	num_nodes = 1;
+
+	/* Populate the linked list. Allocate new nodes as needed. */
+	for (int i = 0, pages = 0; pages < num_quote_pages;
+	     i = (i + 1) % HPAS_PER_NODE) {
+		if (i == HPAS_PER_NODE - 1) {
+			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
+
+			if (!new_node) {
+				ret = -ENOMEM;
+				goto out_free_nodes;
+			}
+
+			/* Write the 'next' pointer. */
+			node_entry[i] = __pa(new_node);
+			node_entry = new_node;
+			num_nodes++;
+			continue;
+		}
+
+		node_entry[i] = page_to_phys(quote_pages[pages]);
+		pages++;
+	}
+
+	r = tdx_quote_get(td, session_id, report_page, report_size, node_head,
+			  quote_buf_size, quote_size);
+
+	*seamcall_err = r;
+
+	if (r != TDX_SUCCESS)
+		ret = -EIO;
+
+out_free_nodes:
+	for (int i = 0; i < num_nodes; i++) {
+		node_entry = node_head;
+		node_head = __va(node_head[HPAS_PER_NODE - 1]);
+		kfree(node_entry);
+	}
+
+	return ret;
+}
+EXPORT_SYMBOL_FOR_KVM(tdx_quote_generate);
+
 void tdx_sys_disable(void)
 {
 	struct tdx_module_args args = {};
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index cac0a5abbff1d..612ad84968c33 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -53,6 +53,7 @@
 #define TDH_EXT_INIT			60
 #define TDH_EXT_MEM_ADD			61
 #define TDH_SYS_DISABLE			69
+#define TDH_QUOTE_GET			98
 
 /* TDX page types */
 #define	PT_NDA		0x0
-- 
2.53.0

