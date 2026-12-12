Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057235;
	b=SihU6OcKfimCjMN1qMitsiU50tF3c4dqNs8y81An5Vsic4jnsLnT2dIw+IMQvIo3SYYf
	 JRjLYkELAOsZZ9lxQTF/diHXY3CseQn9DSuGvPoDuiMsIaMDyS/VLtCz48SCWc8o/USqh
	 eBw87D6VHJjXJhOj4t+hmAa0b/w19xaZVUFIZE5tRMLHP1BLC/NLbWUnSNoyzCv2MVCno
	 FefVnJBiQmeZwkefW8XKfPLajqtAw8L3AcaPCsGjho5BjFsEGOFUrvCmy8RZBWnYZlMS8
	 PEqLLXvvy/PsOwn0o+Sc4d0EDAEwiJ1pEEmFLX2KbzsuaZJcVJsoCAph2PRhiE8jy4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057235;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=rlLPxVM8zpE25a/kMGcbuUYMm0D7B6Bvkck0lyDvoZo=;
	b=lzBRE9/krWPFil3Z21Lt5Z0MNN0TTxSmpDfhgsWSiF77J7JDSR0IkIirEIXOLQxIjeyn
	 HA/UnfrCQF3frzATrerpUZGS11ah2n0YE28kFoWmljUO+wxzo/UJLT4uU3NfDRv/RN+5b
	 jhFAeMW2n8C7u6X1tscklIwRo7hWWHmQyS6ccaq6ojNKZTbJlkhTVBX8CEhEwVr+SZdCC
	 44W6EkJHlNoo00G43n+q4wo8n2IBrfgcs3yw6fM7arKY8cY5L32CRIkYp618ULspCE/gA
	 yVUsIM2Rrfh+G95H0tsRivsv/6TaEJ0hs+I6llPODewXlykdRufuonmslCxR6+2eWhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfznAQiR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21691606A31A;
	Sat, 12 Dec 2026 06:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21691606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfznAQiR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797057235; x=1828593235;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=rlLPxVM8zpE25a/kMGcbuUYMm0D7B6Bvkck0lyDvoZo=;
  b=LfznAQiR0HN7vjdMqDsO6HRg7KENbq8kCT9PlH/43kbCWHsDq78Jf//P
   fw/FfP+hZ/WPwfRr+5yQ76iGQwFWqBJxicHsbdsHv7itH5HQkT72oBT+A
   af2uOejqesPBYKXlloBKbfs+RWHG7QXfaWEt6bs1LwJH67lXgdHlTWCAK
   2D4+npfDgq9pMYJ9jIcCrw5URSrT/IoAGMC4m4eP/V274EzsHFhBptQ7v
   Z8DoF0tImVDGqYwlKtEbhrkOkzUD+la3S4wvNyhOsaOIQzcHRzSyChDEe
   06h6d12NhVHTCDekPHkiHTRossNofrCE704cLqaMi5TKzDqN5ksbpt+bz
   A==;
