Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016848;
	b=VuZOu75QMEwndlqmw97G/rtlESArZ8bOqdlHvgj8CBAB/HzV6NCWVEmaWX4acy5Z6c8u
	 R/6s2uQ2kS9SfF8Ahn5vfuitGFo1+p9cSBg0z4DcNWYjInW/3R80ET1Z3JSZ7dRnOLRVh
	 yPpxNAUJXlZ2w0FxrSSlHbz/H6C2LzyGDKN91IE48ob+MWmIyd3nihPhwy17rG4vjGXqU
	 XB2HLwDjp5cBUe6FdK/nI9G4EjZaP7PJRM/pZJgZ9EcTPHcrkVVd4DCiy9ojjzBNTCcFY
	 HFQHu+PlrqYkQSDca6knPNYtNSMg0EZz1ONCmyQ02Uv7HbtZ8Y9graIRr8OQdlF44vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016848;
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
	bh=INjDq+EMm9HsDVeQ/mo+KoBHb8ALtoVSZsGUUUFPDgE=;
	b=2gL3/aD4hve3xU7LENcB/xIYu+KyoqAAQPF6VtIEWMy6FgCRF2c7THCAUda5PzQjcaqx
	 t7bDvl2AAtJNwFlDTZ9AyMc3p31zVvSGS+bqFknq6zdv7Yemhom4CSSBN+IeUP3xukI2Y
	 CMH9PEDYdP3oOV+i9VoY+WjTxxxt40rKY+G6yaf2P5udKaEcwu1qK008D+xqsoQzbyXFU
	 vAojOb4+690A/qoqol89Xxp2tGevQFUfZ7/iJB9LeHWoeqVbOg3tgmh97Qcd47YjiuFZ1
	 0VhPlxDjmVM/086imdN+0TftmSbHnWkGLBhRl2lq0IPH1oFn7+3q2FE7T+dPO3XP7vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YndwCpW2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F5C606A333;
	Wed, 23 Dec 2026 09:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F5C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YndwCpW2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798016848; x=1829552848;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=INjDq+EMm9HsDVeQ/mo+KoBHb8ALtoVSZsGUUUFPDgE=;
  b=YndwCpW2MfJnF6CDOwPdqb8+8zebFYd6nRUpsl5wJE2RVV+vwPgrVBhT
   mv4Jun8f5Bj85l/rO98ttA/vYxjRx+psRjV/lXZLdrqUkp0MyrmoinURw
   zP6dsrB4qprTNlyw37SX1BPyr2TnCjM8u4Cu8iZlYfj7aCNU2FlzaMxWT
   h+08KHfXv8G1mRSc0EOsOuxtNGnVkibbbrBavM7DMiNDa82uvTYWy72Pp
   OjTqPFy0D7ozNUjm+PzJuj5OMf3qdmvBWcs8gYaJe9l6BDib8vdfJuYIY
   wdgHIzDnI0qt6Nq/t3p0jI4wLaNV2WFDpXYkb+8MdiHQjqkrOvlSrwtZk
   w==;
