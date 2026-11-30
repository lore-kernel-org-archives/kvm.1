Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038873;
	b=wA6JKNCu0jL484Ujs4G5Q/EzmhUarWMNDj0xTu4I9gYnfc43URhjO3SPM9MFxe7vnQBc
	 ztmk/IzSsvDLMrS7GnhJ1FPS5wguMu/cixsB+M05beAtTh8Xe+bykuycT1QjrkrVKhaK7
	 xDX+RYdTEAV24PQE9DDk4nnuqw8qB8mpeps+zt/rjjjL39CgZz5NbWrc9SSNe2V9pkaHl
	 xwzr8tamDzDtAZOha0SltYEeJ6/yn8eze8SKUXDP4LOA2KZNzxGlx2VPqLEOvIHA5kZAL
	 /T5yJJIvyVSBD6122D3HWSZ9jzfKPSPf3Wrdr1wK4cWHE9TsQHB4AbEuP5rVmpW4DYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038873;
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
	bh=Li0ELThyBNDk8x7QLI/ij5eGihcuRFl1byjJpFfj67w=;
	b=jD2KSbGJcEfAN3WhuJEwnPG9QOFxbVVPfiKGaicNh3J9+qSUeJ3ov0c8Dd8XbJ3HYUpG
	 nwp1G1h4lii4AgflqXORa1SSknjvdtp4whmHQvsNh4xWdWTpcDDHANZl5TtyLL5TDSbju
	 rbH/Jo6G9BqZFZcwpfXlLfprEdmVaGY86LO4JAaSUAlRr4bPi74Da2eh42RrJhTM46L6z
	 60klqbKKT7Y62HTx/ThTEq6+a+1rgRKX3UA42CGYWy76bvp2xU/XAw5erhFf/89Oqd/eg
	 7Wq9IBu02ddTX5Npd0ZzXJ+4+fyIud0ohupvo+cDsThwoOYbexAZY7i7dNrPioa+WgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZTcwULW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D984606A320;
	Mon, 30 Nov 2026 11:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D984606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZTcwULW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038872; x=1827574872;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Li0ELThyBNDk8x7QLI/ij5eGihcuRFl1byjJpFfj67w=;
  b=kZTcwULWFVTaSkkqtobjx3xfnjmJql8Lcu1tzE/aI//mCLt21cf0pqKU
   7IZvL4eatQbsjmTNwWm9RR0Ul72no4/LJK85jf4JYnuvLffx+CvD2OyQ1
   MCfnXYyqTsI9qBXozJTbu018W9ymTGFm/GfAlmcxd1Fkv7aWRWhJ0QR1e
   n8i2rlNFKVFG7652K12do8LviWNgtJvdI7iYCv4Rcw+KazQuMATnYXQY8
   VMJtZgQAqEdmwwE3mwYUpbVMgFLlr9UPYSrPHtRBRpzqeiGg2xbCZrH4z
   wioC2plXFkSq4KOSWOM5ylwjif4+N3+9dsLo9ZRElooVy8aufxHOOufsP
   w==;
