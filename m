Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642966;
	b=p8wHVf8hapBc8sdeFXR+UlgHGpxS+1cKpy+fP3HUPRPCADKt62Rz3eNR3W08eg5WTqus
	 FwUZwMwiIhLfYrOrWykA/EFrBUNZEC8lUifrGFNy+62qKwK1Edr49U63yRM+pWdmGTQnJ
	 ZgaluX5Qg2q7IaQ0BKCoZ66tqDNx1z17pzwDTDTZI1MtcugVyDFUm0ZksoLxjjfii1+4C
	 mS23g7nzMTyFu3tjYo1FK0c9u5g+DEgqqUAzAVfe34K1Xqm2tMC9tCmYR51wDtUqZ7w1Y
	 eE7SwKWUK0p5+W9Y9qGxxDnuImb1p4HmprBpf/xZfTOd3ZVfih3hTTeIFn/wTI1662A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642966;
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
	bh=NZLF/ylFe3HcY4m4osCg7VJttlxkoasCSnEaAIhS9mc=;
	b=DhjSGfcNSo/8bDRN/uUjMvQtvX/CHUqG7evUApSj2ZxCvgCa87ISKasyA2MKk6gzORpK
	 aVij9mHrIPYRWdxsWKONpqGeLeVmLf4B78BlThwb35qoLHliaynDb80QAwM88Gu8zNsKS
	 viwc9/Il+gFJnA142gSvBfrDwpADQDKd18ZVMXSZ5fDfzTh3a/3+6Vpdo9GCHlU5rjEtc
	 iFHelvWDEx21UYp6GHIp4/NQGl5OMlI42WQRoepFJPR1yZMTc4w3C9zTzYqNVP7TQm1NP
	 V373XJpQKFsnpX8DFkEBjsTQ1u0EebKjbpK4c4pF9AL8oFdwvhcIt7xoVWa/TxKR79A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hc4CuyPO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8430606A321
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 11:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8430606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hc4CuyPO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796642961; x=1828178961;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=NZLF/ylFe3HcY4m4osCg7VJttlxkoasCSnEaAIhS9mc=;
  b=Hc4CuyPOdgrn1ee1w69MOKvVfEDQKEd0VzYiAiN17lLAg2Nr3cs2Fuk1
   gN90n5/enxy8+LLxB2R4OlUCyslYyWSZ0CZzsSETyHGsd7qIBPOihmn8/
   NmL2En4LcZRQgn7jOpVdI4z7LbMtWRq1wmPMUsL0dBGE4QM2MeJ75WPRY
   HhbtRupoKmp3Rn/KdZMJdVkHdi0a/4zTB3AqSJ+oT24ZUHWu8/yF5BQ6w
   e423mX4yFSt6Tqq9xfymIaARbc5LpLzxya8pdJf6b7jJ4UC9O71cB7Eno
   KgEE4Rz3B9ueaWBRGxwNyuVcvpyXTzHbHqvBpGW7siNtGm0MVv9IWzUGr
   w==;