X-CSE-ConnectionGUID: coGUtbPeRQWtH52UKTRMFA==
X-CSE-MsgGUID: z0LaFyeeSreJcdA2oAQiBg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7023889"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7023889"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:07:27 -0800
X-CSE-ConnectionGUID: k1phnbADS5GoB0Ihg1CweA==
X-CSE-MsgGUID: 2div3IUJTWm0zIJLR8Veow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="21192054"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:07:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:07:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 01:07:26 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.62) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:07:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sR5ta+1jhC/VItnrqiWkXGfUxYqhnMJ4s6WulzGNf9WNEYik3e557DMghCKLNbqQqArezPiaQol9wn0cPc6rdWIJPtzOid/linj1d6D1u4Bfgz098d2vgQsfBI6hDduUrlcnzvWpvHT28cJ6srF7SqyrW7hEgi9qknuFOV6OfqeyMOIt9m7QqjmQm3wkrzOgS23XgFg3tXB3Z7kF90v7CGtTYn111fokspNa1+HyZDmq0od16s8RJ8CkqM1jqFDgEtGhCec4xhxPbncsfaqjaBi2lVOI66qVquzOz2EHqO/0rp9EAhQQy8f0GRPZT4IUArqp0Y4jdRFcuGxUN4zBTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=INjDq+EMm9HsDVeQ/mo+KoBHb8ALtoVSZsGUUUFPDgE=;
 b=k3mlkqTcLVhlG+0ICJJXFvhTQKf5EEQcvirFJh3VvqetXnsw2bAxMszzmOHZcRsA1D9cH+eIQOqsvfguTUGNEx5x1swvKgvjuyl2532RjFejhUWxTHogeQQJuN5LdsKnSTqDNt1qHj8nHc2KL05U0lE/yimlpPAP1Mq9aFQq8jmzljdOAamUpdZjdRQGqflOHG57wI/bf1XL33klFuhLoyoZzkjQ9UGqykRK7hBLm8Fvh3ZUT7iCpt6Y3WIBNnW/EM+Vr6M7X4QBJVuOOYuwKVEpZCk0O5czcyu1qtwjvZ2MryKy815i+MQVP4j1LtBP9loXvze5apPlvd043FomIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by SJ2PR11MB7646.namprd11.prod.outlook.com (2603:10b6:a03:4c3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 09:07:22 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 09:07:22 +0000
Date: Wed, 23 Dec 2026 17:07:13 +0800
From: Chao Gao <chao.gao@intel.com>
To: Zihui Guo <youzih27@gmail.com>
CC: Sean Christopherson <seanjc@google.com>, Paolo Bonzini
	<pbonzini@redhat.com>, Binbin Wu <binbin.wu@linux.intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 1/4] KVM: x86: Reject non-canonical values of
 IA32_U_CET and IA32_S_CET
Message-ID: <ayuPQeUpZRe9e6cY@intel.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
 <20261212061303.3478504-2-youzih27@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212061303.3478504-2-youzih27@gmail.com>
