Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796244336;
	b=FZMzO+fp58HU1hpmeydDcFW7Xx1lNNQWMuwHdfm1VEwme4uvsxudpZ/IJ9euaR6fRF48
	 /XEKPtanqXvsHk7rJ2Dsm7VhKYb54OdZsLFGtyyfZc3FEN9oZVYHLb/fdXuh2AOom3k+Z
	 iOcC9zUn0HMrPF9uAbH7KaeiioheDPskayq1zYS49fIDLgT0rRNQc6TbCk2WYXlmh5EBB
	 M4mUvzUgF/X2XJ9Tq9ptmm/f/SiEMe5JNPz4vQYv+YJzWJWcwhCHE7UfvLr69qz/HdcxL
	 ynFLL0rIKeI8k6ab2aNTYen/eE0aqHHpV79CnQY8KIvOiUFsU/kFrm6OWqpvUZBTO8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=xE92Lq/xUEFkoe/awCp42KEnZHtu3EtDYnHxgLr/4UU=;
	b=AvYnzlPREO8bIWuOvRWw9Ynh7CP97/GwjV+wgUwnKtTF07QNHB5oyKqTlNm3iN7kOpS/
	 YHyicMtEGq09coipzqFOYMUZBqQKXqMqEWpbOIC3FO6oF+kah0y/n+00gSUuvUcCG8HQP
	 cXnKzau0PkmXAzyUfEq2KgYdLJg1in/qq3eMWOApAKoytwqhrY+2Sg+hMSdcgCS8NXOpz
	 +7ZHTyyo4Mus0yM3PkXekozx41jCoeBQ2/Br6K4fZP52pFrvHF0vMDKfs6ucfjhOKvw5U
	 3Bg2+GDfj0nNiwQssqs889wql1hKIRHOS6urN+3gS9QVmm0hsJaoAwnAKYz2qkmvAMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HHT+DeQa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1A3606A322;
	Wed,  2 Dec 2026 20:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HHT+DeQa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796244336; x=1827780336;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xE92Lq/xUEFkoe/awCp42KEnZHtu3EtDYnHxgLr/4UU=;
  b=HHT+DeQaDZGjkDZniZNjGjXySqT6Zi+P7qa+vLhAXy+U0nbXU0A0bqKH
   UyptcrGyKMWbfEo9CIDS5QLzXw+CyfkYchAXlTrkWu9TH9XOGT/8R+0KR
   uSCn+HHSje7J8QBh0NVkBa7HzQ4YkM4CrSkgyzHwLx3W5WHdcpEJEGm4H
   zjuoLx/bdcabKeoIXugB5Fu0jVc88rJmx6zeRWTnvH3bAzIh3WMXmGN+t
   AIfuU7yZdgf8JvNB+tkYM7A03VX7J036hqX/XooGA8MjzxEXUgGe7sf7Y
   b9Ys6CMlz6R5m//WbSi0+UGN4YOwyP5FkCCakFgz8BuJqW9JfvHxNC4Wb
   Q==;
X-CSE-ConnectionGUID: /oyGs23RRTSyVVAWeMCEFw==
X-CSE-MsgGUID: xcFxfP4gSDGlNWvz190aEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5070191"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5070191"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:45:32 -0800
X-CSE-ConnectionGUID: yOPz/NXFQ+aahGwI9A/cBw==
X-CSE-MsgGUID: dcNKkp6WSEC7ZaGBaJshsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15595424"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:45:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:45:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 12:45:32 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.24) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:45:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZZRt/xyTxJiCqlWaAs0DNv8sEpjn7KtrC056Ev83kIcmPnObBGKQYpLDac2Uf/XwhgYLL9SsRszLObSeDJxn7HsO332n6XM6YtCV6cqzooDe5TOwLFac9COFusluNlPiDVdArH3IRRPz9pNIVXzjQEipwsWwCv3/ltTV+eWiOzjlfjq0UIyzANULBx4Op2aiDXZjLJVOGa79rXHwnuyjaFQxjcVcDEB3V+ZEPE32wGN+iYgxQJNHOjw8R6D3RM2cvRKwfpt5vg1iWfXXCq8hHajJmH/on3/m1IA3UNvQe0fM9ixOPOrVGEVfQ/rPvURhYVJbTF9UEc1r5iKp18i7Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xE92Lq/xUEFkoe/awCp42KEnZHtu3EtDYnHxgLr/4UU=;
 b=sSrUp95yvXSKAMamyaVQrsPXpIz0gE9xZwlgxnj21gbIbDLXIz/eRPkZQ+m/PkCTJ+q0MJkum7JlzqWIPYH5AC7cHgu6Lk1G1dUsunwLA18ze8iOJ/J6rSF4qt35RijcLeP9Ayvtfa/j07rs3XoCdlu+vBYI3+hZBiixgfKg+T/fg950JmtiRAuqTvqri2UOB3g14zLVGXotHePZUa2MODvPm08GpCkYlCH+gVAvjyMf9iaGaOMB0fonKALl8yto5II/AeLa2D1aBNoA9IoYwzIWtm0Fxr3C0PFFfLrRHq7kI52bRNNXyk+PB9ubYVr/79i6pDht5qoTFhoFPIcRLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by IA1PR11MB7366.namprd11.prod.outlook.com (2603:10b6:208:422::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:45:27 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:45:27 +0000
Message-ID: <b9d17f89-fb9f-4cb5-82d7-94709b71b0ee@intel.com>
Date: Wed, 2 Dec 2026 12:45:24 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] KVM: VMX: Add support for the secondary VM-exit
 controls
