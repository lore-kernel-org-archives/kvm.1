Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628705;
	b=20gU4/zb2KWoZl1cHWTsUkXm6TlS5GxKie4fVEa1g466e4QO3F2HFBMMBd7STa9mzZVw
	 oXDM7fkdvURRV538dLMZrd9ll55Epsz09J62Feg369ogBxdCWoymEAFVEJTQnLT6Ild/h
	 /NHNxOljpyPKCha60OYLz8XYJeDpbv/nuCYys2iOywRRa49jnv4dBsIi3+4HloW04P+7w
	 5S1z021ZVoK5Z+K59zslfotnI6XvSU6ALwM1LmCP9lZie456DjAlyMoj2ZR8MORJBOhrY
	 On8GbwBjzQUmRX7H/xBs9cz6pWnSbw5hSLa/r5AVRYFBxhYc76RcLihXQgNUwcEznSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628705;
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
	bh=Y4FW8aKxawz3cCQIrBVkom+K0fzSgFY5IZFbPMSiReM=;
	b=MUpYTPCyC0Du0z/PracdEquoosw0e7wyvWaoImR8toM2h3p+OeRX3UQROm9/EzysRSqX
	 /qtOipXmF+W4s0bFG0z20SNwiKX1hI2H83Pubmq9DLlOys0itt35Qe0YrcAclI6Xh/K7r
	 H/c1Abrr2nNJ4f2rAvlWhvq9SXXrdBEZshafqYHsuVH6m91QRKvxwsePWinuAA8CjBOyD
	 BJ3A75B0V7q0Q7E0/7hCTCr/fbi9+REcfUWYVbLLv8mpfscqCV0Kmw9eQciUCaFlWosle
	 PtlVs+GBW/tTgbJ9uZnOxEUREYgdMO80kwaSD1lyx8QPvYarMHT/xWCyK+lfV+pYlgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=inQzZlTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F617606A31D;
	Mon,  7 Dec 2026 07:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F617606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=inQzZlTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796628705; x=1828164705;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Y4FW8aKxawz3cCQIrBVkom+K0fzSgFY5IZFbPMSiReM=;
  b=inQzZlTbJx3VizXg/E8ySf4pucmBeYEnxLHA4O6r/64i5Ms717nOFryS
   Mi/f+bqfQPnB2ZwnSmrlfT5BZhdF6fStp6cEgrwJEoecRBxeEqrSwdVOG
   NHO6oMNSqDEaIB62kqIuGjpoGpaO1jyNmchPXVEHdlPzV/Pk9zTFpvNiK
   GzZPTYBbThf9gnkOC0h/2jBcsRFrGY5QfAgVOcF1ekILFe1xlsxP6tfbp
   yatBi6YporRkiCK/uH6WYk0WtVY+bvryFYQT75Te9EOjPkYtc2+IJME4r
   KLtqbPOPzbebAiXrqDwbUyz5Yb4tukNmM3cB8y51+jzKAkKWrP1N3Gg9g
   A==;
