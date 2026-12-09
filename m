Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820342;
	b=FHnmEbJASOUoFl9uIWsbXwlgq0uPvNHjVkzKmYu0f4DE1LxtHIziE7A2lJ0ogZOXiEVD
	 R8QlZr3JhEEVWD0VVCYWWdvyin+ZEYrl2djf0kSf8FKz+chOdPQXOlD43bKfiGos01drS
	 khrFfFWZuF8tXZxTtZyOlqnQBd7+6fq6zxowUkIDT6RLF1edaZXEz7zbmsI42Sw66QtMK
	 FCA8GOgIfC5Xf9krm+gB3wfbK7aESV0fxA8OjHcb82AhrXK7tX4tka4JHxozjU9ZVkIDz
	 ytpgU+vlzyFs0N7I6MDRIE27PATGCs38nESOr9Aii4u/sdGI9T3UdM40u47caLJ0jHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820342;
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
	bh=L9Rx7rRxzXoVxIqNFeppMrW7CSzFdQiIcha62cSoPDk=;
	b=xz5rTWAiTozID/f0XfVGgYyNne1B5kWI6yhXCE0XOkivHTyDYeoCjwDd575z7qxdNeMx
	 bcc8P3IkHU2v0BLyD5nQYosmC7c8vstRRSzaHVNm3Q4tvYq3ECLpBiOK8k6k/48x5iPPV
	 xt2g/PVUAfbFDlzQdn/AaA1ZQLjXRvTz6x2P+41o9URO2w8WINdOg0fSE8b3LSOg0DS5u
	 AU7v3B4j+DstKyA9ctXPtmN9HnO/uhAu6de8osEqmvaOYoMCzZjFnbgX00oix+z7EzN54
	 ymBNznT/GnGcY4AHWYQaTiNVHvB7iu+/F9lnLuPyc3Ze1GxMzypdZCicKj7TaBuWylA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R19paWqv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5D8606A334
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 12:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5D8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R19paWqv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796820342; x=1828356342;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=+TeZC8fDzoidarwIrn/ZdYuXqUA7VXcsNozoYaSYPA8=;
  b=R19paWqvDpUr2FA/fjBPqyK+iCKlHOmvdKgTU1YaSqDP4Bkfd2LKJKzT
   IQQ3yd0LKr3KMLTR9jcOz1Dq9fhpbG2DTQnRVHGM3Qn2caIBXhHybKDn1
   2FLZ0DP7FraZvGkArYF7t75zZhBfTFiGwHSlMkxf3hsU57LoYFVcAG/09
   Mvq4RmLXTECvhvJNdZ8BQ7hvGnCpsP/7t+5jBlq+BCZttu1khadvfjwXT
   XPT6L/Hx8yZG9X0WJ3HiEjRbAPEomhAd6lbWiFWq+Yk4EDQrBn92yc21X
   qcj9JmOV7v9KZa5gpS3GPBqLCVl/U8NITUduwGGLpjUcSxQDFXDhI7FMA
   w==;
