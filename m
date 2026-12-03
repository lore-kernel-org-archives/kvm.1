Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796303690;
	b=k9tjQu0tSSEUa1ma0jijm2Dz6LSvRbFb2uFI9xMYglcT2aIDOf5Gcoka1M9w9HJsfUXK
	 7cNCJcJ3sBxujK/Q0qc3RqrhZsV0SVzjSYzbyxiKt/jPQIZReM/PWhsKwNq+/oOtU03Fo
	 lvx8f/JHEU6FgdajRtToxDrD/naN4e99gYW/sLx4VW1NVeUZ/i/b/BKPOQXsTh1HJmXbn
	 lXsuXeT0dx+BxQiOoI6MtcRsSZMx4UZPs7Il1wpZ6Woff6AcI+f/nzzLyRH6UQyXkBibe
	 sqUGDw3awj5Dp43wUSdLb8G+aYFHg6zQKBx0Y+oRvs0LrLu49EkFhXgeGBfYtq3BGlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303690;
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
	bh=6XYsCw3Ba8vKItITOle74xVgsfsrvzYWBaV4l6ZMy6Y=;
	b=LRhLOd8r+OmHDL8snojVbCCFvJKHw7tcoaAXFNuiwI8ElggErBBe17U6cK85J7InkO1V
	 qY+DgH8xvJ8VWffFL5CT4LIlzAa6FOf+9YengUQmJejcjEUnHSSGAcXUGjNL5SEYq+1r6
	 O09/BREugnsayIAMS4elekGsDXRcdIC6cOg0ozjCEo3lvBD+SJImm08BKWKTnMFLlB+Lm
	 brhBE8nslQ49nPjnbVs4C+AFp8EFgbT0O7lgIT147KzhHimAztpkDytyfG58no6JxRAM3
	 Odg7Csrbzkcjr3KGqXdvts5Rz8dUUCo/agpgnQluha7EgKlfqJ8+ur85G56xcs1AYvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DqdvBCZ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814CF606A32F;
	Thu,  3 Dec 2026 13:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DqdvBCZ1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796303690; x=1827839690;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=6XYsCw3Ba8vKItITOle74xVgsfsrvzYWBaV4l6ZMy6Y=;
  b=DqdvBCZ1t8MIURlH3FDasE/p0lCijeB1J62iZ1WtTFcPxcaGZt05FT+2
   XpLPVgo2UKlTbL9OlET+8KeydbJJt8kX94L/nC6C8uSm4R6NXzd/QTTRW
   WQHDTWpb49TjCcaJ/PECCmCac4RumEUKvzrH7nQmatT2virB78rJRFZdX
   J+TO3rE0UPtzViY9N6JNwTNzbDDqRH5bJctVDVGHu1oxR4uWv2jQq5cWB
   aD+CJCEM+w7XZXbArMwh/zDS6XhDzdqSd23kVWKZkQXR+2ZlFTh9X1Qmo
   FXfDlO0ePe/2IrX0knuLGfkXkt1MNM3seYgFgKFP2UDCBSetmqi5iV/vP
   Q==;
