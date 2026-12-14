Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291906;
	b=OvRKGciIHmYy+yThhn8vKrQvcF6+AtSNvp8gDkJygTNyTY5UPJIT2mjvaur88QeSzeZZ
	 pCBivQW4zK7VwRNbHbCDIwItWYjPxfIDE40S0QHrqEw+X/dbamfiWzQBY+qCC9pLChw17
	 1bPaCq9jDeaMj8G/f3bvh7R617DEJfSTUU2W2Xgbrfx7VYODmR+ZSp8m54nVHwwHjvPaE
	 x9paND1mBkAY2kq0Dnn9SXkgWQu0hVmYKG0Kn2IGnIFjnXA/XjFq6/dBvgRU5uHi//BeF
	 kjEaxOwMJTQrHKv4uEVW9mAEMPE8Y6mQAUqovJizfq/Tj+qi/UG5/nCPJh6g/Hx99Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291906;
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
	bh=OEJs7baQKMf9RAYFc0Y+u7pjLdWAykbqUgxS2cVZI/M=;
	b=Fi/IQq/9BAKYYQ/oYA81EMrG3FBeJExJe2449AuHgRE+P9+84KgyKudH/8F/kHRY44im
	 AojtL+bsJquxQbfYRS96k5UMOLr5mv6i+zPQ9olHkEYdRSPXvkLEZvGR3QTh7T4t4ZipK
	 dxi0zxGIZnlFeMzx+3r+DLAcFEpaY8RKtE2RbNX85WN8IJtbnb8VUA/8o9khQKFx/iOLC
	 3ytYhblNUT07wEi0kL1ywrbrSsp0P2/Amhb1QcUv25L8ySOrTq0ZeGQuLppkuAYZ1cvFX
	 /Grm90xKVyaDkAmBcRtpxaiePWk+ByIy1EwGWaKikSjgGTpZg/mmfjlZFHG2XS4izXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4vYRhvH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC2F606A322;
	Mon, 14 Dec 2026 23:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4vYRhvH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797291904; x=1828827904;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=OEJs7baQKMf9RAYFc0Y+u7pjLdWAykbqUgxS2cVZI/M=;
  b=D4vYRhvHSJbicWoDL83Nncv7gnZEcT41YyQLPSMuhzOZXyBBcSmGaJY8
   f4WSFZDJAP2xv+ojzfb1z1nAcw18Lozu30b+428+um7jAmvIPPfOr7N/J
   SqsJdFhbzh+G32CFYfq7XY0NDfisc7OR7KU4KGGDigYz4Q+AQ75T7xRzF
   mnkBmhWd3W5uieMa7h2r8hEZqY8wNnLJD8jWbpIwy9gccdaF5bAoass+i
   rgQg2+BMh1hnAjio+dvKAiivS3Msulgz5KMRdrlGQ4ghQLN3+Prei7mzW
   W3xdN/FBWs4XzByiH0cu6ycAZZUFprbhndQ/AzEm4LnMXIhCR3QC5RuVu
   g==;
