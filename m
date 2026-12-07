Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629991;
	b=SYOnWV6hGbKuQdK5JEieGv9sbR2eQgsIdkNwtsL0wl3WDzm14tMES9BcXEW39kQcB6rU
	 EPWYX2ZyV55WsHFVeD0YfllAk2h6aAYjzme7vKIfb/SWXlhCDis/WUrFN1AidizzXQNLl
	 S4hnwnNOiB0pb6K3DJqoY2zY+ty34mpo2WRYDkdalYSSbLNXa1a8VyE+E1JkX3Y7l9Lvz
	 phV8oOcdyBlO2im9yMjtNNkk4uTb+FzJ/QcdL3IdxSZtMfN8d/uDThbNVAsfeQ18fpNFZ
	 rgyXdpzVaCBt95FIyW0YpEmBQJT2kfsJfr6JKqNETn5dYwso2V2mxjbhXYvSbMrd2Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629991;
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
	bh=ClnhjMtazwSjK1NEjpgkxTVzJtW3dUG8vT60Y4PKW5k=;
	b=Z5XuAdG8zoPi8B4aKBTIxAg5VYFY+ctMNzH3V3CcsbUkz8Fje5peZ2JcrojCDOP9eWYV
	 8JerD/1Z6DvRU/u4yhEk27Of6RZq/qJvTJYOlFxbUdNrwosH85tPjDdqdu21f16d/kYSX
	 sJvpGEl4tPHVlwSiWS6AloSt0ojfAO/z7RS8BqpY9FfCeAGDN4mUMc4JNNnhpQ3Su4AFv
	 55f9Q3pNIGjj2lohgbiRPiS2lrb3D2Yl7ILLCBAgd8sGGGjumilrDlLxf90oB7QNRjMi1
	 ISXj+cDf3eo7YCqPQeQ5I5t4etccAnpLkD8SFXuCSh4VFaj+eJnoT3upUetGdx7POPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGw6nOIL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6629B606A31F;
	Mon,  7 Dec 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6629B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UGw6nOIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629991; x=1828165991;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=ClnhjMtazwSjK1NEjpgkxTVzJtW3dUG8vT60Y4PKW5k=;
  b=UGw6nOILx0w3zvvNYA6MxOOr42TEX76DugWuxSf+ZricWUI57KT/8U/P
   GCj4X+WLvXeVYhdwkFIDN2Vr7Sddi6H0fpJF+LxX3sU0YlrkvYH7GXzWa
   ir47nxzZ3/inv+RLnIjwJVp33RIBh2RVqkrdLOkmvzQAYNwf+iHGZZZ+5
   mp8K7h4bCAPEk0REYHXr2rKQ1Y4TiS41zl5EcWyUxuRMjUa2i3rFLr2YL
   eoHc34YchS4o16fK4BDnDCrmo7OHoZfhKsHeQ65iqFmBUbEaRclHZJCRZ
   YsWsDZvhbicaC+K/XO08GNCikMb5TiOiPKMWy/2Lh0wMHVaC60+YZuQM/
   A==;
