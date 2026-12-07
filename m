Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634586;
	b=3SsQRY1a53Mdk39l3nzWoacj3zWvZ0ZWDlC9QR7CZZnknAuWmo+qeXCnkVhSndervRnE
	 hJ3S6xmnv/FTGKBDg+AJUuv37zOl4coqCxclgDHWtjEWuPOIwM5eMZDfKoc4x8uaW1iYY
	 jRe0D7ukyR9pZcq/jaFJ73GkK/UwkBQUirjwiXRpcxmyZfIAUDUgFHNID27UQ4E+Z3EYi
	 ML7lamATFYgDjHqkivrqO+FrJpydgH7Jy56KMd9Nk77Jq1R9H0MH6FNOpod7Cxd2fRHb1
	 0EhwS/lEI86re86T7RsmwfgmH+wUcvGGJGGGvoRErCgqaRp31tzpBozH0K32Y1LdEhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634586;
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
	bh=uoCTgZl96MHgObFtxfr8/aWk6sj4bdpwIfjSbPe2fa4=;
	b=uxK5ZAP88aIvQaXMrD/1xft9CKRmrD1s6OkYj8alNLpgAiNpqrsPpdJSJDDn8BJIBMF5
	 YJ/6LvcYFLTg9HH1OI/uxPDyZan5+jYKH1JP+t9DXUI00FE65DtAdjV/7zoOXq5FuSFON
	 c7okONzolrgMD6DxudkZg60dqA2Wr1y/6irXNtgxrWggE96+evJOi/GFn69QNcphIdliO
	 GUo1kL1ac5RpiSVP8JRSorgGJVvkEDL7kIWMN5pXXomL7TTc4pm4kqa4SlIETVzCx1+W3
	 IHetE9lrxPoqH2qttIbCWZgJulNHROtDgnxAPcP3Dy9XwwYSccgYu2VjcKh6uxk3+Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UBJg1vZ4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D03606A31F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 09:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UBJg1vZ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796634585; x=1828170585;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=uoCTgZl96MHgObFtxfr8/aWk6sj4bdpwIfjSbPe2fa4=;
  b=UBJg1vZ4UmdQlZfQYEXLZo02JMP/6tWH5tzMbgJatU7uTM0fvSy9AlkB
   CerzB6TYFN5S2q5K0619dFKsouLXnN1srPe8AVMh82cv3FLDo8XSsp3q8
   0H32zdIiNruRffptnlO6X7eRUGv6YJrm3iB0rNK0D/frqoR292kCT3dmf
   sjog1mACHTVQfVn7Aw9r5Lz/fakct0sn7RMFWY5xAkFCmjja3eYQFOJFY
   7X8d06T9a/7IhfHInxFvz6FXAh32zprJw7FnqpQlro+EMxCjMm6YZ0V6e
   2DO4CW2ZfEvlOI3uiprEXUDbQ8HLiDSrUy/LHbvwTdY1pgncujw/cUH3F
   w==;
