Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796083379;
	b=bCA6NJPMqxO2CUHj/t8D8pgcLTaMF/oQUCI9Inq2VTymhbik5g7xSJ7bqkmwNf19KUU/
	 deuGI3XcYRh+qY31m8ukTLAy77fxVysLLORSZ7V3nhR1QQTfe3rdBEDnPXpROqX4zwKrL
	 zh3Bdyt4hfoCUiYSRz4S0IxTgqN0ktZDfuuvYtdnJgs95c6ZN+nHuYcpl0leF6suG9giC
	 TqKPrUc/OmkyenaXMHnB2Z+16o3LOL5iINmvBlKasAWS9nGQ3ZaYEW/mc0AFocMTHJwqg
	 pSpqgtqjDvozUFTdLX/YhawNVvDSddJ/B/m5lo27wEvT3uRJ4oGdufnBZMGXPT0zB5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083379;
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
	bh=U4QoVkUiY57mhDjofnPq98pLCAyfuMa+xW0yJTuLBMs=;
	b=zxr0CQTE/w0/cdg+A1z4C4clhPVV18foukqF1LJz9W9kd38OZNojIJdYSDSTZzKZiglf
	 q3ju1RwTw40JcuyizCB1c610ymBCVBXALk6oRNUAcwRkKQPMjNTkdQ417FtZlT6x66x6a
	 dC373a9fhsbi8JfjfoHkHRXjoKgfPV5/SRpqmv0xX9riRsHooEy5hFpO24OCcHyus4ebe
	 32xV4Y8r9HHVuX8FQH07nMGzWmy2Iqykfm7zwm7meH3/zZeMatU5AFVMhDHUwMIaBks8r
	 EZUVeIBedGGBvAyOSoVZOP0dgAZxJjQ/4LIFlIr7Tl2y2IkP0it9eh5HifJuf/ym9YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S95PpJ08;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24292606A320;
	Tue,  1 Dec 2026 00:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24292606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S95PpJ08
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796083379; x=1827619379;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=U4QoVkUiY57mhDjofnPq98pLCAyfuMa+xW0yJTuLBMs=;
  b=S95PpJ08iDPE3jpxtyI9UTZ1nkp+D8xPROsO9bLBKGAuiXLE/O/HdlTO
   NZHj2GJ8Ehs+D1bvw29sZdUQJQQcSiyaLPS8HfNudgDZdZLSA38Wi/wfZ
   rVdEFpLrOFiSxP5f18o5Ta0sMA1BhbUZyBQgR/dJSM4GwZSJvfi1/KQHV
   UE3HYKhRGkL9VhsluzniLyD4TyD50lV27aywIB2sNJt6ajJnrCT+DBe+t
   4ybn3qKNKKNvR8NSqqFPPAg722AVWI6CDW12o2cp2jd4pg5CUj44wLumX
   JFeQfP/LSKkTdvGjG0GAaZQj4T11uqRL5jtSxw/sEfzV+6WdTNVWvFL/g
   w==;
