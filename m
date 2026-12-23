Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016728;
	b=FPKO706THZGJsXhZ39qYprzMnjmBXkgifJGZAaSgcNu0zB/Qx40UDwVAvyebHrwqWsbG
	 kAYnmqBojaCfAq73sCcEBxkJoAXfbKGm+CTcbTDHLGB1MU9at8eQ1km9lTaozW3Ndeo+F
	 9Csy7EUeHqfTiyB3l/xdGmkyAdaGOUPRGgbht+N0lvasFh0nNfpsy4q4j+I/8gLsTc5Hw
	 GitJ4oncuWR7p8fS6HOqNIu5oIWd3sO2D8p83QVhGYZ26E3lnhG2zGEl9UVruNOjmsMOI
	 ukBzkE1b+2G4ueLinCbt4awHevVnmi1XQTiY0YAOV1LcThIwih6Z9po5Tjt6ArAd6mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016728;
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
	bh=mN/VKk9gHqh7/HbUENTGOTsfP5m1DLFx274znVVZ5Ew=;
	b=Ko4kYhnLhLL/yBT5kqNTLj//c9hTNulz271R8lkq2TejGIpnpfpMOfPY2YWYrtJr2wEq
	 kdTXqFf0mYD/crO+jNv7QTI3Qm3IW33OcetYmgI4W8HRjP9eizIlb99mpmw6H/r+XmTqM
	 XsBo9gEZycTqSOizHxy73UFItYhixCwjYQRJ4haWwWbxxBXi6l8xFQox/NZrXj9U5eXDo
	 kaV+LgMFl2CioGuZjZ+QWzrttU/Lv/rSavzBMObqegZ0Aaco91QaHxznihtnJfHc/iNms
	 7Ae7VydME+N3OUBFiDXs+DdtVBmoS2Cqp2mGbd6guh4OSsmC5w3Qv6ua97Z4cVR6rYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j4jv1ZIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7993C606A31A;
	Wed, 23 Dec 2026 09:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7993C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j4jv1ZIM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798016727; x=1829552727;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=mN/VKk9gHqh7/HbUENTGOTsfP5m1DLFx274znVVZ5Ew=;
  b=j4jv1ZIMWpY8atsrDnRqObQkaH8gO4EBADNwDgb0x1gidxNXtEDv1pd4
   uRaWWHgronV79FM/hTUjzISKCWeSEe2BIScioFb882uzRWY55D+rJzUeh
   JLrVhulv6Wye/TlWcyKaN/JFXz3Nv0BqEwkcRmJEI7uxHDoORpBzmNfZI
   aJU93e+LpXdim1rSFJ2RHt65g6oQzi1hMoDSOxHtHeKv0MphfyFMCL3+m
   ESU730pSVNtrCtlivTusseOLDCuqdRDabU3kj+P9nXcI/zHqM493Q/BVI
   49JnCi80U8G9FHIJ2d5j38DUh5SFS5k0HzINQey68z3EPYm5pPEk9fgQx
   Q==;