X-CSE-ConnectionGUID: RBW3qam2S7yeCfxpfpWF6Q==
X-CSE-MsgGUID: gaf8zytxSGiAZjMKd57B9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5986099"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5986099"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 22:33:54 -0800
X-CSE-ConnectionGUID: E++8GveDSvu6P96NxBWRCQ==
X-CSE-MsgGUID: MNRS6i5sSNOPsTdrH8D4Yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16468201"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 22:33:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 22:33:53 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 22:33:53 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 22:33:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JjTXz4KJHaDdQIuxRmUbmnWH3avUAHKQjOPA8KCqRAiPQ0MwAsx3wMs7Q2ZYvg0fYYNsq21dWIFgY589THy0Mw9+zZUTAkoAnPRsY13GYBymtbAVBM1Psh3/p4IxNb920dsjOWCt2Oa3lTH8qJBBHbAm+75N1a0MHF+Nm3OhbdV0Rqa0jzSIESMFMKCXZHYTI2rAziudoYYht3UIVgBO7J/hdeFkqhZpaaIgHNSaHbpElTg1eDMzmWiz5tEd31Ka8f/6STksiT50I6Fs4y68uJGHF5kFj8X716sziNrVSouMRGoJB35l3uV4i42PG53FoN5uU07gz2hZSrJ+fjcAZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rlLPxVM8zpE25a/kMGcbuUYMm0D7B6Bvkck0lyDvoZo=;
 b=Ix0fLw8sthlkC1xXWlJAgHYvR0RzeMcXLgUvkSCbBA7HYksC+aPkwx1oh5MWfXnsYIt/Y446oYzov5byAZndg7XNcLguHAENQoj//m8s2qIs7DdJbrdRUjl9fWJEEHDLleb5iWHz3lL3a3F0F+4/qMT40QShhKVN55H6g9SBSH+eOkkFLDTTx82Fy4e4zbG0s8wPkKV5uOHnFWWDF2WsCt9gZQfF7QA94xchukrdL/vxd0gof9QQ+CsZcqlx4V38/rjOPXABO7Yh5LXui4SE4/PzwH9AVtIxLU/XS619P2CKNn18AxjwO1QZ3SWMKKKbkhtxEq3wAM8cZfHpfuK/mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH3PPF496D5EAB2.namprd11.prod.outlook.com
 (2603:10b6:518:1::d1c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 06:33:50 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 06:33:50 +0000
Date: Fri, 11 Dec 2026 22:33:46 -0800
From: Peter Fang <peter.fang@intel.com>
To: Nikolay Borisov <nik.borisov@suse.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Xu Yilun <yilun.xu@linux.intel.com>, Jason Gunthorpe
	<jgg@nvidia.com>, Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
	<chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>, "Adrian
 Hunter" <adrian.hunter@intel.com>, Kishen Maloor <kishen.maloor@intel.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <axzqylF-uz5wMjK5@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <73530924-f5e0-4257-9114-b59171a85ebd@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <73530924-f5e0-4257-9114-b59171a85ebd@suse.com>
X-ClientProxiedBy: SJ0PR03CA0023.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::28) To CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8)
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH3PPF496D5EAB2:EE_
X-MS-Office365-Filtering-Correlation-Id: f92314df-57e1-45d8-210d-08df5819e1d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261022075727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: sCt7Le6hysOp5YeTqPQWVlA9ytquc0+bwrAKrifyVdGt+fzhZuTxIeS148+6TSzjdGW2JEgUAlOnR1+Bt4q3j7YwRv+WyWwnYyUmFWM2ZRrS2JgVgY1awgSFU80B+47FVwRJWPulM2Pmzrv+yEMNOKKkKIU3YGQyOEjWKp3tcZsvWFd4Ng7myiR2nFytqhnKn1AwXexppYF0bkHBqZ5bfWwrlLRTO29L9KYcZ4eFmhSvr3V14Xoe7yg+3AOjYf0xBYhsmYRVdPlAoMgCoFStxrIc1S8XCquwY9Hn7vmb81yOB1nnjG9DtRrfYcyabkLsX+6tdWtFJYLf9VQMWDiIcQ4hlKhxGCH8eA/IwzaBoHZgFnDXOsG0b0OxfPEPeunh4qZL9C9WmReQ0EV0Vc4M26SFPXSgxG15ZzU5mcyR+d6KGyvW+8Aw9AvRGRnwy/b4AXM7ZHHvp/YSIrWL0HA+LO6mbUftgFpBlqx+ucgPqgGzOp8nkJmSsvt+Bs5M43EXkO01WIhXUn0sfAmMJhxhgWVeonrlidBqe6+f4xCI1F/hjqk/iUnN8B6qLg64MauL8h8LnGrE1hr3EEq9Rw3WWsEpSqbRU5qeJYrXKojyGFh6CE/UqWAwY0BMkQG0Gy+7A2YgrYUxBuk9kzarF1v+1n7cQItHt3bNCnR0/PGCX/o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022075727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SWnYbdegYHYlnznVrBUCcmHgyzwaUAZ+F0eWNzpmf0UKZmIIpvH7R2cfW53a?=
 =?us-ascii?Q?szgskWkWPpSNQbgAbYx85zvKQFas3JfT/sNb3wdZaZ8FO2EBF41EcWmXEGyJ?=
 =?us-ascii?Q?fqnYZ70PPyd+wvIwy3AaZtBMqCVB5+D7qeBAudM75KkNUl0tl01OZTm60VUu?=
 =?us-ascii?Q?M9jvcaAz/LZQzEJ8Ltqu+T2ENmTJCszLpmBDyN5evWWkU9oWhrWLDpk9PlsF?=
 =?us-ascii?Q?esWMcB3keFZ/ZlE+B12eBirme4FRU2SKFvxYjMinDB52IZsccNml7TafKnhG?=
 =?us-ascii?Q?u/U8OoPXmptSJlfiypWBcB4zbhaQomNcQH3Y43tQDn3sMDVBHMwbGxobkJvk?=
 =?us-ascii?Q?/8UAYetWKcODI1vlTpoqFluavmDZhgyA87NdselEjx7Ve4+3ZXZtByQNvUTY?=
 =?us-ascii?Q?Sx/tsJZDyd00NXvdBg6P4beFLZQXSPVkvA+PHtlapI0Bo96U53YiaO7ID3/N?=
 =?us-ascii?Q?3QXSBqGZbGFPhfMkLNsY7d74DOPSVr3A3lqBOzNUqTI3WabfQIkT3bSXRs4m?=
 =?us-ascii?Q?RV8uc2UNla/r6/qQNzcxlby0Z+eE1F0BGXD1SkfH4dDyyZym9+F3TiHoFgvC?=
 =?us-ascii?Q?q5jcDvH686sJbBxfl7R/DUQi9H0U3+xxNTkwxJ2MQkUJf6i2YGXTaeZq57lr?=
 =?us-ascii?Q?38ANLUzQPEQmdqDPTb8+LrPLHEPkbs04oO+/T32k7FxbDRIUbM5Kw2TS4zxP?=
 =?us-ascii?Q?b5vD/WcGe5RIjgHxXnVcXVxKX4vJdaynfgOq7SUEg1EGtsZeDOj0l89Xt8gc?=
 =?us-ascii?Q?d7rbqbMyAjdbKp33Vn+rQCfYlrp9iWM4y0hLSAE3HfeD1dQKHMXNr/T2vrxS?=
 =?us-ascii?Q?hd6MHk0CfXLulNMgIYt5OrZQ2R1ikDQnXZ7MxLTukuM/etsSgU24DtECb7Xv?=
 =?us-ascii?Q?HcFnUFMyjVULQSW5rqYw1TlSKYdYIvKgRqeLJgNvMzldCJmQUjYg2FWQj2+y?=
 =?us-ascii?Q?PTP4GBDy4Fw1mKIeLSCy8PhtZ4ULudG4gQMzjKbkM1HFRHOEjAViP+esNPJf?=
 =?us-ascii?Q?09DnB4KO/C9xABxBkW8+6xzI9cf4RlYVOxwuD+qPw2e6E39jeue2cubMKxq5?=
 =?us-ascii?Q?7aLP/kRbMwecZOqsJTiEjK1BUFlCO/9itl6vEhWnvV8xlFIAIIiRNLCTYlMO?=
 =?us-ascii?Q?K0QpsuVpuDur35pNMlDeX1+3wc0S4LhZwDeiP6wZAgkPMTt3ZtFxyzglVui1?=
 =?us-ascii?Q?isNgJG4EWrIe2SABLWSgBDgZM2wgYl6TjcaLRLhsk6uJZuiUP74IaxhJKGQQ?=
 =?us-ascii?Q?nbuirVPdMPWxXUskIhVjBnY9HMtivXbOh4cydII9moasbq5d4rp8mlApoukS?=
 =?us-ascii?Q?uGJF/g9iv1UeiFKiPK9h8GAYGM3MSuH2lOPZgjABV93Ir2Hw1HnhMVBY1XGS?=
 =?us-ascii?Q?2l9jkXpS9/C5olYVn0Ngpv4ftomcKWBal7zBGck8fce4fabCc8Y+uA1hNkpk?=
 =?us-ascii?Q?Nm6v4nuBzkArHPC1jj7lZrjSxxFqdbLdI+hwC1rF3SOTtWOnt3aZwJJ2qAql?=
 =?us-ascii?Q?H3WoHzYgyXaCY+UwxakOsrZ4rybvVId/pwZ9ke7qpKGr/vGhW9ILtWZAWOU5?=
 =?us-ascii?Q?A0tYIvA8efWZtZloVHfcK2i/wXFmyXB4GMPDL/oZc9o04QP8rgBsbemkz6T0?=
 =?us-ascii?Q?vThx3S6JL4zGhnr3UrWDuVo3u1EOfztVk/mkSmevfPCzOemo2Ff1MF2OzHe8?=
 =?us-ascii?Q?ofu9NA4SpPw7FymyJ0XluCK6AdTfYWC5+cjuRA3jtLEXsaCa2eiHsJ3zhY66?=
 =?us-ascii?Q?fLZIQNP94A=3D=3D?=
