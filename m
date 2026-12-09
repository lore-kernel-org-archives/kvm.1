Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829697;
	b=hoDfukizMiBvXaO8FleWevG21cG2yUGZzQYg2hIghWV/fwEmviyEouSpn7bafWhfowur
	 tNYx3RncW/B8NYk0SYGKpIAfXf0LQYGwcI41L+u7k8lwP5qxFMq40Y4AMHtxm4HK2iogn
	 b8gRjVuAanzL5Gd7n7jqFoNIwk+/p2O4LGgsKBri9WnvLZnMINWOGFuNz0GJiaDKP9Lw4
	 oYGAoOEOgt+Qvx6fJLuJpdTdOAeTUzCd7rE3Dt/kBZJtbHtTWPhcPQQkNxOvCz1vi5abH
	 +kcKd9ky3rO3BSzD624jTN1v+ypcLo487oWyoHH6oDvc+3bdQp2Ixxis1iiGQbIRJrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829697;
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
	bh=QvZkGYzuDwRjzvinhJY5/3dr9q0+N3Li9aaPCAr0fUs=;
	b=wBrwtuV0Ob2nlkWsDfpy8L9jGkQHfaOdC8PolOsmfDN9h32Mx4CaE75z7NbNuHUnfPmi
	 xGqIOwwy+Oz6aWcoiqIXBbq0WLeX4fudJWstPyxo1QuKrLMlei3ZbNWyniEy1uvp2xPvm
	 KT90KTL9qd6gubNw86JEd4pqWv7HsYauiXEotN0HCTLib10sxlv3KCPTu3Ubi/qjR7ke0
	 FsKaqqf0cWa875d45M5a6+OFz6zcUIlhs19pgttE30O3mZJLRJ4hGlEPSsNslXC6ToLrS
	 tKMQ6dj9gIvJbcrQrGhYYzVGK41LXJIQQ3uCJBTZTQQi56rsN/rv35bleuMJiVr3Bxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nLY9UfFB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E896F606A335;
	Wed,  9 Dec 2026 15:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E896F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nLY9UfFB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796829697; x=1828365697;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=QvZkGYzuDwRjzvinhJY5/3dr9q0+N3Li9aaPCAr0fUs=;
  b=nLY9UfFBXn6WSsbUKEjFZgdawe70aD8AUJdOqlSKF6f6AG/7wtd834VB
   iTi6UT9RLid8zZ4J8X//y5EB/eewy6OOFpnv5hdIxEJ/ki0SgY6vxUP9m
   mk1svG9Nhe3SD10PrgyZnePpr27AlbQd/NRSDFOhQtsgt4ZAHME+aR6El
   OicmOwyP0x2YW4GsJ/F8Ewlm8VhPUNrPubEJ9xnEpoy9Km2LJt8MmQAoZ
   EhusakQ4qxV/eLqHxyEZnGKcjJV7bQMIi7ucN13ftBcc00Mc/n026+Tkr
   6yACTBkG9pQpX0zZeWXRuLezhjPM6IL04TeILqD5mxx0m66989LRvf2yz
   A==;