X-CSE-ConnectionGUID: 5e4vD6/oTGePImfE37tFzg==
X-CSE-MsgGUID: Z2ozphvkQJOOQ4e8f4BjLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5539157"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5539157"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:50:04 -0800
X-CSE-ConnectionGUID: 5TV+lFa6QhebK3I5yWwEGA==
X-CSE-MsgGUID: GYWzsb19SniC/TOPBa/2qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14750391"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:50:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:50:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 23:50:02 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.42) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:50:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UyDMgl7ZKvGQCOZ1L2uCKm7dEBTrsooanXLZqvQpf0K0jp6adAUuyB3hQ9oc7uRZJL929IIFy0kb9BvexQVRnOPhbOEsTr/GquXVTX0bf1lUPRARlcklYVGb1I/u38RBnGqfszZJiE5rXEfYL9X1g9tUsVyeLaK/YgSa/b41QLHnpNABDJIhQKOoD8e7fLsWczlnX7cRROu84a134S2N2KtLxkE2wW7jOzK3UshZGaFxbxX6Gv4chZrlb/D4hNINpdbwEdPGRxLF9ganaFOUBN3N6idLAACyE2zYqEUwVEndKb/L5J1B/GFMLDAHOqm84dLmgIiWRw/LuhGZR+sRiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ClnhjMtazwSjK1NEjpgkxTVzJtW3dUG8vT60Y4PKW5k=;
 b=sNiERQ2viOLX955v4BFpwJpVmdSypZVfJuoVod5t1+ODPcDVl06R454mPnCIUyr2W7d0qxItKCOyJCP3elFdJ2w5Y7Jv9/ZuYE4lwfwFj5/o6Ixz2y0gj6DmERIy1NSXhFYsc2Mf+6xMeTh8Rhz+RIiIh6QAmW63oR5m3N1dNpUmNo1o4zpaVhwwT83XHgmAyeKbyxIr8cb/osVige2U/+P8zqrtJCXPTBhA73L1JzZSHpJmlFhSA6v4FGnRHtlBbkMIBN2/S+ZgoukBMOXbrlYf4PZxhDuZDaSUsuD/K8lG0tOt2830gCOFdEHI9GxnENdeYh/P6IlvjlafWpr7/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by LV0PR11MB9814.namprd11.prod.outlook.com
 (2603:10b6:408:382::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:49:59 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:49:59 +0000
Date: Sun, 6 Dec 2026 23:49:56 -0800
From: Peter Fang <peter.fang@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, "Hansen, Dave"
	<dave.hansen@intel.com>, "kas@kernel.org" <kas@kernel.org>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"seanjc@google.com" <seanjc@google.com>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, "Hunter, Adrian"
	<adrian.hunter@intel.com>, "Reshetova, Elena" <elena.reshetova@intel.com>,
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
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <axZlJPWadAWJbmQX@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <59e339fc-c9b9-41a3-a03e-24e3f4a35482@intel.com>
 <efaa3883be5b8c06942b3d7c7a73415e7012db34.camel@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <efaa3883be5b8c06942b3d7c7a73415e7012db34.camel@intel.com>
X-ClientProxiedBy: SJ0P220CA0006.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::29) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|LV0PR11MB9814:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fd9fa6f-23f8-4936-470f-08df5436b153
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261022113327099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: eCurn8ZvonVravt3xb7AeBwjWefDg7IWiEp5Zh7t0kUBPn4npw4rh7zF6AZdk6bes8w9ypip5fAKe4+Jo8zuHLvaDRF06ZWkE2RgRMwbH54bqXPSc+IEufPvf/kkrQYFBc+zmlzqxwaZtqE2acy7WgFDuohu+KeAEYBIsVIQDn+9d/TR7WtGXEkOfur8qx4LypiIX6yDSPBeiSBcODsjRibERpJ9yZuVkI2yye6mxzJiM1YyYCLcHv9enONuK1pu+aFbUw/XkhtTt9wmksj4oSuKdfLVx3Z7cb73GtTFJDq1lC39X1q4h81+sXBMyQKjWwMdSfOmW8PVAtds3R9YZ5L2YR+lihE35BRMY46Pzl0JzyvQ+k/5dGGFpV3uizlcFqA6+uNPWv1WEcSTeXZ1xKRXDFb1WRCwfYzwgDTNNatzj+zfui7Tw8wc+JhrN07gdvU4MDOB3OAOzRRvKk1IRWbkOFjwHxbyzCMGYdXRoOjzwkHXnF36rApw3E3VPaXn5yCJK4p9sZVDSB7Uixs3KIxCdkUYb6mNQ0T1ZJj5AeGrjSVqGYS6twa5gExEM7+5g3eFhWEM4awx89D0B0c8pT+uOcz2F1aqOSf1cmAPv3acLosdh+DsiR0ZcSDGJ7/c
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261022113327099003)(261026121527099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2lFdkJoaGphR3oxb1pkNWRadXBUeXJWdW1ITXB4TVpRMytwd2tSaHB1OFBn?=
 =?utf-8?B?Z2NTb1NFYmpVTGhyY20yeDNWSkl4cEp1UlJCOWNqa29MQmQ0V1RLU2xIQjVG?=
 =?utf-8?B?SG9HNTUwYUtiMDduczNJTDhxR0ZuRitaVGVVQ3hVS1N0a0JxVEhQWFYxK1c0?=
 =?utf-8?B?SlJ4NExEczdjZFJlRTlMaVM0c2k5VnRDSWpzUFpWVkE4dWJjWjI1bnVEWVlF?=
 =?utf-8?B?ajFJSTRPWDZvWnF6OWZrRSs4bWptQWlRRE95YzRpVFhSalR2SkIwdWduOUVr?=
 =?utf-8?B?elJwNllBRGFodXNmdmprcTh1K1BFcGUzK3g4VU9UM0tuZ2NwbDNKRWF5a1B6?=
 =?utf-8?B?djUrNy9GVlZsajFYcnhWL2NRTHZNUTBZbHhmTk5PYllDcEc5a28rNnVOdk40?=
 =?utf-8?B?d3poSnQrZjVsTzRGZVloVW5HN04xVXBpWklYTzQ2MzFVOUdUSEEzT2V1OStY?=
 =?utf-8?B?aHlIUENKV1FxcHkvUW9GMFBzZ2pwWDlteWZLdFBrSmM0cGR6NGRGYWpsa0ZV?=
 =?utf-8?B?UVI2MjhOQkd5aTlNSm04QmV5S0ZicGxsZFNQR1dubGxRMDlIV3laZ29Jem84?=
 =?utf-8?B?WW9IUmJQejJyV1lManFwY1poTlpOakxyekdteW41dUxhclY1M0k0YUM3cklR?=
 =?utf-8?B?YWI3eXZGZzM4Nnc4R1ZUUVI5bVozcTl6RmczQXJTRStYYmZpcDNwaFc0UWhy?=
 =?utf-8?B?R0IrdWU2M3FrZGxlZ0o1c1NHbVg0RnBzbnJBN0NjYVV5S0dHTEFzM3FYdjdv?=
 =?utf-8?B?bTFTaElURzVybU5XSUlzSE5hMHR0b0o2L3NYY3o3NVpDMEtQNU1mN1VGek11?=
 =?utf-8?B?QlRmSTRBNHQ2YTBTZ2FVdlNnM1RGU1R5d2pGSDdDT3RkZ3VpZlZYVEEzRFU5?=
 =?utf-8?B?cFQ2K003YmJUM3RGTkdjdTN6b3JZSXlIWEdXZy9EVnUxYXQrMythNWMzR0Rx?=
 =?utf-8?B?bGhOY1V2N3dLY21pYi9JLzVjNWFaeXlEMWxKdzdrU1JWL09WT3pWeW9OMkhI?=
 =?utf-8?B?RzJOWU11bjBQbWp0dHNvWTc5VWhjS0VRVERPZVYvVFZZanB6ZEQ2djh6QXVH?=
 =?utf-8?B?aTZoRlFObEFkbVVnWXBtb2s0Skh0R1plWWNuOTlVbGtNWWR1NWJpM1Zvem1N?=
 =?utf-8?B?WVN5ZWpHNEpIQjJ5bzY2eERqelA0V2xyNHo0WHd0bFJYcXRhVlNTNkhydFpr?=
 =?utf-8?B?YnQveXZaRVJndWZrZ2ZpVUhmaHk2ei90T0h4czdrUUZkL1orVmVXV0ovZHF3?=
 =?utf-8?B?T0xqam00eXV3QysyVURhTkhDZ2d6WUl0aDhpSk16RW85b29xMFVmaDRrVmlY?=
 =?utf-8?B?Z0pPY050TjIwL25NUDQzSUNlVkdLYmI3T3RZUnRVbG40RXJXRWFlYmd6c005?=
 =?utf-8?B?VUZvb1VGalFzNExaeU5lYW53cnY4UnMyVEFtOGxuSFFDbnNMT25nR0ROdEx1?=
 =?utf-8?B?Z21yYThwUk5Gb1VGNWxzaG9aNE4rUlRhTU5hUUpUQkltUlAwWUVaN1E1V1JW?=
 =?utf-8?B?MDBBK01WR3RFcDJ6M1hYaWFZeldTaVI0TEx6VVI2NmloSm5CTTlPeWJWYVEz?=
 =?utf-8?B?MlJ6MUlIRGptSENvSUQ1TVhCR0EzbUJkUHpPYzFrVEo3OXYzYUVjSkZJQjJB?=
 =?utf-8?B?d29QZWkwWS8rOFdFWVZ1aVdzaC9Wbk4yMlRDNTBuYVhpVEF3dUgwa0tWdU4x?=
 =?utf-8?B?dDB1UkVtZ1JsczN0OTUrSkFCYkJSR24vN1hIaXJsL0VheTJQVTh2K0JGa1dx?=
 =?utf-8?B?b3BhQW10cm0vdXVQTEUyaXU3Ynh5RWU4c0Z6WXZQUUg0NnEvK1hYLzhndGUw?=
 =?utf-8?B?RlRVekRlWlBuQTVBMjNOTVlvUUQ3NjkvdFo2QlBEazFOMGtLVDN2QVNsdDJU?=
 =?utf-8?B?NmtJditsSERnSEtsb0JmNUlpMm1oMnlTSk0yOG5YS2dpb0RvKzJXQUkyYjFh?=
 =?utf-8?B?KzVhOXhhWkdjTjU3bGlHdzFjUzhONnFaRzNCckMvTXhib2lVNDdKTjVaanht?=
 =?utf-8?B?N2lZWmYwMmVEeEt2aGVrVEo1bFJrNXQ2R2xQVUtPZWRUMllERENMZ1hGUzR2?=
 =?utf-8?B?ZkxBaHdRVjl0dWFoN3d1bUtVTXBxUDBQU3VjSjZPZXpwNDdRclBlbDlxeHRl?=
 =?utf-8?B?N3lUeUx5L1BDWk5GcHZpSWxFZ0c1QWxNdmhaYmo5d1c1Z2xlUWZGaUtEb1Qz?=
 =?utf-8?B?d29UeVBrVVBlY2ZmZTBjdnplaEtQK2xOMEcvWnhuaHUxSkR3bWFzLzM0aVVv?=
 =?utf-8?B?d01EczQxNEcrK0ZieTBtUVZxUzBTK1U4RWVjbHdOS1NQdVIxYkdKUTYzSVN4?=
 =?utf-8?B?Y0ZXWFRwdmNmVEN0Q1lFd2FrdHk1MldBZWluNWJTRy91RTFKRkpaZz09?=
X-Exchange-RoutingPolicyChecked: Y/IPeXK74XwNlXpAkKbZ6TaeAJs23hjKHkC9nz+y3V4pfDvILlew8jgQjGl0LqDIz4SbpnIJYdPmMwNsPb2LVokKq2uHS8iNhT3IFUmHVpI8f32CKtNjKWgShkim9b3eS48QiCDrFsEd/XoAy8qIEf5jl9BhPQveZ4Oj3GXxcD0Gmu4lI8fEJxKm8rEt0NUUUI4SefnHDPPjiDBZxeMm1Fg0IJvUir2eYSjnI0F3zj3HmIs17cQyzzunPTti+c0S3isvfVoslnEXdzrE+9WRkWMv7m5huNpm3WyUEXSG/dugReMtuceSNkNYv6xhDMJgUUkvLrnGHR+KQvgBucApaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd9fa6f-23f8-4936-470f-08df5436b153
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:49:59.0781
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TfAyBzougDQ0yh6wkLP9niid7UXtrU+TANH3Cyinu3KU1/Iza1Gr7uh1jGZANFENEgbhnFkGR9xefjMFHuOvyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB9814
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 02:02:49PM -0800, Edgecombe, Rick P wrote:
> On Fri, 2026-12-04 at 11:15 -0800, Dave Hansen wrote:
> > On 12/4/26 10:18, Peter Fang wrote:
> > > +	/* Populate the linked list. Allocate new nodes as needed. */
> > > +	for (int i = 0, pages = 0; pages < num_quote_pages;
> > > +	     i = (i + 1) % HPAS_PER_NODE) {
> > > +		if (i == HPAS_PER_NODE - 1) {
> > > +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> > 
> > Did a human write this code?
> > 
> > Do the humans on cc like this code?
> 
> Oh this is horrible. Was the intention to address this from Nikolay?
> https://lore.kernel.org/lkml/d13c4073-b248-40ac-aa28-1c0dfc6b9043@suse.com/#t
> 
> I don't think this is what he meant, but actually I'm not sure what he did.

I incorporated most of his comments and then did some refactoring.
Compared to v2, 'i' got a bit more complicated because the node pages
are no longer virtually contiguous. And I renamed 'j' to 'pages' to
index the 'quote_pages' array (in v2 'j' was an offset into a virtually
contiguous buffer). I think putting two things in the for condition was
too much.
