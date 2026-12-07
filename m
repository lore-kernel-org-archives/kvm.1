Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649143;
	b=S6yGyn5FcP2EdReAnejFiqE1QWttaiIvo7iajgff0ZOwFBd+dI6QloK44mxBRGprsqAW
	 l/nsGq2Xq+bmtRBjG5T1xsRaw39/ddjaWLIBYSkfLFZ07r/ugRYwLAf2BCZefDTH0r6uL
	 N2KD9rQJgrCTtZPxTeAHh6naKGxfhHrMZkLcmMhqBglSJu3uzS7hIJHq4pU1fH2mVlmjA
	 GZVvfFxqnVlKVtEq1pJpgMlEKRt5Dfr3ontKHTktUL1JfyAUtZ/sxhLtEzGLiMi7ewH8B
	 q7EqpqBAaHHoqUoLLE86XzGmqTVSJR9Jpn9eLyWWshEr0yEiBqhHe/dF6kW30gVhbNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649143;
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
	bh=kiwSijmislNSpkcARSPDa5QGCAIICioc00dsIPfEotE=;
	b=DQmpaJsNARxwMjTa7PIBiP50Km9tK5UaBFfyvCcJiyWY+t4KcTn8wd9e8bISXIF3JqBB
	 7RfWNhyBl8lHkpHoPR2kR4K5y/67mkHmGcB6tB/zAVP5AUP8dW/fz+gHOuQmGBALxjO/p
	 jZBzwCAiZjqekQBS3A+DOZAcpR20mmfs1TIyzG7ruPR3HUn6UwGhGi5fksIdZ1VyBuXu7
	 UNxUiwAjXoDWot7SS4wQ/2Kvgl6DCiJNjbEk7tPlk4F5Vkd+yZMmbvPqZn/0SM+65e9e6
	 eFH2XmE5TkrIslPXGU8ywJxNFssubAKwZxsahWDVOSwv0Fyi/QRnR73y8HyKmFSWdQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LIDUF0F1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B04606A31F;
	Mon,  7 Dec 2026 13:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LIDUF0F1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796649143; x=1828185143;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=kiwSijmislNSpkcARSPDa5QGCAIICioc00dsIPfEotE=;
  b=LIDUF0F13tgvPf2umUec6jjRRoTocrsf5E11ajgrKZ53HUDBTIar+1Oc
   5epKZZWOJPnhQ88CfbBAcqq8Cq/wSEZLt8gG7ptMP1fwhbwnMVe7LaG/X
   7lkL6BmAbA+c4U5sQ6qwjqcYXNPIki79InrPDjvVTZqemYp5Fph8JmxSX
   f2cD6LmzXY08DSEJGkPaLToAa0dLM6q6IU6UylrxjpRIlgkfHUY8cc3SK
   qkig7TRmxIG6QKLDfhIpSDUvyQkhnei5SdcTV6Eq8bIcH+AJN+OrCoPWk
   vT280gnm4Fdogxq8LOXkWztTquKNc4pEmjaVbPv9EVEV08mw018e9POXh
   w==;
