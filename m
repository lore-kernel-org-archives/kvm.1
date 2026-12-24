Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798084971;
	b=y+MEXUgbH/5QAvAVW/ZIpcF3g58YaV6AUBBEbDK+OFOfSwt20yP4+P1KpxJ/HIUpL7vU
	 NeKfWw1MUD7buaW+7eqkdr+WIUOOuLsmm+yKX7EkOa8bXDpCKIm+WvVEqTdj6BO3HTCmO
	 /HpkecEnkiP32GP7NuISUFH8IXXF6JFFTuK7nSMW91iREyfF41Z3QTxiKlGJUMYeI3nP0
	 /7xmlx3kjbAKyhLeZ1YgztZX3ZIc1R/o/CpzqzYiY+eltXQl6NwWpl46u9IJXfonP4GzX
	 gzh01sJJWd0tSFmy7tRWCpJz2Yc5JM3RztQC65CUU8oTa8U/B/G+crqN9CdHvtyHNfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084971;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=QpjoVVTmcSTuaUrADOQ6a0KWX1d3wf5FoV6ChwPykNE=;
	b=S6F4p++Td07uxJjDio9jQuiuaK1L+U7CM2eV0HtARV6zpZ7SvyW6YMVdIssHEvfz5N+z
	 Lh+DzGxOe6REE2hUdlCJVPMzOZoOJsOkeN+z1+fL22Yh6okilHcutvIS/3n8svrbK9uYY
	 1Rne0IYb/CFtpqWkIYnrr7qPIlqzaVAOMg9+dhMl3vgfNcv8PVaJCQ3H6jV/GkK3OLz91
	 1HJBWwF/7B/b0WwvMRJpg+awwRZGV3RyzZWve3KqVryqrk1UQnxvTOmFmtY5M9XZXt4ld
	 QN5Rnk4Et30vz42XEKPwuJoeBuPvKbyvPM2SEwfbZ3+lxZH+qK4MglD7Pp4HtnRMwwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G1ApJtrI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC20D606A31A;
	Thu, 24 Dec 2026 04:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC20D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G1ApJtrI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798084971; x=1829620971;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=QpjoVVTmcSTuaUrADOQ6a0KWX1d3wf5FoV6ChwPykNE=;
  b=G1ApJtrI0g341Pt+UyHnaZt8lFE/S3vQltdMrYk+sRtUD888BMUkP8P0
   vIGmoVbU8yo9/s2EQ8o7QWOuIczYv+w/GpQ9cevQ0ylwb6DNLbDy7S1gP
   jXppcX8EdSWfjQiJPk3Vq4cLLrE0c0sj7+fzoQ/aVwRKNo84ExTfgYwDz
   Yw+9KJDzSA1fGfuFtuo2o1MM/Ri7hhM0TTkyofvKXb7MajQ06PR1qxhhH
   uTkGMpiC3ROY0ffJP75lrOhoZ1Y8yK0Ql7sy7WNNsTF+5K/ItZi0zJGDb
   5Ek3X8GHUhwpBetj2w9hqAKAQMTrpkzr5BgYLbHZBY4q549cuofFWWEI/
   Q==;