X-CSE-ConnectionGUID: 238SNTrZSH6fEdPMb8fukA==
X-CSE-MsgGUID: M04bQDNZRXaml0cUFdaZGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6328506"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6328506"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:44:58 -0800
X-CSE-ConnectionGUID: IwpFxfvVT3ik1xVz/1aElw==
X-CSE-MsgGUID: 0MD2AYloQTuCLbEeLZyboQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18530187"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:44:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:44:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 15:44:57 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.18) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:44:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AtBh1yGTB+5A+/vdSVI8IzzPTvYkRf5aw6yiTcHpxJomul+oemaW0yl1RjHeqsn3D9DxIBCyfw+bMIuXrbWXA6vzjn33hWWLGICv5d67T6Nf7aMRzLIQjjTqaCj3Sh384zbIDBJsE6fmtBuvvPuQ4QD0tRr5NGsFiXW2pPV8/3FzQVUYu97IP7oFBQQodyCT4Nk2t7/X5e5eHtMyTjIwD4phu1Dwd6c2/1uBQzGfXqDFZg+ONpOx1UK+hMpGWOzZdVqhUDZGRcIh2Qtr6f7WaekJgxvX8Y5qNU62KPn1w0v+bQ6EWaBU/Bcevs0bRJ85V2ucMZfdnG9zALo2ou567Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OEJs7baQKMf9RAYFc0Y+u7pjLdWAykbqUgxS2cVZI/M=;
 b=Ok/A4J3tHF/ededRDCsqBGIvha3HzBIwXpAwjpkbiOTOgwWLwDoyq2bqowd/wQoKQP9diaZThO7Dsa501+3FqVmHyAfWw84AEPpx7ONkIZe8bsJF7JI0GYBjEesTvPrcwcdBujXdiCq+hYh7ckrSDeA1Bab4WegcFKEDko6T7L2GI34/fp/bEGBbWCA7+L9tP+VUj/YyHhjMkE2Vk8PMBD41Md4kH33j+dFGZMLbYChayg6HFa7B8nZeqnBM6ajWbFHmU9n4OwF5STCa9hngJSZxP1aDly7fa5SijGixFU8/Sz+pUH4sITkcbaWRSyxxVLR2XAbBz8/WBfsf9G+MtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by MW4PR11MB6569.namprd11.prod.outlook.com
 (2603:10b6:303:1e1::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 23:44:52 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 23:44:52 +0000
Date: Mon, 14 Dec 2026 15:44:49 -0800
From: Peter Fang <peter.fang@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "kas@kernel.org" <kas@kernel.org>, "seanjc@google.com"
	<seanjc@google.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <ayB_cbexLHjCvL23@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
 <axpJJm3BxXQGbWhD@intel.com>
 <ax+0Qh8uHvCa8aUy@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax+0Qh8uHvCa8aUy@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: BY3PR03CA0028.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::33) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|MW4PR11MB6569:EE_