X-Exchange-RoutingPolicyChecked: NMD42dDpRkbH/f1G/Xak4zDgdHzaJWZMOPpqRpbSATqoPdJdLATOXfMvfgEcu+dHcThiy7XqGKA9jL0GzBgEEALtE1T4HHn3jBFyFe47Zfs4IPtZKs/NBtdsmY5Lf+v8qG5I8wWqH4VSbI/tuHKiw8ueqvGvu4oEOiZd/HnifUAjZIgFa/dsmrG11gt3I3pLSYKMlgTGbxNRKbm73XwIGIq+hJDXIC+LNnR/IwhV3/8JO5jOo0AKNYtpjJ7i+TKWajvbuzpgjFbFQiNIYfd97EcR6F+DupZR4/0JnWOartaNDYGIK/32TE8qXQKiVaAJBkqAWFSo2NVV3tRZFPEnlQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f92314df-57e1-45d8-210d-08df5819e1d9
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 06:33:49.8602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jiafMIOg9M20Cdx27nRVFIK2jKo0jZFPwKPAKcVHcb7alf9EMhq32iTEy0RiaE8rpNjaDmKv1AoXWBpVEWtXjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF496D5EAB2
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 04:31:46PM +0200, Nikolay Borisov wrote:
> 
> 
> On 12/4/26 20:18, Peter Fang wrote:
> > Add a new VM sub-ioctl, KVM_TDX_GET_QUOTE, so userspace can generate a
> > DICE-based Quote through the TDX-Module if it supports quoting.
> > 
> > To convert the guest's local report into a remotely verifiable Quote,
> > the host currently forwards the guest's GetQuote request to an SGX
> > Quoting Enclave in userspace. Now the host can also request a DICE-based
> > Quote from the TDX-Module. These Quotes leverage Intel's security
> > hardware, such as the S3M, so they work without SGX. The GetQuote flow
> > remains unchanged, so existing TDX setups can continue to work.
> 
> nit: AFAIU The last sentence should mean that the introduction of the new
> flow doesn't break/modify the old-school one, right? If that's the case how
> about you refer to this as "the old flow" rather than as "The GetQuote
> flow". Or if you want to convey that the new flow retains the GetQuore
> portion in the guest say so but explicitly.

