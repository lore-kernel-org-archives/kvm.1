Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076576;
	b=gRpFDOGoIgyg3uoLLub/znDe27DB4d3m8SaXrBetWcfEZyKRTm9tb7nFIFSpBiyJ0Y/H
	 o8SxvRU7m60aHDyFqQJ/la4CI3Ts1vVqRPNgrA9sjLXzeCdCedomY3eEbmNk9/4w98atE
	 Wa72QacSG2BYLAPzijrTJdo+uEPqKpWf7KA3em4lPZoRQY7Plb25suIFDoKaVol8a7QIl
	 wVbvXr7xp/O314ioVMetLr4xilJJ51ccZvnpdRgKB7dgPFnOu8JeAbw1ad14NvllOU3p6
	 1VvQxcl5ukfQP6UWTyWs/vj0SnJ5idXFz+88UcQ9HNb0Y2xEXaLeDTZWoJAqcSRMuDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076576;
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
	bh=uaRvW6rUf7TE/BM8afFQdA6EJLs+Tf9A4UobFahWxxI=;
	b=Da2MASxU7OKwffRTKZXsjaW6LIeKYcAWtcSehSlvC8q3Z4EBCBAEjoDofxNArLVKB1UR
	 XaGgWPDxGOxYl8OIfuc+jKm2jHDabTsbzdj0azyasR/g9RYNwDiTMTdRo2FMCG8a4sSok
	 Zl97NDqonL4xwiPZoc7Lrkvm6NQAXrd1w0BkkWdEbn6pxHeiEFQF0DfU9S9kfX8Js+Bw8
	 EcB0KzpWU/9BrXP2s6NgAo+Xq2ok8b3Sjz84CIEUVinTn8HqOgSw/+Srgtcr33JitLFVG
	 ri0cVgJMt4sQsdOtQH7D7lLgrQBgl3CwsdNPcEO/ksPGuT9z8CHuuhjJ2NClofic21Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7QimzCX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D112606A32D;
	Mon, 30 Nov 2026 22:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D112606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7QimzCX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796076576; x=1827612576;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=uaRvW6rUf7TE/BM8afFQdA6EJLs+Tf9A4UobFahWxxI=;
  b=G7QimzCXQhu0lrQYKX/fRp/0EHyqBiab6qB4c7yskHjsXmiQ9aagvGUM
   t1L/G+KYnV7snlFw1tXCFn/ibiliuFaczbhpK5npzhYT2uxnD1iPsfKrS
   n/RvW8WZTg92tjj6GvG1I1ocNRvy6Gm9Lqo1omSIZCneIx6GLuOnlMx9y
   Z3OSG4a2yFm1OGQrDD1G68WJGD/BYf6eoWkIgzpE+zinowAaaGs/mmGvb
   Nf73X8d9Im0Ieawgp9/oVzUjrqc5/UvkpqidMx5SPSMcLE3+V4D6eO+SJ
   7he5V8wXSFBz2eWcKpo7cdev+3t0mHmJvAY6b0j3NXJ/KLYFwOiH+kB+N
   w==;
