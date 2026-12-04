Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408513;
	b=gVuhzepAMKtQD/wIP3inGkMmye+B6BWs/cI/dzARFE2Ij1Di4fS6sDc3b56UXPNwruZ3
	 YYGuI2seLZWRSO3ysORYtNvr7gRwCx6PwD3QeLM98q2Su32vrC3BJkqtf9c8GkwSu6ey+
	 40YL1BE8oHKOyoveGs8ezTj75Hp77jxhQHxe4TpL6CwRqVLqME8OI07rC+SGMHzlFhlaH
	 c8Siumc0gmUs3q1A/MVbmxoFDkEGzaQy3MNTO3dT5pIcmbTYcqnIgreKm2Qw5ECO38FZv
	 eSNZi0L5dIp8ahoX2IC2z044HP/DbqhC1iE/MaZTUh7vDo0eLmf2c0p6Rb9Zy7Kf+0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=xy7gIlIo5Aj3tMkWcZGh37MAGXXyxcy8/Hkvca0ajTw=;
	b=yNZztgBEkjiU8qK30FK6ycoJuuqOTRbrOsVDWyAanTxYmsAjz7CoTUuzUtZuPhpEvnZ0
	 GAx9GJCncQFzC5C2RMnHMsWtD9sfNU33ANy7kjjt3Z6FlHa5AVJ08ogkK9O7kYERa8KOU
	 igUP7Rd3PbqR54pgk6qShypXHEHhxILXBLL18FbB5zYZw+q0eC8p95/iju5ilQ5IWvVF6
	 0RPAxbF+xWbuKGMt8+0/y1CGvU6dZ0EKIbR06XVR8Ujh6AwFbxIZW6VS//9PO1VGg6O0e
	 CynN9ZvBhUdPItK3u5pj2XwweRSiOyWVIcvbGERXhKv+0Gw3L7RpFBsvZwCHx1Xs7Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ezPFXBwF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC202606A32C;
	Fri,  4 Dec 2026 18:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC202606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ezPFXBwF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408513; x=1827944513;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=xy7gIlIo5Aj3tMkWcZGh37MAGXXyxcy8/Hkvca0ajTw=;
  b=ezPFXBwF5D488OBH/TxtaboJB+10kzUoyFYqKAupEAMSYU+/1RXIq6zF
   TDoKqy6j3kvlPbPfsxlbZjoBLg7fotGXgli5JB3W2ZtrQiNVS4zk9UpjZ
   kI8SWrl7Iw5yhooSus5vafMuPor1EXQbpUiQtnD0UEbJc+mUWiz1j/QLi
   AaUucKuJf4khgvY0fbv+zA2aIubh+Kc8PsyubZN5N0+0AMXwxY80BIuj+
   MuYLsK2F0AVh0Qs/OrcXMSbbu6lZU9PDbQ2OXcRbcrMgLZqdB11ombC0/
   nAtW5yhNfyl2tZkCuHBnmh518CznJl0r//2F7o9S6ZvZAuMgeOf1tW4/V
   A==;
