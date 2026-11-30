Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796082193;
	b=DplxoD77TF/evsYxUd17AB2pOTS8cb5oUv/d47WX1J/1NLlGtS0anLntB5wny2385+Wi
	 n0t5tgeshfL7HPXp5gkvyTcgZuM1f6iij3BSrHzScTusbmQV6f94j/6aumwBMMiaBEjG5
	 yKJxvkpmZPGHoV8p5b09FQHRBvnnDMV4SDroIAF7jKm76SJ1sXxom8kUzULfunz98hsX6
	 TX0JQhVKUr+ZgpWABJF3QN5BMJI0NMR2OkkadJSsj2xoBVdeHKIgQjhc4yV63/5jgV7rR
	 Uq+rB/lTcqBs3h1RrkyFT/EgTJ9Qze64zDkIcVntTbtnBWV83ClZzc67b1rbChPX/OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082193;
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
	bh=s3ikZGZqWnIaG3uJ2pptIFHndcIX2PRX5Avzd9T+d6Q=;
	b=3w8+u9RlLJL0GU7pT5KJGLpXfXe7B1R/jL/k1eGl5FIWBqbD/BW3mZXIcjsgqYufBxM+
	 tMsvVLtq/kQgi843I8YI4qvmzc+dUzl6QUDaCxj9RM6ujiFAqeJISvSm3fvt/CI7v2q5f
	 /mIVP2XqZ909+SOwSx1HvF7WQIFCPs6YtZacThwl7UxDR8e5zbLN1jJN49z7RahmQxcv7
	 UL68iY5VajH/6JMv2pDvlTdzQltvfH1TwB37syEn8Go9YWmnqcQHTWlCfwUQaJkdm2V/I
	 UVM5WLZLmDNnLeQac/QQbAF3JicNMFHHvZwvqV9wa9MoxJB5Y0A/kSvjl1J65FGeS1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IwpfGGXU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9A2606A31A;
	Mon, 30 Nov 2026 23:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IwpfGGXU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796082188; x=1827618188;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=s3ikZGZqWnIaG3uJ2pptIFHndcIX2PRX5Avzd9T+d6Q=;
  b=IwpfGGXUYE8FkCMmS3r0VEOvmD2AujebYo/IxTGIp5qAzx3qqKxKUf1G
   bksVkz5REcbhEAwt0fjTWLEbR9yfAojEk2jN4MUMCWKf9ccRMjuP+6bnB
   AMiEnX07ISlEWVW/e757s8YcFH/jQOpVPgaxoJD3Bcc3EKSBEBHESsoH9
   ytDxJE7+pnFO/J9FWTUWSMWyZvM9e0GZMr1+JV7QRWXAKn3fG6oZAUo/R
   xuWxT35esdAKKA3eM2qowcDvdrrhj9ajevsTfydgK/l4YTDFz/AsYef6J
   cykLruW09POa4W8EhhT8ckHaBpNivKjiPEh0HLC351Ya64nX6vuR22T6o
   w==;
