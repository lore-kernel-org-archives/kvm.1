Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819483;
	b=kGiEGisW4h7vn3s4Swxo703rJ0WRIpoylauOlUXlAxEwg9FpBpkuJz1Zv51cIJG4U56v
	 rP9rWBafAbPGHQjTdGdI0hBONg4vuh+NDkh4tbolfEpWhlw7TEs/9Q1ARbzK1HS4XeaET
	 AkkJYx63HZssGDu7M59LKo2ueT/DeHhjuNJ9jGixIUyiBv4YJwVKX8P1PNhDHeeEYaj6F
	 Zm9/nO7EFsOy+x17rzB2hGNiUufLWMYo0eOgzoPo1Tjq6hlKR2YTMdHoeX0iZO0twCyyM
	 i1EWIN+QQl6WkOH4DPGKJUW/SEn+NUXzOj4D5Ptq4X3ElLIP406ZoKD7j8lknDdmVFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819483;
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
	bh=vH92lpmR1bcxzl4/XDiw+9p/biJmNLSOhQfvJfrH/Hk=;
	b=3wgfpHdjtIPD1gNGzog8spAZP/4+5+UamS2s0fOG4LAZQgH9jepVizvOYuL6l6lO0BOa
	 W0D4+mqMOSxcVHlrtbrpfl/DKmmvdeHuXhXFrGU4ddXZp0DFIGsoAW6fJd4dYHSPLZL+a
	 JpE1A2+sGYcVCZKeh8xRHM+twVK/0LM5ujRQefv74fdxIgsUSr7WjDPWEazaczlNDtog+
	 HMnvWUwG+ljUGYwjmgozjxIDeeYdJZByHT/JihrOs23Tgf17ZrHuf2PnSFiRhyl6yfXoz
	 fKvLXDdS6LO3X11t31CXnOlQMLacI0L50kuhGkL+GWcveVeX3qy6PrN05Zqo4QASaEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=najJzJxK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E21E606A32D;
	Wed,  9 Dec 2026 12:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E21E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=najJzJxK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796819483; x=1828355483;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=vH92lpmR1bcxzl4/XDiw+9p/biJmNLSOhQfvJfrH/Hk=;
  b=najJzJxKJEmITacbMhUiZRsCTSVrdr7pdSbGx55Q/qyPKVq2M5UrMYar
   QoSlGd54npY+xhenLfA9fU4teI3S+bGGbGQ+MhiCDNVqs70QIMmFZLh/m
   S20oRY2eiYZudLEGJNzua4y4jiGvUVOw4FUcqkuJ+YyWhaD2S05dK5pFa
   8RrKWYAryCfBRhusFx3XPeecFBS5tpGnEBYjwGcCG6rpIcIJkyB0YV6eE
   jvgg27z2ZKsVEjGGjkBCWu8LjCJnpNiP6jtCxo7DM7Sr8yt9/TI82uv+U
   gH9ZjwifZRpRSEfuwgGIt6RhRjS+awjRheh1+0/FQfGgxrSh6AeMsZ+SM
   w==;
X-CSE-ConnectionGUID: TgouPJ0gTyqGWTYA3U7TPg==
X-CSE-MsgGUID: xt0NM5pSQ4uSXWFxIKkf4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5654976"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5654976"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:31:15 -0800
X-CSE-ConnectionGUID: AOXtejaUSha2TNQgahcEQg==
X-CSE-MsgGUID: VCfRpYi3T8SJYN7aWQdVJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15143875"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:31:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 04:31:13 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 04:31:13 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.53) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 04:31:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mDlaLwLzl6SvdlIl6EslSUZPs0ngRjEqQw+SzxNHxZwc4wkrqW7t457WTixM0E85IvjAaPmUEJ1YrK5XLPcz3jXwdRTdRBsAgJth3v+0bXMGnPixr5DODRlbv8Bd+Ixht/aD/IoNfH9ESG7KMOw2HMRMAUU/yg+rgOjrUL+CJDaEc+rVFTj3jgXlJXsdOc2jjPUtpnZh/JmRh/idi6nL3qgg71cPbyNipS3h53PMb4Sz9lfc1LsGSNzIyhWV4wLPRYs9hAl9ahLhPxIJEa2RxbHEEt16to2G0LSzaHFQRHLlJnbdd44pSGkD7GKsHXL6PAc1D0QeyJKDl3HUISok3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vH92lpmR1bcxzl4/XDiw+9p/biJmNLSOhQfvJfrH/Hk=;
 b=P5Ca9TtF2KuUhzIjLPdslgYG9NE34iloQ6Ub3XohQdAq9IF5KfrXGUjdQ0oSE6tEAKehTpaiQuEIt3XnEzAA77/Q4iFRapZCXWIHbJkaXRIKzUl2/xIqECx2gXisVyB6+Htc8aj045K898+7EVsGmhQYFo6RvYMZemp3nSliSLZ4HFi2Xk/HhOdB5177Ql7h+jKntmEzd+kIOjet5rDQFJgyMK2+J8jpJ0YSFjVt64uEe6MgnpX81p/9oUmK+MM2pE/klD4BPUC6BVLs6dkJctGInirorVTTUAiYFZX9Ga4yVQO40m6+E8OuCR/EXEk7jY//R9lA2jdoZv3mmcdvhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by IA1PR11MB7941.namprd11.prod.outlook.com (2603:10b6:208:3ff::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:31:07 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:31:07 +0000