X-CSE-ConnectionGUID: 6ULLvblDTdKQtVT3d80lUw==
X-CSE-MsgGUID: cHYLpx1SQ3qBflQ6komOqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5112372"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5112372"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:14:49 -0800
X-CSE-ConnectionGUID: GfOCaJP/QraKaN8KOQhuIw==
X-CSE-MsgGUID: Q/jgTYlgSrSImxV4ntF2HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13799267"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:14:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:14:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:14:48 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.60)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:14:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bYPUBmxGgvcpXveO6xncK8dGKUfbr1iEOTxqzYqL1meVDRVucKG3h1j6KCgRFc3R2RNCqsTDwnKm2eTQXAbStjBh5JQ+UZ8EiVl930V9EBbI5bbDvIrCRkZ8iymuvdu40EIxMYPkupM7V54OXT9Vl6B9Bm9t8yOBEUEyZtgoyMmBFcUXST9XVsC7Euy1VWvVY9dBq7FCHgYuhoDAY1ZG4lNXBVb/o8q1F61W5MTabgK47tRh43QubNGCOVygmx/3uhJmsr9yC8x8bdJ8LhsvTb0vURvcZALkmjfjIbzh9KS03SiGUqp1HMeAuCswxIxeQpo4zkeUixO6SBJ4+ElTRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6XYsCw3Ba8vKItITOle74xVgsfsrvzYWBaV4l6ZMy6Y=;
 b=Q4LYqam3pulUv+/YaNB/UnOS5SfbVcIkHUNJe9lKAkrOLQE7zjEF4OioQlRuHEm/l0q5HoFql6u/txcc6UutrZvNmr2m85Jwx/a1mxO/A9BvUliRvGOWd14ESUcjf2Q4lhfaDqvZKqUyzdkg/LuibHRdNsa7H87E8yWGj26/gNS+uLX4G25Z6UYb1B4N5aj+xh6Ofz1PKH+preWfufWTILYx0A9qIS8hAZ75VoZP+S44TY9KtU+n9V5Cpo79tLR6yirALMvkoqVvHsormJ/qd01dCx2C4jht4jacirIrXga7uSslUFxRVFMwT73uLIsfqxw3y16lzyb/VqqEJ8xvwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by SJ2PR11MB7520.namprd11.prod.outlook.com (2603:10b6:a03:4c2::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 13:14:43 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:14:43 +0000
Date: Thu, 3 Dec 2026 21:14:31 +0800
From: Chao Gao <chao.gao@intel.com>
To: Sohil Mehta <sohil.mehta@intel.com>
CC: <kvm@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Binbin Wu <binbin.wu@linux.intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Zhao Liu <zhao1.liu@intel.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/3] KVM: VMX: Support the secondary VM-exit controls
Message-ID: <axFrN_sqFkLOaCET@intel.com>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
 <20261203065149.2952509-2-sohil.mehta@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203065149.2952509-2-sohil.mehta@intel.com>