X-CSE-ConnectionGUID: f9butaGuTeKgn5qZP1xrxA==
X-CSE-MsgGUID: uvdXzBuLS6yQu1UgxBqFLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7337162"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7337162"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:02:50 -0800
X-CSE-ConnectionGUID: dLB8soSlRgy4Mqm8ikmyyQ==
X-CSE-MsgGUID: oNqoW/lmSGiWadDC11gM0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19515194"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:02:50 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:02:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 20:02:49 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.13) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:02:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TK/A/efFaMaMBeTKX5dHbTJV4ShnVIfKnhGZ8928jIyftYUTncYnbzTbeNSrql3KUZk3OMFcpSISMZm/U7/HtBYYWXlUCRxXYVV1T++jp2Kh2oZUzNE/5g0bkgAZHViWTie1VTGabc/rkAGJ5P0We1wQkouirt8iKIzQykeruzEyoDv1j5t3AKZ9S2bhnERygzxTBjf1xj4tAyyuS7oe1mEMIyrY08Bj/Rr1kn04bfYGz3EkFgDozqWVVJF4x8S6OgxarhG4SbSIz8zt0cdSMRaL11XQJUmZwkYppvfPn+A3UswD6wdfF6Vi5W6tam5bI+l5Mu/l4KE9EZsE2rQ/6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QpjoVVTmcSTuaUrADOQ6a0KWX1d3wf5FoV6ChwPykNE=;
 b=Bd3FsJ+3g9aJHPEbqwVC7sXPcQmZWnmlRurZS4LfKxAiVKs3IuOQCY8Ly7LkVKkuGH20ISkAIMV4IWVLXcz2vgHOsdCh45dGiENyED50wuZfSM8w69mMhy+QyNZbwwSxP3BkbwuEbP58r3vEWXUyl2dLXiczN+L+I+6ng6hXvAzLcutuwAthBN1SE7cDIA0VZsEtAiGxQ+r8rxuQleo0HYOP1Nq2G75QXfHDOgux1vwsCTTHQM2elca2GabymCNaDI5edlNBSSF5rRmG4zlmH7lUWbgrooc8Nwhnx9nHW8PVGj03OIPqNEZ4frKfAemA83vPnAPU4/tTEEdxtVmKCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH9PR11MB016272.namprd11.prod.outlook.com
 (2603:10b6:510:3eb::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:02:46 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:02:46 +0000
Date: Wed, 23 Dec 2026 20:02:41 -0800
From: Peter Fang <peter.fang@intel.com>
To: <moe@flashbots.net>
CC: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
	<rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	Erdem Aktas <erdemaktas@google.com>, Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, <x86@kernel.org>,
	<linux-coco@lists.linux.dev>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH v4 0/2] virt: tdx-guest: Fix and speed up the wait for a
 Quote
