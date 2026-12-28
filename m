Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449996;
	b=t2YQ2MARY9vuaQ4U5iQWsJpTvgSTwVT/DaS+JColqt8/VmR9VkRZdaEAkxRs49GIK0Nn
	 8oofA9ZNalmnh9fvO+uVqHMUUQqy63P42TcZHjnC3MjxZ47vt7nPR3KILxpJD0OvHfqLB
	 hkadRvsjWxns/deMD8bibl+gyCFJh8Q3K1JWtVGBDjWf8TOVl/xx6NkZVimNjE5xNHp2J
	 FgzdfPpG0D89qYF28UTmK/VaflBgPgogCFZCyVI0TDny1DV4ba8Gi/092vyU2qMWk+zFc
	 cP8yijYd1jOHxqBAaS4Qj9QWbtBoOHy8GtmmnBi+FUq3Pw8cFdHWye0ucbUzPH9kdbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=bR11up01Fy7Z9wBcsEEHQ2PVzRU4bzHNaK1eCqF5yOM=;
	b=oOdKhz+dKuaOg2B2ZJBhF9wPeQYqfKbqrOQE1Pq0AxaSv8vFAVGhiBAuUOBtzD3u6rF3
	 n3ZShTUW65nb4ENe0Qsi50VWvoJZt0o1BA1sjzY14eoMoZQ2sX1bdyJISpaBsb/tCZD7H
	 niXKMPOJqBi0UHHL95sIShLycjx8/nszM0f54BLNO6fkBXDXibkHhczGSoTq9tQ+zCzBm
	 U3ys+O+eSdbdP93ulzWh3m8obP7N1ZHMk+msL6lkfK11yJqnGJyGInUJqQysU/04S1NPX
	 pB2lrT8o0bS6bBdwy5hGIZ93fmTyO29bXHaU8XN+NQaf/W3iQ5onD8HY7FqqDXk2+1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJVdMWlj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D608606A31F;
	Mon, 28 Dec 2026 09:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D608606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJVdMWlj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798449997; x=1829985997;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=bR11up01Fy7Z9wBcsEEHQ2PVzRU4bzHNaK1eCqF5yOM=;
  b=LJVdMWljjnBJAejhqRMmOg2HgUWktJGbUJn6gVYYU3Kf5bFH2HVgngar
   oyxuD1VJ7PBDSB8hyx3Ff3wtht0XXcZqr2vkRkxmKspNlE8ItlIxLrWo6
   /I3wOi/HTQTx96bStRXBUhOB5R/3njA974DVboiJDYrY12PCFacgXBLie
   Sxlv+7DW02YlHfrx7nfA3sTKn+BGowSjd6E8d/9i8Y2kf3l2wy48jNEzV
   DVbVY4qQZA8E/JkM2tkIL1bG67eLPE3kfvbj4FfNVKazCjOtDJvSPZvPu
   xZpKCW6nqSXiomv+4Qzuh6DMpoRjQ6J+K5PJVZsbv9FoaZh0xt1J1Dcx/
   A==;
