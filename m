Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796333146;
	b=KEVNKZgP+IjTu+DdpiSkfDVuobYSz5Cl0jsUttMZQm3D7b6Hm2/b84AUDX3bAX+oB763
	 lcZ0zVKvqN9dP7GWUzCmzHA60RzvWK38d1vtUKvjmNo2Q0/DOsYLJyB741J3Sh8f3vcCP
	 KxGbIymtcfMrRV0t4ZSOKEnpPe3amZeHbK5hmSNDP5emhyqrb9CA4knUaY30Djo2tM4ig
	 n05BTTKykifkNTwa/xg79PvbvCwLqu2oaJb9XqD9avmtZN/wnugNEWhs6CVvUtP/rKzn1
	 rvu7t/gkEYBW0UHcVvCQj0xx6rfsT4dlkmcl7fwDnNNN15r87hmpazmxXfqMkNoS6kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333146;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:To:CC:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=nhXNmTBk9Q/w3D2tACqCKQZB8jriMBBhxDCDOW8JoRw=;
	b=iy0Ej7JNu2bG7Rx2As01VZL8iPLBtaboN0VC8gW4zMbz4obXbmWfYiYec2tnF80d16TO
	 zRN5zO0aTfugtR/bBbf5FrygcHbybMbeQQjO7ukn2Q5EH1S2mr+j5bYvbiFq2v6LMr5Xq
	 GpnLkqrc/8OHpldwkIsTxeRfE8IfbvSWSMCSiVDrEOUWf3zcvvo8y0AW1Ztdv31SkbMlw
	 krH0L5r7MkY+1dUMkliJigI3z4Bj+gz4OrOulD5fNQgg2w5B6oSZ3uPRFCXFITQOzKuMr
	 wCo8LqsYGhuJct8OMgaY57/NSoDQhEPLojLL17F3C7AyvyRA8/e4BD5V9eTdHZUA7uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3y+dzDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AAC606A322;
	Thu,  3 Dec 2026 21:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3y+dzDv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796333145; x=1827869145;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=nhXNmTBk9Q/w3D2tACqCKQZB8jriMBBhxDCDOW8JoRw=;
  b=a3y+dzDvF4wgv0AQHP8qZB6rXYyXCeN7LjcIEge6FwqkM7AJF9QJn2h8
   gvju42dRij299hJpFndYOuLu8bFLBNZV/HVmN4tkF4vI1WtEMeHoHTMuV
   CLbh9rzjbKW475QNHNDmzEnJ/OOnhpXiGKnLukBIpADsxKz6S3yqyjPVr
   7x6eoqzdzoTrbss2apd2XaueUE1OqXErOiEPtmUn3jH0UkrevdyFDlQoE
   KXUlzJww4pbh5KTiJHGLQ9/7lKBGkJpAgAUHPXYE58gh5uWo7BSzaTLa+
   w0xet1O2Ab29iQKk7c0OO/y7a0YTTTEitCkLSWZUvQuma8xf8mmAcP5vW
   w==;
