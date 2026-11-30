Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796081856;
	b=RoyNWMTV3d74TlOKXr3wYFnECudhRGBKV3PSZNGWOC3+KSzYj5e/SiNpvSWpJXJ51Dqw
	 iLvywjICxMbVVRMz6Lfiqr+U/E3Ib1zpwxVtqXrexo0hQUogDKXqzv94LXw+FnzDjsnmU
	 1pur+U0JhwFt/4gJQWKPGTbMblrAK3aJg93dmATeiyMz2Ah1ETMLFGRdv8ITya8GLd1EU
	 i6AGIULrBbVkuoxFlQyz5fs9TsU+KiqzdlYOSV097p1mxrjgJR0+xNsuJQAnpRKOsCJY5
	 FbC9YYdp7bN7GjXvrnQIzCU73cIl6UZQlKh/itkV3Zo+AHW2fKccPzOpt6leU9hn/RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081856;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=3e505sz4F5WdhIgPQwcXMTls/c6EQcHSAdIgPQTwIGg=;
	b=LlrcYW8hDIDfIdyr+NUFpgcd960km8rSoBun8JFg1/7TJaAZ3ziVfuCkhMqal8pia5V7
	 K33lxr3xe78mD8KtWl48dhPFiz/KoCQNEuLDst7eQxjcmlmi6jM40jMrJsS2bzvDh/Wli
	 l4kFOG+KO0kpX+BlGGSx932UDPUzkN+gLaH8H/6Pr1YShgRJ4efHqKrBBP86LKD5kshR2
	 DnTT6ABFHtBMzQ9fiXeKsi5EjR9cRb+hKZ+opDhqVzsapJtj0fqJ/5OhwwQRU6gCoJSkO
	 IIylMVrTxCtU8P+5lQUGl1DOHfjmFPqYPkFuoZXfks/X9xarIwrRGL46CP8JwLlp5ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="UCh/U2Fn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE18606A31A;
	Mon, 30 Nov 2026 23:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UCh/U2Fn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796081855; x=1827617855;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3e505sz4F5WdhIgPQwcXMTls/c6EQcHSAdIgPQTwIGg=;
  b=UCh/U2FnCzFI+EVTiSdH9IJSnWQWMnhFB35hHDJHRyXeD1WCsEapyZ/g
   JLcHBl5ENOFchTOcb0W2dbw5Jq35KTS0SyjoGFbDAKhkKSKmsxvIz9Z/4
   9GEeshiwua7V/TDsXS6oCpEvx52DTPAk/YXNYsZTlk+IhNW5TOtYPo1oe
   3ubBMPgU5k0YBsg4sZBIt7HCrBpRr9bWXbA98dau+YzjJ6fhhdarvlHHj
   mw7Z4wdz9lmmHPyNOKsyhiWchD4QghaonTAtAwcbhWb6We39Lrq4VF5nd
   soDV46eyA9OD95gup2v+pWhk3PpmRYfxPUfFwGdPMuHm9ocr5Yt99F6tH
   A==;
