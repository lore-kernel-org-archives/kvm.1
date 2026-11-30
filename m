Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076492;
	b=2wqrCuJivn1gJp3Q3WeOzZEkrGGOSDrykfj3GEUF60/hTzo/JHz2RHaoLz2IbegMmj8L
	 8U3CFGi0mxpzuxthxMsx45bkHvo89cuN7ACioXRMVSgH9oD9nDghOf+MeSF4oM4yfg4z3
	 XO3fDcAAR+4JzD5Z8OFJ1PlSo12+A8pfkcyJPGZ+jTvFl8DF9Dh4b40p85Io7I+Pa1Q59
	 LVjjw4m11lxIxAThlhkVaur2ii01fxGaF1HJhJ/EWn2z7Eh2chRV6nn7D44XPToRoWkPR
	 K9NrI/PU6H7gv/727WFFvsxhMMVYpAQRZ6rAxj+cSs6Q2+AyDoX0/HWeCq9RlgKySKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076492;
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
	bh=6405NEwUcbgWN5ud62SATVSjjewexf9YxpEJjOiPg6k=;
	b=FsH+QGET7dgUCa5a2HcXCQObZjPNZryYOJsL05t4Lgw+NzM1ndKwi+CP8+44hHI6WFpR
	 xHW+XOzYwLqezDrnMMp2t01qDasueDjuJKrtYp9RZjvsT4TJuAzY7bLJwvsc6QEo56PBR
	 2XxqnvuW8eLjeYE2DL5vJEAahNzbpZHty5zMvttU5NMLPyyUfXJ+lOzcwPPnahevxSM2w
	 Wmm2MnADDWTFpleOK1ky/l3bSC4lgO1ilTi0E2HcSdmaKaK3Z3B/0eayCqX54W9ca7W1K
	 qKjq5l/SRjuY2ktZIqY8LbDAhlVnwFDvA1i5t9pcdmedGiJ/DwQZ4zwQDKfJCl7NSVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KggQk3gs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6615606A325;
	Mon, 30 Nov 2026 22:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6615606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KggQk3gs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796076491; x=1827612491;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=6405NEwUcbgWN5ud62SATVSjjewexf9YxpEJjOiPg6k=;
  b=KggQk3gsDeYwUe9z4imQ2KBuAwVCnOcS+TCGZUvkrwUqLf+O5l54xCkY
   24akaDWL8BiFiu5xoFWE03x2mX4RUPIYvKYNQjuBp7CXmooRsPJMFlOn0
   Z2R/wOayuQA+S8bqocYv7/NAYSipNF565truKQ79vwqDtLLajdOt951YC
   tXknKqGxWCAXhaOxfLPW59BDP6wR75fWmxge5n8QVOsFQXHFlsB9luWj9
   D9xpGPUCG4QrRW5uhlFaKv8fJe9WMXryG6uqdEEHZjne0Ddx6e1EkeSHs
   CNGazvZkRLQho9D++CzQsvh+hK6veXjkbPZh9ytlb0J7pTQlCHqDPWRVw
   w==;
