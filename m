Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043211;
	b=mmP9hMcIC3UHx7rU1VTAz4+Jq4YFHMedhU4MpK3ztQcXvS9qtq2DcFLnkLaZon1CaSZ0
	 6nQ3Sz+4Iua4Fm9wgnLOYHVNRmCIdxTUVNRZs/nLT8ORkzUEb5QxlQRFNOuf/DFp3gq1j
	 +sEkn/5tyTvpy9IM114qkqO1tZubO8xMw0pSAG+PA948irKkrs0rQsiZf2jbtJamje64q
	 lzKh7H7HHqRsGvST9BnMm/lo79Pgvg8G0zln0NzseCmPGDIRh0xHmzFrTJ3Rt2ING/PDN
	 Roc+2AJQYPcIyekYdGaTrKmVx5HLR7H0Ys1MPnMqnG0evNzE2KInBviBkECyviIB3Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043211;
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
	bh=QbrUhWivMCemgYgGrVmY15xDgsKgWwzqqW3CT2vONbs=;
	b=5m6KCK8zMaGvzFepZ9M1MohbY/NCF7jesD1sbJJTG57q9yMbPhiGUHzYbMufPXww0OyS
	 V3TrWUB8VAVdiDxZJxR+Q3iXLGDzvPQ5VfKC8VfHicAP+rlD8KNpYvVfWv+vIlFJYxyxv
	 Mj8xgcFBY97oruyRkM7Hyn7DQeznV2z127baKvfTeeuDBUHYneQZtwmnOKSP2HFLusRBP
	 B6/1ioZ8+9ZCE1QeibRuPDNpmrH0OoApo6bIrstZ4kWQBLVRRkd+316Zum0yYuMhzVLyb
	 l9CSqhTcrSNq3NZQn4m6leCHzDM4NzWKj2Xm8ESnKZEJMSh7BPTXEL7E7SMNn+K7MEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fyc8nIjs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683D3606A327;
	Mon, 30 Nov 2026 12:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fyc8nIjs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796043211; x=1827579211;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=QbrUhWivMCemgYgGrVmY15xDgsKgWwzqqW3CT2vONbs=;
  b=Fyc8nIjsbxQuxAdEVbmGajJ4VE4r+9LpSi87XxcSx4KGYvuZ2A+eiOId
   M2xsIYV6kPwXCL4DyJjulg0IpEi+QxjUrrrj8AMDEtPVHMdkyoXeZe1pQ
   +hBy5vSQQnUS/cPlIjS+UOhv+NrvvYpbwtrOuH+GsRGOxYxbfA9yZhbqe
   o0O16LHArZAQ/l58ortgiRsjd8ysYaa8iDM7Y+funkRw00g0VI/UINHbv
   jicurLQDCIn5FYuJFqgBtOhOEN9YbNveRJ7VLppbCz70cbHXobEeEALw/
   MMRaVIy/ihgxW1j2UYCJjLDm4KZSBIMKi0kH6ZMKXuVKsUgH2yTvC6t0H
   A==;