X-ClientProxiedBy: SI2PR01CA0054.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::22) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|SJ2PR11MB7520:EE_
X-MS-Office365-Filtering-Correlation-Id: 0639458c-6515-4861-79a9-08df513f6513
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|5023799004|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: oEZJvFLa1E5+WeytGKe3Xf9v1qRKmtJNg1wpXoMGyHIQq8ZCvL5+at3FTV8aFnlaq4bzlKODu7OPZVfGxh0qmZ2dZBvBhfObzJdQo8m0fqeU0gQjm13dmMtn/ndfJ0UlwnMq/yIs7Bv6UYaUQ1d/ZC6AoRgTbCwhwRGYbliWPHlsey9FRYDDmJf1LT78EC1ZDiEgpPyHxH0fw2NTzLbkfbMQo7QGtZA+FXHvsFdp2I5ckVuGbn7YYcSXLovtgXX21fRV2YwmdfC+uUANhmZR0jFw5NQymZ9A8xPJ3pvoaxWF4NEwa+TsoKwy3yG0DC+dSTZYt/E7ZcQM2Sc6JsDGq+X2OtwW4t2JWxcHf6yla4bjiQcufq3hMV2mQ5tskGB6xqSnJwZkUH3gXXM5LUeG9EqCqdRhEbH3Ap0p86DoBQHOH4HvdA19FWbaeF2IsQ9hr7OUPWlg3pJ1J2wEAQdujS+nNebuiggtj05YQhZF6uofCWYzjwM7UwwD6jT1aESVIRC/dK5nkjnNhnOW3yBsyH3jXkODjLxMv/Rp7mgiPVVWaf5UN0ovXiO5pbqLuJH6SOTziGPYiEFOXzYrZ+E9XYjNguhydhnvAXKRTI03Qauwfy56nuD50iGApZgMR14q
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(5023799004)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3DE26CdqMNUIyrzgnx0uPlT/mxAxGR/msBhJxmvTomcfSEOBuPID2Y1nNvXV?=
 =?us-ascii?Q?Ymq0iLfAIz9GZKvlsxNF0hRbpOxxt+hW/HgUvzilwydG+tiJcdQ8NypmUAHa?=
 =?us-ascii?Q?101szRwJKpEPU0IEbWgvrZO6A8QQ4G2oEXBtDnjVr5XLrnEIl94yEzUSvhXc?=
 =?us-ascii?Q?f1DNda2FnkeV5jyIjPVKXM2iztiZQQ7fkXbej/TboTwDK4O92q/mQxNmPsck?=
 =?us-ascii?Q?Q3GI2Ff69sER+otUhCQ/lqMMGUFiy+OA2lqJSpvX+SS37VHzNUCRltQgMPkz?=
 =?us-ascii?Q?dGJQYsKTP2TKt/XhnF4YsNhu7233B8WQLXh33NXhLX109x80Rc5kc+XzM+pe?=
 =?us-ascii?Q?Frlvow4gO07TarKJ3qNtuc4cZ0jZ6rvcrjUTvwsoy5XDfQs79pzT3oxOqhxN?=
 =?us-ascii?Q?xmbsPDfiOaiYrR5Ibl/tvHd887a3UziyJN4Qddy2r2nIVi5QKK4m0u4ZeAdS?=
 =?us-ascii?Q?tMTwtHA9AJCTKDLEGRPNckr3DDGb8n3706N9Iz4G2c+5T9KwLAwd456LddM4?=
 =?us-ascii?Q?5zjw4oQZZP1kXclLmsOTyG/zyJf5+gs72Tsr2uop7afAuoY/vm1AASTzn0qG?=
 =?us-ascii?Q?Sp4I/BYOmPRvUZAvYzoWGxdivWJ6VghDwakPrD3xoTiVR8R0bdFOxJ4Q+6sE?=
 =?us-ascii?Q?WAoJJTbhUExGYVLSTkH2LFRgP9xgwfIFMY1WtdhuZiFhvTT01ShxLdqlm5+s?=
 =?us-ascii?Q?/gyXPhxGmGmkKFWDJbXEZrDR7RozgTHaBgMGdQbJmzDjaGa3jz4S27NkKM1O?=
 =?us-ascii?Q?tG/GTgZHZj3fX72JTb2lulCjxO8AssEJOCmYcjeWczBmIJxb/A4dmSGJOHz3?=
 =?us-ascii?Q?HZGrfXRW4SqckGtsBx15cP/SI/MsUTB3wGq6KCnWomADJEziLGFv2HMOY6UD?=
 =?us-ascii?Q?eS/yHvVBh84noFMK8DQy3f8AgVWjgRAX5/zpOdHjqEtdrHL/7OWG34l3vGa5?=
 =?us-ascii?Q?fe/lXB+JP6JgiEf3JmrxZeWqUzwKN0FoX3fhZ1uaboaeTeWsryTqkvHO/rqS?=
 =?us-ascii?Q?CJ1hIOFLeLxq5xPlh0zCxLdYAYCOrAjYbI3UjfJ073pLHXVQZfZtUXBMuLdT?=
 =?us-ascii?Q?d1mPTh/IOcmcc6FKZte/EOC/yYnp0OdaDUTmSIgBbn38saMZPiyHDjf87+sD?=
 =?us-ascii?Q?rJMxdBUMp3lA9t670CewPnLGGOF+pM16pNniWv/82nLix+D1ag5fL2jF9UL0?=
 =?us-ascii?Q?8ERVMF7cQHhu+/f/grHIGe/mPgmgszI2MGYw9AK2CIsg6NSWvJAC6Mm3HaCe?=
 =?us-ascii?Q?qNh2trNfOkMUszG0O6sjKEe5eSj0b+rthULNV+IzXZ2wxwv/XwmrZ3bk3x6X?=
 =?us-ascii?Q?bmVbzczoav2/pNZIlQPyxlIWgaxXzNB3oPskvy5a/oMaNVGz7Cm8bbvHxvbQ?=
 =?us-ascii?Q?c5X8300ib6iY3BNt3cnq325fj78dV3hqk5CCxdpGjBg4wbpRbd/cGMkWg8kQ?=
 =?us-ascii?Q?upQMnvakZuArHeJgs4Zk/9fsWUr1v4Pn6H44nUejpIDGC5qlgif/pZl/WoQ2?=
 =?us-ascii?Q?tJ6DIA/j4Hv9pSlNsYlmVsuieCZ+9TcLu8mZ529StoHeqD0Hfa7bKdbLIpPw?=
 =?us-ascii?Q?n7NRhZlZTa+Ng2JwCKgse5n0fGwdYT8UWowxAyvYJ7WHmCUDPe0Ek6+csS7Y?=
 =?us-ascii?Q?hPWjHq1rJxVaLQduLZN6ds+mEPGlaOHVhkYAXhLgEUvwLpolJxS+TL1UUBOn?=
 =?us-ascii?Q?ud8UoK+nDoucVvSZy+pSQsYSLSFuYGraKfytxuXyzEnhhnFlXXIo0uhGiUne?=
 =?us-ascii?Q?c9ph+nqq0g=3D=3D?=