To: "Chang S. Bae" <chang.seok.bae@intel.com>, <kvm@vger.kernel.org>
CC: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Zhao Liu <zhao1.liu@intel.com>, Jon Kohler
	<jon@nutanix.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261126022743.4082392-1-sohil.mehta@intel.com>
 <20261126022743.4082392-2-sohil.mehta@intel.com>
 <2f9ae103-99c6-4830-afcd-43715075b86c@intel.com>
Content-Language: en-US
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <2f9ae103-99c6-4830-afcd-43715075b86c@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH0PR13CA0013.namprd13.prod.outlook.com
 (2603:10b6:510:343::12) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|IA1PR11MB7366:EE_
X-MS-Office365-Filtering-Correlation-Id: 7067836b-a5a2-459c-36b0-08df50b53221
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|7416014|261028144727099003|10067099003|56012099006|261022075727099003|261009223027099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: WZhOfAMozDZTzgPgAUql6HUV7iZRdndc+3nCEoi5Tx5vZjOzxjD80VKhNoK30UtYsQK/eKtkhuGBLd0a9V3GG9vryBfQ1oOtmyeShGKULS/IQDuUTsvghc2u6fbxan7sofc809mo3laXWXcR47o3zgnGBcQlKX1L5uRZ9Tk0zhewqdW8Vn6VEbiBaHjJgTsGRuyNJnHLuUzur0u3tDUiDom5M2Ju/nS7o6KQ1Yyg90fum8IXTiw07a0jsvNr7149iRJrnN10CGhTMLfRa21wXE025rboUm+4WoTE3gZepwt2e20Yk/kzDsnLCn90L0sn8v20/iA5B2vAwSbnXJLm9P4nEhdBQPMTLNyVuVWgfImCbCiU/VrVJCCPL393Mb8WBgXjjfFlaU+uKHR/0NACb6mFX3uBzPJ7VfiMnEvpy9OxvL/C++vroWhfpTFS6OAE40tsSSX0ocNnf7dIHhdXmdYVcBS3RGtfKCPs5iyJEib9WjmDC20WJtWzum5ON8zfgOLia29Fn0XQasdY6wCqJAN/QAJGX82pjd1Xu6caoZ8Mv+6Ehm75ca6y0v2zG3SClPrqbFd+JOYuZL9+oDqntMj7XNdRDzMAPoRmaCihehUnh1mjRVIxlxibTYtSJye6
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(7416014)(261028144727099003)(10067099003)(56012099006)(261022075727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OG5Ock9qTkFibU5xcHhURFRHb3dDUGhXQWVqM0JXSTc1UnhzY2RRTEdyUUcz?=
 =?utf-8?B?bjY1aStHOFU3TERUN2Q2dkwrZDg0WWtuVTkyNjAxeXVjZjNkM0FlTnI1UGox?=
 =?utf-8?B?RDI5ZWVYRmhNVy92U3cyOGJ1SzhwbVdQSXpoUFFJdkFPdXdqR2NyZ1B3OEJp?=
 =?utf-8?B?dWFNd091aUxQaXREaGZvQVJsVEoyWTYvbngraUl3bGZFV0lONHlua2lGZlNa?=
 =?utf-8?B?U2k1Nys2RitpeVZqcVBmbit5b2dnK1NFVDc1SnpEd1hTMjFEZWZydHFGZC9w?=
 =?utf-8?B?a0JTa0pNcWMwUFg3YlZ2NVlQSTZ6NHZmbTYzNkhLZ2lxekpMaG9TTUpXR2VL?=
 =?utf-8?B?RU85SzFKejFJZmFnVXlqMkdkdFk0N2JGNDYwNXZXZkcwZFFMSlZzS1RaNUlG?=
 =?utf-8?B?MWpuRHpKN3h1RjRySWZ4YWszU0RsdEI0dUF3K1QyZWxuR3VlSkZyL2s1UTFs?=
 =?utf-8?B?d1dsbC85L0tHZDdwWVI4UmZFWXlkYll4VGJrVWYxYVRqL1lZRUdIRU9VOE5s?=
 =?utf-8?B?N3F3MzJMNHFocm9XQnp5ZWRkWlJHeFV5S2EzMWpVV0pDcnU0WFNxUlpkNVBU?=
 =?utf-8?B?OWpXZDQ5SHVzRzdKYTZsc1pxazFnQndXUno1VCszVTJ5eFNVQXZscWE2RFVR?=
 =?utf-8?B?anFYZktHLzhHSHk5NHNjQ2lHWmdSOWxndUdyRWpCTzJWMi8xM3MrZEpaaFBj?=
 =?utf-8?B?RTlPd1FGTjFiS0tRV2lKWXFhbXRyUTJNVkNZeW4yWHpJalYrcllCbHBzK0FT?=
 =?utf-8?B?RmRsUGFaOGdCQ3NqcVI0d296OFBqMjVlTHlNQnJKb05pZjZwSmJ6Q2FISGli?=
 =?utf-8?B?MWNlSHJpU2JaMXVkY045MGZ3UXd5aVRFZUlGR2h4WE9WdUx6b2J0akFxdVJS?=
 =?utf-8?B?WXFoNXd3eUpzYWZwVjRGbG5JRFdaRzM1WnE2aW1ZZGYvam9xRVA1dmpmMTdU?=
 =?utf-8?B?UHdraWJCVlZlejlpM1RkTzF4TzU0bWZkWHp3K2VwWEpqN25XOHJuWmlYalY3?=
 =?utf-8?B?UE5TckJoZXZGTEE4MnYxNy9Cc080VCtnN3Z5YW9VekdScGNSbDRFdzNKYmZj?=
 =?utf-8?B?cFlCOFJURVFZODNBMjIrZDducTJjQXhUNG9NemFjRFR6MUxmaE16dDFlNzFs?=
 =?utf-8?B?Z050QitPNkt3SjdwNnJ1c0ozQVhpNk1rdUx2blUyVlh4dXhqek95UTB5ZVBq?=
 =?utf-8?B?d2RzU3hIYmdMVE05SnhNaDNXNitneWl5VjY5UUlRZnlpYmZORmcyQVVNVTFO?=
 =?utf-8?B?Sm1BMGhTeXE5NXY5endvUFdVL2tKNnJsd0FGay9kQkpyTmozVXlNK0VJN3Qz?=
 =?utf-8?B?dzdnSHc2SjN6UERXRGN3cHA3enB1dWxCcUFERUExa3UvUmdZVDAvRUZmSUV6?=
 =?utf-8?B?aHRydFMzNi9ZOTc4U3ROZDRvSlN0YXlmMVZFSmp3UmlUWmV5d3lnSFpMSEt0?=
 =?utf-8?B?Z2dTZk5GdGFNZmZra0kwN3hScVFIbzlvWTFqQTVLS05UWnU4SE9nUzRQTlJ0?=
 =?utf-8?B?V1kwbjlyQ0hTbnB3V0FZT1RNT2FhVndjeGxpMnZLSkhjdlJMWXBPN3IyWWZW?=
 =?utf-8?B?eERqNW5HTXB6ZzdRWm5YTEJKMlhJYU5HbXllRWdvWHZ5ZXZ1QXYya3I4YTgz?=
 =?utf-8?B?Z054TkQrQTdvWldtR1FjTHgrbjN2MWo4cDJjNUJHelpUK2hiLy84VmRLbGg0?=
 =?utf-8?B?K1lsNUJrMS8vVFYzcW1NdUNndjE1d0p1UTRhaXlxd3ozUUwyd1BGSzRpSzdw?=
 =?utf-8?B?OWxuYjVxdUU2Z082cUgvbG1wbVpwYWwybXA3OEZ5ZmxrQTNXbE02S005WjNl?=
 =?utf-8?B?M2JIWE1pcU9vUTg5UHZvOWJ2dHFhWHRUSmFJQTYxYWRQZjFrNW5FYjBJdnFZ?=
 =?utf-8?B?Wnh0U2ptOUd1blpYWWhlclZxZjhUaDV5alkzR29MRFZYQkM0QnlqZjlVNXpO?=
 =?utf-8?B?TmZwdVo2ZHkyUDN1eGZkQ0RpbkNzN09sZ3RQcnMzSVBkamd5YUI1VTYzZkhW?=
 =?utf-8?B?THVRZWxORm54Y0s2Ui8yUXJza2h2VFRtZWxUNUljV1VoTWkwWDRIRUt4cHBh?=
 =?utf-8?B?MklhU0hZNDVsU3NuR2JqTlhSUys4TGVWTVY1ZDRTL2syd3hDU0dJVGt2blF0?=
 =?utf-8?B?TlZHZ2RpYUkzS0lqbytORjBYSEtGQnlnbDRBazNQMGduY0FyS0RRUk9HWnIz?=
 =?utf-8?B?OUpuVkZiajIwcTJjNzFBUVpKaFFFbEUvYUxyaGUySHk1RkhpZDA0eHUyVXdo?=
 =?utf-8?B?R3ZRbGxBVXJWUEUvRVduZng0VEZEQjhjeHNRWFQ3L0IzYjJySGtKYzJWOTlo?=
 =?utf-8?B?TnRBVlVoQng1aVFNVXlrU0hRcGVrVEJpZVhRTW11VzdGZUxTNXdPQT09?=
X-Exchange-RoutingPolicyChecked: XQ9Q64OB7nko/2lBCIduI7YfMBiIQj4GOAZ1mm5XFLKp0cVS1OoeDOP3rVC5J84+yfSEbAR8kE4IaWebo4XuG0BrLiGOmV2gRo2MwzVMhJuuFzbDtIMPQfQh4gPuI4i5igplRI0c9NqamzPpTt5vsS/wNhTkB1mgRBbBk6GqM2pkFHdDPsfau3s9OXWLeKYjoZbCPB14fNi5VL2ZRYDqlfy95zU0RIuMTbfk2vjJPjZ4uAOZn1/aeYr0RaT8AF87yW9TxOpft0sYkAuAIgQL7/oRxpC21C4oJh8CfVxSz2vH8AGD2d8EGsz6FBs0mVjta5xwpI9LS0SIQu1UA8bDHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7067836b-a5a2-459c-36b0-08df50b53221
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:45:27.1730
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h/irMXpb51++irRKk+TaUAfMg3m8484xLJbFQVz2vmqE+uBV8xCWNqUEaR/YwDa8uYZk8+dbtLC5Ox7pSagWrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7366
X-OriginatorOrg: intel.com

On 12/2/2026 10:12 AM, Chang S. Bae wrote:
> On 11/25/2026 6:27 PM, Sohil Mehta wrote:
>> From: "Xin Li (Intel)" <xin@zytor.com>
>>
>> The secondary VM-exit controls are a 64-bit VMCS field for controls that
>> no longer fit in the 32-bit primary field. Bit 31 of the primary VM-exit
>> controls activates them. No feature KVM supports uses any of these
>> controls yet, but the upcoming FRED KVM support is planning to use them.
> 
> This reads more like background explaining what the secondary controls
> are than a description of what the patch actually does, so looks
> misaligned with the guidline in:
> 
>   https://docs.kernel.org/process/maintainer-kvm-x86.html
> 

Yeah, core x86 habits :) I thought the intro paragraph was short enough
that it can be easily skimmed.