X-CSE-ConnectionGUID: T8cZsSHSQWer69ae18fiAQ==
X-CSE-MsgGUID: 5gXWfXZUTzih10ZXRqGctw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5418485"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5418485"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:12:22 -0800
X-CSE-ConnectionGUID: Bz6hyu6WRlmkwUinHJBG5g==
X-CSE-MsgGUID: Joxm3Hh1T1KzUSe+5ZsStw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14490055"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:12:23 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:12:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 05:12:21 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.20)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:12:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y6dOB3982sxVFSIotGsRjmua2LmtC3DctnQbIAFCw7+D4dA5IPmTQXniYNYIAgeZbyB6wfzS8/N6XJZfJa0JwRjlLi+ffxD2UyizOpgAKlI1uK1EvHrN0S35HPOtUj6iY/zBMRLPlvnUR7ezsIsFEuh+33krOgrDh6TWf1EceZ/PlAlvpJkBKgEAKqiYANy+m1GblOWx+4OTSNzYxfWQ40/bo7y2m2q6hPWGOxVRGFR847v1b0tqsJ547gxbKiTYf79e/+EadXftXIPjOv+i80HzV4mqU5yjMXuQ31vyp7fgudM0CBpj0PY1PEkQeBdCuUP5k4Nfnikxk2H2vY0/lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kiwSijmislNSpkcARSPDa5QGCAIICioc00dsIPfEotE=;
 b=rgjrZyGdp7HBOamqXWelMI8p/ZQXTRrcAO9xOJf8tBL96ET64SHXTkJft4uvs1+j0FdAtR7V+LIQfvq6mLXd/TMeKHTxE22jTISHCGSRed4uFN/jk0gzcOegLakqeKOUbKkQWmpLUGR+eJcI6cUStbYNLny4YZiSBWCOllEwWgDynxzGwwZafukWFMWwo9CeQq8NoNN2cFtseZXS6+7oDp9h4oUogsSxOiqwdPUxi8kKzRPHV9CCyozH2bMw5Mcc224gPH6GYWNmEKSCfoHCSRuJSSCwQfoRxolEo+MzNiQPg16itpEqZAZomTYDRdNILBqYHzsi1XI3p7aHys2Txw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DM6PR11MB4658.namprd11.prod.outlook.com (2603:10b6:5:28f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:11:12 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:11:12 +0000
Date: Mon, 7 Dec 2026 21:11:00 +0800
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
Subject: Re: [PATCH v4 1/2] x86/virt/seamldr: Support large TDX module
 binaries
Message-ID: <axawZC_3r9OmyiE3@intel.com>
References: <20261204105951.1811487-1-chao.gao@intel.com>
 <20261204105951.1811487-2-chao.gao@intel.com>
 <e15d2bd60b13dedaabb9dcba7b1398e9adb16a22.camel@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e15d2bd60b13dedaabb9dcba7b1398e9adb16a22.camel@intel.com>
X-ClientProxiedBy: SG2PR02CA0151.apcprd02.prod.outlook.com
 (2603:1096:4:c9::22) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DM6PR11MB4658:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d51a9ac-7995-4270-f127-08df546390d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: uTcXLf/rr5tJSV+0ONdmO8jCqf3hF08M6w8pf02VOwmnWDWbhDWOJ+KfQVsrvK9g+Ydgf3yJKccPQ0LzUX7D14MNzvEMxUO/ZzcqKucKOig0Oi3l9anWvideVhoaiCo6Lw9kPpFoM3kMYhLdB2pocF7n1RfiuNXfazXsy8IF64mQC1O4LzoYBImj6/A69rdvqOX1fz473bKYh+KnbouNrZHWXL2F+7LyCvalDDUnJho6q6uvzb08t8rupS3As4PBMhke+JbcB2IutaQGzrP1LUisSElbeQWLYi5+DAjWG7jTgB5b3/OHeE01z67/3xdJfbAa4yf/g7cDBpynSpLyxPIqPSUawwRpCOIdxdOSz840FNMS3RqDX/x0Y7MSuceAGnTO0mk1+Po5Rq9TAfUAfLiCBvkNvYkgBzBquOMJx1ZXs9caQI3LkstZXkUUNCQWb6CBf4/a7n0TzKS5hOsyqH39vLoHSURb3py3y1Bx5NPKqMhTsVgGVnL7ZoIs7oSY4WgkZ4tQQwTjfzta/0EMwUqUL88Zxw0CIaS/3Jzks4XWptxA0ykHsU9WMnIgDBzSLMArbluprYg86fTn6Tvllc1HH0qVd2xLcjX3svmS8eSCoQ/Hwp6k++zUT3hifkezGiM4b4bBkDSGujAB8G2KAzEf48Ud847c8MsLvwQ7NYM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1LZVQXXiq37kh+D/1+7ylN1d9ewXVl3h5TwM/UsWT+oO1ePJMHpYp0iWf9w3?=
 =?us-ascii?Q?bIyaT08NjSwrTr2SBszvowRFyMaivCbwPo/BEYhLguulyRJRf8ZlwoEkCheq?=
 =?us-ascii?Q?m0iQstO3odcoDl+fcqwOedWGxacLVrIU0g0bhZDu89EXysgJW7xTwBBWSzZg?=
 =?us-ascii?Q?HlVOvDu03cInuRU/icQJ4ETc1EDsa/inbpypmxq/sFGfehNNkEF7tHzwyamC?=
 =?us-ascii?Q?/OD97qM++c5r4eOVHWNQNKOoMBGvvxX6E4YTv0xVZeH5qMBxC4gT4gkCiJqI?=
 =?us-ascii?Q?LpaxemULGghQ2j4Cp82OWZ2V12dJpozToEdD2yPw6ojZFaaJzRZxnFOunO4n?=
 =?us-ascii?Q?d7qsFdXCNRNOVcDfFsnp3M+47Hk1RutW/Jtbgmm1I204EEBYopiORRYU/nfZ?=
 =?us-ascii?Q?rhZm3wgS96agt1BYNnWZahxKVoPIoSBT6nd8tkqsa+yiXWt9oOWH2R1kY/AW?=
 =?us-ascii?Q?ZQ7/CXEMXkHijJeWzolOvlRbAFdm6mgDkE1XVtKcUIUGkZNnZ0lMK+pbN0nV?=
 =?us-ascii?Q?9SjtmuCocigrXO6Ufv7kgiJ4SXVKzZtJZhagST/si5hZYLLkOqMwC5iQmzQA?=
 =?us-ascii?Q?8v0odXlUUs1OBglmukhz8x7tsCz3xYNRnOTZyMXpHazMwl9RcaWYsr4Th6Wq?=
 =?us-ascii?Q?SYuKMpVL5RAVAG1WTgxIUoyQvXZVIgXPcnZ6m5xEjgJsdzpW8TrElOfIG/q3?=
 =?us-ascii?Q?lIWAh5VR2ZgelKW0dGYtTHD0XGv7QrBV8Lt4TuU6Udper0ZmPwxTHjhhmzbr?=
 =?us-ascii?Q?DmpGqvVC8u1DB7XE4P60zA5I5h0/gXk8mLfjJE4MF9f8V5JRR9dEkVoB/xol?=
 =?us-ascii?Q?qw7S+WFnE/dYAyJZ1MKdcSoEy4ml8Tt7m+J4vGYbRZeSpXJaKD3P7ihAA8yn?=
 =?us-ascii?Q?fpA/VmHkABGkdzDMnwvVcC4X7HblU4XnWPkGMsLrFnAtv4xPxShn+75qm3EL?=
 =?us-ascii?Q?xzAo/uc7IsYrBa7jw3rlwwIYdZxVx/tRrRciaezAlcP2t/tnay8NX5GmEXq5?=
 =?us-ascii?Q?JSJetkBkVkKy1R4397HdjZrnJKQ05QfJ+AOvBS7EQxotPmMQlTo/lhw+oakw?=
 =?us-ascii?Q?1ECk3Nmo/GoPqATelTfptgBtUNVm4WwfwgbEyLqMgYO4JqTi4/Z9P9cOdv6B?=
 =?us-ascii?Q?NUDeJx43JKcJgrsocXMGkjsQ6RAa1cOEbBVGlVtSeIcwN3Sx5JJcbjCyKn5r?=
 =?us-ascii?Q?wZ22LhHtf5fyMl2Rx+xvD+MmD9SNObzz+ZQfv+cpAtVHDy0w00SLlMkYjznI?=
 =?us-ascii?Q?CpH5bqX8G7415Hgoe5rwDIqCM1TaIn/bzjDkGXxdkZDd/uiws5oA3ABpbZ3x?=
 =?us-ascii?Q?O0x/hy3fH23ote2U3vhIGqduRW7Gn74TLasdm5uz7VOrp4ibwkQVsFhkIrf9?=
 =?us-ascii?Q?J0RYlRhZrq/ojvgNPjrT26GWWDcdQmBIuwwBLboQ29xVFR15QgKVqZY+CoQ9?=
 =?us-ascii?Q?ljVM60Q1VXrdJ81uAFrbpEqSYKbiM462vBBU2FodlvN1VymACC7lf9YpKg5W?=
 =?us-ascii?Q?3ows0DLobAE2wSgcTS7/t7NYnfz/0e5ZzkObgiNSLn9hm0RR2nazARZ67yJ1?=
 =?us-ascii?Q?SCE0rmfxwRRi7T68ETn0UBWkVwC+Y72sn/hzFlE9GjBrGRfaFx08UOS/qaLQ?=
 =?us-ascii?Q?+0z3CdBSw4sm9ti1cGumSPOdSNiQYyHH/aqFHvGbmgJ77HP9rSd+JemXZgwY?=
 =?us-ascii?Q?tUSU7t3MQZYiY+kwSLAuSrPvIzSKbhYKRgriumDvwns+BiCwZ4HnKNiCx+K3?=
 =?us-ascii?Q?I0VN6HKb8w=3D=3D?=
X-Exchange-RoutingPolicyChecked: P4d0jCuNcAFLsU1Lt5Hcfgwx5py3q/i+yCXNpq6svy/RdrLcPIOYieOCV8aQI/QNWlaWaiOmu5v/h9L9xLmQsE02NY8PhVnwGTCfxWOmuurm3ARpGTHLUApNAgVW73sO1tUpIjk9HxzYamwRtbAjbL+dX6UUCdQ8axbKuBqkBFzCLyOcp6ECyc8Q1M9QhEVE+hq37PBMR55/WoXos3LGcw6htV90AJMykEL9toOAloMq6/WgnDYdJH5+aXpkI5p99MVXyPRDLZk1I4zdRPPGn8QDsGd3QlXLVCzekOj1rg9TjVKseu2/Am+DAOpsTLkr8ygQIca/naLyARkD/wiWYw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d51a9ac-7995-4270-f127-08df546390d5
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:11:11.9907
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nhy8OsatkFsnR3D4uK2LF7obppe/JVnpR6vZxh9V9pyG9xMQn6RVbUv4dSnFLlb+QRx+BgPym2AsVScmLP/b6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4658
X-OriginatorOrg: intel.com

On Sat, Dec 05, 2026 at 08:27:48AM +0800, Edgecombe, Rick P wrote:
>> Redefine 'struct seamldr_params' as a 16-page structure. 
>> 
>
>Question enters head "why 16"

I will drop the number there and just say:

  Redefine 'struct seamldr_params' as a multi-page structure.

>> +/*
>> + * The number of pages in 'struct seamldr_params'. The value is arbitrary
>> + * and can be increased to fit larger modules.
>> + */
>> +#define SEAMLDR_PARAMS_NR_PAGES		16
>> +
>> +#define SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE	495
>> +#define SEAMLDR_NR_PA_ENTRIES_CHAINED_PAGE	(PAGE_SIZE / sizeof(u64) - 1)
>> +
>> +/*
>> + * The number of module page addresses that 'struct seamldr_params' can
>> + * hold. Its first page holds fewer addresses than each of the chained
>> + * pages.
>> + */
>> +#define SEAMLDR_MAX_NR_MODULE_PAGES \
>> +	(SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE + \
>> +	 (SEAMLDR_PARAMS_NR_PAGES - 1) * SEAMLDR_NR_PA_ENTRIES_CHAINED_PAGE)
>
>This is a bit unwieldly. And it's only used once. Meanwhile
>(SEAMLDR_PARAMS_NR_PAGES - 1) is used twice and doesn't get it's own define. How
>about:
>SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE 495
>SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE  511
>
>SEAMLDR_PARAMS_TAIL_PAGES 15
>
>#define SEAMLDR_MAX_NR_MODULE_PAGES 	SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE + \
>					(SEAMLDR_PARAMS_TAIL_PAGES *
>SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE)

This looks good to me.

I defined the total number of pages rather than the number of tail
pages because the changelog refers to the total a few times. So I
would like to keep it and derive the number of tail pages from it:

#define SEAMLDR_PARAMS_NR_PAGES		16
#define SEAMLDR_PARAMS_TAIL_PAGES	(SEAMLDR_PARAMS_NR_PAGES - 1)


>>  	u64	module_nr_pages;
>> -	u64	module_pages_pa_list[SEAMLDR_MAX_NR_MODULE_PAGES];
>> +	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE];
>> +	u64	next_pa; /* Points to chained_pages[0]. */
>> +	struct {
>> +		u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_CHAINED_PAGE];
>> +		u64	next_pa; /* Points to the next chained page. */
>> +	} chained_pages[SEAMLDR_PARAMS_NR_PAGES - 1];
>
>I thought we discussed making this a separate struct. Can be simpler like:
>
>struct seamldr_tail_page {
>	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE];
>	u64	next_pa; /* Points to the next chained page. */
>}
>
>struct seamldr_head_page {
>	u32	version;
>	u32	scenario;
>	u64	sigstruct_pages_pa_list[SEAMLDR_MAX_NR_SIG_PAGES];
>	u8	reserved[104];
>	u64	module_nr_pages;
>	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE];
>	u64	next_pa; /* Points to chained_pages[0]. */
>	struct seamldr_tail_page tails[SEAMLDR_PARAMS_TAIL_PAGES];
>} __packed;