X-CSE-ConnectionGUID: lf39PST4Rd2g52ReTCxQOA==
X-CSE-MsgGUID: LrUiJ3icQjSV1b0TjmDqbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5316177"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5316177"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:25:45 -0800
X-CSE-ConnectionGUID: hJxpM9GPQaKITQL+PH8Zew==
X-CSE-MsgGUID: QZdHoW0DSNSW4PFRCNCLyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13821036"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:25:44 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:25:43 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:25:43 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:25:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A8e0MaAAMDx7NsZNLXyF4pbUvic8VEmcH58MnHnJPMqnMGyriFZPZZRlGfFVfu0C1BgIXXUqO1uh8I9OrgxDHNsFda6il33XYIiEAhOoHe6u3+EzfyR6T9p5JLrVPNsPOF9vnduFHVlaQU9ot0cBZpXVBJ4gUyoeoR/RW+aOubaxf6L95n41J7wk6e1zqyg/NUm7bMd2qvbw+oL2LNiP/1HPeCXzabl0jSLtaVrvjoMFp4zTk8xySf+0GMcfc4o6Ics745TNd6F0CW8+EA8nK0/ggEK0DX9+NRHWj0fejJOls3lYBUNQ1Vii9Gnnm0lcwLSHyVde6dbkhYm9p0sz+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nhXNmTBk9Q/w3D2tACqCKQZB8jriMBBhxDCDOW8JoRw=;
 b=tV9vyGLYBu5lQMQ4czZ+VM7YT65XHGRtLi+zVnCIlFURGNhktPV1s1vkPkvmW1RwimPhKnRfxepF7BUzBohF/KDrbqNLO1iDKcIPOJkdZZYTUOD/702vLyULkpYUvekI2tRLsykEdp33pCBf9B3Xqzooahk1YDErlhwpvApS9p6LO+j8dy4NTtTV1/YOijzikOPExIerupPmpNstiLzwMuKO++YhauOIqCYrQi+npRJsOkyMcrcRKLvGgEgCihmaRBphAPharxC8xlyg5jw1FZS5Y6RaxNZpSXFwfusDlvr/Dta3pI+EAmcQvMmuFKKkT4XO/cC7o+eaocjdi4kegQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by CY8PR11MB7035.namprd11.prod.outlook.com (2603:10b6:930:51::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:25:38 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:25:36 +0000
Message-ID: <5ae2e04d-e8f1-4c8c-ae15-c11e57c4c2dc@intel.com>
Date: Thu, 3 Dec 2026 13:25:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] KVM: VMX: Support the secondary VM-exit controls
Content-Language: en-US
To: <kvm@vger.kernel.org>
CC: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, "Chang S . Bae" <chang.seok.bae@intel.com>,
	"Zhao Liu" <zhao1.liu@intel.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, Vitaly Kuznetsov <vkuznets@redhat.com>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
 <20261203065149.2952509-2-sohil.mehta@intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <20261203065149.2952509-2-sohil.mehta@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0296.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::31) To CY8PR11MB7846.namprd11.prod.outlook.com
 (2603:10b6:930:79::14)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|CY8PR11MB7035:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ed63b40-7501-4e33-5e19-08df5183f866
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|7416014|376014|23010399003|10067099003|56012099006|11063799006|261021123027099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 4NeFc0DBy+9ZsSLMAQDk4b8Bwe1LMwJvy/1PMMmGBAm9Y4gpDOVArbYqXZrGe++8mU/WbJ+vgomKANfXXa1rStEP1rQqrkU3FunHZU1dZ/BoY0m2ZlEEU8Og4xQQkoQy61h34Ba+ltD07KRQKdjsXfy0Be66nEt2GGGtKTn1Mt30cC5tuCko4MewsoWS6GNiPs2aENE/xpS1ahS45bxtRJnAmJGEiL98qjb9ihGNf7MG5f8Fe6v/ixmY98T0GiLYRJ0bgJRcUxg7uxl7A36PEkSwatDnIGXzOTpQ76m3IIbfWdX838lYc6DLJuZZBps9VF4YuT/OErBZUqWmPTE4v6sWn85GQvPZhi84LL0Kb5wPr5/wP8vX/VxAWSmYJrqC3r8n38U6WoXJlDQirvkxZEwc41ARdWWnN42RcBUUGWx6AfKYZjVNqR4SfGRVVcWoJSb5Zt+HPtVF4lJcN3iW+rNv5mmfyGYR1vcuQHFsoTeYo+ULsfRTUXM886WayRBbmhMi1PVL4hStc/RDGFo8/iO9UmIfuKbyIyEC8yKcAJH+wqaVGKpaiY9efMyvjwzNtrkR3E0F+Gp248+GmG8/gSy2RbrrxdpifgbLmF8v1UhwvpLs1wWGozRACVSDssjD
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1cySWg3aE9ZVHorQ0kvNCtYYTJEMnh0TlNSQTdjVWJ6aWk3Njd0T2NYbDhm?=
 =?utf-8?B?MWZ2OEhtdUdOa0EvTStOV3hnSmJNTDE0NTdibHdYWlVFQ0FtaGVjQTd2Q3VS?=
 =?utf-8?B?Zk8zSlczeHJPcmFENWxXZlBoV1dWRWVpeW1YeXE0UzYvakE0ckFLdUI2MnV2?=
 =?utf-8?B?Um5MeDZ1STVxbmJtM3l3Y2s2UEthRVY5RDZxYm10VWwwblpKQ3cwOFRmY3Vr?=
 =?utf-8?B?NlQreXo5dko0RENMUmI5UmJjRnN1VlRKSHNHS29saDB5VUREdThPMlROaDF2?=
 =?utf-8?B?L3kyYXlWSHFvYmNncDU0S0hwNHNvcUxXSDhDLzFXTVA1VmdTSVQ1ZFphNU1Z?=
 =?utf-8?B?dHhxWHIxZUdzbldTZ2d5SnozeldSMjdhUWRqM2RHcE52VDZ4dU5MK2RRd0Vv?=
 =?utf-8?B?T0xRanJYOUExanNtWVhxeVB6eVg1bWp6UGFMci9DcWV4bmlkaEJacjhMenhR?=
 =?utf-8?B?TWlPaHcySVlGZmI5akxJQU03cDRKQlFNQkpoWndYVWhDMEhqaWtxNGRwcldT?=
 =?utf-8?B?VytaU011ZFhJendib3J4TjBKTVRwak55KzJDcVJodXkraXJzS2g0d3BPcHBK?=
 =?utf-8?B?dWQrNExDMjlkUERkb2tJYXphdStOS0JhY1hQWW1BN1NQUjhaME1qVWM4eXFM?=
 =?utf-8?B?MTRib3E0MVdmNW9paSsyZnpXeW0ySXB0dzJkdjJNeHVqMmJCTUxxVis4VTNY?=
 =?utf-8?B?TXhpYW1sTTdZTkJjZFN0RjlVQjExcDBvYWxQQXFIQ2NEOGVnOVlGUldjWFZX?=
 =?utf-8?B?Nk1CMnNVS2F2SGg1eFpiN0MydkVFNlJ1WWdDZFFLbFBDblQ5WmVDK05nV1NH?=
 =?utf-8?B?cVRhbnNKWGFpKzROWjB5Q25sVkVEdUtGN0pqTFIrelpzZ3djSVpIWjJrdnpK?=
 =?utf-8?B?ay9NaDNDZWJ0SlpMWTdxVEY4Q1Zwb0V3Tml4ZlRCaFlSb21JRTVyUFFiMTNX?=
 =?utf-8?B?UlB6Y21qTEJOdU9kRHFPUlk3RDN0WFRwd3BZaVpDbzlwYXd5QVJWcXNSMnJF?=
 =?utf-8?B?TDBHNFhVcUlaOEZyZE1tZEFZLzJSckdQNzNtN3NpL0RlMDdQcmE4Z3FoSnBi?=
 =?utf-8?B?bmRoczRVc255azJaUmo3OFlxMEd6K2lwTkNuTklXMm5mRmxxUmNFd3hFVkt6?=
 =?utf-8?B?QWdZdG8yakRKaU8rZnVDM0FBTElUUEVCU3B6QjRJOHk1ZGxveHNycmV2bHNZ?=
 =?utf-8?B?Qk1vZ1BWczFNdGN2SG1TUGY0dlRCbnlGMi9oRDJwRFVtNFN4MnZGNDV0eUtt?=
 =?utf-8?B?a0w3SXZVZi9PYXUzaklwUWF5QXhiOGpUdExZUXk3V3FuNHRlSDVvMDVmait5?=
 =?utf-8?B?bmlCM3ZmUHFrTTFyUGpyc3dxNHRpdzNDVWFSQnZ6cVdYRVBpakVEYW1nWEtt?=
 =?utf-8?B?d24vcnRjNzBPeFoxQkM1bHBGZ2NSeG1KL082QkEzM09XcVE3bUlXUEtaMmhS?=
 =?utf-8?B?dnRPaVhoUkZwNjlTMW5nMGxKYVhxU1p3Z09NWGZoRWdyVURrSDlJMWVZUko2?=
 =?utf-8?B?TURwMm5tQmVaeld4dUlCRlNzb0tjNWdqanlzNnF2WEpmRm40NExndXRYaWRh?=
 =?utf-8?B?Tzc0c3Vld0tYdDZQek5KRmxqM0tURUdTR3V6S29EZGszb05OdllCQ2p6UDNj?=
 =?utf-8?B?am1mbHo0VTRJRnZJeXRnclAwcTdNYkxlZ00wbk9sdm1nc0s1cngrM3p5aTJm?=
 =?utf-8?B?Wi9INjhraUlReWw5Tm1wa2IrRnRjckd5MzZTU05haHVyb1QvM29mWWgxVzlF?=
 =?utf-8?B?T0ZrOEJwdWlOdjV4Z01wYnRtdmRpeWFaWVUwWmpiaVM3UCt4Y0w2dW15OGNT?=
 =?utf-8?B?NDNadkNhUVB5WDNXSFVVY21CaGpkZUV4dDhGcEUyQVdORXlIc0pTNDh1VlBQ?=
 =?utf-8?B?UFpyOUpVU0VGeUhUUlpwTjBsYlZnNG9rRVNPNlRSM1JMRmRHeDBtL2dwMnBJ?=
 =?utf-8?B?NDVNek5yYnRoWFdlTG1PK0JaY2Mrd0pTcENZRU4wbVZ4N0tySnRGRTUxeDEw?=
 =?utf-8?B?a2JxYnUrWlExR1hVL0xpK2RGV3dBTG5QVzBFbStlS0dRUXBnMEFMcThtY1Qr?=
 =?utf-8?B?dE54NXNHVGM5ZjNsc3JFMFJySGN0YjMzcnpoby8wM2Nlb3ZheU5nTGttYTJp?=
 =?utf-8?B?M3hvWWRmNCtuVEpXTzlESXlZVlRmK3Y5T3BxNVoyOXRNWmpJdmwrMHpHWHRL?=
 =?utf-8?B?OTlVbDlhSlVmT1U2QmtiOE5zNlRXT3Q1eFgxNUp1bVVTRGY5akpXVHN1bGFR?=
 =?utf-8?B?KzBkaENVOTA2dGhMM3NlYzNhdnN0RTVtNVdDRkx4a0RCZWQ1bUkrckxEVWhZ?=
 =?utf-8?B?L3RTSklVSFUzalV4b1U2S2dqOEt4MU5INFpQcm1ldUJFd3Y2RFdGdz09?=
