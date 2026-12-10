Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893550;
	b=v8Y6CeEr8F25Nh+cABLzG2sJ02oa9YpCuMxUXYb6aqOOCKpsW0Y+yhKfo8S48qDgecsE
	 A6b2idmiLvqgOkR6a0DM1R4dn2idg98Rv3+qxmhly44gLeHhlNUQ9l/jmpvdFQbWw8myn
	 a4SVVXhVh0LIs/IpbZRZkSq2el9nrkZ9pJuYaK9EZJkxw5lKQYi484NFu08v3shhSwee0
	 Pj8Z12IxRAIReNEB7Jw75VZPsRlolfcqmuxxU1uTH/cS7xupkuGp6OkYQFx+nnmvVUgkI
	 BFpKxoIBPHOwSzk1oWo/+8+I2l6crOf97EV54tzS/RoY4KVxwFXDd6zOULxKZHuSiow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893550;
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
	bh=3krEBbEET3AIl9RzTxLaF2OXK6lm8JT68Ou4iyeAd58=;
	b=JjV+9QAvOQXFnQgDexdnJpCyptk5tMEKEWHfbT4/VBRVUAPezpuWVCqnjRm13qmzXdfS
	 TgnhKcwTBmiULDVotaosubJmIlD/sXS+RDNppJHk6UjoJJnOqx/MulxfUCzUmFnhh0E9p
	 rjvGNQKlkHzhOMbVqprgNySuubdtW2hjUuRKRwLmNb8/q0TBbN0gz7TRGGazoAjJ7eVcc
	 zjFYZqVr/rcQzyTfv849+i25ysc/s9/fq9jvmmaNhf51Cg1LVNB9/e3l21xLxW9DaHuFP
	 0pxSqlN8L6rHUyOKRFmOUTyM7AbjmpLSNN+hYi6FGUZmmEMNVSg5zY0b0Ta8jRES7rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BIabhJvG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8649606A31A;
	Thu, 10 Dec 2026 09:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8649606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BIabhJvG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796893550; x=1828429550;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=3krEBbEET3AIl9RzTxLaF2OXK6lm8JT68Ou4iyeAd58=;
  b=BIabhJvGKJmsKlCvHnY77okBOKSQuId4ZkEPbtx8UUnFqoNwihDhMGLu
   /l9rWEjoyM8QBRDlQiOK0gyiUNj9WZR4SPAROsWjhptlT0Q5XZcL0eQmN
   K0+spuIrH8fUDZVVfCYWyklHRObi0DQh9kp2nZvCgQSqjZgt+KX32VYdd
   YjxxbphfMv/m36WlGJxQ+LC/TMoYGEZi552KA8GCGORRe3li5eeFqm/Al
   ULlZ9LiQkrnIH3zlPbw1O3zToOq2k08AeXxKlIaQmilnp30qSvongKYnv
   /aK7qJRmpGE9wiDbvvGBEdT4emH6hda9FNVKH62tJDvSd3hYQka04I7Cy
   Q==;