X-ClientProxiedBy: SI3PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:295::9) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|SJ2PR11MB7646:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e0f740f-69fa-4bf3-eba6-08df60d42779
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261021135927099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: j3CdbvuwZ8GFPanUQqT7ZVvlkv/7a9wfeAIHttmdCaZi/CHhCeL/qGqcp8xOq1Q3Q+RBYyXVPf2JUfP78LF8ZOWEIWk+Lkl5hRtZMteiDRTW3bBRul+B/IsElXKHXkoA1JpdTK23SmNkJTZ5IeuPPAqo5/z0RaT+54HFL8vtPjdY8jJwVYOiXSciaii8toYMTpg5TqkVSbZLnK2aDEKj39SfWhoxwtvRXofdFZh1p2j9j1Y8xguns6fQAxjcS02uklSRux6gBBcxhMlk4x5/7Iqe5k8fgHF4y/xJ7j/qxbOClgMw32agHTQaVLApPK66nwTbkLDQyG4g2XC2VZZwde8n9YGK8MJ6QkhJOqosehth+Z5E1TQSqqGXeZFsVlQY6HRd1wNADF4+laW9HQnKBAINQ6iOZXOaIBsbQuZJ8N24KNfMPkNi3D2j8APWo5zM+a3LJxOxN8/AwH16QUAfJbLutCGQ+otR+b7zR0BO7UMoMhMs6gBTasVkM6azIgaxlVEWDBTk81BYtqncwiwVDG3I+cIfYYBXIVt0vT1BJPNdMB/vU3e099vy5iNG+0v6YbAcqDNWJsl47zZA+g3uDohOXBUTbsmWvbwlfNyXa7GKjG0g8zXkimQODpf95BOQsVwgd5xDz8APKETeVgfs9h9X+FPL3zBjY8Xl8deWSP0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261021135927099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bb9W+1rOQCG+/bIhOdALeFTaUDg9a5DDXZIYhzBqGPwb9NkeEP81rnd/FZOx?=
 =?us-ascii?Q?8xgff11HPT6CYg7s4xlr4gL7YeUwiwi9DoZ5/xEM7KDnayOImiPyhr83L+ig?=
 =?us-ascii?Q?c4vsmCVZMPYL1X+O39hLWVJiG/u3Oy5B9UQOe+rNHks3Z6N3xw4ZfI2hOVFO?=
 =?us-ascii?Q?uKTSXhrFB6K3iUDbvFUaawaVTyuQ2cH8q2sje05CjwnGKKEUDshUzLalJGVd?=
 =?us-ascii?Q?LUYi2Y+vhFGaHevEyS9plMh1jgSTCygpG47ruODXfjS3fBSicZ0ws4IVW1CJ?=
 =?us-ascii?Q?87LurToNXvvXwIIV51Rr8FUtQ9mN8BU2DFY7WDBZweE0YPTf+IkUzgqmEepo?=
 =?us-ascii?Q?KNF916xwJO6BmFkneyUtnGW3QN7fKEmRCO/R9D4K6PbHgy4CFc2xNV4bEXhZ?=
 =?us-ascii?Q?QDEKn9721Xz8MbnQKViP1RrV9aAOX2QHqrwf8fTojxBVYF19AiftHOxcoRbH?=
 =?us-ascii?Q?OKz9HylZGSq6K6KOdsSA7EU4bw6Nik4soxxOUKNDcpvaJpFQmh2ezDLyOgnC?=
 =?us-ascii?Q?tqOu7MFM0E0WvAUiCINpZEPxj0DNKOdjRuI6tJbdUwySEcELLjZKqcIGESV4?=
 =?us-ascii?Q?92FVS2FDZXciwNb+0/C5yw8M9/2QXxqrRyMEQ2jioH54k46eIdJibnoAivWy?=
 =?us-ascii?Q?+DsP/S4p1ZH6M/OoX525JyGtpOvskC0NIfmxm9A2n7qlwryeaSxCSSXORVZs?=
 =?us-ascii?Q?1EMeOdzgT4yrWbl7Utu59BTJMcGq+qYRIM5KceThyoCIzxpiW3p8lXiELbgc?=
 =?us-ascii?Q?kk1+IRLSwYg/ZKReSZK7RB+IC9Qo9EgGuSxIWq9NoVPQ8RPXdyg8FYZWFIV5?=
 =?us-ascii?Q?j1uXbLzcMUezXxWbxI5dEfnYC3ohMo76FflAJz5qnBw2Ds/7zXHwAukKVazK?=
 =?us-ascii?Q?kOEXWLBLHc2OEtKT/HztzqbeQxVJ3u1Oe9umYtcwbGyUYbqUOnIt94QL58R9?=
 =?us-ascii?Q?3BzjKII4FLYAfLkclni4SOn29r4LWqbAInUtegtXsIDxua8nPYjshJfMlMZF?=
 =?us-ascii?Q?K0EEysGjiwQDETAS4BdI+3vezQkUsPB5/4WX2hfQsq56jvXYgtLyuYixvVSR?=
 =?us-ascii?Q?Y+rbjBz0lCuqnSkIFnqLC9w4v4+KWZ053enwjPsQqOjsBCGcRbLJz2IOuJZf?=
 =?us-ascii?Q?tXXAbupN8H04qEHTZnI/cRKBg+0X7t2CFbeUmOCmKkL7n8Viu4rQzB4D+UZL?=
 =?us-ascii?Q?NNKHZMIpCu2tGzRWNXtay18hwIhuTrb3jpk/bteIQESxnI09UxmnS2BH1xqo?=
 =?us-ascii?Q?HtEc+1GDUl1u0tMpCQHYaIf6Ip/pX40t0kmTHDJzjU9g3LnSJBoN0iIW2gAL?=
 =?us-ascii?Q?UsSZB30Scn6zqQOUrzyaQPpzPpTv1W699hkYjiIDSDKRCaBHSmZTdjAcDbCA?=
 =?us-ascii?Q?oYRIU3mUGloMpqQuw79XCcenKdXcxcu7fKoADkzNqJl5kCRijt8FQkTwqN52?=
 =?us-ascii?Q?9JpiC85P6FoKfX02TaWE4tLIckm18IwWl7GFELwJyEOYmiXvTkRLdBs4rIwe?=
 =?us-ascii?Q?GcHxjW9LjM0j9buGJp7qLRkOWJOzGJ7yPaevibJ6ay2oRLVvVhIcW8DOkqSq?=
 =?us-ascii?Q?A/v5bMHRY9snl+tgKtBb8W5mnpjqwz11FB4lisIGuoctcUJU72y3kPQ7VUlm?=
 =?us-ascii?Q?uuU+X9MdjBjbXPuGfXMAjvfMf2XlWQ6gXoxJLZcAn4LXNNf3dWa4J+wqMTuW?=
 =?us-ascii?Q?iIC3eRiiOZN6oz5q8gfr4EMYtW39H5+Awq5EPYKNs+nyfYYmgYEgM9GnJPZ2?=
 =?us-ascii?Q?z6ZW0Ue5LA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Q/cnSmJTL11ox5Zkrj6GVImg3+Jg9lRi2iTsBr018o8YJ4+gKOukeLq7jVLLZrKUwTlysDhAaYc7dfzMJlZiddWMd184GAProIhvwzdQ2PvXCoFU+syf9BCgxyCtNTFDJ+osxySMKj4s2xZT16z5dbPnLN7+9wTEMT66kWo49om7BKyh9X0iJNNZn34MzHtuWhqxq72uTvAvPHLLqO1tsNZj/Gh0qVaEGxSzxuhtdHCdLLGwLwGjkgqTxwozR/JFPDdt9bOgsVe6ZdJHwFITtdnhuc7PVnByNmnX1cfihqex8GqvI22QtYUAPu6tKaLyvVv0da1o8c0y2SqvtQTWTQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e0f740f-69fa-4bf3-eba6-08df60d42779
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 09:07:22.2804
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oHo7bUOgVQy6fmdNMkWp5qO1RN4NI7vUgvMoUP5WWLo1w7fBIsybVZmUgQI64JnHstFr7hyH/PDbLmJa+AKUtQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7646
X-OriginatorOrg: intel.com