Thanks for the detailed review!

How about "the current flow"? I feel that "old" is a bit vague in that
it's unclear what timeframe it's referring to. BTW I was referring to
the guest -> GetQuote -> host userspace flow.

> 
> 
> > 
> > The TDX-Module needs its internal TD states to generate a Quote, so the
> > quoting SEAMCALL (TDH.QUOTE.GET) takes the TD's TDR page as input. Make
> > KVM_TDX_GET_QUOTE a TDX VM sub-ioctl accordingly.
> 
> That paragraph doesn't convey any useful information that is not obvious
> from looking at the code, I suggest you remove it.

Agreed. The coverletter also mentions this so that should be enough.

> > 
> > Only allow quoting after the TD is finalized, so it doesn't bump into
> > the TD build ioctls. These ioctls use SEAMCALLs that take an exclusive
> > lock on the TD, so the quoting SEAMCALL can't take a shared lock at the
> > same time. Doing so could fail a build-time SEAMCALL and bug the VM.
> 
> Too much implementation detail that is specific to the tdx module, just
> state that quoting is exepcted to work after a VM has been finalized - which
> actually should be self-explanatory.

OK. This is the first time this ioctl uses a raw state read rather than
the tdx_vm_state_guard, so I thought it should be called out. Perhaps
keeping this in the comment block is enough.

