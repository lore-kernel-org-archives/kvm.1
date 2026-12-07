Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642408;
	b=qaXZoYlWOQQ2+IGeXgnpbENQJu72F5tuAtfKq8+PeOpQqu5PrBurQ4OEGvF29vsYIx9j
	 MiNQMYYk8UfWKATffnXvvn8Bp3A7/gVgxznXoSKNmbobJuh2hG4Gu6HNQFQ8d+9F616PS
	 /rhKsT/eAyau/jEYcUvhxfh+CmydQXOdgYa3UiNVuxhGXAMFnUAfiIyA272XjzR6t80xz
	 D5QCOG+GWbUzl6yhNagun3v0iHAuQV+KYx5Xllms58YvMZe5WR10/vG5XyEIDByuWncdE
	 J9l0xpSfeUhV55qPgdnsFSMau5XvKkwjcgGbtPvR7nfjyRrZjZvSSzjC2BXMDXJe9Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642408;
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
	bh=Ul6ZIaATC5JRvvVYC6yHdImJFUf2bmmd8RjDIv0fCZc=;
	b=UnsjzGIul1a1IHcaA9vL2zpMr1WLdlMT8lpDZZZLxJHDjqshwq3nZL8ZeT3TJDqxrKcv
	 JnUvKo/OsxzRSteAV4rVJvivr5L3RpStbXyArDKmiCdUTrRgCEJy7QWLnAszcnTMsVnwh
	 TrfJ0Kqn1mgMKKUvyexzgxr7l0L3GIzFHAsyzvamMuhWfr4BJkeRY92OmFxnQdo5afyMz
	 Viaew00AFYffEvnZ6TfMd41lzNtD6Vz7otuWwgFGHcfy7xMpx0Xslmi9kjFMScXdXPDSP
	 RTr0IwYvFKWpH67o5dOpZFh9tPQ1O6GSt5rryF+vQ0rs0ZC+Ath3atE7Uai+zO2tblw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MdXhW9V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C79606A332
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 11:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C79606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MdXhW9V7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796642409; x=1828178409;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Ul6ZIaATC5JRvvVYC6yHdImJFUf2bmmd8RjDIv0fCZc=;
  b=MdXhW9V7nyy/LQKLCuwFh0CbegSKB7vWjMlMWUe6CBLou7WFZ47Px442
   eA26oCWuNrLDjAMQ6Y4FkWLHLvl6vRUpJTObHyYi3NCB9S9kHiygNufc1
   5VD3hJ41itLATuH9e1tLA6SukEvnGlEyYfsE8lgG9Y1W2xIKtaUH4rsyL
   +AKgmLAScWo6d+QpCoivFRComLwF/xkEUxlB7bCSrE1+fmRy9IxHn6cxv
   tepF/s+8hNtIQm0DBinEcyEw1GjhKfck25btDPYNka7hVf5nWWCfkH+O4
   cSC9tzC1QaFZGDg6eg/2Nz5X+V/u7vV8MrS+90xpbMj+dsOg+3oA0ZJjH
   g==;