Date: Wed, 9 Dec 2026 20:30:58 +0800
From: Chao Gao <chao.gao@intel.com>
To: Zihui Guo <youzih27@gmail.com>
CC: Sean Christopherson <seanjc@google.com>, Paolo Bonzini
	<pbonzini@redhat.com>, Binbin Wu <binbin.wu@linux.intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is
 canonical on VM-Enter
Message-ID: <axlKAkcgzn_DZ7El@intel.com>
References: <20261207063522.3605425-1-youzih27@gmail.com>
 <20261207063522.3605425-2-youzih27@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207063522.3605425-2-youzih27@gmail.com>
X-ClientProxiedBy: SI2PR02CA0053.apcprd02.prod.outlook.com
 (2603:1096:4:196::16) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|IA1PR11MB7941:EE_
X-MS-Office365-Filtering-Correlation-Id: 85bd8cba-d326-4ad4-8675-08df55f04c40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|261021135927099003|56012099006|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 6ip37GKYU2EELkEtYLFp2OFgKV1EJ5g5QdBYMSRe+pmKAC3dtTdVjiGSIggBQ4ThBKyiBpPlx/vaiuKWIlsSjzdlGHWUwgE5CzZLlZ6AVFAH/AoqDuvwOYv2qL5NfMUzMeSyVKmpYTVCz2azCJoppaqnM46zFWt2svuLgNRjFK4JdP/STnGbBZYfjZCgNzjV7AvnswO5waoGJhKv7zy9Mam5f2CvRnYGNkVYjhwYkiF6VA2FszZmPJsI6rzwIRvcGquiHP+K6mEVlFVUdSVX2aUSBRHl80z/BZQqkmGugjXLcFERwmijT0TkzUGdV5okZoY1XWh9KaKaApMKw5RF6zzRF34ETT/yJogE7nwdUXN+TRq18OdKDD8rsfU5bpE3HXKJbt32GhBhLdsNgkDnJUA5oqByupb78MGrFM7PhuC4Cnz12w+/Qz8JReQlUaNnyBhCViopuh10KdLsGlFsTcwrN+lkS98+3CUzmY38qEkJ4r+bE3kYwULSMr3XK7t80xUy/Tq0JsqOseLp0B39VKcGCTrdCZpKuPpgU9FvPQZw2JwADH+fKDlrO3dMnH6clX6xkE6welG9P4+x7AN7TDNj5DpKVd9UFWNJCVqh6/Cc0VBiHMsf7rjxZEwfqNVlTRLWSRq4DeSRx0XrMyuBtes0rqBiu9C4B3dtYytKx+0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261021135927099003)(56012099006)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kXS0b+L8+h+dZDhTSojSJk0OTL/OIetdP35e/iyefJiFJiiljBm5nv/nywyp?=
 =?us-ascii?Q?tw2ttt0EkB7oMtjpqtpbO6z8T2G/c6jxeZZN9FKanuEatmr6w7lyd9OxK0NL?=
 =?us-ascii?Q?PoBPfyG+D7F6wpGTL5gZWgjEtAwFT6jt85JPo723gZk00m4+CK8/8DDMky8I?=
 =?us-ascii?Q?ExwR4/jsd2SSsBoPrh2eckP0zeE69lfra3O/LHN2sBRvGUXvrBF+9rHu/qRp?=
 =?us-ascii?Q?XeEEJyZnDshYmNsPR9TFGyEWFhkR1GKC7qujSJnNiu+04xv1F90pF+1w3hBx?=
 =?us-ascii?Q?jFlbO4kitVc3tXhcwevzgMNL/8U+tF/g6MCvSoVJ2fhjrG/9D61hUz+O8ccC?=
 =?us-ascii?Q?ZGGdMlPtooRFPHm7vlWQlhYwsnlfR6U6mRdFG5FaYdkCETeSwG6xOOe8IM/t?=
 =?us-ascii?Q?raP1QOPkzgd7J61PhNUje+r4fQsTRT3M85mmWWTnsyq/XnZ5c36Du26fKo8Z?=
 =?us-ascii?Q?47c6CYfl3cYLmSFIvstCjhWtupDWE0WO+JjarXTnMAp4iOhXC7s0wOH0GbK5?=
 =?us-ascii?Q?2TAUCo0nmlI3hcpMChnNrEhSoZFuvDYxGeCFmtLF5WZNU3YR52VlrQWkX6LN?=
 =?us-ascii?Q?Z++sLBO+7tQObA3q5ClrfzXB8UXsQOZxKxwT1itr5Ajmr0twmRWsNZcRYnOP?=
 =?us-ascii?Q?M1IAmbs+gIgkQ3o5zFvbibGmZdFBC1tHdi03t1gxaa0at+8a0SJy1ZF2nEfF?=
 =?us-ascii?Q?ohxB0uKe1ORc0tBXjvJVhjmZ4JHm2YqbgDTqQjfT4D/2l9CR89mojJCu7EBb?=
 =?us-ascii?Q?FRh31KgD7vWjwNdx+kzf1gIgLKFtT62rYzDprmc9CIxuKRbR1RZ1a/YQwQX/?=
 =?us-ascii?Q?na7rG3VgwoGna7QcInj9qtAbFhETn/ovT8XnjSsUGJnW6MUU0UgyTacq4hWz?=
 =?us-ascii?Q?zgqcx+izgvCwbD+B+Wftvp9CD3Fg5FWQ4peyauSN8bxk6i6lmTUsJlWfH9k/?=
 =?us-ascii?Q?MLTTnMAmFinr0fgyCwzLMnBkvbGWNHDhrisa38b+rrErQ/L/naU1XWWpNHV8?=
 =?us-ascii?Q?8WcAW6nWZYhfJESE4wxg72B5COI8NknXQCfBU1DqbIp5FDjj4Az3ddkEVpO8?=
 =?us-ascii?Q?ZJbnbU64lWX2miiOBjSWF23vjx6sxyyf5qO71DQvX84Zxp1DUvf/BhrGXMJB?=
 =?us-ascii?Q?WyQb43aKjD6rOzx3e4kwp/B2DaJ0bkjyt8gEFwLZ6WqqIHlqDUJnoC9nDzr8?=
 =?us-ascii?Q?W3FZu94IuztN+vbUZ8ilq0xxhdbBt+RWJBWUhnGJVhHqaoQhk/W3+gmeuKtt?=
 =?us-ascii?Q?4Zz0KjepuPsScbCJfq1Bp6TL3LTjExi0+5NgIfnDinHrNvdSzYDffnLpgYlb?=
 =?us-ascii?Q?wSuwxOShq2QTFFEKlwyJCqj6Zrn+WSe6z0p6Y7s3rJSCaD2gBBfOI46Kya0h?=
 =?us-ascii?Q?1ld+CSFw8Dl01cJGqZJ2/xS/8aiamua4UfjOqm/2+LgROoQMvLEY3Wjc0qFE?=
 =?us-ascii?Q?rwInPEJs8E94mVtKd8Ce/EfgA4JI7Qr2e6MduklZzIiUIdBPgXiCM+r+3Zrm?=
 =?us-ascii?Q?gGDYnn4aQOnwRKVaHQRhsctguL61PDRDv2GmnLD77Qj/PE5cFlEchkCewok/?=
 =?us-ascii?Q?mT/QGKlTs5CmSBo7habQsxYRAZCjyep6YGxa4Y10LA3FMBfQHMUuLOUICa5t?=
 =?us-ascii?Q?n+Zktn5D8VMO8hZpwaJ/6O0RhoN49YViX86qjWJOeIA+eY5uMJHYDhEVqeHQ?=
 =?us-ascii?Q?ZK65C0owXNA3OltyFBZIaFQUmHvEfc5KFdLDpSTB2lzPVcpIgS8/zHf2z53t?=
 =?us-ascii?Q?XQ2SeYOasg=3D=3D?=
