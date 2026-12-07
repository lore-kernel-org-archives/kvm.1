Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796641343;
	b=CHHfELpHiXT2TTHe1dffArA8gj0jxlKMMeBBE6aNVQlW8TGoyw6bTLF9AN93R+ra95H0
	 3eyFEYYdGntNMs57qoDI2IBPvAjIkdVY/+pw6JuBkWbSGi0aFsio4US+AuBWRo7kTFlyW
	 GJG6FFfb12DRel4aN/aFeTh0TipyXFaeuygzUpyYSXJ9zU5CEIp/WVKYeULNrKCJtefhP
	 eqqidA6L6PB4KKWkLRYxE8wpGPRCCGJondq2tew6ksaJRZQdgfa5fGJgIUub7nmbFNlgi
	 vUXfC4DEatApnuqvLZq+0/VXkZWaqOVvmlHhCudPRLfBYYiyZsOAuVOd3b2hGi3Rsrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641343;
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
	bh=i7O+srBJrfR1nv7wZRms1Wz5nZ14tiaxo08REMXk1H0=;
	b=u7Z5yRYiI67g1jlbED9WVOEngKHzljfz0GeBHrXqypUfwd2NTPZ4rQb8c0JdeY28cGVA
	 dkYhPbtLOvBRKoa/XEFVOQFpuVqHcwdsJXY5v08OGIKCodMh2EGYr6V13IC6oJH71q0za
	 XmxWYbx8QsQSLWw+rUkJCdx3+uScp7EtQxBLVzuxcb5z3Y7TABm2+4gUU2fg3LHgGwO84
	 qXIU94d12t9pyqXzhrDAwytz3htHORhr8AJ2N5+2EXaSd7kOYGaPVy+6wss3gOxFAzn7/
	 llQjE5nEHKVNoGd9NGLxrbfo9XEsGPTrft1z3tDJ5icWuNmcA5D1T3AbV11arLmBfRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BMMuIBTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D76D606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 11:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D76D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BMMuIBTQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796641343; x=1828177343;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=i7O+srBJrfR1nv7wZRms1Wz5nZ14tiaxo08REMXk1H0=;
  b=BMMuIBTQMPAGbifpQaDC65oXiAjxFWaRhaZlBxmqyOcYwFiGbinzbEJG
   60s3btr2s+MmYbZPm44yCLtiPufSpMtZa/cHJQ1a5EaT6xVXIuLC/G6SV
   1w2Lu6yNRLokaaQsTmsvTQqp127k/1ehlixZKg078FmjzA9F8eXXhb6Mm
   2pZraNdaZ1S9o4YYy5u6kmSPz0IgOA8E7Tq38nxyK3sp6N2YFS3X14eIX
   qz6VLFw0/PgWyBRkzk+mbxK21t90H08SC3jNPSZnEr3iY/nevRZ1VREKG
   YWv6c8i2iupVBUqWctEDs7aTUDOEYHeQKZM3vvDu8W4phXMBHc8SSGMU0
   w==;
X-CSE-ConnectionGUID: vA9ACCBUQRmbPZf2Ml5D+g==
X-CSE-MsgGUID: S7sAcABSTUipN+QqIZ9lpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5566843"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5566843"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:02:03 -0800
X-CSE-ConnectionGUID: KzOoUd1RTWeu+N4gBXtWtA==
X-CSE-MsgGUID: CnPebjqZRGmPF8F7ZLY/bQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14590522"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:02:03 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:02:02 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 03:02:02 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.56)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:02:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JdL6hjUkgCSsmBLc7Phavj9TEVl3gxQOvyzwIUJtO0DCqoidJosypIHcM0jRIcnMtAYHm59NexBVUqE2YlIyk6llk3QIkUYe3UxxJSqGryQyBQZMHg0jiNU/ox0s/vxpPKg3z7aWOeJZ74PUOkrIXxUy3jrIMHIUz1WSJQ0+E7CrTd0ZKL1jg4dPN6ZFix1kjsApJt9IVk7XlaW+8eI4MPMHQZBjVBc5E0svSMox5uBtNCRQXnHYi8aPB85ZBPLiFnGPjLVXDO7pTCCUJVb13XruftpjMR2oOyfuNAN8TPenGhrNQdIc5WjBl60UU/hNLBYe2k5f0soi3hwKIS7MLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i7O+srBJrfR1nv7wZRms1Wz5nZ14tiaxo08REMXk1H0=;
 b=DSnLV2Bbwa6sxVN8YrPkUyIZ+hNE7Q4S1Cbrl0T8BMxglKaZnhM1ThEM1fUKQeR/9m0io6Ryvt/y7Cm4jZp87NuBbv2k8HG0ft1NIVjRfjAZ5PWljFbSaiv3OHFPEkoq/FPMQKZCgoMQH1FHEbgzEFS1SrI6sXVhx/Vy7ymGWqZjV3oF6hExMWBUlw5N3+gbi4oYstI39lBOnugMnhHPgusmzsvoXsAJXshavL7mk6wus3tP33gRbjUj1QfmIqoUQk0VmF14R0XxpVSnr2BN0o4kSryzY7l97BmquOBrhNHSjRiye0ruBwFMfrWR6cwlgs+a9eelyrp+pzv9b4ZYMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by DM3PPF1A34EE115.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f0e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:01:58 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:01:58 +0000
