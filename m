Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098801;
	b=rVjVpB63oFpSCOlassMScNv7pKmCqNNXBL9hyrs+E0QfT6SW4si/MB56+8h2/Ke3p9WX
	 exQeYpj1Phq0qQC0SxMtS81gwpDqaVmGOReTpxfh47QeALs/qyLeMA7akxMEAlU9vePd+
	 5XbJcbrsVQ+3dsOzTMWQiFwIYjsGl7Liu4XR0uvAIIOWpbS9yx6rEHO4vxMNCTTvXBt6z
	 VZLscPSXZNNDfQb5N2q8MrQvPWWWzI/1xZSJGjVBoK0wtTQfhjRl+fxyLbTKZNumBIzWU
	 5iviqHIhyHQID63ONiWcsoG1BoodjNvwJ9TsKJlKcpifnJ2+yGaBymSAkW2xdAe5/Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098801;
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
	bh=6m7hvC31pgQCp0hfd1hRNjbur0HjC7ZI7y7DZl3acuU=;
	b=HK66RMzveXVVg84lAokJrmoLuV1KiCFxmeaET02kQqt+Jc+OQAnCuxudnEMEn5uMZWzi
	 4ChTc6KCIldqkiq0NTHshjU0gzZewMHmozQnQhVCAHDIeGG9AHYO/sFf9zWAZXD8B+nOL
	 yNaaox2RKmGX22x6NV1dWciYrRqmLXADgSsSf9FliJ14Fr8Ab9mGII2/WqMjhWVy2ZNau
	 bfPU3KQ+/qhXSws0/HRLrPVLFnexY4JblzP5CFFN7qGfqEJGA4PkuUSqRF1JzV372o6Ay
	 XAxss6CUoAXaOIqRcmPlZECoFWklCDTBAklJ76HEQHv4Z2l9bZ2q4wLdFMip95vd3KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VxCLCsfC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A50606A31A;
	Thu, 24 Dec 2026 07:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VxCLCsfC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798098800; x=1829634800;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=6m7hvC31pgQCp0hfd1hRNjbur0HjC7ZI7y7DZl3acuU=;
  b=VxCLCsfCz3zaS/slkJCgTcmCoexcUB7x9jH5V5GxHiIQUoTSmqBMkoPy
   k1GMNZJPUQvB67Wh70pRn3bd51Hz87qN9gQ22HXkGH5zTBJp+fZHbCRkN
   FgSJTg2dzEmx1SzjLzMs+65+n2HJ+7v/z+Zm2wTSqK0tnYPt1n42O0Kkm
   XlHYWFlvdr4Dy5k+znLiZb1y/RDLL0gP+iDGIYE13DsX6VtWfWasO/q29
   tHgteGiE7iOI3KiH8z3QM+d7q1QNskmh+PpsA8K76kTiKEsfC42WoBjvR
   b5OEGTn9DiIDxZrcXUMPKm2IY59mruGjshD4p3Y8/PgTSeY10H0eqC3ot
   A==;
