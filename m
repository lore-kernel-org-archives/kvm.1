Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830547;
	b=unRAO4k7JBSIC4mSz9YJ9/HhUMaMG/ob7l7n6rPsTyuP6KZJ38gCmviaUPIE5ZqZ3qjs
	 AWgyCdclTxvDfM8RVbE+cglHax2Ta/pyLgufckbbKUopwgvrtFY0mNaX8Ofd7KNXga7Iv
	 FVnczyW5g+jep6pgX082lLYrf6ltzKIIX3gi1r1H6yprGRbUcTwvsFAlz3T9IIlXXPwFD
	 ZB7t1a9+YhSV09CCQiCqmphZKQkyuL5R5zGythK1E59usJgqZ1Sw5ACgvIeWhlslXJDQy
	 aSEsgiXe1jcqTC778W4HrxjDilLdmgliyacjTm//zFj9Fkih9Ty31wwcwMkUk1DKIMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830547;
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
	bh=5pLjPdKnSEVSKnyCc8dD/33rH4Ff3MZQN+8BzmcWfrI=;
	b=QBmBpnWvTQkBFER9RxSWpV0RGb4tKGO0pz8hcwBPI+HhmwY7eqJ143ccDp91L2bR/gr7
	 LDf9r30paE9wIPOYVQVseDmq5UVQF3tAp+TQkHqf6yhvQ4aHfA6fbB7/LohUmiADYLQoJ
	 gnf8NRTTwcWrc/9ZLXhXJ3VIJAnxc8W4UivInsQpe9afek9DzyvIXdkFe3tbq8HBDKS46
	 /COgLfIASB0kBNV7wh/Q9v80USkY/Pxob+M7ibBGO+Kt3EIF4Z6uQuwqytAJBtBg7jKX1
	 26Odm4OdRHki8h6i9byevYtytYaTBxmMG2B9ojcRIYe3pyluQTQDA2p1CrL9RCwHo5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dP4AthDe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186FE606A31D;
	Wed,  9 Dec 2026 15:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dP4AthDe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796830548; x=1828366548;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=5pLjPdKnSEVSKnyCc8dD/33rH4Ff3MZQN+8BzmcWfrI=;
  b=dP4AthDev/6oqOR5MY4jOliKCKcCm0+oODXfSu74IrFNEpkvnZlc3TEF
   SqC2d4S9GYCpVBDW/ILTUVds/cO4t0tyupCRUJPBtsM2flxFNUJS54s/E
   ezdHalwP9MGzYHNKQbfs8Fw23k6i++nUlo4WO18LDq028QTKy6HpUE1zA
   3urkeKhPhtKHqh6BIsI86/vqwg6ACaOXuNTAFCV1jgArs8uWskMhXnkQQ
   hRle1Aq/+tk6cxsTkjJxHPHF7nNoM/+PwHvlB3prPhehV3ZqjZqZpoQcT
   oQgBAKLjszm4jtDznJmcWEk38kJZAVfRdE7cUUVwAAMWyJzO7GyD6Mt2e
   g==;