X-MS-Office365-Filtering-Correlation-Id: 05a008c3-76c8-4027-172e-08df5a3c3fc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261102124527099003|261022105027099003|261028144727099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Pqb6BY3DVjXJOUFrTgEXlyaO2O4e+PMSCEYL6K/s1sgSiWxtciz8vkTjwMtm/zqNvTni1/fNWzLcwduTUB50vPnX+zaf3lgGzU8LWsgMMg1AcSPqWF964ui/MYAovcrSjKaUtjtRNk3EDO0gsahlKXOWxVfYQ+u5K3XkylDMN3RHx2gkssAamx3HZzpPup4sgJA1MQ8Il1LJrOUMPKhF/uL8RvQMA/2LFBAnrAg9BafovrM9d3smb4h9Gn/5yQJzpm1DOSC3EgvXDXbJFwrH5SClypKQnuZ0sWcUD3yHWIPSFipOnR9RjULBYngE+pBtQrI9FMtbFOkxm2WvoUQWymtSagyx/WJJ/wE/xfGHHmcwNeAFp0iBUkHGnoxAXYxex5wdHmcf9YbxpJsUbb93AMN15dXX1sEiMU25XEIfAhwe7+NEZtqhdlXCZ9JC+LgeO26rWRV8AM1yE9M2e6VUZaeJ6GuujSwpKc7lAiojS6s/wUQYUfWSgsxBsqRJ/ec2IG5IMx88NxER0ASXbPGVWjaCFPcH+OIHgeKoman9N0Bp6uAlN3+lUaqNGenZj2etCci32BFUtK1iAnM1iMnyFbANlJRn5bPGlzprQ1b4G2FuG1RdgLI7LHr9FiEKajfpFOGwtz5Uij+kbYjmw72LamYbYAZdvwV8YRBrZ6+ISjA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261102124527099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ftQhqClaGPq3b97YXJN/ySdQ3JhK7ZVqoqxahpQESVmoPA0LwVvu6ZHv+sSP?=
 =?us-ascii?Q?lAouvFTktPcOgF1jAGIpbx2Z+qzxIeAJkvCKv3nPTUz04N5HCTzEAbvmPcV7?=
 =?us-ascii?Q?vsUvXDUtVEsGQ0A2szviLs1LAV2OQ8AuiralNMeNHtermf2xF0nI8X44Tbpg?=
 =?us-ascii?Q?CQTwd3Bs8axlNVnG9k6OmRbYmesOnHpEzthrIYuV/x+gQsEo9u9tJmTpDxAv?=
 =?us-ascii?Q?+rmTz08GWDPC86GGoQIxmjrzKEl0ktXoxV+XEdkUNsvhr2PdxTES7ij3vTsn?=
 =?us-ascii?Q?lnDwdllF66o0G3TK11OU/Xy1UHt/CNat/XXSmQJmubA8c3ixUH+st4k8/Zor?=
 =?us-ascii?Q?BaQ6WdzndMVtGdQjxHkfZ/nk3XLvxmDnhsS+tzOyHWi+3uy4V0rbUFrcq6He?=
 =?us-ascii?Q?2aRXKhBZgKU5NmQVJGzzrkQM26x+kPE0+lSDvp5tFy1mYx/Z9rvc2V74XkId?=
 =?us-ascii?Q?pMVAxhvZ5EydNk/vc4jxY+HRm/CvJqIkZXqAkEioI9kIJcUGvfXsOkFaRwg8?=
 =?us-ascii?Q?zL2Oo8cDN3ZFdoJQyr930snZe9lGDopVvoNX5qG7WrlmfFYmLNPzrUx8c4yS?=
 =?us-ascii?Q?BC4Q8C9ZOltxyK0w4huLO5HtSRJ/PO5weec9x1KDayKgbCjtLXXiTNT5LYcY?=
 =?us-ascii?Q?MFrZCzqD9mhAL5w3Q+l+DSIGr5nVJcz/6GqK28V4zEE4pUtW30IYI0LM7D8N?=
 =?us-ascii?Q?Ygus6dbV/nP9ulQOBcia1xo5d/C51I2JdcjkGw9ARHdpNZ2i0mBqqD5GbtOt?=
 =?us-ascii?Q?hecCUb16eM0HK+QxPclFJsHAb4/dhAHUhpUZjoIWkdt7z3bbwhl9VmTjlMQ3?=
 =?us-ascii?Q?ut1YFMuB7LmpI96AaV+lVq7OyWBkes8btH9sGndo6F0iJMLjJ0Mek9j2QfrX?=
 =?us-ascii?Q?SD+am2xpt1v/RAFLk4MzqdaCMycyHyVdq88WduT8/fBH7IVxzCMilqvylRF4?=
 =?us-ascii?Q?GkUV8reKIwWtYXrIRTOF8yNnYWOvDSapD9cco21J4D5LLkddMozcjrjwt3Lr?=
 =?us-ascii?Q?izy0UXI1MNOn5hDSE4CtDcdyAei3YCC8+vbOLmuWzFuRazmryQlvAUcaTNMD?=
 =?us-ascii?Q?fWlYPHlf5LAY0dmJ08AR2rE7xp4x8FYiI62w9CeKHF2YXuO1EsbKL8gZKxcc?=
 =?us-ascii?Q?XeUqVablr5rTcE0d8r5zJvK8IE2R7Y05aq6fpi1yIv9RmLh8TcBJRpLbJbMn?=
 =?us-ascii?Q?CkLaZcxdtfW5CEK+0TI5Gsd3DKZBPEsHWw4eOiJB97MRi/LzL5VNEoBvScDR?=
 =?us-ascii?Q?r3qibf6+cpD3cDszBHgz186QSiNc53o5ug62KwhcfX9FwcKrVVWcqbzogtM2?=
 =?us-ascii?Q?vDNk4EfiCwOEoYuI+uJ0/oJDCFxPEzUIWMPWKLMNZ0sN9GDw1zleMqRCew9A?=
 =?us-ascii?Q?74x7+4kj1OC/v4bMfSaTs4FYS0amrcI0LxRgMqPdlenlJWWgGtFnB8u0kCHW?=
 =?us-ascii?Q?qhfcGDT2dzOiPAASNL9cpMqAgblqvWk0J30GJkb8svwD0Y0wmrgbDqNbWQWg?=
 =?us-ascii?Q?QF4nyp68ZgJbjdgAps5KHMbs9Ui7sAXADquBYZ1Nj6Wlqn5g1UTP3Br2oT4a?=
 =?us-ascii?Q?qulEgxa8BlEa3kb+fdNio3DE6jxwJSbA+dqimu+6LHNZXutvvQUD5BXpdU/S?=
 =?us-ascii?Q?ShhzGZs2i9ueRb5FJsupk0DqagKjPYe6yPwbVFriJIWZfRRZnmkFYdNtKY0Y?=
 =?us-ascii?Q?EhBZuP3ACRfBi44V9jWHu45dzxc1q4R4bmyAQCuGof56sflQB+wwQxsd5Bl8?=
 =?us-ascii?Q?ID5MR7PDxQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: EcsmEmxzM0o1GbiPiCSULPS4KL7z+q4Ez/W09U0TUYL8rIbhQMoDiTyfXPIPSocOK1L29pHbs4oLJvqcKDl3hdFD3Y/ckMCjS3nZHtpY1P6fEvu59P15WNNa57l1hd33V3s33n3Glft6r3eK8fw6pVKcJy+JNS+sUjeKSC3E7bl5Jz2/DTPttTh2lv6Jsm+v9uGSL9zg0e1Jdhk8rM+cXeLRN4y2Uo63J/RcpFX1dZM33EXV8Wacly/cijjghEySTDgkwd+4TlEjQc/V1pB5VfifsRSBbpFsweR3zHQTmkzFpgZlOux6WO8/cgx6eloDeMeC9Ng4u1kSEbuLIo5BMg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 05a008c3-76c8-4027-172e-08df5a3c3fc3
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:44:52.5394
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VRvZLzZkJgZe+Q+1ZwmkPqNC6+emyx2ROdWiKLNA7HH13CcftvFbfkDmwoJxwq0EnayblUUM948LN+6oRX1/oQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6569
X-OriginatorOrg: intel.com