On Sat, Dec 12, 2026 at 06:13:00AM +0000, Zihui Guo wrote:
>SDM Vol. 4, Table 2-2 says of the EB_LEG_BITMAP_BASE field (bits
>63:12) of IA32_U_CET, which IA32_S_CET shares: "On processors that
>support Intel 64 architecture this value cannot represent a
>non-canonical address."
>
>kvm_is_valid_u_s_cet() does not check this. With IBT enumerated to the
>guest, bits 63:10 are not reserved, so KVM_SET_MSRS accepts a
>non-canonical value such as 0x0000800000000000 for both MSRs.
>
>The nested consistency checks use the same helper for vmcs12's
>IA32_S_CET fields. SDM Vol. 3C 29.3.1.1 says: "If the 'load CET state'
>VM-entry control is 1, the IA32_S_CET field and the
>IA32_INTERRUPT_SSP_TABLE_ADDR field must contain canonical addresses."
>The guest's IA32_S_CET is not checked for this, so a non-canonical
>value passes nested_vmx_check_guest_state() and is left to the
>hardware VM-Enter of vmcs02.
>
>Check for a canonical value in kvm_is_valid_u_s_cet(). The check needs
>is_noncanonical_msr_address() from x86.h, which includes msrs.h, so
>move the helper out of line into msrs.c. The host's IA32_S_CET is
>already checked to be canonical when the host address-space size is 1
>and to have bits 63:32 clear otherwise, so the common check makes the
>host's separate canonical check redundant; drop it. No functional
>change for the host state.
>
>Suggested-by: Chao Gao <chao.gao@intel.com>
>Fixes: 8b59d0275c96 ("KVM: VMX: Emulate read and write to CET MSRs")
>Fixes: 62f7533a6b3a ("KVM: nVMX: Add consistency checks for CET states")
>Signed-off-by: Zihui Guo <youzih27@gmail.com>

Tested-by: Chao Gao <chao.gao@intel.com>
