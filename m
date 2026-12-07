Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605584;
	b=tr9KTTHB3/UqdH0GaFGobsd6Cn7WyPRt/7O0ZXU5SP071P0QHT+9WSFe9/2SjlqPscIU
	 OHFZ1i4NClx1VY0LMoWHMwtGsHQwKR4tA3U1BFrQhdMES4cu5J2Oo8PpQgzW1djMkCqvF
	 06ZrBbOIu2UuPRW+eSXRpL5QiYKl5khgBYVG8iYP77MeSnfeTHxuQS3f9rHkrxaKxTOTh
	 Z9CYVe1uzgnzOhjoAYG3noTtoEDl7NqgHJxKOmF6WsO9453WZneQcBq3QbijMu4avTMzu
	 PpZd2G2RxjEQldmYq2NmuiSIT6w9Gsl8DD0qlydPmKWiemanlSCRYjFvWSoYxL9VGYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605584;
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
	bh=82/ntqtZlOV+cruP9AnUtZsJs0J1+TeUcs7KarAR9sE=;
	b=LH82L6fXgPM6iONbYlmmC/q/TciFph4zYddysRmKe7R7w0MyKuqRzUBbmd+94xqajsGl
	 F7/mSryH4OaQT1Zgg1kTX8nL3qzQUcbu3KFwFf9k2xcsIPbbSJyCRA0i5LNCZkYnQmWVO
	 cD3f6ATU2rWpTbGnTElIjTXEDnOzIrNrZpRmDJI7FRRScx+YsSUeEqyUpBegIpx1QNmH+
	 z1PhCzhvUWR05KwqkVEZ20wmrJa+1zqhdRgYIXRXRhskpvbJlTxD3xnmySlrB5BjKZEqx
	 w145Wu8lkphSxCRXU6pfp0q1602R4zBVXCn/rG0iS78OF/rkJ+NDykF+gCXjWQm/p7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFuDuXaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEA4606A321;
	Mon,  7 Dec 2026 01:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEA4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFuDuXaQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605584; x=1828141584;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=82/ntqtZlOV+cruP9AnUtZsJs0J1+TeUcs7KarAR9sE=;
  b=QFuDuXaQxPeEu7rPUrxYXwWsdr/aMuONFx4chL0sLXDYQLyvXxRhF/QJ
   BYPj21DGPg3gyH+D7uKlTwY3VoIjSoTmpz6ej8tVbeQOvgA6lm7nhgFde
   HRUd1/2oqAVwPe3tSN46Q2DgYWmf+dfzhHeTQtngbY48b3LcjYxWl1EqL
   QVupJz6II9VFwxKtOKwK9DOhcku6DGJJ4LMYuAUUlcaC5vSbyofOS+wVL
   oZvKQiDRr6BF49IIvXXQtAtsppQGXSLKA5JYAv0HEY9D2GtNMAh66HOi5
   m12XeSwaHEVbBmmC+zhm6Qjo+CGb+KsLTEvSFWAXL7O1pOvoTsW3E3YyH
   g==;
X-CSE-ConnectionGUID: vtwNIFdrQ465IKmdlxqweA==
X-CSE-MsgGUID: mt/oVHfPRTCQiXbtpWaGFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5484501"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5484501"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:06:23 -0800
X-CSE-ConnectionGUID: JzdC345zRLaRSmlgvwS8og==
X-CSE-MsgGUID: T+5dtQzoQ3qg+xPbppT9cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="6029431"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:06:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 17:06:19 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 17:06:19 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.50) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 17:06:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FO7VcszoAMtMo7DzzEc1i0RJ37e7wdzWvQM9PoQvN4twP/24q0fwgYR/eWyG2Sy91q+sNxWa/yBRWQv46izO48NWQWFfmYe/l0qrcT3PC/YcbAexMMp8V7xRt5jOgdLKM3pRzn0HALdKB1kPq9wroRZEIYbItnuyQHa/+oNu6lDTgvlKng4R89wzoek9n20s4W8Zq+duOYu8Q4iXx1KA48oMutvcz7uXwCkgv7AQeM3ffja11XtwBF5iVCa95hll+J4zciX3AN/0JokYm8PhXuly7KW8E8tMsKNv5c562tuf88Bz0CidR40NmP0QSb+YPHl/jQGJtcC4AiGeGX2s5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=82/ntqtZlOV+cruP9AnUtZsJs0J1+TeUcs7KarAR9sE=;
 b=nQrGxilrmFRmfNmawvleGrqTFCKi4YucHIfmokdLPZ72wse1eDf71lN2rWMzhPoBtqMTjPMc3xLBZT4zulyGu6kLw89PrgD+9P3YLLR0wwKqghvbA7nJVT8CiyQw+N7UkWgD7yR6nN8g/ajvwXAKQxSwsBMLjKDOVaCOvGZa2zzz4rGXNv2QSbVlJtY8Zc/kZb8bVIzoyO3pdkz1avj4vrJ9ySBTrYta6H+/iBfuPymMfO5+mSShkKnX8OkyfO66ZY9Y5cOhUOuAbxUrD6cO3YmaYLaz+AMEL2zPOU6QEK77dXsUshwEhY2oD8nBXToCozO2EE/99Yqdul72jlq97Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by PH0PR11MB7168.namprd11.prod.outlook.com (2603:10b6:510:1e9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:06:02 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:06:02 +0000
Message-ID: <4d63979c-d954-401a-8873-672793b9e5a0@intel.com>
Date: Sun, 6 Dec 2026 17:06:00 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] KVM: VMX: Re-inject an ICEBP #DB as a privileged
 software exception