X-CSE-ConnectionGUID: LEioMCHlRiOqIISXkgKHmQ==
X-CSE-MsgGUID: IUU/IT0CRbm2lhbmbuM5hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5559982"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5559982"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:20:08 -0800
X-CSE-ConnectionGUID: JBTIB+qJQCu9wFwtzZS8jg==
X-CSE-MsgGUID: RayQ0PegTliP5yINHztE3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14938335"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:20:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:20:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 03:20:07 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.58) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:20:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wUtSNlvc1Hh9v6/rrFtwoICX9zoOiG1b1OmpsAorEZ5EvI1eSAjXHtppDI3+5G+g/v+V2MaVCW6vuMRWchfq2JErLcDa0xHBjAXIF1MCz3BtprUEqX+rxxswgXgRlN4AENu05DYh9lUMZ/xUd5Hov0SwrHZkuOOA8P+2SpPiTMOIbHyz8gkveLykskCtgXdj+73S5dDlX+xvVr+jcRsNATmWoEVsEy6wwrdH0muc0vtclq5GcqokCEEiJD9cgUWWO6Tn9NmM15U4zJLDGEqqj9b6noZ3K3bgInZEydSFL+0ZTi8asRIwal16lvSzCoCGKtxaRYJ3wnG0piOwaRXbDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ul6ZIaATC5JRvvVYC6yHdImJFUf2bmmd8RjDIv0fCZc=;
 b=Z7PRsNcd93QA0eG+OA9wHq4ayPXjKGekH5zG+dwSYcLsT95jkY2oT7xoJgZaIh17C/jNKzYBoVfH8a7Rsy+v0Cp/PlpNzK4Lc1Tv3dRFUpux47TmGwPG7E4nVYd/OOULLfSqiYqxuPZ8XoHjDbYJi9gONUf5cUtvfGrU0nhr+vMkL/nJmzoIW0C3AOhv5VoEjoqvft5b+0GpY72BNFiAt58jr6uQ0wa2BMs/rGWyI2h/JZPzGFG7RJryozlAw3O+tkEfc64faGrNgqpdYWtJjH55zKo+nl61/WL5zTXtKXve5SazNWJKp+uMfMg7MCOAjpBQtQsj1i89zbGYPpViCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by IA1PR11MB6267.namprd11.prod.outlook.com
 (2603:10b6:208:3e5::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:20:03 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:20:03 +0000
Date: Mon, 7 Dec 2026 03:20:02 -0800
From: Peter Fang <peter.fang@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
Subject: Re: [PATCH v3 6/8] KVM: TDX: Document KVM_TDX_GET_QUOTE
Message-ID: <axaWYtACzElbMbV8@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-7-peter.fang@intel.com>
 <sashiko-outbox-250434@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250434@kernel.org>
X-ClientProxiedBy: SJ0PR07CA0011.namprd07.prod.outlook.com
 (2603:10b6:a03:414::15) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|IA1PR11MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 55af65e9-cf5d-4fe6-c358-08df54540a49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|6133799003|3023799007|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: j8C4EaXMNtdq1KYH8uQFB2qP1V+RtBGnWQO6hKwwi72bf4Ya8kY49eSuQWPyEVMFEHGqwH2SF6pnHRm3bDgv8j50u9lBsOef6bDE5jG5pmqSj9LkaPlbn/qMPln5gT1JsiNIXqS5f9g5Z7DUR39B0WUEalOg6gWqUVDRxzd4BtS8tIbqTzGrQ9pTcmNuSaUwaFFbwZFTWp51WPYUYiicT7t7eqz+hETK+W84Rl7f06slpy36vkvZfNREvAnxHo2o94AbHv+3jgci01PBQDrh2K2PMUE9ngAynR+edW8bCi1jQ16kGR9oUyhQHIRpb3jZo3p6MGl0sag8aJydDRuW6BgEaAba0WT7GDshvkp7YZ0SImyYxpBcWSz3bAXvKu71sRBfTToC3joUOjdBIXhNZ7L7gy5WK28aHjLCPUaXyGHFE4uxcvK03IQY4BpxXiU+Y1x8YOqFeKP+y4kbERLMPQNqrjIdo8Xh1h8Q/zVO1GChZlh00DdhWvHb9h0OS08ON4nnKAftsL8sWFWDMgTkXkQv94PeePA/MZomXZ8co9WSIAuoTQITzvQuCFxj5ZdHuwLQAFWqVDv+K/hX/+eTZRVbv0HkaED5q0dximJ1aDB1ZjmmBoghTFtHp6ewF4WK/7kKn/cSeCHwZk2wmwP+GQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ofQY8PFSYMx58355G+sFVWCaC/7YtAt/q1rOPQ3NIUr1f3hhpkWew/it1n9P?=
 =?us-ascii?Q?E6yJSBF2nYLpT66/Dlovdu7Yge8PhS8+JuL3DH7RiDke3SLP4i/Y4qOZA0Vd?=
 =?us-ascii?Q?EOfrFELPeyrDzgDVDEEWInnBgYFsUVwtvUQ01foZ99oD02BsjmsMmBtJ/N5j?=
 =?us-ascii?Q?TYqamgyC6oKzDvKvR1fvSqllbBXGY6L4U89ftv8MqZ6b4SA/cmi0rZyCMyKN?=
 =?us-ascii?Q?h+akQn/0tDJzt48TwSgVR6Sesh+A6ga1ql6ctVoGQbCIEjQenAqsQ9s5Rhqi?=
 =?us-ascii?Q?mnlz/7ElZ9SD3hkA0CPr5nS4jS9GYySPrTTzqqKS7JDTxLsQ67wNmEj5lBYt?=
 =?us-ascii?Q?hCuZBaaUmGiMa4RX2Ex0ynyeArKScETZTV5wJxtWirpG35qWDXNb14NhYAh+?=
 =?us-ascii?Q?W0hPosSk1d3C7fXn80c/VVcHqDXITEE2M0nJqOrXNsVm18LuBQdvqweGVD89?=
 =?us-ascii?Q?fCt9hWLwC49IZHabfSlaJQXH8c+33LJJggoMVJS/mzoWsL0EOgdrh/C784Xg?=
 =?us-ascii?Q?OAJ1pk7JcA6uKFf6/LtUYd3VrC8FpPS9Hh59pnDLQPV3hEwb521lH43L/xrS?=
 =?us-ascii?Q?YGSrCqeXXwHOT6XW4oHriOELVGrooNB5rcTlxSXLfN1WNwZzUgSuNRptU/d4?=
 =?us-ascii?Q?Nd8R8ySGn12UHccBXzmkS66fJhHs0/oI0T04gh4w+1wp38QHIHruSkLrcPTN?=
 =?us-ascii?Q?Wh4oJ/VmnKM7UgG0XEjIMJ3keXDxVIbKl7ZAw5Q3rBTyeP3fS2WTQEy+mfQY?=
 =?us-ascii?Q?vqk94JF1Cu0o16Nl8PtcyYtkrGzB43fFy/o0d+iK38RlNjsZM3TvIU/1LcUx?=
 =?us-ascii?Q?/uc7LDc1k5keeqEkuKfiTdWXLPZkpiWe644m2Tj8ycv8sqjGIpjkb0/F02CN?=
 =?us-ascii?Q?DUZpt38RBxwzPCThqVvORakBvTDkLdR28i2nLgdkLmKLp9zIpkxPxBN3LDin?=
 =?us-ascii?Q?MrI1PPN5SjTecTx05IHDeLBC2CaI+u+nbGIn5yLVmTrFZW2/m/Ynm9ay6yT5?=
 =?us-ascii?Q?BtqdqwXKvgZ6VrLTxKKAM7aTdAs0MKpI20dY7akLxJsThknLN0y5xFNXCigt?=
 =?us-ascii?Q?u1z48csRBcaE6BDnsZZyd50Dag3/RZCSXcA1KbkaoBB5n6WF6dirCzjqQTZC?=
 =?us-ascii?Q?ROMmbvu5+klUm9dxEOla6QJyMRLM2Jhq++/K0DjEJUKN3P/fIUJrbh29I6wN?=
 =?us-ascii?Q?t9/kz7mZR8Wgr0I3wDdwK90rwTqX8nGZF+bzjyXRSr8fjnSRhEB6FRl7hPmD?=
 =?us-ascii?Q?Q8L1EBlMi5iYw4nXEXbyGTxK0E+Vr8JJt2zfD1tHIGlNRrsyXqir8o6lmwXQ?=
 =?us-ascii?Q?T+dJ4Sd5aJ8VRL3+kl1le5Ev8FZJSh97D7FIuSJj4EnUD+Lken6Hxsvnu800?=
 =?us-ascii?Q?ioLq4qUUrsG/tCSwfjZLjE6f9JW9KofrQaCODbcO3ATOTRoWECXbDACjqIvr?=
 =?us-ascii?Q?6IVlqSOWaWMFyXAHeekHq+takmEqUSLSNaPPKtAmXzRzmntxLJgrmxUJe9h4?=
 =?us-ascii?Q?UYolYLTdpl0K86NDMN7VfI0Mt05Xj++AjNmmje7iRIObaXAg5dB07EBteyXS?=
 =?us-ascii?Q?CBv2WH5DkKHjfL+n/rrF5b1yRiFn9JLbz4DJJ1nwR2mY7k2skPVhTXxTduDx?=
 =?us-ascii?Q?RMj7iuo91uAN5FICrt9hHQCC7i6J/84VUQqwojCyqQdU1gfT3XE64TflZiDM?=
 =?us-ascii?Q?fg+Pkl79BLlJgMyvAdCxunQXYu9TBm2fK6nrifvyFNm0tpC5KSQwv+lTl93y?=
 =?us-ascii?Q?//Yfc3TNjQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: nBiOjR73OB+F9jwnpSbtt6iPHulry/mSnAezxYrl1mdLV7fMFcTx2mVazKBfTa2LXJPNv71WE0M8JQ9oEY58utZchc6siVb2mqs39iOqYEAeiNIyK3C7ltRFfZ4nwSHv/meb6gnMZJWtdADY4xjdK1hRRBFiDOtaCTPno/6tuOKtlHL88D7G6XbF0+O+TXToikdAFCu02WGaVmus6LUmGfIBApc8a8EdtR6pVT3R2UHasENtL9TbCW/Q1AbIcPdZhi2H9Bp2ZmMRNCJU/roOuLcFV9gsh4DAPZqRNXceRVssfNheGUoU3W5vQC53VbXWpfLZ0tMzinUTlPDGrarXog==
X-MS-Exchange-CrossTenant-Network-Message-Id: 55af65e9-cf5d-4fe6-c358-08df54540a49
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:20:03.7286
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xInJIFOVL+c4bZPPQyfh49it5rwXgA2t9YbTR1aItlR/XcS4ZzXcFN8NxplCNqRe48hxuBz5C290yNT60tNoxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6267
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 06:36:39PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] KVM: TDX: KVM_TDX_GET_QUOTE misdocuments hw_error as must be 0
>   (out)
> - [Low] KVM: TDX: KVM_TDX_GET_QUOTE quote_buf_size minimum not enforced
>   in code
> --
> 
> >  
> > +KVM_TDX_GET_QUOTE
> > +-----------------
> > +:Type: vm ioctl
> > +:Returns: 0 on success, <0 on error
> > +
> > +Generate a DICE-based Quote from a TD Report.  @report_uaddr points to the
> > +TD Report, and @report_size is its size.  @quote_buf_uaddr points to the
> > +buffer for the Quote, and @quote_buf_size is its size.  On success, KVM
> > +writes the Quote to the buffer, and the size of the Quote to @quote_size.
> > +This needs to be called after KVM_TDX_FINALIZE_VM succeeds.
> > +
> > +@report_uaddr and @quote_buf_uaddr must be page-aligned, and @report_size
> > +must not exceed the size of a page.  @quote_buf_size must be at least the
> > +quote_max_size reported by KVM_TDX_CAPABILITIES.
> 
> [Severity: Low]
> Does tdx_td_get_quote() actually enforce that quote_buf_size is at least
> quote_max_size?
> 
> tdx_td_get_quote() clamps quote_buf_size to max_quote_size with umin()
> and only returns -EINVAL when it is zero.  A smaller non-zero buffer is
> passed to tdx_quote_generate() and may succeed or fail with -EIO, while
> larger values are silently capped.
> 
> Either tdx_td_get_quote() should reject quote_buf_size < max_quote_size,
> or the documentation should state that quote_buf_size must be non-zero,
> should be at least quote_max_size to guarantee the Quote fits, and is
> capped at quote_max_size.

