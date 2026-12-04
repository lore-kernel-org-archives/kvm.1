Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421869;
	b=2m6TVIShR0Pj5yFbVH2WDG2r+AB9PcybFyPwgcIStjIbv47M4wnR/Xt8HKk4NkBA1FlG
	 pgxK96euMReQyH/v60i7pmJG7X9/Cqa4JVQi+d8pE29ulAB7xlUe04Kr4wJhbMP4mfrgd
	 KeUeWaCfYlhDlnuYMkm0QJ4tp9+Ha3dfw0W/Kh1BDiVd/dy/ALTgUGaTLnvAQPeGeNOYh
	 LhM2lE7TjlEBfBywj9mu+UsxHLmzNF9993AvicbnFlI+juob/ppRdFymyPOlsoEI3oDLH
	 CzLhs7jZpQhLjeZCPJr7Nloo3YHkn0zOiK6SW2njRl7/8G3XEVsv+nf5r0bpOzWRmmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421869;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=+e9fu//jXDjhBnaeNrGrvHybVhfagOzQn0Yd0lqP/uM=;
	b=ULbkQxwD2HmzJ/CY9cqqX/fC+gpjBIx+BZ6ucCPDZ7D7x4MIuySxT46/60/q+5dnDU/0
	 hagKSRxQM+gCv6K70pN8buErbnMDeH8pTpmo/lCUWCLjNiBAJ7DH9xRTY6XngQKphN0b9
	 x0NtZkPk3KHZpQX4pcfMBFHpWr8f2K17qsEK9IANpvJvAkPP9NydCW6ekQPMGGFHYllz6
	 fA3j9XmuCk8Y+ABFjAd5p4zv3EYEUfA+jOgOjoln/q354zl0QBMbBsBXfiH9+xv3aAlkb
	 s/1vbyRLobbDZwmawrv7UFLxaQPfgzTYsPx2pIVjzdtnLBF0ZWp8XlwkVAvNdCYJ34Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PPgfwkvm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD39606A335;
	Fri,  4 Dec 2026 22:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD39606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PPgfwkvm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796421869; x=1827957869;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=+e9fu//jXDjhBnaeNrGrvHybVhfagOzQn0Yd0lqP/uM=;
  b=PPgfwkvmkzVuDa4uHKCKv6Q6VPCQvgqeIhkBvhTN2S0mR1N001sqgwHc
   NJGlQJoQ70bkAztL+SyORMrUVVsPTrL2gGeqGJJKIp549w5HizGBtZezp
   5J1gTDu25nzMec+3NeLI4ICyddW7ULU4rVGqsj8NfsbjLuuCSHytRFCbE
   /+MVTpBCw3ORgmnIJOFXbqpl6ivi39lizfl1BMmoNHiS0qtSek46pRcwf
   OZIfAEBqYHPWB24FebQri4DmYO+jH57Wio252mGXoeyI8BYrYOEd51eh+
   39B9qetGJ5XvDnjWfAi3Pxm65WH4mdeL6LpaHxP4lkyYjMvcYxrTz8p7A
   w==;
