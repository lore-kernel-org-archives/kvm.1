Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467211;
	b=xWlIWZGbKOnHbGa0lso7Fj/8oQUZ4baKd+/hv52ZbETOW3ACEdQSvu6bk0kUyhCgoH4K
	 EokJRV2+DXJ13jjbkcjb7IHYSp/52MK07XqWZC8g9U8/hmaV1rcs53uwKHNGUgx818q6I
	 lyoJzUxA2iuomIJqxxS9sPvT/al9v5HgK9Yu/8NNdrV6no1+SIBNRfCI4vH45EjrdOueh
	 N3msyiDdjc4lQOtYSL/YkaIsaoZz9ubc3WKh+FGD6kNY7AGSgpkgLFKutc5T/9M/so3uV
	 9Xcg/V0aOmOUl1JYr0HOOexO2mO3kd7Gt1ufsaHlsDkl9bMlYmBHHqBpjOtcuPJM7ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467211;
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
	bh=+W/fihzkHW+U0mR3BdMphe/jlBbQ46anOhKcaT0U9QM=;
	b=ANqb/53YnL31eOKZtUiX7px9lswS7vjmYy3MkvmA70nhMOXYKmpmmMG/YUh+NNy25EDR
	 ETmuF9dbH8Bq9TrK9HOfbv46kCEgD21RBwzai1kVmRnlWOtaB3CiaFUczgQyWLH5YokW6
	 JFiagkLm1vJNIL3auhpWMADAx9dB7eYfJHid06v9O1lBTSQTiaBwu3o56J8QGr7UeJXIv
	 HQP5OODNScsDuIKGFNkoWSdaAbKWx4Qzry3YcUHCES70w1VVcoIRWlL3P3HkwL6YzYf5M
	 0NsM3WhndzHIYO7q2JNq+70sW9UFKwUdarKnfyiwgvCynLeEuRolsL8kbqtLpJS8gZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dPp6Cqjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDDE606A320;
	Thu, 17 Dec 2026 00:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDDE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dPp6Cqjv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797467211; x=1829003211;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=+W/fihzkHW+U0mR3BdMphe/jlBbQ46anOhKcaT0U9QM=;
  b=dPp6Cqjv2p3SVTsYXKz/5dmUAmlF07pNxnk1oqVCceCe+bIFc3ZugKPY
   z92Ov9oOOzaxLpgsH5f1fgaaE8iu2bk5KutX6Gd1+mZeN4AJ+2ksim0gi
   34nfKvNdnEtjL4BS0StSRXcI/2NbQ4++0z5wNAC2+c7NX9vYWazgUGFsK
   rLHb7fNBl7IvSNSnR/p5rakUtXXhNXLl60lU8ep7xIgbec+iak118wVTh
   eHU4R+bbbqgAx0OpOzudXtGMJJ4UQipk6audg7BvSzcwgJy0pWgvI23Rz
   VSf7PY4088Du4HfENTM8qpkm6HQ+t+BBS8lXGPaYoIvgckpW2YW/Z37qk
   Q==;
