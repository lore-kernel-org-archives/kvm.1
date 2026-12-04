Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421778;
	b=38IAbq6pQqYLTMVM5T10+7+XHZsh8WeYRICwKVrmp1QwyIPlUVfwDO+J4ii2uuPb5J1C
	 vHvERFjJ6uGvjjH7i5ZFczpSZ0X5wo+XS9TkoSeecR1Lf+c9kOHhrxBvq04CD1NR0+DpH
	 /U8K0qvzq9zhFz12nQ4c7yv+V8tb69yprBhDRLucsWSJRxTVzt5bMy+cqfrt2JVcLAKjf
	 qu4cYlcJXUAVE0NUW+HQ2CZrabtdGCidQlB5lS0cOz0xqx7ikvg8APABR3Y5Cu5gswC/q
	 cZNPfZrzCVU499/HCyb6SBwIwMPIO8/uezWV706G9Wb2tZkCc6VI7l7HDqoe735bgnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421778;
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
	bh=1UWz2mqk6UzMFNDOjio/G7/qI5hi+/9O3nxuB/Npx+Y=;
	b=YLvmz66yCWh43VGwbR/pUtphOpNQ81FWkxRIvZsxVn2QTJ0tHqt+q+hwlVqx2PcwgdFh
	 Kxr/LMQpFGa84qHZQKC0K7SqRCgMpOoSOrqHV4tGwe3vUSVhoc3tuIJzBqkbVj0ipsVeg
	 JWKM5p7S2momxJdl6Enk129EF477Mmd+JPb82zxEAGi5bmAQuphZxFsFbBjyjoMMpuKPx
	 kF6MCDqrESvgYshFmwC+j9udeYGhno5aho0ide7wEVO3WxnOGBT4KhXtB58jEMMxA11ZP
	 X1M6mvR3bphc/PizUMEHeiF93ZAMHtS/Qjqfi0DG2GObruudhiuE2GLfPAjMoRC3foA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jQ82LoYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E01606A32D;
	Fri,  4 Dec 2026 22:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E01606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jQ82LoYp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796421777; x=1827957777;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=1UWz2mqk6UzMFNDOjio/G7/qI5hi+/9O3nxuB/Npx+Y=;
  b=jQ82LoYpw5OaZOJfKuMEKB/1ABqPOT2vhYFC5AzkAGJ5RMc7F7JwRmmM
   8PPZAm4idxMB4nSR01O0ivNFCLPlWnhkF8G7tiWSv54jVo31j8bOKlAl5
   J9Knbhv25+cPXp1BuwnevqWfxWRShhFw+xqSQfIV9iYJr6hDWzUm7b0HG
   SDqVwIIE13dTbDNFnPLnHGjDDYZe8OfiRLcFNxHGymDvuEbYLXv1PFeLb
   J+mYRA8k8YtCuJ4vjTV6ZHIA/cfFKHPg58gJ4GrhaqCy7ZUY+EjwYZKX1
   Yx7j+0NL0P2+pvAQwW5a6DdBiUO9UJtZldfT4VSrquvDeMCcKUZWAQt7x
   Q==;