X-CSE-ConnectionGUID: HaG/sakCRdSXoqu8JWI7IQ==
X-CSE-MsgGUID: GWyNGurPQDy3Csb0glAKcg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7074275"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7074275"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 23:53:19 -0800
X-CSE-ConnectionGUID: LNsR8zqcTOiu14OiLX6zHg==
X-CSE-MsgGUID: Iv60qBBlS0+4vhm0HueNqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19567923"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 23:53:20 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 23:53:18 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 23:53:18 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 23:53:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jyORIVkBZDm+KurbR5T+UUouDCMuyJPGlIRkPSwr/oZ9wV/SSA1gdC6WlS9acKMv5uwf07tSBcpx7wa1XB1WEhJ7eGXLiGUnMfLat0Bhuaj8gvqcHS31z06e3YiqHukiCEUE86439tdWO+mJd7u+wCcZgQ4ByS0tR8skGaTTaVWtWPBsWNtrul3GZfu9mLbRFFhDbQOexIxBBZhqiSHv/kqLTFm/Y+HzDTtGQn7Fe1bMlJU7aFAmW0a6GqeTWlA89ak2tg/zrUfTwXG6Y1eb16LEPS1oPzepGee3ZPubJNQ0KZ1Jhepqmh1XJflWGZqQTaBb2mNciLRN5Uz62YTdKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6m7hvC31pgQCp0hfd1hRNjbur0HjC7ZI7y7DZl3acuU=;
 b=DQ4Ktw3c7JEudAeHHDCLQ9mkAPh56CxpN5F8IHDFOqtN0YJ9SDeQA0WI3MQ6LweJsqp3+o0b1e6c2yH7Ba7MgoKzAFF61MDDI2JF4bJ2cDkhnN/f2JMVP2BZr8R59EscBPR4i7ImtuhCUlN0sRSU17lwyVD1Rj/6UjTzV3HahploLdZyGLyKraWG5exUbEEY12I8t5cG1UbeCpAICx2xwdDdUgYu06vqe2T9fX/ngIKYjseJ8a/d3/rGBRQKyrdIhGvQJq/ShU3M9hLf4tpvZeK0Ur+RnzcJtQOLSclTS1vDekMPqOKpw1s4zlbGxCQ+2tTZgbI/AfEzNLOWK/jgpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by DM4PR11MB5261.namprd11.prod.outlook.com
 (2603:10b6:5:388::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 07:53:10 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 07:53:10 +0000
Date: Wed, 23 Dec 2026 23:53:08 -0800
From: Peter Fang <peter.fang@intel.com>
To: <moe@flashbots.net>
CC: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
	<rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	Erdem Aktas <erdemaktas@google.com>, Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, <x86@kernel.org>,
	<linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 2/2] virt: tdx-guest: Poll Quote status every 10 ms