X-CSE-ConnectionGUID: cLlbsmkIRCuZqeynfbAGSQ==
X-CSE-MsgGUID: Egk3YFpMT2GhRVQYYHycDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5536643"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5536643"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:31:44 -0800
X-CSE-ConnectionGUID: iJvvBWRcTICbOdvnhlaIhQ==
X-CSE-MsgGUID: jTf5/v8ZSN6EDWLqi76jzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14838174"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:31:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:31:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 23:31:43 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.27) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:31:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8nOrne5fI2ULK3zH0RQSgicByg+SoqhMKwRYXOMkx2+3pN63NJGydULl1Bncpv+P2+bZxHi7LuX+Acnpuo3/9iBuFOF/qEUpSVbz2K8doCv2+QTNi+titKnaFaXL8n+8BPoMmB6hJ4aNDgdkwlzHsS7pol1Mw1+qY29xxnbfk4bbN8554eBf60rYNUAvyKIvxQDmOlH4B6AfA+eGs/iK5HEb4/x4gPg1OUi2pwAPzczknwfK7mwzCJW1rB0EqgPj9ZTSxoTg3Bk7LUZg9y+z0qtUvfvrVqcMJLlicdbYzz/JIfvyZd/ok4brdqqIgLrGoPnRQPf0Av+l4+1vAXxUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y4FW8aKxawz3cCQIrBVkom+K0fzSgFY5IZFbPMSiReM=;
 b=XA3vX7AjjtjvIlb03Mw2Aj+EznenYnYKKnEypr8JFHr2PC5rzeTr77r/uoLWsAmacaFW5FoDSPABjYh/c1aF2DFCQC1RCTf0vyjGTL1Sf9BJ5hpQ1JHPpT9uRPTiCq+BOi0NRhKOsu0CE0IvoICAHZ7OBNqnL9VNMaFpeQSVaAQEkFUlfnTrIsg09jfi2Vj4PqCEBGhY4vJk7QYTfKhABLtBKYi7hArM0g+0EE/hIO6qxHduY0E0rnzU7C8301yatXZfyBdteLic5J0QlBAJBKOOtbNf1wt+22G7tLEyNuIHrWOuxNvJDWY3sDJJJHZ7uREeS9O4ENhYSJR1yi7RbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by CHBPR11MB238893.namprd11.prod.outlook.com
 (2603:10b6:610:40d::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:31:35 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:31:35 +0000
Date: Sun, 6 Dec 2026 23:31:32 -0800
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
Message-ID: <axZg1Kzy4lbiryju@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <59e339fc-c9b9-41a3-a03e-24e3f4a35482@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <59e339fc-c9b9-41a3-a03e-24e3f4a35482@intel.com>
X-ClientProxiedBy: SJ0PR13CA0090.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::35) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|CHBPR11MB238893:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ef4eb08-e07e-4d51-563f-08df54341f9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 9eJ031OJL3XPbiIC1F/MCeTZuW5ybjEnkdEEqq5VGiNi8WfUc6aeryyJNJ0+yji+TIjNih10sxzWPcqfdBJsqysehw8eXygAhlgc3XUjmBfNtPB1Jtrxfq90R6+okXpchL+14f77k7KRcytsMxWE2Wsj4Xpm5Xu2JQkrzWpFDBFDKqpE7IhGRfUK6Y8bqDoP5T9jygebXEoF8zNIscVddZjQ0qk7dwuxtKVxKvJ0FlMo5UVKBZTSweaITXVlQDjM7AdAcCfG9XPfxwe1DgCRHMh1yv5wiwIela6Ih3x6zRIBezukWUqddzMgg824q7NcSj+oHdIQQEfQNgeF6wJHUz3lMdyokAoHvw9GhAKgYyaTL6TcibwwD6IxoUe9fRD+uo6E6d98XwYdskEAyd8ovXEVY6gItci3geAaqlqV7XhQmj3RXXH6q/GD5JlAz4vm1wgcbwYk1UDohPDauouwLqcnXlLMShMrluAnPG1RBkSmwmWVIj0eZI4hJ3OW2jEddIq6i33FVu32isBBwsN/5mXA0Xm8qull+EGRnbwfLdtlsf3RwAmMVzmW6hhcGw3mHR38y+GpWyBu4nhq2yMyMHvyLFKvKWpq9SGhWXiz7hEixsQdnTlihZYjD7gOACEmPqGcMp0noiuoUr2lmMBSoDGMKNZEMgJYicM+pSkXNPw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?glIk07E014mA/OYXk1ahn3h4ozxQvAwL6XYewR98lQ3lPVb++bCxM4OHJejQ?=
 =?us-ascii?Q?ild+9odtHJCdK14AtywhhyTdO4fR9B5hXV1eOUS9KSDHmiBEKmHVQRb7vs9X?=
 =?us-ascii?Q?BtTks0HClebULRJ0+cQ1luRaSvwRCP9OR1JvikbM7jPNAHkiei/SKpnel9IO?=
 =?us-ascii?Q?z6FCnH2lbqhI2QU2NuO1miFiWFKsBA+TyAuMRlQMUIF3sg5RIWSu81k4zt8L?=
 =?us-ascii?Q?56xVxEfM5s65TWMIpm+cKzsMit8lWp5yO4lFzB2wUmBWBxrV8pTWAzFpWoXN?=
 =?us-ascii?Q?zvGaFSh0Dg78zlEz8vs4ZfkO868JpsYx+D4OmEb2bIka2iZlXQfPvHC7DGrK?=
 =?us-ascii?Q?YpXygLRsR3ZKzEHMSyQmjoiVua0a89ExRbSdnjp5sYzwXK1TZyBSSvliO+mK?=
 =?us-ascii?Q?S5e1KDbmjMcE9Vz4ScoMj9ewVsU8RNLzIYZxxpG5MlYYkk2XIxIF63KjFq+3?=
 =?us-ascii?Q?ytCwWJT6qHRSUsfrCYtDZ8yTYzWFn4cDKYbwGwkome5xsFazVpPSkALRCIp0?=
 =?us-ascii?Q?EEiMh3UjgNZhbGwjMLIYSGlLHDFP93513v0H2GFECrpz+D6CgltvnljtKaOu?=
 =?us-ascii?Q?0Pa/TRd28ujwZ3lJj9FyFuYSc5ePQ157SzpQdiz0HW48aTTiJ+9SxIsQlSvf?=
 =?us-ascii?Q?XYQsq+oyebvDZEZr5yDWDJDebgmsYSP7eKhRmpZd/O8CqnXGMN2cb7GX+RN5?=
 =?us-ascii?Q?++ggOrFVyehltCzUKpE6EtA+k/eVWLybhHRulcs01UN9/O3ZPXPyZrdHSBHS?=
 =?us-ascii?Q?sye0Ve77pwTr4fSee5SkYa0hrREr6UYeMCnzGx9XBoXfEFDGEXX3AbWnkfPd?=
 =?us-ascii?Q?tbmRjoT2lIKQqhezKYWR7Q5ZKL1bFxHzsUerxBv4ffOuBk9W8vVHSA+2NFeD?=
 =?us-ascii?Q?tlZx5JoZM3qPGUv7tMzT1XEJrOFAvNs+FwXpf3K379Wr5Qv+Sao96SQAJ953?=
 =?us-ascii?Q?4DZ0PQzL+TEGpLiU8Yw9tqDtwOv77GRCAj9MNcjlAjnnQl+1ea1YB9cEpA9F?=
 =?us-ascii?Q?IaCmKa62XnqLhW3W/AOWmPzs+u01e3MYkgQaDGL6F6USNGHGaIaz9FxBwNaV?=
 =?us-ascii?Q?tgQbsrGntK5XKrJAcXImFlMxeiHKIJ+2MdGJFMit3G4+Xw7mtFpQ299zfUQ8?=
 =?us-ascii?Q?ceQyYVujnctPamPwEOya6YtYbsx+R2SLhOyOVlvjA3wMKO7QZSQq69A1KuMR?=
 =?us-ascii?Q?p3FskliNKtyEagMu482Pn76TnJd5rlIPUhNXi83SySimHMeJ6Jsa9P/gE0r0?=
 =?us-ascii?Q?pHTGlcaZ605UkoAXj5i7GRIaPQ7ksR3Zkv9NZpseVRGMoo4eRRsS6q4MlO3d?=
 =?us-ascii?Q?E2U3aWNvQ1UP/GOPsRvaaZFV6uOIRwNdRUE8L6YHTNjPDS+HpjpiXCZ1ML8L?=
 =?us-ascii?Q?4XA88+v4LnIQSAzY0USZVZkRlirj1SRc9vGsSxUK3EEy3pYLGjah0013++uq?=
 =?us-ascii?Q?MNZk5o33xuJiUrcXT74trFR+mAMdjoWbs6/m3bls64SuqJjG9wonb+fyZg+e?=
 =?us-ascii?Q?gPOYV8Zuxauuuv6M6hJuojfFvv8jRbnKd3eecNyd1QnZJVWWnclahrzcMm5M?=
 =?us-ascii?Q?GhCdPRM/MlUR2PbvDbPEKvzpODp88gQzW6pE2yWDENfK9FCthwkZUhbAYB02?=
 =?us-ascii?Q?A6f1Q8YguGmF9m+ZJInpUHpkQqctRoVaNJz+gACCpLZaplmOYh/cP3c5d96F?=
 =?us-ascii?Q?Pu5qpJ7H0W4hcXQy0mLfy8s0OSf1uWymsbXgysithQ8FZfutKuTiGFPDXmBC?=
 =?us-ascii?Q?eNGeD0gFFA=3D=3D?=
