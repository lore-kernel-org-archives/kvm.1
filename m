Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637335;
	b=vanux41CA5uT5LPzIwCL3t/uMojs5X5JROe+w69HTL8oNmG0d7oXz2D+W8zvsNKwCU2f
	 k9uIHaprxhU/izYC6HTXUH0drrS8iLDfZ6s0+hE4iHC6PYZVkfuZ7I1DY2WlmXndLR9dW
	 YR4S+wIeS2D5NF++1n9uOHd4pAhmIpo+iV9KEm5Kl8CSY2NSUAVRT9A58GapwKO/mFtJ4
	 Q+qKRNQrOEJGXxOJTeY1ztgZZ2MbG2IopYbK0DXTUOZTTNjJoWPFq2t1i34ZKkSyliwTQ
	 OWm5ZsbYtCQcT0ydklPbxYEHm/cMTtXPfJvtqd5IBXTpEQmTJGIF5i7iS4Uq/yNKFgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637335;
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
	bh=FU8iVVgArBLkEhGy+HXKgZPdv4v1OP8jrgKNK4SrAZw=;
	b=nk9dy1HMMNqpm806Z4TVylnkiQEm5J4PxbpugaEmCORTVgDrHGzJDGOZKolLCh4I4YZt
	 JHxW4q0OudQR3p3LvkNC4/AeesuK8t6NsjToV6/klnv4xoJoHjUKN0sulw/xsMs/NgMfH
	 c3gzwWEAZd4tKk7LlwPzcBGsjcFq2GfaVPjliJ90jpbzlI/TMqCYHmg3oGToTBASvpsTO
	 u8XMP2cXjsOKLfrOuqqZezQWSnMLV5QSMDEL9sgkIIDOuC5aOEAH/rFe3BT5jxE2pvArY
	 6rgGYgOixDVT9r4gMOimEFO/MawbsNgH4OGukQWCmBmkBcitUuti7XSkedB9q93EnTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DZUIeKRr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB5A606A32F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 09:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB5A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DZUIeKRr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796637334; x=1828173334;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=6w0zSV5SmkumeNYFv9zFiwqoFr0je4akKvJv9/MUMF8=;
  b=DZUIeKRrg3lwhTyBoRSgvZKq0z+Lsm/slI04+CNsXF1T/S8LMuFS/2ua
   jbV4pctdakJWhUBwXnAD0y8OY4h1Om0TDmzfTBript+U1Zbb+H6hBR8iO
   wdyBSw52H3wektTTewjE7/kUiSwf9df0+pw8X1WpIcMnNeuBnfrY8Jcri
   PT/p/oVztp5uoG1N1tUqVw4vuq4IyWlHxpbE/L4OfuSxQoCWSUOTI2r+/
   ovXbuXt/RM1kIhF1KnfYk8wqj0Ja4y3nnYx5k1WiDoQ+7SqIPJE6Wu5bB
   bWVYeouye9puoVdP5ID+EsXa2ItYs3xooJb2XbO6h2raCREvevafb3pU2
   g==;