X-CSE-ConnectionGUID: bKUmetCvTN2FYaCLDcddAA==
X-CSE-MsgGUID: 0Cb/vGPzROOT7TSp7mC5Ug==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5657526"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5657526"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:34:35 -0800
X-CSE-ConnectionGUID: ID63tV1YRP6tfJRLEsMRuQ==
X-CSE-MsgGUID: y0zA/TuHROWPE8NUNThkYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15074631"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:34:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:34:33 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 07:34:33 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.50) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:34:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LLdUhvmkVlYhM7YPMUU9T5/o4Ngdd1B1im7u7ZxmMwo8loN1phDll91kkIfQBctTWnOfnRfsUujXFGcYraqDHvUeWR8GiaJ8w0arj62VT6dasLa8soegCbYo2XyvNMXqOPAStfYfz+Q3MbSgnnXhHXTllpsJW2nkgQTQ7/FcQs28g9887V1lOAWPS0wNkbGqHOVGsa65D322OGymP1UDt7rIlZyKY7RxPhHgQlwt1oyfWmZmy27po7BBktcPXqc5j1JSNvyhsi/3KoOLkiBHHdtILKf/GH8kCrCVwnADtgujmR/w6kiQctS5f9NMW2ZRON31xErm7mtPewL9uozoew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5pLjPdKnSEVSKnyCc8dD/33rH4Ff3MZQN+8BzmcWfrI=;
 b=SgSljydk6m8WysgsvDf4Fm8bkeMlbmV7CCVpH6EfYW6JJojF+Zo6rc/N5NV7tCjJJYvssTjsYUk55rMHZNJE44dllHEqqSZ3nVHogydQFJW6tdc+v58CwXpdCQZNMaSR0M1SyfbrazeYLCoT2MurGt7AgXuLEpdXB0k54eV+baosE+D69ifcYp83aAKDXAKK+3qA6pWp3+ffQB3uZvHePFN9dCNrNBTxuHB733VZaQlOXWL2RoxAOX87rZSox1ZlEX2QDLVtuElWT67SgU1u2YvYf+GHF1TzxubRZbD34HuwIhinSQU1emj2xNGktSELpaFxIr2nO9wBxN2NfSsGoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by PH4PPF722C57DB3.namprd11.prod.outlook.com
 (2603:10b6:518:1::e68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 9 Dec
 2026 15:34:30 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:34:30 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "pbonzini@redhat.com" <pbonzini@redhat.com>, "kas@kernel.org"
	<kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>, "Fang, Peter"
	<peter.fang@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>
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
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Thread-Topic: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Thread-Index: AQHdhBxTDyUzliu2HEOCzYTaYYoQcLdU3VaA
Date: Wed, 9 Dec 2026 15:34:30 +0000
Message-ID: <a47f44487d2cb6995f92ca0c273410b7425e3c69.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204182022.324230-3-peter.fang@intel.com>
In-Reply-To: <20261204182022.324230-3-peter.fang@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|PH4PPF722C57DB3:EE_
x-ms-office365-filtering-correlation-id: bf323ad4-f26e-4ea5-4ebf-08df5609eaef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|366016|38070700021|261028144727099003|261026121527099003|261022105027099003|10067099003|261022075727099003|261026140227099003|56012099006|11063799006|261021121427099003|261102130727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info: Zg80D143Ub+llBOwkiNJcc7+RhEBBbLbKoqK51xYQmroPaST3kiMVpHjqpnxkIyLooWbQH2aI2Q6N08KW0YTn469t1ywV3nQQ7RpJ+dCuhRXoz8n7c1ordx67rAEhc1oxUfrvSEdfJ/HZTQZ308QXZqMof43yFWkG/du2qFSAvmE23vKkmIf53yi2UPxr1T9os8uHIi3Gh7/qS9656F2rHgGNT2znrjXWWIb0+T3c7h2gmRUJXqlPFr1ZYHnE2yd1j/sEZqo0jMncNSee2oa4pZqR+IC8FuqMRGl1bNPfRTIsum9w32vi4upVuv1vso6Zeb9/+BagAgsHv9G7oGlArgk5uSEl41MALJ9QXvncOWDM6g2MmCPvC4a16uEPy6aTVqtp2Pkx2MIHaqwTlYJIPrON2Fk7Nwoz9WvFuLxSovTeWLzNKhg2XiaYVSxvFbZ91q+GHZbWmRLrAzjgUdZseFSl8zdJEnlCf8zvofVNTT7oTvaTQ+aitzwm2cIKfDE9HhJbKexVFXiwH2idJ5F/IseFdcsPrctFA6lDuSpByXYlO4w4ebPusUfpulp5YMf5WkiYRQ+V8yfO0QkSZ3XYl6dMXvb0i5iMPOW52Tx1I4EnoZZDeEC9wOUlCfep10op2lb9fMAoe58bOSeE3TjTYt5T7txpzxAHsTTxbcn4kN6Gfru/Q41cHYZ6kzQfW4tFFsS1KKgQkR+D/Lk7yRjPk16jXGhi6fi2HI1J5ZNjF0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(366016)(38070700021)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003)(261022075727099003)(261026140227099003)(56012099006)(11063799006)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TFUxenU3QzV0SFRpVGM4VWFDWUJmZ1ZxZjU4dkNXU0tFaWl4aHpGV2IrTkI1?=
 =?utf-8?B?cTQ2bXJTYjZBMHNNZms2a0RHSnpWamJMc0RJd0ZGWDdiZjI3eE94b2czbGs3?=
 =?utf-8?B?ZFcwVzhIWmxsSkhCdkR0WklsZ05zVDlaTTdJeEpxQWFyQldaU2Nnc3pEeEMz?=
 =?utf-8?B?VngzQzB3VDhMNXBGbUFkbXQxU2RRb0dneTFkRXBNREtsV0VLd2l5WFNGZ25n?=
 =?utf-8?B?a0duUlgzb1lFWjMyWUhoK2lBcG9nL2t1cU93b0R1V1RPZTZQNVZERFV0OWlQ?=
 =?utf-8?B?KzRjZEhKQktkQVhpbG1WeDlOL21KbmlCQmNGL3lYQVJ5ZGV5TUQ2SU1tTk1N?=
 =?utf-8?B?VVJOQmgrWGlhd1Y0K2VBaFk1dUlyT2RrQzdVRm41TTFGUkdxSVFJd1ZDL2Ru?=
 =?utf-8?B?aFNWU3hlSnJZdEZNeThHamFjVXFlTHpnWkZQeVhyZlNFcVVBWTA5UGdiNW9r?=
 =?utf-8?B?OStrWE93VWozR0NENlRNaXdjSmowMFMxazJsVStQWUIwcytGOVNRTjNPMFc0?=
 =?utf-8?B?Y0Y3Y014RlNDY3VRbEVBNG81Y3hEcFAyLzlGdGo5dDNYZDBFaUM5dURodXVC?=
 =?utf-8?B?V1J6UlVUblE5Y1BCRmlaTUpEOWxhbG81NHBqS2dYVitVRDFjWDNmZ2ovMTVN?=
 =?utf-8?B?eWhsRkRIb2I0eGtzVUhyNzRqQVh1bkhFUERFRE5jTjJxZ21VY21peWdNM0Jr?=
 =?utf-8?B?ZlF2MVc5Vk9yRVB5TmFCbVZRMHNRQU9ibHphMGgzNHliZlUxU1VJbGdOWnVh?=
 =?utf-8?B?eWJFcFdNdm5ETTRKd0tUYVZQUEduNUVqRCtWNjUzQ2g0RG1DbWlKVWdLMXpx?=
 =?utf-8?B?UjlabjdKQmhtaTRHYWdVMERpeWpJL2pxTTJYQjRuakVpU0NzYkt6TzNIQXpz?=
 =?utf-8?B?TmZVNDZPaHdpc3VLNWtFdUF5by9RalB1SFg0N0N0Tk5Id2hRSUNPVXQyODRk?=
 =?utf-8?B?K1JPRHVMeno1UmhUbnpsWWJBS2ZVN09WU3hEeXdDKytYdGZuSVJYMFNuNXdF?=
 =?utf-8?B?Smx3RDJCbTFkVGhYc3AzOFBNMjJPeUFRdnY3dnQ1TGVZbzl1QlFEaGRKR1pV?=
 =?utf-8?B?TjQwMkk2d3hHUmtXT3dXL1pjYlcrMHMyVWFncEFuSzZUUGZBUUNCNTVRUHgx?=
 =?utf-8?B?S0tiOG5yYVBrYVRSaXc5aStpTHJWMkozT2dFMXlIMWpNRk5jRDZiaXduUjBQ?=
 =?utf-8?B?Qk9GM21tWEdsWDBseGNjdklMR3lMTU5pVEMvc0U4NHpid0l3NFB6LzdDMkU3?=
 =?utf-8?B?Qm5aTnovSGRhWDVHWEMrR28wdXpzQVMrcFhyOVVFVTgwOEIvOVJ3QngrVGs0?=
 =?utf-8?B?MDRvSWFVRnZFWHkwNFJnTkNVUjYvaEVjTGFLcnBUVDRpSy9OeDU2V2NITm1y?=
 =?utf-8?B?TXRlRzR5K0hZZVU0NkZlWWJ3U2tGSlRWZHVCSUprcnc2akU4bUlqM05ndlAr?=
 =?utf-8?B?S0c3TWJGYVJEcjVKSkppOVVMMWdFM3hwZVlRR2RvWE9zVk5BWkVTRXBnQVlK?=
 =?utf-8?B?N0VGMThuOUVNdUJrc0drVGxxYUVpY0JJRDlMcU9DbXlobWxUKzlWUDgwbFF4?=
 =?utf-8?B?Z25FWUV0bkY5QzYyMDVDRENXL0I0M3puNWNodWY2WHZtY3VHWDlXTmRXTzUw?=
 =?utf-8?B?WDhDQ291cFdDUzZ3WEJEcTdsNHNLWm5hVTJRc1RrZXNLMTNIV1JEenpCVXpi?=
 =?utf-8?B?YTdxRU1kbk03bmVKTm9JL3M4Q2VRZ0NlbXVJMCs4alZScjYxYUp6MldHVkd1?=
 =?utf-8?B?aGowV0s5OStlb3FZL2tlNFJnRTgxalllc1FBMkhMQ1BOcE5mSWVpeVNBSW5K?=
 =?utf-8?B?Yi9WaHpmRUpRbkprYnZEeThWSzVmK0UrSlJuS2tVaDlPOFExSUYvcXFYOWZQ?=
 =?utf-8?B?OGtkcnlUOGpTUjdRL0xIWHg1Q0VVVnRwNndnUDFRblB0MUpJaStHVnRvSGVR?=
 =?utf-8?B?QUdSUzFZZlB6cExmVHhaS0ptZzRPTUdwczhrTWJlYUxjaCtCVithZ3R6ZmY5?=
 =?utf-8?B?YkcxRjRmK1d5N1ZzTUdjYXQ1TjA3Sm1IeUt0UWxvOFNqbEFhK3orcHBrZEpp?=
 =?utf-8?B?RVpXclJPalBEaXEyTkxHalhZeHVsZkROUVhoT1FqRjN4N2VzMlp1VzQ0TG04?=
 =?utf-8?B?cGtqbHd5WEpsODBBdlk5eWNkZlFnciswWTZaRTl1NDlQcWdraloxRnpGbmdX?=
 =?utf-8?B?dmIvc2pYSTQ1eFAzcVBXWTgwb3kwK3BsdnJQS01ud2oxL3h0enNwNVg5elcx?=
 =?utf-8?B?aElodncwbHpkM3dGRm93djFjaDJKeWgvZk9kMHY1Wjh2TkdsRkVXSk03WXhr?=
 =?utf-8?B?YXE2a1I3d09CR1Q0TDBHQTB4L1U5NkRRMHlMRWNDTmIzQ2ZlaVJLNGFBbS9V?=
 =?utf-8?Q?lBC+WYKSGRu7KFFY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EE32EB5E2740734994ED02E19B97E275@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: oVepNS6fXERxqkh8qCvrLsMJ8pg+KMgHa4IGL2ghIc2BfnTZEb7wo5Tu6QsaQGMxwnWvjK7FQZgYW/XtMqMw++2/0Pqlj2D3i+96Q+RZ8iYlmq/ThP+x6vrTWZkk7ByELxO4zzGQ33RABC16/UGbEKGBgG3jgNlkyuxjy7jB28uFm9RiXvFymE6x20rbk6gNLObgbcdn15sBVbAMZcnn00rr9Xre/SGQdRp/CPhXzPcM20mk5OA6D7bseEr3C7kG/mSFEoBbgA2ua3GY0V/FIR4h3qggTXCBwNp8eJ3wpwMGFFhCW3tUCQ9pnueoaGUXQpIGsbnrI6KrqpXOzSqZ+g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf323ad4-f26e-4ea5-4ebf-08df5609eaef
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 15:34:30.6023
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cHifeb2WQx71bcJ3hCBHiU46rMjqqL/SAIyL0ZIofACP/8n02SUIiy/bLrBqZns49xgx7w5U1WwE2+Ko+RnZgAYFtPieoRjA04zCze1hdWg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH4PPF722C57DB3
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDEwOjE4IC0wODAwLCBQZXRlciBGYW5nIHdyb3RlOg0KPiAr
LyoNCj4gKyAqIFJlYWQgdGhlIFREWCBtb2R1bGUncyBxdW90aW5nIGNhcGFiaWxpdGllcy4NCj4g
KyAqLw0KPiArYm9vbCB0ZHhfcXVvdGluZ19lbmFibGVkKHUzMiAqbWF4X3F1b3RlX3NpemUsIHUx
NiAqbnVtX3Nlc3Npb25zLA0KPiArCQkJIHUxNiAqbnVtX3RocmVhZHMpDQo+ICt7DQo+ICsJc3Ry
dWN0IHRkeF9zeXNfaW5mb19xdW90ZSBzeXNpbmZvX3F1b3RlOw0KPiArCWludCByZXQ7DQo+ICsN
Cj4gKwkvKiBBbGwgdXNhYmxlIGFkZC1vbiBmZWF0dXJlcyBhcmUgZW5hYmxlZCBhdCBURFggaW5p
dC4gKi8NCj4gKwlpZiAoIShnZXRfdGR4X3VzYWJsZV9hZGRvbl9mZWF0dXJlczAoKSAmIFREWF9G
RUFUVVJFUzBfUVVPVEUpKQ0KPiArCQlyZXR1cm4gZmFsc2U7DQo+ICsNCj4gKwlyZXQgPSBnZXRf
dGR4X3N5c19pbmZvX3F1b3RlKCZzeXNpbmZvX3F1b3RlKTsNCj4gKwlpZiAocmV0KQ0KPiArCQly
ZXR1cm4gZmFsc2U7DQo+ICsNCj4gKwkqbWF4X3F1b3RlX3NpemUgPSBzeXNpbmZvX3F1b3RlLm1h
eF9xdW90ZV9zaXplOw0KPiArCSpudW1fc2Vzc2lvbnMgPSBzeXNpbmZvX3F1b3RlLm51bV9zZXNz
aW9uczsNCj4gKwkqbnVtX3RocmVhZHMgPSBzeXNpbmZvX3F1b3RlLm51bV90aHJlYWRzOw0KPiAr
DQo+ICsJcmV0dXJuIHRydWU7DQo+ICt9DQo+ICtFWFBPUlRfU1lNQk9MX0ZPUl9LVk0odGR4X3F1
b3RpbmdfZW5hYmxlZCk7DQo+ICsNCg0KTGV0J3MgY29udGludWUgdGhlIGRpc2N1c3Npb24gb24g
d2h5IHdlIGhhdmUgdGhpcyBmdW5jdGlvbiBpbnN0ZWFkIG9mIGV4cG9zaW5nDQp0aGlzIGluZm8g
dGhyb3VnaCB0ZHhfZ2V0X3N5c2luZm8oKSBsaWtlIGFsbCB0aGUgc2ltaWxhciBkYXRhLiBZaWx1
biBwb2ludGVkDQp0aGF0IHRoZSB2YWx1ZSBpcyBub3QgdmFsaWQgdW50aWwgYWZ0ZXIgZXh0ZW5z
aW9uIGluaXRpYWxpemF0aW9uLiBTbyB0aGUgbWFpbg0Kc3RydWN0IHdvdWxkIG5lZWQgdG8gYmUg
dXBkYXRlZCBhZnRlciBpdCBpcyBub3JtYWxseSBpbml0ZWQuIEhvdyBkb2VzIHRoaXMgbG9vaz8N
Cg==