X-CSE-ConnectionGUID: wTby5Zp4QRO5DjYcboeefA==
X-CSE-MsgGUID: hm9TQ2b/SIelF93lGr9ctw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7059070"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7059070"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:05:27 -0800
X-CSE-ConnectionGUID: DKBjuKj6QNiymtecYv00UQ==
X-CSE-MsgGUID: bf8UC0yQSX+duxqAJCOS1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19798731"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:05:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:05:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 01:05:26 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:05:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jM/QljIfUY/Stn+7N1EH/FeEuKjKJ4ZtugRcG+OcsGjJwX4ChRag79egE6Ol4ihT6foayjU7xb7qNAMc9e14OY2VhgckI1HQl2sQYrpoSfhP6759CJ7MGHBY+9k6l0rCfkcCd+2AeEs1SWhNoQ7lZoQOW5194fcr+ya8Tr5vlDzmsSQzIDomsO3MXwmvoQpoAT+2yFADt5O78Do7HKZ9uhRJmHfeC6RHTSDCofzpfm/FfTnTwUYDfQBdeo0tEIercdaKuS5wCaRXKsq40vzrfDWdRdHbPRFpTd0ioyshwONVKcYUyzrQ+lye5z3XKRBDWqCbL6FAWaJH4gAW2jeK6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mN/VKk9gHqh7/HbUENTGOTsfP5m1DLFx274znVVZ5Ew=;
 b=QsCcQk4Um2et2pcRPyoLyFgp5aaq0937Ka322IhZruozYUjPcMFv5O24r37M+mXdRH3vfcvOdqQ8SDP2WKdjtUGavH5DYchza6dUlOC+09GFCWy5qVfTREMZQGDdDK99RJy7WKuHXtvLUjRmzxaxKcetTmbBli3r+3foodDj4vlhTnAszW3TnZyRf24FB6WmvMbEilklQbgfwLoljLdPI2hfJBNg2tlhH3VWG3x7imP4H3jWmEtqE8zsx0UT3GlFcK13t3Hzzo2glm8pOEpu855c+kDg1Ohnyg9O3KpiXXLJb2/qvKLQYC02MKmLj+ftFUMVygFnPZFqBeWkhljqOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by SJ2PR11MB7646.namprd11.prod.outlook.com (2603:10b6:a03:4c3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 09:05:21 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 09:05:21 +0000
Date: Wed, 23 Dec 2026 17:05:10 +0800
From: Chao Gao <chao.gao@intel.com>
To: Zihui Guo <youzih27@gmail.com>
CC: Sean Christopherson <seanjc@google.com>, Paolo Bonzini
	<pbonzini@redhat.com>, Binbin Wu <binbin.wu@linux.intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is
 canonical on VM-Enter
Message-ID: <ayuOxqqzcCo-7vtH@intel.com>
References: <axlKAkcgzn_DZ7El@intel.com>
 <20261209172647.2449922-1-youzih27@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209172647.2449922-1-youzih27@gmail.com>
X-ClientProxiedBy: SG2PR06CA0239.apcprd06.prod.outlook.com
 (2603:1096:4:c8::22) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|SJ2PR11MB7646:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d5875b3-0991-4322-410c-08df60d3df3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: q2gEz0meb2BTK3iYOxiENsH18fuqH0EIAUq9F0HGMIF4lwjw/EeylC2kPYe3IapOjSITu12lcSCzkjbHy3yPecJosq9vlyx3IGeVDw47YRt40OfDmC+z8BbZKS0VuvIvdCqhl1fP+RyTOA/OiqEO3NGSSYuEIFe70O0mncQTDpkresymGODbeew0ET/BsODPdfaZsyz98f/6mxQEQnzILzVyBDRdoV2Jj7Dz1v4cM9MLyrTefngx2UMmU3QokRiMkNTGaW0i0hK9a0hNN3qrRfWiLcb27AjxcpRVYkpeNiIpkkwggws+kyE57Dsqxie+Vke63iv7I0nl85FoIeTJ9xLYnK2Et/B/7GeG0sW/BVg3aWV4RlVIfVjG34d+UprYonB6QsKCdgsOgMtmo5pkt15oa5WDORcXzjcSFNwE5eqTPHjze+uHHJnuPoe7ck6ab/lNqjlSqfxJHElrEtJ+nrVj9iL1NloV+56P7dtaCLktgPMO/VS7MTninmPEnod6KpMXwK8V9EjxPgOuNa+rAHkqK0SeHjxX19mmoWvoEHOR6te87VnrEN8aBSIRFoHlHZU1ML7y4Cd8WsttzUzPxku+37zKfFuTlk4+qiABAW6aTwfvwgwvPiAdPcQTrUE0PcMsBhtMGRxnOYBjyy0U4yaYp5+Tm0QcRDHxgWaHUK8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LCzdwzSfpB+CI2rwEkmE5DZDS586q3hBogj+Cpbeq/XHobATyOsbx2gKCXCf?=
 =?us-ascii?Q?aXEJMv2QQkWh34lKRKscZ2lbpsg9otxEAbOLMfvV9aCI85Uo6fosjXNspqFf?=
 =?us-ascii?Q?I65qrtL7YdQsfNmgf63WmXmh++oe9GpOL+i+ooLD2u7pM8fR5Z7wAMUGSUH2?=
 =?us-ascii?Q?UiHjb4iu5R/G01g7IRMGM3dwIca0QU6kH38ggJJgGA8GqkyF1lHmfClZ39dm?=
 =?us-ascii?Q?WVz2csDc16DTEYt1BIPCHFlbKZDQILjJba1UU5ajxnFFDGSBMWIfp+KOu5jF?=
 =?us-ascii?Q?6gmKKuajnK/rTsNfk4tKM17zxu5aXdWkYK84jlw6q2ZedOcBpO0iC195986v?=
 =?us-ascii?Q?2VNjS3TxvvBIOpnic1e/5vmfehHdaJSSPlPFcdlj/2zqdzfpUkdx+TRzJx8R?=
 =?us-ascii?Q?p4Tn4V5jlvWp8AisASh1sJh5PS5tWdRSaPLqaSAdb30VD0J/TB3DblNKpRPk?=
 =?us-ascii?Q?q/GZwApW/XdGeTXm2Qom/MmGRe9288kKCAMRcwpB0lPOa9bwAEJxvJVTUqUv?=
 =?us-ascii?Q?lXxQyhJ89091L0hLkDnUbm6UU/+7RR6NpdwjBdNBb7/iniFyRA6KUHoNM32C?=
 =?us-ascii?Q?uwuzW0aXKzo/B4Qh6hDwnXoEZgxcDJT6q1TONwCFl/kviPKMoc7fmD163Lvr?=
 =?us-ascii?Q?NsBlr/sJL0B4hJYyO4ci5wPj/y8lDWgulBhQ3BjKBmAEJhurHH9IQ0UL2it7?=
 =?us-ascii?Q?vkpaRMuvHim3rJLAODJ0r5maH9gT5+hMQqAGC8VDaReInti1Za3ER3QqCvR5?=
 =?us-ascii?Q?2rh7zz3YQ1x4JpSRbMbUQ5Mk/ZmrFngaUE1tnfeWaqFTZfgoFhVxNj3wYMmC?=
 =?us-ascii?Q?wsFKoKlMuSrfqerbFXhNPNt9ojWbJXUuBiYPFc9BfBREV7xyspSqLuvYZYdo?=
 =?us-ascii?Q?YZX62LAuUfqOBU3c+93C6tUpY3ksEPoULkXSnR27cYpck8Fd/hmAMPIPcHYS?=
 =?us-ascii?Q?ngNLoc/lGnpNU6nb/neSCCPO+jSvA2/ZFciifuyV2qGfXKJJlEc/XPF3szN5?=
 =?us-ascii?Q?eOUUCNQgRGJhHHzUtWiDWA9NebflsypzGth8ABWmeF2pd3gJefeYw5DQfL6A?=
 =?us-ascii?Q?REnBze5Fi5dsyZmglzPdcfzBWx9P+8DPt5Gnlm/PkpKKKvrbPSzdeaTj3qHS?=
 =?us-ascii?Q?xdHS+RQcYYI03UL1gHmbbWmHPGycMGMB1rYyAou/3OhBYCysh0nFXhdHVP1w?=
 =?us-ascii?Q?9kl270EdN2Vdo2sinihUKvtz0XI6/WdfQG4qiKJr8B3xnJPnPLgVydIQFJBx?=
 =?us-ascii?Q?ASwjV2woc24c03g56Ia4R6GWvvbBzVKDyed29gRgcHHF19UOC2id0ScZIzXI?=
 =?us-ascii?Q?qBjq2w1jlLSKV/kXgasrPfvZsZRZ5clYHswmsbteKvFNbU2WwS33yOmb8vPa?=
 =?us-ascii?Q?nKHpJt1is+g5W7TrEBVHbzH1JGpeNgi3hlOciepzP6bZBcqmbxgahIv9nitt?=
 =?us-ascii?Q?71YmKxqsMF95XClgl4EnKL5Rzdcqj/L/V2eFBx1WU7t4ZxKoS0rY/tWDUfjv?=
 =?us-ascii?Q?2r9lIpE2oZDA36fKU83WOpcjxjRJ5sa72XCyEVfHp80N2YxQAHK5TEzAcBy8?=
 =?us-ascii?Q?MHPew7z6oAN7RL/PqvXgc2bIXxKeSxXqI1KY0zqbQXJiHn5c+2gL1zxGLPkK?=
 =?us-ascii?Q?yJTxol1i0NJu4EZC+g8d2k1TxSofGvzdDcAEkJ9kj4DEYxWzpxRwsSFo9+Vg?=
 =?us-ascii?Q?b2g9lPlStxWPXI+n5+iErEXtXhJK5JHwphjgjkqBEfCscaziL466lco/+dW2?=
 =?us-ascii?Q?l2qzsslFIw=3D=3D?=
X-Exchange-RoutingPolicyChecked: ghx8N6unHyyCWq4BKro32HvrajvnVnYzTX76CtAMTyr3eH2OkT+ztXVWYimvqVpDoYNdyjwJeHSwcMVRfsLw1assBnCjAFshd1jY0tBlFGfzhM1yM2D3Xc6uzJAlWXmxMX8EQhRMt44TQxi8ZAU2w1y4UBtYktHPeL6sZIX6g1o9KBrO4qD9Jxu4B43bG/ZCRxcTk1sVV7aBxxkGZ9LNTYeeSQWVI7n8Gv6nitGKVz1xcOrOQKOe6R1i1t1nFlisFWxGXXJBQtjX1c7lJDX71yR6iNvSbzMrirhCn+Ke02cwFuwGQBpt1mXBoQOFRVMuwYJsU0sn63yAhuosaK4ksw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d5875b3-0991-4322-410c-08df60d3df3a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 09:05:21.2513
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EpoIGwHWlwUW/ADw7klQ6aowNLzF2ARhFVh/8CoM3PXXxeeoCCV6iohHiPfBFOrykamGxat6MC9VHs8VXk39zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7646
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 05:26:47PM +0000, Zihui Guo wrote:
>On Wed, Dec 09, 2026 at 08:30:58PM +0800, Chao Gao wrote:
>> Thanks for the patch. While looking at it, I noticed that
>> kvm_is_valid_u_s_cet() does not check that the value is canonical.
>> Maybe we should add the check there, which would fix this nested
>> consistency check as well. It would be good to add some test cases to
>> msrs_test.c too.
>
>Agreed. The SDM (Vol. 4, Table 2-2, IA32_U_CET) says the value cannot
>represent a non-canonical address on processors that support Intel 64,
>the same wording as for the SSP MSRs, which KVM already checks on
>WRMSR. In v3 I will move the check into kvm_is_valid_u_s_cet() and add
>non-canonical U_CET and S_CET cases to msrs_test.c. The host-state
>change stays, since the common check then covers the host's IA32_S_CET
>as well.
>
>> Also, I am not sure why kvm_is_valid_u_s_cet() has this check:
>>
>> 	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
>>
>> I do not see such a requirement in the SDM. I guess I need to run some
>> tests to confirm.
>
>I could not find one either. The same table describes bits 63:12 only
>as bits 63:12 of the bitmap's linear address. I have no CET hardware to
>test it on, so I will leave that check as it is.

I tested this on an Emerald Rapids machine with below kvm-unit-tests
changes. The CPU does not require the legacy bitmap base to be
16KB-aligned, so we can drop the alignment check from KVM.

diff --git a/x86/cet.c b/x86/cet.c
index bb031b80..5326c1b1 100644
--- a/x86/cet.c
+++ b/x86/cet.c
@@ -289,6 +289,51 @@ static void test_ibt(void)
 			    exception_error_code());
 }
 