X-CSE-ConnectionGUID: wOR9Rs0kTe+HjyLjy09KUw==
X-CSE-MsgGUID: nhVSVorKRnmzK1I0DESIQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4937785"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4937785"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:02:59 -0800
X-CSE-ConnectionGUID: aKZpvL6FToSZiLO8V4xK3w==
X-CSE-MsgGUID: IGNWO6dMT2ipdfp1Vp4T7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13077217"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:02:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 16:02:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 16:02:57 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.13) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 16:02:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J8LDT5l2j6v2X/X/dyKn/9BMl9vIsb14OxEiEj1ac4+2S7FEmIafLWO3ncNBicHvnhkdIst+tqqpEJtrKOPJNZLNTNbICLkmU3Bpb2TpYaMgUr5pvF8FueNb6ao7UgPHKWyBmKOtlq9L0e8M49VbMZRodse15wn+zAl8kOnMFNVG6XCtdBRyew27NVBmEpkN4+3f5wbnCmEUDsxb1IvXTngAkoXsipA9Qo+1eUm15k3NOwRr5NPiRah8jQjk8WyjqpsJ4LYMdSevM7fcfQJ8bMjt0b+rzjvYYPnr7YtisR4/btkz+9NN6AMaxdBwNAHUxbjQHTiNNMF3UUey1jGHqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U4QoVkUiY57mhDjofnPq98pLCAyfuMa+xW0yJTuLBMs=;
 b=gr5BbNpqt0CSBo+92Mkpd5kUqZ9KCFqiqkEdAwc91sB8fK9nrjwFQrEIISYtFYOv3OkQrKcIAcnlA4bQkE7IDOfveqiNWM/ZNBLUAmM6F9u9I6K99BmEmD6mk6tg85KZGoiIYA8NQV25tULdmIOPA9/CsxxDr6M0imjim8ig/jPHy8t3gxKbcQzQQ5vLF98dOAc3ezNYOZ90iTbhX36N7XJfnqhSYBRSSKszQOoPHWKbZU1+VixEVRlDaznJ5NQw9lUu+t2KLfsQ9zeYM2sy3toZy0Kb3Hwd/wI3sH9kyBrN4HFCnPZxqBNy3M9FpNCZhoTzuPe2aH6nDl+Gr34XsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by PH0PR11MB4997.namprd11.prod.outlook.com (2603:10b6:510:31::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 00:02:54 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 00:02:54 +0000
Message-ID: <c0016f0b-0513-415c-9a49-a5bd8b04c618@intel.com>
Date: Mon, 30 Nov 2026 16:02:52 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/fred: Consolidate the FRED stack pointer
 assignments
Content-Language: en-US
To: Dave Hansen <dave.hansen@intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, Borislav Petkov <bp@alien8.de>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	<x86@kernel.org>, Xin Li <xin@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Binbin Wu <binbin.wu@linux.intel.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Chao Gao <chao.gao@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261124200659.471685-1-sohil.mehta@intel.com>
 <8525439b-5b3e-4eed-a09f-f387d8377013@intel.com>
 <6F472667-8E3B-4CA7-BC38-27C55B8354AA@zytor.com>
 <1a3ebcfc-dbb0-48eb-9674-7c34e5fdcb2d@intel.com>
 <e618f284-c9ab-4655-a80c-0acc915dc275@intel.com>
 <af9593ed-7ff4-4194-80cf-278acc8d5093@intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <af9593ed-7ff4-4194-80cf-278acc8d5093@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0196.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::21) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|PH0PR11MB4997:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bef5c52-3f4a-4219-fec4-08df4f3e72c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: D+Rc5cwghvy4DDdQT1gvKCOMN0LTvRG0CLaru0UKmY/3yINCcTgsDb53/I/rxpLs7lw9VTN1WxbT2DtqWot6FmO16BaT0yC4PugVmILKDrKjdK97iIT+pJt4T7RT2eidMTDKGleyG6Fxe1RqIYLc5AJM0fff3jJdA2PbcaqDxwrHSAzZ/GctdlDkP7wvXxQhnjHc6depDoLrVsBARrAo9xtuX4/sGRWTHbvP+hOTKg4POkApyqMotQVrH1V3gj42QU8BduUsFjUF5x+Ezoe6e3uU/ja9jtBLQTWSElP9usDmWQ1s5JgqwNkI1dFy3500O9jT3UxyfniWK0zRSHpA0e9NrkFM2vwtfk4tjvVZwKvVtn98gEw8PPuKWjhrpW7J1BRxXX1teihAyxji6eJhHqUdoyJOUckKZABcXx1+LQWL0CzCxxyhwjSjQf/z60x8Cv/CpmExK8uz838SdXBl5cF21u9m2pdBaku9zMspjNI45NEzLXSCvdP3UkMJeW6n/wmYRcOpbWqxU6mEx8FPoTcp5kXUtAx/wyHiG7sSLrlefFjoeTr7efyp0+bkNz02LIE80IDlL0v4uRrdQrq5XDGyVRfqGBH+1+DEon7pgOZGPJi9lm8s2evz4R9HTukS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OWR2R0N4dFZLMDgyTkNjcVpsUzZNT0xCaDB4VzlsdHEzSUtiZDN2eWJDTyti?=
 =?utf-8?B?Wnh6SHl5SXh0b3V1ckQwNmRPVW1iZG1PV1ZoUzNER2Y2TmgrUVhja2VCY2hU?=
 =?utf-8?B?ZzNEM3ZtVWtXblVLNE9vUGZUUHJpT3lpL3BrYVVDcHdDeXhyQVhMZUdzNFZD?=
 =?utf-8?B?b0VyMXdQbGp4c3V6ZjhUQUorQ2piZnZ6RVRMWm16bEgrdmdralNaRFBEbm1X?=
 =?utf-8?B?Rkl5bFltVnl3L252bk5YNFBaTTloV2xQejBTQ00wamhFYnNJRHF1K3dseDdB?=
 =?utf-8?B?dnQxNitFT3YrWGZwSEhVSXJ5Z29kaVBMdWdyMlJ0RjNRdXIvR1BUWUVHeEtv?=
 =?utf-8?B?d0F5UUpINWdOaWVlcDlRWjRrVDUwZG9MZk9UOXFxOHRUVFNIVHFHT0JOeXRB?=
 =?utf-8?B?SEpYTVRRcXlGTlBGL0ZmWDl1VHV1Umh4WnU1NzFGcHhRMlJlSnVocWc1YnRK?=
 =?utf-8?B?UmVzcDNKTS96YVAxRDJuTmEveWYrWEV5cEFBVmRRTDZJQ3ZpVlVOL0JRVXlu?=
 =?utf-8?B?Uldod1FOMDF5Z2pIdU5KQTA3OU1DZUNwaytrRDBsQnFjNFdsRTljSUkrNnhr?=
 =?utf-8?B?Qzc4Zmx0eXVCQjlZZ05sWEczWkh2V29TTm9KZlFVNXYvVWMwSERTWUM3Wk1M?=
 =?utf-8?B?YmYzTk4zSlc1N2pmT1hTajdVVUlDVWFUaWtLYkhTUFk5OE9mc1J5Vkh0V2VL?=
 =?utf-8?B?dnJYcS9LQktGYk4yWHBCTkNJQk9icHlGb2NhNVNNbHFpMmsydjI1anBqcmtv?=
 =?utf-8?B?MkltcG5ZRk0rcHRNRFhoMTF0YnNvZXlRNXp0TWw0alNjTTNlYzhIT1FUWU1R?=
 =?utf-8?B?N2MwTDhRZFY3UDk0dGpTTEkyZ0lBb2wwUzlGdEpoWEpRSFEzV1BzZ280bVpr?=
 =?utf-8?B?dW1xR0J6R0tNQWRqWVJhV1pIQVVNSDVveXg5cDAzeklOSEVVTkdOL2dEdTlW?=
 =?utf-8?B?S1JzNVViZTdEZzlPUmhoQzUwTHVJZEYzeTZmaVJEbk12R0szTGVLSW5WY1No?=
 =?utf-8?B?V3RRVGxUUkZ0MVFkVU9WVmVZRzRrd0lWaWNZNjJPMW1ESmtCTklQQ3YwU2hJ?=
 =?utf-8?B?YXlBVWhOc3FlV3A5Tm5ZMUVxWmpDaFJKdGhpL09IRnE0cGlnaThmYWUzditz?=
 =?utf-8?B?WmtSdEhMUmRRQ25OTWhEa1hGb2VrYU1IQXBHUTFjcVBkeWQxRlBqaXFZTzRk?=
 =?utf-8?B?eGgxb3d4UWhhWVJaNHowYVdRdEJrSmJ5RzltL1pCSVRwM1VNQk40bmxrSHZn?=
 =?utf-8?B?L3FVL1JpcWdMUWtTdWNRV3ZiQjhicTNBMWhhZ2pEd2I3VWt6VWJXdUMrZVZC?=
 =?utf-8?B?L3pXbDdxaHFQdTVsb1Q2OEczdkIyWXFDbVpaZEZJUndWZWFtSURXVFloZ2pT?=
 =?utf-8?B?QW5odUdldUZVQUFqZ0VtcnlEVG5vajZCbk93Rit2SCs4T3BJUHNNa3JGL2hs?=
 =?utf-8?B?MEd3d2ltZS9VYW1XQmZQRjN5SGFDUWh4ZGU4ZjFtdkFsZGhqTzdraVl5cUI4?=
 =?utf-8?B?VUxJQkFXTm92Sm52VmRYRzdLUHM0dUF0ZlUzdS9hYXdmL2V2dXF6ZnE1ZWJN?=
 =?utf-8?B?VE5YbFpKWFlDWU5QeksvV1I1dytEY1B2dXh6bHhnR0V2amxsZlVwTlVmOHQ1?=
 =?utf-8?B?aXZJZk9XS083enFML21Pcm1PRHVyRGxLRHdTZlBnVXlwekhYZG9jd0NJaEty?=
 =?utf-8?B?eG0zMXQyUUZVR2N1WE9jeXQ5UlRRaFcxVDdGMldNRXNNRXplUDgwTW5GeEI2?=
 =?utf-8?B?Ty9qSDhXMFd6THNvaldrOHNXcVBvYmh3SHhxdWsybFVmdVRZQm9UNkhYdHBG?=
 =?utf-8?B?M1pueVVDK1VjRElDNjhTQXBwU1d0SWxxam52V0hRL3B0NXdoRDBGQ3NSSmJJ?=
 =?utf-8?B?S2NscUZ4ZTI5VG5EM2RtNVBNUEV6ODBoY1I4M3RPQlVnS0JXdDJ6QkI0Y2ls?=
 =?utf-8?B?bHRTOFk4d2dHeWJvZWtvcHdQV05wZFovR3F0WU9ndnFCaFRoMGhKdjN5Tnk1?=
 =?utf-8?B?bVNySmlrZUdMZW9SQjlrMWVvMXRwcGcxOGlmTEl5T0dUN1g1Q0o0K0I4L0l4?=
 =?utf-8?B?VzkvdUJ4LzdyQVJka3pIdytEdUJMQUV5NGd1Y0pYMnEvdzA1NU1GTkNtSzJH?=
 =?utf-8?B?YUlTclVYcWFGbld3YjJqODFIN1NoaVFzQ2ZwdVc1QnUvcVZtbW5jSXdUTnA1?=
 =?utf-8?B?bDJncnR4VFFRYjR1b0t5RCtxdEY5dTNHb2tFTlRGSExiWkJqUlZhYkZqYTJ4?=
 =?utf-8?B?dmRGUmFadDNXQlZLZ1l5NXJmZ3l5RTgwTmllTVBTa3RET1FaSFBLUU1BSjlN?=
 =?utf-8?B?cVpydzJkMWRhMFlYTnpFZElqV2puYWRha2cxN2l0eXF3WVM4T045dz09?=
