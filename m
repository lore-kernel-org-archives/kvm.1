Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796105833;
	b=nTXh0xUDouq5Yo7VxaFXrw0go+r6rDJ+0nZxYLIgjZFfT860TQ4cpY5NTC4zU1LK11Xg
	 EqYEMPYpwPJHvlrGxxAJMo5aj+8WGgOGW6pW8xoyGvWQXqeFlsjG7rdz3pG5krIMGqfb6
	 YJFGd0MCq8+xWFMuBI+H0fusRS3P8ZvXM7Fs0fHFTlpMZl2RC7UTMu03Brasx8YVEYyZq
	 a4dSwc9P/9abgc4vizRAVh53FURCQMG8ikHIEWht/1I5ODDGSVtC8DSz6RxnnxrceN6Lu
	 zVQKaVg/VtSJH6fqKGdgD0ih0yk4af7QBiy/EFRbtH2Ur3kDcyFdeRJSZbjD4AlcIiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:To:CC:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=POfSrv/SdnLO7WeMRKCRFDRpvm1E96hdUBKbcjB2MdA=;
	b=tJf6ssFtHzHhbB3xJbhGA/tZfw3BlxGK1noC1Ro/YAVRAM5mm29nFbmHFDBDY34noC0z
	 309asSWdzi7gNiIuar8XZ8Bvm62bcs8SHpuUEInlUXvmboegtR00VPjoczZpujI7828E2
	 X7dnFkrYFdfu2RnrT2oFVEe+fnNSRAXhkLz/kT1G3jYOSWFHlg6PuTCn1DKk7RYukbAuC
	 UDj3EuQVIH08XW0MX4YgSPBYDmITGGp0UiH7C8/qmfXUKY+SvKXXhEz63RsR1Xzt8PZjF
	 M5OHYblsulq3j1DhiglcumEGZsSQsHbHEpHG6c+y/sJEHVYIPudq9fSJl+UcwMJYPlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cwsr06RZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1DF606A320;
	Tue,  1 Dec 2026 06:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1DF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cwsr06RZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796105833; x=1827641833;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=POfSrv/SdnLO7WeMRKCRFDRpvm1E96hdUBKbcjB2MdA=;
  b=Cwsr06RZaQJfEvAee/kB7W7Pl8eNH0RJVCKMOKENNkAjhmvdaGlp2GOZ
   r45iFanjUIuHrsrUh7IiWsW9sYEk+NnLubsoOPmoyXRPk4oZI3lXXJPM5
   de06W0/JB9DFtU5cK6CcmxcL1wN35IO6go16PY9GErgxOb5rq5ahRbq4H
   8LF8aJjDuiZxlvNOxu+E4HXwughr3IgWQ207CYTXC640xB8fusg3jS/0j
   IrVLtcfHECYAhXANpDu+oFblfYdFJw2fWV0iV5JGeXfwuzdJ4YPcQe/6S
   KeL8cvjgq32+5iRyi7NDj4BStR1WqL29h+R5wNzTMVQB+ifNWRoyGs5CM
   Q==;