X-CSE-ConnectionGUID: L6Lovvl2RJ62iaVUvuiXeg==
X-CSE-MsgGUID: /C/5A+DDSk2cwJMHgQwkAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="160441"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="160441"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 16:26:50 -0800
X-CSE-ConnectionGUID: 3c6AEQpgRxWjAkqWTDP0CQ==
X-CSE-MsgGUID: ZGUDf2lpRpmTD1iFJjMI6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19149111"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 16:26:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:26:49 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 16:26:49 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:26:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LypGxc8fDraBVhRs4gvUhzaYwe8B3tSWTGRJZwamD1RTjqyFmd65X8RZbq7JVSRlixNCylfxYWlcRxyVGmjaSe1XYCsNE1w2uWo6bQ3I5XFBisVjbcoXAmjLspw/XDq3tIsJpMTMTaKJPYVZW3Ym8/NrYCpVZvMBXXWUpV1PytvRhC0rZYEFyLQgLntqVZ1opBqrmdXbGajWFVYFZvr25VDxlYiAcPnTP6ly6aX8wOYUy9nU/8DorU8Jv/BCV6plhAnXwcldky3u1ZOXO6frLPmwjilz7FsjrdLRvdIvz3FUpA/bUtnK+Q4S6eApMG6WV5pYwCd5XVDARR6tNAEzyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+W/fihzkHW+U0mR3BdMphe/jlBbQ46anOhKcaT0U9QM=;
 b=G2LuyjEq+O2hBQXfyzA3KdozMIeSgqt0gtvyLugIDk6R5Yiz1lfUBib9+JmIcb5hX2YsXW5eH+QQYGcUYdN9U8vokhBbTlS+ihdoi20L3gnCunWZFtFf+gDYD5PGst0cCCzlgsJVjQng/FuR6M2Kjqcg03S42c26q8R2svkY8A0QGxV51pnqwJworw/r3Ja24jpAAt7RUroXGuX8c/bHQ6bwWynTYwayAMBtXKEcdxFyCkqz2aZ0ASDsb3pAKxYtbHaTqDqNmY9FESQ/guDQ8O39aGkdNUDlCEIupc8Y8d9Ko/CImRo/rpuKRK3vvLrokffdKPNdKieMl6iXfR8BFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BY1PR11MB8053.namprd11.prod.outlook.com (2603:10b6:a03:525::18)
 by MW4PR11MB6763.namprd11.prod.outlook.com (2603:10b6:303:20b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 17 Dec
 2026 00:26:44 +0000
Received: from BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c]) by BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 00:26:44 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>, "Hunter, Adrian"
	<adrian.hunter@intel.com>, "tony.lindgren@linux.intel.com"
	<tony.lindgren@linux.intel.com>, "kas@kernel.org" <kas@kernel.org>, "Xu,
 Yilun" <yilun.xu@intel.com>, "artem.bityutskiy@linux.intel.com"
	<artem.bityutskiy@linux.intel.com>, "nik.borisov@suse.com"
	<nik.borisov@suse.com>, "Mehta, Sohil" <sohil.mehta@intel.com>, "Duan,
 Zhenzhong" <zhenzhong.duan@intel.com>, "Gao, Chao" <chao.gao@intel.com>,
	"Fang, Peter" <peter.fang@intel.com>, "Maloor, Kishen"
	<kishen.maloor@intel.com>
Subject: Re: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Thread-Topic: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Thread-Index: AQHdghlbACRvYw1Rr0iLweuPNvhV3LdgdmEA
Date: Thu, 17 Dec 2026 00:26:44 +0000
Message-ID: <ad85dbd8f7a503f5ae20b714f2ee0f682045dde8.camel@intel.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
	 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY1PR11MB8053:EE_|MW4PR11MB6763:EE_
