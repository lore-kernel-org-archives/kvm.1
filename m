Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796431124;
	b=WDg9L/Y1pBeTul3Z0QNbWYSMKmXzwwIitPPClBnxxxl1UWv7a5Hp8gZy/qI+AXBXxqSm
	 GC1jERT4S23VmwpSTRBgiGq+xX1GsE2z2/HLPuRlPjnfb/1ksn4pNUY+CLVXnHCfsLP8/
	 ps6nDRICgmkLZowy2/puSxoJk1Uhr/V9WU+8eBwmm/bArHZm1iD5ghuYSX1Wn1u6UFyXm
	 cSiPy4EWVWexCy0uuqALiG34VSH76l6xktg6LWl0vMIf9mGuiBnMv8QehaSN7TkdUa7D/
	 dSVNspHiMGq/tuGZPoC7S1M87qwm+k3nP1USBsmXMHkVRJGIGKM1HHTtxLkskG8XS1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431124;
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
	bh=UAecAWnCzp3yccAcr+rvDa+rQF8pk2QgnwHEcvfkT0Y=;
	b=wOPaLrIoiIaUEGZCnfdA+6QZsnVYJlfN0FsTv/WIQhay689lMu2mf+lmYU10uWS8/6vL
	 eRXNhlwLnZNGQAo4qV1wHR+mNbhMMINlT/p1UAWtkW372dOQbtp4sAPI3dWGi2VikCvhe
	 Mi3BILvNUhMQHq3KrY6+LQGW9/VpqI0lUFIX9XWKnr7WfWBWgJQnqr8MhNTpcSVwJv8fE
	 n8MrhKQzYt+owNqcYoFmz697ZIMnSR7x3Bs3PT7GddCq8YVaZvqClHjb7CGCJhFdXkojT
	 U0XsvA0zgm1THSlqvsflNkAyWoXrD7+VNpRSQ8FdPmsxZxVvyGYJ36fPsiWm4CPpqkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nrshDHbb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97CA606A32C;
	Sat,  5 Dec 2026 00:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nrshDHbb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796431124; x=1827967124;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=UAecAWnCzp3yccAcr+rvDa+rQF8pk2QgnwHEcvfkT0Y=;
  b=nrshDHbbf3jhDM5svXJjE2hYZLwOENtVM2AilkPO+pm1Im+AXL+w0uAJ
   tOBO2aLsrGxmblO7u3pLGeTsp/6zyGXyFydtq9LR2BDJ+Vb75LGOV7eou
   8vjL9f8u0QujaDQixscfiNoglLphUGuc0YojFwIbUAX/cC3XjfeMP+4J2
   grI7gIZODv1+7kCx8dg2TXXTJtUxhNfDmGa69q3QAGFi5muslFNTRTn1k
   DxmWQ3c4k+ptmSs5qFMLY/NTFiKkhn0SEz+0/E47NP85I/z1GPRwARmQC
   K4Kq1H2siGw0A5onRpTiBDnjBJVqgF0qOHl7vBzzxLH9VHVkExFPyIiIQ
   g==;