X-CSE-ConnectionGUID: nE4fHbNhSaWJ+cErYfUheg==
X-CSE-MsgGUID: +bvBW5qDQ3abGmmZtb7hRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="21372"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="21372"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:02:57 -0800
X-CSE-ConnectionGUID: IpmVoDGaRZ2F6tlvNhOipw==
X-CSE-MsgGUID: VqJYRpgrQ0uhoF+h7abQ0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="15827175"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:02:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:02:55 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 14:02:55 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.16) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:02:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QK0yoTJsOwNSQ8swThMGlAess007NKkuiDTzySX7PbFiIiU4T0e2yUL6tqaFJTheSvLNejPEzDceqW+vzF0FRgH3q3zfj3qrbpLCWedsOEJ2PdmU1siGoB+lNtzT+kgya4CBmykWhJuEbkc7QK1LgRetF0YdEn2d+Y5HE+yTMfYsrf8IVbZLPUnjIowwfOT6//4vsKPTUBeQda5/1X9lZsqNiQnMIRz6VYC/D7SSfRt8uOa6dAYXDqhfnY0HAsb2skKLTCoFvVWI5geTaCteClEuheN+tga1ERu5Acsttjhicr+5UBVZWLWe32W8RjfA9RRzDEo7zpYxE0T0QqzXSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1UWz2mqk6UzMFNDOjio/G7/qI5hi+/9O3nxuB/Npx+Y=;
 b=rCMKaPVKsklObyETlWQ+K3hZ/ETGU16HDv0qizSZnUCUpFriJ5LAkXfRTjO+vCMr4uxdXWwKfEKNBbLEFuhdWhTdIp6X7OPos4uqgMQdKD5DLLeRv74lf0iBbpewv0f2tbuTFBUuAyDt0RULvb7P4oIZ/kwMqVQ5dd3ANrb4LMBPnwNWYjrPLo/+TTZYnA/WwNLNFP2dfHPALZkReVBiegMFFTIKwaGLmgFfZDoRoX7+ok03C/Hv85CdsX2TagT4v1Uv4trcifrMrpw2d54wamDOhhnNObngxFA3sKVKPOZEkxgok7QbLpmRrwolv7Mr8zFp2R4n+nDk/99wfnXJQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS0PR11MB8229.namprd11.prod.outlook.com
 (2603:10b6:8:15e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 22:02:49 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 22:02:49 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "pbonzini@redhat.com" <pbonzini@redhat.com>, "Hansen, Dave"
	<dave.hansen@intel.com>, "kas@kernel.org" <kas@kernel.org>, "Fang, Peter"
	<peter.fang@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "seanjc@google.com" <seanjc@google.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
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
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Thread-Topic: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Thread-Index: AQHdhBxRzzui77+c40SfiXR6w/bjh7dNP2GAgAAuywA=
Date: Fri, 4 Dec 2026 22:02:49 +0000
Message-ID: <efaa3883be5b8c06942b3d7c7a73415e7012db34.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204182022.324230-2-peter.fang@intel.com>
	 <59e339fc-c9b9-41a3-a03e-24e3f4a35482@intel.com>
In-Reply-To: <59e339fc-c9b9-41a3-a03e-24e3f4a35482@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS0PR11MB8229:EE_
x-ms-office365-filtering-correlation-id: 7f89c21f-06f2-4a4f-304e-08df5252563b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info: yVQidvmKdXsSkC/IP2Avt8MG0yVHvEIraqyMQleWDi1IzWDp+vmQfmv1GtDSmM/l2I5LTNWyXG1qA4zVMmBTO8/FCAWDtXtnYhQIkOdIIn9S0FldQhstXuqqiF+dHemO9+M2TXoKbjf+8ugs2DiD72bbgYgtmZANukW99UejwUbsxHZu4RXdDErdXNNGyUF5+BOYxLGO2r99OhtPZO5bjMcxKfKO9pf0vSkvnCmCTkT3T7MM52lDWv3WxRasIiO3Iz2biY2GhE1+MBaF6JQv8JD8wLAwROHbN2Bsmn3QwriXRQP6qLlUJshML1EmuZaaNdbmmeQD0R8MWfsQ7pd0WATZXDHL4FMTBxXwmAko2VUyMM4PEZliq82SRK1DsyojGxGpcpLicjyKQbao5JM/YPOcEV3P4KUR7MHdzk4jjJxkxMoRHtBRJ4bRMBAO7NKupkpGICa/x3BXTzLcPbnjlqYZlOS034gKTvmQUVYFJwD2ie+0r/K5wNS9q7cKTUi9LVE+lgqPjb8jOclL2xklqQ0zlQGgVW0fiTb6HNSRjHiPgdKBn5BbZPjN8chWnLfmA+HSrEoHI8ejcEV68Xy6ZT9LkhUPh3B5A8ASqMN1fhSMdbXI4aAZP6TneVayfC282gugAjWTI3Nje3La65uie6UMYOmMfibZz7oiCil/oHqwwVQva9QCRcq7vldzZ+I4
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Z2lWSFhzeWswdjhhaEd1ejNQUGNOdE1PRStMbzQ4aDZWQ3QyRVUzR1NUYXBt?=
 =?utf-8?B?TEV0b0oxRytQeUE3ZndWYytZZDVsOVQ1SHVHOTdNKzdDK2srTHl4cnI1dVVB?=
 =?utf-8?B?d0p3WndPc05sVUtsUkwvQXd0NkdCL0RBZlRWekM1enUvUmJoOGhneGQwNEtV?=
 =?utf-8?B?N1pPUkZiSnNQVUFtZlROcG1OUzU4ZjFQZmhNQ2RRRzE1R2V0LzVWYUVFTTZQ?=
 =?utf-8?B?UXVkMUtoQ2MzdlZ0VGo2RFo2RnhiankvNXlJTzlGb0dDNzIvVlJ3WGd1VnY0?=
 =?utf-8?B?ckZEZW9Hdnc4M3BDUVlSR3Y2bCtGTDN0WEExbDIyZXpyQU9hU0hHUGlQRFdm?=
 =?utf-8?B?dUhDV0RzSUlvQ1BUaXp5TVFWaHV6bWlaZFZUNnRTZTZ1RFYzalgzWGtyem5C?=
 =?utf-8?B?dkN0bUZyNTl4NzZrQnFmdXF4SGZOZ29wd3QxY2hiTW9tWWRnOExHeVk1Rk43?=
 =?utf-8?B?ei80dkdLdVJZVm1kOHJJYUlvaDBrZFI3eEh2TTk3VnNpUWJGZ1c3TmZYZzRM?=
 =?utf-8?B?VHFKQWJUT013ZnJjU3FyRUh4YUhHK3R6NXptQ0JxS0FPejI4MVE1cFhaZnlp?=
 =?utf-8?B?RmRCWWxJdUxUNE9lc01DSjk5eDZTN3VHbUdYMGtvQUtYR3BJQkQ2dnFURTla?=
 =?utf-8?B?Q2xlK2ZiMlRHYW56NHJKZGpKTWhkb1NiT1A0SmFVcGhqTFV3eHhJUWVpMHYy?=
 =?utf-8?B?aWVMY1RUZnZybzR3dzdWRThudUx1Yk5peUkveUw5SEN2cVcxbnpWV1Vac2sw?=
 =?utf-8?B?c2dlZWxpTXFmN3p3YVFVTVFIaDkzQkdyOWVTaEFGMVFzR1RBQTdOL2VTRTdx?=
 =?utf-8?B?K2VMRFNhWXZpKzdLWUVoUk9Gajl1bUkzZHcybExMbTJMUFhUY0NQakpOOEt1?=
 =?utf-8?B?TlVuWmxicmo4RVR4aHpiMDhQZ3pWS2dkUkFZc3RqZkpXWmFXZEhXQ3V6SVNH?=
 =?utf-8?B?RkpzNE9ETHBHMjNtWElTZGpZZ1UzZzRUM3l6YWRyRmJaSEVEZldTbTZUVDND?=
 =?utf-8?B?QXJkWFZkTW1MYUR2THNSMmV0ZFBJaUcyR1psL0c0b3U5SEJ2b0ZJOW1WODlC?=
 =?utf-8?B?ZDBjZTJYZ1BReXJBdWFKV2VsUFRWYlBWOFo2TWhxZFRFbUFVWUFySTkwUExU?=
 =?utf-8?B?YSs1RUtNazF0QzZUNlNtREhWMzNqTWdBUW9CeExuWHlrdS92RXl5T3ZsRkhk?=
 =?utf-8?B?MkdnODJXRWI4YXlzWDVPWTA0cVlYejNNc0Iva3ZrTmJIYkM2UnI3Rm5mendC?=
 =?utf-8?B?U08wQ0pvU1Y1MkVHV2NWbDdhRUZwVFFOK2xFdnZoMUNJalhUZ1pVekhKOVo1?=
 =?utf-8?B?d21XRklEWDZIZG9xT3FoRDB5aFBmcGVGTWJXMUphOWprcHpVazJUWXhGcnRN?=
 =?utf-8?B?WGtpQmxZUlFQT1dlVlB2dTMxTk9LcmJVZU8zZXVzYmFQWGVhemxhZlNmZDdR?=
 =?utf-8?B?UVJPbkovdzA0R2xZcURzNW5qOHhvSCtTcTFnUDE4Nm5kZVZHaWNoT2hPeU1t?=
 =?utf-8?B?emVWOXZVcW02dm1jcEI1Uzk0dmFjN0pKaG1SeG15YmZHQXFOZ1hVZXVMUjRn?=
 =?utf-8?B?MkNodEppeHZSd083WnZ2M0oyWmpYU0J5VjRCYlFQZk81YTdMNURUVVNpTEVB?=
 =?utf-8?B?MkdKb3c3SGgwVVAyaGpPWE44VkpGQ3BkeUJnb3dZS2tqTzA0QjFyNndrWTJ4?=
 =?utf-8?B?bUVNSElKaUZkdExNYlh1UUNkdVlxd2Z1WVVtODJmOXg3WlZlNUZqWXNHUGxX?=
 =?utf-8?B?OWdCOGtaT0JTTFpzcW9zNXZaNUVXNnIwZTNRY2tGUzBpMFBJbTNtd0puV3NU?=
 =?utf-8?B?NXM0VWsvdzhsUndJdFJ3S1V5cUZBazE3V1AwZ3dISm92UGMrQWN6b2hubkhs?=
 =?utf-8?B?NHdoNnduaFRab0hnRFB6TmhlSE9IM3k3aFZ0MHRkOE9lQnJwMmxEelErZ1RS?=
 =?utf-8?B?V3hFclgyczhWcU1XQXRFamswQmRpcitpeXUvOHFoU1NGbU5QRmlBWE5ZN2dp?=
 =?utf-8?B?U1Uxa3ZVblRId1NWa09JU0U2NG5tVDY1Yms3aGxaZDdLR0pRdkYweWRTRi9s?=
 =?utf-8?B?REhrdDV5M0xGTyt3MVh6SGxER251blljNjNVOUgzeHhPN0tiWG50QVE2UVVv?=
 =?utf-8?B?UElRM2NhZzZiZWh2a2FIb2trdmw2SVlHNTh2ejNOTGdhRUdETFI1MTBZcHBM?=
 =?utf-8?B?eGVBZHljSWF4QjRadkxENG5NMXQweTlWQnRrbkZWanpvaEk4bjJGMnlSbmFL?=
 =?utf-8?B?TWdYQmhVMUJjeG9BK3ZOdUk4RktyTVhscnMwQmMwVjBHeUhnQnRVaWxROUo2?=
 =?utf-8?B?WWdCMjcxK09rUEwzUnVJM1pKY0hwaUtqWFJUbC92WFd0YkJTOHU2ck9YNlJq?=
 =?utf-8?Q?8WR89g+2Q75gQSCY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A3260147997BB94EBA6187A17AE03A26@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: PsFLI9a+PSuMXAiMI3KRQBDPfiJNfOFszn2iRUoQvqy4WDJjy70a+Hb4NN1HpwoilRoj76rmsPrKKUo73saVqe2Ra3SpT6MozN0rCTMOQfD/E+8Pz8UUnph0elkLD96VlGt7XsVO2GAJ8Ng4C1sqJGZAw9DfpsidrsyVI+xj7uTlmmf7tclcYDpgzWOmhnmWku3118yr2+xZjIJnHcEjxctoFamMAP+eggNJqAXolQhPGQRzApZbyzjGB0+LZ7OCUY0J9gz98y0zayQ1OPKsH/zpsstrvH6gVG66A6eGTnf9Ohklx4MGX1LGQrxvKQw1vVzxFcJVxFLMZJBpbRqzhw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f89c21f-06f2-4a4f-304e-08df5252563b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 22:02:49.7217
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0ejZduUvTDat32I48h5DeP5FkT+tN/DlBgVgllEQKgGvr/Gzhh0WfMpp0eUqc4bcjWS76h+pv2RAu0tZEnkHsE5fYw9W+hnyrW0Owwjda1Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8229
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDExOjE1IC0wODAwLCBEYXZlIEhhbnNlbiB3cm90ZToNCj4g
T24gMTIvNC8yNiAxMDoxOCwgUGV0ZXIgRmFuZyB3cm90ZToNCj4gPiArCS8qIFBvcHVsYXRlIHRo
ZSBsaW5rZWQgbGlzdC4gQWxsb2NhdGUgbmV3IG5vZGVzIGFzIG5lZWRlZC4gKi8NCj4gPiArCWZv
ciAoaW50IGkgPSAwLCBwYWdlcyA9IDA7IHBhZ2VzIDwgbnVtX3F1b3RlX3BhZ2VzOw0KPiA+ICsJ
wqDCoMKgwqAgaSA9IChpICsgMSkgJSBIUEFTX1BFUl9OT0RFKSB7DQo+ID4gKwkJaWYgKGkgPT0g
SFBBU19QRVJfTk9ERSAtIDEpIHsNCj4gPiArCQkJdTY0ICpuZXdfbm9kZSA9IGttYWxsb2MoUEFH
RV9TSVpFLCBHRlBfS0VSTkVMKTsNCj4gDQo+IERpZCBhIGh1bWFuIHdyaXRlIHRoaXMgY29kZT8N
Cj4gDQo+IERvIHRoZSBodW1hbnMgb24gY2MgbGlrZSB0aGlzIGNvZGU/DQoNCk9oIHRoaXMgaXMg
aG9ycmlibGUuIFdhcyB0aGUgaW50ZW50aW9uIHRvIGFkZHJlc3MgdGhpcyBmcm9tIE5pa29sYXk/
DQpodHRwczovL2xvcmUua2VybmVsLm9yZy9sa21sL2QxM2M0MDczLWIyNDgtNDBhYy1hYTI4LTFj
MGRmYzZiOTA0M0BzdXNlLmNvbS8jdA0KDQpJIGRvbid0IHRoaW5rIHRoaXMgaXMgd2hhdCBoZSBt
ZWFudCwgYnV0IGFjdHVhbGx5IEknbSBub3Qgc3VyZSB3aGF0IGhlIGRpZC4NCg==
