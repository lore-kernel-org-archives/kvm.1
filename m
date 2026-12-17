Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797469662;
	b=GGxQYrlGDNrCeyyaDhFVgkEj5UQdcduc+git/7OEScDpRQY8ShJweSDaNukfnDw+WnbZ
	 ogBr7XalB0WrwNCKQ4nfavGbNfLnhnSpF4e1bzNeB49XUxulMZ/Wk2odtgYxRV+Fl6atK
	 BHzTwFi6qYjdiOaRNAYpZpDUwdSVD2lMNHCj3deNkuACbXdNO/i0AQdIb76dUVSnDzdW+
	 7J894I60/xdy0Cacn3WIXT2m6ghKIA0pxLhgk61xXmFB5XTGtiWvLOUcWaPOHACrTbcct
	 +HT8P4D+Gql07hKZmvv7b5YnGFVVzSYMlY/P1tKnJkESusolDONHO5bOrzJT1QiCdBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469662;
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
	bh=IXrjjPL1zb+5ahAyJZfjMdIDCKiDwJK6vpupr9M6svI=;
	b=VaHT3TvKWG6e4VVnXPg+VgYIQisesjOL+gxByYgqi+nkRO94OkSeJkuwcdYctxvzjQ5o
	 tLqNABEHUzOKJDjZw9ij7iQ8rqKOfbN5OMoAfFWdNiMBO0waGzlrXHUWYu9OXDfv+I9Ou
	 DNhmCg1+cmLjeY/d68g4LbhUYgLa1dP8J6vJdzLqGl79x92vdCWL3oEqRASDXkzNLERlE
	 OrwJhmUOHeA8vSiypb3CAXgQnnLuK5uPeRm6lxybwc78Znoyr5S7PG0DHj7UpPrCCtl0S
	 h7r4BP55emgFVggUrlmbmZOHJOx8r0H7JgcqjyFhBy6a5BJ7YKktbUoAiliFlZTHGnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQ+XA7w3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11950606A321;
	Thu, 17 Dec 2026 01:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11950606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQ+XA7w3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797469661; x=1829005661;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=IXrjjPL1zb+5ahAyJZfjMdIDCKiDwJK6vpupr9M6svI=;
  b=hQ+XA7w38w6vodYvlXQfJa+VwMOhNBgJ0tbFL3oiUvXO6pP22r4KSXGg
   G2F7F+BQuYEYZqOHpJFgX0HFMEX1sfqmPJ2o7y7u8EE6r2JGz6OQ4/lX8
   OHDb2cuBnIaiWJyj+FNcEffwA16AjbZQEd0kczOZYg8Qg8aYvUVSnTB6W
   OpRskUJNMQp4AwVT9BxKpo0abOpjzBWFyPs8r3kwAFdlViA0baeNl4BlU
   KS1fiZSj0+w5+yreTB3+DBP8rSGDIfNoxFzky/UeYMkl5M7+o1CcDS8G5
   QuScihu1ppV5f2Aq0hFe15dBFB7uwh5hQvCpBJcyjnQiE3jg1xnQcS8/I
   Q==;