Content-Language: en-US
To: Chao Gao <chao.gao@intel.com>
CC: <sashiko-reviews@lists.linux.dev>, <kvm@vger.kernel.org>, Paolo Bonzini
	<pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan
	<skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Peter Zijlstra <peterz@infradead.org>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Tom Lendacky <thomas.lendacky@amd.com>, "Nikunj
 A Dadhania" <nikunj@amd.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>,
	"David Woodhouse" <dwmw@amazon.co.uk>, Binbin Wu <binbin.wu@linux.intel.com>,
	"Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Yosry Ahmed <yosry@kernel.org>, David Matlack
	<dmatlack@google.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>
References: <20261202080224.4165883-1-sohil.mehta@intel.com>
 <20261202080224.4165883-4-sohil.mehta@intel.com>
 <sashiko-outbox-245215@kernel.org>
 <6294e225-2479-4bfc-b4d5-60d290f74009@intel.com> <axKoj_4-YB2OhuHC@intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <axKoj_4-YB2OhuHC@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0191.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::16) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|PH0PR11MB7168:EE_
X-MS-Office365-Filtering-Correlation-Id: dec9d644-a0a7-4e9a-446f-08df53fe4313
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|4143699003|11063799006|6133799003|261021123027099003|261021121427099003|261102123227099003|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: PDSoflnt2slBb9MrylHKyCtHjX6+p1xU8a/D7S9ofvaYdXZtE0fm4UqoZl61F2jzx6Y7t5AMmSRQiwMx/rAJsM9n6w2NqtTI1a1GL0KDQTYNcAl+K86wh2nVzAHbNNiiday7tiFLnu/jmYaVCKXnnDB16fpKrdUpc4rAdCA3PFk0SijxkoGQxgeCuEQPdYpzzOXCkRGnyw6C10KxWPBeafTGgO91U2udyE/oVbabsBziowUBn2NJfq249yEfMIPzsQqxC7HetWZQ62LmKVUAdIqpe8n0+mceG3oF7kUfgrnFwt83scyLZY1hnyjgZxCrm/fXGmTGuKiqjA9jzd0l8Ou40UbK7wEqOKK02orPDGGnDQsrzBeTxc4WTVVPYhynhn/jV6YWADBywa85LLb+UQ7v0bQ3cF338OwBoryKYX62eywR0g3BECbdY/lUOap5FScx1x5K1kDIOmDv5VjLh6s7EVvtehw7IKR/mrnvMi9XZzdwMIvstB/RdUkNZnZKcNlI1oEU5Q+2s49c76rMdR3uzb6A1U0yLZmpYLacWgSonkTBvKA198EJ6LaCkQHfmlUDM61+bvMqof3F4uN09wRSjo/t7LboG8H+sZrHJ6ec5/7SSKXKA3AceulKMvwDay9hifjuzs2tb4vy0fhsyxzQUaoCEkfWsL6UeSSO3CM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MlF1RFZHSGx6WDFRRjZWaHc2T3lhZDJvZnMrVXFrdlpLNTdKTzdOVGtoVEN3?=
 =?utf-8?B?RmpIYzRPOWt1TWxEWFUyTHo1bnVwakVLNmFVK3pHSjFhQzgwNm1YUUc4K3Zu?=
 =?utf-8?B?ZjFkNzhSSWxzcWZQTGpzU01qQ0ZDZUtCWVFyVEtiZThyU05rRFdhLzNwL0hn?=
 =?utf-8?B?dmRINGpIRFlkY1FvdnpJTnVvMDdueWtyTHlkRUtXMThBWlBYb0szVVFab3Iy?=
 =?utf-8?B?NHJiVXZyYStGWUs4alBwMlFRSUE3bXJ4bFJLenUwa1VvTW5DUW5RZ2pFL01M?=
 =?utf-8?B?ZUFnY01GVjh4ajZnUmYxZ0MrL01HOVJVRk9ETGp1c2xHVTZCb3U4aVdzb3dv?=
 =?utf-8?B?M1d4Q1VNMnVVN0diVWErZjhrZFZyZmwvLzlHWnIzSitwRmhjVEdIYUl4MXRv?=
 =?utf-8?B?SW1CYWtpcFExQ280ZjNsKzFWZ3UzWVZrVGZkYVc1enZFclNjbk55MVZ1bE9h?=
 =?utf-8?B?MEFuaEFnUUJ5elQyQWVyMUxqTWdjSUQ2MHI3MmR1MEZ5Vkp2ZHVEK0NmN3RP?=
 =?utf-8?B?WEQrQVJYODgwRHZzczg5emZBS1ZaOUwrWDU5OVNlK0hLenhDek4xMFJndkds?=
 =?utf-8?B?dUpuY3NselBteVVmY1BNYVpCVVVkQ0ZZUFJVa0VmL1c5ZGxEUU82QnBQa2hF?=
 =?utf-8?B?MXZNOFZyaHdFb3gvdjNXNlhncm91czFaMkxockxSUmlxbEdpNG1yYzFMM2kr?=
 =?utf-8?B?WFNldmZ6WExNRmRVRlMrSndTd2JSTmd6WWxVR3B4djBEU2Fva2tEWWxBd0ZU?=
 =?utf-8?B?Q2RPVVdpd2JTVzd5NmlMV3ZLemlvUEFBOGhDTFFZRFlnQ2hxVmtHencraDNC?=
 =?utf-8?B?ZXZscHNXVmoyZU8rSytpcHFxQitrTEs5WXhzZmVMMUppa0ZZOEVqYzFmbEVE?=
 =?utf-8?B?M0RQa3ZTa3BidU9OMnd2Q1lhcW9yTDljN1d4RHRESFNkeFZpditJM3pYdFha?=
 =?utf-8?B?ZDZFbUpOblgxT2RFTWE4YytoOWhwYmcxUmhqcFZudHRnSkl5MW8wZ1FvODc0?=
 =?utf-8?B?QlpHQjMyU1JBdGJOajIyQ05QaW80dEozZkd5MWp5cVBESmhQU0FIV1JkaUtH?=
 =?utf-8?B?TFRhSnhYdkFndDBEcFlaUjFWUHFuay9EcFVmZisrbVduTW5RZmtNQTRTQyts?=
 =?utf-8?B?Um9EcmhuZjc0OGhsRG1wZ0pNZjI1SDdLLy81Y1ArOWxNbXFVNHFCWGFlM292?=
 =?utf-8?B?cFJOVlNMTFFUNlhDRHdlQmpnbllaVHlNRmNvdWVoQlhEcStFMStkT29kSEJE?=
 =?utf-8?B?dENvbzV5clJYVlAwbXRHRTArTzQ5bDZhd2cxSVBRdSt6RW9qbmgwZkdWbEFU?=
 =?utf-8?B?clpIUUNqS0c3a2QrVWgybVB0TEFMOEgxYlQ3ZVN5d1dqbW0vMVFjZWlHS2pv?=
 =?utf-8?B?Zm1VWFV4YUJMWkJVVytzVmRMR2pCRzR1a0VTeGU2cEZ5VnFpakZKZHpFc1RU?=
 =?utf-8?B?OHZGSnNmbUFLeXhCaFphRVlNTWM4ZFd4cEFwM01kcEdrRGI1L2ljOXBaR25o?=
 =?utf-8?B?WERnSlpBd2RCSnFKTVdPWmREci8xRmVPTmJjMnZTQTIwaWw0enVIQU9xVktH?=
 =?utf-8?B?MlRic1VYd0R3Q0xnVXo3TzhOREhhQ2FmQnFSVGkvOFd6eHphd0l3YUdGWUov?=
 =?utf-8?B?dEdLWlIvZmFUMkpXcC9tTlVYZkZCTExENjJ1elE2UFg1V0dNZ3RtSExVU0k2?=
 =?utf-8?B?akIyMWVWNGhLOUthQmt4dG1rVmMweTNvZS92RTh2YWhLeHRUanJ0aTJRaXFR?=
 =?utf-8?B?QWx4MTY1L2lJcWJiUnlkN09IblRMNG54bFc2QmorMWpCM1I0QnByc3Rrbzlm?=
 =?utf-8?B?MUVGUWJxV2lHN09xM1VveXdjNzJtQ2tNVEgveFVLSjRUZ2o5b0FnMlRXeTN3?=
 =?utf-8?B?M2x5UkFjd2JWQUJieEZGckRONmlnOEhCUnpvZkp0L1AwRmVSSzdUYzhkaFpC?=
 =?utf-8?B?eHg2ZDJkMFdjRllzcC82Mkx0R1lZK1ZlNE1DS1V1Szd6Q1pKYjcyZHdxL2d2?=
 =?utf-8?B?MU9NbS9mcEc5cVhMWjNjbndjbFNtQTFlQVNJT3NRYWp2R1FaeHM3aDFONjk5?=
 =?utf-8?B?UGdpRWl0S0xKeTZpUkJLZU14WittT2dJS2ZZOHh0OWd4dDdiRDJHd3JDTlpl?=
 =?utf-8?B?eTczQms5aE5uYjZmYUdGNzA1bDN5Y1JUaDIvZ21nN1lNc1NPRVliR1RJWUpW?=
 =?utf-8?B?a2ExUldXQitXYTdjNk0vdFFjY0ZPTWtQQlh5c3VhcmoyMDBTbloxWFRKNHVY?=
 =?utf-8?B?VFMzQjVBZDA1TjlKajZLdjZZV2MzQjllREJWY3dHNnl0RVZ6S2UxZWxBNVFE?=
 =?utf-8?B?UTloQWpkZWpXTHBZcVlXWnptVjdUSjRwY05rR0JGM2xjaDlSK0RWZz09?=