X-CSE-ConnectionGUID: Yqx+YVu5QxO3V/RVEwu+tg==
X-CSE-MsgGUID: bY6HzhxfQVKIlif9bthByw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="171905"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="171905"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:55:34 -0800
X-CSE-ConnectionGUID: JcK6tGpuTOGIRSHwJNMEmg==
X-CSE-MsgGUID: khZN1jeAQ1aXrA95C1jogg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14875625"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:55:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:55:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 01:55:33 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.70) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:55:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M2Pgd6b2exWdDakS2RqfAaWEbXIKYIXJdyttw3Lx143H80S5KHiBTvdxyuDxOCkdLKedeCLaD3kPQr8EQjQtBAH0nAe8odyAdnRo3yuiJtST55Nx/lf5sg7fJSvXHRElADNbGiQY8dLb1gqfEKYzqVoC9I3yXosAKJaEUsspmTkA7Q9RR6gvFLJENcoW1HFLHFLBFxv/gjiw75bLZeO88yTd5yH5nw2eWl1YFBUdlgXzgeh16lYjGE72tqTOprAZngfi4mNYBtWxhKQu1Ndoaae80vcMcLSHnPfkDC0zPBt3FA/21I6Sr4cakXnD1YfKDK0iiOKgy1fZzsx0m7Bw4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FU8iVVgArBLkEhGy+HXKgZPdv4v1OP8jrgKNK4SrAZw=;
 b=LmmUCwZBDDtjQ2a3jLnTt2d9szR66QLAFEx6cMRWqUQPwUB0dY+N32JGHsd1RhRDxKOcmNRuUSHs8/8rqTbT26EtTCrGmL3w+khl91eEXwZPF8JTDE6It0NmgwROQOALfUaZ8kxMTzEFupCX225WSi2RzySkp7tb9yj4uGuS6XZdYeHAd0WdQAKH38QHv44Pvxnba478OiOottMC4V4ctUmMc9m/zhRRX7V+bKpN6/faWOhPr+IY6cvB52qiscm0t4I5ZmPwIUiGgmDGJVCwIy4nq6rwm4T1aVxQTqiVc4tDOkwme5PSqAtkZ7A6yNy+yPYQsJ7QRWDDP6b7MykB3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH8PR11MB7967.namprd11.prod.outlook.com
 (2603:10b6:510:25e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:55:29 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:55:29 +0000
Date: Mon, 7 Dec 2026 01:55:26 -0800
From: Peter Fang <peter.fang@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
Subject: Re: [PATCH v3 3/8] KVM: TDX: Require at least one quoting session
 and thread per CPU
Message-ID: <axaCji8titmdwnwV@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-4-peter.fang@intel.com>
 <sashiko-outbox-250452@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250452@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0056.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::31) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH8PR11MB7967:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eb8c041-850d-4e04-4e81-08df54483986
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: DO2W61FzlAOs3ZzjeSjHWPPMs6q3ogZV1kjKQnEHKoF4LSprkW3NWSgie2OuqnINPzHZQ1qA9FeEOPB36f26F1BpdOkq+/+Rv4+209WEwzbDCmZkgkaH4KDR2P6y3osRAnla/4nV6oRxx6Sqqs9VYP4kRdauWiDDZtox8v9W1jNPsOvrz6fb2l8Qy/FaC9DdUdza6WNYSFqHSqYgybin7IoL8UKmBs4Fdthigy8QXaPXNXzSyCrrs7zrxdR55ebhJgANyVO+ZWMxAJU/Ir1kaLy8AtMNN9R43WNXmBeRNA1XcxiNhHIqgV7XrG0+YSMal0gIOTeNIGdUo0loi5Sk0W4/pb1mARiOsHarlZG/bjml9T540IbceP2qFP0v8mk9mtSitOyOFMBYxYntLImJuCss3pRXFuLlez90zUw5kaDC3stsM57VUbQ+NAwOAlQDrdN9UsIaoyjPSHhr7s/zizDx8AP2QVVDJ6nLpZ75pZ/GXTlj0cEebU3WoRgZe2AJa8tDvJr2/Sv4rio8n0d82duRZHcINJHuH6hOlyaC/gKO/nFk2P+UT1VSiAyy50kDo5MPF6b3O5EC6hARktPWO3iEMU4hWue25mjrn1zK4Gkmyec8jVAiyY5LhztB1Hv2D4772HgHTpphjS33gPEyLvYH7ZUNcxAFevk9i7cDuMA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+oHowq4vI97a84C1kJoBCvB2NvkfjOROymjnY4LFUebnNX3tqkmvDzlWzznF?=
 =?us-ascii?Q?bUNPF6QBT2BmyfA2WuZaZZ30YAVHQuqiSHNwh+jFJIPLm5BH6lyVSL1tKYZn?=
 =?us-ascii?Q?sXLXNtrf9t8OsToYgOyt8YTuf7FQBc7XhZqOsMD/G2KqyyAdi7fMJcZMU+u/?=
 =?us-ascii?Q?pETMigIUg85ZPagDW9JF2iQY2juGvBl8A6nfgZfDnTIJrZLFKAmMcCSk5yxw?=
 =?us-ascii?Q?GbPb3mOHhn7w0/HWh3tAezDWE1VrUPfDzUa/0FEpGhiKw8kvKYhrk75EzV26?=
 =?us-ascii?Q?uI64Cx4hvaGXwVsEQeftyIw+vbQp0wNuigPIN+A/XMFyoz9z6nm1eoh2+d2T?=
 =?us-ascii?Q?f4T3ehZAs0AcNjkrVWeWfUek7WcaIWLShG5Gd6iVPP8DHOT0YuskYbHFdNQM?=
 =?us-ascii?Q?lhg+GT3CM4adH2TJbahkbvWwLxVprCDDzTpH3J066P2CpihUzIdUuaq2JQl2?=
 =?us-ascii?Q?ZZlmlnY5qi1167F8GV2D/ZyrOBt3BLsfk/uRnB5e/r68lz62FzB2yQv/fUDK?=
 =?us-ascii?Q?7FB2TmE+lwMmi0HMTRvXsvhgOH2tFnZLnxlPCLaWRKtS5B/PljtvGSSihPdW?=
 =?us-ascii?Q?bVNCtSJbyqmb6sDb3O14ajd7hQ9kfnT98NAE96Dc+9JEbF7GmaYK9KpU/ZPz?=
 =?us-ascii?Q?UEu9J9WIerFtZkJ05yOEQ3IUzG90MK0oeAVsvGUkhluyrqDV0fxqtAqW7t/i?=
 =?us-ascii?Q?0kVxcmTvQxAGggLpViQR12Q7UQcqFSZPsrh1UJPo2XUlKQVczQI9X5kZujv5?=
 =?us-ascii?Q?D+jx8u08ORfQb0NDIrx1OFakeT+Tu039+C2C9LvVCp61lyTKLTwbxbKoRiX9?=
 =?us-ascii?Q?f1Cpt7Av4kAWAxQa47R6XlCqwtpopMIrzC8ZlUbb1/WCxICFMGl+bWYtExjW?=
 =?us-ascii?Q?CGHRAF0Rs8K7Cwnv+F3+nyDPPJeAL1lZ2bBTQhrjbNtdO6BEOpr60X6VP1eA?=
 =?us-ascii?Q?SVEq1L60IPmGKxxiCcXDjTTFg/kS3K804e8vRqzjZ3UWe5nKsxCva04kBmI4?=
 =?us-ascii?Q?4J2IxfH0tNj1nDH5eiomuzslsI66uiUhxm8lNNb8goCdMeEe8LwD0OP1uNfM?=
 =?us-ascii?Q?f0K2qdpQKGfGR+MIEkSTxZVOsug/Jy8soszxHheYcdYAZzVTKs7LV5cMONBg?=
 =?us-ascii?Q?xw+coVsy9+NWTSN3d8Sb2zQXZmL9mSReq4PBQG1TLH9yZroej1fo72Rm6Uej?=
 =?us-ascii?Q?JYPj/+ydg3k9fP5sIO9KYpJPxCrxWsMhnKt4Lu42pMXOiKAQu/i/AfMMW+Pc?=
 =?us-ascii?Q?+gvKcUl2kof9Xp/ijwrUVrLhCps0NGd856P55SFzB+UAhmi2/508LIbyc3vv?=
 =?us-ascii?Q?utlVzwKsg+ELXJqjxlVrHNtnuDl4e8dpU5ixGOS1nOri4UAhBFfGHD3iZDWw?=
 =?us-ascii?Q?GJEwyKuptKNk7khvGVZKCvmEN1tnAe2rlcMibfRFK2+XnGGQ3nDlKJNNFoEa?=
 =?us-ascii?Q?IG6SJtu7F5X01zt898nBZQziz9eB4+O/blabdNRJ3GqqXi0L4jyK0zC1xGif?=
 =?us-ascii?Q?L6dOk6xs3IZL08TmhkSqfI68wbv5Y4cf2a8TGzsq4KyetCUm9RZ09oSaaunN?=
 =?us-ascii?Q?Csrv8qrOPMOV/UEDeduLeaJbOgBWXKfqGb/D3Pac7HK8OBwdiZqOhOoKMBWk?=
 =?us-ascii?Q?PuSSyuqYRLKB6YilX89PwQDmHN4I0NfcEfS+uCg5qvHaQrhdd2JUi5lt7OQn?=
 =?us-ascii?Q?IJ6jum8DYZOkCsxHJrgGpPn97cOaVIpah2s/501Slfp5DrM+9CjzUkgJDKoC?=
 =?us-ascii?Q?/KVub4uMKQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: pOvXtbOzgm9tENn2niUKX0FMX3OsEgh6bTDODvAlobn9mLymbnoQt4rE17JpJvT8kv0f8iCcDk14ftOrNNlDwekelMquJIkKZ7SvdByYLKPH7dTRABUK9i16JmyynyW16Ga5TA7gi7XzqUEBSfD9qL8IWEtiTlsAvNFL1yVqP0aSvgcaV1a3YUCYZOkpJQ7VM0yx1B+jh8bjplY0GnfJttGcJJMdYYnRR+oHfz7tGtSE7Uf0VJ/VBGP+ukKjcYkfvADJhW5PTe9W2WQn5h/mofb85DmJww5Zofzn4qTYlhouoyIABWPMw83uAFO6Tmi9srnAMs+WZnkATL4XNVuk2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eb8c041-850d-4e04-4e81-08df54483986
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:55:29.0103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OjpXhXEM4XTV7ZMBMaaHbZlJ/CXiNMYbLJP/J/Au4c6q2TsupIFuPXDsVwsIK6FWKJLLbXVeEOWd2FAfegusAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7967
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 06:44:57PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: TDX: quoting checks return -EINVAL and abort kvm-intel
>   load
> --
> 
> > +	if (tdx_quoting_enabled(&quoting_max_size, &quoting_sessions,
> > +				&quoting_threads)) {
> > +		if (quoting_sessions < num_present_cpus()) {
> > +			pr_err("Disable TDX: QUOTING_NUM_SESSIONS (%u) smaller than number of logical CPUs (%u).\n",
> > +			       quoting_sessions, num_present_cpus());
> > +			return -EINVAL;
> > +		}
> > +		if (quoting_threads < num_present_cpus()) {
> > +			pr_err("Disable TDX: QUOTING_NUM_THREADS (%u) smaller than number of logical CPUs (%u).\n",
> > +			       quoting_threads, num_present_cpus());
> > +			return -EINVAL;
> > +		}
> > +	}
> 
> [Severity: Medium]
> Does returning -EINVAL here abort kvm-intel loading instead of only
> disabling TDX?
> 
> In tdx_hardware_setup(), only -ENODEV from __tdx_hardware_setup() jumps
> to success_disable_tdx to clear enable_tdx and return 0.  Any other
> error propagates through vt_hardware_setup() -> kvm_x86_vendor_init()
> and fails kvm-intel loading, breaking regular VMX guests as well.

This follows the existing pattern of returning -EINVAL when
MAX_VCPU_PER_TD is too small, basically to enforce a contract between
KVM and userspace.

> 
