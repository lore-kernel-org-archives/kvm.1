Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151941;
	b=ZV6zwD/OwM75pg3hzZZyHyina0TMkjtc4EZKYYpOPsy4oGXAONvzGonU+lHN950QP9d3
	 /Qd9w7izkk+zJlerCuSCV8uAOl7XYSgez1Ds/fCpUVyixYPZwqG0dGFNowLF00VS+xq80
	 lSxOe6Af1ZXKcbQvTQ2mFm8wVco0BMXyC/hUoxm9c8sfJMl1RR95xpy34NuV1XHWpR5Fw
	 gtfMQBg7Cm4ZGl1F/A0uTE36FECpZTB64eeYKy/NXTmJG6wz+wnBaOZ4Ioz2ehBgwGRw+
	 BQ3qbd+xj7R78wiq6Q6A11eNb3ArkmY8CYFHFehedD5Iv+6EAYCTIs0G22p+d8Xp9kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151941;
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
	bh=AZYu1LETV4hp+vKTYwMgZLJAr5CZPfQsfQPJP3ObHCY=;
	b=RxBGRQCTXtS49IwhU1o2CTJDZt4M7J7TIfLxtPOD5578GjGMrcGEYL4RS6H9YSe81sLf
	 Twl2FWb4CJ5eIinSTrFklTt0tbKSbjA2gkXHZqHnls6hfLaFEsDVpduGWq7fN/mE5lIcD
	 FwGi3ZHMCGlNJAvoo7WEsHDyRHJsmJQ2c0u1YOE+9uMcnjyBZ+JP7BIi7B4XXACyR6/LS
	 UtONF0gEbhBmH4NlgFUGSiXbL8AxsUdd276vsdRb/dUvkDoa/doFZKSBi4m+Y1D86hrhy
	 lUNJbsYM8j+MX8rpJcDA5FlMXA710n6YkoH9P69TVYk+zdru7o/4YcsOwGNLRV+0JHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8ZIjbEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEC9606A31A;
	Tue,  1 Dec 2026 19:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8ZIjbEN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796151941; x=1827687941;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=AZYu1LETV4hp+vKTYwMgZLJAr5CZPfQsfQPJP3ObHCY=;
  b=k8ZIjbENyQT28Qkzgd4IfRR52b1p4ut05hGDRQ8hcs/3UWBqxaGTUpBA
   p3tRK39b5esSt2aoDx45rJmATE8rfaPtm8Op/BEFvFmXN3knxaUz7TtkH
   Yu0u40RLORYZXY/+dwocN3PgFiqHQjYtyDi647grsUMdm5WIT3W3+Vjr2
   J9c9nkJEBoj0Su4Yp3yvL77Aihze5F7vfRXyy2Lij50Il5lcSkvxOVR2m
   a8gSCn5El3iJ46Vpczur+e4mu4q1UZ06Ihzi4rOKFOSSqr8LNOSSdQqtl
   xMbK+m4p2UZCAa3iTWPvsB7lxJ1Ai0LNO2jCy3J3jg6OwDzDypZEBYh5J
   A==;