Date: Mon, 7 Dec 2026 03:01:56 -0800
From: Peter Fang <peter.fang@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <axaSJDerunK2gB40@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <sashiko-outbox-250459@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250459@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0341.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::16) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|DM3PPF1A34EE115:EE_
X-MS-Office365-Filtering-Correlation-Id: 5374afff-9f64-4517-2438-08df54518384
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: cJIex0L05vG5Sb3O/Zf8i/2hrZYyw7LeIlwI0jgAfi7w6Ix4w2NrCw4QB4k2rqY+f/vrPmN/FJWlXl6Fcbv+slKhRYmvC7unGlZka9IjFhZwQTlhinoG4e9C7N10DyxbBEtroYW40xJe6pzZ9A8ea4b8FX9MuKjg4DiV4AvrTEZTG05ahgTU5qsSEygVZkMhIYGWjE99j4X1XrItcKufV2Md7izG5jeF5UtWAFYuJiKIBkE/1wmHlEq3yXzRmXCQ2zxa/E6002SN++vi9wC2aJkNC4yM5FvliEHisb1W1kg+QFRQYI5b/LpsjkByA77VM57WARWcYYjj2yJxfMOvTNQcnmC0COHiRIDx0EwUhIsW/BpRAfqyvTRq84/tUOdexhY/GjTxpICA6et9HXRiGW7u3LLevDrhnlR3p8ZedUYSH/fI+yxPeoseFDIWTt95aXqRhqwYu5hKIXMXQanwgWUZ3YfEOkPDroSQqq65kBp1n7Y7LJFhab1vx8Nxwb+tgJA2haLiJ0u2JxKYJ+6Uq7OMSvW9hbq08OyVqdPVZpCufBI4zM2I4HI+suDMMHSVm7FRcClrrl/ZvI8QXZc39ssWQCVQXQSFtSzhYmglbfnM3no7RR519ViLQWtqa3Em
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uY0BPBX+BBapsiBoFtBaL6A/zvfLivbTwYWAw09nmKTamNQLzv5LlBSZ6eYN?=
 =?us-ascii?Q?VcrusuyDiaDO6vBbNxqig6Lco3GCvTfH6RzsAn//J97mh9+GMHU9/aWvFX/c?=
 =?us-ascii?Q?CZKu4XWPQlUkpemtPrsmtRYPa7VRC4pD053ivD9oGXyV2FaHEKOJOG+ENz12?=
 =?us-ascii?Q?PEzDhCOcRjJLJcosMGibmL/hGKhzF97oj8qENSDL1I4a2UGd1v6vksB0tMKq?=
 =?us-ascii?Q?0I4uk/DNtivAEwNgwtsdoqFPQ2ZF1MPDrUNWTD2xDC7GT4ZqmqWlDNc/BbfN?=
 =?us-ascii?Q?0pUwrFLtsyOrOncQE8ypv9MpI4Sn9VZEUV+AUqZXGELDnl4yiRi9STiEe3jc?=
 =?us-ascii?Q?9bJxp9/CGbp3KSMcbI1pTms29IxZwoLeN9v+jeqYSiX5c4TnQruf21vHVPlT?=
 =?us-ascii?Q?IIzr5S54cSCiY740Vz3M1FTKsQoRPkXEthSo2DVVl7AIteTQxBE37kXoCVQl?=
 =?us-ascii?Q?BHBohlYEDAxQLSfeT9JWpH1BlpFEsu36kyN8GK8Yb98LCDdS+18+VDdXEhCo?=
 =?us-ascii?Q?5oBHSceZWF3v7kHaYBG+7MtPj7dLoi+xKxs3CwNqX9PU4cI+Kp7zo+5h3C5H?=
 =?us-ascii?Q?Q+TbeW/+YCFCaIPJgHW8pteHR7LZGpU6N0bkRQ+lhSCXNr16FVx4HWgE7OgV?=
 =?us-ascii?Q?+3r2ifVfWRKZd8nLrAUgkK4Gv3LTQRrEPWWis1CifjhjUu6QrqhpJDX3hXQA?=
 =?us-ascii?Q?G9MO456bkmK10j5u7knWFrd0WdS0Qpl02CL8EEShQNDiST1bFCUzCsrpla/F?=
 =?us-ascii?Q?muvJa+/QsLK5ksFDhv/nhuslkPkD5wrXYKWoxFjOrg0d4LsgGv8ZuereYAwY?=
 =?us-ascii?Q?mTrE4Iy/Pno7CVbQ6OnLs2vSZsskZmkdE6Byj+7K+rsFV2fFWdhlDaMCjvAv?=
 =?us-ascii?Q?s8tGGB4WANRK/n8od4d6WU+v25ea0n9vcURti5CSaAvsvPleZm3fBgFN+UIF?=
 =?us-ascii?Q?EEqCmPgHAZIrpKmu5RvTd87Twc43S5dMqHxlmi7Nf5kQLINAj+lH1gPskJ5N?=
 =?us-ascii?Q?J9wEBWrlJ3Erx8M2btebqxiAaqHixR+Kz+5R92hUR5jJAFq7mO0KweXRuDMH?=
 =?us-ascii?Q?kM0TbvxmJETz3Gam99aEc2F4GngreibhAvxYBtudzVLhkFbbf2rpbwplbYXH?=
 =?us-ascii?Q?RklHevKzchyUNGKUhEnnNUCfeGeftVwUFLcPVuDUIXdoDMaYJ0mG9EKpiAAq?=
 =?us-ascii?Q?3ccxFsIcDMmvmsWfokxd5yrZxRk7BOeIi3U6jt+vUCtiSHRQd9tcN/+4I4s/?=
 =?us-ascii?Q?c9vdshqb/AZQpmOgQ+2z5w8dVMaW0dhIXHzFrYVFg9iSLIUbY2cFxyybbgoF?=
 =?us-ascii?Q?bIX4vqEzi3YwMGY3YG9314HpMBetENVEoLK2tCh957PO1lwwQTlw2Flpp0GW?=
 =?us-ascii?Q?5hj5qQ9P2tj4P/+WK6bPCBCquzk1lacVY6VI0hbXmismt6iSLLBD60SbIH/D?=
 =?us-ascii?Q?fACmYQ3WIPyGPQzmBDz0niX/4y4JHktRm/UMYMf1U1FpSA8cxtQiN8SJAGrH?=
 =?us-ascii?Q?0co/nEzRcDEJdPrDnoOMOEzLvDAUIJL7lUTLXPVARnnRCo4lPqI8XNUAAMoc?=
 =?us-ascii?Q?vK0YngZ6qgvjeemvZ9f/qauFiVV96msurfG8+NNqesHfHOzGS0Sw2LiaPXXN?=
 =?us-ascii?Q?tqM0xChqLTRLXnz3AOXcn04sINVvz37XW4c8lrzHLpqUkX94w4y2QCqOeieM?=
 =?us-ascii?Q?GwhImzS1Dw1Ic+cKLwGrzuvbsL7+8TFjoQFKxKh4OjrW1s4qbYsMCd7wXyIn?=
 =?us-ascii?Q?HhhC+nWmww=3D=3D?=
