Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796884782;
	b=haHnXgQF3Sp/8AX/Azi7QImWBICRXWCnmG6pNABNtq+TsYkTaBk433iEcE7dTbPjjcCg
	 aJzED49PtcH8A/6yzVMTT76hm87M3fQzMIItez56lGXg+gB/X5NCvnIzScC3mcUKj/aNQ
	 3L/ItvxXI2Y3nyNvcSGQJHn5LTnQ3mDBWYedClYcPm72ujxWEVVmkTznvBHtOhs9VsLjH
	 kUzLI28sdTMeVs3JLbnAEsKm370y5GHZG+uK5fWv0lbg6D29FME8LLPOSrB6jXTIocdhn
	 CRMt778jQBMLcKJnBHBP+HsLyGzasMRJlPUao/ckhumx+DYCcizD7DFFKy/RyjDdHbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884782;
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
	bh=uxkF9rU8JN/eIOcLOd8RYLPoQcjz/bYU8bnFJYuj2vo=;
	b=uV+f5Dq1N950W7KKUl04gJfDxcau8Ytswj8A3WMThYeMixLmkXT8fpiyKcEpvfUCXqJ0
	 db083TvWOAZntvT/4J1ui94yhQ8cBfTBVZcgnXb5+hh3mbAZ+8NNHBZQPzsGaB+fsa/Dw
	 Vd/ZfjxBrbJoUseIfPicqybVXCa4j+JgwYlH3Pbqwd6Sw27O03S9VeJLlRFn6aCjWTZj6
	 c75KXOXIabAVqkVI6DqdSEBwMJfEkzHpBW4pLfCPaLVf6brCkqdGN2Z+19EbPEsy0mnI8
	 Qkppnid3s4sFPb8dgHzOIK6nex+TvCcAC0/2bFG4IK/jHjiiwnlvnkBZDRC6DM5CS8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GxVX8t+H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94E2606A31D;
	Thu, 10 Dec 2026 06:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GxVX8t+H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796884782; x=1828420782;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=uxkF9rU8JN/eIOcLOd8RYLPoQcjz/bYU8bnFJYuj2vo=;
  b=GxVX8t+HEZvfaPIds7I18ysjRmEiYsLUe/tSBJBBbHf07JB2gNI6axmB
   UYzFLPXpfWO9/t7R0RGsXzw0k5mM7IRxa4zpCKp48JXRlCK/LNV6kuGcq
   UDRXpRscWFbOZLYf6P6R8u+uc0vmVfj9IcXzYLHCzZcIMF85Okootst+T
   mamgArFBa7JO5ND3I7orH8RDXId9qCk+AbTW77mVO0b0AI2ZD5cAjwdXY
   5ju2m7JdiEfSxzNcslG3CpaETL2/N9x2f1BnZFYCA6P817OXRmuAgEkJr
   EGJy+3IQTEVel4Bidmhb1043FTY/c8KBv7bYS22JiEteZx8pJQNZr/wwm
   w==;
