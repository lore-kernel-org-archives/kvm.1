Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408511;
	b=vxCzdWyYlVUMrv0GxqBQ8KZumoImMY4DtacfeIhUttSMv61YtJVNUvgV2xLPGlDj4iwi
	 xqUfvRcYQVO17ETeOEZPOvNmLlXKrF45Zxkv7GgNozk9/wM3TNK73SieU5bM8D01UXUDi
	 NLJPoxbcIj8wDPuT2WgMHb2U0+pH57PHku6JGZ+sNCxL/93ylG9SFqMLl0IlWfPouNzR0
	 KilCXERLiMkggfztKoNf2MNnmOz1XSaxvCMGFiU6bQA4TWABXOMONKtbmo6C5Kzeaelyq
	 43j7jhsSFa2a86GT2b98qwSC68qrgi7QLUNGisDyfg1VCv6C3JChjlQrZ58HF+BPFUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408511;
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
	bh=vWCUBXW6ML23tI+/yIkR5eW2w2iNpmV3aJkjtNiBqbY=;
	b=urn1wZ9Iu3t69Z8/YyP/fTI4NRa9CfUkT6tHS6BzrKnXWDZHC7rBjhVyZouQZ+HbuOiQ
	 RvmD65TTNKmHxEftUfIdXwVRVVq2YqQBUxiqZMYGqxE3O52c+ZEAH+f/NI59OwIkuUODR
	 CaKg/uAENeGnrtFWTygE6h48JR23DsUJSv5dZZQmf7+o4cCyTexDU6WtNpkUl0uup3Hpb
	 j3O0NvTmv0NtwyuXOKxGzZYcYaC6nTo0rDRhjhCsRjURoYe612UYFtJCqTVACRbx4A3DB
	 isaxZbBFWuLgclWh+UhE7Xc/28fQ5u1sNjm+ZBgYK82rzHEXP1A9tHrvVu7KwFKeoOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XImPWgWB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3271C606A33D;
	Fri,  4 Dec 2026 18:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3271C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XImPWgWB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408511; x=1827944511;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=vWCUBXW6ML23tI+/yIkR5eW2w2iNpmV3aJkjtNiBqbY=;
  b=XImPWgWBfzSaZNpAkH48928DUFWOwj89npKZrwHuGsvRvWnNLNqkCezG
   eUy5t9IY1zN31CdypX7q8UwuRJiwxUD8f71uUtxi08QW3m5Ontnj7EDkA
   YKLdcYoZk6f9DFe7TsuF7L8Pq+EnHfVNwWPgHzPQpN7wdxoWMn9hXXW9h
   jePdQwEU/8MjtdsQbYXhYuRQhmkobReFqgi2FAk4506RQ2J8+UYhqZDtl
   k4m8oOC6jbVx6awNvEPt5uLvtuMsIBiCiFiugRuyIRFUtoD4mXx1SkNCp
   H7mHJGv8RsT73EEIpeN7Yg74JCeVHeu8aqgsWTGhxsNX5TS21+LJpTPyn
   A==;