X-CSE-ConnectionGUID: iK+4p8i8QIeOB6mDq5o+6g==
X-CSE-MsgGUID: uAvao4D5RlaSNLR3bletPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5444795"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5444795"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:53 -0800
X-CSE-ConnectionGUID: OJLxNtdQToq2Mi+WP41Bfg==
X-CSE-MsgGUID: 7p8L4ucESGWoAgaZkr+8OA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14161056"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:21:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:51 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:21:51 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:21:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RUfzNDkbjogB/QqAgMjALPfs/Omtcj29rZnhTBNHC1JrbXW5SXApKpTwZeDBP05kW/MWR/O1ZRxDzE1pFdW2c/PZoY46GkkRDhTEexpjhiYtQ1z7BDLM0l17Z3YrBVQ69nOIP91PwbVsfEHJprAYbM4VY7g6sypqJbAlTiQPuLsCv8ErcNdL8K1A9Fu1O8FpHqckkiSypSnU9nm/NbDxdomSRkIBhCfN33V1+CepXydz2osfKEdJTMnvtI6eZiiifZXJPCQfoIQnEhRYm6BWhziqnDLqZKKcAAzpgIQGbxh4BQmpbwc75l6sM/NrInp3yQEP4m2+VvsoB+HrdcVE4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xy7gIlIo5Aj3tMkWcZGh37MAGXXyxcy8/Hkvca0ajTw=;
 b=wsXoXYt6MHihzMDfhokjA+pCK0ODLBwS+RKPzvPLJB6ZrVr5CqAiNB+PMZh/QORn4JLu26abBiQzK4OCfqyejMJaLOtiRzIhRtbVtzsG3VJRfXk/iBqD+TmPLsf/tvOmOkjJ4JBzzVPhyPXgFEYujSQiIi0hvZX76vZbGoZvjbE030AJRY0PTF0SWEMVuNox05Hq4DVj4VP1eG334PqEdqE5Q2jD/1u1bYiZvpFPLrfvTfWLMCYZHiNmmESH0t5xu4o3hUeFQVGLXGpiV8wbAGbXaAEawYRRA3kcWCtCT2uyPviTvg7UpvXc1IERx+mQ79gyvBoP0coo7gy7qwQ4/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by SJ2PR11MB8345.namprd11.prod.outlook.com
 (2603:10b6:a03:53c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:21:45 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:21:45 +0000
From: Peter Fang <peter.fang@intel.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>, <linux-kernel@vger.kernel.org>,
	<linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>, Xu Yilun
	<yilun.xu@linux.intel.com>, Jason Gunthorpe <jgg@nvidia.com>, Tony Lindgren
	<tony.lindgren@linux.intel.com>, Chao Gao <chao.gao@intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>, Peter Fang
	<peter.fang@intel.com>
Subject: [PATCH v3 3/8] KVM: TDX: Require at least one quoting session and thread per CPU
Date: Fri,  4 Dec 2026 10:18:24 -0800
Message-ID: <20261204182022.324230-4-peter.fang@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204182022.324230-1-peter.fang@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0236.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::31) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|SJ2PR11MB8345:EE_
X-MS-Office365-Filtering-Correlation-Id: 45a9ba93-dc1b-4c73-afd8-08df52337406
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: aLBdWBmNwD2Pp01vKl+wprpZ7ovnVjkPoHWB6YSv1z7ibKsDSyT7I+Iprqi6Yp7hSDMuvXdeIkYGZFZnUIpgLd79DggI6lKKMa67dSxhRO7zBMAPTNvJEBYvMMrr8ksgQ5ao4Ju0qHpGbS/fn2oYZnOaijCA5p/Rh36/c/Nucr12S7a3VYcKk6IEif5EIRktWBed2u02d0Xs0LC4ELW1rtkYUIDuox7jqrGZilhcoWI+2AIqBtotQ7kMG2bejYkp6PKkd1Z/SGaZfe+2MMRu1TEdt+oLp2JK90RGjI5gJfgQqo7f2T0/KH7c3NhxCDanByz33NBuFPpRPx54Jw+AvlhBTNX23d9snaY/VRI7mgYxs16C03YuYH5SxkKhgPU4ymblWOB93RSkYpE00+pzv8UMvaiXk9H2hrubOXhbmAkV7h7icK2+jmC6RHlQkzOMuBfoIW9IWVRQDomXKI4CvrqVJ/ZuOy9bGuQQzarUALE5x5slStFXmadpyFjVD/9vEbX0QOEoso8mjraiNTE/OpFdcO6sDd/4cLrMS4XrVdXXNSmOEN+52gPxIIuN8wjrEjmK3bc78GAzWLgbiYxu0nbTu+8PzzMzCwMAvnmWXkjTZnU056GvSBMeQLB4iunf
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?k6te1qbkXWYOHIi61Ua16/xTaDJOGTCTFCu1OuuM/X9ESIc8FFwRzpEIFiOz?=
 =?us-ascii?Q?1xZAIHIW/8L1HAJYEhmm2ELmsxPpI9uQLymOKrEuxSzYBaQvXtex8Uff3m4m?=
 =?us-ascii?Q?vPR8HZXLlK45OpDh0dRyjj908ojpzvFLK/Dbphyr7lntGmhKOlXm0oExLz+v?=
 =?us-ascii?Q?rhVHVYvefFarf6A3X5PDIXlvzQNuppeeezt3X4mJBwTkwmbkujmg1/4U8eMY?=
 =?us-ascii?Q?aaErTgmjMoSqZO+IG3lDpl/89h0FYGfarqt16HKKs5V/3X21nyw5EJlqjSGe?=
 =?us-ascii?Q?0yBEif2ZfjJaXvWkLza55SEDqqC2XHlMuw9RSuo+yIDzo3difXgPycOQK+WK?=
 =?us-ascii?Q?kZeAjQvpwTqXHkP1h5b2+T49ggHHlKOkvaUePL5v0yP8UnTcgSmE6bp3hPsY?=
 =?us-ascii?Q?HJ03p45vR1Dxeuq8YZi0/xF9DPPSz+0icTfse4PZfWrnJZYJkQRrewISq7U/?=
 =?us-ascii?Q?xfCTj28FwO+gG4cNGulsYCyVopYPsA099Www3U6lR3eMwG9ZeDoZPmuvdUYu?=
 =?us-ascii?Q?5gDUP6TXBP6o+IlAU0QcP3X3fhqhdxrkRa9cUUA60OttfQluFwRd8N5KnwHI?=
 =?us-ascii?Q?SAUYxggBTUbZEXTUiaIh29SImp3POdrJkXAa6bsog9/yXJw7NxwJjGDdcTWl?=
 =?us-ascii?Q?8O/GW+0rP6N37Bl0V8SSqTnv23xwqf87VdF+j3nWb36EEk4/StiaEII6EQEq?=
 =?us-ascii?Q?suuiqcu9hpSPW3jclePnMmKQBGf6WTBcIDrHNAp13dyaAXo3h30J20p787mk?=
 =?us-ascii?Q?2NBZe4eTDGFEz+nhIZ8Qrxdm32g1imWkNQq/q2uz8MMO71qssn/JdZndYghG?=
 =?us-ascii?Q?4NrXmee34kyp6HWz+1iZj2sivr++6ypmmA7WEBqFIZOVVbUEd5QuZQI6hmlD?=
 =?us-ascii?Q?bCsIH4yXOydf+WUJ2uCeIrCrPXBXbFn7L0PeueJproew0VfQN78evjvJT2Ph?=
 =?us-ascii?Q?xmzQhF2ZCqxYi28BSQAzrTxMZTxogR/VqJUYRAeAU5S0IOYvc8vqLyVqN8Ml?=
 =?us-ascii?Q?8VWGP6DpJeqC1jR50a3bj0urGjKRHO6nx9RkUZ7Kh5Lwno6uiAeYhUNCqgPI?=
 =?us-ascii?Q?AhgmPcFw9jY4BaCO6PojmyCaSz6VWQ0zME1CZsg8R5kbjllkDHtRSa9qXw2M?=
 =?us-ascii?Q?PbLEeXyngj678hQ+7+7GW20QoG4qafrSi8vebqF/MvimCuTxT0rgMowdvIrZ?=
 =?us-ascii?Q?/5q8OGbGT9yEdIMn7K7tSHr2cF+rzCugnm8PAvPImwGU/5O0s97fxat4zZXF?=
 =?us-ascii?Q?KUIcFW6tI0UzkJ100FD/lVws0L0OHqhU33B9Iewe1fMnDPhxm6FwXBYH8qkq?=
 =?us-ascii?Q?afx7bTnuXrs+JvNjH8YSfZJy3bfVY3CXMVamkGu6rgz/UjpfOb+6IGpMEY4d?=
 =?us-ascii?Q?MOPtSCM6T+oT2q09Cg+bw98QRayXXK/mGtvjxTk1m3+0p0+dNT0GYo3VC54S?=
 =?us-ascii?Q?lLki88Lm81Pko8JndyDltPaRdSDp0fEOx7CrqIlrdd9rUzZc0TxrpkNvOufp?=
 =?us-ascii?Q?w95uHZ1OaMqNdOoPWIhzAuwBKlE19qiStnRfvg0AmQpvbCvAcx7y8dlCsxUW?=
 =?us-ascii?Q?xXqElz3gy5IGT9NOwLxTklYA/X7W3rzwUCAuJTFSQ7V0GPEvOeGKT4Q36EXr?=
 =?us-ascii?Q?Moab6p4cY4JA+9ePopGCM7SAkYnXfyAovzpl855WzUcdJCLAGQ0FuoCfBZLm?=
 =?us-ascii?Q?GV97j2nH/xzCnWwzhbXGvbygVPK1cezPt6ZDZbY84a5JLRpzxpkvUJYMtA1i?=
 =?us-ascii?Q?+NcKShKU/w=3D=3D?=