On Mon, Dec 14, 2026 at 05:17:54PM +0800, Xu Yilun wrote:
> > 
> > I think the shape would look something like:
> > 
> > static __init int init_tdx_module(void)
> > {
> >         int ret;
> > 
> >         ret = get_tdx_sys_info(&tdx_sysinfo);
> >         if (ret)
> >                 return ret;
> > 
> >         ...
> > 
> >         ret = init_tdx_module_extensions();
> >         if (ret)
> >                 goto err_reset_pamts;
> > 
> >         get_tdx_sys_info_quote(&tdx_sysinfo.quote);
> > 
> >         pr_info("%lu KB allocated for PAMT\n", tdmrs_count_pamt_kb(&tdx_tdmr_list));
> > 
> > out_put_tdxmem:
> >         ...
> > }
> > 
> > I feel a tad uneasy about this because it leaks a bit of extension
> > details into the main init flow.
> 
> If we don't do that, then we need to expose a dedicated kAPI just like
> what tdx_quoting_enabled() is doing.
> 
> We need to explain why a dedicated kAPI is needed, punting the timing
> concern to KVM is not a good one. One reason in my mind is to avoid
> misreading the optional metadata (and get 0) when it is not supported,
> The reason sounds weak to me, more over it requires all following new
> features (e.g. Trusted I/O) work that way.
> 
> So I lean to let the TDX core cache the metadata.

Yeah I don't disagree. Just expressing my concerns. I haven't thought of
a better pattern yet. So not burdening KVM with yet another kAPI sounds
good to me.

> 
> > The lack of "ret =" is intentional to
> > cover modules that don't support quoting.
> 
> But it escapes the case where the module supports quoting but doesn't
> implement the quoting metadata right, which is cared by all other
> metadata reading.

Isn't that a TDX module bug though? Does the kernel need to handle it?

> 
> > I also tried putting it in
> > init_tdx_module_extensions() but it looked worse to me.
> > 
> > But then KVM would just use tdx_sysinfo->quote.xyz. That looks much
> > cleaner to me.
> > 
> > Yilun is this what you had in mind?
> 
> Yes.

Thanks!
