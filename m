Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284870;
	b=pFIoD19YimBkstYMAUGGmbMrpQh/4EnfAwyxL3Pa1Dj64koHTtPkM3P/6SBwRHKLRiEa
	 BPErV5TYUw4lUSVDLsCDuI5LouHCrRwpeVsl7NJi18utHstAqup1630Zq/Bo0j3bF0pRb
	 wZlXyCygaIK1fK6glynvWZ+UzXYP9BXk23ACVLMLqbvZcznVGjRa/H1Rojyj5WkdfebOa
	 pnFLHI7xzcZxAsklw/1Jz7d+tVn5GdICKaY1yLcfsvbFXKhodU3fKQ1bzWOX42yKRyD/q
	 SsiO6SzyOOb5st0RcDGUzR57niseoj8fISXfWl7tssrhGApVCKDtl7S5pVBTkhPDQzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284870;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=Y5Q3O6ccDjfCoO7SXXgRw2uTgam/fDtsoJWuSRIXiIw=;
	b=xorpKL8U5PvyzeT4fQRYMO7Qgul//7P3HjFCQD0POFZaS3O8rDlUlwVEVpZM0ZihklVL
	 cpyVOXo7z3dNUE5ToSZe4zV1rZLTVTbJdDAEJ0NYDadABJuRm5pRh/Nnt08vj3Fyhbxsb
	 xDtpCeTXR6V/fbkYSDwe7bK4xdJDkmgWPYOGwjVJsDjgdOLAOBXhR5bQHp0ldOQrRR9Yg
	 r9GoBu1WDFQ+d9vHyY7BICBzWH+lkI4cRd72kJGapD04nBzgABAp6MQKHec8IBi4I35Mf
	 Ew5VBJoWK5SS6GF0lOPMu5EJtDpc+p8u5i9zCQnK+QdLUxAb7NI7NHdMOg/NuEW1LuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XQuujGeZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631F9606A32C;
	Thu,  3 Dec 2026 08:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XQuujGeZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284871; x=1827820871;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Y5Q3O6ccDjfCoO7SXXgRw2uTgam/fDtsoJWuSRIXiIw=;
  b=XQuujGeZf5LD7gDG0ICvR+yVdxochIKquxxwPKpTLzezjPEzl2KCOrsu
   OZSfeN1g4++eLG31agFVuQ+GzbF8NbKWPxjOxBJktWuDxiCUYjsDbmqFb
   E4kWhu0tLpt4u8xKP/r4WxOOYQjxlAMPI8M4dnOMeDGa2/XQ6hzBuy4uJ
   dVpQD/yoSD/kdrwsGk3X3TA/oJY7EW7MP7g0XzXk23wTiT2DRM6vOX+NH
   JkOz3iWSMp133R5l7cAh21KzidZKvas/IMUIPjKt6PDcgsx1g58RtLpk6
   gY28U3ghrBSpHhmfPN3R1rIYOpThkxPJf5a10LL09+GuB2NhG0NapcXHB
   Q==;