X-Exchange-RoutingPolicyChecked: eFE9o2YBWLFWctxZM1ucjv5Zs/NyGsn/B2pjRNpAQx3RXDEHotKbcXXJfALLL22JNu8IN8ULwALUhK+SaVjtS3fShfs7DRFEPUHT33bWyMMwWgD1xRHLN9w2sYkEj6PhcgOOGwbm9NiLj0vITQ30zY7f+/hoOGnaOjorbtidlcawjD8aBXThe8TzcZq3DPk8VDOpYkey4KcF/N67Li/00t7AymIsRdRMMAPI23cJM1u7c/RYcTv0ba/6JWNkeRXb4Bit5RilgQWCUyqAtAQTFW672uzrLP5z9gq5zo6+F+i99YSaGw19xhsxUl4Y3SjZsOrwBHdof9jjffp6ri/PTg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ed63b40-7501-4e33-5e19-08df5183f866
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:25:36.1263
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NIcApK18PH6UwM4mzpOl7JCWsZXY6TihcZfqSBw54MGPd8CBK+ffqOMd7qUvAC4n414HjQxKuLO1s4mRuxwTTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7035
X-OriginatorOrg: intel.com

+Vitaly

>  arch/x86/include/asm/msr-index.h |  1 +
>  arch/x86/include/asm/vmx.h       |  3 +++
>  arch/x86/kvm/vmx/capabilities.h  |  6 ++++++
>  arch/x86/kvm/vmx/nested.c        |  3 +++
>  arch/x86/kvm/vmx/vmcs.h          |  1 +
>  arch/x86/kvm/vmx/vmx.c           | 25 +++++++++++++++++++++++++
>  arch/x86/kvm/vmx/vmx.h           |  7 ++++++-
>  7 files changed, 45 insertions(+), 1 deletion(-)
> 