X-Exchange-RoutingPolicyChecked: JDlkSkJLdiAl6zsjFTBaUZ130ROA3T2TvHmlpTc93FeH6JKX2/USsLhBSDJEuq8jGUd/37yAoIfll22JYTNTMr/NpdRKLgK0AFUyIGzsPuEV60ycgej44fa3Dmc6eRqRWdqAmWU6emYnYSHR4zU4rPm51gu42s/tDqssFVnBmBg0kJ8qFZEYSf22FRh1O2UlicSfxqQE6xBiMu7ELAQAJ7r1ekrxU2QllhNJMbFzf3NZ4ooLrpfkm6Gx5RwrpqYHWrnUGrJnjr/A+MFQUk4amfxePdPQ4JjxSPM1i3rAmyruwXiDxEyZBU856ILFdPXVOB3pLP5iq5RW1+W/yI7GiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ef4eb08-e07e-4d51-563f-08df54341f9c
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:31:35.6381
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i6ikBoIC8eXl12pzRAg7HEMOYV9nfooQb7NK76MVywxoHTWtyPWjTEk/Ldwj68Oa6Cu0kYPZ786xZx5EjdXgOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR11MB238893
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 11:15:19AM -0800, Dave Hansen wrote:
> On 12/4/26 10:18, Peter Fang wrote:
> > +	/* Populate the linked list. Allocate new nodes as needed. */
> > +	for (int i = 0, pages = 0; pages < num_quote_pages;
> > +	     i = (i + 1) % HPAS_PER_NODE) {
> > +		if (i == HPAS_PER_NODE - 1) {
> > +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> 
> Did a human write this code?
> 
> Do the humans on cc like this code?
> 

AI review suggested some style changes (variable names, comments, etc
IIRC) in this function but this loop was written by me... I think I was
packing too much into the for conditions. I'll improve it.

The loop iterates until all addresses are filled into the linked list.
And index 'i' in the list goes from 0 -> HPAS_PER_NODE - 1 -> 0. I think
simplifying the loop might help.
