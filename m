Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642904;
	b=qlEUXzNzkYf6r0RnaQeKkNEv4BxPlDO8eqrrcthm8SBKfV4ZchqPAfH8/Q3pLeFeehx9
	 MsAeSiut39Tk+4QF/c0Oy0hPL2pAGDXzWmEsUauAfh/tkHv0mtwTCHPeHT6mmTXEJf2M0
	 /lKQP2AVCHbbeqoQHQEMLmLSOq9wWyVWHHbRuWINpl72YD0CRU7negXlplfr/Z3RNoxF0
	 crox5s47IlU9ZldH+oQUo9FFBy/tva8k+Aj3R9Nnx1280sdJ1L9QlgS9/cikKbAJ7FKvN
	 g2Dgex4+wAycNmyuANNuXZyzfe+9b890IoeuD9m2O/qO8RN05/JIEW1pCGtZUjTlEdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642904;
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
	bh=lcVodP2MNF9lPzujpsxsqmDsvxuj6ajcEpelK9G9PNs=;
	b=TXDMuw0DB/RCyGxXEvzwrtaq/XXhonet6xoOl6XMx7czXd9MQGuYrMM8PhZdRt3jfDFE
	 qoqNaSn1HTifUaZqEm60x7YDeKZROS8Lcwi7bB2AWOmSk4dYUmBGo5dKanHvtkocZ2bUq
	 Yqb5fUf2MEXLGOcrR+VbRWiDP/QejyNJH8kXMgnqwP1O0kkI4q25BRYfAQdNqg9isG+bU
	 XWicm34I1yWsB0MBgnfxgzGtWxGV5/GJcNcyKNLkVZuQD2Et5E3vsBNNRUiJkw0EApYiS
	 FgXLMbHo/N98vD5F1waM95GZN1xRsowLtUSLZ2vJW7fG42atCWoXftb2C5WZa407qyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxsu55Ae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1192C606A321;
	Mon,  7 Dec 2026 11:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1192C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxsu55Ae
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796642904; x=1828178904;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=lcVodP2MNF9lPzujpsxsqmDsvxuj6ajcEpelK9G9PNs=;
  b=fxsu55Ae3XhWpxZ4h8adLj8j382QdEvsDs6GRTTKOKX5CfCPWhPRmEwX
   QYJLp837W1br/4VPwUhTrEEGn0PxWzwJyLwrJcGk8Qjw8CKGPhdDV5HZ4
   JhoCt5NPBvEywB1I+z3JvTsfsnrf3DFSp5q2YNgSXDXBI+LjYl3O0ImUr
   x9/HyAgcukjt54/bvlU7O5Vtky0ghpR+sHYhfhguGYLBCkLOjbpmlg0YM
   xW3hZyliEv9Mnz5eT1xa6qpk2ZIBs7LezIMoZP+H71/OcARZ7Mniy2HSY
   rE8aassGNiSMadkoOuedV3m+YVEMdSsqnnbvdijNV1Vg3A1CTrz36FWO7
   g==;