X-Exchange-RoutingPolicyChecked: U1rmmKTCTkAZGQVhpljx159JnM/kTuIN/ITnpRrX7WjmegcSnMs03ANM8H2yGdfzyvrDwPVrZZokiAkxxI2kvmQEoYpwjg/wDPLDpcojp6ZYPsPZyag29XMy3XdlqrLIB8rA3r/xSKw2rBtayIG573bBIL9/9mCpeCZpecHvy5M/KlfR3KMrJPE5xMQL1iA7sXbphTswfig6UyjAunHJAcRPwgKxFhLfuYreLmN0KRSGtQiSW3hyYVlNEO4Kka660gUJXT6WxAFOylkmofF79Z/zScQ86ORubpojTUSyPOwG99WJq5jTxCHUXGXnvWhWm3s7DQzZhpMhO68uCTnfBw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 45a9ba93-dc1b-4c73-afd8-08df52337406
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:21:45.4393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4BKY9zCP81r3HLxXut3x4Dw4lz9y9vHeQ6INfgT18kMpBOS1w4Fxd/LamgJi80FI2nUxhbTliUXDTw7u2i27+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8345
X-OriginatorOrg: intel.com

When the TDX-Module supports quoting, disable TDX if there are not
enough quoting sessions or threads for the whole system. This avoids
cross-TD contention for quoting resources in the normal setup, where TDs
aren't oversubscribed [1].