X-Exchange-RoutingPolicyChecked: H44C8YrPVpbmV8eJJDE49x4vZ8CJVSJuBwiVTTPSUT9pK4KORDNSW0FKd0nrdfLDceV+C7/IjvNRcZBC2HwiICN/lR9NPS/n35sK505q7GCgdYYD/kXBJ5mt7L5sSJ3dxIVXmuPXKf/4J+8cDTIzkWAQPQomRd5cPravzohMuqitWG9GxQj3fCFWl2c5m6CAkpjsR3hMAfqkmZlPdhuFCvfZI0Tx3tI8WBRNHxrkLNUR7U+Flz1iJicxehVk2G7HiEquX/Sqof3MwBZcs/FGvBTs2SEsSIdcDqWS1cgwovXl1HeJYif34A+5oNqva5DmGTRQelzlgywqquXH3tvcyg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5374afff-9f64-4517-2438-08df54518384
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:01:58.6253
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BdMgQOOAz9LSbxPeoaYNCWbkFK3j1ROKgoMe/F9+bkliy2FcAFktCRvY17zx+irpUAyVdmyEFgf4jqDm4c/VdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF1A34EE115
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 06:51:40PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] KVM: TDX: unzeroed report page and zero report_size in
>   tdx_td_get_quote()
> - [Medium] KVM: TDX: contiguous kmalloc_objs() for quote_pages in
>   tdx_td_get_quote()
> - [Medium] KVM: TDX: pin_user_pages_fast() errors overwritten in
>   tdx_td_get_quote()
> - [Medium] KVM: TDX: clean quote pages dirtied on ida_alloc_range()
>   failure
> - [Medium] x86/virt/tdx: uninitialized HPA list memory read in
>   tdx_quote_generate()
> - [Low] KVM: TDX: unmarked race on kvm_tdx->state in tdx_td_get_quote()
> --
> 
> > +	if (kvm_tdx->state != TD_STATE_RUNNABLE)
> > +		return -EINVAL;
> 
> [Severity: Low]
> Can this unmarked read of kvm_tdx->state trigger KCSAN data-race reports?
> 
> Because KVM_TDX_GET_QUOTE bypasses tdx_vm_state_guard, a concurrent thread
> running KVM_TDX_INIT_VM (tdx_td_init()) or KVM_TDX_FINALIZE_VM
> (tdx_td_finalize()) on the same VM fd can write kvm_tdx->state at the same
> time.  The VFS file-reference ordering only synchronizes sequential ioctls,
> not concurrent ones.
> 
> Pairing READ_ONCE(kvm_tdx->state) here with WRITE_ONCE() on the state
> transitions avoids the data race.