X-CSE-ConnectionGUID: pjhNDFEzTOGPf0dwUCIcJg==
X-CSE-MsgGUID: 0wTpOv/gQoOJOWQfivU3Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5460732"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5460732"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:29:21 -0800
X-CSE-ConnectionGUID: 78HUzPxyR66gtHTGmvsa/Q==
X-CSE-MsgGUID: w8KxJ3ufTUqt9z/NplHggQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14892082"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:29:21 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:29:20 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 03:29:20 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.19)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:29:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cl1jLp9qAGKHJz0/nGiP5naqeL9HcFOs0pGHhwoNRGg3ibdFDMxla6gf8w4DgeKobS/61JReBQam4pZnaXyGgDOHf7ZuFxIoTovOBuJF8UIe4Xs09I8mJ15HMMQd1kqm7ec3rrOPpOnlU8FtxP++2tk1aL3+JGla9Jk/n2upPtqZfC4NUZmEy0C3JPIL6wUAEdBKzgMP9u+otlbOAgqjxe+ayztF9JCK/0yVia7etlGhkD4HfZ7y7sdyxe74bB7rps0ke0ElP0orjZGNe57G7YtFhSTRwj89IkbpDDvy+QMUTVAWiqwrJAqDG/YE0l6rW9Lr/1oaDXIqgu/DNuXygA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NZLF/ylFe3HcY4m4osCg7VJttlxkoasCSnEaAIhS9mc=;
 b=xhGqF9agoFOon+n7c7BMLo550nqTHD1RxbHAPX9wnSF+KoWQOWiHxVF0skPIYrGLVcyUHctH/JxfXkfMbkORz2Sue9r7E+vKoWAc4GZZNC/pGr2p3GqzI7TRt/SYx0KApton0z+wqvFnNm5W1EXFKb1KZ+qOLn6gK5za+cyEsM3L0o9/RvHCsM3ycWEHXBC49CCMqOht4je8MznfcOw4VWAyLiR9tgAjKsOZoDHflzkfvDnC46WhnANMetBhX+eyqp3qZ23bb+a1BXUBn6mYtjyvOrHCL78EqO1QyJRrYu9x1gh2imT827DMTivxlT3+g/8oQlClod1wmxFqJ9f2HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH0PR11MB7657.namprd11.prod.outlook.com
 (2603:10b6:510:26c::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 11:29:16 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:29:16 +0000
Date: Mon, 7 Dec 2026 03:29:15 -0800
From: Peter Fang <peter.fang@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
Subject: Re: [PATCH v3 7/8] x86/virt/tdx: Enable the quoting extension
Message-ID: <axaYi8fM_vFIyYdi@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-8-peter.fang@intel.com>
 <sashiko-outbox-250464@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250464@kernel.org>
X-ClientProxiedBy: SJ0PR05CA0086.namprd05.prod.outlook.com
 (2603:10b6:a03:332::31) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH0PR11MB7657:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b40dcf4-71c3-475e-11ae-08df545553e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|18002099003|4143699003|6133799003|261009223027099003|13003099007|22082099003|10067099003|261026140227099003|261102123227099003|261028144727099003|56012099006|261021121427099003|261022075727099003|261026121527099003|261102124527099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: DWPfY8aOGruuFZLGe0wR/hHrl0J8uA8H1QNdRDKt0K8DnutGdq/DIAaZ5a3oA6wnpnghWb7PnZnGi6+MO6See7pu2bqpgUhhI33Cfshvl3GOyaCU7q4FHAU1IPZ8d2ZGbTZjQSjvYUq+4Fx6cZfojCc+f7LJwZ1LfkpCdqkHZhDCl55JrDmPMkTQONoMTY1eSjbXFB24V5hw6COS2FCwmmXmcZWLQAlFq2BZkTg4ZqxfsRxoCPDNXFvlV29VK+gYP7qFcwmTxVXoQsq4BKNvYtwcuuatkjaAwYN28CXGcTZSfcta5v2lHOhsRYVVl90LEpBuQlzUXbq3xndkfv0Du6Rhlhn2Q7A7wZNJ86c6DZiHULM4fVUz9AoSOJHxgPNL25eZInMngzim/ya4LN6Gd5GBMIXUV1LpSy1Y2qQEa5mNjV6HbZmYhNQN+yD2mRxGJOodqBvYA9vYnLg7Kk8t7zgIGUN9jhlNjbzXC8acm6qntdsvQLHMl1LwhAxnXBzkwLx2BiA/NI8aEX0UgZ9yEwzm1PbK0YvLb+GzlbB3ocQdYIg7NThagldYTWONQ8uMuneXWv5yRW4Z7QHigyWbTb+Htvfa1NWRD38co+mHkUqixK3+PPsskqJu8c6gdQz/
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(18002099003)(4143699003)(6133799003)(261009223027099003)(13003099007)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(56012099006)(261021121427099003)(261022075727099003)(261026121527099003)(261102124527099003)(261022105027099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wDwPN4MZphie5KyDMPOonSzlkzIh6tLmW8vJ2wdXNx49+JIx7YliyjkPBsH8?=
 =?us-ascii?Q?nEVRLNPK9CksDiXGJgVdHQBMCj2ZDyZeWkVCoDZWTOYnj+O20SvbvoObLgEZ?=
 =?us-ascii?Q?j4fY9RFywB2gJiStwVyjYh7Vt5vYRIZ8l9QZws6b9ZG2tHr8wuEDcgCtq5S5?=
 =?us-ascii?Q?2IN7XFtl8+agH080VvRyOjD8N0V4FznDqNdO7EgKkipSQ90SigCbqOg8vxga?=
 =?us-ascii?Q?xQ50vcE4xbQcLQKGp/wg2XxlF/fId2hSHWzGQJX8Zumkx5bwRCVPtUwj/uw9?=
 =?us-ascii?Q?PiO+cbYtQ15DgrH4inxG4TLZQ+LxkxtUxdsKnFprIFZnsyFXahiGyl/Z8fgE?=
 =?us-ascii?Q?837PQzIDX9tDW6DniSsYfOVC2kITg2vtClnKMC01qJmHU4hj/l99w+wCwGcc?=
 =?us-ascii?Q?UlBCoBQfNTrqTUGwLBQZEQVhVNH+6HboaeM/TpgZpUIonmmTQGtaXtUs7R6h?=
 =?us-ascii?Q?q98vGkhj8LdAuO+u0YYco5cuQY/n+x83d71grNBG9j00D7bPdioI04DzrBaH?=
 =?us-ascii?Q?RhekxEk/NaMdGPst76vwMJBHURafEDC1uMNoBo4jYNgX8ataFQaN74dS+ft0?=
 =?us-ascii?Q?RMtW+iWf8p75Ak3ULJWpgXcKDgTOnZj6jn4z+EFnC3QkhT3FL45dV+ihJj8A?=
 =?us-ascii?Q?WF75JI+GresVGBf2UWLw6ppkzvK2GS/RiedxDBmY7ZGzgr5eiCQiFJCtiyU2?=
 =?us-ascii?Q?e6tbccAe+9qXpIAcP7atS3M9R7K/wme7a93Ny9LcxSVtPAO+sD4FIdypzVbv?=
 =?us-ascii?Q?hBL9JkDCpjZ4T4629quK53oiVxLg3gaOtoYt0deftPSErz0Jho18/jblsccM?=
 =?us-ascii?Q?te9wzfi220MdVmU8T7lGx0SmaroKtx2dfJeLFOSAkz+p0Jo7j44+qeGDF0lH?=
 =?us-ascii?Q?OjVp/+aiV8pt20AJE+1A2eD/3qwF/S3xI3AdSzYpOJ5SudWNvVhuN18FPSAV?=
 =?us-ascii?Q?gusUuQtUaUFlo+16RqCA9u7grTHBRfmAveUfxv/2j8cVM9zXi4mR8TYu6E8M?=
 =?us-ascii?Q?APj5GZTE4dLMjMpW8BR2rnVRhkBxANxt+wSkEs+/LhB5+VVlHkgneGwMRCMX?=
 =?us-ascii?Q?C+VmwIwoAoeJvFaSkgv4BCIspU84L6cARyXgzIUcTQmNZP3W5PrLa2waGN0s?=
 =?us-ascii?Q?3LRqaVfPO9TMdn4pMNg7IcRYZrXT5KupxUt+Hz5lRYvQabVOywDlRKaPRTkZ?=
 =?us-ascii?Q?oQOs/+iJNbRZNMJ+PKM0EvJybEMbpSlUYuj13l1wKEdOSqxvlPHXoS3xP6HM?=
 =?us-ascii?Q?frXWVtXpeANy4FsnjuhLyPAWAwiuBiMRKRNZkC5L4muEqQuSWmwMEmiKgpA1?=
 =?us-ascii?Q?DfNB/Ws+FvGv0cSpF3c1+LlqFaz4A/VUXg3+EHLuPtT6ioZuC316n6L5ykfy?=
 =?us-ascii?Q?BK6h2BL0FwjbHLI7fVhKOX9qCrU2xh2A19FhC97D4EDmWDa6AghbnnFwh7zr?=
 =?us-ascii?Q?bH/ch7oDESGnC2Dhk/ShSln6H+YhG59/YNYAR42Nu4LAkeqhOpBqMgj2fZ61?=
 =?us-ascii?Q?6QyWVnUQ75K3IN6IcDM9Du8ZarQzQGTaqmAIYpsHz7t/jYVjQXQr9hHf+YiU?=
 =?us-ascii?Q?2QQxWm/ju5HlOrP+WvaPDqaDmNypwKZDgcQxaoW02ij4G6e8ZSx1SNUY3AJw?=
 =?us-ascii?Q?1/oyhhh8ckiNdaKJvjYocFU+6kwr0bPN09Hs8RypZ1ERDmtythBrPss+BLk2?=
 =?us-ascii?Q?ONZzhyycuqSWfIPrcDbOViEQeq341gAKSH1aY6RNXT8L8AJRxdAhsPXIQ2eL?=
 =?us-ascii?Q?YL2diA6ZCw=3D=3D?=
X-Exchange-RoutingPolicyChecked: MNdmO62cIY3oGHbLMeJO1RzMEaS7N0qSlfnFLgj6amZRMlE85l9vDzgOT0MQOqun9uestJ3P7rWhTJfUCtdu3kOAzdx1np82E+01uBcIYOelkwf3CEk/2j6eFkWPNyzdevHw602Rr++IO9h9xGRwuKdBx/kbTheaNfX79DQo09+kucvp5dTTKIH6eb1NrBLF4VYZROESZ31zL9ygQKKix2dhtvvd4P1PU3gFev6ZjfEecfKQ/iSDFhkl00PudDaf7lBMZ1ivo2jnWYZ6YIg1mU/CL+RgQ/NMnexAupnRjnmSWMeQB641oY+dop4beoS9TYvMdlTjixJAGX0VNRTa3g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b40dcf4-71c3-475e-11ae-08df545553e7
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:29:16.7209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zmZ5zyIfYp+Lq3gU7h6I8SL4Oa3su3yE0xYrEP5BQ67im1iT/Oz9tSbvuxcpu3s8i2ckTLCjLphojNXYUH545A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7657
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 06:52:53PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] x86/virt/tdx: uninitialized HPA list node read in
>   tdx_quote_generate()
> - [Medium] x86/virt/tdx: missing cond_resched() in tdx_quote_get() retry
>   loop
> - [Medium] x86/virt/tdx: tdx_quoting_enabled() omits
>   tdx_module_state.initialized check
> - [Medium] x86/virt/tdx: missing KeyID-0 cache flush in
>   tdx_ext_mem_setup()
> --
> 

[ ... ]

> 
> [Severity: Medium]
> Now that enabling TDX_FEATURES0_QUOTE makes tdx_quote_generate() reachable,
> does its cleanup loop read uninitialized slab memory from node_head[]?
> 
> Both node_head and each chained new_node are allocated with
> kmalloc(PAGE_SIZE, GFP_KERNEL), so node_entry[HPAS_PER_NODE - 1] is never
> written on the final node (or when a chained allocation fails).  At
> out_free_nodes, the loop still reads it on the last iteration:
> 
> arch/x86/virt/vmx/tdx/tdx.c:tdx_quote_generate() {
>     ...
> 	for (int i = 0; i < num_nodes; i++) {
> 		node_entry = node_head;
> 		node_head = __va(node_head[HPAS_PER_NODE - 1]);
> 		kfree(node_entry);
> 	}
> }
> 
> Every KVM_TDX_GET_QUOTE call hits this uninitialized read (triggering
> KMSAN) and passes uninitialized trailing entries in the final HPA list
> page to TDH_QUOTE_GET.  Allocating the nodes with kzalloc() and only
> reading the next pointer when i + 1 < num_nodes would avoid both.
> 
> Similarly, tdx_td_get_quote() in arch/x86/kvm/vmx/tdx.c allocates the 4KB
> report page with kmalloc(), leaving bytes beyond gq.report_size
> uninitialized when passed to TDH_QUOTE_GET.

Responded in:
https://lore.kernel.org/all/axZ3z4acNtWldRAm@intel.com/
https://lore.kernel.org/all/axaSJDerunK2gB40@intel.com/

> 
> [Severity: Medium]
> Can tdx_quote_get() monopolize the CPU on non-preemptible kernels by
> retrying TDH_QUOTE_GET without calling cond_resched()?
> 
> Once quoting is enabled, KVM_TDX_GET_QUOTE reaches tdx_quote_get(), which
> loops while seamcall_ret(TDH_QUOTE_GET, &args) returns
> TDX_INTERRUPTED_RESUMABLE.  On CONFIG_PREEMPT_NONE or
> CONFIG_PREEMPT_VOLUNTARY, preempt_enable() in sc_retry() will not schedule.
> 
> Because quote generation is long-running, this can starve co-scheduled
> tasks and risk RCU stalls or soft-lockup warnings.  Adding cond_resched()
> in the retry loop, as init_tdmr() does in the same file, would allow the
> scheduler to run between iterations.

Responded in:
https://lore.kernel.org/all/axZ3z4acNtWldRAm@intel.com/

> 
> [Severity: Medium]
> Should tdx_quoting_enabled() check tdx_module_state.initialized before
> querying quoting metadata?
> 
> During a runtime TDX module update, tdx_module_shutdown() clears
> tdx_module_state.initialized, and tdx_module_run_update() only sets it
> again after reinit_tdx_module_extensions() succeeds.  If the update fails,
> KVM stays loaded while the module or its extensions are uninitialized.
> 
> Unlike tdx_get_sysinfo(), tdx_quoting_enabled() only checks cached
> boot-time features and calls get_tdx_sys_info_quote() (TDH_SYS_RD).  Later
> KVM_TDX_CAPABILITIES or KVM_TDX_GET_QUOTE ioctls can falsely report
> quoting as available or emit unratelimited pr_err() logs on every call.

Responded in:
https://lore.kernel.org/all/axaBD4yjKU7MmPVN@intel.com/

> 