Quote generation is a long-running operation in the TDX-Module, and the
quoting sessions and threads come from a fixed system-wide pool shared
by all TDs. Inside the module, a session stores a Quote request's state,
and a thread runs the request on a logical CPU. Not having enough
quoting resources creates a noisy-neighbor problem, where a TD's Quote
request could fail or wait indefinitely just because other TDs are also
getting their Quotes. Oversubscribing TDs, i.e. more TDs than there are
logical CPUs, is less typical, so only require enough quoting resources
for the normal setup.

Expect one Quote request per TD at a time, and guarantee that:

  - When TDs aren't oversubscribed, there is always a free session for a
    Quote request.
  - A quoting thread can always be scheduled on any available CPU.

Each quoting session and thread currently needs roughly 40KB of
pre-allocated TDX-Module memory. This adds up to tens of megabytes on a
large system with more than 1024 logical CPUs [2].

Since a platform with TDX enabled doesn't support CPU hotplug, use
num_present_cpus() for the number of logical CPUs.

Signed-off-by: Peter Fang <peter.fang@intel.com>
Link: https://lore.kernel.org/all/arRXqpG_4hCrhQLM@intel.com/ # [1]
Link: https://lore.kernel.org/all/DS4PPFA84FA90FC58F88D79B0EF19B34596E7832@DS4PPFA84FA90FC.namprd11.prod.outlook.com/ # [2]
---
v3:
 - New patch.
---
 arch/x86/kvm/vmx/tdx.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/x86/kvm/vmx/tdx.c b/arch/x86/kvm/vmx/tdx.c
index 8a593159c9b7c..4ccb41f002dff 100644
--- a/arch/x86/kvm/vmx/tdx.c
+++ b/arch/x86/kvm/vmx/tdx.c
@@ -3435,6 +3435,8 @@ void tdx_hardware_unsetup(void)
 static int __init __tdx_hardware_setup(void)
 {
 	const struct tdx_sys_info_td_conf *td_conf;
+	u16 quoting_sessions, quoting_threads;
+	u32 quoting_max_size;
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(tdx_uret_msrs); i++) {
@@ -3500,6 +3502,26 @@ static int __init __tdx_hardware_setup(void)
 		return -EINVAL;
 	}
 
+	/*
+	 * KVM only allows one quoting session per TD. Make sure a free session
+	 * is always available as long as there is no oversubscription of TDs,
+	 * i.e. no more TDs than logical CPUs, and that a quoting thread can
+	 * always be scheduled on any logical CPU.
+	 */
+	if (tdx_quoting_enabled(&quoting_max_size, &quoting_sessions,
+				&quoting_threads)) {
+		if (quoting_sessions < num_present_cpus()) {
+			pr_err("Disable TDX: QUOTING_NUM_SESSIONS (%u) smaller than number of logical CPUs (%u).\n",
+			       quoting_sessions, num_present_cpus());
+			return -EINVAL;
+		}
+		if (quoting_threads < num_present_cpus()) {
+			pr_err("Disable TDX: QUOTING_NUM_THREADS (%u) smaller than number of logical CPUs (%u).\n",
+			       quoting_threads, num_present_cpus());
+			return -EINVAL;
+		}
+	}
+
 	if (misc_cg_set_capacity(MISC_CG_RES_TDX, tdx_get_nr_guest_keyids()))
 		return -EINVAL;
 
-- 
2.53.0