I did consider this but was unsure whether it was worth it. As the log
stated these state changes only change the lowest byte. So a racing raw
read here shouldn't get a crazy value. There is already an existing raw
read in tdx_track() that can race with KVM_TDX_FINALIZE_VM when a
guest_memfd zap happens.

> 
> > +
> > +	if (copy_from_user(report, u64_to_user_ptr(gq.report_uaddr),
> > +			   gq.report_size)) {
> > +		ret = -EFAULT;
> > +		goto out_free_report;
> > +	}
> 
> [Severity: Medium]
> Does this pass uninitialized kernel slab memory in the tail of report to
> the TDX module?
> 
> For a standard 1024-byte TDREPORT, copy_from_user() leaves the remaining
> 3072 bytes of the kmalloc() page uninitialized when virt_to_page(report) is
> handed to tdx_quote_generate().

Just like the quote buffer, the TDREPORT size is part of the input (R9).
So the TDX module doesn't read past the given size.

> 
> Also, gq.report_size == 0 is not rejected here (unlike !gq.quote_buf_size
> below), so report_uaddr == 0 with report_size == 0 bypasses
> copy_from_user() and proceeds to pin pages, take a quoting session, run
> TDH.QUOTE.GET on an uninitialized page, and dirty the quote buffer.

As previously suggested [1], this case can be rejected by the TDX
module.

[1] https://lore.kernel.org/all/a8441214-1560-498d-ba01-0807502d0e28@suse.com/

> 
> Rejecting !gq.report_size with -EINVAL and allocating report with
> kzalloc(PAGE_SIZE, GFP_KERNEL) addresses both issues.
> 
> > +	num_quote_pages = PFN_UP(gq.quote_buf_size);
> > +
> > +	quote_pages = kmalloc_objs(*quote_pages, num_quote_pages);
> > +	if (!quote_pages) {
> > +		ret = -ENOMEM;
> > +		goto out_free_report;
> > +	}
> 
> [Severity: Medium]
> Should quote_pages use kvmalloc_objs() and kvfree() instead of
> kmalloc_objs()?
> 
> DICE quotes can reach several megabytes (for example, a 16-32 MB quote
> needs a 32-64 KB order-3 or order-4 physically contiguous array), which can
> cause direct reclaim stalls or spurious -ENOMEM failures on fragmented TDX
> hosts.  quote_pages is only iterated in software, so physical contiguity is
> unnecessary (compare sev_pin_memory() in arch/x86/kvm/svm/sev.c).