X-CSE-ConnectionGUID: u/TL3Zy/Q3GlXJXAFNFs1A==
X-CSE-MsgGUID: DG8SUHr/TgO1F4seLsmKcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4961545"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4961545"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:41:12 -0800
X-CSE-ConnectionGUID: +qpttxzERJCKOfyHzzbWkQ==
X-CSE-MsgGUID: +MUA+J82STG+zCtnU8lm6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12943030"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:41:12 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:41:11 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 03:41:11 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.11) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:41:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iw3I8oAMzn9ScJr2HZEPru8uCdFb/8+ydmVaQDy589oKqgFcZa6VER9fvr3uAK3POlxLAEHMjnsxKqcew7LpmMEMI173vlQssXsBTUM4dnTssU1ilSA0mZIsOurPL0hjXRiK/OM+ud0g9vhvo3eFqfqRW5GFS9XiYferFwUPaJF6ND+dMPay+AyZKEhTkNFRm1RZ1L6ipvGt8gYvXuFpMmoqyW9Jkntk3lvZuHrrBffeP12sdGWMBUaEqPMVAAkQXvLxCGZUC5zoB0XbsS8nfXOYcKt+SKPLkdlGL+qfNBox76fCDVlJwy1HZeJWLqlHbFT31lhpp2jnsMAixuyEbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Li0ELThyBNDk8x7QLI/ij5eGihcuRFl1byjJpFfj67w=;
 b=KDdAyhzqynq8wbjVjxwyKZ3o9AjH5+tONU76HG/MBzapaR++dQZCb+FzD3XNa+ogoEZ/1pLYVF7xSujDZeSVuEehVP3CKR3i5ACGnNzZCfx7d3aYuK5Pz6plD4YacqzQDdYaE9SbEwZRPbmCvFlTwvzmJjaVVsXk42RzXs2DIG2O8+z66vf+i+z/JlDW4dqK4x9MN/9HFE2kCik5FTz+Fm8QnIvLVFUMyfESJLUSY8zF5FgBtIlTXvKrU15SGjS9ztz8n1st2ogoPqhhkyNPpoIz4lM+zBT2NjvL8DLInkD0twud7vk8HoxQQiBPywGHXcdppoYoApD0fI+fwS2A1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by SA3PR11MB318319.namprd11.prod.outlook.com (2603:10b6:806:588::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:41:03 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:41:02 +0000
Date: Mon, 30 Nov 2026 19:40:50 +0800
From: Chao Gao <chao.gao@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Xu, Yilun" <yilun.xu@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>, "Peng,
 Chao P" <chao.p.peng@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
	"x86@kernel.org" <x86@kernel.org>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Tian, Kevin" <kevin.tian@intel.com>,
	"tglx@kernel.org" <tglx@kernel.org>, "kas@kernel.org" <kas@kernel.org>
Subject: Re: [RFC PATCH 2/7] coco/tdx-host: Establish an SPDM session with
 the device
Message-ID: <aw1gwuu8pTf8qpjX@intel.com>
References: <20261116111037.3478844-1-chao.gao@intel.com>
 <20261116111037.3478844-3-chao.gao@intel.com>
 <ac7befe5081a489172d87402e55355852a9e62ac.camel@intel.com>
 <awWKRJQ3_rIgxJVC@intel.com>
 <30852ad50fb3085de04145342aaf1caf145488fe.camel@intel.com>
 <awqd+kqYabFX3xO7@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awqd+kqYabFX3xO7@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: SG2P153CA0041.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::10)
 To IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|SA3PR11MB318319:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b282f75-d162-4df2-c892-08df4ed6cfe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: dbw44ZeR5qUORO33wlmpK8nO4VPVqA596gDvF+0AwnSxhmNeol2GqfL0vIlkOWdNhagusgbHTBpAfuEcivzmW7yp39tWH4qaBrjPcIitMNFgjI7RcOl/mMDbeylNpIaZs3SlTxaBbkHfjVLToow3xxl+W1PLVnbDuVWOJ915MpK3ZxV1w5bAiyQr+OXBs3gP7Sutud9ywPuuqglgK6TnQqRysY/dU2KzukYp6o53LzEPf4ja9d3NhOLHksX7d6iTKjRWAGkffIV1vMVmcueajFh4CECTTpAQ5KaFu/+JBJX+yN9kCdYrqDT+0uWcYTlVHGEZif2MbnUc0NvL5+emOSxyrK+Wc0N5awTf/4Q5tTs4aAu9zLzdwnqd2czpppPsFqRAD85ch4MJ+KXyiK1102GpayKtWHN84mWEavgtAa7YeYsn4mf4vTQlRjJ/upqQqBbGX72PRgleVxLj46pxPlF28BNBxfALN7WIYhjxcR1PSEaAZN6z9o+fjMaX3qxd7MZ4Zri5Cw5J7tAEhbGbYAiHao2AKelzwhZEUm4lynwLcj4bpjwynBKIQG85wM7E2YeIKmti0XVp+6kbxTuD7h25biCZ2lZri4hqSjgYsQs0S61P9uUbh3KH643XoqLD
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KA9I21afnOXpHNUYCyTzKIpRR74p9ji2RDDKMbr53kv7I7nmIAqijFSy8Wcp?=
 =?us-ascii?Q?ULSWjphT+ztsa5KwRWYfMEWZfLrPUONWy+7vq7UVC4c5vukoFhag2f23HxwS?=
 =?us-ascii?Q?RiyVkuJrpdbuaFsyV7jO187SFKvOO/RjojaHfB+BoB/OKbYyDjoc6ELUCU3e?=
 =?us-ascii?Q?704Xb4fJO7IHimxftImGKYVrJrD9aWnYBWoVoJj1O2byMDmseFenEtF6sEJ6?=
 =?us-ascii?Q?NaTwIwYwev0wwxOMuqhlARzNXmI3oj65gQuGZFYexf3lWys1Rrh7f0sYfcC8?=
 =?us-ascii?Q?jAKZK6XRlykmzqBY73XpKeWxUrCuvGVjO8B9X7/2ppfZ80WhJZGHSawwHVJV?=
 =?us-ascii?Q?HhNDXv4pJwxZv91UxMCD4zw1QGmVfB4Rj8xsCCINCr0vrpL9tQAiX3YrZFvq?=
 =?us-ascii?Q?LvZiwicEjNdb3oNzxhy4JwloAvKidJbxwLnXWlfU9aXFLgio5HWLunh6V0BM?=
 =?us-ascii?Q?rHF/xm39xoCNKBpkQYVOIh+tXNQvMzoeR2oWASqjGkGeGY0iWzLM5fKka9ld?=
 =?us-ascii?Q?pBMW4+5IUX5RKZT9fOVepCO/wuB2vJUrQlK6f8Eqg3HyT+kzsITNR0IGyXWU?=
 =?us-ascii?Q?FoSZ4bsB2yy7BpVKSF0lp/5hpGzOcGzra+pg0x3tR/6PMwmp4iX+fW0itF4L?=
 =?us-ascii?Q?47Un1o7aR+J6lJVGhFhkwQ9ld6Bbh6Ok37ZWXUQKf3DC1jURzkShR31L6u1Y?=
 =?us-ascii?Q?fBaOzQpy43zV0fwn/nP32hqrekoeAGYNpkFNEidlqUOTx4cDjCBzIEU7Yfzf?=
 =?us-ascii?Q?4DxKjVOdo9Hh0liM0klpnrJt38awyiGXBZQeD6vCM/njEyBUBKBbzz7KT8hq?=
 =?us-ascii?Q?fs3ZITkX4+iJNb/XG9iWEQEpiG61MiyiFRnlpuGL7G1mUfQ/JB/hqKvfelS5?=
 =?us-ascii?Q?Jg/shiR1oGAsJIdQypHfC+x/vbY0AymKD/WyWNsoA33XLq9igb+JXymJaEZV?=
 =?us-ascii?Q?OLcV1ykFdaBgEyEqRiDYRqol94tCnWL8QFDRVBo7/onHO2K+BvSJ6sAtf6ox?=
 =?us-ascii?Q?8qdWfmf3EfBB7wgVtmBkGzxvJordQ6CDUBY9xqTZelJY+aBd+3wLmBlEVZ4B?=
 =?us-ascii?Q?rQIL48ups3JHokpQfWE6Sdjdfy2oCfVLVKlalAANfxM/7Fchaw6WyTSCkFls?=
 =?us-ascii?Q?ZrP5WpHhc3/840qogVexBukeql/Nwvb1hEUwnYwgKbbW7SrazlGb0TR9DFu5?=
 =?us-ascii?Q?GFon8fUonCb9p8Jpol8u2e1gzPdqbaLe5zkEh107VOgaSd9b0ss3f3j+OGv3?=
 =?us-ascii?Q?MO3WcljuTMG551u4klx4AZpj23EptqD0u73CJSMvLL7lg0aqEWFP7UF8snFo?=
 =?us-ascii?Q?X3HrLpsZstFesdaxgNhLxrMor/RwuKZ8FlYU/5hrcQ9G9YCtEhLNfbplGaVY?=
 =?us-ascii?Q?9b+VXjFTbWcqc36JNhdCwCt4aNooeTj9y/SVmCRrJOwi3LKErfx/y+re+tpP?=
 =?us-ascii?Q?TWskkZ5r9dNgjTChsdmdzorMzU7iijUjOuNvjH6XkNdtYGjz+jmpr7VKeB2G?=
 =?us-ascii?Q?vSazMNcHUIi4gHwtR0BDlcJOlNWN+pFmiixMPIEAjgyf/Brrtz95zce13yEP?=
 =?us-ascii?Q?3jitr1ezgax9kAMLkLO4Q91gIHwThtp5CrV79DCVYtx6GxVAWETTnqrrdVwl?=
 =?us-ascii?Q?U2Xo9hFgfcnoiY511AtKFyA4D2B1EOq1znjSp7yaBuZ9HKiHmIg5TGQ94/6z?=
 =?us-ascii?Q?xYRK/mlv+mKXdZ6XP3TFU5tN01t50QN0yfcea0CVR7fq774jEywQUoBTSTAS?=
 =?us-ascii?Q?eD2lZGqMmQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: bpSviYtr7lAEOWe7TwHoOL5q4Yrp6ivZ8b8I6UidoNz4wHuLd41LYVqSVnDa+E1o26s3vvU+iF/jyQ1LsuDeSXjvPjdXCBvtIu2cUzpzZHx7gpGWAkWHBWpqHuq4LPl9ORJ1OeQG9rfkTjhOvK/KeQHZbTw5DT9sQcb63FJql84p7l8bvAzuLdtm4hAkf1eQVSvOQ0Vgxb/uj6moMcahtBDKZuWd+m7A7IbDFBu+GOlxJjFKB0kjeIgBrkmEoqemkSjKGibTwMkfO1uLDBGN+CfkV1JTMVVV2TQ0nJI4t+0BLJqeFmskRxpQg9cK6NHpyaMPYIM4UQ+iS83Lt/CHpQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b282f75-d162-4df2-c892-08df4ed6cfe2
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:41:02.8817
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XCN93ondZVI6VD73Nn8q1Zc+yZQzscbmsZrO7euPmqs7u/S9u9BYa0NAZbAcDBOAC0pWofrpCv4mG5Sg+nqgnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB318319
X-OriginatorOrg: intel.com