X-CSE-ConnectionGUID: 9RZeBEJRSGaFB5RD7lAkgw==
X-CSE-MsgGUID: PepQY/HjSb6BTQ87JOSzgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4906359"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4906359"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:17:11 -0800
X-CSE-ConnectionGUID: 2G2cEIMlTB+1nXrSJ0Za4w==
X-CSE-MsgGUID: Sv148rWoRD65ND+nXCKY/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13547802"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:17:12 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:17:10 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 22:17:10 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.14) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:17:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NM9buwzzLw8v/88ZtW99Z4OokbntxgM0U7pitV4OSeHo8cDNk/oyd9HmcAeDBIblBcQJklObBd6mRv82o8YNPqXuH50D4hCeSkzmPk7+2xDWdBFbg9pSzPXsfE3c4fyDzSbw0UMSJqvVhbAdUshR+pU8bIr84d/Gna+dBVSTbCSuLHOx+TuW/Pelt0woBrboOO7JajBnoFdAnJ45qRi2z+Pg1yrgTlXWi8IpBEa5TEyoonQDw4qgBRwFmiTaSWqtUBnnR4AT6Am0nwaNWwSCaceWEIZ54zW4ztWrUOPcZc0xZskWaoTi2TxqjPUEGX+Fy2in5YR5tN/MnREopek6Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=POfSrv/SdnLO7WeMRKCRFDRpvm1E96hdUBKbcjB2MdA=;
 b=IsTEgVvcHgYmN/W0OcVnZkeSmegAxTmEEh/XPKQhRScHmbrorJ8y3dQFc3uVTaiCaqrYTz3Co3R00ntxE8HWTO5DlWwRT7p8oJ3sDE3qkV0oWzi8Om7cxWTumyr5QgT0tONe9DEjOi1CHwnvMGqC9pPFYuT1r/YqXZoT82b+iY7EkCqr9gI1PaqqUEQ1Y1PJOS8bAs9RWeZWZcodz31koweMJP4g/VWA/pujbD5n8xCEKd+WGxI2ELNZlGbBG3A9sFW8ATSSzQsxREg6LgndsG03klgdmAxYUms5eMSTcVOZgHZ6C9rkwg7SH/BvjlvlWbHtz+MlKppoFpxeV71Gzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by PH0PR11MB4808.namprd11.prod.outlook.com (2603:10b6:510:39::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 06:17:01 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:17:01 +0000
Message-ID: <a41db4e4-b341-4db3-82a8-df307c2ef8f7@intel.com>
Date: Mon, 30 Nov 2026 22:16:57 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [EXTERNAL] [PATCH v10 00/28] KVM: Enable FRED support with KVM
 VMX
Content-Language: en-US
To: David Woodhouse <dwmw2@infradead.org>, <kvm@vger.kernel.org>,
	<x86@kernel.org>, Andrew Cooper <andrew.cooper3@citrix.com>
CC: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Nikunj A
 Dadhania" <nikunj@amd.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, "Chao
 Gao" <chao.gao@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Zhao Liu
	<zhao1.liu@intel.com>, Yosry Ahmed <yosry@kernel.org>, David Matlack
	<dmatlack@google.com>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
References: <20260911213659.2025974-1-sohil.mehta@intel.com>
 <fcfea4a5e25a9f828de317cc2c0b133eabd91745.camel@infradead.org>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <fcfea4a5e25a9f828de317cc2c0b133eabd91745.camel@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0214.namprd03.prod.outlook.com
 (2603:10b6:303:b9::9) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|PH0PR11MB4808:EE_
X-MS-Office365-Filtering-Correlation-Id: 1cf12788-3486-491a-7e1a-08df4f72b624
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: JS/M3V9SvEsfeRMIOVsWIKtTEo9AySc5UY8ugwCfvoNYQOXpzBXXdeQzLN//qpYFv5Y4n0xKxoYAXvYUGmnjrk0knZNDE2FY3Sv43Mxbpt+b82LqquZqWa0r/y84YFHTkyrVHClC0bQTtKi5RUo66BwmImdo1Xn9y2vlVf8qY5gBb1gHuTg3y1hzPbOAswIKtspFo8IYkBY2adCSWQqPcUjwAz7+g8XEr4FpPRbZ0lenWnb0IX4AL4T4nTY2dKLPiOFym6jY1rWlTzW1cMPLOjJDt6tpsXG5TESXMqtak67s5Fmg8agnUYhh1aHj+8oNaZ15Zfex4yOGqvwvTaMuGMgyL1BoN1gjsoC1xH9kUnHZli2kcOldsCeAFWQEXRWtcHpP904Q7SC4k5EmODpDIDTK6pjLKJV3cbfd+pduY+1HA/aUxePaxq7sFk3QI7ZRL7i/SuwTjfN366JA0aoVAv6K58HT/3gApmUBj77B5GTYMro7kAnDwmu95KpstleoDyoZO7A8t6I0glvgSLOUcj9hEeLuCiHruy0qEX7OJhYZO/sPx51gdK3Mg0q6/oTnnffjZNF3ZvhIFCAK0Off3VNhNsbq4JanP5TBr4RyBywgX+QbFuEtTAwiHIEJU6pIwhe/+xUigQC7/YF+XOebgGrMSGzYcIp1DT4Hg8U+jqM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UW9FRnpBTjh6d0NiRk1lQkR2ZWlSN3hFcVk2Qm40MHpleTlyckhQQVJjK0V3?=
 =?utf-8?B?YjRUT3FSVTVxdGltQ1ducXJxOHpRZG9za2F5TDBrTTNmZmNGQVU5ZGIvd2o2?=
 =?utf-8?B?OXJLczJrSFVDbjI0Wkc2NzV1NTJFdE91bEJyckJqcUpkSHlXNWZoZU5mUVpD?=
 =?utf-8?B?NlVLemp4eEZxTGpYSVA3MitHUTdJUVJoZmd3UlhqWkZ3QjdPTGw2NEI1bjhO?=
 =?utf-8?B?VjFpLzhYY0w0S1AydmNac0ljY3JzUUx2RnF2MGtWNzkxOTdmWXViTFBzcHdp?=
 =?utf-8?B?NTFqZnJkVExYUDJKWnV2M1VpRWFtaUhVY2ZVV3pWOGozc1ZJMXRSVGR1YTdh?=
 =?utf-8?B?Unk4V3NFVGtsWnlaOWdWUE82ZnZPSFdVR0NhOS82YjZlcTVvaEFTOEhjOVk3?=
 =?utf-8?B?V2Rnb1JLOURYWjZXOTVTUEN4b0g0N3FPdkZNVUF5OTRtdkIxZ1dqcXE4Ti9q?=
 =?utf-8?B?d1l1TWo2cUpBck9DS0FjOFNuV3llZ2RNb2dWOENzbHpjRHMxVCtJcFo0SEg1?=
 =?utf-8?B?b3djUHU5WmxzbkxtTWw0WUp0QnR6UHQ2SzVOdUxLcVBucW9odEh0TEwwa0dX?=
 =?utf-8?B?VmhVS0lZOXNQcnVOcVlDZGNTaEhaS0grWUE3YW1sZTBiNWZ2cUR5WTdrZ2hZ?=
 =?utf-8?B?dWllaTVqU2t3QlQ3REpsRFU1OUV2T1VzVUJuejdLNEZZRGRWZUMxWHlNWTFE?=
 =?utf-8?B?NnJqWnhqYmNDeWdDMGU0Nm1wL3hlbzc3aXBOMXgxQm5FVXRmb1pNRUFZTmk5?=
 =?utf-8?B?WXZKVFEzcmJ1YkRONlNZL3VlZUUvbEYrWGhzTUF5akZBdnIveXpDQ1B6UmN1?=
 =?utf-8?B?Q1VjTGxXb0NPWWZqUHh2YmJObEtld0VGOFZySkVYVFFxL1NNaEpRbFNFdndJ?=
 =?utf-8?B?U3lWM1kySXV4Z1AxUUJFdm82WUdaZjBIYXZUaHhCNWJIeXB0YkN5bW16ZGxR?=
 =?utf-8?B?TDE2UUd5Y0dUeUV5ZHE2OGNNTUp3ZFRiKzIzK0FyTFZDWVoycElLcHozVUZE?=
 =?utf-8?B?MG5kbjlRZDhXejJ3dCtIK3ZQUjIvWnYxK1F0L0ZjRGZYdG9EOTVuUG9tbjR2?=
 =?utf-8?B?T2hOekNOZDFtYVo4Slcrb3pXZ1lDSmdvd1pIcXovYnhpUS9ld0tPNENXdGZ6?=
 =?utf-8?B?ZGxBWDlVUERKZHo3RmxJUmpwelRmaTlLb1BUVENOckxjb0JaMjdGcmtjUkhh?=
 =?utf-8?B?VnJuT0Y2c0wzSEZUalVzRnFrcGQxaERIT3R4RDVPU2puWDN2WjVVUWx5c0hj?=
 =?utf-8?B?TVdmbHgzZ3AwTVVZbVcxTjd3UGhjS1dGVG1od3ArRDI0bTlLU1dSTGpiNHZZ?=
 =?utf-8?B?ek41THRDamVRWlJpNnhBMVVGWk9HWmp3aUhWWWdsYkN4L3JrZHA3UHZ5QVFH?=
 =?utf-8?B?VVpENkZ6ZVBpSC8vNmVEREgwSElxaWdob3F0NE9CK2xwWG1mMWVMZDRZRXpK?=
 =?utf-8?B?a0h3engvVHdwQ0ZybzNDOXNwRXUxSnUwLzdsa1hQcEhGd3JaNi80V3dWVmtC?=
 =?utf-8?B?R1I4cGVTanMvNk1FZjRRZzVSMm56NUpnMkFEVGErTHV2aGxpY1FxVVJRMmtV?=
 =?utf-8?B?eFlkTk9kTHBlRHVaaXhXVUdraVdnZW9SdjhKbWpMVHQ4ZlA0RGNWbUhRVzlr?=
 =?utf-8?B?QVBNVTRtSEhmUnhuZHFPSWFJaS9CMG5sM3FOMCtEUkZxQ3V6T2dBNlRFNW9k?=
 =?utf-8?B?cEhSamlLQVMydE9xOFpzQVZvekI3eEhES1gzRE9rbzloZjM0MVIzck1wdjR4?=
 =?utf-8?B?a0N5TXhmYnlrUkJnYXlhV0RaRkZHQ1JuTzVXeEFwWVc5VEdwdmMyc3NpaHlC?=
 =?utf-8?B?N3NQR1FoQnBPckVRT1FldEh5Qzg1bUJXTlhhalQwYVBXOERSbkxtY2l3REVp?=
 =?utf-8?B?b2F0QTZMUW54U0pOdFpQSE1tQXUvWEhGQzJnaVlMRkRIMk9RTmhEZ2pNYWVs?=
 =?utf-8?B?NUlua0ZVV3o0SldBVHZrMGRiNUVjMXA0TDdYTGRZb1paYVI0eUx3MG9UUUR1?=
 =?utf-8?B?KzVKY0JjOWQ4ZnY0R1VIVmZrT1JuQlpkSlRrZ0RuRHlLSElnWERDdS9wR1Fn?=
 =?utf-8?B?cnd4QmxGMjdtdnFEakdNMEFHSnE4dUozNzhuK29PeVpMZzI2cW1DSHMva1lB?=
 =?utf-8?B?UG4zNUtPOEZUcmxYZmN5Wk1kM0dlWTdvSXBER2xuUksraHVWRXY1UExmcS9v?=
 =?utf-8?B?NEZqeUpXT3BXT0RwM0Fqd1lDSEZpUFRkbWIvZ1gxaU1HYjYwRnZrU3FPS2pD?=
 =?utf-8?B?REdubHRkUkY5d2dlL2YrL0J3UzZYVGtPSEs3QWx6cDZKTW5SNmdoVGxwT1lq?=
 =?utf-8?B?aGdLcmkrYmFOL0Y1ZjRGME5pQ2ZOeCtoQ04yWVlXaHVSMnI0K2pqQT09?=
X-Exchange-RoutingPolicyChecked: IVBKdRVj/ci8qeLgem10Fi6QUt72JVT/GnqOqoZXhZJJTc214/vRilSnDIebZjS3XWNbgQ+6KI9sknKg7kckTs8in+zssyFnaHd/wWRML/RjkxJG5+kHuPRcY+7/SLavs6xCva0bVPB2nfGlFVIUdodau/BoAmlWAlz9+gHWBvveMXXI8d1/F7bBsxkuLjD9J2hVCSjaDjHHgA+0ZnEJJ/s9h+9w6/L92OfRV5BPdSUTrKdy/sidasQlEIJVJE68Xf9Xvl+yu1PfV3WA320x2dFoNB6bLQkSnv74/WxNB2xjduCpcQ0Doijz7RYmXo2F/EIktZWdj30L0KHdmrwSFA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cf12788-3486-491a-7e1a-08df4f72b624
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:17:01.1855
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YEM/wZMjlJVxQD7T4oG+x/tSq8gIYZ+dJhLyqrJqlzzIt7bZ5J/OicD5xQaJlCfORMXZDA7Vf2E3xqpqan+FYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4808
X-OriginatorOrg: intel.com

Hi David,

>> Opens
>> -----
>> INT1 event type: David Woodhouse shared a selftest which shows [2] KVM
>> re-injects an intercepted ICEBP (INT1) #DB as a hardware exception, so a
>> FRED guest reads event type 3 instead of 5. IIUC, the issue is not FRED
>> specific but it becomes visible due to FRED. Is that understanding
>> correct? Also, I am unsure of where the fix should reside or if a
>> generic fix is already in the works. Any insights here would be helpful.
> 
> That's my understanding too, yes. It doesn't *matter* what type it's
> re-injected as, until the guest has FRED support and can actually see
> the difference.
> 
> So while the issue is pre-existing, it's only actually a *bug* in KVM
> once your series lands. So I think you need to plumb the event type
> through the KVM exception queue as an explicit field.

(Sorry for the delay in responding)

I brainstormed a bit with AI if the event type enabling can be tested
without FRED. It seems a plain guest that delivers the events through
IDT can't see the type but L1 can see the type in the IDT vectoring
information of a nested VM-exit. So, an INT1 that L1 injects into L2 can
get lost.

I am working on a couple of patches (and selftests) that track the event
type of a queued exception and use it to requeue and re-inject as an
ICEBP. I'll send it out in a day or two. If it looks sane, the FRED
patches can then build on top of those.