X-Exchange-RoutingPolicyChecked: ZnxSr9MvW8+2V53u8X5nTPxUdNXkFDkxiM3htAirApG2DTu50gVnhyYE6lfpp8onPGztCDcUPy7sNy0MR6r+tyrYoZkWRhgsO2hcqamtS8G7EologaoCKZ74MADqSNhq9NA9AhBGsqsxlluhKU53JEv569N4VsoriyNAnG5bCuPCsBN36xE8tWqXb++M7rfPA8aUPyGGzaxWogTf/0A0R0tGhRm33ERk+Z1xdsBjagcP5XBOIwT3Q3beYctwYOfpZq0YYGk8P3mB8sWvBJWmWifLkpyPvJTdX6+LaCH+hDBmlbd/d4THmtcj5rRlxWkafyO7zQDcmYylyoHz/jhDlw==
X-MS-Exchange-CrossTenant-Network-Message-Id: dec9d644-a0a7-4e9a-446f-08df53fe4313
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:06:02.4065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YB4j5FIz9Xm2YNiRWar+GTFGVLafPthY5JMhGxKGxaSYlqyRujpROqSdc0kFQdSRimrETG8GbO4VjXrYKVSKyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7168
X-OriginatorOrg: intel.com

On 12/4/2026 3:48 AM, Chao Gao wrote:

> I think it can be guest visible. After a restore, if an interrupt is
> injected before the guest re-executes the ICEBP, the interrupt handler
> can see the wrong DR6.
> 
> I am not sure how severe it is, though.
> 
>> This isn't really my area of expertise, so I would appreciate feedback
>> on this. Does this seem worth fixing?
> 
> I think it is worth fixing. It isn't about how much impact a wrong DR6 has.
> The logic of delivering the payload early should be explainable, and it
> should only apply to hardware exceptions. Software exceptions, including
> privileged ones, aren't saved/restored, so there is no reason to deliver
> their payload early at all.

Thank you for the feedback! Yes, doing it consistently makes sense to
me. I'll give it a try. Hopefully, this can all be sanely implemented.