Message-ID: <ayzPZIXS3fYjISHE@intel.com>
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-2-d89f26854b88@flashbots.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-tdx-guest-quote-poll-v4-2-d89f26854b88@flashbots.net>
X-ClientProxiedBy: SJ0PR13CA0216.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::11) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|DM4PR11MB5261:EE_
X-MS-Office365-Filtering-Correlation-Id: 69d4a354-5c68-4f31-057c-08df6192f499
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|23010399003|7416014|376014|366016|1800799024|4143699003|56012099006|11063799006|6133799003|261009223027099003|18002099003|22082099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: lMdeJf5kv2KRGXlc/GOBIHHrqVroYqndXzA9Smvv245+pO0lEQxCIxbNcLXhp77CjKPcz63jdHkZ+qLiTUR3pUGB4l/xF9kQJ7j1lz5NDeYISR8Ljl9zMSXckTt1ff3cybVVthsiYC/ebqbQL0DYLZMW4chwyTwivG7uPuUxcEf9eEBTlVkc76OKbF2ZAsVSov9Fj4XYdjyJOeaEip+IhelaohBRlYkyvAc1gWRLCFFY180w4OE0FZL+NmLjBtCnNbNxmt6f6r9GYm+POZLxUT7CM/FsvLk+1vnuyUbEzca4AtxUiujHu9Vrvkk3eWRiiR1FLv9MC0Lmx8BR1n57GxGMNXgnyObv7WSqieOZUynxWK3WjnvE3dzAHrSdyWceyKmRbb58YK4uNlfdXPvWRtvT9ANGyCwkGQLnBEvaeK+HlFHJ/9GWndNlC3VDH52+X/S1bkcq5YUQMAxJtKMcWARZ8fRDapZsZqCRgq5VfRH0mgEhdpkjaaZsmKht71lqkVBEfBRSUP+ZAfGbg5QrkTMbzJEMVdpAxKhZgzvTEuiA8S2eCWn2s+qjk87JaSm0ijyiy9LrdPTwpA3UNLVSLKApJFZGcTVlnYbUIvP6wmY43bQiDgNUKTuz655Rh+wZG1rDVoiwGm7GUolRbE5HpRY3ao0B/LJRXNRF5+0Thic=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(7416014)(376014)(366016)(1800799024)(4143699003)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ospYbGiMUuUmmzAbCjAq1PaCMK09qw3wO/jrCuMDC+UeCk79Ta4vj4U26SDl?=
 =?us-ascii?Q?/zFCDPSUpgT/8ZJW4vLpWKsoDB4KCQjxUj4cGcxZX4purjiGqdbkNaZ0Pqqy?=
 =?us-ascii?Q?wJebNeDfSQHqUdzL2APH1wvs7Fr5NdlOZae/JloW9xwgH+bS+ZSwkT1/IdRh?=
 =?us-ascii?Q?jhO+ncwPVkOyc5S/lknlHusBwbvG5pJmne6+c+h5oXVZiV52l7XDznMWhtl3?=
 =?us-ascii?Q?Ue+oTyTGFJiT0mmhPC7wVs/6ab883hhyt4dwRW7Jhz0+lErArra5RfOXl7lD?=
 =?us-ascii?Q?PDxCrQ/NeHZfxda07T6etq7fsItRJsnLWs4jkta1A5TSh4vpfV2kQgRLQZWK?=
 =?us-ascii?Q?0oZ/mxbeUhTg6oXaH0FMPqtUvZXpAXuFQ16tmVGOvyNF0OUlt1Hb/I+UB0xw?=
 =?us-ascii?Q?EhL/Z4jNnxGHfNXD+OLmnK4gPjLI2jYSAWSOisZbJQ0W6zOIuot+xQuPRxBz?=
 =?us-ascii?Q?m80bFQ0tJqfD/DZGH8JJOxNCyg3vG55McEBUwE1yE+4zUSKxyxuuOZ2E7lnX?=
 =?us-ascii?Q?vqynsve0PSEpbXSax7k0tdVmqsxuN8PqjRZp0VHmcgH5XH9cfXeXsfVKEShe?=
 =?us-ascii?Q?Gqr9anQ+aVgPZyBbkXeGV25Gruy8I7gUfTSwfcEvhlogAgrYWzyJOiraaTey?=
 =?us-ascii?Q?9rTmbxdpPWXLwUHIKGIhUcZOCfuYvi6rnHrpu5qMOd9Q77GMelZOFySgWpGY?=
 =?us-ascii?Q?Y7nNLYYbUhDchdLp3sQmPqiIpAb3DMmBJ2+Fgy0SmP9cpqoel83YujnQIiVf?=
 =?us-ascii?Q?RV5d8J6130Dui4BSF2nXAhJzoP3ZujbUeUYa7HodIngN+mVU1tZSGyf6QTB/?=
 =?us-ascii?Q?6RZ47Z2zZ4FcaMh4PN2ExAFkwf2Xf1pVh1V0VDhX6xQ4CMZ7Ofe0dELLbYRQ?=
 =?us-ascii?Q?1IcpofmWmoAnpdLZjbVTuzh4KCrB2zSoj6yKUXTVOEzl0eK1fEaNOUW7NhpZ?=
 =?us-ascii?Q?QWNT8FvqKbuHm+N+Uu/Ftn2BmOISgsCl/jF7G22NcuFAha8beZe0NQvu8Frl?=
 =?us-ascii?Q?NszuLjPD/QZTzGdQCr5sxiMxbH94b5/5tMr7czuViQrdN1xH0ZQRD1rFRXqa?=
 =?us-ascii?Q?k982++T9mER9Mo/5FbjaUlxRN9Iuh9PXA0BpGxCj108x/puP+bluWKQKteW/?=
 =?us-ascii?Q?eZ7ASz8PwZHPz701nlaYjAwNB01Ke+aZps2jIC3x3m3K+kLdiPe3ShNQsnY5?=
 =?us-ascii?Q?zKDuuKj/y/x0xSm1RF0vhfi8XHvsujXKjcFBG/7Lc+AyBYqxPKB4iBw79OBB?=
 =?us-ascii?Q?s0zExnRYMb2I3KwqrFA5EvnlW8A3YhesJiFSslO1oksoJD2SO7p0vlqqfvbu?=
 =?us-ascii?Q?GdtIkpbUGwSZ49au3FtKx34D5l7y9sq3N/S60ACL3LXoYcsxaJ7grqtT7Fuj?=
 =?us-ascii?Q?KoClQfopaxvrKUWvGp3X/t82XxVtXF8FbvU7Hofwo230wqzL3GXnUuV5973e?=
 =?us-ascii?Q?MHLC+DwrHq1kktiR6SZ8xNdx4Msm1bEQFpiC72/onZk016iylnL4OdJvDWRe?=
 =?us-ascii?Q?iw9F2bw/S7o+WNLcM0bNYSdrHFyS7I/eatFMWhwSsA1Bajx2Et1oOLA6j+T0?=
 =?us-ascii?Q?SbxHWvOKvIJYGKc2nYwdoRINRdrL6ZpFgtdU5Owa3+HEo7OavVvF8IDdysOD?=
 =?us-ascii?Q?vHjCCjjoK/Sfp4mBaCnWgN64uHrlGAPIQm6wrZiafC8aydscZZ9SB0An87ny?=
 =?us-ascii?Q?wn0Z5FTMx69L5MGyjHfCsCAoOkfCEj8hlG0d1MyKqwMideZZUItS9m5fC3Uv?=
 =?us-ascii?Q?hkKdPOxjcA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Ry8YNXODQirYKoT69aMeA3kd2M8I4IprMw4WElWHEV6yAJml9ADMfcwYch9XQO+yhPyqoEdWpxDs/wDjVcDTmmCBCI7vg7nFaMnVY4wQo8g+iLrikgk/Vkp24VXKNjrXbNJFgiYQyyhhKoHLNMp8E43bbRzTNmFeOEVlFmHNLznyrTqyVRIehM3nM0s8ssJ3CZjMlA/a17TlCmsOCMAIwxSbTXeHZg5zwcJQeoAlyYhxb8p6zA0Rw+gH/P2++Iear22mIxYViA38FkZcQOZf//qmpaM/6UtPxFhdFSRXXt6yVeoPnbyBYOukH38wnxme6iYehymYMf+DBJV23sgzpA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 69d4a354-5c68-4f31-057c-08df6192f499
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 07:53:10.7886
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y6derDFLokY8zmT5MtUIVYE1gw/4iDAa0KAUrrQkL2+wzahRF7ph8F/t2u6CLE4mlw/FLjLciyInI8d42+lu8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5261
X-OriginatorOrg: intel.com