+static void __test_cet_legacy_bitmap_base(u32 msr, const char *name, bool fep)
+{
+	static const u64 bases[] = {
+		0x1000, 0x2000, 0x3000, 0x4000, 0xffffffffffffd000ull,
+	};
+	u64 old = rdmsr(msr);
+	u64 val;
+	int vector;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(bases); i++) {
+		if (fep)
+			vector = wrmsr_fep_safe(msr, bases[i]);
+		else
+			vector = wrmsr_safe(msr, bases[i]);
+		val = rdmsr(msr);
+
+		report(!vector && val == bases[i],
+		       "%s: %sWRMSR legacy bitmap base 0x%lx, got %s, read back 0x%lx",
+		       name, fep ? "emulated " : "", bases[i],
+		       vector ? exception_mnemonic(vector) : "no fault", val);
+	}
+
+	wrmsr(msr, old);
+}
+
+static void test_cet_legacy_bitmap_base(void)
+{
+	if (!this_cpu_has(X86_FEATURE_IBT)) {
+		report_skip("IBT not supported, skipping legacy bitmap base tests");
+		return;
+	}
+
+	__test_cet_legacy_bitmap_base(MSR_IA32_U_CET, "U_CET", false);
+	__test_cet_legacy_bitmap_base(MSR_IA32_S_CET, "S_CET", false);
+
+	if (!is_fep_available) {
+		report_skip("FEP not available, skipping emulated legacy bitmap base tests");
+		return;
+	}
+
+	__test_cet_legacy_bitmap_base(MSR_IA32_U_CET, "U_CET", true);
+	__test_cet_legacy_bitmap_base(MSR_IA32_S_CET, "S_CET", true);
+}
+
 int main(int ac, char **av)
 {
 	if (!this_cpu_has(X86_FEATURE_SHSTK) && !this_cpu_has(X86_FEATURE_IBT)) {
@@ -303,6 +348,7 @@ int main(int ac, char **av)
 
 	test_shstk();
 	test_ibt();
+	test_cet_legacy_bitmap_base();
 
 	write_cr4(read_cr4() & ~X86_CR4_CET);
 	wrmsr(MSR_IA32_U_CET, 0);