This is enforced by the TDX module. It returns an error if
@quote_buf_size is less than its maximum quote size. KVM makes sure it's
non-zero so that kmalloc_objs() doesn't return ZERO_SIZE_PTR.

> 
> Also, tdx_td_get_quote() rejects non-zero reserved[27] in struct
> kvm_tdx_get_quote with -EINVAL, which is not mentioned here.

Rejecting non-zero reserved fields with -EINVAL is common KVM practice.
And looks like this is not usually explicitly called out.

> 
> [ ... ]
> 
> > +- id: KVM_TDX_GET_QUOTE
> > +- flags: must be 0
> > +- data: pointer to struct kvm_tdx_get_quote (in/out)
> > +- hw_error: must be 0 (out)
> 
> [Severity: Low]
> Should hw_error be documented as an in/out field that must be 0 on input
> and returns the TDX SEAMCALL status code on output?
> 
> tdx_get_cmd() returns -EINVAL if cmd->hw_error is non-zero on input.
> tdx_td_get_quote() -> tdx_quote_generate() then writes the TDH.QUOTE.GET
> SEAMCALL status code to cmd->hw_error (returning -EIO on failure), and
> tdx_vm_ioctl() copies it back to userspace.
> 
> Documenting it as "must be 0 (out)" could mislead userspace into not
> zeroing hw_error on input or ignoring the returned SEAMCALL status on
> -EIO.

Hmm... "hw_error: must be 0 (out)" is how this field is documented in
other parts of this doc. Maybe this could be a future cleanup item.

> 