X-Exchange-RoutingPolicyChecked: o1D29ZJz5RVilO0kgnhLJ05PMLXYLy69fCHIWVdDnBCetNPVsim0+GNWFusHJLOM2rlXrFefCDIYKLNBTzzgj8ageTOrl8N9xEVPj0d62Tm1LT42bPXALU+S9PxHvfrRDTUYIjR7XBfJrIGUGqO8gDXozhfIP1T4v/w3oDAJLAO2dVpN2t+Dix9jH4B8LuaQIUczwatmOCoIrvnrTumgi0B4F5xrT4qvJnWV4SXcjdLC61HK0JE7nkistjuiZ6jtVPDQo6gQ06WV84i0QQdMJl9PkkuR4gXnXJ8OcpO+QYeqsr0nN6daPSQBGQlstUxgxsN8zNxlmJpirD+jXmyqTQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 85bd8cba-d326-4ad4-8675-08df55f04c40
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:31:07.1587
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f3NZ+5LrcU1862WWtMvfQyP0hYfiOUK2Y9j/SaTUXfaLNC+4o7QyB292BBMT9SOwnyM2b0wq3VbFuamYfyxm1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7941
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 02:35:20PM +0800, Zihui Guo wrote:
>Check it in nested_vmx_check_cet_state_common(), next to the check of
>IA32_INTERRUPT_SSP_TABLE_ADDR. The host's IA32_S_CET is already checked
>to be canonical when the host address-space size is 1 and to have bits
>63:32 clear otherwise, so the common check makes the host's separate
>canonical check redundant; drop it. No functional change for the host
>state.

Thanks for the patch. While looking at it, I noticed that
kvm_is_valid_u_s_cet() does not check that the value is canonical.
Maybe we should add the check there, which would fix this nested
consistency check as well. It would be good to add some test cases to
msrs_test.c too.

Also, I am not sure why kvm_is_valid_u_s_cet() has this check:

	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))

I do not see such a requirement in the SDM. I guess I need to run some
tests to confirm.