On Sat, Nov 28, 2026 at 05:25:14PM +0800, Xu Yilun wrote:
>> > > > Pass the messages through two pages per device, one for each direction.
>> > > > One pair is enough because PCI/TSM serializes operations on a device.
>> > > 
>> > > This probably needs more explanation.
>
>Though this is not the answer to Rick's concern...

Right, I misread Rick's comment as asking why one pair is enough.

>> I mean there is a buffer for request and a separate buffer for the response.
>> Once the request is sent, why can't the same buffer be used to read back the
>> response? This may be a lack of understanding by me of DOE.
>
>I believe it is possible. The DOE protocol defines serialized
>request/response flow. And the pci_doe() code does so, the entire
>request payload must be sent before receiving any response payload.
>
>I didn't try on real TDX module if tdh_spdm_connect/disconnect/mng can
>work with one buffer, but don't see reason why it can't.

Using the same buffer may work, but I do not think it is worth doing
now. Both pci_doe() and the TDX module's SPDM SEAMCALLs take separate
request and response buffers, and neither says that the two may
overlap. The saving would only be one page per device. And the AMD
implementation and the upcoming Arm series [1] use two buffers as well.

[1]: https://lore.kernel.org/all/20260910140509.868402-4-aneesh.kumar@kernel.org/