X-CSE-ConnectionGUID: JHjKQGo2SM2aNmTlMtL/1Q==
X-CSE-MsgGUID: HJsDq3SpQGuMsUpj3TEOdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="79554"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="79554"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:45:42 -0800
X-CSE-ConnectionGUID: A2JdHTKqQxWCpvep8MpeLQ==
X-CSE-MsgGUID: ebk/YtxISUCntrs4FbHLPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15395861"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:45:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 04:45:40 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 04:45:40 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.8) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 04:45:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i+gnrGz+lZoFB68t5fgeWjEanb3izNYc8x6iaX0cRwuXWhCQWMgjx4k6jN9ErnJJtUw+cNKHvaH95Rga4R2xH2+VSCs6axjuPiP/wRziuUPbnCe8Wl0y2QzyrGkPLVKtyRwgOSYYzEax81gtP6Ti3CX/1c1W1aa9Au8iBH+4zS3Rfj01T40ZXeH+9VbV3g+9EblOpaBXD5EeRtDvCBx4c1vnH+dXanPvxjVru6LpQwO+5C+pNL5mM0OKWbTUF4DcaO30DaTj6UACFREbWOkc1j0nX26TqeLJpBx1gHMkgkVa3/TC35VAHYMFFoL+h1dqFP219fyzevL+NBG6PcHhyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L9Rx7rRxzXoVxIqNFeppMrW7CSzFdQiIcha62cSoPDk=;
 b=Rt80BCQ3NkbJ6EhsP63WPopUuvzaMPvgzDXnJdESDp9ssqe8SXw0eG5olSo7dlnPu7cLWBeY66ZQhsYHEjiuWSYMPrm3ntH63J+zyLO98NxDVilKN+wgvWL/KkBv8+eSaPszhfT8V8W7P7v1ZeqBf44PlxUGYdWlGcqH0NBM98GUBXkTKjZeQnXqI5EGbgPeN0cC9NA01YEJkI87whqxTVxd+lakDFUSc92Q1TivWWA81ud/aQ8Olw7GJAcDaHADXAMdv/cPRoPbzQA9JGQz32z2O80iL8X9SAiK4gsdLZ0OAxzoEIY3tWT6q7szpbMsFFGAn+QYTXn0zEbzBobxGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DS6PR11MB845826.namprd11.prod.outlook.com (2603:10b6:8:4c6::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:45:31 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 12:45:31 +0000
Date: Wed, 9 Dec 2026 20:45:24 +0800
From: Chao Gao <chao.gao@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>
Subject: Re: [PATCH v5 1/2] x86/virt/seamldr: Support large TDX module
 binaries
Message-ID: <axlNZF35dni-_72z@intel.com>
References: <20261209083305.15163-1-chao.gao@intel.com>
 <20261209083305.15163-2-chao.gao@intel.com>
 <sashiko-outbox-258341@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-258341@kernel.org>
X-ClientProxiedBy: SG2PR02CA0161.apcprd02.prod.outlook.com
 (2603:1096:4:181::7) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DS6PR11MB845826:EE_
X-MS-Office365-Filtering-Correlation-Id: ce5e554a-d1b1-4c52-c0f5-08df55f24f8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|261102123227099003|22082099003|18002099003|56012099006|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: rXLxcH6s1xBXs/76jyPVrm1W9PTwG6YHlV6Xg2+mQso10KR8R82h2c+5JctYg2Lx05sOMiAgc8IUDhqbNHFFbIlB5meQJV9k/yQ3dPyjHk6Lg474j/I1w11ANU2B7RhakPjJ1S5wPNv/il9YCJCCK7oYdMAaV+A4cguYraHQPE/YluozG9ZYb+1XZiBBW/N4Pf237Yi/AzDeBbgt2agnCz+S9VfKq+MA2wT+fK6yshSnTY03jzsY+Od6GWKIP0aiJr3Z8p3Qbx5FiLZXw7KsuyGUL4yDZFkR0TYfPAKIJwgAFNkGxVak9nNmRfmcuwpDBt9nfY69VQSf65Y3sz46tbBeSBazxcC/YmfRq5Xty51Vn3ptneeZ4oxttEJNwxzTEqR2tb3lY6C0FU5whpoj+EnFVRxRBrXglaG3GKDhZmnTMw5FEm9OFvbipcMNHYKOnarpaK8HMgwVRyNbqxm9mXD3Wb92arsSkEkvcggPzfXaZRa+5BeZVvstt8BkXX/GbhuSvC7Qpi6rc8WOvyPNoS8cJSceIlGAmGxnClsdODMTpMvgpML2AxI9XXs04daycahtgtYhNvOv/ArWNzXlDGWjfO6XuIXzypUC+Wk7iCO0y11HbD1k48bzrVl4MmtqPbVZDcUBnxz8ivOLuHFYRVmURDnsYwq8rPNzCxHxSWw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+VZdaU1J0bJTqttjQcrogFjq6157BJKCtb0gHeBhYZVlaxRhZzTrt0ivSaPe?=
 =?us-ascii?Q?FPJUWTVtEqNUuonrfsnPKPrKQo/8jsoeBk9V+50bD9AV9zJ7IOBx8TRdbcD+?=
 =?us-ascii?Q?/kYLil1EhuxVdYActGqxYFgtyg3Zg0BkFl7XiC/1PATbqNlAGqe7h8xnuL9O?=
 =?us-ascii?Q?swz7eQMOLzJBfNS54arwXtyqmWXivwoCjtA27fWmoKqcNd4mdl980aTttR+T?=
 =?us-ascii?Q?XWRqBic6bE9pK+xehSu/VMtBBywunnoq754LUccvth0zy3WQrdbiR2/+6Rkp?=
 =?us-ascii?Q?z2m08BlSRlECpdPRn2tF4cHt+OwenVagv/+nDC1O1AI4NL6SjBw2NT1ThHAp?=
 =?us-ascii?Q?MlaNcaoVZEbvlgOzy4MyURd7OR6R+8iI6D59LNdssEO/4yDIC/58LeksaBFj?=
 =?us-ascii?Q?M3IVa0b/wwaZOBDedbG65JqnOnQGqazQxg4NSCcGuSjWLcIRKl0s5oyQ4Zw+?=
 =?us-ascii?Q?jSp7bhFpkDn7ODPyvoVzDMP5KYVZg+WQIn4lYE0o1/+mpcP0/7dgscwBHaWZ?=
 =?us-ascii?Q?a+eoMNXNWkgIfx3Dth5S887utdVfzK0ACdWFSFGpGzFurxL+D5xBBxesqEsS?=
 =?us-ascii?Q?huVpyehvdvf05it9ffZnU6m6p9/bNq/41MrxIGsq2tFyc+/g7HDZs6uIYMKU?=
 =?us-ascii?Q?UPNLRiyzFMIsvDwsT0cCJgK1zsefw0qjXmcoIB1Y++dPsGCNHPNTXDACdPlz?=
 =?us-ascii?Q?5lbgIkkpQzDtBgpI7mYxYInTLPky2qaoFBOL0DeE4U0VfooMvfZYBM6l1rBF?=
 =?us-ascii?Q?dZ52DLGiF45YMs2b9itIeoNiKeqWbZlXGDRlIr7Me7BCeQ1Jl/jOjFlK6Sam?=
 =?us-ascii?Q?CSIAkR2FC670hOPwl1t1pwlzBoxmvIB+gnR/gxLMu3wrhKZFowKPJl1has+3?=
 =?us-ascii?Q?u2QmQDpeaEPwyAGnHpWRQZDrAtKoNllyMlmfFdNhxbk6oP+pfAExPuIVPGQw?=
 =?us-ascii?Q?8gevOrF2bohzbw/gIBwS5ybJ2TuYFJg9Dnte9pN9S88Ei+D5UTDonSgriH+l?=
 =?us-ascii?Q?TgjLO9r/opmUPuLJwkcQfAFMN/BiK56lEOYVdBk1E6T2EeRLZ4JQPFbxkV6c?=
 =?us-ascii?Q?gmVvJ7FcvU3szMFSaBw6z/wXDgMjEahfx9W+JwwFqltetgfbksqPLZNHqmqa?=
 =?us-ascii?Q?IDdxn22OUVwX5sGqXBY9HwHpIpZK/vWwpSfOAZnXgjrwrrztybnIPAfZoV/t?=
 =?us-ascii?Q?8dfR5J7hRhZWGrxCBqlQmNPX5lT9EJv+5X4VC7L6XSAsVG45qqsbkFPLhcxd?=
 =?us-ascii?Q?cc8Ii8jSs/Z5zgh2zdIe3oXvSonsJpqOPl6jiDSdtGs0hkPosc63xjU5BBI1?=
 =?us-ascii?Q?pvZCGrqqSw4IszfWt7i9oT44l/YlVnrtaUgIUKfHkfWkO3yZqtW3LP4UEpcx?=
 =?us-ascii?Q?8VXl+QTkN1JMM5S6ghrwITfDBWHKa8saRIV41dkq/ssJH6jg7QObnAaGwrW6?=
 =?us-ascii?Q?09Ct74Rp2xqhhBDWK1Ey3LOv5TG6fXnHkzmv6fgykih97Cu9wqmARSx4Mo4l?=
 =?us-ascii?Q?PB/fhGWXLmuYQAGNHtQU4WWTjENjq40HYa62TVXbfZSxdO2y/uTF4mqI23BT?=
 =?us-ascii?Q?h2krhhic7M+NABzomIeTdM3N828GvC0d1fgSZSIFIijhfYDU9xCsi/baNmzO?=
 =?us-ascii?Q?sqejjsUmizVLMzmlPE1TZAJ3dkODexvHBP44A/uPRNBFkhDHnCkrrmeevdk6?=
 =?us-ascii?Q?nW1JACY8cpYTPywgOx4ZZKbFCKqBxrgGbJblqaI+Jw8MnFGLRRnT35W/4hJP?=
 =?us-ascii?Q?pYv/x3Rd/Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: BX02KOMlOaWkbflOPIL5NIgOc+/5Hq2S6jwEUg/ZLJcxRi7fvlwwGO/6sUgcMjVUoEsLMjIHzQyg8JG8n19g80P2U52CG4tlSXPf1Q9VOOMis9IhJKbvA2zEfc/Qzr1yN9l6m+DpIaael4sJMg2rIPUpPbNw9YUcpWObniRmXVbESvYpj8wjUvZrCqhwMbHF5BlMvbWj7Rm4A7CakOA1RA1uT4+f2dvwVLc+H9m7SkVnFULAf4CDTTaurD+DNrUNviplF2DEmuv1I09H5YqtagRT37/EEF0ZoEZAimaJLrc8wg20PKDQuN6Lp/rmzIpkZMk5o0f0A7e4Z3WK2EfRTw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ce5e554a-d1b1-4c52-c0f5-08df55f24f8d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:45:31.7154
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y1B/+Uj6k5Iimo3OC116ajUiV3lASRJOhA1ExH9PWa8tESF3bZRLORD5yIO0kVJ528+/c8RPaDEWRVT1HdGvPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB845826
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 09:07:33AM +0000, sashiko-bot@kernel.org wrote:
>> +/*
>> + * The number of pages in 'struct seamldr_params'. The value is arbitrary
>> + * and can be increased to fit larger modules.
>> + */
>> +#define SEAMLDR_PARAMS_NR_PAGES		16
>
>[Severity: Medium]
>Can growing struct seamldr_params to 16 pages cause seamldr_install_module()
>to fail with -ENOMEM under memory fragmentation?
>
>seamldr_install_module() allocates struct seamldr_params with
>kzalloc_obj(*params).  At 64KB, that becomes a physically contiguous order-4
>GFP_KERNEL request, which exceeds PAGE_ALLOC_COSTLY_ORDER.
>
>On a long-running TDX host where guest TD private memory is unmovable, if
>direct compaction fails to form an order-4 block, even small module updates
>under 2MB fail with -ENOMEM.  tdx_fw_write() then reports that as
>FW_UPLOAD_ERR_FW_INVALID.

I don't think this is a practical problem. Even if the allocation fails,
the running TDX module is unaffected and the update can simply be retried.