X-CSE-ConnectionGUID: oipgt1gARLCR8Y3II/v+uA==
X-CSE-MsgGUID: LOiF4J7GR9mJXl4nk/eWuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5479140"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5479140"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:09:44 -0800
X-CSE-ConnectionGUID: XzXKykuQST6hpNZPrTZzjg==
X-CSE-MsgGUID: Fcz7RFKIRkeyxeA7NWocxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14569630"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:09:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:09:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 01:09:44 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.22) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:09:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fnnuL3SpwnwcaiU7mZSUgtw/MvhvxYwy9/HoU/Ru4yUEOQ4CWXDqfVFa5Z5yzKyPI8I2SMB0a6KsM+sZX3NisTaDtlh1xA3eXBEnezyodQsw5pRzc15kuqSKPtF752KDGe6ce57fd9/zRRUpHweSk+UAYdMnQEhibPtFMeNrSgqtaMkq0SOEsD2E4Am9kEUr+QFbzEE6CgRJk/oUY30Sn9LP1SDVwyWQ5D243seBucX6yuxJ4nn86g97iW2EdNnmxUvHVXxJBoRCEwk37tZFsZz5Zw0fYapvZY735oT5GwTa4sC90DNsgmozqHTgM/9P+IQB2vjGH1QttIFWIro61A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uoCTgZl96MHgObFtxfr8/aWk6sj4bdpwIfjSbPe2fa4=;
 b=ZiA0jYIs0SH3zNQ4WuBeDLy5+47iUNiB6N53G4cN+pdkAcvrqxYl2jrIM6gcsLd8wu0C5RVqHNRUR4DAmSiZUJ3oBL4pTesBALyDheEQDK6/v2243G7pWc+Lpsb2W01FDCv39g4y/NZhDNV9fDYuCB8YnOcfPvg9jB8f4oUwtKbNwAphdL/wPZTINjbsypIwTpyoR0Vuvf1KVBKUnVka4iBzmB7A/0js52MQkVbUmutunahCkX+UNoUdASFgEguDihjgHKxL8w+CPvB8kC31PzrQ6YduarXsOuoHlQ8k8jfo9areynVuz0fyUx3l5/WnVmqaG9o3pFny3VieeM5NLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by CH4PR11MB506095.namprd11.prod.outlook.com
 (2603:10b6:610:51c::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:09:37 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:09:37 +0000
Date: Mon, 7 Dec 2026 01:09:35 -0800
From: Peter Fang <peter.fang@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <axZ3z4acNtWldRAm@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <sashiko-outbox-250433@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250433@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0034.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::9) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|CH4PR11MB506095:EE_
X-MS-Office365-Filtering-Correlation-Id: 6733847e-bc05-409f-d22f-08df5441d127
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 6aYm1Ci9GLYMrP4MILHFP9T82s0nhV1oyx9Kg+bEEHzeSTMTcGYIRFd/UCkqEW6j/2CT8t1MhgvpMa8W+SLJkz41OBoRpbQ5lyIdsl/t1BjOmAdr4P5fzLVRoUk56yfyaWLvom2GAoOyTDTTkrCGEWGWsZP5J1+5p8BBXHF2vw5ddxFohz85BTvOkqX3BmozfWxEnRztDQ0TwCDoMZWOfI/DfIbht4bRW+VloqIpmfQJPVUIY3T8O3H4zosUh28KQ8n2fjn423AoaCQZKts70TlooMxq/5RCSPGcHmkMH6KNWQ3FgAq33SRkzHdKjiMrD5j23X5I5/vnDiGmVg18PKz1To5uNNTniZJ9XdSIXI2yWIGIF0q6ceB6iJmth5Vh/TNWSjJbqR+dYxObpplThcR1nQmHRcyAYyXIfE5eWZQiSTIa+Vu8LoCeVeX1UPEV0/Z6+So3YRDtEh+DuzpmYzwhJYDCVXDZ1UurscI0jRXKCHQAS7CfYgQM62xKj9ManQ/C8fc54ND+xbY9l7Kd4IiRyr4Xlc4417dWoVq9w6+axDyScigM9uHrdLIJQdIYrdIwGbV5Bmp9pw6m3FL4DqAptgi1a0zP34aqZbBj4QujUDS7tSDf70lMzjy4SuWM
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0o4Hvrjkv9CMO9UKRSNM/Q6U2tyAiJ6pkZKaYy7G/jD8CdPeGY6TYBzQF/ON?=
 =?us-ascii?Q?rsw8dJVQD6ur9vqzzBHQLaUgtNVIKEmv5CoocHnnTkN13Apnyq4/+NECjJiw?=
 =?us-ascii?Q?DSjIOs/gKr5RMFS54u/UuaFfJG9Tm6BiGegj/YckEwhm7vRYqHQyLLzjZLDX?=
 =?us-ascii?Q?Y4a94XrIoISGB4tUcpi9HLKqus8hLi4SmNQ2H339MVUYC5FEwRZ72fxJA21K?=
 =?us-ascii?Q?nxHhM6XVcy25dW4zL12zPuAncyCIm4p6JCQYjJfhmpBHDz4kRQpnO2+hKiEh?=
 =?us-ascii?Q?ukl4Kp4JZcYCXu/UCmit8Zq9BImHcYyJQx0CTRVTBl7ZAgMtZ5Eu4DOAvFND?=
 =?us-ascii?Q?9PSLryFYDAXQ3ciU99bUYZM16DP0u8bW8qSS30WTSc8ludQJQky6o0/lVK9V?=
 =?us-ascii?Q?RwVfvi8hVQWAMLNR7wOawItM9an+GxG+tpaEKFhS8jTPpA9Tvoc85iWIrpon?=
 =?us-ascii?Q?iOvdhXuo2m6pbXUgScn29iasc5HdNTXf3n6gvH4wo1zP89bLxt4fyrh41hJS?=
 =?us-ascii?Q?n9ZhoqXeCtofNeR/buLugJlpUkkJAqJyiAGGKD6rkg+SNr5JQB37B1D++XCe?=
 =?us-ascii?Q?vJiM96iDNM9uwbqMfRqghq+Ln//RUZTMp9kUjI8rKRkdEH4vPZTSX2Ornv3Y?=
 =?us-ascii?Q?bs4F+Rgxw+WF5l1OMS20STpPpVXSqxUY2u32rWIO2CIFUD2l1SUku0boPS3k?=
 =?us-ascii?Q?theIVcTvtADiSfTHN/tidSG3VfoMgyXZLhMUuRnPLkaZ7XVh8F0Ghcds/AOm?=
 =?us-ascii?Q?rbmTRWRQMgNG3lPGLWiLj/hocXu6MD5fOaaowCOsqMWfgO/2Qq9eqqaphTcl?=
 =?us-ascii?Q?3LUgTuervJWadT84WNAUgFi3WJHqZV7R1nwzM14q28tZSoBRzgjVp8L3x0lV?=
 =?us-ascii?Q?k4pgX+TCxjxyh6eP++Oe/ht/I1fH9H1Fh6yaYLrXYCrfc4XlazJsUvgajuBm?=
 =?us-ascii?Q?YBbfk1KAOi/oSv06SoQ8I9W4poaqMMnk9W/PUXVsOpOV9nWThEjQS4eYnSz6?=
 =?us-ascii?Q?FkoJBt2FYqefha5NT2PxeLzs0G1bEIxTVBOfU7UkobxmpO5I5WyEK1TE8t7G?=
 =?us-ascii?Q?M2NXbw830GxlHf1bzzWMctxodYfl0c2OiD8MtsPzDzzDIw4jj7crKaKB6ffZ?=
 =?us-ascii?Q?qMrB3vPqbw/4OpTa2MePRfySauhghXDibDykao16hvpBbZxCAbNNT9b0z4BD?=
 =?us-ascii?Q?+u+kG+Lr19H16+8AZtQCEkx86t19lQxC5lG5luHsBvYygQFWvUCxBq0cWSXc?=
 =?us-ascii?Q?XOgceUKvyRRY+3z6FfbzNgS3+7gJ7tLM6zh7UQKsmAavd4pwo5LwSeKDe/Hr?=
 =?us-ascii?Q?BgKj6mEI1PovgHHRVAa7DmjWdHiD7Wy3Pghi4Yv+QabORoBkhD4mn1hwsdfw?=
 =?us-ascii?Q?8EtZy3DZnphH0MNhjNsLeoJufyM3TjVqrbaItW6bliI7sryJhnGImE2gNk9v?=
 =?us-ascii?Q?u4ZeFGyTuCKFtAuv9dcFx3wldJWDE5PLC4YHuSRfKtnhGPp3gXTNqTVllhhk?=
 =?us-ascii?Q?1KVymKqGO3N38KEEcZYzP5+m5bSavjV7UPbZa4S5V/ubny7Ga681E0JjLLl0?=
 =?us-ascii?Q?qtgbymoDfu32SHEPPt8cNC0ClVWUS9cRITKvVR0i9giBpd0s7s5GGjbJtBey?=
 =?us-ascii?Q?LfD1sMSVifoLJKIAkwauCET7THcvApEPF0Imu9NGrU/nGQ3hB2VJZiuSJpRq?=
 =?us-ascii?Q?o0UwYREpbXCpmvHLE4mZMEeKj/a6/oEWr2ZA/lizex7/k7uxNqYOSDkKwPbL?=
 =?us-ascii?Q?VES1bHDrWQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: JY7aOL8dPOOoZGCsctGaWFgDlq23iNh84gi7rNIHJHcSiK3jZzYqX0rE9kz+CQCa+9a1JmjeO/H2/hfUmDXbW+dUZPIIJWfggHbzFiYuTV0s4DOGD1BX3plk0uw0E11DgxatOQJYtQUb2pwYzPhSOtXgli4m2Id8jAonSbVdI+CUGYhMYMyGFh/unPC7/FKWvqM0MyUs+jVmOwY7eeCGeHRUEeJLTOBhis66WkUgL9q1CtOgQ6jBvTX2Zf+SgSqWZQTw/7zvbplNOViQGGUpzYrKm0rKE9gvLVmfP6IKUL5kEkuUWvqd74HJEISOOxncjAwCGv1j4y2L+FGIzKLGGQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6733847e-bc05-409f-d22f-08df5441d127
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:09:36.9443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9kbK6CWk7IWIdej8XitfB1VR8pnB127zUc3CYqjX/dGBgpqk63ltsEYK5u85aI0LRGlfPM8DC7HMPFVnPvKTdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR11MB506095
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 06:36:13PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] x86/virt/tdx: uninit HPA list nodes and tail read in
>   tdx_quote_generate()
> - [Medium] x86/virt/tdx: missing cond_resched() in tdx_quote_get() retry
>   loop
> --
> 
> > +	do {
> > +		r = seamcall_ret(TDH_QUOTE_GET, &args);
> > +	} while (r == TDX_INTERRUPTED_RESUMABLE);
> 
> [Severity: Medium]
> Should this retry loop call cond_resched()?
> 
> seamcall_ret() only calls preempt_enable(), which does not reschedule on
> CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels.  In sleepable
> runtime context, spinning across TDX_INTERRUPTED_RESUMABLE retries can starve
> other tasks and delay RCU quiescent states, unlike init_tdmr().