>   Changelog
>   ... lead with a short blurb on the actual changes, and then follow up
>   with the context and background.
> 
> Based on what I understood, perhaps something like:
> 
>   Support the new 64-bit secondary VM-exit controls in VMCS
>   configuration and its shadow data. Activate the controls in vmcs01
>   whenever hardware supports them, and copy them into vmcs02.
> 

Sure, I can add a small blurb in the beginning.

> I also think the subject could be simply:
> 
>   KVM: nVMX: Support the secondary VM-exit controls
> 

Why the nVMX? Most of the patch is VMX. It does touch vmcs02, but only
so that L0's own controls stay in effect while an L2 runs. L1 doesn't
see the field yet. So I think this would be more appropriate:

	KVM: VMX: Support the secondary VM-exit controls


> ...
>> Copy the controls into vmcs02 as well. vmcs02 inherits the activation
>> bit from vmcs01, so without the copy it would run with the secondary
>> controls active but empty. That is harmless while every bit is clear.
>> Once a feature sets one, though, L2 would run with it silently off,
>> leaving the host with L2's state after a VM exit.
> 
> Just to clarify: so, you resolved by copying into vmcs02; otherwise, the
> issue there, right?
> 

Yes, that's right. The issue would only happen once a feature sets a
control.


>> +static u64 vmx_get_initial_secondary_vmexit_ctrl(void)
>> +{
>> +    return vmcs_config.vmexit_2nd_ctrl;
>> +}
>> +
> ...
>> +    if (cpu_has_secondary_vmexit_ctrls())
>> +        secondary_vm_exit_controls_set(vmx,
>> vmx_get_initial_secondary_vmexit_ctrl());
> 
> I was wondering back in V10 why the wrapper is necessary without
> any gating there. 


This is mainly to keep it consistent with vmx_get_initial_vmexit_ctrl().
Also, similar to the primary function, the secondary will likely mask
features out in the future. So, adding the wrapper now would avoid the
churn.


> This seems readable to me:
> 
>   secondary_vm_exit_controls_set(vmx, vmcs_config.vmexit_2nd_ctrl);
> 