X-CSE-ConnectionGUID: bh/w1mrYRceKozJ3/1oTIQ==
X-CSE-MsgGUID: qVJgyIUaQb61Jd6sCE5uxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6497033"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6497033"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:07:40 -0800
X-CSE-ConnectionGUID: wchopSUbRRqYzmUbXEanjQ==
X-CSE-MsgGUID: OfR/xyHsQEKOocNFiAL6ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17446869"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:07:39 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 17:07:38 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 17:07:38 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.45) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 17:07:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nGRPbQxEoVPSLPnFBU+4MXdTQJtHvQpM8VVh6G5c0+/ErtgOCZXnjG7bifvsKL/oWAH24NROLyNUYxC7kf1oybY3abg8oOecO8B6/HdV4g3bLhXALapNzS0ceqsNx3LPRN6MTGRdeE41g5mS17iat2Zk3Hi/XfTgkmxWP1Ktz+hfwP+9kGZ//hrn2GLHXxokgDKAANmylKNOQVsYCdZiiAvI1bBhsct3n0Mbh9/BoX61dHcxMgf5m5Jfkfm6PY0utNynQiPcUEw5tb2JJXiil4zOEN350p35uGCa4sBKc+NThh5L8ariqIH+hM57k55/PLSdToHqTCnX3MbjyfGlOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IXrjjPL1zb+5ahAyJZfjMdIDCKiDwJK6vpupr9M6svI=;
 b=JSU1Hfgq7c50U5ReZmXilFsLFXBL8tPONRFTVbEBn0BC0x7ULLulm9iYWtEzv09AUBI0JSTgg9I+lFBjrwCbZNJz229Kg0l+Ia8HGgQo9C9WIJd6lAWZeKItDPYxsDp4iiofhddrvCiGvrIMNU1rzTcCYcrW/fzwjgGtWdUBulk4wxYBbO3DNJOSDvsBNOdR9slp9fUSHtnLHfuJNlM6TVlrwhzsg8DDwJF6U27Bgd+/taUsJxXeDC8TArFBdyFh9mPTherCMSos6InyZuDKLij2BAx66iRU5fSLpZ+fsT0suzDWTK8CT27rolEntMh58h3z6Rlsg+CIh/f43FmCPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BY1PR11MB8053.namprd11.prod.outlook.com (2603:10b6:a03:525::18)
 by IA1PR11MB6289.namprd11.prod.outlook.com (2603:10b6:208:3e7::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 01:07:34 +0000
Received: from BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c]) by BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 01:07:33 +0000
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
Subject: Re: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature when
 DPAMT is on
Thread-Topic: [PATCH v6 4/6] x86/virt/tdx: Don't enable any add-on feature
 when DPAMT is on
Thread-Index: AQHdghlmHscBsucVL0OUUOcqVhl5TrdggckA
Date: Thu, 17 Dec 2026 01:07:33 +0000
Message-ID: <c9b9bb654c2f72cafa27cf539b7ba99c929652f2.camel@intel.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
	 <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