X-CSE-ConnectionGUID: K6V7PHqjQzmY+UBuCpC6Gg==
X-CSE-MsgGUID: O7LM8fpiQC+q3phwei5Osg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4867353"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4867353"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:08:11 -0800
X-CSE-ConnectionGUID: r7kMujQBQGWR171UCNGQLQ==
X-CSE-MsgGUID: QvPjpWulRD+3FQuzaLvX0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14816614"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:08:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:08:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:08:10 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:08:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXY0sdgptcuZOc0IycfwsdEF8enaPiFv6o7NNlRL8G7Iea073X82XhxROzLqS5tPx4GR3lN/phOINl2uGqEyhDM2viKanFSKV9SXjdeXHJUU5ZWcF8DbdoQuWLyBuNCOcfdFo3+UJ52fK5248mq4xod9C4CYf3fxK7TWz0wcmn+q10py2O+hXZw3/6s8l13HYFwys6eISu8PZm3ezC4Ii8Jdt/5NdOUlFaK/Ux4DvAjB6wE0sW6Dt7wMnOvWkrhgCBra/7/CTnCD6TDr11SVmCHHSs5r/P7FQ/YHeMn1PhUC1uM0RY+lQpFict4+ZzkLnIjTgUznZ7uw1vgQxr6aIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6405NEwUcbgWN5ud62SATVSjjewexf9YxpEJjOiPg6k=;
 b=C53ITEyFp4Icvygh0CJK7BdBBlsP4QEr7o+zW4QmN82yJQqS8BKmBCzLYTN3mgQj+tglzapsUYHzOVnBr5jBo7iBv2d+dM+eFA5JNaY2lNy4nsPTXuKJGrf+r61b3byY36nYFdsc3EZBNLxN3ddGlKeDkbWoODn87B/W4Yt7EwhF5JLQm0ulsxicvE+GSu6uxFsIpakQdFiicN1Pq9cUhkR1Ef5kayDbiooG9fgokb3C+lfnShDtl79gQDBTjgl3OEmywzsIMDCwimySFTwpCM/TGiHZ6FjUbacfDeoEDtDo2JllXzObTC9NyE+J3DkCBa0ND578fqOlNy0XgQEMmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by SA1PR11MB9682.namprd11.prod.outlook.com
 (2603:10b6:806:4df::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:08:08 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:08:07 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Gao, Chao" <chao.gao@intel.com>
CC: "hpa@zytor.com" <hpa@zytor.com>, "Xu, Yilun" <yilun.xu@intel.com>,
	"bp@alien8.de" <bp@alien8.de>, "baolu.lu@linux.intel.com"
	<baolu.lu@linux.intel.com>, "Peng, Chao P" <chao.p.peng@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "x86@kernel.org" <x86@kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Tian, Kevin" <kevin.tian@intel.com>,
	"tglx@kernel.org" <tglx@kernel.org>, "kas@kernel.org" <kas@kernel.org>
Subject: Re: [RFC PATCH 1/7] coco/tdx-host: Create metadata for an SPDM
 session
Thread-Topic: [RFC PATCH 1/7] coco/tdx-host: Create metadata for an SPDM
 session
Thread-Index: AQHddbsGPKCntc8FE0a1hxKXs98ferc3zjGAgA4xVACAAUOSAA==
Date: Mon, 30 Nov 2026 22:08:07 +0000
Message-ID: <73f765130067dc608532294b555e97f59b51e992.camel@intel.com>
References: <20261116111037.3478844-1-chao.gao@intel.com>
	 <20261116111037.3478844-2-chao.gao@intel.com>
	 <ae111331c1b71ffdc1875ae25f8079e7c4bebd69.camel@intel.com>
	 <awzkWJ3aM6buVQm1@intel.com>
In-Reply-To: <awzkWJ3aM6buVQm1@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|SA1PR11MB9682:EE_
x-ms-office365-filtering-correlation-id: d72aedcc-5253-43e9-1d74-08df4f2e6a3d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 5FejISTPwS39MC2zpLiOUOTnOQcF117IqGG5yRqGgcGav5yJTZJcXjyXloqeUZXc4rPn1rnkA/RIZuz6r3mdcEvOytHZuVLKkkG2/Zn7hg+1t03QuRsTswqgUNxx8r7+4x80P/1eMVmdVLPx3Wru4BcfTOfTMO3gQl6uEbwy4zZyfAn6iJhhaQUiVVfWSI4j6boYgBFomHaKJMNCaRtEaWGmGDUrPeVyI6754b4wKhUnDwk2wp5jSbLPRjrXhEAkxwmkeLlRdPRkk4WR9ABC3baSpFXtuD7Wk2Vm04VnJ/HybM+HiBQ3odmHLzh7lcieUGw7o2DJQWmbB7X1UJ8oCYxHXzgZ4yBJTgyLLAXdJe1YpchZj4FWyY46Np3euTS19yR5rVVW0q+0AWtrdpA3KFTc+hCb2CVfln7zG3+4b8nA1ePPGopeEO3T+zdAaU2kFbqfY1Cu7Efcg/YLWwzREC1Abmma4Ja/BnhAQc6A9cL4sKU5NJqfn43qlYNJsa3SxrCvCjctyPxzkn9P3NqKZGQXdz1HbC1iFOjn0m4asJvKCX4J9VS2UNxUqzIg22ye44fpxDkUpIH5NyApArCZOdD0AJMTENGD/FEvshQALisROx3ChK07MsdaGQjNjRke2ag85kCLhf5dMjasQyj7qFuqeKSin0aJqSHBP9ULfe09X1s4IBKHcaqjaQ2dkg7/f/AydKvrzUIgoHja/x8XPNqbkUQjKiYu9X1wZBcmo88=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L2ErbnkxWjhVWmhEaEpYMitkWnNXUkpUOGkwSDNzWGFXOXVhQ2VBVlRYTm05?=
 =?utf-8?B?Mytwd2hmaWZqOWxOSVlwUE85Z01OcDQ1R1VadVVLYUFSZVpIOHVEd04zY2VJ?=
 =?utf-8?B?eXRKQzdiSGtRdk1TT2U2V3kxTUxXYTNYbWtmZVhhcktyZUlTZm9MaVIyYU9C?=
 =?utf-8?B?QmZSZW5RQUE3dzd1K25zUGl4OTVBSVVlR1VMRFpQdHVZRlpnajZDc1RmYXh3?=
 =?utf-8?B?dWh2VnYxYzV6aitYUE1vZnJ4K2UweGJGNGMxUHAyRUV5b0NKNHFhRUo2cFJm?=
 =?utf-8?B?QnVvRVBGS0NKZlBhR0tGaWJnKy94cmRsTWxPSTdaME9wY0d3Tm92QmRaSWhB?=
 =?utf-8?B?Sk01QTJKd25MdTEzRm1EL2tRZHBZQ2d5dkJVd0hWd0ZnRWdseXdqc2pwNzRz?=
 =?utf-8?B?SmJURytSZVp0SUdab1VDa1I0L1ppNFZzYmdxWW42TmdxQmRmdUprZ2dQaGJE?=
 =?utf-8?B?aDVGMHpYK0ZwcUhHVWM0eC9JV1YvVXIvQi9aMVlFV1ViVDFnS1dYTDB6NG1S?=
 =?utf-8?B?cURPN0w3OU94WUFBS3NiYVBwcG1XVmNTTzhMbmJOajRoTnFlSkZvSnhvSERI?=
 =?utf-8?B?dGJ4OEdoMFgxZE0vY3FRYzRROFYrYkcxRmtmYnJ0NXVYNmhzUmExMW5KM0tv?=
 =?utf-8?B?aDNVRFdPQzVnRStyeC8vbngybWZNYlBHVXpkWUhZU1hEYWZBSllieExaanV2?=
 =?utf-8?B?aGIzaVQ0d0ZYSVBNVStrVmhPZHVhQlpjbHdPYkdIMnNib1hDVnFuNWVENlNF?=
 =?utf-8?B?WHNJbFZRMjBNMlNmZndVMVdzNEQ5aVNLem9KVmhkSGtjSGZPNWYweERZeUVN?=
 =?utf-8?B?OFowYzRaQmIwNVIwajBJczVXUDdzQ0hySWtjT1FTOVJUTXFmWFVTTmI4eVpl?=
 =?utf-8?B?T0Q4YWUwNFdoQW4rNW5FN3U4cy9aQWxNcE04UkxobDBRR1lPd3dlYWN2YWpM?=
 =?utf-8?B?VURpRUs5NUZCcm9FbHE3VDl1Y05aSHk4ZUQ4dkVISVFPZDhmK2tSNzFtWVM4?=
 =?utf-8?B?MS9odHlOTWpucU9NYUVGcGpJZjM3NVgyQVJsYXFHMDRIR3VtS3JTSXZVWkVC?=
 =?utf-8?B?K1dIZFJHNjBJeHhROUR6ZnhRMk5CNDRteHBHMTZkZDhqZHhwaThiRXd1TzZ5?=
 =?utf-8?B?YWIrc1R5djI3SVNkUWo2QU1zblRyZzI4b3JRRUg5OXQrOVFPcDJCWjkxeldI?=
 =?utf-8?B?dXJJbTlrZ0FyY016OEIyU1lOTXlLNXJOd0o1YU5GemF3ZzM1b2lzN3dHWmtz?=
 =?utf-8?B?QTlzZ3k4aEwwVGM1dHpqYmU0cTRobzFWakx4NkRVelcxNkdSQ3gwYzNEOFd6?=
 =?utf-8?B?S0VaQitiU1BBODlmeDVEekpJelg4ZTMvWEN4SlpGbW4zUlJJUmhqSkQ3bHU4?=
 =?utf-8?B?cTBzSTVRQjJubE9nQTVQVjVaNEtGNSthd2JsTHdMdmtJTEQxeTdvblNhTGtR?=
 =?utf-8?B?di9Cajl3TlgwV2NVak1CbHkwYi9wZWpiRG83MWQ1TEthL0ZDS1JoNTVXUlVX?=
 =?utf-8?B?QkRNSC96OUVDTnRLS3NRbzB0enBNY1dqNk0rQ2hudmV4VUNLak5rNm5SYnNl?=
 =?utf-8?B?WmdlMnprTEdra1NJNUtUZnFaQzU0SW15ZDhaS1JVSFFVcThRUUdQRXBVeDVP?=
 =?utf-8?B?clBURTQ2UDdDZDBtSE80dDVKTkFNV2dERldjVUc2OVJ2NkdIQlBQSFRPMGhu?=
 =?utf-8?B?aWZWakxKdjhYcjdBTWRzdU5qUWo1YTNvdDlkSUV2d3Y5U2VxdXZNaFhqVkQ2?=
 =?utf-8?B?SWhndjBqV25DWkNOWVkvYmR0RmVsbytLeU5pbVdCcmVVTE1ZaWNlcWxMQjQx?=
 =?utf-8?B?QVVhTWE1YjVtdUszK3B1Tk5QRk1MM3piTkxPZ1RnazcvbTRMamR5M3ZFZy9Q?=
 =?utf-8?B?Q2dQYUJseG80SG1NNlZodG1UV1dJVGR4L3hDRUw3YmZnOWlrQVR4VHA1YTFk?=
 =?utf-8?B?VnFtOHowRkpLOEV5SlJIK3dIRlVJSlhSb00yR0dueWRMVms5ZE9KcE9uVzUz?=
 =?utf-8?B?ODhoKzEwekNaUFBYeGk0UGdjMllLWWxTMno3MUJ6Y3F4SzNNM2d4aHJtT3Zu?=
 =?utf-8?B?Nk53WjQ4bjdCZzdISXUwcFFzUWl6SXYyUWFkV1lUazBCNmNnTEczVVZJSmor?=
 =?utf-8?B?c05RMzNCY2o1MVlaNmoyTk9XRFlhOUI5b1JhSUszT1Z1N3ZVUUJNY21LRitM?=
 =?utf-8?B?WmJUaEgwN1YxSWI5VjRSZ3M1OEsvbk1kUjdJUXFyOVBHZUJqYlJ3d0JjL0d4?=
 =?utf-8?B?L1cxdVlUQWZ3Ull5b2o0Sjh2VU1iOFVLWWZBSHAxalVDMTlGbitOMG5wSytB?=
 =?utf-8?B?cXUzZ3Fvc2FSZWNDcFo4Tm9WZ202K0VPdm0zQ2VKOGFGZ3hOWUxwVjBxcHFL?=
 =?utf-8?Q?qim5gopnllGTx+9U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A5AA52810FCD974BB928ACA5D3233D48@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: knWCsCe9MdaFFtou22lVUoyiYweHhgAebTOkh1R+nkyoB+0dXcl8RBX1KLpLzvJSp3bb+tlYFsdcXRibK6jLnS/cPHfpr+TQpkZwsSm8SZWlEZzr2X5KBYbnszBwtxw6bXwc+G2PYMshuyucblT4m5ZwEH0GQtpkF3uXfn6GtY9tZubn2UqlSOChjswyHYx141x6AYf3x+nyd08xafa65/dxEZj7U+zYxFvICd4CBmC4OxU5cR09k451nVbJJCXsJWMNdA8bZQdbyc2RH3YUpCq86If+4SHyq65HeixmpXtvYhU9734Pvsfnu3ldI6k1xuHRTWrAFFyOQSEnEE3Tog==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d72aedcc-5253-43e9-1d74-08df4f2e6a3d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 22:08:07.8426
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8ALVzkXLysdKErcf13R7idvlLIttp+wDlzWn5ZKVipuT+c0ShcO4Z3Y+QG7i3sw4mAl68sJE6+sGc35IlHu697PHA1uh4+zaSuOx5In+Kew=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9682
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTExLTMwIGF0IDEwOjUwICswODAwLCBDaGFvIEdhbyB3cm90ZToNCj4gT24g
U2F0LCBOb3YgMjEsIDIwMjYgYXQgMTA6MDU6NTBBTSArMDgwMCwgRWRnZWNvbWJlLCBSaWNrIFAg
d3JvdGU6DQo+ID4gT24gTW9uLCAyMDI2LTExLTE2IGF0IDAzOjEwIC0wODAwLCBDaGFvIEdhbyB3
cm90ZToNCj4gPiA+IFRoZSBURFggbW9kdWxlIHRhbGtzIHRvIHRoZSBkZXZpY2Ugb3ZlciBhIFNl
Y3VyaXR5IFByb3RvY29sIGFuZCBEYXRhDQo+ID4gPiBNb2RlbCAoU1BETSkgc2Vzc2lvbi4gSXQg
bmVlZHMgaG9zdCBtZW1vcnkgZm9yIGVhY2ggc2Vzc2lvbidzIG1ldGFkYXRhLA0KPiA+ID4gYW5k
IHJlcG9ydHMgdGhlIG51bWJlciBvZiBwYWdlcyByZXF1aXJlZCBpbiBpdHMgZ2xvYmFsIG1ldGFk
YXRhLg0KPiA+IA0KPiA+IFNpbmNlIHdlIHVzdWFsbHkgdGFsayBhYm91dCBtZXRhZGF0YSBhbmQg
bWVhbiB0aGUgZ2xvYmFsIG1ldGFkYXRhLCB3ZSB3aWxsDQo+ID4gcHJvYmFibHkgbmVlZCB0byBl
eHBsYWluIHdoYXQgc2Vzc2lvbiBtZXRhZGF0YSBpcy4gSXMgaXQganVzdCBkYXRhPw0KPiANCj4g
WWVzLiBJdCBpcyB1c2VkIHRvIGtlZXAgdGhlIFREWCBtb2R1bGUncyBvd24gc3RhdGUgZm9yIG9u
ZSBTUERNDQo+IHNlc3Npb24sIGZvciBleGFtcGxlLCB0aGUgc2Vzc2lvbiBrZXlzLg0KPiANCj4g
PiA+IA0KPiA+ID4gV2hlbiBzZXR0aW5nIHVwIGFuIFNQRE0gc2Vzc2lvbiwgYWxsb2NhdGUgdGhl
IG1lbW9yeSBhbmQgaGFuZCBpdCB0byB0aGUNCj4gPiA+IFREWCBtb2R1bGUgd2l0aCBUREguU1BE
TS5DUkVBVEUuIEtlZXAgdGhlIHJldHVybmVkIHNlc3Npb24gSUQgZm9yIGxhdGVyDQo+ID4gPiBT
RUFNQ0FMTHMuDQo+ID4gPiANCj4gPiANCj4gPiBUaGlzIGlzIGdldHRpbmcgdG8gYmUgYSBwcmV0
dHkgZmFtaWxpYXIgY29uY2VwdC4gVERYIG5lZWRzIHBlci1zb21ldGhpbmcgc2NvcGVkDQo+ID4g
bWVtb3J5LiBHaXZlIGl0IHRvIHRoZSBURFggbW9kdWxlIHBlciBzb21lIHNlYW1jYWxsLiBDYW4g
d2UgbWFrZSBpdCBzb3VuZHMNCj4gPiBlc3BlY2lhbGx5IG9yZGluYXJ5IGFuZCB0aGVuIGp1c3Qg
Y2FsbCBvdXQgYW55IHRoaW5nIHRoYXQgaXMgZGlmZmVyZW50Pw0KPiANCj4gSG93IGFib3V0Og0K
PiANCj4gICBUbyBzZXQgdXAgbGluayBlbmNyeXB0aW9uLCB0aGUgVERYIG1vZHVsZSB0YWxrcyB0
byB0aGUgZGV2aWNlIG92ZXINCj4gICBhIFNlY3VyaXR5IFByb3RvY29sIGFuZCBEYXRhIE1vZGVs
IChTUERNKSBzZXNzaW9uLg0KPiANCj4gICBBbiBTUERNIHNlc3Npb24gaXMgYW4gb2JqZWN0IGxp
a2UgYSBURCBvciBhIHZDUFUuIFRoZXkgYXJlIG1hbmFnZWQNCj4gICBieSB0aGUgVERYIG1vZHVs
ZSBpbiB0aGUgc2FtZSB3YXkuIEVhY2ggaGFzIFNFQU1DQUxMcyB0byBjcmVhdGUgYW5kDQo+ICAg
ZGVsZXRlIGl0LCBhbmQgdGhlIFREWCBtb2R1bGUga2VlcHMgaXRzIHN0YXRlIGZvciB0aGUgb2Jq
ZWN0IGluDQo+ICAgbWVtb3J5IHByb3ZpZGVkIGJ5IHRoZSBob3N0Lg0KPiANCj4gICBBbGxvY2F0
ZSB0aGUgbWVtb3J5IHdoZW4gc2V0dGluZyB1cCBhIHNlc3Npb24gYW5kIGdpdmUgaXQgdG8gdGhl
DQo+ICAgVERYIG1vZHVsZS4gR2V0IGl0IGJhY2sgd2hlbiB0ZWFyaW5nIHRoZSBzZXNzaW9uIGRv
d24uDQo+IA0KPiAgIENyZWF0aW5nIGEgc2Vzc2lvbiByZXR1cm5zIGEgc2Vzc2lvbiBJRCwgd2hp
Y2ggbGF0ZXIgU0VBTUNBTExzIHVzZQ0KPiAgIHRvIGlkZW50aWZ5IHRoZSBzZXNzaW9uLiBTdG9y
ZSBpdC4NCg0KTG9va3MgZ29vZC4NCg0KPiANCj4gPiA+ICBXaGVuIHRlYXJpbmcgdGhlIHNlc3Np
b24gZG93biwgcmVjbGFpbSB0aGUgbWVtb3J5IHdpdGgNCj4gPiA+IFRESC5TUERNLkRFTEVURS4g
SWYgdGhhdCBmYWlscywgbGVhayB0aGUgbWVtb3J5LCBhcyB0aGUgVERYIG1vZHVsZSBtYXkNCj4g
PiA+IHN0aWxsIGJlIHVzaW5nIGl0Lg0KPiA+IA0KPiA+IFdoZW4gd291bGQgaXQgZmFpbD8NCj4g
DQo+IEl0IHNob3VsZG4ndCBpbiBwcmFjdGljZS4gUGVyIHRoZSBzcGVjLCBpdCBmYWlscyBpZiB0
aGUgaW5wdXQgaXMgd3JvbmcsDQo+IGlmIHRoZSBzZXNzaW9uIGlzIHN0aWxsIGluIHVzZSAoYnkg
YW5vdGhlciBTRUFNQ0FMTCBvciBieSBhbiBJREUNCj4gc3RyZWFtIHRoYXQgaGFzIG5vdCBiZWVu
IHRvcm4gZG93biksIG9yIGlmIHRoZSBURFggbW9kdWxlIGV4dGVuc2lvbg0KPiBoaXQgYSBmYXRh
bCBlcnJvci4gQW55IG9mIHRoZW0gd291bGQgYmUgdW5leHBlY3RlZC4gVGhleSBtZWFuIGEgYnVn
IGluDQo+IHRoZSBrZXJuZWwgb3IgaW4gdGhlIFREWCBtb2R1bGUsIG9yIGFuIGVhcmxpZXIgZmFp
bHVyZSB0byB0ZWFyIGRvd24NCj4gdGhlIElERSBzdHJlYW0uDQo+IA0KPiBJIHdvdWxkIGp1c3Qg
c2F5IGluIHRoZSBjaGFuZ2Vsb2cgdGhhdCBUREguU1BETS5ERUxFVEUgc2hvdWxkIG5vdA0KPiBm
YWlsLCBhbmQgV0FSTl9PTigpIGFuZCBsZWFrIHRoZSBtZW1vcnkgaWYgaXQgZG9lcy4NCg0KSSB0
aGluayB3ZSByZWFsbHkgbmVlZCB0byBzdHJpcCB0aGVzZSBwYXRjaGVzIGRvd24gdG8gdGhlIGJh
cmUgbWluaW11bSBmb3IgdGhlDQppbml0aWFsIHVwc3RyZWFtaW5nLiBXZSBzZWUgdGhpcyBhZ2Fp
biBhbmQgYWdhaW4gYW5kIGp1c3QgbmVlZCBsb3RzIG9mIHJldmlzaW9ucw0KdG8gZ2V0IHRoZW0g
ZG93biB0byB0aGUgdHJ1ZSBiYXJlIG1pbmltdW0uIFNvIGxldCdzIGp1c3Qgc3RhcnQgdGhlcmUu
DQoNCkluIHRoaXMgY2FzZSB3ZSBjb3VsZCBqdXN0IFdBUk4gYW5kIGhhdmUgaGF2ZSBubyBzcGVj
aWFsIGxvZ2ljIGFyb3VuZCBzdXJ2aXZpbmcNCnRoZSBidWcuIEl0IGlzIHRoZSBzaW1wbGVzdCB3
YXkgdG8gbm90IGhhdmUgaXQgbG9vayB3ZWlyZCBpZ25vcmluZyB0aGUgZXJyb3IuIA0KDQo+ID4g
DQoNCg==