X-CSE-ConnectionGUID: q4aUj7k7QSOmc0I1x5MPWg==
X-CSE-MsgGUID: iJuOVUkVSM2kpRhfm9aj5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5898773"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5898773"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:05:49 -0800
X-CSE-ConnectionGUID: 28V7h7a5RKeMqg83frbvYA==
X-CSE-MsgGUID: M5gDu7dDS5mjnMcCzeskVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15698608"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:05:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 01:05:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 01:05:48 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 01:05:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e+36cJDhILUyCfVbtttQIboVbLa4phUbNsJrHj1q7gXLF6Ik6tzcnM9HQhaQYJB/sEdAgNUxZvZwBCtSaSsDYNKatGhFlEmCLDdRT6t8u6CGST7TzN2Y19Uy8z6M+h4dm3R+DEb8xvOKvJ8dGwXNA15NJSdM+3B92aZ6vY5hkeQUa0RZtgfZcpUgEbrwy/vhR9ItuXfKy01rUJqEhQNxZBWFigmF8OXRDJ07mJzm7LwdtsLf6qJzPX/dYIgus5lD6s1TCF2JRiMdwksq/2kfZDlqtEjAAQMAq/bCMrlzRG5qJVi8qANKTlFt93QgVlhwR88GR179NeYNdBdI9WrlfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3krEBbEET3AIl9RzTxLaF2OXK6lm8JT68Ou4iyeAd58=;
 b=V9OcJ+9PyZl7NC4H2DKdDjP7qpAJ/oGyiVzd1WzzSAzTTaLHMyjbSWKq/DH0YoOhE3h9famwO6S+ZsMXo69PFdMAcq8wqIpOVfXFReXoMeh84Rl35RLYkUy2D/7pNXmjt9uOpNFZdKN8FGWiWZu+sY1zC6D3Nt9IxWXfHM+IgG/fD9qabS7plu0gpcO06Ya4HlSNL/JqAgL4+B1dh9G52R1yWNbElbqlseDpZuc97KKpQhRXIGFltnq7IBCHo8GpZeL8ckawB0UpY6KxdSoNILxlmn4RJGVG/V5szfY4OUH3/3Cq1+S66N6l3yZk491DV3OU2Hj1aQkI9NZhZo6DJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by IA0PR11MB7861.namprd11.prod.outlook.com
 (2603:10b6:208:3de::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:05:39 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 09:05:39 +0000
Date: Thu, 10 Dec 2026 01:05:36 -0800
From: Peter Fang <peter.fang@intel.com>
To: Nikolay Borisov <nik.borisov@suse.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe
	<jgg@nvidia.com>, Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
	<chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>, "Adrian
 Hunter" <adrian.hunter@intel.com>, Kishen Maloor <kishen.maloor@intel.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <axprYApj8Efd694S@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com>
 <axn76QgLsAWX2p8J@intel.com>
 <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com>
X-ClientProxiedBy: SJ0PR03CA0029.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::34) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|IA0PR11MB7861:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bbe4ad6-bb4d-4b83-a417-08df569cc2d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: sBwmKU5s3GXC8QqRLFtNI8vmBZPZ1GS2wejoxzxQH5zU46oNJaVYc0i5pAQIGndZfI1Hke4sQ2PZZOxB1F9/aQRMzoI9oXj0DlE9ObVRoEwlhV+hMhNSxVVDSWxm+uo1H0RaQyR526rsBsUq0tBPqc281oO2cfMjxsCafymKxgCYX5yiqw11Bd2ICBlQX6gbpHxn2vkMA9b7zyFH2hyMRU+hd1C80oG7QU7eWCxTjsJAWF2yIm9+UdxYbM5sTSK3+/DQXSu7R6lrbJC0J1t41MDiKlGQdGinKI3K0WqKEq0TIk8bR8JyKNtUyRi0iCYOYpmbT15RUTJXjwJj/m7J4LSMkEdbDZ+yz5z5VSMHxNImVXFPhbnc7z/OCKC0XKPPjr1dwjiivhSl7tWiCPEHI8D7/ZZYHVs8fa8WbdJyBdemXnVKAcADGWkryCKp0w27o7cHI1qh7C7FkriksChNTt5t9jyH2VXAHrTuizGwSpwDcX6V81YbK5UKZfMj+PD5XRnADU9mRP4wLzUxMSQKsKGuawLV74gWP+YCW4pfR/v55fyJWy2cmwMEpAaTeDU+0GWQbG2HKRCy9b48lKIT9TBvgJ6Sa5LQX48cqvdAMRnvUL5a39lYKS6F2y7/O6T4V7dldOOphivf5aZRwNn2Er4+Yphqz89Zg9jtYw+B5nE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fu4OBR56M4o3HNKyDOdt61ggbRpeQHsR5vO2P6+pF/pedmtYiM1ptCum/jot?=
 =?us-ascii?Q?r/yymDvxBLkhn3k5VqxPRdAGou1fyEzIJ3Ek88jGIce0iFA2k4xSU3DdwtWK?=
 =?us-ascii?Q?JT6x8K/WxpMu1MVa2MsojcbJ5SPZlXKuTrv/fbbrFNJXBQhbfnQX81wcxuFX?=
 =?us-ascii?Q?uZkfr6hKsBYzZsBCtULGB3cIm9b7x7lUQ+DZrqUrBYJ+8knmpmjvlsdoL7Pr?=
 =?us-ascii?Q?rda18YJgReqLc/J1COvPNJzZSgpPgccWX4O8Jo3WXVXvV7RRjjE1UGVLQo13?=
 =?us-ascii?Q?+X8vx5Kuc0I10TwFsEQrEUS9yiUzde0LdVI/YtiZF3jYgjpYX5koeW3erhJi?=
 =?us-ascii?Q?XW87cK5Zllv9MeHJgcs1JYg6a9ua4bT5cuf2ylr7E7E+L/ZPr8vWvLjpuCWt?=
 =?us-ascii?Q?qm/NDlWd+BW26mDlOgzblikR/mOoFjsOk8wJoSUTVlJQrJO7k7FkMhnRAfkk?=
 =?us-ascii?Q?U+U3iJVHzLpglt8uXeKUMgBadKRDUKYRj1Cow6u6S7Dv2FXcqi6A35yHzY2I?=
 =?us-ascii?Q?BQmL9gR8UT0gXqquux8niuCT7Fjc3E5RR6+kEIA1mHEAW6x8yYtTCxJrYg6V?=
 =?us-ascii?Q?MlTkqe9Tn7reiky9rO1ZpWnzrjkoxcpHhMY11QGzZHwthtClDWFdCD4j/GHP?=
 =?us-ascii?Q?vVRaw3qOCqKXpFh+dhwIYZbl21H46ZvRQ7y4r/z6U3MvJ3BCMPoPJOPpSKJu?=
 =?us-ascii?Q?zaYLQ9k0l3TlIe6OaK3eNUqiiV6o595fwgXMivhLt+7W05/79R698TtMBlUP?=
 =?us-ascii?Q?DOhcjGKFtS/BJK45AL5pts1jlzuMyMA5+Wvvixc6VLXPVp+uzNpAm8PTjQeT?=
 =?us-ascii?Q?RRXTfy/RPP5yghmIUg7PR1raR+D5SaDVw38FSoYMLgoA8zO/Pk//Fvxv5XNb?=
 =?us-ascii?Q?/dIivrmoINbZmiu6ERTnAlpVlBwi0Ujt1PAn8wDikr3jbCSkYWRY3sIoYADV?=
 =?us-ascii?Q?D0cdx500am66aCPnuDlfoTOpY6+wWJp6s8OxfZHuMafpp9w1GfIWwgz3ZusT?=
 =?us-ascii?Q?1ToDLbv2YcX61pE2MI2L8h8vjLKYE2bVD22+jYpXr3uFKoi695T051qCR+lc?=
 =?us-ascii?Q?45n+tTqgXSqMXddkYIHymV2AvTIsfrQYFzz6BjfLSvYpNktmxWbvucsTcyIp?=
 =?us-ascii?Q?Piueir2jhDb3kqcFaYgJHl9cdr+PkmDpqFLDKG+xk7wMYQbEe4XRYOfw6tiH?=
 =?us-ascii?Q?byGe4gRRM4AyWuiefU6YdUah1PH2mFxEy5vmVOFz9GwEzlNzh8TWmKYNJb8u?=
 =?us-ascii?Q?xDkpIpTvEZJCoU/DLfOiI38JVqPQoF7j/fSbKN870hi1+4Y1FVLlELP4Ltq5?=
 =?us-ascii?Q?+VUAE/5G3klH6/AW/ncwzbRzdxfVuCXWKu0+WVvPfIys2HxZX6fDJ5/FttvV?=
 =?us-ascii?Q?GxWid6T9G7Ml0ocg0vnnNJ/fw+N8ApcKKEZ/gVBxD5BOwD+eSAjfMmd4oKXO?=
 =?us-ascii?Q?GGBtXX/XS2OEEhwhr1Pd5r+spCV5UNM9klfun5mAXD2zto42tu61yizZ9B1Q?=
 =?us-ascii?Q?1cy8yfPGV1O90FktkjLvjpQtAgRnErcCNPdSX7nwkT/LLkOMRJavecJmuxnL?=
 =?us-ascii?Q?EritTS9zX9kOD+BYt6iikvHgJawDmM8VCi8FbGwTfw2mjAlvVXgf7vedZ8u5?=
 =?us-ascii?Q?q8SXcPImqHfK0Lf9z1nkF/BEDUEWHLvn4xGDTkeNYv7+jkMUFrwNH8UhH7bD?=
 =?us-ascii?Q?p6LWNQQn4wxTSRUdOBh6uOkVz6CmoXT67G+KNVKdCpGycDFQK1Pjrzm3iaXY?=
 =?us-ascii?Q?jUe1INm8cw=3D=3D?=