X-CSE-ConnectionGUID: b8jSEAi/Tn+7vb7SQzhk+Q==
X-CSE-MsgGUID: v3KLpIFlQDyOgFPVMi1hNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4989198"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4989198"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 11:05:40 -0800
X-CSE-ConnectionGUID: hUQSM7H3QVq4rsFCM0Pg4w==
X-CSE-MsgGUID: mfT/kIuPRD64bGEVK7RSTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13142522"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 11:05:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 11:05:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 11:05:39 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.68) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 11:05:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SR6WPThMCap5tUP0cJuBFW4mi5ZDc6ls58PGSAlGhPiHL70zfZzaQKM8QrjFNlxFJloctD7oJ+BuuyzMu1tSnvnUDqLReMGkhVztf95SVTQJGe3YQ9gmE2juu0BgT1II/NeWqzC+n+7BPAoyofLBnsApzkaVeFTZ75n+VCd9+lYupvHk3c6gkmD3BgIpxdOGu+Q81IsThFkXP9p2vcNDLD8zPND1aeDt1GlmVxbEdOncvlqc33GzXu55t1NOP5fT0zVZFMwtjX8JhtgCLzEQWwNaQ617DIB8GfCeyv5fD5vjEsg2kemro8+ZY49e9TNCR4VWIXNwHNxc56qKvxuUkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AZYu1LETV4hp+vKTYwMgZLJAr5CZPfQsfQPJP3ObHCY=;
 b=RVc3o8qHrAZbLchYJ73Kbr3Gp1VvqAckKM6L0FOnVV+f8pZBalzIPcpx1cB8fjsbA4vnTBnZXU/qDjSyGQnE0ZCCP+/Q+MD6+jCbJ+DcLEwpmvem3UY171WOJVJrmYOkw66OngZAhV7IQGTWrUrbuM6iaoDjpNf7MSWL4anykyDa4QBBmhxmBL8b+ODOhOxM28lDbA7SabtMDJjB7yD/z8w8p0UA/h00hyUZO7By0eprIG9UBAUUqLOyx2gv1ugtZ+8HuaDkyWO3OdVBCv2EE/Xj5JLTzstIHm0T/GxWwlxPcRDH8CCr8caTb7n0YquCpnXIxzaaOdiZXLtsyw5X6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by LV1PR11MB065679.namprd11.prod.outlook.com
 (2603:10b6:408:50d::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:05:32 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 19:05:32 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Gao, Chao" <chao.gao@intel.com>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>
CC: "kas@kernel.org" <kas@kernel.org>, "Xu, Yilun" <yilun.xu@intel.com>,
	"bp@alien8.de" <bp@alien8.de>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "Peng, Chao P" <chao.p.peng@intel.com>,
	"hpa@zytor.com" <hpa@zytor.com>, "mingo@redhat.com" <mingo@redhat.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"x86@kernel.org" <x86@kernel.org>, "baolu.lu@linux.intel.com"
	<baolu.lu@linux.intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, "tglx@kernel.org"
	<tglx@kernel.org>, "Tian, Kevin" <kevin.tian@intel.com>
Subject: Re: [RFC PATCH 2/7] coco/tdx-host: Establish an SPDM session with the
 device
Thread-Topic: [RFC PATCH 2/7] coco/tdx-host: Establish an SPDM session with
 the device
Thread-Index: AQHddbsMp5EiD4IiPE+yzoiB4hQRbrc8V7wAgADkLACAAIlIgIAFhBkAgANKjACAASGegIAA7PQA
Date: Tue, 1 Dec 2026 19:05:31 +0000
Message-ID: <f4ec9b0d31f046cccbaecd65fa0ecd8406cdf437.camel@intel.com>
References: <20261116111037.3478844-1-chao.gao@intel.com>
	 <20261116111037.3478844-3-chao.gao@intel.com>
	 <ac7befe5081a489172d87402e55355852a9e62ac.camel@intel.com>
	 <awWKRJQ3_rIgxJVC@intel.com>
	 <30852ad50fb3085de04145342aaf1caf145488fe.camel@intel.com>
	 <awqd+kqYabFX3xO7@yilunxu-OptiPlex-7050> <aw1gwuu8pTf8qpjX@intel.com>
	 <aw5TtSr546nZnBAI@intel.com>
In-Reply-To: <aw5TtSr546nZnBAI@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|LV1PR11MB065679:EE_
x-ms-office365-filtering-correlation-id: 1312e6ce-df22-4810-3b50-08df4fde1272
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|4143699003|11063799006|22082099003|261009223027099003|18002099003|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: FS5Hho87nADpQTxviR2b+1WU0LG4aFCGzISuwqm541GBuAOQui9hSL7LolPaTMX1+pKkcWrBIki/0DSbwF6OKr/eIB/8mwtHUCZ/wilE+8by2cSdmOD7NEzkF42yav/piqXwP11598wwP+Xqr2BnKDd+90UoMiUteCfcyn9zo4nKOb6NFwv29Ann3aPj7qmDgQ0iePyzhr2QXCSLVbumHF1asXE7MElKI4ZFaSSfeGosVmCNAdfdGTDyOdZuGTxjV0MVmCt0tonGTCNJX1DFwqwkd8jr/+OT4/kXI/9+58yD6Ruv/jLA/ndFa/DDfOJyDA+Ov3LlnnJS/D0UaC5wntyiUDKKOThxDfmvwzf2ke2SgEb0v/F6L6cyPymZ623xUTDuw6o0Yu/U2AQ1oyxdw5amEVDjXyS9PEh5YOiSoieNxN0GXA6PtCcEpa6jybinaqVRVR436qwLyxXOf1OUrKqrmFYGLHfIBBdsFmVN+FP9p18uQ03/OPTc9fa4gjAJwCOigE42blw2d+zUoZzHWcsuPq3klnnlrPXZuc1kBjH70XSqZok01fj8DuE31NBKEZcwFn5vIUGAdlau9eBwmEFY8iSgIpJGEvCsiavFkOae30Cnb/FgwnHVExT+3zKBoxrIb7rF+L+hgmZsWiZDnQin6wZL2zWvEgt40/ATkFnZt8v7oP8Yhw9+3G2yokmL
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(22082099003)(261009223027099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?b08rczhNdnFSa3dnOFVIbFc1VmZrU3dwRTFGY1dCeVNKdFd4Y2RFWVdSS3I0?=
 =?utf-8?B?S012c3RFNTZ4Q3RlVUd4bllWQ2JXT0NHeFJ1R0FSaVRWdUJWL3JXTkVsRWI0?=
 =?utf-8?B?cDlueXpxbkRyOHcxM1hmbWhkOWNuSjAxaGJrVW9Pc3ExZ0ZTKzdNeERkRHZX?=
 =?utf-8?B?ekpvTTZxN21PcWRTSlZKWUdWNXREU0ZFU09mdlZjdjlGWk9ZQ2VIY1FsUU9L?=
 =?utf-8?B?d2hia1I4YWNYQVV4RmdJWFJlam1LVk42MjVJL2IzQWF2RURCVXZzOGpZQUpE?=
 =?utf-8?B?b29uNmZMaU9pY1U5MU40SHBlMGVYOUYzdzVTZnRzMDVRTlZsWVJvTllaWmJp?=
 =?utf-8?B?NEt1Z09qM01tcE9PTXY3d1FYSndzS3grYjBOaEFPUmpvMmxOUy83aElZcnk2?=
 =?utf-8?B?RTA0Wlo3dSt3RERUdzdMQUF2aFlrdjcrdWR2VEZJR3NxZDRJaisxYnVXUk5X?=
 =?utf-8?B?QUQyaVZoTkVydFJKQlJ4WmM2MTN5L3l2bnkxSnN3T2NiNW44RUtZY1p6U0tr?=
 =?utf-8?B?QjUyQUgvN0Y5N1Z2SGdEaHBCU1cvNjNSVVJiMEhwN2U1c0pLcytRMUtnZVBo?=
 =?utf-8?B?K0M3K1p3MUl3ak1lTW9NcFQ1d0o0SnVINGprU2F0Q0tPRmY2aklGeHNWMkt4?=
 =?utf-8?B?MnpNQ3RITGMxbjQ2cjl2enV3K3hRWTR1bDRJMEoxdGpFN09Ea2txelNpNzVl?=
 =?utf-8?B?Z2pjbWZTUExVbW9zVFVPZE9Ld2JwVCtwZTRPV1ErUS82a05qck9WMzd3OUNL?=
 =?utf-8?B?YmdwaDB5R29PR0pTTVJsbkVLeGQ4MjVVbGY1V2JaTTlKWVpmeEk3OFZIM3Ja?=
 =?utf-8?B?dVdVekhmRmwyNjBUNDF1bzc0UHZ6UTlKRmhLWTl6ekl2VGt1V1RNUGI4K1RE?=
 =?utf-8?B?ZTAwd3VwYmZQQmlnZnVMVU1yeTZ1RHBTT3IrUGkrbE1wZFpJRzVwQ21pZDdK?=
 =?utf-8?B?UWRuT3c1QlgvSDRrbW04d3FCRDNiMWFaeU8yU3NLRkwzRXMxM2tsbHZRQkFo?=
 =?utf-8?B?aVlxaUxFUmJQcGlSYTNvQWt1bWQ0ZzhTZ0xCYmFkWmdUUkZNMk1NamRKblRx?=
 =?utf-8?B?RmNjZG9hNlJYZ3V0Y2VFb3pwK2lqMFdhVnFaOHRST3ZEOFEvNlpQa3NCSVpw?=
 =?utf-8?B?WjRFck8yUFBidlRXZytJOTlkSTNlV0o5a25mVTZwMjdUSDhBOXB0Tk44bGJS?=
 =?utf-8?B?VGRxMndaOGMvbXB1T0ZORFRHUzZLQllNUzdvRjBhU0c0U2FGWDNFTlRRTkdO?=
 =?utf-8?B?eDBIQ2hMOWhEMG5NSmlWWXFHNE8xblZVcm5FeGlIc2x3OUJhLzdqWWNJak1q?=
 =?utf-8?B?ci80ME8vSFNpeGxvR3E4OTBvV28xS1pkMzdId0ZmUnlabjB2ZTVHcFBsYVFF?=
 =?utf-8?B?elZ4cDY5TXFnV0NkaG9tZlBTZEkzNVhod3h1NUQyR3AzVFdLbmgvdGhHc20r?=
 =?utf-8?B?ZzgraHRmeTBTcEI0T0o4TVZwQWJxc0VqMERpRzdibEVaSGZrcFRGU210UTVL?=
 =?utf-8?B?V0N1RDNJbVo1Vk1LNWoya2VEbno1QUhraG84bE1WVkl6R2Y2NWVDYk1nempv?=
 =?utf-8?B?K3BRRUdrdEJiOUVtM2lLbWFXLzlyaWpmOGhPUmt5T0xPU0t6SXBIM3F5RW9D?=
 =?utf-8?B?SVd5Vkorc0J2cEFDMG40SWhBdDV3TUNsaXdGdGJxZnVkRnhLK1N2WmpBMTFt?=
 =?utf-8?B?N2NXVkpUOFliSm5FSVJielZnTFhlMTNGVnJaVzdxSjNDbHlNM3BXN29uZDY3?=
 =?utf-8?B?SFdDN1NoenAvSDgzVVZ3eFJycVNVOThlZWhlZi92L1BOeUJ0dVVOMVFYNG4w?=
 =?utf-8?B?SFlRMVhqYjJQQUl6SldUcFQzNmVCL2phd3h6WHdJUmRVaGc3aU1MYmZpNEQ5?=
 =?utf-8?B?cUFhV0xuUUlvcEIwMlNTeHdUa1htd24vZjh4RDBqMkk5VzdhSEpUVk9vYnJz?=
 =?utf-8?B?NnFUR2paNzRSblNJVkhiakpkNS94QUFEZXJia0QzejlVTmJCRW5zamtxSXM3?=
 =?utf-8?B?QktKcW9IYllCWVVsK0VPQTVHVjRvMFF0aFQvTGdJS29NR3ljQzUrWVBad1pp?=
 =?utf-8?B?clRDQkVBMUc2YTkxVGxIbUdMakhjbGN1R1QxUktGbjNNbkk0UHBxVHZ4RVAr?=
 =?utf-8?B?Vk95Uis3S1BIYmRwUEZldVNPaVdQUko5cGI3c3lZRFU5YmJzWHhldGc2eWda?=
 =?utf-8?B?eUxCM25aUXYrK0hoZWJxQzdqVzM4MFRuZlU4U2xUUDduZUJ2aFVjMVFZUkd3?=
 =?utf-8?B?bDc0T3R2d1l5RTQ4Nmd3QnBEL2dlZ1MzMDl4bnNiVFhVUW5rSk5oQlZMVGNJ?=
 =?utf-8?B?cVlmTVlXMFpweHFPVTlwK0xtRnMzRkVSOXVXak5LS1V2dWFwdlRTeXNBTWEv?=
 =?utf-8?Q?0yHRMFNFfZ+V84MU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FACC3E2A2257F94789855AF15E43027E@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: pXpZInT6JpmeiC34RhjG3HFTsFGxWlNsJ2z5LJku2/LNLd00h4QF3Ppg+cJoYLJZTyLygKuq4GUJKGBtbRiF8UxNqIJHWCzSmQFmO29HjCMRdJw2IscMwbMTVvlgfFOIldKAJUPIZkvJuO3kyaS26Knuf18YhCgjSOP42Va4x1617UPc/QzKoQtcml2xsHHVOaXLLXRj+dE/Yuwzq/VAg8KxaH3goR6DHGid8qUha8yVSJ/m+kdHVoi0rUku5oWGfrwUzH3q7aFHzWNvyIa09jeYUIPDOGOr43W+SpQJv4oFo8TQ6jB9zuH+98KtTSLLu2sGVk+xWWD6PhxfpXLkuQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1312e6ce-df22-4810-3b50-08df4fde1272
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 19:05:31.9868
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lIWHPUOlGAon95nWBjYlhNyXuqj7xk6RwTWG2LA0kJyVI3OtYx9lLr0jE8S78xvElU+beSLBAMShdTW1Dbic3y618vqOZmqTgcETwdRigXw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB065679
X-OriginatorOrg: intel.com

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDEyOjU3ICswODAwLCBDaGFvIEdhbyB3cm90ZToNCj4gSSBs
b29rZWQgaW50byB0aGUgaGlzdG9yeSBvZiBwY2lfZG9lKCkgYW5kIHRoZSBBTUQgaW1wbGVtZW50
YXRpb24NCj4gYWdhaW4sIHNvIGhlcmUgaXMgYSBtb3JlIGNvbXBsZXRlIGFuc3dlci4NCj4gDQo+
IE5vYm9keSBoYXMgZGlzY3Vzc2VkIHdoeSBwY2lfZG9lKCkgYWNjZXB0cyB0d28gYnVmZmVycyBv
biB0aGUgbGlzdC4gVGhlDQo+IEFQSSBoYXMgdGFrZW4gc2VwYXJhdGUgcmVxdWVzdCBhbmQgcmVz
cG9uc2UgYnVmZmVycyBzaW5jZSBpdHMgZmlyc3QNCj4gcG9zdGluZyBbMV0uDQo+IA0KPiBBTUQg
U0VWLVRJTyBbMl0gY2Fubm90IHNoYXJlIHRoZW0uIFRoZSBmaXJtd2FyZSB3cml0ZXMgdGhlIHJl
cXVlc3QsIHNvIHRoYXQNCj4gYnVmZmVyIG11c3QgYmUgYSBmaXJtd2FyZS1vd25lZCBwYWdlLCB3
aGljaCB0aGUgaG9zdCBjYW5ub3Qgd3JpdGUuIFRoZQ0KPiBob3N0IHdyaXRlcyB0aGUgcmVzcG9u
c2UsIHNvIHRoYXQgYnVmZmVyIG11c3QgYmUgaG9zdC13cml0YWJsZS4gVGhlDQo+IHBjaV9kb2Uo
KSB3YXMgbm90IGRlc2lnbmVkIGZvciB0aGlzLCBidXQgaXQgZml0cy4NCg0KU28gdGhlcmUgd2Fz
IG5vIGRpc2N1c3Npb24sIGJ1dCB0aGVyZSBpcyBhIGdvb2QgcmVhc29uIHRvIGhhdmUgdHdvIGRp
ZmZlcmVudA0Kb25lcyBvbiB0aGUgRE9FIHNpZGUuIFdoYXQgaGFwcGVucyBpZiB3ZSBqdXN0IHBh
c3MgdGhlIHNhbWUgYnVmZmVyIGludG8gdGhlDQpyZXF1ZXN0IGFuZCByZXNwb25zZT8NCg0KPiAN
Cj4gVERYIGhhcyBubyBzdWNoIGNvbnN0cmFpbnQsIGFuZCBib3RoIGJ1ZmZlcnMgYXJlIG5vcm1h
bCBob3N0IHBhZ2VzLiBPbmUNCj4gYnVmZmVyIHdvdWxkIGxpa2VseSB3b3JrLiBCdXQgaXQgd291
bGQgcmVseSBvbiBwY2lfZG9lKCkgc2VuZGluZyB0aGUNCj4gd2hvbGUgcmVxdWVzdCBiZWZvcmUg
c3RvcmluZyBhbnkgb2YgdGhlIHJlc3BvbnNlLCBhbmQgb24gdGhlIFREWCBtb2R1bGUNCj4gYWNj
ZXB0aW5nIHRoZSBzYW1lIHBhZ2UgZm9yIGJvdGggZGlyZWN0aW9ucy4gTmVpdGhlciBpcyBkb2N1
bWVudGVkLiBBbmQNCj4gdGhlIGNvZGUgd291bGQgZ2V0IGhhcmRlciB0byBmb2xsb3cuIFRoZSBz
YW1lIHBhZ2Ugd291bGQgYmUgcGFzc2VkIGFzDQo+IGJvdGggdGhlIGNvbnN0IHJlcXVlc3QgYW5k
IHRoZSByZXNwb25zZQ0KPiANCg0KQWgsIG9rLiBZZWEgdGhhdCBpcyB0b28gd2VpcmQuIFBsZWFz
ZSBpZ25vcmUgdGhlIGFib3ZlLg0KDQo+ICwgd2hpY2ggbmVlZHMgYSBjb21tZW50IHRvDQo+IGV4
cGxhaW4gd2h5IGl0IGlzIHNhZmUuIFRoZSBTRUFNQ0FMTCB3cmFwcGVycyB3b3VsZCBlaXRoZXIg
dGFrZSB0aGUgc2FtZQ0KPiBwYWdlIHR3aWNlIG9yIGRyb3AgYSBwYXJhbWV0ZXIgYW5kIG5vIGxv
bmdlciBtYXRjaCB0aGUgU0VBTUNBTEwgQUJJLiBBbGwNCj4gb2YgdGhhdCB3b3VsZCBzYXZlIG9u
ZSBwYWdlIHBlciBkZXZpY2UsIHNvIEkgd291bGQga2VlcCB0d28gYnVmZmVycy4NCg0KSG93IGFi
b3V0IGp1c3QgYWRkIGEgbG9nIGJsdXJiIGxpa2U6DQpUaGUgRE9FIHN1YnN5c3RlbSByZXF1aXJl
cyBkaWZmZXJlbnQgcmVxdWVzdCBhbmQgcmVzcG9uc2UgYnVmZmVycywgd2hpY2ggaXMNCm5lY2Vz
c2FyeSB0byB3b3JrIHdpdGggU05QLltuXSBBbGxvY2F0ZSB0d28gYnVmZmVycyBvbiB0aGUgVERY
IHNpZGUgdG8gYXZvaWQNCmludHJvZHVjaW5nIGRpdmVyZ2VudCBET0UgZmxvd3MgdW5pZmllZC4N
Cg0KW25dIGh0dHBzOi8vdGhpcy10aHJlYWQNCg0KPiANCj4gUGxlYXNlIGxldCBtZSBrbm93IGlm
IHlvdSBzZWUgaXQgZGlmZmVyZW50bHkuDQo+IA0KPiBbMV06IGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2xpbnV4LXBjaS83Y2VkNDZlYWY2OGJlZDcxYjY0MTRhOTNhYzQxZjI2Y2ZkNTRhOTkxLjE2
Njk2MDg5NTAuZ2l0Lmx1a2FzQHd1bm5lci5kZS8NCj4gWzJdOiBodHRwczovL2RvY3MuYW1kLmNv
bS92L3UvZW4tVVMvNTgyNzFfUFVCX1NFVi1USU/CoENoYXB0ZXIgNS4xDQoNCg==