x-ms-office365-filtering-correlation-id: 9e227b2f-847e-41fe-c227-08df5bd46de5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: yUBOoHR1YGImWzNUhI66F1KEsckKEwXMdk6isTmJ85TAyr/TuC4VpdT7V4hNS1ZcTLZMT/xxtP4QXyAv7OO0ybKr4DeFJp5gRRqOIHQosgtHG4BcG/JklLh+dOXFmXA3XctFy7hwsbG4kt6nLo3GgOKZTgyHSX/QLVZnkv5rE2CReLqG3AGXNHuUyi2M7tYERB4KkrZG4Kk0dl2EjYRjbKWHhyqxO08/qoIMul5Ikxo7vc9JiaHMI9ltP9UA9jH3RIUUj8lhA+EdNg6xbR6VM+S5JoKjwqryDQifxMaIoo7wjw59fnX4/G13TPGS7PeTzDQMk8/k9MSSOQjwlrlitA6sUxtEkoiIkGQbqGl9R1rwFTRWhU3wD3aKdMnxDBsVjw5jvpAD7gk2nW00XjrpAV4r540pcE0k/XLOn0AvTMcx7FL/ClkwZAN00LTkjib0nfYTLl311KL7oAQEzztqb/ydxBS3h4uivQSU1f/FyMEPaxgbQPWp909zMd3YGH/1+npGcj09bD4J7JiHinzvsc6ZKPzCDEGCc54NK9apQyn/M+X5DEdtviEg57VQM4OBjsC3NlFtSscVlPSct9J+c+RuFlBvnTXIQcgJeUbIwLTNiNCBgPUwUyCRz9vPmu4VCd+dA4l6+4U6Eh7xPTcZDM1gD03yueJHkIqeLqaBRhO8G5jae+uZ6f0q/Gdg9euy
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR11MB8053.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QklRejAwZ1hiTTdpbElZSW5jVm16SlVYcTd5UURsbGEwcWdxNmlCbDNEU1Z1?=
 =?utf-8?B?VWpncUFqWk1XMTg4MkZsc1J0bWpNZmpXaE4zcElBVCs4T3h2aGpyMlY3RXRR?=
 =?utf-8?B?ZXZhUUVsTzgvVG9HUm11a0dpZXZlODJsUGpLMVJmZlZ6OEptRDJaTHdIemo5?=
 =?utf-8?B?TDRUL1FMQ1JIRUc2TDNQODcvSGFZWVRyUm85MFA3cHAyQnptdHZsUkhqVktF?=
 =?utf-8?B?SjBhb2l3MzRhZzI2RTJaRThaWWxSRnVrM2Z0WWxCM0hHRHh4YjgxdldaQWk3?=
 =?utf-8?B?UExxeE00cDhWU2NSNVNQRjVFeWRtVU9obWlzR24wWWtZS01hTVVRR0k0TjNT?=
 =?utf-8?B?N3dkbC9QTS9zVnl6USswYUgxV2JQM0d0UndaUE9ZVUlvOXV3RWZLWEVPa2hi?=
 =?utf-8?B?RThCckd4c2ljYlhzUDBTd1NEUGtPWGtuQzJqZFR4K3JOMDdDc0xEQWpyb0Nx?=
 =?utf-8?B?Tk01dkFPVzJPdHlESUNQZWNPR3h6UU0zaitxUFhPNDhRTktHbWZ1dUcwMnZG?=
 =?utf-8?B?bEhDN3V6Z3czdVc5VlBBNVBvUVV6REQ3bnkwckV5dTVBcXZ6Ulp3dVJrTFp0?=
 =?utf-8?B?aGVRbmJ1SDAvekhUVmJ4VGE4bU1NY084SXBrRjRmSEZScms0T0R5RmxNMC9l?=
 =?utf-8?B?dEpyd3BjS1N2Tlp3VXhjeG5VNXJOOXkvd1hSclViY1pnOTRMMDhNcGp0dFRp?=
 =?utf-8?B?d1J3MnBaRFI2ZzNzK0dYMWt1RGdpQ3ZDSWpqTVR5Kys3NmFpZVppTkFYRWFn?=
 =?utf-8?B?bS9KcjArOS9DVWhGMzVSQkx3RWFNeFBURnNXTjdPbnZUOWxQTmtSY3N3Ny9Q?=
 =?utf-8?B?RklrS2NTSmJ2dFJlbXY2eHhpMUxzWXhpc09WYVdmQXR2VC9VUzFWQnJqdCt6?=
 =?utf-8?B?ZnJ3L1U0MmJQRGRacnJQQWw4STBDWGVDaHl3aVlTZnJtRno3K29nTXg2M2lt?=
 =?utf-8?B?MVdZYzlYaTY1bmZMZW4zOExIakMrWnJxNy9uc0x5VUJwTDBFMnkwQnIwKzBp?=
 =?utf-8?B?NXFmMTh5YVNvUUpMRkFxZ0hrWEl2RXBXTnBqMm5nNkE5MzBUalB1c09XV09B?=
 =?utf-8?B?RHVaVWZRUVp3azBCV0hWR0k0aWpWZXE4eGkvS0dFM2lYbzJ6eDlnSGlWQ001?=
 =?utf-8?B?STROOCtYcm8wZmRyeDkzdHNZY0g3REJIUW1RbS9DaVkvS1A1UTZHaCtsdGFL?=
 =?utf-8?B?d1dSU3JiSmg5YUFTQlk1TFZGRHRET0loekFqenZCM05jUkJBWHVpMUFXUmk2?=
 =?utf-8?B?OEQxQnhoK0UvYnhNT0g2ZjkrSHVuNThITTlCOGZ3NW0zS1l0S2lmb2lrdVI5?=
 =?utf-8?B?cnV0YVlYTEw0cFNXQWE1WmxRYUVIQTJqa3BqdlY0VmcyT3ozU1piVHBJR0Zj?=
 =?utf-8?B?d2t6WnlBNWpQOUE5Z1FVVENpdXJCeWR4a2w3QS85Q2FNQlJsemtQUlZic1Ix?=
 =?utf-8?B?ajRJektka2h2MUFjRmQvL1lBTWVpTUt5ZGVZTkZIR3loUHY0UTZjRXg1aHJ2?=
 =?utf-8?B?Z2kvTzdvQ2RLWE9vRHpVNjBmcnZIemdtd1VoS2pUNnZqUWZmRkM0R3gxMGxR?=
 =?utf-8?B?M2tFRVVBMmpvQkJ1NEZNZ2dKWXkyK2YzYXhkbmNxbDFpYWtoejBldGIxZEU1?=
 =?utf-8?B?SEROOWVzMDQ4Uy85c3dBdFRRZUhpdFdXdC80K3N0RnhKZ1MwbnNENkNBYkN2?=
 =?utf-8?B?VzZ2SkxtQ2VmU1V2cUtZVVh5OCtlMVJNYnhzbTd2UTBrazliQ2FJUHFTT1I5?=
 =?utf-8?B?OCs5bk1NcWtKc0MxMGM5ZVFkcnI4M25sZVRsamF0d1VRald0SWxZclhtb1Zl?=
 =?utf-8?B?TmVndU1DSjVuRHR6WkwzaXV6UU9ldEVESmNsU2M3WEFENlI2Q3lDUXBzdzJS?=
 =?utf-8?B?Z0RNaXNuTUZmWVpFbnE1Zm91aUpaamRIdVBzTlNNV2ZUdnU2cmFETmNJR2tT?=
 =?utf-8?B?SUN2WlB5c0o0ZGhhNE0yNjhCQ1YxdzVtV3BLa2pDWjZKMUxiUTFWSlEwVnpP?=
 =?utf-8?B?R2ZTaWZDVmdTTzdyaStEcVJSNVptZzJxVkw0ZTRHRndrcUZFZFpsWldYcGVw?=
 =?utf-8?B?cjFMMDFPUHZhZk0zN0ZzelQ4SlVFQW1FS3JBQ1hpazBCd2hLK25JK2h4YkN6?=
 =?utf-8?B?Y3lKOWl0QzB1akt3WkZJeFZoaVFjaG5XRXFoR3ZYcEt5QUZjV1NtNC9JMU0r?=
 =?utf-8?B?KzV1b3BIUEpONzZ2bnc2UW03KzYyM0tRd0ZMVlZ0UW9SVjVwL1VOZnErajNk?=
 =?utf-8?B?QUdQeVRKQWxNMDkyUEMwajZhTSt3MmdidlRJTTdLMGhZZ2RrZEVGckpMZSt5?=
 =?utf-8?B?b29rdjlaWE9ZdUFxd2VEOStVdkpPbkpYdzBOTmVkbXJ0cFdyQXM3US84bUVZ?=
 =?utf-8?Q?mJ7BBKiAZmoCb3jo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <33456DC22223C44EBACB6BB743E452D4@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: MiUr9a01QryHpE6p0us5RyyEj+WEoF74UfNIM+9Tij03HtPgA30KE13aVbDXNMbV0f5sLqKmTrwnrIwLW5WorC90+0awF28pO8c/2MP58KdqjlyrGGqJavq2Zd/kyVy3sdRPLOpcdcwv2088XU3kkKbUgt8e+xgGckpmYwYTkIjV9ByfAkk1HZP7/u5lr2mIj1gC05/1JGS3F/1hbKMdP9WYMUOrJJ0yq5uNNSeT0Mb2foj21uhMW//GLG0ePeF3to4AJp5lvwsiJtYitOwDvm/iu/f5O3At1NIUpBEYzi0DOxdYzoFdZQDN2eBgrNhnHL6pjB0Q+70BJQamNv/yiQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8053.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e227b2f-847e-41fe-c227-08df5bd46de5
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 00:26:44.4758
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oYWRHW1rrl+Y2VSkqIHKDBcsfSUkQ74uPdqWXPckv8N7HKzIhdWMBkvUTa4ohAhd93mePdPgnRB4+lAZ1QYG2kYfsG3zmCL5ECsXYRTWt/Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6763
X-OriginatorOrg: intel.com

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDEyOjQzICswODAwLCBYdSBZaWx1biB3cm90ZToNCj4gVERI
LlNZUy5DT05GSUcgaXMgY3VycmVudGx5IG5vdCB3cmFwcGVkIGluIGEgU0VBTUNBTEwgd3JhcHBl
ciBiZWNhdXNlIGl0DQo+IGlzIG5vdCBleHBvc2VkIHRvIGV4dGVybmFsIGNhbGxlcnMgKHN1Y2gg
YXMgS1ZNKSwgYWxzbyBiZWNhdXNlIHRoZQ0KPiBsZXZlbCBvZiBURFggQUJJIGRldGFpbHMgbmVl
ZGVkIHRvIHBlcmZvcm0gdGhlIGNhbGwgaXMgbG93IGVub3VnaCB0bw0KPiBmbG93IHdlbGwgd2l0
aCB0aGUgY2FsbGluZyBjb2RlLg0KDQoiLCBhbHNvIiBiaXQgaXMgd2VpcmQgZ3JhbW1hciB3aXNl
LiBNYXliZSBqdXN0IGFkZCBhbiAiLCBhbmQgYWxzbyINCg0KPiANCj4gQnV0IGFzIG1vcmUgY29u
ZmlndXJhdGlvbnMgYXJlIGJlaW5nIGFkZGVkIHRvIHRoaXMgU0VBTUNBTEwgbGVhZiwgbW9yZQ0K
PiBBQkkgZGV0YWlscyBhcmUgbGVha2VkIGludG8gdGhlIHN1cnJvdW5kaW5nIGNhbGxlciBjb2Rl
LCB3aGljaCBkZWNyZWFzZXMNCj4gdGhlIHJlYWRhYmlsaXR5IG9mIHRoZSBjYWxsZXIgbG9naWMu
IFRoZSBmaXJzdCBjYXNlIGlzIHRoYXQgdGhlIER5bmFtaWMNCj4gUEFNVCAoRFBBTVQpIGNoYW5n
ZSBbMV0gdHdlYWtzIHRoZSBSOCBhcmd1bWVudCBiYXNlZCBvbiB3aGV0aGVyIERQQU1UIGlzDQo+
IHN1cHBvcnRlZCBieSB0aGUgbG9hZGVkIFREWCBtb2R1bGUuDQo+IA0KPiBBIGZvbGxvdy11cCBj
YXNlIGNvbWVzIGFzIHRoZSBURFggYXJjaGl0ZWN0dXJlIGhhcyBpbnRyb2R1Y2VkIGEgbmV3DQo+
IHZhcmlhbnQgb2YgVERILlNZUy5DT05GSUcgYnkgYWRkaW5nIGEgbmV3IGxlYWYgdmVyc2lvbiBm
b3IgaXQuIFRoZSBob3N0DQo+IG11c3Qgc2VsZWN0IHRoZSB2ZXJzaW9uIHRvIGNhbGwgYmFzZWQg
b24gd2hhdCBuZXcgZmVhdHVyZXMgYXJlIHN1cHBvcnRlZA0KPiBieSB0aGUgbG9hZGVkIFREWCBt
b2R1bGUuDQoNCisxIHRvIHlvdXIgbGF0ZXN0IHVwZGF0ZSBvbiB0aGUgY29tbWVudCBmcm9tIFhp
YW95YW8uDQoNCj4gDQo+IEJlZm9yZSB0aGUgdmVyc2lvbiBzZWxlY3Rpb24gbWFrZXMgdGhlIGNh
bGxlciBsb2dpYyBldmVuIG1lc3NpZXIsIG1vdmUNCj4gdGhlIHJlZ2lzdGVyIEFCSSBvcGVyYXRp
b25zIGludG8gYSB3cmFwcGVyLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogWHUgWWlsdW4gPHlpbHVu
Lnh1QGxpbnV4LmludGVsLmNvbT4NCj4gUmV2aWV3ZWQtYnk6IE5pa29sYXkgQm9yaXNvdiA8bmlr
LmJvcmlzb3ZAc3VzZS5jb20+DQo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8y
MDI2MDkwNDIxNTg0MS4zMDMwNzAtMTAtcmljay5wLmVkZ2Vjb21iZUBpbnRlbC5jb20vwqAjIFsx
XQ0KDQp3aXRoIHRoZSBuaXRzDQoNClJldmlld2VkLWJ5OiBSaWNrIEVkZ2Vjb21iZSA8cmljay5w
LmVkZ2Vjb21iZUBpbnRlbC5jb20+DQo=