X-CSE-ConnectionGUID: im+mXntdTBupp9Gsg1esgQ==
X-CSE-MsgGUID: i1xoawcwQQWUWTr/gyKIBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7318718"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7318718"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 01:26:36 -0800
X-CSE-ConnectionGUID: Mp1Tx/w+QG+SIRdjSg7cLg==
X-CSE-MsgGUID: cQHDI9PvRxuv9vQkqyez5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20063294"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 01:26:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 01:26:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 01:26:35 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.43) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 01:26:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vh3WEK1NCFPVayrVaNxKPptjUb2CLk3zF0Whpf/JOaLWt+9rOm7k9Pp1G+XJM0Pf3F6CvBF+JGJrJk0QUlYcPbCDbjGCyIbUvz48WRHXdC4qhd4FCZy+ICS6G2UKfdSwinCDP2/Bwq3l90h7KYMhQyCXQ1NgzJ8fJLDeSt4kRZJpCqDKqqzj2KpRgldQ41YRBSseVhNsS9uzQWO8IyvTK3JaSAb/Q+1wKgjjldB9L2CsV9yNQQU4C6X1bCDZ5ZPTIskKc0Ip5q6ezt/FOuFmxNzYjWdD0+FyTO7NYaVKdHOESmBAsRHYXI1NK8i0w2GphwvyOxxcrOpRLpDRhmSoxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bR11up01Fy7Z9wBcsEEHQ2PVzRU4bzHNaK1eCqF5yOM=;
 b=l8FkQI4xY1pZJbphl4dszNLL9aITwtVxNibsE71ZkqtP6DjfYuzbwunl/n+T2ovzozrH/5PDimjXx7zLbaJefs34NZy2IYZ6if4xFQMMC/P8k8Xq9aX6CcAkhUeY0yOLYI3WCr6/yM3lDDbtaFg6VjJKXykt48j8Ww50ePxJEKLi/s0PWQtxtk0KzYSmq0mqqtoc7QuiWlAs+EBem6WnIh1mOll/2qMZXm0QbToSwiKk+yGQ9NhT91SqrrNMjlr9oBy6mREBY5Ye62t+eywAs8wBpgrkx9/XXB8sEqY2ZGE6sQdQt8AyRgjFlP8C3gIhJe9cu2eQ0Jn/c04jRCQj9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by SA2PR11MB4809.namprd11.prod.outlook.com
 (2603:10b6:806:112::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:26:31 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:26:30 +0000
Date: Mon, 28 Dec 2026 01:26:24 -0800
From: Peter Fang <peter.fang@intel.com>
To: Binbin Wu <binbin.wu@linux.intel.com>
CC: Nikolay Borisov <nik.borisov@suse.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>, "Rick
 Edgecombe" <rick.p.edgecombe@intel.com>, Sean Christopherson
	<seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe
	<jgg@nvidia.com>, Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
	<chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Elena Reshetova
	<elena.reshetova@intel.com>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <azIrQOX-pBNAeqo9@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com>
 <axn76QgLsAWX2p8J@intel.com>
 <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com>
 <axprYApj8Efd694S@intel.com>
 <0b35bdf9-b804-4394-847f-a84d09cebd5a@linux.intel.com>
 <ayJDh3AP15TeJgMC@intel.com>
 <d9a6840f-7955-4de6-9d3a-dec39fe876d3@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d9a6840f-7955-4de6-9d3a-dec39fe876d3@linux.intel.com>
X-ClientProxiedBy: SJ0PR03CA0122.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::7) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|SA2PR11MB4809:EE_
X-MS-Office365-Filtering-Correlation-Id: e0ceb1af-2ed7-43c1-504c-08df64c4a7fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|261223233116899003|23010399003|7416014|376014|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: IwoRCcxe1Uhb26SgaYKzAkKVULgQw4L3oX++tA9MQ3vgtgSYpj7dsQuUrgTHm8uxV1XM3pqBm1bcMbm6KT+a/j4jJZgZnnGEhF2ADvs0XIbUy4FzG8O6uxQcQZMunBQnQBrOn6ZfBQu1EVIYLg2BQC8TvNuMhLWR8qz9KogJ+LeD4dvxODFJshNqMnn7aeGrrLNFPaBp7fU7uUJEmQHTL4p9M9lQQuzSnBGqpLFoPuV4Wq/E7zfMnvWtim+qmss1Q7dsZFLpATW01GkbfEqqhdKCWjhTMv81R9NJjD96Tx8tiDgowPYIx4E8RgnUfqbRBiQVYMW2Ad2EfES5KLoF4rWqd6uYGhV12xhTmwK0UwBum20MSYOpGMCTmY+JGuCq354/h9ezbbxNyFT0WZ5lUDA046nzg+KEqvyrFj44xIpBW+vW2BlQT4IA7XsbCm351VY0l2M3KGN404dbKsLfspytmSa34EjapBf0iypYRryvCZImXdhSffKT1gp/IKacwOzYwgqN/XVDWicJ3EJtQgMSlxIsMPMWVVuQToymMhBB31t9B5dJTeTBT8trvJ3Y3Pp+5rrgOVUMp/z2SszDFvi17PKy/gTH73A4QPDk5UZdfclu+bd1HpcevazUg/Cu
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(261223233116899003)(23010399003)(7416014)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L21jUGdweXdEMGt4c3Zqb0N3ek5VNExaMyttMGxjdjQvSnVvOUd1T291TTA3?=
 =?utf-8?B?K2lrMW5BelBSYmM2U2FsbXR5cjNJbTcrbDJXL2VpcGxvUk5zR2cwMVluZ0s5?=
 =?utf-8?B?MkpvbVFoaFdqOFJSQTBHNE5oNFVzVWx3QW8zdHBKTWtUSjFVcWR1elpvbUN6?=
 =?utf-8?B?cmRRdkorUHo4YmZhTGJtZnA3OFRYSWR4K0JqSk8vOE1KWVFJS2o5WnErSnJO?=
 =?utf-8?B?RGtKUDhsekRKcFRBb0lVZ3NvYmdBN1N1RmlaMW9MQUdpUGtVYlo1TkR6WjVr?=
 =?utf-8?B?SnFpYVY4SU9TKy9mdFdCczNacDJUZnhEai8rNllFUFRpL2t5L0ZWdUV6ZUJR?=
 =?utf-8?B?SUVsRFI4cVFKMStOOGRNL0VmRmhxZmllUzJTYmtFc0dJYXIxQVg5b2hmTjlC?=
 =?utf-8?B?QUtWMlo0eC94RDNqWFVibXlJdzlyVmtUTktxWGN0djg2eDZ6SC9oT2R4VVht?=
 =?utf-8?B?SHRmRW95YnZpaUtQWng5ZDdDNG05QjUzUExkN0RqbDQrcVJ0QkJrOXJmWVRB?=
 =?utf-8?B?VkNsQmpHM0JlSDNHUk9ORDUvZGVoNDAzSUNlR1plRENIalYyREN6dlJSanpa?=
 =?utf-8?B?RlFWVFFRQzJHeDFFTUlHL1FMYmIzdUFLWnhBQkhVSXhCUGV6ZVduMDd0R216?=
 =?utf-8?B?YzRQTU5YV2Rxd2hoQTJJT2J3cUYzN3RpT2p3QnFnbW9uWlFybldNUktFckoy?=
 =?utf-8?B?RURBL0lPZS9xdnpJamw4TXRXSEJpZzF3czFkbVUwYnJCemkvbW5LNVA5ek9y?=
 =?utf-8?B?by83R2Rxck9zS3FGVENNZzR1eW02N2h3SWZJdGx6dmdKN0lteVp3bjB3WjhT?=
 =?utf-8?B?UEozTm0yU3A2Q0ZIWXhFTmVyUWhFcGRQcXNkWE1uUUEzb2VWTTZZVXQycUlK?=
 =?utf-8?B?eFJLenVHdk1LVXc3QlE2aUlZekpUSlBBUk9Pam5QVkVyM3BGcHRTSlVKVXp0?=
 =?utf-8?B?ZVROWlJ4QTVoN2JLWU1LNjIrY3BQMndZSEJZd2pzWU9nTTVnNWlSTWkxK3BF?=
 =?utf-8?B?cGdJeTJRb1Y0aDJCdkRKdERJektpUWkrYmVnVGFFY3ZIYUtVajc2ZU5pK0ZY?=
 =?utf-8?B?QWRZTk1RSkVyMVk0RitpNlIzQWlvYkJFejJYU1dKdGdibE1UQ1Q2TTFyaFUr?=
 =?utf-8?B?MTk1OGhPOEtOdCtoelZ1TUd5VFZSUWQ4TzdOT3BYSTdKQSthNlN4NlBBQ1E3?=
 =?utf-8?B?ZklFdTJicTR6VHlneWtJTkF1dDhmaEhHQW9hNHZIQnZhV2g2enoxd1B4ay9y?=
 =?utf-8?B?UjJrYnpDc2N6blNJVXZmN3YxSmVXdzFpNEdSdjhLV01TRk01TVFkTjJ2QWlt?=
 =?utf-8?B?TE5kRjhrM2dDUC9HMVQ3VlRSS1IyZG5ZSkRGSktwY1J6UHNFUGVWb3pxUEl5?=
 =?utf-8?B?b3VWMU9RZkxpUmJ3UkZSTldzaGlPWGxHRUo3VUthUytWK1NYVGhiQVd6OUJF?=
 =?utf-8?B?WW8xaS9RL3NJOGdZRTBnNHRKYXV4TUlqb0hBTU1aRTdVVWlHWjl4YkpWMzVi?=
 =?utf-8?B?NFUrc214Nm9tb2Z6Wm51TmRUU21NZkNYL1BGRXE2RlluRjhJU1hJSk9tN2Zi?=
 =?utf-8?B?UStrUldQTDFTbFZUQ3JyanlSVCtlT3MvR3l6a3Y2T3RyUG0xTjlSL2ViQTBr?=
 =?utf-8?B?SlJXRTRxbS9hdWx4cmR5VlVENVAwUHhndmc3YW1ianRuNmhaR1NDYndmR0c3?=
 =?utf-8?B?RkpDWmRtZVdzRkxLN0FLbHFPZnFRa1FiaTI1ODVtZVhGb1o1NzlFZHk0YjlI?=
 =?utf-8?B?MmxHN3crc1BZN2RCZHYxckdMcDRLY1BaM1pSTmZ6WGtVbmJ1bUROV0ZJRzhH?=
 =?utf-8?B?VmdQTjcrZG9CNVpIWmNHdGFCalVad0FPQXZvNTJsNk5HNkpjb1cyUHlQQVRS?=
 =?utf-8?B?QmNaWlp1eGVSNTEwcWt3eGFPTHFSTWxCM2lUc1hZTUxlekUyaU1KWXEyU3ZC?=
 =?utf-8?B?eUtBb1E0OHJkbzJnWnBoSzNRdjQrRXRsaHFVUFp1Y0RWQ2VZc0drQVBDSkNa?=
 =?utf-8?B?aGl3bXR5SlpJQTFXNkRKY2lxVzFJRnhZS3JLTU10YThoOVhWNURWTXE2RWJE?=
 =?utf-8?B?ZW41WldSSnhOMUs2RXcyOHUvWm9GaUFCRnJoc05Bd2FGWkgzQUFrblM3QzRs?=
 =?utf-8?B?d2xkaFErR0pkeHY5WU5GbVJVMlBldlJBcytwSXQ0anFkRHFOWENSazViaFJB?=
 =?utf-8?B?aUhKYnB2cjVBZlpwQUNwZUVucHNybVBHZzVITjRuOUJYTndZN1Z1OSs3VWVz?=
 =?utf-8?B?WkZZS0w0U2xKcENqSDZwMUNZdU8wRVcrRWcvcUZRMzhNTlJ4NjRlYzNuTllh?=
 =?utf-8?B?SVJTc2EvcFk3bG9yTEV6em5Sd1FqMlozeGxaaEdBZVRsN3BjSEdqQT09?=