On Wed, Nov 25, 2026 at 02:11:51PM +0000, Moe Mahhouk via B4 Relay wrote:
> From: Moe Mahhouk <moe@flashbots.net>
> 
> wait_for_quote_completion() checks the status of a GetQuote request
> once and then sleeps for a full second before each further check. The
> VMM has rarely completed the request at the first check, so every Quote
> request takes at least one second, however quickly the host answers.

"every Quote request takes at least one second" is inaccurate, since
some requests could be processed before the buffer status is checked. I
feel that this whole paragraph could be written in plainer language.

> 
> With a local Quote Generation Service the VMM completes the request in
> a few milliseconds. On an Emerald Rapids host (KVM, QEMU 11.1, Intel
> QGS), back-to-back Quote requests through configfs-tsm took 1021-1024 ms
> each; with this change they take 14-21 ms (median 16 ms) at HZ=250.
> Since quote_lock serializes requests, the one-second floor also caps a
> TD at about one Quote per second, which hurts users that bind a fresh
> Quote to every connection, such as attested TLS.
> 
> Recheck the status every 10 ms instead. msleep_interruptible() rounds
> up to whole jiffies and adds one, so at HZ=250 a step takes 16 ms. The
> sleep stays interruptible, and the timeout becomes a deadline in
> jiffies.

I don't find this paragraph very useful. Not sure why it is describing
the behavior of msleep_interruptible(). Plus, the "and adds one" seems
wrong?

> 
> @@ -271,18 +272,21 @@ static struct tdx_quote_buf *alloc_quote_buf(void)
>   */
>  static int wait_for_quote_completion(struct tdx_quote_buf *buf, u32 timeout)
>  {
> -	int i = 0;
> +	unsigned long deadline = jiffies + secs_to_jiffies(timeout);
>  
>  	/*
> -	 * Quote requests usually take a few seconds to complete, so waking up
> -	 * once per second to recheck the status is fine for this use case.
> +	 * A local Quote Generation Service usually completes the request
> +	 * within a few milliseconds, so recheck the status every 10 ms.
> +	 * msleep_interruptible() rounds up to whole jiffies.

Same here. Not sure why the "msleep_interruptible()..." sentence is needed.

>  	 */
> -	while (buf->status == GET_QUOTE_IN_FLIGHT && i++ < timeout) {
> -		if (msleep_interruptible(MSEC_PER_SEC))
> +	while (READ_ONCE(buf->status) == GET_QUOTE_IN_FLIGHT) {

Please mention why READ_ONCE() is used here when the existing code uses
a raw read. This is a separate change.

> +		if (time_after(jiffies, deadline))
> +			return -ETIMEDOUT;
> +		if (msleep_interruptible(10))
>  			return -EINTR;
>  	}
>  
> -	return (buf->status == GET_QUOTE_IN_FLIGHT) ? -ETIMEDOUT : 0;
> +	return 0;
>  }
>  
