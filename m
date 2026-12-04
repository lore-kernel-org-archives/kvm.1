Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410077;
	b=t+p55RCni2StiN3wLPN04MDmrnDKoxTfOS7q5Ds1ybgzJVwn6Hp9PzWjIQRd3l0+v4+q
	 UwAkHYlU8GX2Izl7+LBJNspEYlDshhIcpfelIFLcrnwcV0rkYHXCnXoNo15ipZ0d2k/f9
	 jnbKVQmtDPndGduUfYhnLQSIFEd/Hr0rjdzqYVzyb5huKvbj14upLFcBNJZCUDa3oZT91
	 6wL4gpD5qIqu2X0gNWJlQ4lVZ3PwzK4KWB/IbpW9+fufiDZVW0yU06rlqpuMtmNHvKQa8
	 fQ3uBFiyjIE6hwkq3oqbXprUeO1cNwMXf5PAvVT1AfH7KfyAraNdCnSF/QDlmm4EnKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410077;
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
	bh=YIZDMSWrDbLX6V7FWeI96zNmZfUKXXhHHze1d1U1F7M=;
	b=t3wv+nIWEnGhVh59qBxvwlqZI9phsUpe0InACGxqK4n2f1ds1toaBCE1Z+3E6ai23zsL
	 lMdrx1u3nwArRAeBfuvnPrbNPppKAWcWTy9VdcKxLBT+XRaCoaT/R++mSl+Yq9szKGHHv
	 CAsXL1n6FORa719TvXDAp9ayAG/emttDN9m86gEKJQN/HA/0y6Ydz82cCJAlyY2w6cRVc
	 5eI9NtWYjYmSxS5qdCJuTQ07BcXhdjTIKLj/sIBagHUjUqVDdV0kdKlKyTwa0fevUn8/Z
	 erAtm8sKtpt/Qac7NZ0fKHlba51Rlhmxo2gU+QyzII65o73MgfL/STJHAwXiZlKCMDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jI2+7SUx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9676606A322;
	Fri,  4 Dec 2026 18:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9676606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jI2+7SUx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796410077; x=1827946077;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=YIZDMSWrDbLX6V7FWeI96zNmZfUKXXhHHze1d1U1F7M=;
  b=jI2+7SUxhlakr5vvtiW/VPu3Fdkw7PTGyiD/lxWp1paDTMmSbNhBN7tv
   M6QNewVPu4C/9Yv6NMV6LO99qQRvhevuHLuccDsqhSAnJa4YsrdDkqHj1
   WDoP8wUm+ltXXqa305BpnbzdFwe0FeG+HN2v8UqywYf4xJ7DBNyHCvf/0
   ACQJ4qny2zl+AV3If9ZEV80F0D0TOieZQoiFesAwHVQm+2519c2mnULKS
   AvoGU3hd/gZB3bkERLVZLBEo7KCH7Pz3YhfKpdzsus+VjjZtKvo+HDHA7
   yzAofzssqVQAm0qkuuY9Q7gLlVZymtADRa/Tkl5S5Z62wJVwG5F53uq0C
   A==;