X-CSE-ConnectionGUID: Wn7RvK1JRGioxEEwc5/cpg==
X-CSE-MsgGUID: gjg4z761RBuV7GO8PunlJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5814303"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5814303"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:39:41 -0800
X-CSE-ConnectionGUID: TN/5J29KQ9e2cjlW4/w1Hw==
X-CSE-MsgGUID: 5/e8Z1ZzTPqOlP3gpB4RlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17146407"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:39:41 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:39:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 22:39:40 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.22) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 22:39:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d3+4ofCjwnsqZYj/G1dvKA2iSGJM2Mtz7VYDhC4/QdzH2H3UwXsDv5DTq+W32cIoMXWmX2Giau7BwRDextbJClcV6pvQPYLaHIjFCKytPwIoImyY2CbXLICkIJZ9Ni+dd25aBe4UfbI9clBVu2M2CteITcQXnT7VZ4krE/UIYB/SoFmn41+EE6mVEYrJbjZn7eYVt/4GehY+AWZiFPU/h/shtr1bhZYCzft4AlprQMHojl6/uygjs/7RRunVKHGCo3Y98rq7wqC6dHAGmBJNzshaXUhib2VJsfpIRhGWip0t95cvQ1l/gIaaw+ZHKVhLJS0gAJqSlrtVz3XMlSaMzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uxkF9rU8JN/eIOcLOd8RYLPoQcjz/bYU8bnFJYuj2vo=;
 b=BxVG7YV64cInXPmkOfm7F6Y929j8xGX70HJqlXjpl/FgXYbSyaJcta7MEonsaxgR5VZbJvi+GJr4qpV7xN0rVuUNmxlh0JthcINAebRqYkI45Pu9oJrpeNnk8GP82zrSmk0LjB5hFVU1fcoUVulST8au3m9PJL8gx2AN1kL9UiGj2s7g+T4nfc99pIJlScAVqDRXcONuZ4hy5NOWwa3ODYlCvagSWZQxlU0ZTludDDWNuXIdylja+2sSmWUbxHc7F0yy9hCmpXc39GjaI+APXI8qJfD+qhuunGncM6lrTD4JbyRW/sCPi5wH2LJw2LezY0gR6U4WIrfKFvFLrdAxNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by IA4PR11MB315785.namprd11.prod.outlook.com
 (2603:10b6:207:149::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 06:39:37 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 06:39:37 +0000
Date: Wed, 9 Dec 2026 22:39:34 -0800
From: Peter Fang <peter.fang@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, "kas@kernel.org"
	<kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <axpJJm3BxXQGbWhD@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
X-ClientProxiedBy: SJ0PR03CA0369.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::14) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|IA4PR11MB315785:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c7886cf-aef5-45b7-41bb-08df56885c3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102124527099003|261026140227099003|261026121527099003|261028144727099003|261102130727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: PDZVPM/lOSUjmhy1WKlQCUR2lbIYB8dR3iUQwJo9LM/ix4lr61vlUPZlqQhI9BIZnQ2SBP+kqKuT6xGRcLPDELOPgHuxT0Fz/hMJfalVuaIe0YjDOUQAkDOLqAXyhJ523fIg0W5K8+HUXLjBD5aOQOht1zZHWYLSkEETpYZDCDHKzI2tGIk70uS7yZJkj5g1pxU+kvdRNqzLrAssSWro4seI7QFqHLIyIVoqGkrHGR1p8+Hx5Me4mKf+JY4ZReRd7eYh9/DkMNVUp+V67qNWmTlgabGQTb+TEP8dJ8sRWEWTyC8cYGFzYdukFOuhgX1M7iSQOrHP8vqx7DtABce98GCes82rOE4IPTHU1/YHYADumZOxtE+hUr0xMPa/H8RlR1pe5KCbRS0WrZH/uANmIe9kY5SPenQdMdncRwfhpTyodNi/Cn9BK2m8h7Zy5qTCSFvqoTGtqUBxYgKDR3uJX6xxe6qsS0umSH7Dmr5fIVjk1PZ/RMLwgyszPRgisjeqAWGV4ZpNVDlKlTuDmVt5D/qaWzCVWKVrg9psjy706CrVmv7ROhBuVLTM4KRPE4hyd37YUZAOimYb30uZRcyjJbLqSWLYmWC0yZAS/hSlduWjXZeZ2s4YB7usV7FBd8PSTXcvrXLO1erAYFTHHwc135X79R9AqACb0+itk1SFdag=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102124527099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eAsIpDQWJAoUnTVRZstIAzMMRU7zd4JcW6NdpmQE3/kVxRuh3jC/bm82VrJ+?=
 =?us-ascii?Q?MUAbhTqMnPkrNB6zmLy9b2wEhaZ6TqKXYqiNM0uIsckFAgth+nWCL8BjvDFp?=
 =?us-ascii?Q?ZkH0hcfHynwU0V6SlkI8ypXKni/PGMMa8aA7qofMT3TQD93y82+I8KD2B54q?=
 =?us-ascii?Q?j559oBs89elR20IcaLMPLD0QlPqoMJkQ92BPqTHJQwx5O+joKFv0q3qYCVOi?=
 =?us-ascii?Q?Ycp4f1QnTbhXXZm5cqWWZn9bvryXtb9RIJYy9S6c4XwbUqkJmqZNQ4Ze04ve?=
 =?us-ascii?Q?i76lpoIa+o5+EejJc1MG6ggjSLSPAmA159ITo2IrVEm0w5Xl/miuxaP3404u?=
 =?us-ascii?Q?5v/FQ9ytZl8y8IEDYh/9pJJClOLU3zsF1uX9GhuMMyQWQ/urbuIw1vhw/CbJ?=
 =?us-ascii?Q?d663R/qjyjsn0u98aXC12IVFNix4B3CvI43gpswAQI4GMh3d+UfC0ZekjBqB?=
 =?us-ascii?Q?bM3d5nMWlpUjQ+3Nx9q9mpvRhc6PMEaq13hJKSvk4ogptrFQNLYJ+hPBfF4N?=
 =?us-ascii?Q?Ip3k/MD25zdMFmkrb/Pn7JevsxcBE8AruiB6r+H6wXv/gYz30/P2+hQtGLhj?=
 =?us-ascii?Q?jyhl30pRqOkQaL6xPACtmk51XBIhq0ClWU+OUR2eUQ+3LO2a1gKUrQt7u5w6?=
 =?us-ascii?Q?mTfxdvs6eh1hqPhq4rhHkPy1BuIRkWZeJ6Q27ZHwXUujgZlAdjkW6LE3Qy5M?=
 =?us-ascii?Q?izxF9La3zrNFjpgfM4U/pbB2cEibY9M6YNw1yVB9oOfbAqvwqbN+163W25Oi?=
 =?us-ascii?Q?NoQVOPgHrkWCGuGGvhSZrNvDGBekF86EEnuBtxnYjpHLmBTrfF5BkmP4qax6?=
 =?us-ascii?Q?PJrX20fBNkp5t8surigG5dCWpVDdhWyc3qENd7dHRstkZA6hZvMjIyHZ/Yf1?=
 =?us-ascii?Q?GNhpGl/cAnOcU1NiZDSy3mLrpfAxI3clNTX/AEpdqCKeAMQqfnucdhbpsdNy?=
 =?us-ascii?Q?l22U7WDRE86DJHJiiAwpD16HFa8c0UYTglPhMOnqYCUazYmrS3nqlMrR4DpV?=
 =?us-ascii?Q?2ssWgune9uH8O3NLjwjD/JCcQ/Ue4AIvhNTZcX5qYCaw/KEofmybTWtIIaL7?=
 =?us-ascii?Q?26Y4o3FOxm3q/FCPRCzn/8UHzJAS0b50f2VOC4ljKe7WtU9oSjHXhaUMyhGW?=
 =?us-ascii?Q?wXaeFcM0opFjRq11XZ3eA6zcHirswltCIYysbXaSRk2Mz9IwUXf0sdLw7XRu?=
 =?us-ascii?Q?TbBB/7HGVEyJ49N+ydA3N6HtkQ4SXL3qB91hZzSVPO1kwiYu4Tz2aXYGgsmH?=
 =?us-ascii?Q?Iide6qDamW+7qlI6gLrbDgNeD5Aq9OqLfrhhHaxbKc6R7oRxYMFmOiji3JAW?=
 =?us-ascii?Q?SgFYa4MFU7Y8t6UmRkXhv1Z0VVaXUq5z0ByqyUco+HK+UGIzL1QNWFMMQye5?=
 =?us-ascii?Q?648TQHiqiPO97ihBgcxrlVeRUKTLSBwcqVuBdICN850bWZPzMPkD4ttA0j0b?=
 =?us-ascii?Q?ZlGY5eziprMP1OxWQ0lmPwWipgC51RQzYweawXRb7lDPOdX+ukR/vRIa/f2e?=
 =?us-ascii?Q?dOa5kcCpszaD9qD7Z37odcrbTtWcatqUWM9b1flXZbkaQ9iITpUAVkqdrEoG?=
 =?us-ascii?Q?1MdJVZXzgt8E8R2RVlSx2BABJ+S3Sp+l+3oFcqI4mMhV14h/HeodXyp5oXYq?=
 =?us-ascii?Q?Bb0xNviLrfBdJW3KxeqA/mLR2BOJKqIKNeOJPwTt0vUQ92vE3Lzd0+SmVg6G?=
 =?us-ascii?Q?1NwXjwleAvgB2MZ0hn/Nkaxrgol0BJRP7RL99Sv9LlgloBTnttbB+1e105MD?=
 =?us-ascii?Q?L06S4UPJ3Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZMlC30n8YFI8KOi+k7F25mXWBoEEc873RvNN3cFyNN4+yAELP7RWe0LNAG3ASnGwP9B+n1WBD0b2FetvwBa48Xmw6vM/FINX1rI23VTEZcPJioJJzJR4AhDz9JZxWCyLBsFXk8rMzEBqsSLe77rIp502JYFfjDMIA93RQNjKYjW57AtizJjlIQJAiCQzrhMQwmxMOIs12gkB4OM8sm8l9xA7zpA/TyIJP5VZj4lopaEq3yHGt5bx+K/oe/jPEpv4E4fjDVN9ALVcTPgRsjw0hFjs4s6rj04C5xJvODj4MlrlctJAFM6uLiNDrgplhUyFGyindd531wvZbNtX96r8ig==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c7886cf-aef5-45b7-41bb-08df56885c3f
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:39:37.4607
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gXzOQI9Z+5HP2Ik8S1n19sBp4JK2258PQWX6BwZZrTZrRx09fPoarSgdoRrWdeolD9rulVH7PuYS0fw3VWozkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB315785
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 07:34:30AM -0800, Edgecombe, Rick P wrote:
> On Fri, 2026-12-04 at 10:18 -0800, Peter Fang wrote:
> > +/*
> > + * Read the TDX module's quoting capabilities.
> > + */
> > +bool tdx_quoting_enabled(u32 *max_quote_size, u16 *num_sessions,
> > +			 u16 *num_threads)
> > +{
> > +	struct tdx_sys_info_quote sysinfo_quote;
> > +	int ret;
> > +
> > +	/* All usable add-on features are enabled at TDX init. */
> > +	if (!(get_tdx_usable_addon_features0() & TDX_FEATURES0_QUOTE))
> > +		return false;
> > +
> > +	ret = get_tdx_sys_info_quote(&sysinfo_quote);
> > +	if (ret)
> > +		return false;
> > +
> > +	*max_quote_size = sysinfo_quote.max_quote_size;
> > +	*num_sessions = sysinfo_quote.num_sessions;
> > +	*num_threads = sysinfo_quote.num_threads;
> > +
> > +	return true;
> > +}
> > +EXPORT_SYMBOL_FOR_KVM(tdx_quoting_enabled);
> > +
> 
> Let's continue the discussion on why we have this function instead of exposing
> this info through tdx_get_sysinfo() like all the similar data. Yilun pointed
> that the value is not valid until after extension initialization. So the main
> struct would need to be updated after it is normally inited. How does this look?

I think the shape would look something like:

static __init int init_tdx_module(void)
{
        int ret;

        ret = get_tdx_sys_info(&tdx_sysinfo);
        if (ret)
                return ret;

        ...

        ret = init_tdx_module_extensions();
        if (ret)
                goto err_reset_pamts;

        get_tdx_sys_info_quote(&tdx_sysinfo.quote);

        pr_info("%lu KB allocated for PAMT\n", tdmrs_count_pamt_kb(&tdx_tdmr_list));

out_put_tdxmem:
        ...
}

I feel a tad uneasy about this because it leaks a bit of extension
details into the main init flow. The lack of "ret =" is intentional to
cover modules that don't support quoting. I also tried putting it in
init_tdx_module_extensions() but it looked worse to me.

But then KVM would just use tdx_sysinfo->quote.xyz. That looks much
cleaner to me.

Yilun is this what you had in mind?