In-Reply-To: <20261202-tdx-module-ext-v6-4-f6d8510fe498@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY1PR11MB8053:EE_|IA1PR11MB6289:EE_
x-ms-office365-filtering-correlation-id: be05c68b-4ee4-4058-64c8-08df5bda21a5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|18002099003|22082099003|56012099006|261028144727099003|261102124527099003|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: BNIO3TQpwA7ZVb14zgzLQ9bgxXXgIPUkfRhsZounkurf1lblFf1cyTuQVkEk6WyjApXWWsLC2mhXxKJzhlgIRBVki04jb8uB+laqWoeuRpskU/3hKLcalsplb7sEVfRn0AJk4+p5c2TVY7im9sDPxC8QLm/s8RY60J8eiIbcXsW01wRKNHEyAEWVUF25TcqWBX5+stQe/R2OxpLlpWmhr32duWtslg//VSBM+BrO99n9bzzBzBAJtMXGBlZKr1NT00VGD8U/zyBFWVHHNTMqTqP4uTyLdcCr1WKJx4G7yC2+Y3xwleWUOrp2aBxOHoxujKJ8mCpI8bD1oI4srE7CBH74Mx6dxbKn/ENAF9wsgOMGGK2V4W2MVCeYahCwP95s2gv8gu7kFK4s76I1Ieh3r9LG+fKyrOYRDJgHmQmvHS+oaU07IJeWvy2J9d1aYTvdJJ1K9lSHYyon1aMcfp3zhSQK7zCf5FLrqp7fiMyA6oPpGTGgUePPOr0i2hGXUqY1Ly5S+L6urRtrA1nAqRg+SxvLfScsOG2GAPd0esgLmYAMI8Ko0nhkZtFD4na8djkzs68haDZsiEzSRA+qyAyd5dXzDonItck38eMDFNVIsiFoRXhmOhB0mT9+3ijVAfLOhspmyTHV9zadoWAbu7RmKarfhaRjNdsXN3kHGGXUKmR7SxQ6VurSPbYOhLFfKYCa
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR11MB8053.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102124527099003)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?c3JmNFJKamxMYitSVFZKSG4xQTNkSXpQVEo3eFZCaW5DaWRCUnJWRTluNENW?=
 =?utf-8?B?VHhlaDk1SVc2VHJDTVRhU0RXK2JFaHBLRFMvazdaZ1Q1WVJWUm44VTYyVlpp?=
 =?utf-8?B?NjZhTWZQcUJjOXZWUlNkT1ZvdWVtMnFwazVoZnh4cFV1b1RWYm4vZWZpY1Z2?=
 =?utf-8?B?YUI0bjZmd3NXSnZVVmdaaEplNTBVOWsrRk15WmVYRG0rTE81azRsWVJYU0g5?=
 =?utf-8?B?bTMzWXNHMllhaGNtWkVVSkUrUGRqNlR0cEpFc3VuVld3WVk4aDRzb1NaUTRQ?=
 =?utf-8?B?eThrMSsxc2V2VzBXa2VqMUtzN05Ba2N2VG90YndrbGE4all6QnNKcWFUUis2?=
 =?utf-8?B?QzE5bDRPMnpnVmxPSEl5aU8vWStSTGZJbGFmbVZFbWs3d0NUeEEwRnZ1UEtj?=
 =?utf-8?B?YURkdHZxVEZQNUNTTHF6dEUycUJZWVkzMmJKRGFRdzdKQVVvUnUvM293UzJu?=
 =?utf-8?B?aytiU05ES2ZFellWOGVzNFBKWmtvVmtoM0gzYXlDQUo1dVlMSFJsU0ZQTitN?=
 =?utf-8?B?K2pJbWV6Zk41bFZNdDdtdzBZSy9OS1U3M2huMUlVNjg4eC91T0N6OUEray9p?=
 =?utf-8?B?WU5DSU1GdnRjMFZURGhSaEZMS1Z1QnVaSkJzeC94b3dRK0NGdm91OGNvak1z?=
 =?utf-8?B?cmNCdjE1ei9SK093WHFleTJBWnZyUE81T0JSU1RZNmtFQXJ1Z2JBbmIrVjFX?=
 =?utf-8?B?NGtSYmNiMldXUXYxUzQzd2VzVUQweWx5YVZLQzQwaHBteGZxQlFvYlU4djNV?=
 =?utf-8?B?UkxJMlpJUFZpL3pXcHNkbVNlMDVOQTJUdnhIM1hMSjM4ZWhySXRLc0toc25z?=
 =?utf-8?B?aGQ2ekg1VS9DT0Fmd1JZbTJGMUwrQzQzTE1Wa3BFUncwYU5TY3ZwVC9kMU1D?=
 =?utf-8?B?R3prbloyZ3B2U2liVHZ4TlF6VTJQcldLUk5uSmQ4NEVZV0d0Y2xWOFozYldX?=
 =?utf-8?B?aDRrSEF0anY4bVRIc2hPTi9hS0s4QVBJRGR6NUpEZUNOeTRNT3dXZGpZUW5J?=
 =?utf-8?B?RmtCTFl0bDJLekZuaW5taVM5anhicmJvRjVhcHkwSE1EY2ZvVWlzcGoyK0pt?=
 =?utf-8?B?YjFXT1A5aCt6K3pnc0x2K1FndnhRMndvV21LbEJvQmJFNEZQNmM0eko3M2hn?=
 =?utf-8?B?V0l3ajJzZlJZbkZRcmcrcVQwR1VONXUzcjNBTlF0TFZTVGx4VjBtSDl2dDRm?=
 =?utf-8?B?bDNoTGJDazRxOFFPakVFbU4xclZNM3V4cDdVUjA2amRZaTkzcXJ6ejZaRDJI?=
 =?utf-8?B?ajdHb2Q3ZXRrMjM3U0ttNXdrWDIwWmU3S09sbUtubnY5MUlhRDkxZE9oSER6?=
 =?utf-8?B?MXZTQms4azZXOWVLcGNwVDlOMGlLTzBYNnE1VVBURE1oemxLNVpza2czdVU0?=
 =?utf-8?B?ZHBJdEozMDVvYmZaYnJRcHJHV3NvWWdNMmdITHVYZzZ1YWNJd1pmcXNvY2gw?=
 =?utf-8?B?dzlNWFFWbFlTTDJSZDNrMFM4cjRtQTdNRm93TXk5NEVqdDVrQXlTcElRUStt?=
 =?utf-8?B?QmxDTFMwWkdBVE1aZmtLOFNYcXZVOStXRDNnNFhQaDJoYjJwWUcvREZRRWpZ?=
 =?utf-8?B?ZVkzRlZBb1IrYXJjUTZuUWVjSXlQZGtFMGNKM2JjMHduTHpCMnd4MVpYR3pH?=
 =?utf-8?B?ay9mZk5pS0hzMmh1dS9SSUhkRGpCaE15eFR1YjhWckplOGY4WGVJZ1h6eG52?=
 =?utf-8?B?NVZ4TkFNdEZkcEZRYUM4OUVERTBZMmN3Qk53NGZxVTl1bUR6cXUwY1RNdlRo?=
 =?utf-8?B?QndpWGV1cnJvQkJUVHFSdkxuWHpUNTlpWnJad0VvbHFackVDSVJ0eEhGUlJF?=
 =?utf-8?B?YWw0aC9vcWh4a1BBV3QzVzQzSVRFZnBJcjcyY2dLY2pvL3RzbDFWN3FzeEgy?=
 =?utf-8?B?NGVkMEs4NWJER1poZ3dzbzBlU2V0dGhQdXdTNnVGd3hIVktNNEZoSSs0Tmdr?=
 =?utf-8?B?U0wwKzh6VWxCN3V6TnlpSGdxZ3I4NkFUbi94ell5QnI0b3h1VE5QdmNmdXNO?=
 =?utf-8?B?SzhCSGZsWEJsNnBHdm8waFdmcTFwZ1piaFo3Q2lMTXRDamlCVm5oamFFUGsv?=
 =?utf-8?B?dndEblFGRnVxOG9WNStYMzdyYjUveEh1YlJ2NFVjdnBTOFNEOEg3Rk9QNjZE?=
 =?utf-8?B?WEw1QWNJRWpJN1Zaajd3a1RCY3JSUWU3bjZPS3Q5eUFSSTVoajl6MnVka0lF?=
 =?utf-8?B?QXU5NzZSUWFLSStCemNETkZoUTI4Ymw0M0NJazQ2czZpcjUrUTFPZVpSTFlB?=
 =?utf-8?B?TDFHeVo1b3dqOXdpUzB3UDd6bVpnbUhzalFkaXVXMnl1ZDZid1Q0ckdvdEVk?=
 =?utf-8?B?bG5IcUlENmNrc2lsTGxORUQ4MlhuSFBQZk44eGlnZkN0TkMwNGxFQmwxWUtW?=
 =?utf-8?Q?pepslVXRIpGXJtJQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0809060A0D04AA40B213DC598654CDE0@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: Qu49K1EIVeA6XqlFpnTaK8H4o6aaAo4W+Yc2Me4m50UkAleJEZSq4hVo1WZWCWLOnCfjHGzpeNvxj+a9kjg3mhl/mf5MoaVBM50I8yOpheTgaVWZfKUofxSRZmzS+Uon2zoJnoS1BXJ9b0oVg4Sxs56MJQfgyiCOIuJuDkxpUxFRLWvwPYr4rxflfYZFcD4LC/SIhCp2rbM7aMu8l2LLmKc/coFDbtgoqciE+xuoOIxIALmMMh3n1yF1j4Ia9f+xHX+tGolPBfhrX/eQocXCBjViAJGgbTg4HN0yBCnpXdOWZnbpKENxr1O3W2JcvS6EI2SmoLy9Ju9VkhMFoXPLpg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8053.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be05c68b-4ee4-4058-64c8-08df5bda21a5
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 01:07:33.5050
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HXZefN/Qsg16G+4UK2YK+c2tMlUUM5COgNYhtw62WmUrUjoAahAi6C6n5zKvJRDGV6E7Wc0FMxR3v5jKVxeIFJz2TScOtsw37IdIuqb0XXI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6289
X-OriginatorOrg: intel.com

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDEyOjQzICswODAwLCBYdSBZaWx1biB3cm90ZToNCj4gVGhl
IFREWCBtb2R1bGUgdXNlcyBQQU1UIHRvIHRyYWNrIHNvbWUgc3RhdGUgZm9yIHByaXZhdGUgcGFn
ZXMuIFRoZQ0KPiBtZW1vcnkgZm9yIHRoZSBleHRlbnNpb25zIG5lZWRzIFBBTVQgYmFja2luZyBi
ZWNhdXNlIHRoZSBURFggbW9kdWxlDQo+IHRyYW5zaXRpb25zIGl0IHRvIHByaXZhdGUgcGFnZXMg
d2hlbiBhY2NlcHRpbmcgaXQuDQo+IA0KPiBUaGUgRHluYW1pYyBQQU1UIChEUEFNVCkgZmVhdHVy
ZSBhbGxvd3Mgc2F2aW5nIG1lbW9yeSBieSBhbGxvY2F0aW5nDQo+IDRLQi1sZXZlbCBQQU1UIGR5
bmFtaWNhbGx5LiBUaGUga2VybmVsIG11c3QgaW5zdGFsbCBEUEFNVCBiZWZvcmUgYWRkaW5nDQo+
IGFueSA0S0IgcGFnZXMgdG8gdGhlIFREWCBtb2R1bGUgd2hlbiBEUEFNVCBpcyBlbmFibGVkLiBB
bHRob3VnaCB0aGUNCj4gbWVtb3J5IGZvciB0aGUgZXh0ZW5zaW9ucyBpcyB0ZW5zIG9mIG1lZ2Fi
eXRlcyBhbmQgdGhlIGtlcm5lbCBhbGxvY2F0ZXMNCj4gaXQgaW4gYSBsYXJnZSBjaHVuaywgdGhl
IFREWCBtb2R1bGUgYWNjZXB0cyBpdCBpbiB0aGUgZm9ybSBvZiBhbiBIUEENCj4gYXJyYXksIHdo
aWNoIHNwZWNpZmllcyBlYWNoIHBhZ2UgYXQgNEtCIGdyYW51bGFyaXR5LiBUaHVzLCB0aGUgbWVt
b3J5DQo+IGlzIHN1YmplY3QgdG8gdGhpcyByZXF1aXJlbWVudC4NCg0KSSB0aGluayBpdCBjb3Vs
ZCBiZSBhIGxvdCBzaW1wbGVyLiBXZSBkb24ndCBuZWVkIG11Y2ggaW5mbyBmb3IgdGhpcyBvbmUu
DQoNCj4gDQo+IEhvd2V2ZXIsIFREWCBjb250aW51ZXMgdG8gc3RydWdnbGUgd2l0aCBsYXJnZSBw
YXRjaHNldHMgdG8gZW5hYmxlIG5ldw0KPiBmZWF0dXJlcy4gRG9pbmcgRFBBTVQgbWFpbnRlbmFu
Y2UgZm9yIHRoaXMgbmV3IHR5cGUgb2YgbWVtb3J5IGZ1cnRoZXINCj4gY29tcGxpY2F0ZXMgdGhl
IGluaXRpYWwgcGF0Y2hzZXQuIEEgcGFyYWxsZWwga2VybmVsIGNoYW5nZSBbMV0gZ2l2ZXMNCj4g
dXNlcnMgdGhlIG9wdGlvbiB0byBzd2l0Y2ggRFBBTVQgb24vb2ZmLCB3aGljaCBzaW1wbGlmaWVz
IHRoZSBpbml0aWFsDQo+IHN1cHBvcnQgZm9yIFREWCBtb2R1bGUgZXh0ZW5zaW9ucyAoYW5kIG90
aGVyIHVwY29taW5nIFREWCBmZWF0dXJlcykgYnkNCj4gc3RhcnRpbmcgd2l0aG91dCBEUEFNVC4N
Cg0KV2Ugc2hvdWxkbid0IHRhbGsgYWJvdXQgdGhlIHBhcmFsbGVsIHBhdGNoZXMgaW4gdGhlIGxv
Zy4gT25jZSBhcHBsaWVkIGl0IGlzIGENCnBlcm1hbmVudCB0aGluZy4NCg0KQmVzaWRlcywgb24g
Y29uc2lkZXJhdGlvbiwgeW91ciBwYXRjaCBoZXJlIGRvZXNuJ3QgYWN0dWFsbHkgZGVwZW5kIG9u
IGl0LiBJdA0Kc2hvdWxkbid0IGNhcmUgd2h5IGRwYW10IGlzIG5vdCBlbmFibGVkLiBBIHdlaXJk
IG1vZHVsZSBjb3VsZCBleGlzdCB0aGF0DQpzdXBwb3J0cyBURFggY29ubmVjdCBidXQgbm90IERQ
QU1ULiBXZSBuZWVkIHRoZSBzd2l0Y2ggZXZlbnR1YWxseSwgYnV0IEkgdGhpbmsNCnRoaXMgc2Vy
aWVzIGNhbiBiZSBkaXNjb25uZWN0ZWQgZnJvbSBpdCBhcyBmYXIgYXMgdXBzdHJlYW1pbmcgZ29l
cy4NCg0KPiANCj4gRG9uJ3QgZW5hYmxlIGFueSBhZGQtb24gZmVhdHVyZXMgd2hlbiBEUEFNVCBp
cyBvbi4gSW4gdGhpcyBjYXNlLCB0aGUNCj4gZXh0ZW5zaW9ucyBhcmUgaW5hY3RpdmUgYW5kIHRo
ZSBtZW1vcnktYWRkaW5nIHByb2Nlc3MgcmVtYWlucw0KPiB1bnJlYWNoYWJsZSwgd2hpY2ggYXZv
aWRzIERQQU1ULW1pc3NpbmcgZXJyb3JzLg0KPiANCj4gVGhhdCBzYWlkLCBkb24ndCB3b3JyeSBh
Ym91dCBiaXNlY3RhYmlsaXR5IGJlY2F1c2UgdGhlIGV4dGVuc2lvbnMgY2FuJ3QNCj4gYmUgZW5h
YmxlZCB5ZXQgdW50aWwgc29tZSBzdWJzZXF1ZW50IGtlcm5lbCBjaGFuZ2UgZW5hYmxlcyBhIGZl
YXR1cmUNCj4gdGhhdCB1c2VzIHRoZW0uDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBYdSBZaWx1biA8
eWlsdW4ueHVAbGludXguaW50ZWwuY29tPg0KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9y
Zy9hbGwvMjAyNjExMjYwMDU0MTcuOTc2NTIzLTEtcmljay5wLmVkZ2Vjb21iZUBpbnRlbC5jb20v
wqAjIFsxXQ0KDQpDaGFuZ2UgbG9va3MgZ29vZC4gQnV0IHRoZXJlIHNob3VsZG4ndCByZWFsbHkg
YmUgbXVjaCBuZWVkZWQgdG8gZXhwbGFpbiB0aGlzDQpwYXRjaC4gSSB0aGluayB0aGUgb25seSB0
aGluZ3MgdG8ga25vdyBhcmU6DQogLSBleHRlbnNpb24gbWVtb3J5IG5lZWRzIHBhbXQgYmFja2lu
Zw0KIC0gU2tpcCBzdXBwb3J0aW5nIHRoZSBkcGFtdCBjb21ibyBmb3Igc2ltcGxpY2l0eQ0KIC0g
Tm90IGVuYWJsaW5nIGFueSBleHRlbnNpb25zIHByZXZlbnRzIG5lZWRpbmcgdG8gYWRkIGFueSBt
ZW1vcnkgZm9yIHRoZW0uDQoNCkl0IGlzIHN1ZmZpY2llbnQgdG8gdW5kZXJzdGFuZCB0aGUgY2hh
bmdlIEkgdGhpbms/IEhvdyBhYm91dCBzb21ldGhpbmcgbGlrZSB0aGlzDQpmb3IgYSBsb2cgdGhl
bjoNCg0KeDg2L3ZpcnQvdGR4OiBEb24ndCBlbmFibGUgYW55IGFkZC1vbiBmZWF0dXJlIHdoZW4g
RFBBTVQgaXMgb24NCg0KTGlrZSBvdGhlciBtZW1vcnkgaGFuZGVkIHRvIHRoZSBURFggbW9kdWxl
IGF0IHJ1bnRpbWUsIHRoZSBURFggbW9kdWxlIHRyYWNrcw0KZXh0ZW5zaW9uIG1lbW9yeSB3aXRo
IHRoZSBQQU1ULiBUaGlzIG1lYW5zIHdoZW4gRHluYW1pYyBQQU1UIChEUEFNVCkgaXMgZW5hYmxl
ZCwNCnRoZSBrZXJuZWwgY291bGQgbmVlZCB0byBwcm92aWRlIERQQU1UIGJhY2tpbmcgbWVtb3J5
IHRvIGNvdmVyIHRoZSBleHRlbnNpb24NCm1lbW9yeSBpdCBnaXZlcyB0byB0aGUgbW9kdWxlLg0K
DQpTaW1wbGlmeSB0aGUgaW5pdGlhbCBpbXBsZW1lbnRhdGlvbiBvZiBleHRlbnNpb25zIGJ5IHNr
aXBwaW5nIHRoYXQgRFBBTVQNCm1haW50ZW5hbmNlIHdvcmsuIEp1c3QgZG9uJ3QgZW5hYmxlIGFu
eSBURFggZXh0ZW5zaW9ucyB3aGVuIERQQU1UIGlzIGluIHVzZSwNCndoaWNoIGlzIGN1cnJlbnRs
eSB3aGVuZXZlciBzdXBwb3J0ZWQuIFJlbHkgb24gdGhhdCB0aGUgVERYIG1vZHVsZSB3aWxsIG5v
dA0KcmVxdWVzdCBhbnkgbWVtb3J5IGZvciBleHRlbnNpb25zIHdoZW4gbm9uZSBhcmUgY29uZmln
dXJlZCBhbmQganVzdCBmb3JjZSB0aGUNCnN1cHBvcnRlZCBsaXN0IHRvIHplcm8gaW4gdGhhdCBj
YXNlLg0KDQpEb24ndCB3b3JyeSBhYm91dCBiaXNlY3RhYmlsaXR5IGJlY2F1c2UgdGhlIGV4dGVu
c2lvbnMgY2FuJ3QNCmJlIGVuYWJsZWQgeWV0IHVudGlsIHNvbWUgc3Vic2VxdWVudCBrZXJuZWwg
Y2hhbmdlIGVuYWJsZXMgYSBmZWF0dXJlDQp0aGF0IHVzZXMgdGhlbS4NCg0KLS0tDQpQbGVhc2Ug
Y29uc2lkZXIgZWRpdHMuIEl0IHdhcyBqdXN0IGEgcXVpY2sgYXR0ZW1wdCB0byBjdXQgaXQgZG93
bi4NCg==