> 
> > 
> > Use a plain read for the TD state without tdx_vm_state_guard. The read
> > could race with the following:
> > 
> >    - KVM_TDX_INIT_VM: sets the state to initialized, so a racy read would
> >      never observe a finalized state. Updating the state only changes its
> >      lowest byte, so this is true even with a torn access.
> >    - KVM_TDX_FINALIZE_VM: the only place that sets the state to
> >      finalized, which is the stable state of a running TD.
> > 
> > Being a VM ioctl like KVM_TDX_FINALIZE_VM, KVM_TDX_GET_QUOTE's
> > observation of the TD state is governed by the VFS layer. Dropping and
> > grabbing a reference to the VM file have release and acquire semantics.
> > This guarantees that if userspace calls KVM_TDX_GET_QUOTE after
> > KVM_TDX_FINALIZE_VM returns, it must observe the state change fully. A
> > racy userspace implementation would at worst fail with -EINVAL, which
> > just means "not ready yet".
> 
> Rather than go into all those details about racing and VFS and semantics how
> about simply stating that quoting is supported on a well-formed VM and be
> done with it. Also the explanation above is stated again in the code. Just
> leave it as a comment in the code rather than repeating implementation
> detail here. I guess the stupid LLM did it....

Yep I'll leave it in the comment. I wrote most of this actually because
I felt that this pattern needed to be called out. Maybe the AI reviews
made this sound worse (and IIRC the LLM's suggestions were wayyy more
verbose than this).

> 
> 
> > 
> > The TDX-Module takes quoting data blobs in pages. Rather than having to
> > support unaligned data in the uABI in perpetuity, require both the
> > report and the Quote blobs to be page-aligned from day one. This gives
> > KVM the freedom to change its implementation underneath later (e.g. pin
> > the report with GUP) without breaking userspace.
> > 
> > Pin the Quote buffer with GUP. DICE-based Quotes can reach several
> > megabytes in size [1], so using bounce buffers could at worst mean
> > gigabytes of kernel memory to shuffle data around on a large system.
> 
> That last paragraph is way too LLMy. How about something along the lines of
> :
> 
> "Use GUP to pin the pages required for the quote buffer as a way to minimize
> memory usage. Since DICE-based quotes can reach several megabytes in size
> [1], on busy hosts with a high number of attestation requests, the required
> kernel memory could reach gigabytes. "

Sounds good. I'm starting to think maybe I read too much LLM content and
am starting to write like one... I'll improve it.

> 
> > +/*
> > + * No need to take tdx_vm_state_guard here. Quoting takes TD locks as shared, so
> > + * it doesn't run up against any other runtime SEAMCALLs.
> > + */
> > +static int tdx_td_get_quote(struct kvm *kvm, struct kvm_tdx_cmd *cmd)
> > +{
> > +	struct kvm_tdx *kvm_tdx = to_kvm_tdx(kvm);
> > +	struct kvm_tdx_get_quote __user *ugq;
> 
> 
> 'ugq' is an awful name.... Could be something like "context" or
> "quote_context", whatever, just something more descriptive than 3
> letters....

This points to the userspace input, so how about something like
'get_quote_user'?

> 
> > +
> > +	if (!tdx_quoting_enabled(&max_quote_size, &sessions, &threads)) {
> > +		ret = -EINVAL;
> > +		goto out_unlock;
> > +	}
> 
> Those values are unlikely to change, how about we cache them on TDX init and
> use the cache rather than constantly going to the tdx module?

Yilun actually suggested a different pattern which I think might improve
it. I think in the past there was sometimes concern that caching is
trying to do too much in an initial series (not to say that it should
never be done though). Maybe I improve the pattern first and see if we
still want to consider caching then?

> 
> > +
> > +	ugq = u64_to_user_ptr(cmd->data);
> > +
> > +	if (copy_from_user(&gq, ugq, sizeof(gq))) {
> > +		ret = -EFAULT;
> > +		goto out_unlock;
> > +	}
> > +
> > +	if (memchr_inv(gq.reserved, 0, sizeof(gq.reserved))) {
> > +		ret = -EINVAL;
> > +		goto out_unlock;
> > +	}
> 
> Rather than checking if it's zeroed, just zero it out explicitly.

Oh, this is an existing pattern actually. Please see tdx_td_init(). This
is to ensure the uABI is future compatible.

> 
> 
> > +
> > +	/* The TDX-Module takes the report in a single 4K page */
> > +	if (!PAGE_ALIGNED(gq.report_uaddr) || gq.report_size > PAGE_SIZE) {
> > +		ret = -EINVAL;
> > +		goto out_unlock;
> > +	}
> 
> 
> Move the checks for gq.quote_buf_uaddr here .

Sounds good. Thanks.

> 
> <snip>
> 
> 