X-CSE-ConnectionGUID: xSTCXNOoRfWEp4L9xBPvhA==
X-CSE-MsgGUID: SdEAp6D8T3+EGDCoBMLSng==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5307970"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5307970"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:38:43 -0800
X-CSE-ConnectionGUID: uKN67EZCQDqY6RyEQTeWaw==
X-CSE-MsgGUID: zEMYrR1oQ3ermrWIyqIHBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14464152"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:38:44 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 16:38:42 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 16:38:42 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.33)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 16:38:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tP+2a/P0x/6tBu961nCUlPGGo1LzIgJZzFFH19EJbnw/mbxgqEsJFVhhuKsfIaxmyelcsFPeN1ynvd2/kTlIO24DrwPOugjXteNjhcSfD+DH120z5jiOgcvGIQ34McfanaFaLQ1DI0eb5Zbrelqwbs9sFQzPSepjKnANCmWOFC2NjB1EdL1MZztv+mvFJghJf3+qprmdS0vXNd088kHV3v8aDH8OvnrnWWLEUSeVGf2X4qkRnPy7IDU+BkNePaj5tZp/fmUVTR7Wnp76zB451o6UiLSf3FaWj3aSZMLzSydKEJpeUiowrXpMGaRJmTwhhm1r3/YwXf2l0mX6FFzTKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UAecAWnCzp3yccAcr+rvDa+rQF8pk2QgnwHEcvfkT0Y=;
 b=BY6971t3MHjCat4mExzHYEF15jcCxPiAdgTMTRs2PPqJeVjIg6XcPjB7vretSrmfErmnwcwtKG75jtEeEGstVtSBGfD8WoWo//ziBpvFcJ0ygC8MwlmyzQ4LCDwWbyRE+9VdAK68HcD+pxgDs6A8xjwZf/mHbsn2j8BB+n815iRZbaEaByJCdt9nTa19r9fqFDMhr2+oHdWXMuFCIREqDC73YVS4H/nhZmF67rLV3EC8n7ti0eBQ53c2R1DxeRkPdQvU1lBVTEuXI43pmLJHdqlbpe3mmmERDmK9ATF2Vw0GQYR+EOfmrZt9qRSdmFSenN2eifnA6mjHPHcaF+sNRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by IA1PR11MB6196.namprd11.prod.outlook.com
 (2603:10b6:208:3e8::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 00:38:33 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 00:38:33 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Gao, Chao" <chao.gao@intel.com>
CC: "Van De Ven, Arjan" <arjan.van.de.ven@intel.com>, "Xu, Yilun"
	<yilun.xu@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "x86@kernel.org" <x86@kernel.org>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "mingo@redhat.com" <mingo@redhat.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "tglx@kernel.org" <tglx@kernel.org>, "kas@kernel.org"
	<kas@kernel.org>
Subject: Re: [PATCH v4 2/2] x86/virt/seamldr: Support multiple sigstruct pages
Thread-Topic: [PATCH v4 2/2] x86/virt/seamldr: Support multiple sigstruct
 pages
Thread-Index: AQHdg949pRwf8WHLFUC9OtUixSAGALdNmi2A
Date: Sat, 5 Dec 2026 00:38:33 +0000
Message-ID: <e7b209044a039eacf5dd1b17b0569a7869627e8c.camel@intel.com>
References: <20261204105951.1811487-1-chao.gao@intel.com>
	 <20261204105951.1811487-3-chao.gao@intel.com>
In-Reply-To: <20261204105951.1811487-3-chao.gao@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|IA1PR11MB6196:EE_
x-ms-office365-filtering-correlation-id: 456310b9-dca0-49fc-2771-08df526817a8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|261022075727099003|38070700021|11063799006|261026121527099003|10067099003|56012099006|261022113327099003|261102123227099003|261022115727099003|261021121427099003|22082099003|18002099003|4143699003|3023799007;
x-microsoft-antispam-message-info: iTHX97Hi0MfVaNrGJaUwx6jHPijzi3DJkV3yvDpNPCAWZpqU85nh0YOiarB+EEEQE3+dUC6HWTezLovxnzf0rdwLfvd9J8fY9qci9Yc9f92xhUqR/AqWvp3ygtb8SLD8buNu2kNnZdMonn7eFPWzE7a85W+BYAe9Fe3gUZj+dYmPh9WHD+/QJga95IRtLzc6QYV0/1qOk/c+grASs/DiopoqH6w9osZgy6zXYnx5PlbUWrA2JTifk9fvclCIJeV/i7POONjtF3pU5Evu55QF4XxL8ili8tNZwJxNKvmQpXTnTH4YOzP5EenSVVifFSpFeOYJSFe8o82UmtBg/NKxwa3lrGC0lWvtCvexIou9e+Jqbfqv2hkLe4urCRnpexWSb0FaM9sK/f9XLiRiealvA+y9lLVEvzUM0fPsJ8TOaoFALLfBZSpfG55qkHsGSt0VWnFhqG/idrDRy10p+8mC3UBeyMOcpIIEdQKWrytwqALXN6tMEPbQ1rFXKxo/LGLY+ljqzcslylxTW6Ieka6wIA8LfKnADR0iL/0cy/XqtLCKqYP4NQo/INz9h4CRiZV9fZJFvdYqGJW37mrhuHTlVEYEWAhrq0t8zIDC7FZLyTn1qUNjp9dcxdC0yZAKL+c129NGgvkJW0A+FzJMgGPTwqEm+w0boAhPyNGi41A9f4ES00XRpo7VXiBeIJqvJVUN+/E8Sp2rN9yK7tyjUDGVMrmyE4CHJHrmRVQ7DvX5FLg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(261022075727099003)(38070700021)(11063799006)(261026121527099003)(10067099003)(56012099006)(261022113327099003)(261102123227099003)(261022115727099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Sk9jaEJaTkdjSkZkc3BiU2VPaHp0T0QzS1VJd1E3YnRIRnNQYkcxRTV4NG5u?=
 =?utf-8?B?TFl1U0wrL2taaDY4QkRGMCtUL2tKRkdzQXBiSWlGUmNiM0kwQXAra2MrRmJP?=
 =?utf-8?B?Rnd4ZXl5M0kydDhWU3E5azFTWkpTY1VsQzNuTzJJTG5lbnVnSWIwZFhaK24x?=
 =?utf-8?B?bk50N281M2xrcFZNeEFBcXVpSlhmTnJ3NmhJTmRNZHNua1EvbmdwNm9Xbm9B?=
 =?utf-8?B?WkNBWG5YVFJSQWJzbzN6NytGQTlSaVNSaWp4RmJqbGJHbDlDMHYrWHZCaEJ1?=
 =?utf-8?B?QnQ4WkdYbVROeVp6aXhDYWZobEtiWnJIWFQrc0RYOUFlMlFoUER6ZUxmYnNw?=
 =?utf-8?B?QVdsUjM1bWt2eGRTS1B6NmpPMXdsampnOXhkU3FBdlZpakZMdjA3a3BXNStE?=
 =?utf-8?B?UERxR1lGUk9uZzBaSXVwN2tUd0s0aDdoUzBtd1c1aExTdHVXbE5RbStNbnZC?=
 =?utf-8?B?dm05clMyMnBhSldlY3o4c1ljTUxrQmVMeHZLVlZxZG80QUZqa29IQ2gwVGQr?=
 =?utf-8?B?NjlPZDVPbjVMR2ZsQ29CUUJhV2p3SGdBMzhyOUdmcTRpdml0dzVwZGcxa0Fa?=
 =?utf-8?B?QUN1bGVoTlUvOUJ1aUtQRTdVYnRCcU5SRHFtUkN3aDhiUGMwdjlHTzNaQ2VQ?=
 =?utf-8?B?QzhTUWU4UzFYeXhCd2ZYbkcxUGlyVDhlWmR3cHZsZ3ZpRXhQR1QyN1UyQm1p?=
 =?utf-8?B?SjRqV2JpSmFGdFdBQVFtWlZuNmdSRTJVby9ETlB6dU9DT29TckVkMlVIYk95?=
 =?utf-8?B?b0gzaWNYK0lDTDhZSWVIamxmbEFIY0lJenBOaXB2S0JJcGtBMWJWVk03U2Nl?=
 =?utf-8?B?ZkZHQ1Bpa3dHcmVNU2pWeThjZHFLVkJ3Q1JUeGZyd09tTWdQSGlnYS8zd21B?=
 =?utf-8?B?UHcwZGc0cGsyMnFCWXFwL3F4aWMvMVBPb01odWV2QnpXNnY4c1hzbUdZRGJX?=
 =?utf-8?B?ajdZY0taZ0ZYY2xFaW9nMDFxZzBUMCsrQUlqb2l4ajk2RXdRVUszSVRyUm9K?=
 =?utf-8?B?V3h0RXp4UkFkUFJqMzVYYXczeXlqcGNlS2E3cjlweFFTUmtFbU9oUmlxOWM5?=
 =?utf-8?B?cWtlWDJhc2R4OHJxQTFGUk40WW9WV3ZtSXFubWMrK3lRV2FyTjVMNnM5MnQ0?=
 =?utf-8?B?WlJkOXRXNWo5S1RSWkNmUGYzT291RkFGbHZmcGlha2t0Ri92ZDVRM3VienNj?=
 =?utf-8?B?UDdXbWZTdXVtWWdrYWgxSU41dWlzdXE5SlNQYzRycjNvNXUxd2I3TGpuVkJW?=
 =?utf-8?B?TGxOZWIyVWF0WHJuaFJ6MDZSSDBRazJPT0NzZ2xPRXlwaWI2V0JqTmNBeDVs?=
 =?utf-8?B?UkxmdmRGMEJ5YkdaY2pCMmZjakZhY0FiSGlrcU9qYzY1R1BqbXFOYjlXSTdw?=
 =?utf-8?B?d2p0b2oxbUY5TWxlb1ZyclBlSGJaTFZobjRBSDAvU0Q4QWU0QVJ3aktUZUJW?=
 =?utf-8?B?ZnY5Z05NYWZZaFU1NE1Ia0NwQjFLNFlqSXRVTXg5cm5VaUlDSXhvT1FQRmJ5?=
 =?utf-8?B?eThWK1ExNWhjWVQ0RFAxOGcrNTgxdVMyS3VraEQ3TXFUdjRGNU11aFhHZ1hG?=
 =?utf-8?B?OUkvOThma1BGYzhiZFV0R3FRdG53YTQ3bnJqU05XVVJJbGZHSzhoV3R3V3JJ?=
 =?utf-8?B?THpmRzUxMzFsbkNJNmFtc3MybWxoMlUwV1A1bG5hdU9NVDh3ZkJ2NXozZDVQ?=
 =?utf-8?B?RXJFc1ZISjE0SXoyWExwY25nWTc1WE51VHZ3V0txdGNIc295ZHNobGVoQXhm?=
 =?utf-8?B?d3hWT2xmeXIvL2hXSnBiMWZXSGlnOXB0STJLMW5aRG13djhidXgwL2R1ZWd5?=
 =?utf-8?B?TDhXZ0VRSzYzRFlkb0ZOai9hcHFpWkdKY004M1lpTDNTcXQzQjd4cXhaS0pz?=
 =?utf-8?B?SjlFM2JXd2tKUmg1RHZ2Z1NJT0xtOUQ3eGtCYXIzQVJJaXRXRTd3MS92Q3Nr?=
 =?utf-8?B?alQ3Z2VUa3NMU0JFZUZIc3Jmb2lyYkxQYXR0eGZ2Vjdkdi9KME9SbWhHMlJz?=
 =?utf-8?B?cm01YW56TXZ3M0lwTnJUV2M2dUg5L3NhSVdwenFmbTFHRXhHL1FZSEFJNEY0?=
 =?utf-8?B?d0ZJeG5ZZnVkelVSaG9hZEZMbHBKYldrR0UxY3EyWWdqcVc4cHg2cFNUeUQ5?=
 =?utf-8?B?OWduZWxKTUtCKytMeDE1bmxyZ1RkTGZVRHBrN1JNZlFwbitienJlZCt1WDFG?=
 =?utf-8?B?Z2JMWTBEWmttTmF5M2pHS2swUEhtWXQvdnc4dFUzNHVwS1RveXAzdWoxQm1l?=
 =?utf-8?B?a1lQeG1FYUZRaGtPK25oTE5BNDNGZW92OGlIaGpoQWo5cG5zbnI5eDhpR28y?=
 =?utf-8?B?dms2eEhsMkFEWUVoNFBVR1JVMTE4Uk0zRkxHbW5JZVhPNDhIU1BVWUJWN245?=
 =?utf-8?Q?phXE6zsRL+IJU71k=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DEE46ED51E7D1B45A7842799DDA4987F@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: Dwuuglwm5gb9XdN9OeBvyhx20lO3Uawan/p6f8A8GP58WWfbcv15wfA2TFbj0QqOjkWfQRb6nvDj3t2JqiaO1Mw1ULvaSo+5TZOzHJh4+IIOd95v3GqMgRL/RH945Crpmfg82JZ0JHd8LJpE2KYp9ca1MJfBHGDp+H7ggIRHhmp7JoTKT3bX4N9IgrOtOZzTo+Pd5MGkjAUD2/0EIWp0D8AqoFjJ9t/0dBQkCqs8Lt2rNFZ2Ye8mw2fZuvXvLanLZHCuKxCAMIuawmNxrWnk9HnJ+k4GrNPltz3YBXsRBfEGausG3AlLtm7c3eRdALKk2O4MoSmA5Dofvt8HMQhr/A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 456310b9-dca0-49fc-2771-08df526817a8
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 00:38:33.6789
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: M0wAIpBbZHMxAjzFiA71myc6yQ74zL2JUCPUN7MDFIgPU26oE0EbXuCSaqLmgL/ut7DGuEKh0gM8glg9L3K/lx/wAWHqZicQgwoYehg/e/Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6196
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDAyOjU5IC0wODAwLCBDaGFvIEdhbyB3cm90ZToNCj4gVERY
IG1vZHVsZSBzaWdzdHJ1Y3RzIGFyZSBsaW1pdGVkIHRvIDRLQi4gRWFjaCB1cGRhdGUgaW1hZ2Ug
Y2FycmllcyBhDQo+IHNpZ3N0cnVjdCwgd2hpY2ggaXMgaGFuZGVkIHRvIFAtU0VBTUxEUiBpbiAn
c3RydWN0IHNlYW1sZHJfcGFyYW1zJw0KPiBhbG9uZyB3aXRoIHRoZSBtb2R1bGUgYmluYXJ5LiBU
aGUgc3RydWN0dXJlIGhhcyByb29tIGZvciB0aGUgcGh5c2ljYWwNCj4gYWRkcmVzcyBvZiBvbmx5
IG9uZSBzaWdzdHJ1Y3QgcGFnZS4NCj4gDQo+IFREWCBtb2R1bGVzIGFyZSBtb3ZpbmcgdG8gYSBw
b3N0LXF1YW50dW0gc2lnbmF0dXJlIGFsZ29yaXRobS4gSXRzDQo+IHNpZ25hdHVyZXMgYXJlIGZh
ciBsYXJnZXIgdGhhbiB0aGUgb25lcyBpbiB1c2UgdG9kYXksIHNvIHRoZSBzaWdzdHJ1Y3QNCj4g
bm8gbG9uZ2VyIGZpdHMgaW4gNEtCLg0KPiANCj4gVGhlIFAtU0VBTUxEUiBBQkkgd2FzIGV4dGVu
ZGVkIHRvIHRha2UgdXAgdG8gZm91ciBzaWdzdHJ1Y3QgcGFnZXMuIFRoZQ0KPiBwaHlzaWNhbCBh
ZGRyZXNzZXMgb2YgdGhlIHRocmVlIGFkZGVkIHBhZ2VzIGZvbGxvdyB0aGUgZXhpc3Rpbmcgb25l
LCBpbg0KPiBzcGFjZSB0aGF0IHdhcyByZXNlcnZlZC4gU2V0dGluZyB0aGUgJ3ZlcnNpb24nIGZp
ZWxkIG9mIHRoZSBzdHJ1Y3R1cmUNCj4gdG8gMSB0ZWxscyBQLVNFQU1MRFIgdGhhdCB0aGUgYWRk
ZWQgYWRkcmVzc2VzIGFyZSBpbiB1c2UuDQo+IA0KPiBHcm93IHNpZ3N0cnVjdF9wYWdlc19wYV9s
aXN0W10gdG8gZm91ciBlbnRyaWVzIHRvIG1hdGNoLiBJbiBhbnRpY2lwYXRpb24NCj4gb2YgdGhp
cyBjaGFuZ2UsIHRoZSBsaXN0IGlzIGFscmVhZHkgZmlsbGVkIGluIGEgbG9vcCwgc28gZmlsbGlu
ZyB0aGUNCj4gbmV3IGVudHJpZXMgbmVlZHMgbm8gbmV3IGNvZGUuDQo+IA0KPiBVc2UgdmVyc2lv
biAxIG9ubHkgd2hlbiB0aGUgc2lnc3RydWN0IHNwYW5zIG1vcmUgdGhhbiBvbmUgcGFnZS4gT2xk
DQo+IFAtU0VBTUxEUnMgcmVqZWN0IHZlcnNpb24gMSwgc28gdGhpcyBrZWVwcyB0b2RheSdzIG1v
ZHVsZXMgd29ya2luZyBvbg0KPiB0aGVtLg0KPiANCj4gUC1TRUFNTERSIGVudW1lcmF0ZXMgaXRz
IHN1cHBvcnQgZm9yIHZlcnNpb24gMSB3aXRoIGEgZmVhdHVyZSBiaXQuIERvDQo+IG5vdCBxdWVy
eSBpdC4gVXNlcnNwYWNlIHNlbGVjdHMgdGhlIHVwZGF0ZSBpbWFnZSBhbmQgaXMgcmVzcG9uc2li
bGUNCj4gZm9yIGVuc3VyaW5nIHRoZSBtb2R1bGUgaXMgY29tcGF0aWJsZSB3aXRoIFAtU0VBTUxE
Ui4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IENoYW8gR2FvIDxjaGFvLmdhb0BpbnRlbC5jb20+DQoN
Ckl0IGxvb2tzIGdvb2QuIFRoZSBvbmx5IHF1ZXN0aW9uIGl0IGxlYXZlcyBvcGVuIGlzLCBpZiB0
aGUgYml0cyBmb3IgdGhlIGV4dHJhDQpzaWdzdHJ1Y3QgcGFnZXMgd2VyZSBwcmV2aW91c2x5IHJl
c2VydmVkLCB0aGVuIHdoeSBkbyB3ZSBuZWVkIHRvIHNlbGVjdCBhDQp2ZXJzaW9uLiBTZWVtcyB3
ZWlyZCB0aGF0IHRoZSBzZWFtbGRyIGNhbid0IGp1c3QgY2hlY2sgdGhlIGZvciBub24temVybyBm
aWVsZHMuDQpJIGd1ZXNzIHRoZW4geW91IGNhbid0IHBhc3MgcGZuIDAuIE9yIHBlcmhhcHMgdGhl
IHNlYW1sZHIgd2Fzbid0IHByZXZpb3VzbHkNCnJlamVjdGluZyBnYXJiYWdlIGluIHRoZSByZXNl
cnZlZCBmaWVsZHMuIERvIHlvdSBrbm93IHRoZSByZWFzb24/DQoNCkl0IHNlZW1zIG5vdGFibGUg
dGhhdCB0aGUga2VybmVsIHNpZGUgY2FuIHNtb290aGx5IGluY3JlYXNlIHRoZSBzaXplIHdpdGhv
dXQNCmJyZWFraW5nIGl0cyB1QUJJIGJ1dCB0aGUgVERYIG1vZHVsZSBuZWVkcyBleHRyYSBoaW50
cy4gSSBhY3R1YWxseSB0aGluayBpdA0KbWlnaHQgYmUgd29ydGggY29tbWVudGluZyB0aGF0IHRo
ZSBURFggQUJJIGlzIGRlZmljaWVudCBpbiB0aGlzIHdheSwgZm9yIHRoZQ0KcHVycG9zZSBvZiBk
aXNwZWxsaW5nIGFueSBjb25mdXNpb24gdGhhdCBzb21ldGhpbmcgaXMgb2ZmIGluIHRoZSByZXZp
ZXdlcnMNCnVuZGVyc3RhbmRpbmcuIE90aGVyd2lzZSwNCg0KUmV2aWV3ZWQtYnk6IFJpY2sgRWRn
ZWNvbWJlIDxyaWNrLnAuZWRnZWNvbWJlQGludGVsLmNvbT4NCg0K