X-CSE-ConnectionGUID: FSy/oWiOTr++FDv/vFb+ZQ==
X-CSE-MsgGUID: tI+ikvrrSHusIJxhaXXNaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5140958"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5140958"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:01:01 -0800
X-CSE-ConnectionGUID: KDR4bmU1SlywN+KAsjdH0A==
X-CSE-MsgGUID: c+KyFfYASRm1s6xh3+Q1gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13551531"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:01:00 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:00:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:00:59 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.36) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:00:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MlVAhJN5hkawBywvJx4K60WCKw9f8y6+VZor3eVZAUKUuOXsCgYl27GU/UPD9iRrP+xx+OYN7EZETG7OXhL7fYzHkXmfJJaap2URXQNxKNB0ZEkfq7aSU8YwzoL7Dy1IRfBOpTCP9dtNbG9RTsBU8r5Z71ZHTpOGaBieZuTbv5NtJAu6e8d4gjuU70UKXjlz0DBQXwc42xmlb1yw9RLTuRNoo2JayNwQ3DyGeNf9/G5+DKJKWK1914bjWO0sWEe7m5M64/zigum90+jLk9fDEYWqo/1FbCFBSzbP7mX3IAdUFqQdTsFDwJq7A3i4/vgNDTMq+AyB1rnN/PTmwfGn4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y5Q3O6ccDjfCoO7SXXgRw2uTgam/fDtsoJWuSRIXiIw=;
 b=yyzdkMHgD0HEEa0/r42btN6djC04KbAzm5NOXFpCLtf6JdHvZCxf6tKxqh0UWxu6OfbhHffB5JxbNp0TlDRkd5nIlQ/nhpd24NIz+VJXkXAj31svT4CbuqJBmU9b/MjOg0ZiqDO418TxvLmt0j5L7SQrCLrKdStSyWYqPYN7fJB5e1mdh7kyaq3uOMujPLTs0QlK4Fb5A73rOgvXSIygKuAl9ZgLiVY1DtLL9uodH1d7KPvw3tZneWOHxm0SDthoF5tSNMyRneeohaacX/Fy6rwMtdKCywf8dyMsMzSW3Jgh4mnqq5jSwm1MkT6QeOe+EIywc3vi1bGr4q/1fhkoDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by PH7PR11MB5819.namprd11.prod.outlook.com (2603:10b6:510:13b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:00:51 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:00:51 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: "Rogers, Ian" <irogers@google.com>, Alex Williamson <alex@shazbot.org>,
	Nipun Gupta <nipun.gupta@amd.com>, Nikhil Agarwal <nikhil.agarwal@amd.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, "Liu, Yi L" <yi.l.liu@intel.com>, Nathan
 Chancellor <nathan@kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"llvm@lists.linux.dev" <llvm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Rogers, Ian" <irogers@google.com>
Subject: RE: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
Thread-Topic: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
Thread-Index: AQHdgbkQjjdfy7h6/EGOH1OFPgAEPLdK9TZA
Date: Thu, 3 Dec 2026 08:00:51 +0000
Message-ID: <CO1PR11MB483500B6BBBC457274FEC05E8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261201172554.1402224-1-irogers@google.com>
In-Reply-To: <20261201172554.1402224-1-irogers@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|PH7PR11MB5819:EE_
x-ms-office365-filtering-correlation-id: 44fdf1a4-a7fa-4d65-e0a0-08df51138c8e
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|261102123227099003|10067099003|56012099006|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
x-microsoft-antispam-message-info: tz+mEseUwmY5mCpnbfMUz2McpDotKUIwaIZL7hGp9SJR7LI9gU0wNuZu1gMF6oPXzppmrPkgcWdFgt72SROZiZy2zPSh3lhclOldBOrVzn7rm5qUNboT8Jd2hUudtKQFIsKGyPlLTA3ebNY0xQrHGvvTjQ2xhBFV8DaNgzCv712qZAEamgU3ni5Uq/fgLwLjd0AkazajNQlMMZzbbFHuroK8CZ5Hbjskip0sY9eaaJnvMn/isg1UU/GDW3NF35VHbk9bZ78YggVXwLs6vDGtcO3+5Io/dQ8vhUjlPIKU8zFI/R18ef4zSuNl0wzHt8mSRWTsBzDSfkbIueGLh8kSd8lQ/qxVWEBLsljV/fL0LDeHD4W2N5Yn2y0V/uRtU1O7xRx/McFKPshXDvD0dfZx7HlDgqtk9SPzktCzqidEu2EjpvzEfwPNYluixNbVSzDH3VievDQmZt7dzN9lhcU1Qfup+ubPWVAZQYMzGSVHN+GhC3scgCdN7ds7LiBhx4FVpVwRQgLhaGWUIpGMQLohqq8Xu7glWpOBC1bwa0EWRrI6NJWAD8M0fE1SQsAC7sq6f+o3hTs2lK+sHTU10+Qj1Apu7eP0Pf1lD1GRxcC6WYPLNMWE1SoniUyPHGGa66k4OLqsQLOrnxogZ2KLlkC8JsvUVik2uYRyCj4RelsE7bhBKx5zIp1goeyNdiHl6NiRVqLckOZL++KfdwlEO86OKs7iZxipH4Xg117chmcsV6Y=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(261102123227099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cHhRVmNkdkNXOHd4ZzZKVmt1SW9sM2R2MmVuYWJtWHlkbm1zcVlQV01BdFBB?=
 =?utf-8?B?dnZQL1NDUHNBaDV4Zll3S2xZemYraHpKWTlkRWplSzBFdXI3YnhmNWlqSjZF?=
 =?utf-8?B?cm5POURjVUdYakw1SzJEaUowOVNoMUFpMTRhWElnSW82UGcyeWgwTFdCakhO?=
 =?utf-8?B?Z3U4U21seUc5ZE50SHlmV3FXNmhycEQzQVFvUkFISlg2ejdLd2VBN3FVa0cy?=
 =?utf-8?B?NitUTFhxSktMYS8vaXVSaTVuTm1ldDZCTjdlaUZ2NEN1QlJVWUFqWVBwRlh4?=
 =?utf-8?B?Vit1d0hmcmYxV04vaGxJV0QyL0U5QWU0ejZyRkVWbzhMa01ROUJCNzhhck5I?=
 =?utf-8?B?bDhDVmxvMkFNVFZrcCt4b1NPRXZIcDVYYTZQb0VMcDdyV2RqaWs3ZkJBb1ZN?=
 =?utf-8?B?MkU4Tm9KZXVSbHF5Z1hhdW9GSHJOTHY4dzlPN0R5RXdJWXZYRDlhQ3hJNUtN?=
 =?utf-8?B?REk2dnVIQm5WUVN0WlE1a1NtaGRkbEoxdnpUNzNFUHB6Qm1CNnUyOFRkbHp3?=
 =?utf-8?B?U0JIdi8wbXpLazZleVRDb21TZkFRb0Y4eTVYekFOWXZEY1VzRkVjWFFuUlVi?=
 =?utf-8?B?aDVHRU9nbElRblBvbU9pNzRqM2hvNnkvbXlRTjFobWU2VlZnYUY4YVBMYng0?=
 =?utf-8?B?NUdlWElvM0h6MS9JWmxuYUxXVzNwN2ZHaXJzRmtjUktZSzQ1blY5TCswTjVT?=
 =?utf-8?B?RW90SVBUNjV0ZkxIQjQ1UDUxM21xZFRocVpBZXczTDd2QmJuMXE4dmgxeVBL?=
 =?utf-8?B?b1NGNHQwL20xMCt5RkZhalVnMTZ3TUttVFlnWnlXMDMvbDhNY0dTMXJJQmcw?=
 =?utf-8?B?N203dDlhQm8weWV5ektqY0QvZnkvNFBRdTVNQlRHTnFTOEUvY2MwUytQODYz?=
 =?utf-8?B?RHYzTXdKOVpKQ1ljSjRlaVlzVlBNcERRVVcwYkFaTHl0NCsxM3VOR3hFcGRn?=
 =?utf-8?B?Nk93S1BVZXdxWDFQQVFXSHZWRHVEQ2dZWUhDbDZHWFl6WCtZQUF0NnV6alYx?=
 =?utf-8?B?bUZGditVcGJuNDU2Z3UwQ3RzS3pMOGUralFrcmduR2h4WGpWcVdKMjZHdmZD?=
 =?utf-8?B?OTZWOGhGSjEzNzMveXE4WjU3R25PbWc1YmZjY3cwcDNqeWR1eWFTdHdORkFT?=
 =?utf-8?B?Wk8wSXdJKy8vR3NFTm5FbFk2cGFzM2pTLzI1L1VwUVdmaTEydS9lbUcvbnVV?=
 =?utf-8?B?VHUrQTc2RGpxL1BldGt3VTVsUXExeHVYRy9EOGJSN2QxbTlqVTdBVm40SmZi?=
 =?utf-8?B?cW5OajBwMjBzYVpvcDlUTmlVQ2w0V0hBblZwaWZDT3JML0tpYlBQRzdEd210?=
 =?utf-8?B?Q3hOZWFIL0VhV3RtRG9vTzF5SDJlVURuVnZpcmkrcU5OTzBQR2cvZ2tSL1pN?=
 =?utf-8?B?MXAyejBkV0R1a2VCc1lzWE9zU1JSWUtZRDh1bVV4K2hSS012d0Jvam5TbVdW?=
 =?utf-8?B?MjRlR2M2czcxOGR5WU1pbVBPN050L2RlLzVKS2NHSmRqNEtwTDR0bjVKMVhp?=
 =?utf-8?B?M2dNVnlURFNTQUZ3ejNxakRTM3JRbVJSbWRhSEFoWWU0K3dKbEp0US95ZnlG?=
 =?utf-8?B?Yk1pSkhQUWFod25YWXQ5eTRxeVJsOUZTT3V5NUl0TkhLbGMxZjdKWmpaKzdX?=
 =?utf-8?B?UWt3Q2VQNEo1MWdkeW1CU3E3dnpiV2l2RE94anFuRThiTmtIYlZpM3BlYjha?=
 =?utf-8?B?TWhqZXFIZU5xdC9nK1U1YlQwV0FWSUw2N0Y5VlRVMmVFQWhMODB1VThWVnVJ?=
 =?utf-8?B?cm03MGVsTTdlcDl2TjlQNXlmN1ZOZzUzUHR2ZTloMkxzRytuQXV3YWpJdWdo?=
 =?utf-8?B?SDl2WHZqdmZoWTdBWEdDc0gzWGw4VWZlWkN3Smg2TzUxZUdqdjlvc2EwUWh1?=
 =?utf-8?B?OFVWNk03UmQxY3Era3pZUldNY3JmQjlSMlE4NDVsb3gxaWNrYlh3WU4yS3o0?=
 =?utf-8?B?djBlaXdLV1hSaVRybGcvTlBvMG9kM1lYWm05aDRRNDluUEVYazFxYjNOenll?=
 =?utf-8?B?ZFJuVlJ2YldXUFZ0Sm95dU84S2RLanZRYXJqN095c1dUbGpVNFFPZ2c2Mkda?=
 =?utf-8?B?dTljRGNpRWVudXhMem4xQld6M0RsQkYxclZ3UW9jMlJjd2NRb2ZOWmVyU1RH?=
 =?utf-8?B?K1dQWXpLWFpXQWx1Vlh5Q3Y2N3AwR1RuZGFMUjNYZmppaXNUWFRTQk16dFRD?=
 =?utf-8?B?ZG5TdUFFMWdZQTRYVENSd044dnplY25tMllSR2RmaXZhR0N5MXN5OGNlMnor?=
 =?utf-8?B?TUp0djU0RG1pMzVlUEdMSWNXZkxSL0JrS0FkMkI4ZzFUSEI3R01GWC82R2p5?=
 =?utf-8?Q?Fa0ueUm6TZiUNHZGGq?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked: ltTziVJQsGn8Uia0ZahHuguNXjHJ250ZX/o/EIXqal3tzT9mlT+k89JluSqh3rWBDgGMQ6DPaC2Rgckwx0OF6CdKEAyejNFR3LJxepwFHmH1+rWqRRI/EIM4kjhPKUcXW+UAh0XylA8imal6e6EqTnoJicppWNLgoEM+MBF571eClRE8MCffxrk6gpLYN0JqaXEsZkxt9ezLwkshfaLuLhnKoC4XOUphAbOOKRDl1I8cbq/yjjFM4FRbdU46fMrT3fs6QoTLaIUz2PbDl1E7lFCZuW5BztYFYKzNlNMcESPnxrHjBp7vHLbP0lcVA8/9HcK+0ISYwkb7voMS6DtpUg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44fdf1a4-a7fa-4d65-e0a0-08df51138c8e
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:00:51.3879
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UBox34TvqoeovCwEKaBTexuDgobz+1JxRMDE7boXYaE73k7jhJ/KOULSGfwcgObVmMYfwSW0u1doHb6sjXCJBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5819
X-OriginatorOrg: intel.com

PiBGcm9tOiBJYW4gUm9nZXJzIDxpcm9nZXJzQGdvb2dsZS5jb20+DQo+IFNlbnQ6IFdlZG5lc2Rh
eSwgRGVjZW1iZXIgMiwgMjAyNiAxOjI2IEFNDQo+IA0KPiB2ZmlvX2NkeF9vcHMgc2V0cyBiaW5k
X2lvbW11ZmQsIHVuYmluZF9pb21tdWZkLCBhbmQgYXR0YWNoX2lvYXMgdG8gdGhlDQo+IHZmaW9f
aW9tbXVmZF9waHlzaWNhbF8qIGhlbHBlcnMsIGJ1dCBvbWl0cyBkZXRhY2hfaW9hcy4gV2hlbg0K
PiBDT05GSUdfSU9NTVVGRCBpcyBlbmFibGVkLCBfX3ZmaW9fcmVnaXN0ZXJfZGV2KCkgY2hlY2tz
DQo+ICFkZXZpY2UtPm9wcy0+ZGV0YWNoX2lvYXMgYW5kIGZhaWxzIHJlZ2lzdHJhdGlvbiB3aXRo
IFdBUk5fT04oKSBhbmQNCj4gLUVJTlZBTCBkdXJpbmcgdmZpb19jZHhfcHJvYmUoKSAtPiB2Zmlv
X3JlZ2lzdGVyX2dyb3VwX2RldigpLg0KPiANCj4gQ29tbWl0IDkwNDhjNzM0MWM0ZCAoInZmaW8t
aW9tbXVmZDogQWRkIGRldGFjaF9pb2FzIHN1cHBvcnQgZm9yIHBoeXNpY2FsDQo+IFZGSU8gZGV2
aWNlcyIpIGFkZGVkIGRldGFjaF9pb2FzIGFjcm9zcyB0aGUgb3RoZXIgcGh5c2ljYWwgVkZJTyBk
cml2ZXJzDQo+IHdoaWxlIG9taXR0aW5nIHZmaW9fY2R4X29wcy4NCj4gDQo+IEFkZCB0aGUgbWlz
c2luZyB2ZmlvX2lvbW11ZmRfcGh5c2ljYWxfZGV0YWNoX2lvYXMgY2FsbGJhY2ssIGZvdW5kIHdp
dGgNCj4gQ2xhbmcncyByZXF1aXJlX2V4cGxpY2l0X2luaXRpYWxpemF0aW9uIGF0dHJpYnV0ZS4N
Cj4gDQo+IEZpeGVzOiA5MDQ4YzczNDFjNGQgKCJ2ZmlvLWlvbW11ZmQ6IEFkZCBkZXRhY2hfaW9h
cyBzdXBwb3J0IGZvciBwaHlzaWNhbA0KPiBWRklPIGRldmljZXMiKQ0KPiBTaWduZWQtb2ZmLWJ5
OiBJYW4gUm9nZXJzIDxpcm9nZXJzQGdvb2dsZS5jb20+DQoNClJldmlld2VkLWJ5OiBLZXZpbiBU
aWFuIDxrZXZpbi50aWFuQGludGVsLmNvbT4NCg==