X-CSE-ConnectionGUID: 7EaJa9XSRmKvG1vqk+K3DQ==
X-CSE-MsgGUID: eefzQNapS3WYAVtCojKk3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5431846"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5431846"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:04:29 -0800
X-CSE-ConnectionGUID: jb9PoGOiQ+GQbehimleYGg==
X-CSE-MsgGUID: r7i5Fh10R3yUqS4nEHwHBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14203910"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:04:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:04:27 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 14:04:27 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:04:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aujOrQZjK711OYy+X9WYuzsVBw/OIJiIRe9AG45YgLEBRBDsgaZkJPrXUanoVJ7W79dtTl9ReH/Zi0Bt9SoeCnXsQYaQJdmVN3vtCXPlatC80yDb7tZ+SGBsTqfM1HqXONhVJ4syCTzzEDybdMUwEb9QTM0tY1b4D8hcFQ+63dnYtzI71gOQ49maetNglUrmTlbUw2T3SLxwvp33psbAWHM4b88hMpJABxNG/gUIVgC5AY1S8mF0o6JOBE1ieXtSNIOQMC1EvQ8jFCqy8U6ggHBBFX5v+U8+8ycr34cH7f10eYlmqZzFnBBxKczDq7kwAatr02FjTyKC7YKMXGR3mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+e9fu//jXDjhBnaeNrGrvHybVhfagOzQn0Yd0lqP/uM=;
 b=QUCD3qa4R8DXos4psnqS+BXe+ZFwiMg+mqiiiGJErS5gxRvptcVUqUuoR6wH43RKw7U4FsxzQdIUy16r70lQcf0GI8CVIkKDiUlJYy8JmnrsqTnaasKgAx5HRiGTEkXue3gu+dgfGfLdtACbrhwE0NT8ebV3PEkdWaAdoWDLrBA6pyjeiM0bUNGtmMz2pnPzZyk+yTUtFYBP6LhtpmcY354/eyIpueXs5zlNzyfqxjRHouWNH6tXClvBHkVli6CnW5uN9ZrHZthvEvJx+0pCW0vl/FEI+2MiRIjFkZiugMAOxrnRXOY7xqnHpsHaQb4RJzYeyW6GNyYzGdnTMG/3uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS0PR11MB8229.namprd11.prod.outlook.com
 (2603:10b6:8:15e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 22:04:24 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 22:04:24 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "pbonzini@redhat.com" <pbonzini@redhat.com>, "Hunter, Adrian"
	<adrian.hunter@intel.com>, "kas@kernel.org" <kas@kernel.org>, "Fang, Peter"
	<peter.fang@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "seanjc@google.com" <seanjc@google.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Reshetova, Elena" <elena.reshetova@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Bityutskiy, Artem" <artem.bityutskiy@intel.com>, "Maloor,
 Kishen" <kishen.maloor@intel.com>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>, "x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Thread-Topic: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Thread-Index: AQHdhBxRzzui77+c40SfiXR6w/bjh7dNaQMAgAAFmQA=
Date: Fri, 4 Dec 2026 22:04:24 +0000
Message-ID: <1a9d23233a1cd68b65c9ab6fb98165ac53a28eb2.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204182022.324230-2-peter.fang@intel.com>
	 <75eabe4d-00c4-49d3-9bff-54fe9ac29eb9@intel.com>
In-Reply-To: <75eabe4d-00c4-49d3-9bff-54fe9ac29eb9@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS0PR11MB8229:EE_
x-ms-office365-filtering-correlation-id: 0cee589f-25b0-4200-eaf5-08df52528e8b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261022075727099003|261021121427099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: lmYn3/jrKL02+b0R7xOV/7d+dLDMF5J5SSF1qn273nYNLEEnfgj5b4arjWxmnY8xmiZ2Hw+iYtr2WMzZVrXMgBQENi/MODZTnCoi36BpApbFiK7tcsEZCH1WQI8qYD8K9jY7VmHH/8r2ThnpHUo7g7YexvFQzuVVEB9IM4GX45bEgwLBmKiUggSUbgihvG9s1A/Cas1oA03pnG4rqiYJXQ2J30mR+aq2yD4KXgpZuEVWevMuHEK8DWR6aTulvRLN2P9UJqdz591dzQnBa0EWAlGE4FyYRBwminOQepShjNB7PyLQyzdaDDO627oTPruyjQJ62y26HBGx+jsbyaEBvmILMMh9x+PzQlwYfY6maMUnmU5ZTkKLkYej46DtJjje7sDjDI8O9RwZzcR6MoJk/ouaF0S5MD32uXl5F0M9jr0h+Rwy4IehujOSvOEcW8WnXspNy5RJz1sxWHX4kpUdDnbkEMMnLFB7Z28L49jP7W8AGD6oREX+oErdg0YlF/xJY+9aqm/j/1UWLKzicDlGYomM+XCqP9hOdElpUI2WrBI9A1CoPK9XX+z3sWq7MMlq5WXV2ATd1N+vvdJyO3i3qiuUgvE5dSqGR/0VqDyJpYQVveHUKxhKpEDVXpkC1KEbeqHfxzx0+4XiST8Q6/kk7xYQIjrlpu3ua8/Q4clp4VSX6Jt1QSB8ZnI8LyJlemKpheLWhnjsIA6/vYFeoOOTIQ==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?blp0aE5BQUtMS0t1eDVaQ01WWnY0cFlMMXVJNFh6Q0VFT1lpVEFGc3dFaE9H?=
 =?utf-8?B?TlJZd0dvSDZCTjQ3bVorNllZT1ZKUU9LZmw2WEd4bW1CYXRPUEJUSCtkMW9v?=
 =?utf-8?B?L2hRZVFYUjZzRGhteDNIcEdReDZ3YnI3Ni9JRlVpdVFZYnJnT3pGazhqMFBj?=
 =?utf-8?B?SWNHVHNGVjhvOTFGM011Um1oOHhIZlhIQW9YeG1YMWpWNXFiUTBVQm1NWms2?=
 =?utf-8?B?R0ptS2h4d3BVS1huMUwwVURZcHJDdjh1NlUvNGhYM2lNUWpzb3hxZEtVeHVq?=
 =?utf-8?B?YjhvY1VYU0ZwNjRDNGRGRjcxWVhsS0IxdGFkZi9nVE83OUx2KzlhWmthaWJm?=
 =?utf-8?B?YjAvL2RtUTRsVDE3S0hTQlh6aXJ4cHF3aXFyazVQS0JYOXFOb0s1Ryt2MmxN?=
 =?utf-8?B?QTRUM3Z2QmswcWpLRUZLR1lLK3VTdW1WMk4zbExwZmNDT21YcWlSUkVRRkNI?=
 =?utf-8?B?Zmd4THVJLzFhTTUzelVIeC8xYStDdzJQNE0zMFhnVll1ZHBHcTlYV3FUajZN?=
 =?utf-8?B?UTYwZXR6a2EwM3BHOGtmeGRaLy9IRzZ4Nk1vZGliWDBHQVNVT1NkRzRPZm41?=
 =?utf-8?B?TkVpNWdyVE0yT1djVjdvSURxaEpzV25HUjBCa285b1p0M2ZGRDJNQUpqRnhU?=
 =?utf-8?B?SHgxMWdHcHZxQjJOK3FrbjFaT3pVRVNQaHY2T29nS0ZmelE3bEg4MEFWNEM3?=
 =?utf-8?B?NElnVDVJVVFTOWZBQTgzVWlpRjZjMzd1dG5nL251VStHZndkbE4zVGNFVzQ5?=
 =?utf-8?B?anNxa01pYWxTTDl3eWJsME9mTncyT09rYmkxRTlub1FYeG9uYlkwSjRjWWkx?=
 =?utf-8?B?NTJMOEZYNE9vdGhIZitjZWZxcm5PTnNIWmRldmF1enZTR2Y5VnpEbmlZRWVL?=
 =?utf-8?B?dVN2Tys0cWw5Y3Z3YzdTMlZkUVd4Z1NPOTBGQm9HWE1sUW10QW5LYzlEcnNh?=
 =?utf-8?B?Y3duNDd1dCs1elV1c1ZEL3dWTkJWOHc0NlVuZXJ3THExNnBVRjl6Ri96YzVm?=
 =?utf-8?B?S1RCeitSZU8xVjdCRE90ZXc4UVhnbGdzWXp3UE43TnRQaUlWTFczNnA5OHls?=
 =?utf-8?B?WjQ0Qld6RjlDSnF5aEFyOHl5R1F1Sm15MjhTRUlNYzI4Q1l2Z3BvNFRvOVJO?=
 =?utf-8?B?Q2MrUHUwb3VHNCtLbmZoRlo3cVNNTlMrZi9BVzFaM3o3N1FHN3QyS2ZIb1hP?=
 =?utf-8?B?NjZGOVQwUzlMRkg1Rjh0R0Y1ZUk0ZHRSelRZbnRSMDRLaW1kWXRLNXlxNFd2?=
 =?utf-8?B?alhqdHI5Q2Nzbk9iVERhb1R1cVdZNEVPdmF6K2dNd1FMdG1IUDdwNXVLTlZT?=
 =?utf-8?B?NXRydERiWVp1OFNPMGxEZ1RWSVV2eE5BRm9LNStPayt4OUkxZTBaMGYyMWti?=
 =?utf-8?B?UzVHZEFPd05zdjdZaThWVW5PZmhuMEZCWXdaUG9BNUI0ZU9OQVA3QnJTaHZu?=
 =?utf-8?B?ajd1K05aZ0UvUGVpTTMrQlFjZlBSaFIwQTdhN3lGNW15UEJDVVJyM3JVZjZC?=
 =?utf-8?B?eHhUWW0zWHNtMU8rNWpRY3V4dXlrZ3B2ZzJvRFBuUXBidjA5R2VHdkRIZXN1?=
 =?utf-8?B?WXBIVFdHT0d0Z2RRbUdIZVQxN21HOEZqWmgvb3ZSSXFMRnNmdU03VHpocU1I?=
 =?utf-8?B?b2N6TjF5MzdIWWlMcE5ucDh2UUROYTNIMEE4TUJWN0E1SDE5cmljTERmN0pT?=
 =?utf-8?B?U0ZhVUFVWDFwTzluQXlPdGJXczdwbG1Hem1UQ3FiNnc2TnJGRXZmUWNnbXBt?=
 =?utf-8?B?dDZwR3hxbEo4THJHNTYwbUZEMXZVYjNSdkxWWjJRaHJkcEtSdCtSdDhxS2tJ?=
 =?utf-8?B?eC85RnVSL29IaXIvMlp4R2lxZkpUbVZBdk1LODIxeCs0a1FSbW1RWTRjT20r?=
 =?utf-8?B?ZkdSYUpvc0xWKzdUakFMenkvdWxlTlE1ZmdkaU4vaUR2bzNiTldwcUJaVG5o?=
 =?utf-8?B?NXpqekhpb0EyQ2ltNXRtdHpJT3J0RUVMWVUwRGNmdEduVXQyVFA2TGZQMFd2?=
 =?utf-8?B?T3Nka3V1djBESkM1OG5XNGVhQmhBOW1kYTd3WGhzL3F0VXZHUDV2ZHpHdS9B?=
 =?utf-8?B?VjlPQ01ibjJHVGJEeXR2aTFZS0tqUUZKOUFHMHQvZWZvRzNERHNtMUVaNk5Y?=
 =?utf-8?B?aWkzYTR4bEJieWsrd2o3eU1WL2NRc2hxMnpUUW9NcHNCQ0NOTE1HVktKakV4?=
 =?utf-8?B?Qm9XZDNheE9rN2NjcGt2SkVMMU5EdXcyMk5WdURpRHJON1k0R01KOStYYnBS?=
 =?utf-8?B?YzNUUGFtanlIRG9Gdkh5TkkrVERPeGxQeWtSWkVacGQxbndyUXhqUmNvZzBl?=
 =?utf-8?B?Z3plckVwc2VKVVNPYi8rR3prMEdkcUFKdFNJMUxrVGpLSUpueEZTaHI5Yitn?=
 =?utf-8?Q?iaAoZdHJgSzK2cZU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <07D4B6DC68F9794882DA3D636445C78D@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: adwKYefuRWJQm9F88/HE8ZRQ2PV5Jm1/hqxTQoOmpCRXjwkYx+Heg8knNk88lInPmuqE2sGnpD0iesFF9Cn+RTJVoc8FWjHM66pnRe7xMJV505w0F0N5G/lNNiR8HrH0TF8pvOUmBhHPIItxiaz2rlWwsFKrHjs95p+vYMGGVGrDlskd/cj1Kjp22VEp5u2dTvVyN8rlUGcYhpl0UzKjsa2WFvnoxXWGPmiQQDAMi4lblJIYsySZ//j1DqLvH6q51TittcvtsiUZ4LMTPWeOii1e6uu0XBcPIGD2s6Ual9rJN5WoCbkl0aVsonl+V1Akw2B/8dshYQEHiISACxJZzQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cee589f-25b0-4200-eaf5-08df52528e8b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 22:04:24.2081
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PBYj6Txm8SIydDgBqIISEdzoA91hjYrssHfQ3FyLaFFvxfHdzvBiGB98Mg0zoXyfRkbcOFIdmgDbE+Lz8Zr5razWWhE71mO3hsNaLRfv86k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8229
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDIzOjQ0ICswMjAwLCBBZHJpYW4gSHVudGVyIHdyb3RlOg0K
PiBPbiAwNC8xMi8yMDI2IDIwOjE4LCBQZXRlciBGYW5nIHdyb3RlOg0KPiA+ICtpbnQgdGR4X3F1
b3RlX2dlbmVyYXRlKHN0cnVjdCB0ZHhfdGQgKnRkLCB1MTYgc2Vzc2lvbl9pZCwNCj4gPiArCQnC
oMKgwqDCoMKgwqAgc3RydWN0IHBhZ2UgKnJlcG9ydF9wYWdlLCB1NjQgcmVwb3J0X3NpemUsDQo+
ID4gKwkJwqDCoMKgwqDCoMKgIHN0cnVjdCBwYWdlICoqcXVvdGVfcGFnZXMsIHU2NCBxdW90ZV9i
dWZfc2l6ZSwNCj4gPiArCQnCoMKgwqDCoMKgwqAgdTY0ICpxdW90ZV9zaXplLCB1NjQgKnNlYW1j
YWxsX2VycikNCj4gPiArew0KPiA+ICsJaW50IG51bV9xdW90ZV9wYWdlcywgbnVtX25vZGVzLCBy
ZXQgPSAwOw0KPiA+ICsJdTY0ICpub2RlX2hlYWQsICpub2RlX2VudHJ5Ow0KPiA+ICsJdTY0IHI7
DQo+ID4gKw0KPiA+ICsJLyoNCj4gPiArCSAqIFBhc3MgdGhlIHF1b3RlIGJ1ZmZlciB0byB0aGUg
VERYIG1vZHVsZSBhcyBhbiBIUEEgbGlua2VkIGxpc3QuIEVhY2gNCj4gPiArCSAqIG5vZGUgaG9s
ZHMgNEtCIHBhZ2UgSFBBcyBhbmQgdGhlIGxhc3QgZW50cnkgcG9pbnRzIHRvIHRoZSBuZXh0IG5v
ZGUuDQo+ID4gKwkgKi8NCj4gPiArCW5vZGVfaGVhZCA9IGttYWxsb2MoUEFHRV9TSVpFLCBHRlBf
S0VSTkVMKTsNCj4gPiArCWlmICghbm9kZV9oZWFkKQ0KPiA+ICsJCXJldHVybiAtRU5PTUVNOw0K
PiA+ICsNCj4gPiArCW5vZGVfZW50cnkgPSBub2RlX2hlYWQ7DQo+ID4gKwludW1fcXVvdGVfcGFn
ZXMgPSBQRk5fVVAocXVvdGVfYnVmX3NpemUpOw0KPiA+ICsJbnVtX25vZGVzID0gMTsNCj4gPiAr
DQo+ID4gKwkvKiBQb3B1bGF0ZSB0aGUgbGlua2VkIGxpc3QuIEFsbG9jYXRlIG5ldyBub2RlcyBh
cyBuZWVkZWQuICovDQo+ID4gKwlmb3IgKGludCBpID0gMCwgcGFnZXMgPSAwOyBwYWdlcyA8IG51
bV9xdW90ZV9wYWdlczsNCj4gPiArCcKgwqDCoMKgIGkgPSAoaSArIDEpICUgSFBBU19QRVJfTk9E
RSkgew0KPiA+ICsJCWlmIChpID09IEhQQVNfUEVSX05PREUgLSAxKSB7DQo+ID4gKwkJCXU2NCAq
bmV3X25vZGUgPSBrbWFsbG9jKFBBR0VfU0laRSwgR0ZQX0tFUk5FTCk7DQo+ID4gKw0KPiA+ICsJ
CQlpZiAoIW5ld19ub2RlKSB7DQo+ID4gKwkJCQlyZXQgPSAtRU5PTUVNOw0KPiA+ICsJCQkJZ290
byBvdXRfZnJlZV9ub2RlczsNCj4gPiArCQkJfQ0KPiA+ICsNCj4gPiArCQkJLyogV3JpdGUgdGhl
ICduZXh0JyBwb2ludGVyLiAqLw0KPiA+ICsJCQlub2RlX2VudHJ5W2ldID0gX19wYShuZXdfbm9k
ZSk7DQo+ID4gKwkJCW5vZGVfZW50cnkgPSBuZXdfbm9kZTsNCj4gPiArCQkJbnVtX25vZGVzKys7
DQo+ID4gKwkJCWNvbnRpbnVlOw0KPiA+ICsJCX0NCj4gPiArDQo+ID4gKwkJbm9kZV9lbnRyeVtp
XSA9IHBhZ2VfdG9fcGh5cyhxdW90ZV9wYWdlc1twYWdlc10pOw0KPiA+ICsJCXBhZ2VzKys7DQo+
ID4gKwl9DQo+IA0KPiBURFggSFBBX0xJTktFRF9MSVNUIGZvcm1hdCBpcyB1c2VkIGFsc28gYnkg
VERYIExpdmUgTWlncmF0aW9uLCBzbw0KPiBpdCBuZWVkcyB0byBiZSBzZXBhcmF0ZSBmcm9tIHF1
b3RlIGZ1bmN0aW9ucy4NCg0KTm8gdGhhbmtzLiBXZSBjYW4gcmVmYWN0b3Igd2hlbiB3ZSBnZXQg
dG8gdGhlIG1pZ3JhdGlvbiBwYXRjaGVzIGlmIGFwcHJvcHJpYXRlDQp3aGVuIHRoYXQgc3R1ZmYg
aXMgZ2V0dGluZyByZXZpZXdlZC4NCg==