X-CSE-ConnectionGUID: wxAceKYhRaegjcxZ/qmfLA==
X-CSE-MsgGUID: XDl6s4U7SfaSfCZKSrZaRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4786338"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4786338"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:53:31 -0800
X-CSE-ConnectionGUID: 1cP4Ppk9RAOuY8saHapHtQ==
X-CSE-MsgGUID: 6xwwlwhYRAe+7TYgxAdCZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13251404"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:53:31 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:53:30 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 04:53:30 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.66) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:53:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tXprd09D8m3qT53cvjjS1XTDpViBSXJYjPaxAPACGFvB2EgnuS+LSr1xVHn7hxfdYHpZ1zhwgwcvSUOvEdqQsnfEXRRAHrJV5vBVadcvlB1zW2UX+V5DyRGo1G3Albj7KPWmoGmSBw3Ur2NFphuTporDlllv9iH86CsiDTRImeVXjfP2aBIS0JcLfdIz30yVwAaCJgy2GLMwu/5sqyOrWkWNKh9bsmcgBJXGF4kl4Wpj4V7kBbrIt9qxkkaFpqRt9Q+7Ew/bkLvtWZtb+qxgalCEkEbmesbIml0Mp3M0mMPKiVlOPDVYhDq9+ckoqR4vU99fCDkAOeQgwA/Ckcg0lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QbrUhWivMCemgYgGrVmY15xDgsKgWwzqqW3CT2vONbs=;
 b=AJb8Cl2d74Svay0aCSAwsXU8ak8d2OB3y1zL9EeSF/xWeyKNStZ0yMx+faljCHtA0/2wJMH34c2aTKA5yMQU6yhFLutLG+FGsx7GO951FiyCE5A2/WqL4qO8xUqQjFJNRMCju3iz0xXXW3tjoXrIo+gIjSrQcLNJePoYUH2i5husHyn/nXifMEjoCc0DDDuIqzLRZFdwP/ou+/HV4OC/P97o5P+ak8J/igViHBuqmBh1PZFjr/KTq4Ot41KHuS9r3yWezTLaFpY0bpfr2bLQFG+NF+3eYLDCW5nzt4YnR2JnkmMwqRcQl03e556P+fBNuEg0OgQcwMvd6a6ZFoN0hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DM3PR11MB8733.namprd11.prod.outlook.com (2603:10b6:0:40::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 12:53:27 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:53:26 +0000
Date: Mon, 30 Nov 2026 20:53:13 +0800
From: Chao Gao <chao.gao@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: <x86@kernel.org>, <linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <rick.p.edgecombe@intel.com>,
	<kevin.tian@intel.com>, <yilun.xu@intel.com>, <chao.p.peng@intel.com>,
	<baolu.lu@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>, Dave Hansen
	<dave.hansen@linux.intel.com>
Subject: Re: [RFC PATCH 3/7] coco/tdx-host: Exchange SPDM messages through DOE
Message-ID: <aw1xuTozNGXwAk2m@intel.com>
References: <20261116111037.3478844-1-chao.gao@intel.com>
 <20261116111037.3478844-4-chao.gao@intel.com>
 <awqjQt8n7dUJ3RJo@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awqjQt8n7dUJ3RJo@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SI2PR04CA0002.apcprd04.prod.outlook.com
 (2603:1096:4:197::17) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DM3PR11MB8733:EE_
X-MS-Office365-Filtering-Correlation-Id: 5de26ebc-62be-4614-c51f-08df4ee0ec70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|4143699003|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026135527099003|261026130827099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: msAPMrolTAJ9qP9v7czL9XJaXZD6q/4xK9bGvW47ZhXRyqt8J/fI0MOFy0aG9XDATuRLoArh+9wsOVSg8milYk4/mcTzKKL9rNr2KuxnWz+ROtr6CEQ8YSzdw4Gz/+LZW3wceEVSz9XzhWl1HPyqKuEpziNH+1xVjiODtHgXdm9Xo+MVE6fI8wr/8tkD+jZYRZiYhhsMZUeuGyZyAbBx7vD4nFm6vBYPA0r1ens6Feo+1hl17VaIiDzTAhYWfZEiHJlX7vHHMx+UaofgH+jPUWPh9eGCTW+DbzWEjn3xLm1e0cMk3fHXLQaSG1q4enJYMynXcLWrMkw/TbWHvms+yS2TZMUynUK6bxhfX+znA82X9Dbzc/r45GDizTiNbw1WNuYskfd/dmC7YM8Rynxm90J1BStgnMgi8JzrECk41yTCro8eZNCf+kkAV903NyP5QqnvCEL3m9Tp2PBXk5MuyflHK+WOeExpeUv4NoUf/+X0qVjiq5k+sB55R08aDBLRJ9fTLe9DNW553cm9HRDeBqhYXFK/U0gK7RcXPhw/I+4JrLtb7Ay/qToFQLkJa0r6belTNkznAvZwdiTymAnsAlJ00AnjRenvwx1KReDv/4g9yKGcz3bHJlLM2JdoXPgPaIL1jKW7VVQ7JHv4jSk1qeT/a81XXIuHV8FdjBd6uiE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261026130827099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022115727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IvjhDT/DG/Irs2XvczrzTdXs3k2cSVUOktPuNJdLneN8CngVl/piNHwSVElt?=
 =?us-ascii?Q?Lnbe2679jejaANoJ7epD2wEZibI0jjdXSml+ae0GSFqD0AEeImrcw8+/cCHn?=
 =?us-ascii?Q?eL/QaFAZXrQSo+IKtlCMZKhV9BvvTBcdnN89Ws0ydmLjWXW5becUT8+Znt2P?=
 =?us-ascii?Q?mHX+dzf61IdTmwzwvmMrDJK7kq3GvY/e6gRI31LQW398wM00yc5QyqnCgLD9?=
 =?us-ascii?Q?1WPcMraubCubFxGONwsY88mEhJwiUiDcjeiU5IP3ED1avppKAsyPqphv2vZy?=
 =?us-ascii?Q?YVhpwAM7RHg39sjTAhEOIzdyTKxT68xBfRQPPfEs81p9bKkx1amXgRSuH9qW?=
 =?us-ascii?Q?IbCbWT0kpDPpXbFJM1LEHPDD2T09iMV5M3nGekQfzidcFoMYjAEQ4L4/B+mR?=
 =?us-ascii?Q?6z5yo1Ld+55H6uL801ul/Rd5dFC/iSn2bgNh0vuxeYQNgL9u9UYY8yGCKZEH?=
 =?us-ascii?Q?ELVmBN4ZYO1gMw+nGkYjWc+FG4lZ3FcOpluwgQpDU1hxNS1wA4tJNkuWalZt?=
 =?us-ascii?Q?KkzR+J14zgeMYddq5L9jWTE7CF5m8tAytI1QtLWg9IN3DCm/1WmkMiRQW8am?=
 =?us-ascii?Q?QKDEczybsvbpktEhiP2z4YXKFzFcH+TWELi7AA86CB6KvoXqjEmJGv1r/Gs1?=
 =?us-ascii?Q?VonScskBt6lUvsJ9sxTslhwYzwjTZGAuzEBwScnaVqSPW3AM8JwFaIVjHxKm?=
 =?us-ascii?Q?+HCXkdE5b6jGKWoOiRVndSfAjVJM0HwYNUU/sMNYUOySjgdO19gcWcgSpD0k?=
 =?us-ascii?Q?TDt9/i+0uKSNLrSnPW0ZwjqcSecGVJg8/+rvES63psyXpg4E9NWGOLQeYCGc?=
 =?us-ascii?Q?xLsSGYnlbuKjeRC9KPhV/o8L1cKACm7Jv+7q/L0M6peY41iW/DAEi7tHE6gL?=
 =?us-ascii?Q?pl55CTup67ez2FzSrPWmPBmlifXYhJN6l0I9GUvA6ynCKKxkOHph5LFVH+TJ?=
 =?us-ascii?Q?RVLHpTaPM9GMzftXwW+MNqB2QYWZ8Aj15H6ejXoork4LTM3uxNM3V1AwHQBQ?=
 =?us-ascii?Q?BzSjLfIgpHjex/FiErYz0f9sD5XDyaZ25G5sSGXFkjzE4RQQ4+BWOuQo/Xzb?=
 =?us-ascii?Q?W/U64g9LW+T1D85KCubha/ZQ6sztRVEfz6XL3bLaWt0kBa/u9K0DjDhww5y/?=
 =?us-ascii?Q?o7KWm8UqBxvRM0KNxR2M2ICzPPSqiPGrTI/RP2jc3mBVhZQVKzoPbLeq96j9?=
 =?us-ascii?Q?LyiYnmiqsoPQLy0h0DDaFJh61wH4ch0NeOFskTGwj3g/Y1Hpwn8NK8+xMe50?=
 =?us-ascii?Q?gipzGCK/kE6kgH2sEK0uetgknR4kXC/NVcf627OeFJH093iUTDgpnj2Yr1bV?=
 =?us-ascii?Q?mLf2u9oeph4LJ8rcqMHrqZxlNfm24gXtRtuGPJJ9gTMj444klJmvBuSDR5Dp?=
 =?us-ascii?Q?Ji5dODMaayc2f6ZWVdk3wMffQ9JabC+QqVBZScSpQjBNfqnmvrQQ2YnYsb90?=
 =?us-ascii?Q?euNobCFou5rG6ukYVMWyTAdiD7/qBrLajjOJ9wWXmGXCAs+g6PAdZ3fJGqM7?=
 =?us-ascii?Q?SvY+KxzMdG4RxxphW4sZkKku/V5btf5oFmSqX9WCquLEaviKLvyV09+g9/TQ?=
 =?us-ascii?Q?cbznsMol8ZIbr8HDs3LzZA6Vdf9MVSMjN5QpIDIGhhv8RZW4RxRPUeLQW3PW?=
 =?us-ascii?Q?FwoYerYJvXfmmyIMJACHWQRwr5wbw2YtwzE1m+WaKk09s+uqbaxCXaOD9FUK?=
 =?us-ascii?Q?vAR3LKvoOOpJUxUDV8cnNAJe2OtgtsA7A8pSShzqJUdVZC2EcImDWhKEcKMo?=
 =?us-ascii?Q?XDzHA0gudw=3D=3D?=
X-Exchange-RoutingPolicyChecked: osZqp/yPXgkLglta4vOGZHT2V5glYTft91eaRKk0jDMXE6hDvQkkdHr1M1b/6rwIuVc/6zDM8pOB0XIiLnWWVQdLJu8rnrGJg4gbeezeTtzDD+Hq8tTXQmj3uKdLOsWSpWSvz5bRNINTh2isk9FltfTJZ1cHROuQL7jIJekF0bsExlM8YU4X4sUAVI4O4rDgeCyQVAYrz2nZGFG8ySVp4RdxU2hrFZBSsd3wHThOAGpiGqWi+iJiHgM0nbQfVJPJ7fA/U6vQ8RgiTbs7mLJPBQX/ShRdRGP7iUAFexV8vLtvrAwJpWCgkFWMbflgqdNTDoHSLqwxpyg6Dem5LhSxYw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5de26ebc-62be-4614-c51f-08df4ee0ec70
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:53:25.7737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zGSTesAmn6sjOizGE4Ce+KbHlGKxgRit5inraMJZ009ZxJVmrCI9i0MTDqYNM/xhO6TlGOQ+AFoKlteA+X4eZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR11MB8733
X-OriginatorOrg: intel.com

On Sat, Nov 28, 2026 at 05:47:46PM +0800, Xu Yilun wrote:
>>  static int tdx_spdm_msg_exchange(struct tdx_tsm_link *tlink)
>
>I remember there is a comment in internal review that suggests we use
>struct pci_dev *pdev for this function, to explicit this is purly about
>PCI, nothing to do with TSM firmware. I accept it at that time and still
>feel good today. How do you think?

I would keep the tlink for this static function. The pdev and both
message buffers come from it, so with a pdev parameter the caller has
to pull every argument out of the tlink. The function relays the TDX
module's messages, so it cannot be made completely unrelated to the
TSM firmware. If other code without a tlink needs to call it later,
making it generic then is fine.