X-CSE-ConnectionGUID: ji+e7GgFT42vsUS6pK930g==
X-CSE-MsgGUID: XIO3DQowRci6SFJvCw809Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4843507"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4843507"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:43:07 -0800
X-CSE-ConnectionGUID: rB18NpZlSLW45NHeMGRz8w==
X-CSE-MsgGUID: pKn84bdxRBiT0ZUIVy0rvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13071466"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:43:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:43:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:43:06 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.40)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:43:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PbnSoUT4J5jUFDiPtctYxfjpzLRzrti4k3TdCdlwpewoPN9xWsUQ3vaH0jGfRdwi4Sa0kYQS707bQscBgLC6WNqQ+KvzvLmL19z6prM9O/wswU7EESDSPIb4BfeN9Eg39P2Ws1bRtau6HFEwG+U+WeiwuQdxOstaA1Gh74tuHvO468QYB/ojyTsIu6gkoqbd/2PwGmynDVQF7YcHjKQO5hHuhj9xD2/USjJeYoWHl7sXbA1u2GJNO9TZqWdR2gg80Iz29CoDHXbmfc8AFRkS3aO4JLBLlSqPhpiwmiIxnHBJspN9MvPwDouB1fyHK1Fa+lISniqzp9PPjODHFjsRyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s3ikZGZqWnIaG3uJ2pptIFHndcIX2PRX5Avzd9T+d6Q=;
 b=oOzn1uEuECr7iWgtHJ9eIhQGIDEOyWkjY0wA9Yyjynskc0Wftyk+0cApRxjlRT31SKeIAknZ/Qswu4wX/imrvPrV5R7FMMIlmS7GPpV14HBXJAswZrrutQe9jKq2VPYWSDFcP/xJg6e7i2Ci3VddtOZfpdrGQcXj4mdIyts9GtWg3QWSeCXmRRLyUEC2Awv/31R8IDCJi6ZwOGtWNNPT/eYKh+aDwmMihB6nwkl4NfPhFlWrYoIPmeGEnDFQ1SvH9iQRtpnw+DpjDL/h/ORkefoedd4QYz5Ura1t8FtrypdLwQyLKU8dV5dHBbq/lpUuutBpKWHCceLHqaQ3uQWtfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by CH3PR11MB8775.namprd11.prod.outlook.com (2603:10b6:610:1c7::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 23:43:03 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:43:03 +0000
Message-ID: <e618f284-c9ab-4655-a80c-0acc915dc275@intel.com>
Date: Mon, 30 Nov 2026 15:43:01 -0800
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
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <1a3ebcfc-dbb0-48eb-9674-7c34e5fdcb2d@intel.com>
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|CH3PR11MB8775:EE_
X-MS-Office365-Filtering-Correlation-Id: 09e67c1c-b5e2-4b13-b1a4-08df4f3bacd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|10067099003|56012099006|261026121527099003|261022075727099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: K7VAJXlv2JziouXkHROuvGWyqnTi/VtLRAbTPyK+I2oZXRaA6OdPqiz7w+N/50913CLZfk/a5+N6+lk1Zc90JGQAf21emTv3c8vwpBdmIkLKnsYDz+2Q46HKLYXs053441KL0Zsj6rvRcErsZ2pFJUj4DS3BH5bIkem7zfTAh6xgnpA2NShRxH8QShN/C8s7F/4epJ2ZT8kC8rYSzNMpWJTpjficGWkNFGtjODLX8jIXpfeiljZ7tKq3h4gTR8+PEg7HIUPUKXpwNI7VxMIZpwnAWin7TeyeKOHlym00DfX+kgupoz4mW0qHEG2sjoPLf4B0JcH++NavxPNtFYvpvtUlrgjJr2PDA7WJFCmkEJa8PbbBePysYOUVOohFEAWc10YC9d64TLnCXbwX2J/2s/q5bvLjQe7gktwmyg58XC6qp6ppJgpQAfo7Lq9sW9oF8CerHJALSo8aR3CgO5DUB4qoY3RL9v6gF40LHoftrDfynfK52DnvhAH773lXXrUr+kO2KPWDq0+hOLNmn9fZHIFT77or7Ce7g+WkrEpcV331zIG7VHcTW7MrdbIyQNubeCMESp9IUljea0tdk4S4BKf4391gMxcIymiCx0GrbNezcrHBP3M9hTkT7RBZP8P3s9MD9PTq3eGEs/17ATYvOYe5J4VFYMv6DdZU0gF1cNo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WXBIZm5WcU5Vd003VG90K1VMQXN6UEc2N1R1SjRkdUF2RTh4MnkxV1JwZ0cr?=
 =?utf-8?B?dTk4NzlmVkRnMlFGMjU3SExseFNKVTZaZGhwSENYTzh2NkFVRXpyelZZOW04?=
 =?utf-8?B?NEZ1QTdIT1BPcDhhZkVUWW1vUHUwY3haL3JmNzFDcDJPbU1oMWUwY3EzYW1k?=
 =?utf-8?B?QzBqdW1mbGJsaHI3TTlkZDM5R3JqL2d5dGIrWlNIcmFtdEIwTndtOE5vMGJi?=
 =?utf-8?B?ekVMbXZQb0NhVWxBYUJTNmNVVVVJdUpiQm00QzJOV05MNDJQaDQ1cDlPTGVV?=
 =?utf-8?B?M3FQWjhLNEdUQUVlaHh2K01FcWlmMzRUL0ZTbE82L2NJNFNrR0JaTVNPN2Zt?=
 =?utf-8?B?RU9qYmtZVFNocXpQYkxSZ0xCZXRzOUF6YlVpQVEyckU1RVpsNTJ5ZG9mOHpJ?=
 =?utf-8?B?NXpGQ3lqNVErWkF6aWlrWnhlV0FPOHgyWEEraklYSTducHdRVnFBeXRSRTJL?=
 =?utf-8?B?Q0JtallMOUJPWU5sMy9qYXRDV1RSWTNndGZaUHA4Q2xhemdoMVRQaXJuSVd2?=
 =?utf-8?B?cXdkdmx0UnlaV011WHlQZVlQWFl3Ym40M3dwMW4zYUVXSW91WFdHdjdPZE0y?=
 =?utf-8?B?TjNvQWFTY0x3UTA0R1cwWExGUzVYT0hIVkRmVGx2YkJUM05ISEduc0ZjTW5Z?=
 =?utf-8?B?eW9nSjBnczNWWVZYL2Q1Ti9GWlFRSC9KUnFmZXZCdGJPbURxQkJDTkkvK0xt?=
 =?utf-8?B?UUdZWGRmNVF2bllQUjJoRGgybmVRLzhoWCszRjY5UlVMWlBBQ0xHY2ZReE1j?=
 =?utf-8?B?cVA1RkdXYVJMbHlWWDM3ZndMNmtFTHhTeS80czFSTUYvRTU4Zy96dU9TRVZk?=
 =?utf-8?B?WkxQNXd6cFlnQkd3ZGZmdUozU2xRYlcyaTE2bFl3RjUzR0d0OCt2QUljRWtQ?=
 =?utf-8?B?Z3pRaDZDNlcxWDlqdWg5b0p2YW44ZER4cytZeVVrYkE1TEovd2VTSGV3U1ZF?=
 =?utf-8?B?Wi9PQWlZRkZvbW8yVVpxcE1lRVF6K3JCcnZDak9jSjZVaTB0eGdRcmxweFVu?=
 =?utf-8?B?aVVNbWE2SURTTlRKNDBnaDJYenhhVFhiUkRZTGo1R3I4YVJ1N1k4SFIxL3lh?=
 =?utf-8?B?WnIxR1dxWHB6TjJMY2RVOGh6eWM0ekg4SUhsLytlclVNRVpZV25wWHB3RDQ2?=
 =?utf-8?B?dE5jT1FYUEhNOXlLWTdDOUN2NmZOSi9nQWVWeWp4QVprYndmcGJjQkZSbGF6?=
 =?utf-8?B?NjR3NTdJazU1VHhISWFwL015VTVLMkREUk9mOUxTVnZ4R1N5QmxyclY0M3lP?=
 =?utf-8?B?NzRXWW9xMDJ2RGtGeSs0eWFGbFVOcTM0ZGZzNVBjbnZmWXppUmpRTmhGVkFn?=
 =?utf-8?B?djJFejYwRUpYOEViMFA0RE5WZnJpTzdleUFpQXZuVnZLZ2hzdmlMYzdWVk5a?=
 =?utf-8?B?bDVoVVMvZmZBYWhlREcydXg4dTJnOWVxVDNqa0x6ZmJDYVArRjEzQkVzajdC?=
 =?utf-8?B?ZzF3V1g3TUI3dTFtQ3hvSkVCeXA0S3pyUTYyamppRE84d0RvZFQ2azhMUHQw?=
 =?utf-8?B?SjhOM1BkcitHL0JyT0ZrQnEzR2NVWmpHMkQ0SGY2MmtUNXVVS1RzWWIzSWpl?=
 =?utf-8?B?MXlydjRhYk40UFgzT3R2ZmZUZXdibXdHNWQyWlBDOU5LajBJUkFBbnRFZmtD?=
 =?utf-8?B?SmtsV0dTelY3UzQwKzJpZEZhNVQ1c2ZpOEdTNTNSZm83SlR6N1Y0TU0rVkNN?=
 =?utf-8?B?aGp1TnVzYVNjY1lFTHFEQTU2OXh3ajdRVzg1eGhGbkpoc1hjWis1Q2lSeSti?=
 =?utf-8?B?eEgxMi8rb3JXSEdHbzhsQnRjNjF1NmpkdTk1TE5VRC9id1FOc0tVbmMzTG4z?=
 =?utf-8?B?YlVXUk9EVm9YTHpZQ1UxbzhMbElRcUpSSm9XRDlIWDdkNlAxdWJLT2dzZGR4?=
 =?utf-8?B?S0RqL21JTnJpZ2VTNjdUNlR3bC9IbTNqbDBnWXVpdGhXV2RBb3dEa3FnTGNX?=
 =?utf-8?B?cmdvUEloSVdmd2V5QkIxOTZiQ2NIYk0xWGprVUtZZFU1dUNkT0FPOHlSZ1U2?=
 =?utf-8?B?dHY1Q0prcUlZZ0V1aW5WYWZ5QkJJT2YwYlcrd2R2cm5TbnZjcEVMemNCMElF?=
 =?utf-8?B?ekFjcktSWHZiZTlkR21sQ09NSll0Q3Z0QWhic3FibFpMeUlyc2ZORXpGTUpp?=
 =?utf-8?B?Q0NFYU0ycHRBSWlIRTRMUE5zWmhETXlFaHZFeUV4STE5VitKYVZINzhNeGlI?=
 =?utf-8?B?clJ4em9YcnBqdzZzdGRKZVFJVDZzTXRkYkVPK2RyUzF1ZDEyREh2SHl1MUow?=
 =?utf-8?B?bW1zNFlWOExzdWlTc1Z2Mm84RVZvVnIrcHg5SzcwYXRuL3h5a2lGaE1IMWJ0?=
 =?utf-8?B?MnpJNEhQekxHSm9yWDF3VGtFcVJDTlhKYTN4cDR0RDZHdEc1MVhnZz09?=
X-Exchange-RoutingPolicyChecked: O+560RSOekWucBJ4nwrx6EOB0COniLbzNuomEvltYXwOZyy+UiAepzG09JeNuzhhBi1nUA/cHlcloD4wB72Xmtkf0ctsnWek4L9YE9TkIZf7Ov6pg/iinOWwP3zAOXCxc3rmt4ugHsjzAWzcxj+MCgIV12vO2NXpqNU6aqdDIx2VFbl2A4WfAQrjmtgX2ly5BmGGkSeDcgbV6//qaxYANj2KTPVkUsPTNk9JETGAe36c0Wnvvdo98L0dOeT0CUEs2qtPE8Xs1DOe67KDwUgd5JmxIU+m/0Nccmq3yj7LCYsx1co9M/4nzvQCw4TE36ykeKdv98ihWqkHcw2NYlV09Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09e67c1c-b5e2-4b13-b1a4-08df4f3bacd4
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:43:03.2411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: drYyOov9pacs9DIAiuQt60EBGDy+cxZceWByLAzRgcmsDUEgLdx7sEvtG/wfZ577zcAXT9iFTuhL6wNizSFSyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8775
X-OriginatorOrg: intel.com

On 11/30/2026 3:38 PM, Dave Hansen wrote:
> On 11/30/26 15:18, H. Peter Anvin wrote:
>>> BTW, does the KVM code need the MSR value or does it also need to do a
>>> wrmsr()?
>> It *is* doing a wrmsr? The point is that it doesn't need to do a rdmsr.
> 
> I was just thinking that the redundancy in the use could be removed by
> moving the wrmsr() into the helper. Instead of:
> 
>        wrmsrq(MSR_IA32_FRED_RSP1, this_cpu_fred_sp(MSR_IA32_FRED_RSP1));
> 
> it might make sense for it to look more like:
> 
>        build_fred_sp(MSR_IA32_FRED_RSP1);
> 

KVM doesn't write to the same MSR as the kernel. KVM reads the value and
writes to the VMCS field HOST_IA32_FRED_RSP1.

> and then do the wrmsr() internally. It might be a bit more compact.