X-Exchange-RoutingPolicyChecked: CZFKOe7yoaR+owwOK76qTvLw25dsX9s1AganQbXo2LfCDpGmbUGwpAtWQan/J87dWV+TLzgqkiAtdE0x1EkLCHkZGwNVNXuITA54hkOMt0KDSCFO2D3ybi5TP4y9IPFyhDWT0obXi/D5nSTg8BV4RUOL1/hsZy/lX/qjcnL3UA2KQmHwQqID0rVVfUlKbH/WeMd8wIjusG8kEfVzC1U5RKlYRHyRdFHXz8yQ6e5J4DCAlzNaeYKMQDTC3aG4Ton0d6IjAI9fwygTvOgxoM6+QT449/Qv8n887G2uMKy1S21cTeBW2qrf0pVWc1pEnHi4OJ4hOcCf3107wy3sNcVdaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bef5c52-3f4a-4219-fec4-08df4f3e72c2
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:02:54.3206
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: caAMVHGy7OS8ae5w0qAMRaPcS/LbVcIHtu3XXUapmchA5T0463b/IK2IFCmknzmfvro575K4ieIZFWTJVBytAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4997
X-OriginatorOrg: intel.com

On 11/30/2026 3:48 PM, Dave Hansen wrote:
> On 11/30/26 15:43, Sohil Mehta wrote:
>> KVM doesn't write to the same MSR as the kernel. KVM reads the value and
>> writes to the VMCS field HOST_IA32_FRED_RSP1.
> 
> This is all optimization, right? How about the series just does rdmsr()
> for now. It's the smallest amount of code. Start there. Optimize later.

Yes, we could do the optimization later.

Sean's request originated here:
https://lore.kernel.org/all/aahchI7oiFrjFAmb@google.com/

"The simplest approach would be to read the actual MSR.  _If_ using a
per-CPU read provides meaningful performance benefits over RDMSR, ...
then have the kernel provide a dedicated accessor."

So, I am assuming he is still okay with deferring the optimization.

FWIW, I measured the cycle difference between the per-CPU read and the
MSR read. It was ~6x more with the MSR read but with all the things
happening during vCPU load 3 MSR reads shouldn't matter much.