Message-ID: <ayyZYWl65tBm0lht@intel.com>
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
X-ClientProxiedBy: SJ0PR13CA0082.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::27) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH9PR11MB016272:EE_
X-MS-Office365-Filtering-Correlation-Id: c9481d6a-107d-4e32-e4db-08df6172c469
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|6133799003|261009223027099003|261009221227099003|18002099003|22082099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: DCT3ezbeUamriEIHKxEWd6TG3J4F+eNhGZ3xcc7qr4NelvcCduKP9fD3TFOxUp7H2WhqMwLozM+pMJtqMz9UvJtYQFEERSh5up7YK2oCcFkWJt4BmfJGDctGBBHOX7wXNAC6NSpFfYN4HBrvkhe6/5fnDVs+/aknDeKOpOus4Ch0iZwVSvd2wDZdMq8RkLT8c4Y47nYEkePTUrxLUiK01RkI4jnU9Lt+rC14Jx31+WeHr+BuP7cdTF9T2FSRuZVCMi7khZvROrfHi+JOw4hoEb9o27AIuXDDf60otTVED+SILyXqwhMKBG3ohnuHqbN/7mr6NprOSO0X0ZbZB8ni4Eh+G+SsrZsVkmQXue0YrxSUP8Q+n+ZQD0QSakZC7bF6BoICU3rwLjlpWnCCrcX1vs7bgLItyVQOQGj2adUNReR/OMt0bimjlvrO84ZJVllcdozVc8FPRGYh0a6otWptZw1JFXKtLu8nETVaHD+8wzlp1Ethr9MlY5S1aahUu0H+5A2UxsT00V0Cno6eOipLF8/nmzy88sMP6Hcir5bbHf3W9Hl0AsLEyT8sZ77HO57Lpm3miOH64CwVnaq/yNG4cEf7eq9AgSG+42n0bkFEb3KAQ5rUpZYI8RuoA/2Z+Fmv
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WmGhD+J0ycrsc9rW3ox0mAaNrnj+VklbnbVHt5edWpX4dQ0fPCWRoogRbJ38?=
 =?us-ascii?Q?Ufvb9mYjhR5PFc4a9sqVbqZv8PfVE8XxHIFTnMqBut7O5fpwUVjMLiC6NnIM?=
 =?us-ascii?Q?qOutOI85f2bqMOz1rmGyk+YfsF+VEigrZAHAXJ/KdGp6KSTOErAdqRKwqP6y?=
 =?us-ascii?Q?QCMRq6USlyGIhtYg2IvgGgn5MIC8H4QdWt5L0zKNBk7KqN4Xl5vNfHE7IM5O?=
 =?us-ascii?Q?/uzL8BUIcIBRxS+minWZQ5edJI6q5KGYPRKqva4thd0B9BanafXY+0vNHp/s?=
 =?us-ascii?Q?z0PJi4omMbob7g/eErttvCb/DjXmsMcZ7JWudK+BwecIswo4hR5pxOKJwBIt?=
 =?us-ascii?Q?Qh0D3iZEPnibbA4ZrDuruoOl+pgnTxUxqD2zPset9mSUGUnm0Jn2UFmsI/OA?=
 =?us-ascii?Q?AJaUzpUSxXeY5a9Wm9CN1APmMC1U4oEqqlKn1yUBCuoPFBIgeI08w00mXyf2?=
 =?us-ascii?Q?Q5E6ciSQPDsa9omMFCrmJlZVvFNzVjgzAL7UdFxiKT/CRBIWvT9HgRg4rQHB?=
 =?us-ascii?Q?oLt60qf7XjluEyqEAt1VMWNaLvvX0zpGDkE+HsRypJlToKhzc8tE4I/FJXUa?=
 =?us-ascii?Q?U0wmyv+s7+ch+kvmhl1HlW74goe5mzxTeDK33VyaD6ua90vKOPN8CQb6+FDM?=
 =?us-ascii?Q?s43ozNIhnf9PyiR4xQxU5WGhQkkpmX9Cdk1I/dWelLLUgfcB0ReD5g+vYsBy?=
 =?us-ascii?Q?TTuHTnhagdBEPFy78aFz0fOi2SecKWr+GnLqRq3WJXamwpZbK1HhWoXFe41h?=
 =?us-ascii?Q?khNI7p/KOqnTNMmcPZOJMn+Rsny+0dOa/QOo8ofbJw6GBLfG4JKQ7II5Y9QH?=
 =?us-ascii?Q?bhOMmIxSoRNajDcumt8LMVlgttcyIBRHLenhirBmDNHDfOH9KRRglBYHH75Z?=
 =?us-ascii?Q?t/6LiwhJzfQDCCaH1UalZgeoF98Q/ShiKnUbdNtld0APlxP0dudK3aUvarfA?=
 =?us-ascii?Q?jrwUOKtMiLUayF1C5PF3cBsV28M+p30TJ0vExJhcbR1xV2CuupZZtj8I7sIJ?=
 =?us-ascii?Q?nNHB5+PGRSmIe2GAA1kce/h1bbP3pzEsHrkggKh3hu33SOY+wOvEw6nPlCe0?=
 =?us-ascii?Q?yvd8S1qcsB3AXZ8sw6bcrOF3Sr/pHCGvLwzOG5vvbnO0rHz0d0qOH2L2hGIh?=
 =?us-ascii?Q?tEDNmrYQESgqQ9qQAOnDTesardnjj8nZxLDVx40EXdb9Vg7PmkGDP3fGVxUw?=
 =?us-ascii?Q?/cJD8UJASHTx5M8T4Zdj5b3g2+CdREw+JPItupOqzdWbca2QqMx+gUadPSHp?=
 =?us-ascii?Q?i7yQF+wjGIt2VJ6Zm2mLY6y03IHhTzx7mp41Vm/TSS2nVVUPXIhyeIx/ClrE?=
 =?us-ascii?Q?e2qiU/HmzsdyR3elIeOselq1pXXzG9L8mzZbQvxjkp2922PAUcpgk4fGpzzY?=
 =?us-ascii?Q?wwaUKXYxOPhsOjaKK9o+pVd/YoXRnN5wfuuzWI4wEKwBgxcI+fSVfFdotrKQ?=
 =?us-ascii?Q?GMSrk1gRG6btGhghSNxV45iOuAJ+6+mT35fEu1Xa4ySKjq6tN1Waxjn3DDpl?=
 =?us-ascii?Q?N+q4BjR8Bkm0qbTnRsNDWB6k5ROYGW6nMgla+tjVGQKwcKsZ5lSMcDX2QZm5?=
 =?us-ascii?Q?EeC/AWVqErsn3k8OMe57O4Qp7jzBsxe1KIwFshxTNkExo4NJ6n94GPPQLm5w?=
 =?us-ascii?Q?FZwLb9GvZaV2BjOk1tVEMjtUrVqcysAiJoKCMzoWO52cHS9wv7IISGr5gzVa?=
 =?us-ascii?Q?xvLyrzpCh0fKZjMMMvA8MKoRuLlv3/eyH81NIzZ09Cv3Ph1WmC3571vp/9VM?=
 =?us-ascii?Q?WuHBJNSjFQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: d3tbCIFvJ9zS6tZ/ARQlfmBgXqgsN3owXh4Q0oF56HyYy06hUB3tdmW1daDShrhGKVA1RAv03eJJEeFJa3Lx4jtilDZLBSVqfQQ10fxTgdL6IwZGUpSiR1spP7z7wsj8w7xZBND7WUyns24gSu69CB5/Q3G2U/q/u8NAEleB/JagyZRtFWFIDGuAvRxj4SAg3fwBMOGUBvanuhpkq2fl7BEvg1qIRbzLUZ4YKF1S98lSe/P3LupWKrk++0EAouEGaH4miH7HNUoL/IX3/SEvnEyAGgqWMPidgBZokT8rTiUgXhdCudUjJrhdFFbG/YT4WmrEwyHkhemjbVfvTPepaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c9481d6a-107d-4e32-e4db-08df6172c469
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 04:02:46.0436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ezVBiEkf7zlsi6d8xmr7z7zZObppZwqHJpz/+QMabNXhyVSX9dYWpyBmaFUapEULA9qKsfniHEfyzG3OLDN6Rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB016272
X-OriginatorOrg: intel.com