X-CSE-ConnectionGUID: cEEYOvLOQsWSjNEoRtUgmw==
X-CSE-MsgGUID: Rrwk5AOGRjSDxGJi6aLpCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5460673"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5460673"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:28:24 -0800
X-CSE-ConnectionGUID: JIqzWI1sRSWgbZRiEfvmGg==
X-CSE-MsgGUID: vFSUNXJlQZKYbFT3f+K61w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14891975"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:28:24 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:28:23 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 03:28:23 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:28:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ifiGi+tLzhLj2xHgxY5Qhh71zs9/J1x8n6epkU3Coh8QvG9bmW+eHjx2KDe6GLdypzs1v2ySSAmiEba0T+8tJB2qQj1P6jR7N4U3KNG9wluRA0gHMAMeDMq/n14Bozu6GvxHRMSOv4RUfpAfoTg+djFTEZxDfZzg0tqNvChEAcbfYH/djs3S6mlb/XDj7hEe3uhVbmTpqUz8kfUZJkFpsOeFoI18g3qaptZTDgcmxgrRC64R8/lTcKp+nr1DUyBd3owIIcqHNlnzNsf0BkSufm8D+sR+OvOceGSt2wDLbSXqjK+KY0COlSFYo0NVxqhPVryuL7v8BstIxMgOVFzDAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lcVodP2MNF9lPzujpsxsqmDsvxuj6ajcEpelK9G9PNs=;
 b=jkEqyqGWTXeChRAfvCrOxw6Vo6hugyQwy1QYkzqhYQmz66qn3uD4CT3xHppU0s9PdN40lO19RU9zLsWawcUviTelNB1Ohfo4ApGN+ylEHe2zxPN+ZnTsD0HhN/JqIOiuUU4w9h+CuGyLDHNk+GQ0YgR69dVf/mQMXmWcIrujxlKBF7/DQxigJJbfNZhj+7sTeb3S0ICusOp6YS6eaV3/fB+Nd0EUVzFzbPdcXWN8x23Twb9elGwCAxMhMdE2G10q7UYrQK864cHsdK/yvAWrh/6zueW7qAbXOTMJSxZUtnu5UBmwpicVVotsyUuUxMcy/sbgbNf/bKsZcWoW2x2zOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by CY5PR11MB6318.namprd11.prod.outlook.com (2603:10b6:930:3e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:28:14 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:28:13 +0000
Date: Mon, 7 Dec 2026 19:28:02 +0800
From: Chao Gao <chao.gao@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Van De Ven, Arjan"
	<arjan.van.de.ven@intel.com>, "Xu, Yilun" <yilun.xu@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"bp@alien8.de" <bp@alien8.de>, "mingo@redhat.com" <mingo@redhat.com>,
	"hpa@zytor.com" <hpa@zytor.com>, "tglx@kernel.org" <tglx@kernel.org>,
	"kas@kernel.org" <kas@kernel.org>
Subject: Re: [PATCH v4 2/2] x86/virt/seamldr: Support multiple sigstruct pages
Message-ID: <axaYQj4UyPps90HE@intel.com>
References: <20261204105951.1811487-1-chao.gao@intel.com>
 <20261204105951.1811487-3-chao.gao@intel.com>
 <e7b209044a039eacf5dd1b17b0569a7869627e8c.camel@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e7b209044a039eacf5dd1b17b0569a7869627e8c.camel@intel.com>
X-ClientProxiedBy: SG2PR01CA0189.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::15) To IA0PR11MB8380.namprd11.prod.outlook.com
 (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|CY5PR11MB6318:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e18158b-c581-4f13-3889-08df54552e26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7cdTuOCg897UuX5asq0/LS7gEMVmIFrPAUT4t5+mdF03M8yOZ0HgGzWxHioZ3m4X9loHpDMADTQKO4tc4UoeVhcLOZFVa5mOrjgkV4PzRHC1nMjeHeMGKQLvNt7k9+27vGGVykdAxR6DAgDbFbiA9cBHp1ggtYR+j6zCUhQJIc+S2kBxLkK6WAv4jJai0RpRvDmiE6uV+9Uwh6jwWIU8XvpthgEWf47TmTgJAwjF3mPKl+dC4v5H1eWUc0lxtfwM+mmtYPdV0TJmfWmZ81TMJd47QgGton/j7y1GjHoskOd3BFY/Wwz/4j7/uX0sp5KAFQ3XYMNT4V0MMc/Pei6nknTWbYVt6eyOP/EDcMbQL4G69txqLmazhKEEsgfJd/YEZDb/3Ud2pCwq/jkKDlf0XJbe0TRjfiTl89wTlaRutz0ezlzHfr89toV+iIpP8Uc23bBKdJ3e+d8adIVoA6vmka9c79aywfU5FLv4imTqyLO/jd2NoWoGG6efyp03E2DJXytRMO9FY/NGuJ6oGDuht1tFe56UFHb+Tpn9vs+DiHsxeTkibUhGO4r3rEhqmthR0VhGh5hGHseiqdjKgc312MAG86vExiebSv27Jm4ped5eTn0mbvTjCIn3/CXvpOIpbqqm+pVsPQ7a5baeqcyUqPekMFS0axxux/mkrqT3msg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+SSwfiHqs40hc7cInxd0zS/Ncad4W55HuD5UOZsskKuALvZDUKYVw9zou5mG?=
 =?us-ascii?Q?aandHD12Tp4bQDq2uRsf9lXt6c4GHg3jEibOUWnD5zfIB+0+wKF5uQDY/1Hq?=
 =?us-ascii?Q?fVaBtYBqS3dEnu4BWqDLNg76KxS90ViVLYeuaQCbXs7J+1hENPO+JsKi++YN?=
 =?us-ascii?Q?NCutHs/C6RF1+zzB9M0JDOquuI0NPVuFMCf5CBYq8rmvR1mutj45IvNpfxZj?=
 =?us-ascii?Q?AgH53Sp7kNMqsB6sAUdQf+6+ccSixgCYJmnhyT/5kwwIbrzi3kHV3wZ6N/I5?=
 =?us-ascii?Q?GYY2Ewl+J1s277r/bwzdaXYufuv+jxHA34LpVdUl+13cgHS6bktJFe/ifqBz?=
 =?us-ascii?Q?eB3vVORo13GGvpde+rTkPp16ojFrxMk28TM2Zbhlk77mse20x4f0JXXzxsMy?=
 =?us-ascii?Q?Z+CMR0AerjhjC8cSNj2/4AYsEeVAtuR33lYoYpQxEAty0VyRDOu74O+7/BkA?=
 =?us-ascii?Q?Wt+fL03gm6zFhaOK/oKIMSosXLusCQXgsV0El9fGFmEZFWU2ymBCehDzw/kD?=
 =?us-ascii?Q?Vc/lA20O3fAbFitchRg90T2gDPt4IslWlRjl7T3eqwlBXnVfzgsSPaPtL10n?=
 =?us-ascii?Q?tnXrcn+bE2T9y19yGYG65taQHiVbmbHk5oJe9+P8cj41qmqHWEyifijWxnsd?=
 =?us-ascii?Q?/NXVVUfxO902g2wbJE7aa4BN/C981Jp1h3NvXYo9ITS9zFCv6wilM7h0Yzjq?=
 =?us-ascii?Q?/RSM+iRVulorsAEnfGeVs0/Z/t4zER5OWJ3KivxDjK9ML6RTwS7fGPf0kPMq?=
 =?us-ascii?Q?pk5MvL6QBYO7YLmAZQjCTBTdiGbTdWtbEefwNQSGtSLODhYdoiCdJn88wVaC?=
 =?us-ascii?Q?fAhUUpxZqdK+Bs4Kr/+Q7Ko5V0TTv3F24BssFd/lDvwdHEdAprb0C+qdo01G?=
 =?us-ascii?Q?sf28HfabHPPNRLe9V/ENQygKOPcSMlc857yPnv7yt1P5Rg6DbRZpI6KS5H8P?=
 =?us-ascii?Q?7pJ4SMEGES3t+8XlViTz7ah8o1XbR1XI/zqnxMAF4IT/NrV0G59ocaIQnikL?=
 =?us-ascii?Q?QSNAfloH07V5KHslV7w9wuZiiFpDXMUNWAHhbgHF3eAm8YbYpx3Kk6vcjZBF?=
 =?us-ascii?Q?aDkH2q+x22loLeD2/uxPJkYYVARNqFijBSMJUem+eQS89nZJPecpTzifsaEA?=
 =?us-ascii?Q?QiwjJJpdS48eSJUpSnjo0oP4xXgVAr3DFIUXbO3IZjT9bThQ2ZH4anUVUDGM?=
 =?us-ascii?Q?rBh+PrH2R1zb9DZI7ne2koKL9SswErozg7p8BeXW2BnKrAuWVEQtwvhE6dEF?=
 =?us-ascii?Q?zj4rAb3RipOlKPAV09NMnG4eCQMdSUG/hsrSPRBe11TQE0sG0Y1Zmn4Vrj/1?=
 =?us-ascii?Q?BNUxngmtOf8MwgTBeDbGWl1WifSldtscx6oivPzEwlSGK5XxYe8HQNdYx5PG?=
 =?us-ascii?Q?51tpFk37DOQDGSLyj6Yz7c+CnvI+q6igr0e8Cdct7rxdnsUiS4A3wCGqrjTk?=
 =?us-ascii?Q?YxTEBIxYBoewKVtDw2agIStBpzf609rHU4/LwVTNqC1RSdGEq0/qr6F0CRgj?=
 =?us-ascii?Q?M1QqMHuF6rQ1+rpRtbwMPdcR/YNuiFKJxg/iOWPemPiHfCRfQApZbBTLzeUt?=
 =?us-ascii?Q?r7OTOs5lq5kFQG7OlYd+41I2+0dKwfVX3XWkY+JIb7u1MB+NRJJ13p3ra8F3?=
 =?us-ascii?Q?gc171BUPaTRX9dHqO1JckZiXAOgbW4q74Gwk6PEn/87mSBOwYV4KErb3+j9w?=
 =?us-ascii?Q?Pp73fgLqATkWYG5dazgnpYKB3294NbLF04HvdRe5j3TW3EqjscX10apce5l5?=
 =?us-ascii?Q?zaJ02LWzcQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: VBqgFYb7iWIk/gXjfg8PNvJyHmzCePgG7aSEoKvDewskJpDXeq03kxEZsdYlRGpyqtgtTS6nXu0ldfcB8cNJNonAIRR+0+kLKj1WWa9TlQn6ur7bd9yrbCBB9zkehMxwxGBouVTbvaZ0XiTOCk4Mm6bcKSLBd/iPacKotulIq6wlor7JexNxrUGwG+TtrWlS0PBqwdemBZTg00rX5JTUyC9rhqwjwaP4LE0FVWQKmoFNhohX6+C/xcYNByRyInteq24Bo6mmBQe4MLK34sJdTLE0Jz1uGDq5kgUzJTbo5GT4e+aWYrX/+HKa/zDtVv8eAbxQxgQCN9wVO+d93TCwyw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e18158b-c581-4f13-3889-08df54552e26
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:28:13.5529
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GDOlgnEdZOgS7j1CJfBmtvf86izKiI+94f87J7DMsP/MHMYv4mVkpEz7AifnzA7MzbNboebE/kGQoAv/6+KfUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6318
X-OriginatorOrg: intel.com

On Sat, Dec 05, 2026 at 08:38:33AM +0800, Edgecombe, Rick P wrote:
>It looks good. The only question it leaves open is, if the bits for the extra
>sigstruct pages were previously reserved, then why do we need to select a
>version. Seems weird that the seamldr can't just check the for non-zero fields.
>I guess then you can't pass pfn 0. Or perhaps the seamldr wasn't previously
>rejecting garbage in the reserved fields. Do you know the reason?

I asked the TDX module team before. The version was bumped only because
the structure gained new fields. There is no compatibility concern
behind it, as old P-SEAMLDRs reject garbage in the reserved fields and
do not allow pfn 0.

>It seems notable that the kernel side can smoothly increase the size without
>breaking its uABI but the TDX module needs extra hints. I actually think it
>might be worth commenting that the TDX ABI is deficient in this way, for the
>purpose of dispelling any confusion that something is off in the reviewers
>understanding. Otherwise,

Yes, I will say this explicitly in the changelog:

  Note that in Linux kernel uABI design, reusing a field that was
  reserved and had to be zero normally needs no flag or other opt-in.
  The P-SEAMLDR ABI is a bit odd in bumping the version for this.