X-Exchange-RoutingPolicyChecked: ejvdo81NEoyKUVSTNCHNkPE3qh2HJ1C0nyolGj5zhyNbDBO+ZaiMwUkvUXZpX3Dk2mwwLVRHyL2n8w3ftpT2I5LxuWbfVaTxAJ63Fz7QHmg2eIVWjLoi71lJXCsFnWz2lLREWfTIEO4ckoerR3H+nmxS/WhkyTxYLS54D+IhprR9iWxXEPItsHuQbxInS64WfPKKYTU1kxusSfF0zABbUMgTJrEH4lIq++jdNQ74A+3USuufcrdAcWC+ScG5wDRFcc7d+4fAfI12NMfYIfWQn0gAr5aTsiMVASnoDWZFlh2Pfp1vKvc/Pnvhi6itZWQ+GqSZsvBEQFQx89BUk6VHkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e0ceb1af-2ed7-43c1-504c-08df64c4a7fe
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:26:30.6191
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gGurYFbD/HeUS3ugfS0c7CVPtgzAbljkLmfN8eYUzd4JjJl+DtH3Ut/02rIo0l+5KnwcNIczaDesbO7zLH9Scw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4809
X-OriginatorOrg: intel.com

On Wed, Dec 16, 2026 at 04:47:07PM +0800, Binbin Wu wrote:
> > > 
> > > Chao's [PATCH v6 0/9] TDX: P-SEAMLDR: Support large TDX modules and
> > > sigstructs has been queued by Dave.
> > > https://lore.kernel.org/kvm/20261210135704.43196-1-chao.gao@intel.com/
> > > 
> > > HPA_LINKED_LIST has essentially the same structure as seamldr_tail_pages.
> > > Could you check if we can consolidate these two cases, and whether doing so
> > > improves readability or makes it worse?
> > 
> > Thanks for the pointers. Are you suggesting including it in this series
> > or doing it as a follow-up cleanup? Rick was already opposed to prepping
> > this struct for migration [1], so I don't think we should add more to
> > this series.
> 
> I think it depends on how much code can actually be reused vs. the cost of
> working around the differences. If it ends up adding churn rather than
> simplifying things, I'm fine leaving any consolidation as a follow-up—or
> skipping it.