X-CSE-ConnectionGUID: Jst23NQnRk2ExwCzsZu5eQ==
X-CSE-MsgGUID: XJb4515WRVinX3NK/50XfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4824794"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4824794"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:37:34 -0800
X-CSE-ConnectionGUID: rUnw7XNkSHupT0UskiVqcg==
X-CSE-MsgGUID: 9anueS6/Saqsi1LlKrG8NQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13365858"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:37:34 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:37:33 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:37:33 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.69) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:37:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iWTT/AxKBVnJ/1yIJkpA6hQGJ/RE3ijma9PB2JjfHSsJGZhtohR02MUszSwL++7ulUeKpoTf3ySZkhiiZc62my1SHF6PqzAFvSBA4YTMLJUWPyQdVY4Ve/ijyYluhnYiB/CcZ15eDMbMBRJdhf5W/akhOG3yZZw3Vt4E+I13sYhdEN3TxxRNbYVbWLk9cw7nFYnQL/f2kBYMdHLOgT9gugeSkB/Uplh6BgeaWxG1cCqPpym4C/ZDaAvapE6GltrMK4aJkS8KRcyQEkXMEhFYjIQO2l6rf0JqqSt+dXS4bFJcIMNlyaGuhaM7Og5GmMPgxq1yARMgjiS0cQQS4+ALFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3e505sz4F5WdhIgPQwcXMTls/c6EQcHSAdIgPQTwIGg=;
 b=XCv/C5iv54MhsmCr+gYMEpMFnjs+EiUNhv9c9q79ME37Uqh8tejNyGb/NDsLulG0ugnppFucDPtyczyd5OLC6Bt3RZT8L1ChHqooTJR80hroS7EzQq3BDQogOxWkshNdm2sUU9E3aZi5WCeaF5Rxcs6nARLBoeVGJ+p9DXHoBeyM9FuOU6gwXUl0arlZvKudELOckBLuDgxXbCZh1fmdh+bW/MrXqVGWbvMhPGYsXu3ihco4tkzWcIkivmSGdo8Lok4kSrLQqbX+DT3QbV6rOIodovMSpD6ebk5yDKqhoVlUR1WLVmeMdO7iSTD6wrOXw+gHNnoSKIS6KO/iYKYgug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by PH0PR11MB5190.namprd11.prod.outlook.com (2603:10b6:510:3c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 23:37:29 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:37:28 +0000
Message-ID: <7e5b90b6-8490-4672-8129-ee25a2457636@intel.com>
Date: Mon, 30 Nov 2026 15:37:26 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/fred: Consolidate the FRED stack pointer
 assignments
To: Dave Hansen <dave.hansen@intel.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Borislav Petkov <bp@alien8.de>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	<x86@kernel.org>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li <xin@zytor.com>,
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Binbin Wu <binbin.wu@linux.intel.com>, Tom Lendacky
	<thomas.lendacky@amd.com>, "Chang S . Bae" <chang.seok.bae@intel.com>, "Chao
 Gao" <chao.gao@intel.com>, Sean Christopherson <seanjc@google.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261124200659.471685-1-sohil.mehta@intel.com>
 <8525439b-5b3e-4eed-a09f-f387d8377013@intel.com>
Content-Language: en-US
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <8525439b-5b3e-4eed-a09f-f387d8377013@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0007.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::12) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|PH0PR11MB5190:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b5198dc-597a-483e-c8ac-08df4f3ae56a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|18002099003|22082099003|11063799006|4143699003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: t5Ak2Ow3MezDR18FYzrC5vOVP+qfe0I5+akACOwuA17GOwrL9Z7xw3VWJjEzadkvYqTAipeBfG/5FPTLgbZ8M71pbDVlr9T9NnsAZ9l55h/2UcdkryOJiYkHHmCWMO54Nth6CvKJH54cmkKaBrY/sIxEzVEbjY5goPGQMUbqogezKh0DL8RkluYmYp5QSW4hm6qYoMdL19xINVI8Qi5CMlPYpw6T35MvhpdMr7s3yB8yfwN1HpOfSsrKUcRW1Ukdu3EQWg/CLvgCeQBj94F4Z4XjCSMlUuZbLQ2tl5G6GQXMQQUYUiDGHGh2MGhmhfGOTNCktLjLMQj47K3cm/HCYw7ReTHPOKz6MKTtPf6HdSiuSSh+2cOWbcjdE8uvQhxc7TNSnkReRcdXzCuqL+jS10YKR9U3dR+mPKP+uwoXz0DlflZmkHJUGdBxk2Bkv+CytXPWLLKHAwCbPJOO5FXbScBO6v1ilMyGwkuZkKY4j8W1l41qYEWXOXmBIYgfUmgFN4zyV2sAn8LSOwZ8iJnpIEs9nnAP/SX9ILM6HzbJbyG+SAY34Z4/aOWRDIyrU+DfcdyFym5PGquIknuqS87JETPheu61GnMJemq/ywSdAVuyPCDv8WOxdSSronMqUpYZ4Qi+0hCsipzxADYIJP4lL/iJtMI15QXRmwqFP+1QCOA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(18002099003)(22082099003)(11063799006)(4143699003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QytIbFc0VHZRbFVMbzM5V2xVVzE0bTdIUHpPSm5RQUNTOEJkVHYra3BTbkRp?=
 =?utf-8?B?V0Q3aU1rVXM2K3V3QzF0bHpldGIrYzR5WWNiRkN1cDFDN1FncXpiNkJMR0d2?=
 =?utf-8?B?aVFtVlNhSW8vNHNEaGg2WDc3M2VZQlRYUjUySWJuSDBsd3EvWDFpUzl4UnZ2?=
 =?utf-8?B?ejRrOElUZzFSLzg0cnFJSE44N0RoT1BkWDhLeTBnOC9kREVlNXhDY3lIbGRD?=
 =?utf-8?B?VzRHeUxTalh1VGlkdlJsc2tjTWJjZGRRMllldEE4ZTZ0ZnIrQkN1Z2tycmRP?=
 =?utf-8?B?bTFERktENEszMlN4ZjFPWmdRSlgwV01valUrQ2VZc0xYRzJUOWpIb2dOV2Ry?=
 =?utf-8?B?eDRzQ1dDZnRqSDY1ditwMndKRkdlQzlVci8xQkNHaHVjSVRIb2V0NTZKZDBC?=
 =?utf-8?B?dW1qM040K1NyNTBhbWhiVjZwTU5NRjNKdXk3NW1ZQXFjYTA0Z1gyS1lva2h5?=
 =?utf-8?B?VUlhUy9PUEFIdWxDengvbzgzSnUrWGxXdnFiMnVZVFQvSWpjM0FuU3pteEJN?=
 =?utf-8?B?dnNPNnptRzZON05uNlM5Y3orUTVSb1ZFa2ZRQVI0RkhHZ253cTNwbGxoVmw0?=
 =?utf-8?B?d1h2eVVLZ1JyVmYxcHQ3c1Nad3VkbGg3ZUE4QS9yR1ExZVB5K2M0WTBQNm9G?=
 =?utf-8?B?OVYzcktKanVZenNYWXJjcStycTFkNU5RQmRNeVVtdmZlb1ZONGpTeExhcUJj?=
 =?utf-8?B?M2pRTitUSHJyWElVcG1iWGNuMnZ6eElBeHVlY1prMGFRTTJ3NDlvS2RidjUr?=
 =?utf-8?B?YVEwWHRCQ2owM2ZDYzMxQ0NyNkhvdGxrVXgrRUJDUHJKMXVGM3pOaU9TYXU0?=
 =?utf-8?B?RWhlVmFoL3R4N213eDlqTTJRZDlDeFFoSVhjTFJRNk5EUEgvOW45VDhNRDM0?=
 =?utf-8?B?OUR3KytNcm1LUVRKM2Y1TE1FblpKbXlkRWZ2Y0J0bnJHOTF6U2Rmb0VLRnAx?=
 =?utf-8?B?RGFUMnpXa3ZYeWgvajZtV2hiM1A1OUd4cGl2SHRiTVo2Y2J5YmM1QVpvcHNK?=
 =?utf-8?B?eE9sU1ptUjNaS0crdWdLcitISEtsREJja1FLUTdvUnMyUm9VZG5QRFY4VDNx?=
 =?utf-8?B?Y3N0WnBGY01jNW1TQ1p5QVlsbndTcXpvZkxCMTNEa1Qwcy9DMXJ1WEdGc3RT?=
 =?utf-8?B?QlFrTE5TUC92UnJxcjc0T0o0ZE1Rd2ZIMm1ESml2cFpQTzR2YmhxMEV0ZGdv?=
 =?utf-8?B?U1FaZnFjK2QrajBvRE9pU0dPcndhNjNZMkJ0ZVJUV3hPY0ZqRm9EMW0vVlZ6?=
 =?utf-8?B?NnhnVjhQUzdPVit2MEZ2Q0w1bWFmby9HclRibkJ4SXhXYWhjSmVsWFdvWVlW?=
 =?utf-8?B?SDFKZVl1a0xqZXVoQzA3TUxNVjBtZGdKVzJOdlBaeFAvMUROTXJlWmk2di9S?=
 =?utf-8?B?Sk5SWFRzek1XMlcrUTZCMHhzUFZzeG1JdG1YSzArditLeTlSSWU4akx2OTJ1?=
 =?utf-8?B?TEFhSW5PcGVTcVM2cytrZDg4M1BtK0NFRmk1ZS95cStLcDIwZkM3RW1YcE9a?=
 =?utf-8?B?cVQ5bGdhMGZmNDZ5VUg3UE5QbkZyTTYwdEpUckl5VE9rRGx4aWxCRTdZRktq?=
 =?utf-8?B?MGJhWGVLU21FK3RicS84VkgyeDF5QnV3NENxVUYvNWtJYVAzYi9sNkZCZWhq?=
 =?utf-8?B?aW5CUFpnZnIzaHpPYjlEMnFvdmM1T2NXWlhBS2xndkpPTEIrMGRNWGRtcFFI?=
 =?utf-8?B?UVZ3amtnQVBnNC9QY2UvazVtcE1RSTZCSUQ1a1VDQUNUMFFvYkV4Z1dlOGZR?=
 =?utf-8?B?Mk4yWVZaUXQxOEZQUXdxaGRValovZlE0dFdJYndhRGo4cHN3RFlFaVE3dFZq?=
 =?utf-8?B?ZXM5by8wZHo5WXRiYnJFaXVyazBRaFJ2U3BnRmdYTlNvVWM3REZTcy8zR1NH?=
 =?utf-8?B?MlNIV3hWTHY3dnRBMmZjcXhZajZpUmxhRzlRaXhDOUxpeHNQdDZjalF0OFhW?=
 =?utf-8?B?L3NaQzBLdnNEOGdHODlKOFRrMFE0Mzl0RXFmSkFrd0d4Y2xxSmlHMVBpMzk1?=
 =?utf-8?B?NTJtb2pkM3NNNWVWKzJEQ3VydTR1TCtZZHZOMS9rTGVNZzR3cGxWZm9JNyt0?=
 =?utf-8?B?b21PeitnNGN6dEN4S1ZiYmpxSUI5Z09leVExUitqVE5JUnVza2pmZE9DY2dr?=
 =?utf-8?B?bEZMMUhiemhYNVprRExtMDBZMFBQTWhYc3hGRlh1cW04WStUcjZDbGNWcFFH?=
 =?utf-8?B?bkdBOWlvdmJKdStjTWtlUVArTXpCZ2dZWFhidmNyVXIrVDVmYjVYY2FOTGNT?=
 =?utf-8?B?em9KeEhNekg0Yks3NVdLeGhMTnVtQjQ3SUtBQkMyT3RaTnc5NTZpMGpJckt3?=
 =?utf-8?B?K0NuTUQrNjZqM08xTVJqMEdYbW5jYU1rUm9tVnNINWxSeWp4c0lZQT09?=
X-Exchange-RoutingPolicyChecked: IFf8mX8vgltjn/eWc3vwGe52ZmlqQnrPXy1weyJtCyNqbmubUlqJbEzVmdT5rlPX1qytgQPTGk/WteKiUYyH9pOcGAodt1ScIHch8HCLb2gUAkyYynhXeY7TRZsnQcv4xFXgO7W3XpKC5LaYfS6u7w7vmdXfnMMbbBE4kiGyKW0sWyL9pLqUjR1EWUPiY6FFxWpvYSo0jB0K9tdmTfiMiqKAhv1RBeb/24kR9claZYSWV5WPeskGY7XVZsO2fD0l+k9CWqjO1wXurHxVv5R3ZNxgWj7yWN1l0Kgjt4odVPBAP+Nfg1E0uoiBegmodEq3Wsv+BAwDlf8acZl41Mb37A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b5198dc-597a-483e-c8ac-08df4f3ae56a
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:37:28.7012
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4LaBQwVwpbli0NtPmsHPkMo/GHlR34Sg05t6A+mjxiqMTqnIJvjRHDnnKJxIOl2Uv/URIs3IwBfMIRK1dlksFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5190
X-OriginatorOrg: intel.com

On 11/30/2026 2:43 PM, Dave Hansen wrote:
> On 11/24/26 12:06, Sohil Mehta wrote:
>> +static unsigned long this_cpu_fred_sp(u32 msr)
>> +{
> 
> I don't super like where this is going.
> 

Changing the order of your questions to make my reply easier:

> BTW, does the KVM code need the MSR value or does it also need to do a
> wrmsr()?


The KVM code only needs the MSR values. It does not do an MSR write.
Every time a vCPU is loaded on a CPU it needs to program it in the VMCS
field HOST_IA32_FRED_RSPX:

vmcs_write64(HOST_IA32_FRED_RSP1, this_cpu_fred_sp(MSR_IA32_FRED_RSP1));
vmcs_write64(HOST_IA32_FRED_RSP2, this_cpu_fred_sp(MSR_IA32_FRED_RSP2));
vmcs_write64(HOST_IA32_FRED_RSP3, this_cpu_fred_sp(MSR_IA32_FRED_RSP3));

KVM could directly read the value from the real MSR but since the kernel
already has this cached per-cpu, it makes sense to read from that
instead. The interface can be keyed on the MSR itself or on a new enum
described below.

> The previous code kinda showed in one place how the FRED stack levels
> map to the exception stacks:

So we have three existing things here that create and use the mapping:

One:
#define FRED_DB_STACK_LEVEL		1UL
#define FRED_NMI_STACK_LEVEL		2UL
#define FRED_MC_STACK_LEVEL		2UL
#define FRED_DF_STACK_LEVEL		3UL

Two:
wrmsrq(MSR_IA32_FRED_RSP1, __this_cpu_ist_top_va(ESTACK_DB));
wrmsrq(MSR_IA32_FRED_RSP2, __this_cpu_ist_top_va(ESTACK_NMI));
wrmsrq(MSR_IA32_FRED_RSP3, __this_cpu_ist_top_va(ESTACK_DF));

Three:
	wrmsrq(MSR_IA32_FRED_STKLVLS,
	       FRED_STKLVL(X86_TRAP_DB,  FRED_DB_STACK_LEVEL) |
	       FRED_STKLVL(X86_TRAP_NMI, FRED_NMI_STACK_LEVEL) |
	       FRED_STKLVL(X86_TRAP_MC,  FRED_MC_STACK_LEVEL) |
	       FRED_STKLVL(X86_TRAP_DF,  FRED_DF_STACK_LEVEL));

The KVM side understandably wants to avoid knowing the details of which
exact stack is mapped to which level. We could introduce a new
abstraction enum (which Xin's v10 code did) to build the above mapping:

	enum fred_stack_level {
		FRED_STACK_LEVEL_0,
		FRED_STACK_LEVEL_1,
		FRED_STACK_LEVEL_2,
		FRED_STACK_LEVEL_3
	};

Then the new helper function could be keyed on that:

  static unsigned long this_cpu_fred_rsp(enum fred_stack_level)

But then KVM would need to know and pass this new enum. The
FRED_*_STACK_LEVEL defines seem unnecessary at this point.

> 
>>  	/* The FRED equivalents to IST stacks... */
>> -	wrmsrq(MSR_IA32_FRED_RSP1, __this_cpu_ist_top_va(ESTACK_DB));
>> -	wrmsrq(MSR_IA32_FRED_RSP2, __this_cpu_ist_top_va(ESTACK_NMI));
>> -	wrmsrq(MSR_IA32_FRED_RSP3, __this_cpu_ist_top_va(ESTACK_DF));
> 
> But the new abstraction hides it completely:
> 
>> +	wrmsrq(MSR_IA32_FRED_RSP1, this_cpu_fred_sp(MSR_IA32_FRED_RSP1));
>> +	wrmsrq(MSR_IA32_FRED_RSP2, this_cpu_fred_sp(MSR_IA32_FRED_RSP2));
>> +	wrmsrq(MSR_IA32_FRED_RSP3, this_cpu_fred_sp(MSR_IA32_FRED_RSP3));
>>  }
> 
> It also says MSR_IA32_FRED_RSPX in a redundant way.
> 
> Can this be done without the redundancy? Could it also be done with a
> build warning instead of a runtime one? 

I am not sure. Let me try to figure out if we can do it more
efficiently. I was trying to keep this easily expandable so that kernel
shadow stacks don't need to redo all of this.