X-Exchange-RoutingPolicyChecked: Kv6MhGzkwmX+lfO57TTF1BlWh1uKSIqqJd1AWueeifrS5CKw5Egfu1UQseHU2in7krEqLzYJHRMDHcDJXXea5PVovaMD9b9zT2g8y3a4PDFXgsfgjTBYg6gu3lA0f2RBoEiuiFj7zYHg/tRlhVO60FGv/zJ0dTyc0LhonmG9JMnokeVQYj4Y49WsRN6YVOJXwEd/m3e6izyOlmtywlAyX0zPb5VhmZbb54/VhJNDKaDhDhR7bkmvuXwlXXWv6ZN+2nMOAwfSDatJPrk/fS8yUwICCfviueMKE4eOC6N4iikOl6Mg2yOe2VeTR+ZqxrS3OlvlPjzfNtG7EmMyWAcckA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0639458c-6515-4861-79a9-08df513f6513
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:14:43.2816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: apX45pNZSs/4JwBTHjKD5Pg1NxZowYNAXgYEXeRMBRDNSk+DhHD77Ocfkhjr15cUco3xwESg1RWDTOumRWaWPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7520
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 10:51:47PM -0800, Sohil Mehta wrote:
>From: "Xin Li (Intel)" <xin@zytor.com>
>
>Add the VMCS field for the secondary VM-exit controls, its controls
>shadow and the vmcs_config plumbing. Activate the controls in vmcs01
>whenever hardware supports them, and copy them into vmcs02.
>
>The secondary VM-exit controls are a 64-bit VMCS field for controls that
>no longer fit in the 32-bit primary field. Bit 31 of the primary VM-exit
>controls activates them. No feature KVM supports uses any of these
>controls yet, but the upcoming FRED KVM support is planning to use them.
>With every control bit clear, KVM behaves exactly as before.
>
>Check the secondary controls through their own entry/exit pair table.
>Avoid using a shared table because a failed check would clear the
>activation bit and turn off every secondary control, not just the
>inconsistent one. The new table stays empty until the first feature adds
>a pair.

This only matters with error_on_inconsistent_vmcs_config=0, because
kvm_intel refuses to load on a failed check by default. Sean's reason
in [1] is the stronger one:

"two tables provides better separation, which makes it easier
to follow what's going on, and avoids "polluting" every entry
with empty fields."

I would use it here instead and add a link to that discussion.

[1]: https://lore.kernel.org/all/Z739wdGmk4ZuWJ8v@google.com/