Hi Binbin,

Here's a quick sketch of what I had in mind. For the common part:

--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -81,6 +81,16 @@
 	DECLARE_FLEX_ARRAY(struct tdmr_reserved_area, reserved_areas);
 } __packed __aligned(TDMR_INFO_ALIGNMENT);
 
+#define TDX_HPA_NODE_NR_PAGES	511
+
+struct tdx_hpa_node {
+	u64 pa_list[TDX_HPA_NODE_NR_PAGES];
+	u64 next_pa; /* Points to the next node. */
+};
+
 /*
  * Do not put any hardware-defined TDX structure representations below
  * this comment!
@@ -104,7 +114,14 @@
 	int max_tdmrs;	/* How many 'tdmr_info's are allocated */
 };
 
+struct tdx_hpa_node_list {
+	struct tdx_hpa_node *nodes;
+	int nr_pages;
+	u64 *next_pa;
+};
+
 int tdx_module_shutdown(void);
 int tdx_module_run_update(void);
+void tdx_hpa_node_list_add(struct tdx_hpa_node_list *list, struct page *page);
 
 #endif


The '*next_pa' is a bit unconventional, but it's for handling SEAMLDR's
first param page ('head page'). With that SEAMLDR would look like this:

--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -196,39 +190,26 @@
 static void populate_module_pa_list(struct seamldr_params *head,
 				    struct seamldr_alloc *sl_alloc,
 				    const u8 *mod, u32 mod_nr_pages)
 {
+	struct tdx_hpa_node_list list = { .nodes = sl_alloc->tail_pages };
 	u32 nr_processed, nr;
-	u64 *next_pa;
-	int i;
 
 	/* Fill in the head page list: */
 	nr = min(mod_nr_pages, ARRAY_SIZE(head->module_pages_pa_list));
 	populate_pa_list(head->module_pages_pa_list, mod, nr);
 	nr_processed = nr;
 
 	/*
 	 * Point at the previous page's 'next_pa' field.
 	 * This is filled in later on if a tail page is used.
 	 */
-	next_pa = &head->next_pa;
+	list.next_pa = &head->next_pa;
 
 	/* Fill in tail pages until all module pages are processed: */
-	for (i = 0; i < ARRAY_SIZE(sl_alloc->tail_pages); i++) {
-		struct seamldr_tail_page *cur = &sl_alloc->tail_pages[i];
+	while (nr_processed < mod_nr_pages) {
 		const u8 *pos = mod + nr_processed * PAGE_SIZE;
 
-		nr = min(mod_nr_pages - nr_processed,
-			 ARRAY_SIZE(cur->module_pages_pa_list));
-
-		/* All module pages have been processed. */
-		if (nr == 0)
-			break;
-
-		/* Point the previous page's 'next_pa' to this one. */
-		*next_pa = __pa(cur);
-		next_pa  = &cur->next_pa;
-
-		populate_pa_list(cur->module_pages_pa_list, pos, nr);
-		nr_processed += nr;
+		tdx_hpa_node_list_add(&list, vmalloc_to_page(pos));
+		nr_processed++;
 	}
 }


And the quoting part can simply do:

	for (int i = 0; i < num_quote_pages; i++)
		tdx_hpa_node_list_add(&quote_list, quote_pages[i]);


The amount of code reduction in seamldr.c seems promising. My concern is
that it introduces yet another concept ("tdx_hpa_node_list") which has
this unusual next pointer. Feels like adding unnecessary complexity to
me, or perhaps I'm missing a simpler pattern. So maybe save this for a
future series?

> 
> > Happy to sketch and discuss some patterns if you want to
> > brainstorm.
> > 
> > [1] https://lore.kernel.org/all/1a9d23233a1cd68b65c9ab6fb98165ac53a28eb2.camel@intel.com/
> > 
> > > 
> > 
> 