X-CSE-ConnectionGUID: jj455vX5SlK2/Q/wVG3EbQ==
X-CSE-MsgGUID: 7mQaykftSEivowip7GtfxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5284238"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5284238"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:50 -0800
X-CSE-ConnectionGUID: JO4/oNiSR/yqRyQydPRzpw==
X-CSE-MsgGUID: hW9tmhWUSXKu0oM1yCB5PA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13962555"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:49 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:21:48 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KZzD7PwWslvZQq3lIJn5HuMBo17kJl1vuwRv88xD/yUVatXCPLM3cvIfDKQ9+Rskrf7EZoLLqtEKXUyqH/v8JerjKWKI3hW7WNvCbDtyzMcQFx7sKkPwY4qX/S9+azH+xOfVPXQfgZJGGqOg5V2tWVef1lntL8DmfoPEbY6MERgakxIVySitngf7y4Jl5DupxKxFysCfNKVC00ucD++/QBKHBi6roLO77Nl7sovQcuXxdYIEiT0UAb8Dv0WCsfYKPUeIKKpYIbqrlFtK/rQiWAINyXq/0UF3XXXwByYI2dR/VGeZlRZIqr8bPo4JcYSc8cOR/+8N5A9q5mGM69qYEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vWCUBXW6ML23tI+/yIkR5eW2w2iNpmV3aJkjtNiBqbY=;
 b=IAruzAzaFkIA2fYFlvpmyhPMMmEI/Nhzm9ByswBrVF3mCAEOMQ5CsuzxL1+jjOXcsLHhpxfM2JiwR8uZxbG5WRIfluPhA1b2CJWgrPrm7H6gG6UixpYWxdEeiiYDLi7Djd/h3gBJyl3GxvDaoF99t+A6Zr9phH3Jk8sZzsMt6QrTsHVVL9OGJVajzwEz86IUdcjkRoSJGcXMSeZs3mQ6+gdeqgyLPXnFJ+bfWS2i+1liR7RxmbHo8aoQTXDZ6WgjMDNq14tB/wj1OnVrlgHN44GGWTsduTMVI4UrysmxZX2T7kP62DhPqU36K9l4g5qjQ6jUHdzuMIf7bh/RH/VApg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by SJ2PR11MB8345.namprd11.prod.outlook.com
 (2603:10b6:a03:53c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:21:43 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:21:43 +0000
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
Subject: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting capabilities
Date: Fri,  4 Dec 2026 10:18:23 -0800
Message-ID: <20261204182022.324230-3-peter.fang@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: e53aa38b-bcce-4ef2-dc8a-08df523372f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102124527099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261102130727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: p9t3pnQr2aOT5aCnsCFtg/hy++Yl0Z3kzDAiI2MseqLna9FxoYQrR3MFVMyOZ1QUAHFfY5PvOlgf9xFQ4oyleyrBCzTFF1/rde4VMy4okJJEhjgxIVxZ4wXKElv03AR3yfjvZL0NgQVrylAlbp6nkX7VNRe1BTQaERQi7ny3ElnYBLDHbP5pnx6a40r+yM9dHO3ZrB7o8EmR6b4Ugm6B+u3lsA6rBmhpfignNqE1VRTUFNfHxX01dRZF/3dO3wwaBt9+h8Y5IVH5q1FzxMA7B9U+ch2WVetOU5pti7HKNbs27W+wbt9L6x9dRCK9QOaSIVW9fd5mJN+Q0w60H5hAAmnd6q/eCZUVf1S3bX7DowvGsh9JmtjDkxa/Kw0coiRMTCOyathy0R9v5cRADC+Ll4KJNNQSFPrmoELL7/FDzPwY2PYzBxLu6H2424GLmS4Mjl5k88jyqI/LYupz3Gx/Ncf8f51Qs/pTQCVPWTAVnmPMvcIRX8B3L62zdpNs2pyJd7buBf8bZMpBsCuMCny/JLn9DR7aY+sgS3Q/JzVEG/k08wuC6aOjAN9TApG6dZiEqop2TeEoqbGC600YlL6ZKZNAknPDFPpSXj3FH0ofpkNYW/wYEC7Z7o0tl6QFLLOnWZBRK6h8xSGPLt8Y0x0H6S29wNaYakVHXT1r8H8D6Vw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102124527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102130727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2zIaOJxJZFr0cvQOVkD74NIamaPWmGdPgtolGASCYDWie5NAd5A9ltGH6y4X?=
 =?us-ascii?Q?GOlrlzE6S5oHcahlx/V0tIoUZ5TJw7mVk2wQ8cA3mNP4tmf72bsFFFx8zAJJ?=
 =?us-ascii?Q?cwLJAi6IlroOVqgIjORaOh6PyZ6w+YwNWQsX517wG0a7anmumyyL5/CSf7dr?=
 =?us-ascii?Q?kSyT9X1zizrZW2ZKF7rCpox4rTEq24RuiwhhjhZv3kRfF/1gaD+1qTAY7b2p?=
 =?us-ascii?Q?rQQU9oqDigbv0Z8pxS2BoP03VIZ5kWsjht1zmM8+8AwyNcMljHXQATCJ0RAx?=
 =?us-ascii?Q?2UhQuzMpLReDF2bgi8uvp601mnrARVxEVl920XoK934TZ9+5y7cKQ/Z5ZYu9?=
 =?us-ascii?Q?RGh93l0URvsjtPNc8c8R/RV3Xuwro6PHscepwHUl3tna+ukNOdHh9AJH6X/z?=
 =?us-ascii?Q?AU2uts3IMlxWCxJ0t1ttBO0h84v9rzVY/cVACO9t/5Oy1Aa/FRlXQESWlCIz?=
 =?us-ascii?Q?/b/A8488DG4w7da9/58GTMcZ01WvnIm/VFlWfDKC/vZkJRsguVE/Yrz4j7/H?=
 =?us-ascii?Q?yUmlPUAVdDW2AGYT6HnJjQkSj4FE5S7MIS174x1AwF+L8AcXoER/TKYJbWQ0?=
 =?us-ascii?Q?ZPr4yG5Oud4ocgEWddsIMGO2llld/5MFkcGjZN+tHeWatIoSy7wYXr4EiInC?=
 =?us-ascii?Q?GONV5CEpFUm/Raj51i3uUMxqeOeG2uIsK2EZSuyUQh+u40y6pNfLI+PxlX/G?=
 =?us-ascii?Q?ryl+8A0Gx2cdHeXQQ/FE5Qea1W+3ZUqaqbq5gvqb8dSKiv5ZTzK8kDDE//EC?=
 =?us-ascii?Q?RChFllhxQ74T3FyHXsGLZa/hVybc8ezwoP2SKrSXpSVhl9LOO7Fyk3TeyBz9?=
 =?us-ascii?Q?Itjf9D/a4Kxgnr7FZmrxkAvXjP6inUMdaBWSomCQoDn5ZZA+4ksdIfbJWJI0?=
 =?us-ascii?Q?R/rW+y8wj9X2IF0MEWiZXMZ0c7WaKnggTM1dLM55CKtF8eJrG/IS1r0iXC5D?=
 =?us-ascii?Q?Ncd2cnFYgXS9ikd/1ZuUb1ET8f+/auO5nEWwAwiEztp1MTdrZQ9Mk5d8xSzC?=
 =?us-ascii?Q?/TOaNGhV93SZ3TD7UyABS29GPU4UbT8TFFPHti2dR8SYw+lGS3jq3OvyfKAV?=
 =?us-ascii?Q?w189OQc58H0sFp3Qt6zUfIJWQIa9uMbdt0WbVxne/KvLd+iOb/CFVdatTasT?=
 =?us-ascii?Q?LB3KPHizjoZxy6TGL/3J5/55i8XlgkNBpZaE2MXN7O2iNAqx6pRkQOvGVDLb?=
 =?us-ascii?Q?VzI41WtfRRia8TvtVk2nc9XAHyCARSEINIT5DtdBkSkfQG9AiAMZhkbeJEax?=
 =?us-ascii?Q?VMpzR3VOyothPK/CmiBLh5zNP0CUtoTmrlIdakSQAujXU2rosECcxT+ZigDa?=
 =?us-ascii?Q?Z0Bt3NWx+fvFWE400/xHXoeOw6HalbDIZpATjhJ/j3LRNFG+SWhuIBPoK8XX?=
 =?us-ascii?Q?i1GycRSkREgwcjuyVlAZbniV7exV0DM3mO3ejAbuTj/KpT0DntCW0smnlWY3?=
 =?us-ascii?Q?owoPctgM9tJM1see6kYXqzh+oxoWZmuxnoscP5awR4tMuQMS1cNLskwUbcc0?=
 =?us-ascii?Q?BstZNwc01UgN7PnCw2fzMn0Gk/2Ysl5dqEgppGALlQ9pyRWbF3daebzWo2T7?=
 =?us-ascii?Q?jiCy7B+yyXoLXeyZE1xzTVM2dqEfPIDh7Ix0gRT17h6EI0uHbsMM/oY9dS+N?=
 =?us-ascii?Q?ZCP2ep9o+CscdOpHU32xfyqGuBgzSVlEV+eIp5xwc/jdRiOOsYwaonOrEyCI?=
 =?us-ascii?Q?nJAvpck+vuNqTB2b01zvJF6bEzy77nSGl2aEI4eDhGfnDT+aNyIGszMOkrCM?=
 =?us-ascii?Q?gCDDtyavMQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: l2YWkHLEIxSFJzWnJ+AUYzH0p/ZtdpGyW+PrRbAXonBM5nYG8gwLLjSR+OnDsu9MRgJYagUVw2L36LZ40dRvAnAnCYu5nAHkuSnkEyWXRjVrL3mCzj3e7wybJQid6m3yZC2qRq3hyYaeyvs+yKyDPEyrSXVP7nRkt1LAvMnrRrVvWWfg/eFxb7as80QHqQDbGwrkn0/K+8gFKkP2DraExxwtENS85PJgC55JYeYlkOQxKP8KC13nwHABSxPrS9ZZ7JLSyDbtshwjL/Gd10oSM5vEYaiJDKOpiSKnXg4s0bkAtHc2y3fi73VfTiSVQ1Pce2Ev5DTlXnAwf1XB45b/jg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e53aa38b-bcce-4ef2-dc8a-08df523372f4
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:21:43.6646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Me7lyMccyYcg53kX7u8K9NyiYgyh0gOqz+0Iz4gIepQGIgnJni2b6RD6f7oOyFEopcnJ32OXCQxag+1ltM4uA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8345
X-OriginatorOrg: intel.com

KVM will need to know the TDX module's quoting capabilities so it can
expose the feature to userspace and manage the Quote requests.

To support concurrent requests, tell KVM how many quoting sessions and
threads the TDX module supports. A "session" saves the state of a Quote
request inside the TDX module, and a "thread" runs a request on a
logical CPU. Also, tell KVM how big a Quote can be.

Signed-off-by: Peter Fang <peter.fang@intel.com>
---
v3:
 - Redesign the interface. Use the add-on feature bit instead of the
   original static Quote buffer check, and also read the quoting
   metadata fields.
 - Drop Tony's Reviewed-by, as the code changed substantially.
---
 arch/x86/include/asm/tdx.h                  |  3 +++
 arch/x86/include/asm/tdx_global_metadata.h  |  5 ++++
 arch/x86/virt/vmx/tdx/tdx.c                 | 27 ++++++++++++++++++++-
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 26 ++++++++++++++++++++
 4 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
index 22946d910a6f2..d5997475e51b5 100644
--- a/arch/x86/include/asm/tdx.h
+++ b/arch/x86/include/asm/tdx.h
@@ -38,6 +38,7 @@
 #define TDX_FEATURES0_NO_RBP_MOD	BIT_ULL(18)
 #define TDX_FEATURES0_DYNAMIC_PAMT	BIT_ULL(36)
 #define TDX_FEATURES0_EXT		BIT_ULL(39)
+#define TDX_FEATURES0_QUOTE		BIT_ULL(50)
 
 #ifndef __ASSEMBLER__
 
@@ -202,6 +203,8 @@ u64 tdh_mem_page_remove(struct tdx_td *td, u64 gpa, enum pg_level level, u64 *ex
 u64 tdh_phymem_cache_wb(bool resume);
 u64 tdh_phymem_page_wbinvd_tdr(struct tdx_td *td);
 u64 tdh_phymem_page_wbinvd_hkid(u64 hkid, kvm_pfn_t pfn);
+bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
+			 u16 *num_threads);
 int tdx_quote_generate(struct tdx_td *td, u16 session_id,
 		       struct page *report_page, u64 report_size,
 		       struct page **quote_pages, u64 quote_buf_size,
diff --git a/arch/x86/include/asm/tdx_global_metadata.h b/arch/x86/include/asm/tdx_global_metadata.h
index f18e63b671c29..08b4364567b2e 100644
--- a/arch/x86/include/asm/tdx_global_metadata.h
+++ b/arch/x86/include/asm/tdx_global_metadata.h
@@ -59,4 +59,9 @@ struct tdx_sys_info {
 	struct tdx_sys_info_td_conf td_conf;
 };
 
+struct tdx_sys_info_quote {
+	u32 max_quote_size;
+	u16 num_sessions;
+	u16 num_threads;
+};
 #endif
diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 39f280190b73d..c958fdac3c2a6 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1036,7 +1036,7 @@ static __init int construct_tdmrs(struct list_head *tmb_list,
 /* List kernel-supported add-on features0 bits here */
 #define TDX_KERNEL_SUPPORTED_ADDON_FEATURES0	(0)
 
-static __init u64 get_tdx_usable_addon_features0(void)
+static u64 get_tdx_usable_addon_features0(void)
 {
 	/*
 	 * The kernel doesn't yet support TDX module extensions with DPAMT.
@@ -2529,6 +2529,31 @@ void tdx_free_control_page(struct page *page)
 }
 EXPORT_SYMBOL_FOR_KVM(tdx_free_control_page);
 
+/*
+ * Read the TDX module's quoting capabilities.
+ */
+bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
+			 u16 *num_threads)
+{
+	struct tdx_sys_info_quote sysinfo_quote;
+	int ret;
+
+	/* All usable add-on features are enabled at TDX init. */
+	if (!(get_tdx_usable_addon_features0() & TDX_FEATURES0_QUOTE))
+		return false;
+
+	ret = get_tdx_sys_info_quote(&sysinfo_quote);
+	if (ret)
+		return false;
+
+	*max_quote_size = sysinfo_quote.max_quote_size;
+	*num_sessions = sysinfo_quote.num_sessions;
+	*num_threads = sysinfo_quote.num_threads;
+
+	return true;
+}
+EXPORT_SYMBOL_FOR_KVM(tdx_quoting_enabled);
+
 static u64 tdx_quote_get(struct tdx_td *td, u16 session_id,
 			 struct page *report_page, u64 report_size,
 			 u64 *quote_hpa_list, u64 quote_buf_size,
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index 9ab4d021017f9..1acac59a50345 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -139,6 +139,32 @@ static __init int get_tdx_sys_info_ext(struct tdx_sys_info_ext *sysinfo_ext)
 	return 0;
 }
 
+static int get_tdx_sys_info_quote(struct tdx_sys_info_quote *sysinfo_quote)
+{
+	int ret;
+	u64 val;
+
+	ret = read_sys_metadata_field(0x2300000200000002, &val);
+	if (ret)
+		return ret;
+
+	sysinfo_quote->max_quote_size = val;
+
+	ret = read_sys_metadata_field(0x2300000100000005, &val);
+	if (ret)
+		return ret;
+
+	sysinfo_quote->num_sessions = val;
+
+	ret = read_sys_metadata_field(0x2300000100000006, &val);
+	if (ret)
+		return ret;
+
+	sysinfo_quote->num_threads = val;
+
+	return 0;
+}
+
 static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 {
 	int ret = 0;
-- 
2.53.0