X-CSE-ConnectionGUID: r/FpaxN1Qv+xeazZbTNSqg==
X-CSE-MsgGUID: O9+aUNdpQWmG6obZ9XEKHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4867419"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4867419"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:09:36 -0800
X-CSE-ConnectionGUID: T2d5iHawTveYG9xqPtwiOA==
X-CSE-MsgGUID: w+P5syWoSUWN6pQ4SJ/waw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14816835"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:09:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:09:35 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:09:35 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.0) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:09:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ukdpvUGe7VZOX7YimBucgk8nbBRLfx2PVU5RjmyIFTWrzKqsvGGOuIbLgaZoSky703Hb5Xs91qyziP5VrPn0oV7hEfu8xnMSnlb9HZBY51FzteXeeKuJYdQrVSGBgvDedeCNaM1CFkbBp6b7+zROFhhdfMiysEG2qIecYMxERXOhNf2jyG6rPN+cdnZoEpYNumI65TsiyFsXeEfRsabVWx0UcZuxW1lmlxAR4ZzMEEMuogPRhOz+1kNMGpx94fGp5ama9Xnwpg8L/JljPGTB/ragzZilmz02WEKdNzs4Rr4tSReGjvwBIagwuPVPv8ppgRD8jCu+NMCrfZVZJoJ8zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uaRvW6rUf7TE/BM8afFQdA6EJLs+Tf9A4UobFahWxxI=;
 b=FpkxDUj2SsjiinYKqy3rcdcAkVSTLB9DexhRcy6L471TZFPDpkUTTLRD/n62v1tRmwiueghvhw6h9qnFJobIH1sHhzhi1hhc18NO2R3RbaP+0pxHgRnsx/1/PTtWPMRvNDM8AU69lOFp75YYpHmmNDvoejyaj7UBmAai/MPx+H0E+H3EM/0bFKB4UMljnL9BiT+6E777EdeN//e/wEtWn5sQVXtzGhTU5TQtzgKWXyiLf7p1HafWi3RS0Usj54M0q3rTKpLg8nMkZ/3AR+4mjViIZRQOztgbiDESiqdqiB8D+0Z3FdY6tE30Zt6He8jJbINa4P5dtalyTZdkGQurJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by LY0PR11MB527130.namprd11.prod.outlook.com
 (2603:10b6:404:232::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:09:33 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:09:33 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>
CC: "Gao, Chao" <chao.gao@intel.com>, "Xu, Yilun" <yilun.xu@intel.com>,
	"x86@kernel.org" <x86@kernel.org>, "kas@kernel.org" <kas@kernel.org>, "Peng,
 Chao P" <chao.p.peng@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Tian, Kevin" <kevin.tian@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "baolu.lu@linux.intel.com"
	<baolu.lu@linux.intel.com>
Subject: Re: [RFC PATCH 3/7] coco/tdx-host: Exchange SPDM messages through DOE
Thread-Topic: [RFC PATCH 3/7] coco/tdx-host: Exchange SPDM messages through
 DOE
Thread-Index: AQHddbsG4n2S6MqLX0m4Tb4pbEPdr7c8YqCAgADH/ICAAKjLgIAA7ZMAgABd9ACABGF5gIADwxWA
Date: Mon, 30 Nov 2026 22:09:32 +0000
Message-ID: <d4bce33ff7b38b56c1ed59bcda6843fff3007485.camel@intel.com>
References: <20261116111037.3478844-1-chao.gao@intel.com>
	 <20261116111037.3478844-4-chao.gao@intel.com>
	 <4f832b3a73bfd4d9b74e5e68a08f0de5659e1b6a.camel@intel.com>
	 <awV7wYVv4D_Egns8@intel.com>
	 <00efbba7a1b2c6e61cc36bf709718da978eec85c.camel@intel.com>
	 <awbQpM4QlKTVQ0f8@intel.com>
	 <d4783f8c5df1823aabb4b0a1510f52cd1a731892.camel@intel.com>
	 <awrMNwqLpbCbX8i2@yilunxu-OptiPlex-7050>
In-Reply-To: <awrMNwqLpbCbX8i2@yilunxu-OptiPlex-7050>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|LY0PR11MB527130:EE_
x-ms-office365-filtering-correlation-id: dd1e92ff-335e-4343-8918-08df4f2e9cfc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|18002099003|22082099003|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: 7aYOHrTO5Y5UIw+ky0lmguh0vU4tSwPt7Jv+Ky7nWXcBJj2TFRZKwSNqBn+CxEiL2/+Q3mQZA1gwk9fyusFoHr9K3GKYHUiD+fdnQui/Q1oMqjbPjPY+qk3WaTi7YmhmgWgU6VMG5LXMEX7PmFTOdCzdWVaO9+p5SvuABcBnn8Tea6xWyEXZPQkPJO5ThV+ESYLMueyM9eIBkukPMfiwsflJe6KHnZLe5xjrpaPu4KkVlZ5etQTdGnTqzzJQoTzQ4VG8gjsdcgkbroAc2C/MN+Kenjpk/suuHgdRrR5I2tF0KgoBkPniIdBfsXaTgLJg9jh+w/dRu7dBMhCy/sTQoCKzgz90Ccih85F0lMP79Lu+iwbnpPjUWZBWnpmZ9e71BimL1tGMwJHfGfyx2gBd1pkEtcJvBD4svapfa2ZzI+7rhqeJ/QtBdlcHVnK20IRyPxCoXpcRjz3/mOKJ9uGz2qFf8eU4RoClPeuvWo3Xk+Jasuje3N36snD5L3YLZw/LVbUDhokzcwH24DopNUOS5aE6djKPH3792+LpqE1VvTkqpNKOEqNhBfMWhTZ+HQZf6kl4yAqvTwJU/7LaLYlZwG0aoctqCFTDXWUgZcNHLYlqbI/EKDHe28b0bQqNci1vmLjExbPwRgreAPWUdKPP7L0EJthtIaJ9mBh30cPtuhzV/l4nnPgC6ovUOl9k5UkASMcQ+3npr8mwIfjQVOW6haUAaA5Rj5GCqGx4QK34LE8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SU1lWU96Y1NaQ084TmpXR1NRWkZNVHVvL0IvdkRuMnN1SkVOSzVOWURjUElO?=
 =?utf-8?B?ODMydkozVEpKZmdNV05ncEpMbDRtYjU2Uno3SmNLQmNWbDZRS1BlZTZiZjc1?=
 =?utf-8?B?YWQ0UGRranhWc3J4bGpKT2hlVytrdDRWdnpLNW1mdmpUeDJlWWxXNzVieUJE?=
 =?utf-8?B?ODZzRm1GQk0vVG81QWZqcFVIWlJnc1FnN0diTEprTTIycmVFbmwzNGp2VVRB?=
 =?utf-8?B?QzM3bWxrbHJDVTNiWGZVVWRveHgxUm5VeVBpc1VFUnd5dzhaS21NaVZaV2hX?=
 =?utf-8?B?eVZPZEF2UngvVDF6OG9RQ2JGd0Iza0QvMnNRNk5XaG9HdHdoQ0I5VlgvR1BB?=
 =?utf-8?B?S2dzTFU3N3VaNzJlaXRHcVgwRE9Ubng4ZEtiRy84SkNVdCsxR01aamF5QmRR?=
 =?utf-8?B?aEhucGJ4a3pHQndZbFFJd0IreGxVbC9VcW1tUW84NlgxaU5FdUFjL1pjbzdE?=
 =?utf-8?B?Mi9SZ0lZdHhkdEtWZUc4bG82TXZISlo5clZwRWdFM1BEZHhjdHVSek1CeU9Y?=
 =?utf-8?B?aTY2UmordFRZK1FMSzdXc01DbzkwcmZ5dXQwdzB0Z1FvQzVFb1ByV1lGRUNJ?=
 =?utf-8?B?TTZaMmJkTG9LOXhsT0FlN01qdDF6dXBtUTRJTUN6b2V3YzdKcm1sbWVqMXl4?=
 =?utf-8?B?dVAwNVRKRHY2WUNlTmsvZ2dEVTlIaGNaMU1HSUhtbkQ1MG5RTEpWUXQ1ZGVU?=
 =?utf-8?B?YmVUa3doend2KzFNQUh3UEVKaDFNblgyQjR5VmE0UWpGMEJNTkFTSXVDT2Iw?=
 =?utf-8?B?N3hyODZHTElDWTM3aTZuRzlhay9DVDlSL1FyM3dxeWJja0hwYUhNSjVqN2pC?=
 =?utf-8?B?UUJPSEc5VzRBWVV6QVliWFhjRVdXNStTOHZQbjBnalhGbTBWU3VYZjhhemxK?=
 =?utf-8?B?czUyclRMemlud0xPdnlPcWFIb2xpeUJPNEZJamxncHc5N1lWQ1BVYzIzZVRI?=
 =?utf-8?B?Rlk3MTIvL2JqLzRuZk56RnIySGNNUmcyak8vaDJ5aURGMnNzQVhyemZ4d0pM?=
 =?utf-8?B?RDJvaHlVcDdlanJKWFVWTUxSWmN4VVlzbDFuMGFPaVp0TGF2VnNldE56NHRo?=
 =?utf-8?B?eTZZaTRZcDdHUkZWYmcyUWRXTm1SREFweWNxbzkrTVlYc3kxQzkza3R5SlUy?=
 =?utf-8?B?NE1qVGN3LzlaVCtKWWszdmp6VU9DbS8rMFlvbW01azdWallFeEQ3YVBIYkN5?=
 =?utf-8?B?Wk9NL3BUSCt4SHovc0Q2TDd1bjZlOWU1aHRtOXJSZ01PSzlVZ3QyKzIyS2FG?=
 =?utf-8?B?OGY0V1YyWXZYR1ZkYktEUTM0Uk9kY0lBcjZRaU1GQWpydmxnTHRGTFdYRXZX?=
 =?utf-8?B?d2VjdHpzQmxKNXJRbUY2WE1oOCs5K0JCNWdmTC9TOWFkcW9UWTlnYUdZSGlk?=
 =?utf-8?B?QzBQdTYyZzVBQ2FBYXZEeWtPdkxORk1nUm1jc2NianBwVERyaFFTS21kNzVv?=
 =?utf-8?B?VUdPZklMSzM5V2p1RXNEN0VHak1malVvS1pHcVNUN1dpZE13SmRnL2dqUW5q?=
 =?utf-8?B?NU52YVd2QXlIb1ljaFFWQmJIVXJtVWtnbEFmajc0QitvYXVlUGF3WWtEait4?=
 =?utf-8?B?VkJDbitLNDNZNW1IUDA2OVkwY2JUVE1tZzM0TzIwdHljSm9sckhJaFlPbHF0?=
 =?utf-8?B?eG1SSnUyZFo1dWpHQ0p2TzRsQjd6Z3hIakdKNVFXNHJlYjI0bDlYR3Y3Y1c4?=
 =?utf-8?B?cWUwcENhbitBS25uMVI3OWY0SFlJVGhEOWF3bmp3LzA4UnBRM1l0czJ6QjRi?=
 =?utf-8?B?TXhzNHRnODRNS1R5NUxYaHFrdWpxcUpiRWQzcFFKYWNqVXg5eW05ZVBFNjVF?=
 =?utf-8?B?ZFhSQW9WemRjejgreHdIVUpTV1cyZ2E1a1g4UU5jbk9jczhkY2ZZcTd6UlZJ?=
 =?utf-8?B?OUNjUG4za1lVRENvQ1pXdzF0cTF6Tnp1K3FwWWI5c0Jjcks1Y1BuSSt4b0t6?=
 =?utf-8?B?WjNYektNYWQzbkMrM3pmcDZrdUlERVBJdjhjckJrSTliYStjeEpraTFDaCto?=
 =?utf-8?B?SUpXRDhHUkNueXlPRmJCNlU5emdMcWt3RjJVeWpGRis3cVFST2RnVG9xTTBk?=
 =?utf-8?B?dXovRTZKbEhBM1UxNDE3WEgwejg3dlNGZzdXQ1B0OWhmbEhRSzNtSnNJTWxW?=
 =?utf-8?B?eFZaOFRmazJ2TS8xc1FHOUpGUS83THhucS9kK2JzejIrQnhmanBtZ1NEdFFw?=
 =?utf-8?B?L1hWRTZlOTVkQURSR2hoS2JyY3BRT1pzMUIwaXZxbHdtNkVHQzFaNldGeXFy?=
 =?utf-8?B?VXVFNUNmaWF5ODIyeVp0RDg0VzRHZVRKenNNSFFBeFBsZFJBUjFRZ2tPL1hI?=
 =?utf-8?B?YzZpaG9YM0VHTmRTTXI1WXBxMHNoem9KZmpGV1B4U1Z0bWFvajRwYmVhL3d3?=
 =?utf-8?Q?D1ra5wer0Tk6hFC4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B57D36D76BB2614489D465EAE4E6779B@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: UvEcw/gZ3rT78ZSK9ukcsgAq57hQKoX0yW1K4w7ZkjVYteF41RmAnuOT/qnFlHClZk5SLex9yp+3h0AFXvgP0ZifJDK6Mscs/JWBzUri+C4tRdNPX/OMegyZf4jdvG+5BPQPErryQlJ3Oz+nVx8zXrLnUeEqmdiCC50piXP6+H+ySuh67mJ91iaD1LSxxTOQWHykG/M3seXnWXYNimKWkUDM5/K81ppYBPoKZN7XdRKb2jlKvMJ/du/KG2LRPcuf44anb2qVnnQ0Q602ATCETQRGUcCQ9OYj6M0pKstb/r4pcImmI5BkqWktBA763jHuoL+1HswdbmckNUJMggfyoA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd1e92ff-335e-4343-8918-08df4f2e9cfc
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 22:09:32.9851
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oZ8ul40N1aMZeCRQ12q6nLat6Iw3xhKI0+fhCNRDRAyq0OlmKSR7caadZj6B6ve8v+L+thUVYeMchIncFTKu5vSbqEkSWMZqVk5vfEUYFYY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB527130
X-OriginatorOrg: intel.com

T24gU2F0LCAyMDI2LTExLTI4IGF0IDIwOjQyICswODAwLCBYdSBZaWx1biB3cm90ZToNCj4gT24g
V2VkLCBOb3YgMjUsIDIwMjYgYXQgMDU6NDg6MzZQTSArMDAwMCwgRWRnZWNvbWJlLCBSaWNrIFAg
d3JvdGU6DQo+ID4gT24gV2VkLCAyMDI2LTExLTI1IGF0IDIwOjEyICswODAwLCBDaGFvIEdhbyB3
cm90ZToNCj4gPiA+IHN0YXRpYyBpbnQgdGR4X3NwZG1fbXNnX2V4Y2hhbmdlKHN0cnVjdCB0ZHhf
dHNtX2xpbmsgKnRsaW5rKQ0KPiA+ID4gew0KPiA+ID4gwqAJc3RydWN0IHBjaV9kZXYgKnBkZXYg
PSB0bGluay0+cGNpLmJhc2VfdHNtLnBkZXY7DQo+ID4gPiDCoAlpbnQgcmV0Ow0KPiA+ID4gDQo+
ID4gPiDCoAlyZXQgPSBwY2lfZG9lX3Jhdyh0bGluay0+cGNpLmRvZV9tYiwNCj4gPiA+IMKgCQkJ
wqAgcGFnZV9hZGRyZXNzKHRsaW5rLT5vdXRfbXNnKSwgUEFHRV9TSVpFLA0KPiA+ID4gwqAJCQnC
oCBwYWdlX2FkZHJlc3ModGxpbmstPmluX21zZyksIFBBR0VfU0laRSk7DQo+ID4gPiDCoAlpZiAo
cmV0IDwgMCkgew0KPiA+ID4gwqAJCXBjaV9lcnIocGRldiwgInNwZG0gbXNnIGV4Y2hhbmdlIGZh
aWwgJWRcbiIsIHJldCk7DQo+ID4gPiDCoAkJcmV0dXJuIHJldDsNCj4gPiA+IMKgCX0NCj4gPiA+
IA0KPiA+ID4gwqAJcmV0dXJuIDA7DQo+ID4gPiB9DQo+ID4gDQo+ID4gSWYgdGhlIERPRSBwZW9w
bGUgYXJlIG9rIHdpdGggdGhpcywgaXQgZG9lcyBzZWVtIG11Y2ggYmV0dGVyIHRvIG1lIG9uIG91
ciBzaWRlLg0KPiANCj4gSSdtIG5vdCB0aGUgRE9FIHBlb3BsZSBidXQgSSBoYXZlIHNvbWUgY29u
Y2VybiBhYm91dCB0aGlzIHJhdw0KPiB0cmFuc2ZlcmluZyBpbnRlcmZhY2UuIFRoZSBrZXJuZWwg
bWFuYWdlcyB0aGUgRE9FIGxheWVyLCB0aGUgUENJIERPRQ0KPiBjYXBhYmlsaXR5IGFuZCB0aGUg
ZGlzY292ZXJ5IHByb3RvY29sLi7CoCBUaGUgZmlybXdhcmUgaGFzIG5vIGFjY2Vzcw0KPiB0aGVz
ZSBpbmZvLiBJdCBpcyBxdWVzdGlvbmFibGUgdGhhdCB0aGUgZmlybXdhcmUgY29uc3RydWN0cyB0
aGUgRE9FDQo+IHBhY2tldCB3aXRob3V0IGtub3dpbmcgYWxsIHRoZSBpbmZvLiBFdmVuIHRvZGF5
IHRoZSBmaXJtd2FyZSBjYW4NCj4gYmxpbmRseSBmaWxsIHRoZSBwYWNrZXQgcmlnaHQsIG5vIGd1
YXJhbnRlZSBpdCBzdGlsbCBjYW7CoCBhcyB0aGUNCj4gZGlzY292ZXJ5IHByb3RvY29sIHZlcnNp
b24gYWR2YW5jZXMuDQoNCkhtbSB5ZXMgdGhpcyBzZWVtcyBsaWtlIGdvb2QgcmVhc29uaW5nLg0K
DQo+IA0KPiBJIGxlYW4gdG8gbm90IGhhdmluZyBURFggbW9kdWxlIGNyZWF0ZSB0aGUgRE9FIGhl
YWRlci4gTGV0IHRoZSBrZXJuZWwNCj4gZG8gaXQuDQoNCkltIG9rIHdpdGggaXQuDQo=