X-CSE-ConnectionGUID: eX8log6bRyydj+X+VmRF2w==
X-CSE-MsgGUID: GhjjyW99RWOnvhLh15AmRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5300928"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5300928"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:47:56 -0800
X-CSE-ConnectionGUID: H0VHm1zPQiSF6l7lYiiHlg==
X-CSE-MsgGUID: pOm7EiJbSjaBork+wwFolw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14469770"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:47:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:47:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:47:55 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.60) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:47:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hxdV+YoVO6D1FFuRvGMo6I8OJWOW1xikPUJimAByxgD8kBZODDYMOfeGSJHYFdB+uMJU3szlqzGYFRP3FTTcNo8Yxofjyv8obOrmZaxgwhGKIj9r399jwPzfKxrND/NRR45lt8v8n4SlINvXwvfLPsEYbHxbRDhVXJ0Gz/oMtoM5V5yjA2k0ksw4q9M4mZ3ydTcXJOHX+LE7jOnLTS0zpSKGQP6Dzl5yPjP3PNuUQ7IG1fWyfnoFymcWFL01iP6R/jTe1aZZGTEujlyCEfoem3fIZAB4xIl2dGhGKRhNfS7YLzNyZUnefq9ISvoXEbSKHOjPAInBf1/DgMXq2D9MqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YIZDMSWrDbLX6V7FWeI96zNmZfUKXXhHHze1d1U1F7M=;
 b=XsifnDBj5gMLKnNy/la0IgDCznMoBNp5DgXxUv4iZiqW2FwhvPPDSIBUkpgOTdiyyeH6fQJofLQEx+ijHCea+LvUPPa3X1ChhBtnHUZIuLmHZyIFMe9UO9BUl/KRZwUjIZr29vTDUYDsZ1DquLIXTQ3nj6e93vD0DXXTC95ixGKO0WgCt9scrUPGjHImYUVjeJdp4eEBpBiq8LMXvvvQRj8bT6FiT9gqJqxKYuRqQulgeVgITyKLPJLcc2VsPgOL0HtbHhmnBuMYH58dwYFo0EpNHYcX/kry2KjoWoyq+Smg5DV9Zll/Qw1hiXqIODS6CFmpxrm+RDWglTVY7gbiFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS6PR11MB952534.namprd11.prod.outlook.com
 (2603:10b6:8:528::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:47:53 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:47:52 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "jgg@nvidia.com" <jgg@nvidia.com>, "Fang, Peter" <peter.fang@intel.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Li, Xiaoyao"
	<xiaoyao.li@intel.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>, "kas@kernel.org"
	<kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>, "mingo@redhat.com"
	<mingo@redhat.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "pbonzini@redhat.com" <pbonzini@redhat.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "tglx@kernel.org" <tglx@kernel.org>, "Mehta, Sohil"
	<sohil.mehta@intel.com>, "Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: Re: [PATCH v3 0/8] Enable DICE-based TDX quoting
Thread-Topic: [PATCH v3 0/8] Enable DICE-based TDX quoting
Thread-Index: AQHdhBxTbe6zjornyEKe5OBDckaQ4bdNNYuAgAACKAA=
Date: Fri, 4 Dec 2026 18:47:52 +0000
Message-ID: <e289c7d89ddd45a267e83bf2212c22aadf98a9d7.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204184007.GF1691862@nvidia.com>
In-Reply-To: <20261204184007.GF1691862@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS6PR11MB952534:EE_
x-ms-office365-filtering-correlation-id: 7e697a07-c626-459c-137c-08df523719ff
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: bfWhEljpolUGJeo00WrBKgnJtfuWh3FHs/u4SqMMl9L6tSIZJ5GGW7s8U9YUehAAy1eJyvjVf6itAbOj8rXkY9uInRyNC93Sl1pSHthZHrz0xwr7GXsctwEkKTx85fbDNvBiaNfkpJ0ZSGyes4hcquvyl190LBzEyG5pSzzrnYqpvRek8uTy0cLrJUsUI9U1yLIPvlM3eS2f+Rh/n1M7pEYmJvQzg/a4cZw6zcDFzfgiXVhYL+AvicTZEyjb4vaO6YedRQFMOMA8mSm81df20TD1Kmn6QtSAeZ4j626Z2yAk7p/x5uIsPMBCi0EeITE6YEXggHccYO3CPmHbjFBpKGnOci7jayuM195DNAXNlVDkOw/5k/c361kEQZV2VQK0C/+84A3T/UuN39zlGundFHKYZMQzLAEE7X8cINvtezemwTOma9mHR3Kay1thGkPuF0Qp0JATIsUaW4+HOPMMU94ZvMmwyhB89ytEEzyMM4sO2pTy4CGhgtV9BDUsk4rMwuA0XzVC8J46bNd+weDQK82kz2AXgdBhtUGaNDJKNZRCXLzo/Oqd+4TFBAUvmV9UgXmZNgP2eTiMrb7RwEdLnLkgbL3uw8Si4qlDR6EbecJVqqz2T6qHkgJC6gY4hpQRflwiqG2MZKLQcGsN08rbmF2VVyY3Rtf2e+A+PkUzKhTsbe6zXwgY050K1CKsiz8V5UiZQTvnapqpW3Gu1lC2ECf9x+PXHsCwhRrLKgtUs8k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OUxCWHRPVkcybVllem5PNENFMmM5aTNjMHpJSlVjL1dxTEFnTHpKSU1DU0Yy?=
 =?utf-8?B?UG55citXNmZudXozQkRlL1NKMlBJTDNQM2tHL0NhbDgwZGJ4eXpSK2x0bGxW?=
 =?utf-8?B?NExTWHcxZ0hUNXFRMjlpdHJVS2gwUUlBdnZUWmFFUVdUUGhZYkJ5bG5KSTJ0?=
 =?utf-8?B?S013VXJ2VGhuVVlXK3BpYi9QaEdtQytuZ1JCY3QxdEh5SEFTM083dGFvTjRD?=
 =?utf-8?B?VFMvSzRCU1NLZ08zc3gyTU9ZeVdZOTFnei9iSlBYQU5KY1hqWDJYQ20zR2dO?=
 =?utf-8?B?VjZWWHVRRmZ0Zmh4dC9ZMWJnTm04elE5YzVMeXA1QXNKT2NYR1F1RHh2Vm9F?=
 =?utf-8?B?KzB6NGFwUkpQWnJWOXowSStVYzQ0a1Y0c3Q2MkluZ0VmYkRETGhDUFViVTNJ?=
 =?utf-8?B?YnNiRzZ4eFRFUTFnbFFmdkd3dDM1T295Y1pYNlRKNmhmMnpsajh4YU13Y3Zw?=
 =?utf-8?B?MmJMR25Yek5IT2pBT3gzSVF4VlQzRW5wOVBsQXpzUW9nRU81bGFlcE5MWCtz?=
 =?utf-8?B?NG9uSUV6NTdqQU9KUHJPR3NJZFdKaDJpbCtVNUlieU1mUDNmNTAzYUMxUy96?=
 =?utf-8?B?YTBqenZnSlNqZ2JpWThCSkl6bWFVbWpkMFROd0hiSWk5a2xjcmlobktRUkVG?=
 =?utf-8?B?cm9zdzVkRjBKK2JuTGszTFFOL0lHRktPeDIrQms1NFdXWFRLRkZPblpKdGdq?=
 =?utf-8?B?eUtTbjdPdWFXZmdtUWdGd1VpU0ZYREdHTTZ1QnhvY2hCSmd4T2l1QS9KdlFJ?=
 =?utf-8?B?MHBmR1lPVWxDMkVTdjZMNVFObTBUcHhTZnNyeExUZDBSUVZjdVMrVXNlZlVl?=
 =?utf-8?B?MHpKeG4yMG4rck55UC9vdUNxeENmbjk2NHk2bnNYNHJhOENpdk5PQ01BbXhr?=
 =?utf-8?B?Y3MybzRENlp4OEFlYXRNVUNVZjBYYXB2MDl0UVlqOTI2UWRGSHYzWncxSlVl?=
 =?utf-8?B?L2FkelRlU1JweEEwVGd4RDlQc054RDBRK2t4Z2JVUm5BSmV5TzQ4Y0Q5Vmxn?=
 =?utf-8?B?YUxNcEdlMjZVcnNXMklHZmtmbDJ1aWVZb245WGtta2VXWDZwU0ZBQUNXVFhk?=
 =?utf-8?B?M25LVzVOTnRQVWw5Q0JIbTgvOS9aMkE3azNHY2d6WHBpTnRYZjZCKzBLNDBU?=
 =?utf-8?B?ZDZIaWozeXFabU5BL3RBTGdVelp0eFNkQXJBNW0xN0VReDdwQ2tYRmdYNG13?=
 =?utf-8?B?aWs1RDFYL05KRjBRWDg5dDJKNkdtekl6ZWRKZ3lNOVRXQXZ5RURJNm5SSGR6?=
 =?utf-8?B?cFNxNGJWMFlEaTdLTUlscHcwTitJNThCWjZJeVhzTW5hRkRQVkxSVFRxY05a?=
 =?utf-8?B?Ym9FTHJsMExBNVdnZVVqUVlXbFlGdjJWTUlkSHp3OXF3eVlPRnZLTVFaREwx?=
 =?utf-8?B?b3hLZFg0N1RONDlTaS93VjNlR1o2SFpSeityNUdaSFdDa2Y0V1NYcUJDMENk?=
 =?utf-8?B?YU00NFBmLy94blpWTHJSN2hTMlB4Sk1nS2gwRFhuVU5nWjBaLzFiREYxQ0RO?=
 =?utf-8?B?d053ZmRWTTVlOE5xYWVYb2ZpYi92a1hIZlFYYkoxaUNWcFh6SWdqNDBmSVpt?=
 =?utf-8?B?bGZoUTdpOThITzdzYXpLWlFVb0UvczR0NVZDQWpLb3BWc3pIZm54cTVYaW5r?=
 =?utf-8?B?UVg5d0dnZDJmVkU4MUpJeFdVbHgwWGZ2cEdpcTh2b2RhbFk0SEc2azNCQkRY?=
 =?utf-8?B?TE55NDNIWGRkOVVDTzFXZU02YWphY1BjbmJPbU1VRFM4a25lVXZJdDJpYUlW?=
 =?utf-8?B?cXM1WWQvV3FIbEdZZE9TeXNIeWFOQmZUT3lYTEo4WVh1bDdLS3FwUUlIREdn?=
 =?utf-8?B?TmxrU2QxRlFFcXFMR2lwYVhwQWZIdUc1aHBjQ2VGcyt5Z3ZaQ2tzVnR2QnEv?=
 =?utf-8?B?NE1pc2dEdmZLajhXVGg5eGJCSGRTTENNZ1dpWkhyc0h6eENuaWlRVnBwR1VH?=
 =?utf-8?B?RG5nYkhlVllUdmxFNWtIVDY3T0p3OE9zblVQRzlETFBBVEhGRGk1MERFZTRp?=
 =?utf-8?B?eGdBbGtCZFFOdW9yWjFqZmVRaDRtS2YvUmRkRmNvbkNzNkJWRjFTaCtIQjY0?=
 =?utf-8?B?eForcEdzbm5vQU9oVFFvbUVJZDJHOHRpRnFLaGQ2dC91WEJtcUpMaVdCVXpw?=
 =?utf-8?B?ZjRsQWw4RklEbVN6WmU1eHRHZDZFOHZlQkxIWkgxbEp0bUNnM3IzblhGd1JL?=
 =?utf-8?B?WEZRSnc5SFQ0MzI2Slg1VjB6bVhXTXhVb1NEWkl2bnhkcUxvSDAxcE9RU1hY?=
 =?utf-8?B?SkxjZlJuN2Nra2lsamtGWlBFS2E1d1FOSFZHVDhzdGQ4T2QyNmp3eit0NVdL?=
 =?utf-8?B?WW9Vc1FHVHlsRStDRTVDZVYzQWtzR0IrMlh1OVBNRTV4UGk4MEhHZ3d3UzNI?=
 =?utf-8?Q?PSXVD3TMcw03O7IQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E4BBE3CE2C91534EAC97743ED864D29C@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: Y9VFQyCXO/edozHocfRZBiRYGY9xt+Op4TzFEWo7FH8NO+lPQzIvOWxPwA18eS7fKS3tBCjCOwv50UMEJFXrrN3NeWd9OmAWAG5lLhiZEbsiVGNvsChPfhDgAMH1nYOFEOT+VRdnED69j/Qdup2hN0t6I2DrgfSHK2iX8R9bf8IthEvwQKK7M8LsxTnzIb9JM9L5w70oaVdYHYAp4+GYKQyMu9hOfi1B4MEBheQ4m1vaPrmw9PCgbwElIOEFb1E9qfua3JmlrwCdGO3ztas858Z7rdYtHeN6F24Ctry0POOtY9SsJhEV7uTiGLncp4YpBMff0RSzR4J8Dqd8sbzOcA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e697a07-c626-459c-137c-08df523719ff
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:47:52.2458
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u7QDlRYQ7A+9oe+IxRQh3MWkL+sGnafJN0H+wGa9JhDreYtEF+kh2fz7jtteFptNJJz0PfF6cEcQviVTdvwby9k0RUqZZnWTmcaLB5865xs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB952534
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE0OjQwIC0wNDAwLCBKYXNvbiBHdW50aG9ycGUgd3JvdGU6
DQo+IE9uIEZyaSwgRGVjIDA0LCAyMDI2IGF0IDEwOjE4OjIxQU0gLTA4MDAsIFBldGVyIEZhbmcg
d3JvdGU6DQo+IA0KPiA+IFNlYW4gc3VnZ2VzdGVkIGRvaW5nIGFsbCBvZiB0aGlzIHF1b3Rpbmcg
aW4gdGhlIGd1ZXN0LCB3aXRoIGEgbmV3DQo+ID4gVERDQUxMLiBBZnRlciBzb21lIGRpc2N1c3Np
b24gWzRdIGFuZCBhIGZvbGxvdy11cCBQVUNLIGNhbGwgb24gOS8yMywgdGhlDQo+ID4gY29uc2Vu
c3VzIHdhcyB0byBnbyBiYWNrIHRvIHRoZSBob3N0LWJhc2VkIGRlc2lnbiBhbmQgcmVseSBvbiB0
aGUNCj4gPiBjdXJyZW50IEdldFF1b3RlIGZsb3cuIFF1b3RlcyBzaWduZWQgZGlyZWN0bHkgYnkg
dGhlIFMzTSBhcmUgb3V0IG9mDQo+ID4gc2NvcGUgZm9yIHRoaXMgc2VyaWVzLg0KPiANCj4gVGhp
cyB3b3VsZCBjZXJ0YWlubHkgbWF0Y2ggd2hhdCB0aGUgb3RoZXIgYXJjaGl0ZWN0dXJlcyBhcmUg
ZG9pbmcsDQo+IG1heWJlIGV4cGxhaW4gYSBiaXQgbW9yZSB3aHkgSW50ZWwgaGFzIHRvIGJlIHNv
IG11Y2ggbW9yZSBjb21wbGljYXRlZD8NCg0KSGVoLCB3aGljaCBjb21wbGljYXRpb24gaW4gcGFy
dGljdWxhciBhcmUgeW91IHJlZmVycmluZyB0byBoZXJlPw0KDQo+IA0KPiBPdGhlcndpc2UgSSBk
b24ndCBoYXZlIGFuIGlzc3VlIHdpdGggYSBkZXNpZ24gbGlrZSB0aGlzLCB0aGVyZSBpcyBubw0K
PiB1c2VmdWwgcHVycG9zZSBmb3IgdGhlIGhvc3QgdG8gc2VlIGEgVk0ncyBzaWduZWQgcXVvdGUg
c28gaXQgaXMgZmluZQ0KPiBmb3IgdGhpcyB0byBhbGwgYmUgYnVyaWVkIGluIEtWTSB3aXRob3V0
IGludm9sdmluZyBhdHRlc3RhdGlvbg0KPiBzdWJzeXN0ZW0uLg0KDQpBIFREcyBxdW90ZSBpcyBh
IFZNIHNjb3BlZCB0aGluZy4gRXh0ZW5kaW5nIFZNIGxpZmVjeWNsZSBtYW5hZ2VtZW50IG91dHNp
ZGUgb2YNCktWTSB3b3VsZCBiZSBhIGh1Z2UgY2hhbmdlIHRvIGhvdyB0aGluZ3Mgd29yay4NCg==