X-CSE-ConnectionGUID: SAgtPQLjQhmG7U9giD4Wbg==
X-CSE-MsgGUID: gErkh4adSl25I5VtR8BicQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5743692"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5743692"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:21:36 -0800
X-CSE-ConnectionGUID: fBolzAabT5KjgqyThcUy/g==
X-CSE-MsgGUID: NNiSJ8a/RWCL819QyBAb4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15695853"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:21:35 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:21:34 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 07:21:34 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.27) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:21:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hWcRMm/uXoG9jlrlMqc0hZ/7qS26VqsglG6N6pZiIpV6DqJQxa/+L3nsOD+D/HCtpHn/MQ2b40HfOfYWv6UkTHFfYmB0SdULQO53bsrO6MP4ZAdkEdITjlcptU9NGJXG/4KOneaaKjFCteS8BZfiZnubFbYPsT+GpNqc4D3rPTsLITPaLHLyx6Dhb62r0fVtD2hTvQOfwrWsW0P9+Cr8/vspcStMOygxzqI2YJjPkBgpNpO4YSubmX1hD8g/ew+EGIN/3UBKnADuV1HZQ6sacAiilUCF7o+FgrIq2VklC1GYD2rV/qs2obl3WnRQepAN23yFPhP6uGjXRGoO2tJntg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QvZkGYzuDwRjzvinhJY5/3dr9q0+N3Li9aaPCAr0fUs=;
 b=jORow8T11fYvOTHChVT9qU4iY9P+WamCYyJ7U5ONuwEaIT001tzfcz2yZfCMqPplnMAJ7s+PZm7tAHQs8m5i0ltc2OFE2bYeOmDSvFQYzBVkIvu+9aC8kbSGQxplnnD4j+hakLjJvXdqzBXEUlMgc/BQNkZ2GMZh4A/lpg8lHEeJuLGd3BFyuRgpMFq5yZLYqHHuaf7JdeDXKbIlMnqkURKd9XfwjE7YAgyB39Pw5EiVMXgBxNpiDQh62PUMeZUj+J7DD6lZ5G2N7qp4u1N9ZnvBJH6qvDy/1yYyBDxZ/u7/ZYIrhTTh+199ih0oKvzoms19QktEqqa4dHV2dmetmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS0PR11MB8161.namprd11.prod.outlook.com
 (2603:10b6:8:164::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:21:29 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:21:25 +0000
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
Subject: Re: [PATCH v3 3/8] KVM: TDX: Require at least one quoting session and
 thread per CPU
Thread-Topic: [PATCH v3 3/8] KVM: TDX: Require at least one quoting session
 and thread per CPU
Thread-Index: AQHdhBxVDfSYhu6PDU278yZ2XBsxPrdU2a2A
Date: Wed, 9 Dec 2026 15:21:25 +0000
Message-ID: <2ce9baabb7f02dca9ed10e728b7dd7ca1e070021.camel@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
	 <20261204182022.324230-4-peter.fang@intel.com>
In-Reply-To: <20261204182022.324230-4-peter.fang@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS0PR11MB8161:EE_
x-ms-office365-filtering-correlation-id: 076a5a9e-31a0-4d73-2aa1-08df560816e9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|38070700021|10067099003|261022113327099003|261028144727099003|261102123227099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|56012099006|11063799006|4143699003|5023799004;
x-microsoft-antispam-message-info: 1wrMvekQj1OGhsqWRVSnwHh7mcr6eM9DnJsJdyTn8+5F0bkn0FZepbp6qljIIVac7uZ8ihBI6/v438DMEqo6Oh8z0LSRW6fi/1MeAplKypse1KCoFAAp5pHNKuf4cmXYQP0x37XjBqPRqQfxzUcFGbKkFCdGb9qTKKEHmvzk9or/qrtsHE1hVvsaIav3hHLAmQG5vY1erBsD6upBOKCaIdXg4JPOFOfT5+tKP5xkEi19zgCs0Sh6ZdWaGgrNaJc8yukG1fund4JFkm4Ntqn4I54Hrwolk4jzf3rBK8MI+w4gvT6/FnIRCV39wir9FFJxHm7u9ZcsPq9UNQ05rQSeHgJlgDhL3bSYMtbIQKpKf6jgXSaYWC4GxdqghA5sUs+4pV5niTHwniihl10bvyDW0Pml3Mngm1jC9Nw9iG6nIi3AMOvzoEQrZR5eqVFSZTu95E16F0Fk2swPk1+7FWOMyg2IWf45xpyCW5jzpflny1rm+lQi8GW2YNqpJtaaJBJiSOrBJXS1cNgcozKOkSdDdt4zim6ewtNbug8M4CSSfGsL6OpT/vQaVN913d3oSPGKO9ScWREdFUEpeqKNY+CVRxYBeTSZG8MxRtHevlYRNAA8P8M1mkISCSpNlcqmKQDeA8mC/BGmSlXVEHFVgPtmtcWWEn8q5mYrl06vktewg8gBlqgUfW1tkNrlKdgzE2EfUc0a4qbfjDv2HWaejH1xSiPIUL3rELtBtuhZgg30yso=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261022113327099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(56012099006)(11063799006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Mno5WkNrWUF2cHpEa3lQZ1FhV2pYVkRPcEd3UExqSWpNNjVZUTd0MjlDU0NM?=
 =?utf-8?B?VUhoN1QyRFRZZmtYaGs1MXYveVVKZWNTOUFiTVBmN1MvbEgwZlIwRDh5UE15?=
 =?utf-8?B?bTdtekFUejh3RzVjYU9Nc2QvalVsNitEeWUrVkRNbnVZZURQWXdtNnJnWTJF?=
 =?utf-8?B?M2poUFQrOGxhVDN3ODN2RTBwYXJIaXFlUjJvMlo5Nktxbm5VenVYMFo0a3l0?=
 =?utf-8?B?dUZxLzFwejNhaW02WDRrcTlSd2FQTm4ySC90WGxTL3dkWUxFTEU2REk0Q3NS?=
 =?utf-8?B?UVM3L1VFRE8vT1ZWTHB2azJsZDFzV2E3eGhPaFZXOW9sZWE3SVB2akJUb1JK?=
 =?utf-8?B?b1NkTVlLSzlvdkRnRW1IdU5VSVNDZlk2dXJ3OFY3ZE0yUFpOZm0wSlVpbU9a?=
 =?utf-8?B?cjcvMFAyY3RnWTVDRU1pVWRSU0FMTEE0bmUxdVdrUCt5RnJNODFWdUkrM3Ft?=
 =?utf-8?B?dEtVaHBEZk0rNTdYcmoxRHphNXhRVW9NLzVLU0hjMnhlNnJkd1NWczEwZm5r?=
 =?utf-8?B?Mm5FVWxWZW5pT3VYNVArcXZzZTJULzVVRVEzV0tiVkNQK3RGMHI1bGdFQ1VP?=
 =?utf-8?B?MFRwWmE2WFQ3aXZ0R0ZKWHNYbEx2TWpRejlVQStMUWtWRHM1NkJZY01ZekZK?=
 =?utf-8?B?bWN6YWxzRFBXcjBtSlF4Q3pZM2FobUZndGQ4aTVPaTdTd0ZZdDdBbUFCZW91?=
 =?utf-8?B?REdjbDNLTHhKNzhobStOK0thazBMWk9iWXo2Q1kxaUNKMDc1WHE3akttN1Rt?=
 =?utf-8?B?RkUrakxqZlA5bHBqVHVLS1IyVXNKWEZUNWYxZFhEb243aExzc1YrMTl3czRi?=
 =?utf-8?B?Uit0U2RnSkhZamhlUzJoQmVYZVJ6V3hzUjU4VHdSdlFWUHBEbldOdDF5dDFu?=
 =?utf-8?B?TVdMajhPRk9Gcm9XTTM3dXFPNGcxZ0luZHFvaFIrUDYzbVM4aVNaMEovbngx?=
 =?utf-8?B?bVRNUG4rb1IyUmxIaU9tZ1gzNmhHbjMwb2ZJbFJFVjk4Yk1YTVM3WEgxZC9u?=
 =?utf-8?B?TkdTbGNmREVNeGhOK1NzMnQ1WEhTbVdWSi83b1FkZ1dFTnE3TkJWN0VJRXh0?=
 =?utf-8?B?M3lQdVUzWlZHU0hHWU1QSmRzTUZPdENFeFc3YzgrdGM3TGdSVHBGOHBGSVJk?=
 =?utf-8?B?Z3BmeFVUR0UrYTdsaVV0SldMY0p2WTc3Zm4vR1NYRTMvU0h4OEpTSE1kTVpj?=
 =?utf-8?B?alllRWVWRnZFZ0tTNXd0M2ZObEtVV0FRWVZaalRrdFpkQ01ZM0UyOVhsVnR6?=
 =?utf-8?B?YXFxV0J2ZE1vTyttdk92QUFOVG5mN29YRGdnODhENmp2b3VvS2h0WEhEWmZF?=
 =?utf-8?B?NVZvL0h3eTR5eTNOL2RsbkdhcVJxUkhtWGtqQmxUMU9TMzZQSjdwdVNMRzIx?=
 =?utf-8?B?cjVndDZkd0J6Wlc5QlE1d24yQmpXQzNBZFFXU1I5SmVDV3drMWtvRW1CZC9w?=
 =?utf-8?B?SnFyY2ZZRStoNEVTNldlUnl6cUI2LzJxb3RLUXBVOFVIa3Q2eW5BZTBKS2lC?=
 =?utf-8?B?eVNNcWN0VHBkRXoyNU9NQXhxYWtzVUxSS3dPOFRIaTYwbUR2M3luNE1tdmEz?=
 =?utf-8?B?WVd0bHg5cFFTMzRZTUtROWJxcWNsdVpmalk5cjA1Z3RkcXQxTm9hZlhvTVp3?=
 =?utf-8?B?YStKaEpIZjBQZE1iOTJmS094V1UyNXVjK2dqbUEwamMxd0cxNlJjdmJUUGVp?=
 =?utf-8?B?Y3NvRnExWTJvTGVCdS96KytYNlZaK0k4angxTmJmZDZNazNMbzRsZ3lsNzBV?=
 =?utf-8?B?NUxEZ01tVFJYNTQ5ejhpZXpka3lveDBBQ1prZFN5M2d1Sy9wenAzS2hiWDlX?=
 =?utf-8?B?aUMwQ3VFYXQzMnVHRjlaVWNjVFhyT0hsWXJCemZEN2VVUUsxaFE3ZnFPd0N0?=
 =?utf-8?B?N0JnT3FvL2VaVGxPdEV0WEowTnRWdkYxb3M0ZDZ0aHVtT2w1Slo1cEVGeUhh?=
 =?utf-8?B?NWwvT0RMMW5BMTJiVmpSNDdLWHA5YkFXU3VCRHZMeGZhUUV0eC9XSHY0Nncw?=
 =?utf-8?B?Sk9mSTlGZXdtTHpiam5PVGcwcmE4WHgvMGsraGRrMFRpeTZJSlRyQU5pZHR0?=
 =?utf-8?B?QkMrbHJOdjBrVVZEZjUwcjc0KzI2MWJJV2lYd29EKzAxVnNhS29wV2I2cGFu?=
 =?utf-8?B?ejdRaUdRUzdKWHA2OEovOHpXVUMvZFFGZm91dTJhUXEwbGU0UzUyM1NzcXZy?=
 =?utf-8?B?TFhGamg2Qml6YWlFd21GbWtIa083NEZ0ekp3UlZSazB2TFhZMDlJcEp1VUNE?=
 =?utf-8?B?Y2dRWVUvRDJQTlNpVnVad1NNb1o5WHQ3UzRMVzluUVVLWHhWc2JxTWlPU2Js?=
 =?utf-8?B?emtQQldvZ3M3MVZxNmpYZ0RBbi9mTVhFWFNGcTBTUUtMZ1hQWHMvT2xrdVZa?=
 =?utf-8?Q?/rzVEWzlUaS6pr7U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CB2E42A57CE8AC4AB7C015C1BE62CF68@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: KyMAPu0/vEZEnRlDHBjIXbdGA9nLvkhQMUuoT8Zn5Roe3QGnCF19grwq5pnWhjWVF6OohxtsT4V62/lyqJZf5OC1dwFJeaLFgNTE9Vmg3hPYhjF6MHrADWt1iulpfe23/6124ByXVxLfxROfVBvkCaTO3MYFqML5tAs7p5wHSrasGwTcs+E0b6b88gYkWZxDKe4MDo990EQ19sk4kvjQXcH6A+oR2V0+ZWFScxUN2wVTEfCJiCCsTS6T+Jd2hI1Rd6zcaiF4TOY1u2vGiqCDukKb+vhemMDmLM2QPLyWdBEIQNV/E95AXj1RtgW8p2EZijOZWykVJ8w8NKmCt035fw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 076a5a9e-31a0-4d73-2aa1-08df560816e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 15:21:25.3773
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rwjY/6RMAUPTflqAUrhnSuTzA49GOl5GZk4+EcjWQAKXHPy2QGro39NKKE0JlGT3mvFb3eoXRDXs9wr+gkriQlcD7ViO5icEsgPK+Cjjuvc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8161
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDEwOjE4IC0wODAwLCBQZXRlciBGYW5nIHdyb3RlOg0KPiAr
CS8qDQo+ICsJICogS1ZNIG9ubHkgYWxsb3dzIG9uZSBxdW90aW5nIHNlc3Npb24gcGVyIFRELiBN
YWtlIHN1cmUgYSBmcmVlDQo+IHNlc3Npb24NCj4gKwkgKiBpcyBhbHdheXMgYXZhaWxhYmxlIGFz
IGxvbmcgYXMgdGhlcmUgaXMgbm8gb3ZlcnN1YnNjcmlwdGlvbiBvZg0KPiBURHMsDQo+ICsJICog
aS5lLiBubyBtb3JlIFREcyB0aGFuIGxvZ2ljYWwgQ1BVcywgYW5kIHRoYXQgYSBxdW90aW5nIHRo
cmVhZCBjYW4NCj4gKwkgKiBhbHdheXMgYmUgc2NoZWR1bGVkIG9uIGFueSBsb2dpY2FsIENQVS4N
Cj4gKwkgKi8NCj4gKwlpZiAodGR4X3F1b3RpbmdfZW5hYmxlZCgmcXVvdGluZ19tYXhfc2l6ZSwg
JnF1b3Rpbmdfc2Vzc2lvbnMsDQo+ICsJCQkJJnF1b3RpbmdfdGhyZWFkcykpIHsNCj4gKwkJaWYg
KHF1b3Rpbmdfc2Vzc2lvbnMgPCBudW1fcHJlc2VudF9jcHVzKCkpIHsNCj4gKwkJCXByX2Vycigi
RGlzYWJsZSBURFg6IFFVT1RJTkdfTlVNX1NFU1NJT05TICgldSkNCj4gc21hbGxlciB0aGFuIG51
bWJlciBvZiBsb2dpY2FsIENQVXMgKCV1KS5cbiIsDQo+ICsJCQnCoMKgwqDCoMKgwqAgcXVvdGlu
Z19zZXNzaW9ucywgbnVtX3ByZXNlbnRfY3B1cygpKTsNCj4gKwkJCXJldHVybiAtRUlOVkFMOw0K
PiArCQl9DQo+ICsJCWlmIChxdW90aW5nX3RocmVhZHMgPCBudW1fcHJlc2VudF9jcHVzKCkpIHsN
Cj4gKwkJCXByX2VycigiRGlzYWJsZSBURFg6IFFVT1RJTkdfTlVNX1RIUkVBRFMgKCV1KSBzbWFs
bGVyDQo+IHRoYW4gbnVtYmVyIG9mIGxvZ2ljYWwgQ1BVcyAoJXUpLlxuIiwNCj4gKwkJCcKgwqDC
oMKgwqDCoCBxdW90aW5nX3RocmVhZHMsIG51bV9wcmVzZW50X2NwdXMoKSk7DQo+ICsJCQlyZXR1
cm4gLUVJTlZBTDsNCj4gKwkJfQ0KPiArCX0NCj4gKw0KDQpUaGlzIHN0cmlrZXMgbWUgYXMgdHJ5
aW5nIHRvIHZhbGlkYXRlIHRoZSBURFggbW9kdWxlLiBGcm9tIHNvbWUgb2ZmbGluZSBjaGF0dGlu
Zw0Kd2l0aCBQZXRlciwgaWYgdGhlIFREWCBtb2R1bGUgZG9lcyBub3Qgc3VwcG9ydCB0aGUgbnVt
YmVyIG9mIHRocmVhZHMgTGludXgNCnJlcXVpcmVzLCBub3RoaW5nIGJhZCB3aWxsIGhhcHBlbi4g
VXNlcnNwYWNlIHdpbGwgZ2V0IGEgYnVzeSBlcnJvci4gU28gaG93IGFib3V0DQp3ZSBqdXN0IGNh
bGwgdGhlIGxpbWl0ZWQgc3VwcG9ydCBtb2R1bGVzIHRoaXMgaXMgd29ycnlpbmcgYWJvdXQgYXMg
YnVnZ3kgYW5kDQp0aGVuIGRyb3AgdGhpcyBwYXRjaC4NCg==