Sashiko identified a sanitization item in kvm/vmx/ related to Hyper-V's
eVMCS.

https://lore.kernel.org/all/sashiko-outbox-247271@kernel.org/

The change is just two additional lines and avoids a future pitfall. So,
I plan to add the below diff to this patch. I don't think this warrants
a separate patch, especially since vmexit_2nd_ctrl is defined here.
Please let me know if anyone prefers otherwise.

Changelog update:

Like the tertiary controls, clear the secondary VM-exit controls when
KVM is running on Hyper-V, as eVMCS has no field for them.


diff --git a/arch/x86/kvm/vmx/hyperv_evmcs.h
b/arch/x86/kvm/vmx/hyperv_evmcs.h
index 052b62b8ed8e..99a4be8a2a40 100644
--- a/arch/x86/kvm/vmx/hyperv_evmcs.h
+++ b/arch/x86/kvm/vmx/hyperv_evmcs.h
@@ -106,6 +106,8 @@
 	 VM_EXIT_PT_CONCEAL_PIP |					\
 	 VM_EXIT_CLEAR_IA32_RTIT_CTL)

+#define EVMCS1_SUPPORTED_VMEXIT_2ND_CTRL (0ULL)
+
 #define EVMCS1_SUPPORTED_VMENTRY_CTRL					\
 	(VM_ENTRY_ALWAYSON_WITHOUT_TRUE_MSR |				\
 	 VM_ENTRY_LOAD_DEBUG_CONTROLS |					\
diff --git a/arch/x86/kvm/vmx/vmx_onhyperv.c
b/arch/x86/kvm/vmx/vmx_onhyperv.c
index b9a8b91166d0..56afb372e50d 100644
--- a/arch/x86/kvm/vmx/vmx_onhyperv.c
+++ b/arch/x86/kvm/vmx/vmx_onhyperv.c
@@ -33,4 +33,5 @@ void evmcs_sanitize_exec_ctrls(struct vmcs_config
*vmcs_conf)
 	evmcs_check_vmcs_conf(cpu_based_3rd_exec_ctrl, 3RDEXEC);
 	evmcs_check_vmcs_conf(vmentry_ctrl, VMENTRY_CTRL);
 	evmcs_check_vmcs_conf(vmexit_ctrl, VMEXIT_CTRL);
+	evmcs_check_vmcs_conf(vmexit_2nd_ctrl, VMEXIT_2ND_CTRL);
 }