X-Exchange-RoutingPolicyChecked: bt/+UUpYVvlV4NqhNdwvE/SXu/0IZI/bLSUXcNWHvqeDhwusrBBUdGIyNkDqUtZ+vTCQ4KhbcRoMcgbFspRfQsOEYBwEIKLODhc+xqRVraiYpfhe0xssIeBOJFBKMmA9DVPefFyISnqG3cKbfxZP4W07J/1D9I98D6ofXIp8sA6SPvrK/NxWkIHdfdyZqi+h1mUfYaurAvR1fLKKrUjdaz7ca2PzUAaHqQtnO6gtZnZ99AKJLNQ4jAOgZh0VdLNZrROfb23fCsEGRi+KKbBBPOEeYYEcMlSuL3chjrFx0CACGdQmr3rjKupz/TgPIbJblqJ3Zk+fNfaaV66xsxU3og==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bbe4ad6-bb4d-4b83-a417-08df569cc2d1
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:05:39.4447
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GqYMqhJnEwVtsw2/ri62WvaGN8AraJ+sNnqJAQ7+TAvLiynFoe1fdIj2IXJMUsyURrU0eMgik4utP1HPLKeR1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7861
X-OriginatorOrg: intel.com

On Thu, Dec 10, 2026 at 08:45:25AM +0200, Nikolay Borisov wrote:
> > > 
> > > According to the spec if there are no more linked entries then the last
> > > entry must contain NULL_PA(-1) this is currently misssing from this code. So
> > > even if you make the LLM fix it or use the version I provided the NULL_PA
> > > handling must be added, because otherwise the TDX module might go off the
> > > rails.
> > 
> > Yeah, my previous versions were more conservative about this so this
> > used to write NULL_PA to all the unused entries. The ABI spec [1] also
> > says the length can be supplied separately and the TDX module will know
> > how to walk the list. So in this version I just let the module do the
> > right thing since the length is provided in R11.
> > 
> > [1] Intel TDX Module ABI specification, Section "Physical Memory
> >      Management Types"
> 
> So 3.5.3.3 states:
> 
> HPA_LINKED_LIST is a linked list of 4KB pages, each containing 512 8-byte
> HPA_LIST_ENTRY entries.
> 
> The first 511 entries point to 4KB-aligned pages. The last entry, if
> applicable, contains a link to the next HPA_LINKED_LIST
> page. This link is a shared HPA. If there is no next HPA_LINKED_LIST page,
> the link contains NULL_PA (-1).
> 
> The number of applicable entries in the list may be implied by a separate
> parameter, e.g., specifying the total size of data
> contained in the set of 4KB pages pointed by the list. If such parameter is
> not provided, unused entries must be set to NULL_PA (-1).
> 
> 
> 
> So the 2nd paragraph states that if there are no more linked entries NULL_PA
> has to be set. And the 3rd paragraph is what you described. I can see why
> having a separate parameter is sufficient but then this makes the spec
> somewhat ambiguous. Unfortunately the spec is written in such a way so as to
> give leeway for interpretation. I guess not having the NULL_PA is fine,
> however I think this aspect must be specifically called out in the
> changelog.

Yeah totally agree. I'll add that to my next changelog. And I'll raise
this with the TDX module team to improve the language here. Thanks for
pointing this out.

BTW I confirmed with the module team and not setting NULL_PA in this
case is indeed fine. But this needs to be clear in the spec as well.

> 
> 