This has been raised before [1]. I think the current pattern is to not
add cond_resched() anymore because x86 only supports PREEMPT (full) and
PREEMPT_LAZY.

[1] https://lore.kernel.org/all/4f4506d1e0a48e3300dc1a10e1abb75d33604140.camel@intel.com/

> 
> [ ... ]
> 
> > +
> > +	/* Populate the linked list. Allocate new nodes as needed. */
> > +	for (int i = 0, pages = 0; pages < num_quote_pages;
> > +	     i = (i + 1) % HPAS_PER_NODE) {
> > +		if (i == HPAS_PER_NODE - 1) {
> > +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> > +
> > +			if (!new_node) {
> > +				ret = -ENOMEM;
> > +				goto out_free_nodes;
> > +			}
> > +
> > +			/* Write the 'next' pointer. */
> > +			node_entry[i] = __pa(new_node);
> > +			node_entry = new_node;
> > +			num_nodes++;
> > +			continue;
> > +		}
> > +
> > +		node_entry[i] = page_to_phys(quote_pages[pages]);
> > +		pages++;
> > +	}
> > +
> > +	r = tdx_quote_get(td, session_id, report_page, report_size, node_head,
> > +			  quote_buf_size, quote_size);
> > +
> > +	*seamcall_err = r;
> > +
> > +	if (r != TDX_SUCCESS)
> > +		ret = -EIO;
> > +
> > +out_free_nodes:
> > +	for (int i = 0; i < num_nodes; i++) {
> > +		node_entry = node_head;
> > +		node_head = __va(node_head[HPAS_PER_NODE - 1]);
> > +		kfree(node_entry);
> > +	}
> 
> [Severity: Medium]
> Can node_head and new_node pass uninitialized slab memory to TDH_QUOTE_GET
> and read an uninitialized next pointer in out_free_nodes?
> 
> Both allocations use kmalloc() instead of kzalloc(), and the loop only sets
> entries for pages < num_quote_pages and the next pointer when chaining a new
> node.  Unused trailing HPA slots and the final node's next pointer remain
> uninitialized, which can cause TDH_QUOTE_GET to fail or walk bad addresses.

The TDX module knows the quote buf size (R11) so it does not walk the
uninitialized bytes in the buffer. If it does it is considered a module
bug.

> 
> The final iteration of out_free_nodes also unconditionally reads
> node_head[HPAS_PER_NODE - 1] on every call, including -ENOMEM, triggering an
> uninitialized heap read.  Allocating nodes with kzalloc() and skipping the
> next-pointer read on the last node avoids both issues.

'num_nodes' should be able to guard this loop correctly. Every node page
counted by 'num_nodes' must have been allocated successfully (so kfree()
must succeed), and the last __va() result is never used.

> 