Will do. I would keep the name 'struct seamldr_params' for the
structure though. "seamldr_head_page" sounds like it does not include
the tail pages, but it does.

>> +	/* Fill in the chained pages. */
>> +	for (i = 0; i < ARRAY_SIZE(params->chained_pages); i++) {
>> +		u64 *list = params->chained_pages[i].module_pages_pa_list;
>> +
>> +		nr = min(mod_nr_pages, SEAMLDR_NR_PA_ENTRIES_CHAINED_PAGE);
>> +		/* All module pages have been processed. */
>> +		if (nr == 0)
>> +			break;
>> +
>> +		/* Point the previous page to this one. */
>
>"Point the previous page to this one" but it reads like
>"next" = what looks like cur
>
>Looks like the opposite. I think it needs better names.

[...]

>
>> +		*next_pa = __pa(&params->chained_pages[i]);
>> +		next_pa  = &params->chained_pages[i].next_pa;
>> +
>> +		populate_pa_list(list, mod, nr);
>> +		mod		+= nr * PAGE_SIZE;
>> +		mod_nr_pages	-= nr;
>
>I feel like this should be more obvious looking code for the simple thing it is
>doing, but no ideas are jumping out at me. Did you play with it much?

I tried to chain all pages in a separate function:

/*
 * Chain the pages of @params together. Always chain all the pages,
 * even if some of them hold no module page addresses. P-SEAMLDR
 * reads only the module page addresses it needs and ignores all the
 * rest.
 */
static void chain_seamldr_params_pages(struct seamldr_params *params)
{
	int i;

	params->next_pa = __pa(&params->tails[0]);

	for (i = 0; i < SEAMLDR_PARAMS_TAIL_PAGES - 1; i++)
		params->tails[i].next_pa = __pa(&params->tails[i + 1]);
}

Then populate_module_pa_list() becomes:

static void populate_module_pa_list(struct seamldr_params *params,
				    const u8 *mod, u32 mod_nr_pages)
{
	u32 nr;
	int i;

	chain_seamldr_params_pages(params);

	nr = min(mod_nr_pages, SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE);
	populate_pa_list(params->module_pages_pa_list, mod, nr);
	mod		+= nr * PAGE_SIZE;
	mod_nr_pages	-= nr;

	for (i = 0; mod_nr_pages && i < SEAMLDR_PARAMS_TAIL_PAGES; i++) {
		struct seamldr_tail_page *tail = &params->tails[i];

		nr = min(mod_nr_pages, SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE);
		populate_pa_list(tail->module_pages_pa_list, mod, nr);
		mod		+= nr * PAGE_SIZE;
		mod_nr_pages	-= nr;
	}
}

I did not go with it because it relies on undocumented P-SEAMLDR
behavior, which is that an old P-SEAMLDR is not bothered by a non-zero
last entry in the first page when the module has 495 pages or fewer.
So the choice was between simpler code with a comment that explains
why it is safe, and slightly more complex code. I chose the latter.

Given the confusion over the "next_pa" naming above, chaining all the
pages up front may be the better tradeoff. What do you think?

Also, the first page and the tail pages are filled in by almost the
same code. I was tempted to merge them. The idea is to pass the list
size to populate_pa_list() and make it return the number of entries
it filled in. Then the code would be:

	filled = populate_pa_list(params->module_pages_pa_list,
				  SEAMLDR_NR_PA_ENTRIES_FIRST_PAGE,
				  mod, mod_nr_pages);

	for (i = 0; filled < mod_nr_pages; i++)
		filled += populate_pa_list(params->tails[i].module_pages_pa_list,
					   SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE,
					   &mod[filled * PAGE_SIZE],
					   mod_nr_pages - filled);

I rejected this because it needs populate_pa_list() to be reworked
first, and that rework costs more than the duplication it removes.