On Wed, Nov 25, 2026 at 02:11:49PM +0000, Moe Mahhouk via B4 Relay wrote:
> Getting a TDX Quote takes at least one second, because
> wait_for_quote_completion() sleeps a full second before each status

Apologies for the slow response... This fell through the cracks for me.

This sentence is imprecise, as previously pointed out by Xiaoyao [1].

[1] https://lore.kernel.org/all/7a832e5c-eaff-426f-adff-7935be265bbd@intel.com/

> check, while a local Quote Generation Service answers in a few
> milliseconds. Patch 2 rechecks the status every 10 ms instead.
> 
> In v1, Kiryl noticed that the same loop gets a real timeout wrong.
> Patch 1 fixes that on its own, so that it can be backported; patch 2
> then replaces the loop.
> 
> The GHCI SetupEventNotifyInterrupt mechanism would avoid polling
> altogether, but it relies on the VMM implementing that service. This
> series keeps the existing polling model, which works with any VMM.
> 
> Jun Miao posted a patch for the same latency in September [1]. It polls
> every 2 ms with read_poll_timeout() and lowers the timeout to 1 s. This
> series keeps the 30 s timeout. Patch 1 is needed for released kernels
> either way.

This talks about a different series but does not mention what this
series does (the fixed 10ms approach). It is only mentioned in the
changelog. And IMO it'd be great to see a comparison of these two
series and reasons why this one is preferred.

> 
> [1] https://lore.kernel.org/all/20260917102202.750895-1-jun.miao@intel.com/
> 