In practice the DICE quote size is not expected to exceed 4MB, so this
would mean a maximum of 1024 * sizeof(struct page *) = 8KB which should
be ok for kmalloc_objs().

> 
> > +
> > +	ret = pin_user_pages_fast(gq.quote_buf_uaddr, num_quote_pages,
> > +				  FOLL_WRITE, quote_pages);
> > +	if (ret != num_quote_pages) {
> > +		if (ret > 0)
> > +			unpin_user_pages(quote_pages, ret);
> > +		ret = -ENOMEM;
> > +		goto out_free_quote;
> > +	}
> 
> [Severity: Medium]
> Should this preserve negative error codes from pin_user_pages_fast()
> instead of unconditionally returning -ENOMEM?
> 
> When userspace passes an unmapped, read-only, or wrapping quote_buf_uaddr,
> pin_user_pages_fast() returns -EFAULT or -EOVERFLOW (or a short count on a
> partial failure), which is overwritten with -ENOMEM here.  Setting
> ret = ret < 0 ? ret : -EFAULT preserves the underlying error and matches
> copy_from_user() and put_user() in this function.

Hmm... This follows the existing SEV pattern in sev_pin_user_pages().
This can be revisited if someone raises it.

> 
> > +
> > +	ret = tdx_quote_generate(&kvm_tdx->td, session_id, virt_to_page(report),
> > +				 gq.report_size, quote_pages, gq.quote_buf_size,
> > +				 &quote_size, &cmd->hw_error);
> 
> [Severity: Medium]
> Does tdx_quote_generate() read uninitialized slab memory on every call?
> 
> In commit "x86/virt/tdx: Add interface to generate a Quote",
> tdx_quote_generate() allocates node_head and each chained new_node with
> kmalloc(PAGE_SIZE, GFP_KERNEL), only writing node_entry[HPAS_PER_NODE - 1]
> when allocating a subsequent node:
> 
> arch/x86/virt/vmx/tdx/tdx.c:tdx_quote_generate() {
>     ...
> 	node_head = kmalloc(PAGE_SIZE, GFP_KERNEL);
>     ...
> out_free_nodes:
> 	for (int i = 0; i < num_nodes; i++) {
> 		node_entry = node_head;
> 		node_head = __va(node_head[HPAS_PER_NODE - 1]);
> 		kfree(node_entry);
> 	}
> }
> 
> On the final cleanup iteration (and on mid-loop allocation failure),
> out_free_nodes unconditionally passes the never-written terminal
> next-pointer slot to __va(), triggering KMSAN uninitialized-value reports.
> The unused trailing HPA slots and terminal next pointer in the final node
> are also passed uninitialized to TDH.QUOTE.GET.
> 
> Allocating the HPA list nodes with kzalloc(PAGE_SIZE, GFP_KERNEL) and only
> reading the next pointer when i + 1 < num_nodes fixes both issues.

Responded in:
https://lore.kernel.org/all/axZ3z4acNtWldRAm@intel.com/

> 
> > +
> > +	ida_free(&tdx_quoting_ida, session_id);
> > +
> > +out_unpin_quote:
> > +	/*
> > +	 * The TDX-Module bypasses the kernel's page tables when writing the
> > +	 * quote. Mark the pages dirty so reclaim doesn't drop them silently.
> > +	 */
> > +	unpin_user_pages_dirty_lock(quote_pages, num_quote_pages, true);
> 
> [Severity: Medium]
> Should this avoid dirtying quote_pages when ida_alloc_range() fails?
> 
> When TDs are oversubscribed and ida_alloc_range() returns -ENOSPC
> (converted to -EBUSY), the jump to out_unpin_quote passes make_dirty = true
> even though tdx_quote_generate() never ran.  That acquires folio_lock() and
> marks dirty every clean folio in the multi-megabyte buffer on every -EBUSY
> retry, causing unnecessary contention and writeback on file-backed
> mappings.
> 
> Allocating the session ID before pinning quote_pages, or unpinning without
> dirtying when tdx_quote_generate() was not called, avoids this.

Interesting point... In practice -EBUSY happens only when all logical
CPUs are quoting at the same time and when TDs are oversubscribed. And
file-backed mappings sounds like a rare case for quotes. folio_lock() is
not expected to be contended for these quote buffer pages. So overall
this feels like little gain for more code complexity.

> 
