Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235172;
	b=oB2i2t+0ZZMp0UN6eYs2VpOJ2B5YkTB1oIMFv1f9KUHpOtqRiUoVAR72m4ouQsZUv0Pt
	 H6/pRFa8BO1FY2WEpHLuAEMcLsOJl7fscDwg7+IAvwjvjX3cdLw87zUlcXjoSPOQeZg+H
	 6tXrzwrLeHnbvszjdZ8TsxNUtN1g2Bexk4ur5ok5bLg0gBa44jcwiAPLxyW94/EFQ20LB
	 fxb4LYpG0Z2IEBWzPp/V0VK+Ag9mOLTqe9syUucAWoBY/hGnPqW8kG+mv8UV8gYDhv7tB
	 7mtz4r0iUinlPgET4ZhpfnpTaFnSSy5VUmjZ/KUjfVpSBhLVheo42wS+SQqEQsXUMAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235172;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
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
	bh=L9jkr5y3/OkQN9nSVS+HJtOXpW1or9RJa/t3GcpHcqQ=;
	b=c5TT0I5l8XGqmxv/rZZQM4UTxpmpRw543xtSf8hhxx/sWewO1j+QXeZx1qqDnjBaxq/e
	 NGwT9lUYNoNY+HQsYkALyfuwPCgvprrT2WjQuR/DapRPrLzhZBZPJiJ51wibK9WKOA/Hk
	 hQzfyyKWpUTeDdrJOMql8LQAdUeT4sNwiCHVixt0ZZ5Pz/YUOXKXSfsAOwu4QevA6Qotu
	 zjuRe8qryukQ8BWTIcnlpsQxNBsADuWfr7zo81KI2QLWQ30JsapGVbU4oBRkuhOn7C78b
	 A5lJtURxmnik9Ccmgiz+jxpA7ewGLwryvFyU3jkIP1R6UY/xr7A4y576O/3gOT2VUPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HEz3Bvx5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98CC606A33D;
	Wed,  2 Dec 2026 18:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98CC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HEz3Bvx5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796235171; x=1827771171;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=L9jkr5y3/OkQN9nSVS+HJtOXpW1or9RJa/t3GcpHcqQ=;
  b=HEz3Bvx5+6SMQv3BrHuAlgGYL2I9nCYsjCw604yh8aT7UVEhUyK2sDik
   DpDoeJkYvNsQZiIWnZK3ku/RbGmdP2BwhBUexiEs3/r++vEvJKp9eWJBr
   F0OqV+n4GDDUE2sDGPBc/uxPSnWnawT57EIfAEa1oFao+ixftr6XyT5o1
   ZRDJnVrzgmQ7V7J+jpjELfQgmGlC/qVSzePFGBMpwsaK6zGjwO4fxMJaf
   ZoWftokU68fZKtrMsEXa3cgg5b9S+tMOaRTwlV3r6tR8nTiNzk1aow8ka
   fWV0gJk7Lu1eLJ1l2zcDJ2f4eX6bxow+BKDpglUKtUCEJTL8RRpflJVin
   A==;
X-CSE-ConnectionGUID: Gzi7lc23RMeMe2/M2bmXCg==
X-CSE-MsgGUID: FCgPujMzRLS6uXpEhNnZMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5136784"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5136784"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:50 -0800
X-CSE-ConnectionGUID: PlWcXmO6RLSXhEe+bLH6fw==
X-CSE-MsgGUID: taC8gLg8QnetIf7hRD8/Pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13454699"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:46 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:43 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:12:43 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.63) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eaAj2irMhpkwXuz0kXjd97eDe3r5aLgoTj+fRFg+5DugOYj+kIaxbTriITVfYzFBqF/8v9Q0NTXsnzvnTmfHY4feaa1mlIgNKnP+Vwprd/8ZkAl3N29NpXFsWPRbJqgwB9+HmQCI5Zzje04VbyFALzX3Xf1XnRssKatvLaliuz4L2NqdUThdKZ5jPMj0HWQTc/MdP+DiBBnHU6ZIGHP3uES/JGhY2MBBalY9R7uzISz+NCGqdfdo1l+noUsFuqkCn6BNvTZGJo/YyGpkNmX9JHDZGfRAD1fLwrSSMncq3BsHkjl8ukfnypIl9SvD9eunw1WiS/Lw86Ey4OqW2bmjZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L9jkr5y3/OkQN9nSVS+HJtOXpW1or9RJa/t3GcpHcqQ=;
 b=hUpl9fN2RRxML/HvSAb5r6R2yCDGliTPJutoeJK7J4amYDsd4BCAwOrS7tA1i14PqOhqOl77bLVR/vDfbJ4YiV5FVTcDzf+hh89W8RWN3QKuKcc1f63bt4LBQER8IEl5486UR4q7kbhaq9pXjpgG6rbXHqPKWsZq5kYqFVs+CXX6gj8+odZaB3NDkaw14lKQ42IoJYFMRIN6JZuP1CBcJXP3oahF3dF+7ea0qgULsf+F/BmP2fpLNGPi/HqCnLIL/bQKRO6RUUu/TKVMFuHXaVP7F8qzwrQc2uizxjIufNawnufvaEXpRoIbN3aTsv1ipYm22R6PQKSHdUnKcK5acQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by SJ0PR11MB4894.namprd11.prod.outlook.com
 (2603:10b6:a03:2d4::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 18:12:38 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:12:38 +0000
Message-ID: <e06745bb-3179-42d4-8039-d90608252e91@intel.com>
Date: Wed, 2 Dec 2026 10:12:37 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: [PATCH 3/3] KVM: VMX: Dump the secondary VM-exit controls in
 dump_vmcs()
To: Sohil Mehta <sohil.mehta@intel.com>, <kvm@vger.kernel.org>
CC: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Zhao Liu <zhao1.liu@intel.com>, Jon Kohler
	<jon@nutanix.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261126022743.4082392-1-sohil.mehta@intel.com>
 <20261126022743.4082392-4-sohil.mehta@intel.com>
Content-Language: en-US
In-Reply-To: <20261126022743.4082392-4-sohil.mehta@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH1PEPF0001330A.namprd07.prod.outlook.com
 (2603:10b6:518:1::19) To SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11)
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB819107:EE_|SJ0PR11MB4894:EE_
X-MS-Office365-Filtering-Correlation-Id: b1cc2dfe-3198-45f6-a9b4-08df509fd910
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: SbohdIluLm2LpYQQghFQeYOlCra+kAgL+n3kzuXsPUr70IWxzhFeFjRmCwaOPv5r7QHMFo8wt2wf+zytG5UWP68CKZ+mAMIgNdGLK0ss0hYAm3A7sL63SPfpjwxoF/ObHEMsEkW2WJs89stYUiIKV5oFwrlJd7o3MEJgXzzhy+Z/flEMcMY7+s3nVdz6l7FeEwzdOiCUG7VDSxGulXk4PkWBtB2m8r9PWFRlHjv8Z61ChAcLRzIGz5H4dMhf/5K+uxj6Cnz2GGhkF4yKCpzyPBdLA28CpGr+RK0oXIk0xCOOK9Ps54ziWDpP0QCgFthkKtqvpOTSPbynnXOo5Ja+S8I11P+MyH9wnX3mmLZP22CYK/JBt2FrDkiICTcluFAHFhC3Gb2QH39C5QDlB06O+ms5+rsfMyy+ni2y+b8eEMeIpvAdE8Wdoly+W3xNJSiGjFETZZA9NyXj23lnjedGLcQzBPTD3Mx7RPhoDWLJ6YDpT8TaXzTMxQJe7W6rcfHXs8G3OVuyJ3Y7O7mfm9dCgCm+nrW2uOjy0ttcMMWoMensWrZpgckXZt/LbvLwe9VwTA5k4+oaMTjlkMP0MLd8mugwxrQM4sYVStpv4pNLIxsoEVG9F1CNRbyUDjem8fIMiEbUbGM2z4eXUdkUJXlyDlv86OmFqwVV+I5rPzdx2ek=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dlFPb2cydktScUl3OWw2Nm9CMWZ6elU5OGtZT3B3RzdTM3BGaUZXV1RHSzFm?=
 =?utf-8?B?cWdLQXlTazdPV2NPVGg4KzFoaFVldjhMdU5jL2tIMmJSdFQwdkFpZG5jdjla?=
 =?utf-8?B?SzYrUmg0N0pPWGRzNnRDbDl5Vit5WnBIM1RSN3BaRml2SlZBQXlKbHpKUGFG?=
 =?utf-8?B?bnJleDdQKzZvZGUxU2tPZUs0N2FsSysraW43ZTdqMDZLQTc1RVZGdWpSN1hl?=
 =?utf-8?B?WXorRnA3YWRxanB6SENzeEJETExjcldYSzdGU0czSDJtUlRhSXpXU1NCWTFq?=
 =?utf-8?B?eUY5Zm84dUhUZ0ZOMGdBbFhPT1JmR2dTR05yV0QwLzlBbkRMUm9hRCtVeE1H?=
 =?utf-8?B?Z3BzZzlqVHJZM0UrSTE2VjFvNkZDUUUrcVVzQ2o3RGpISTdsNEtGb1dvaEti?=
 =?utf-8?B?QVRPdjczc1FqNi96SWk4T05WN0hINWNiUDhkeU90bDZjS2UvNXVEcWFEZTlU?=
 =?utf-8?B?TVpraFY2Z1h2THVSc1pHREphTnBRZWkzR0lsdHVuc1phbnBLWHVtQjJ2dGFi?=
 =?utf-8?B?V2RoQ04wS3RXZEZTdy9WWG9taFJXOEtIZkkyckNlQzBacHJKRkhTQnVaczA1?=
 =?utf-8?B?QVJuMUlKUUZHMFV3OXArbUNBaTZML3NZZUlNTklGQmlyOWdzQUZRMDlKN3I1?=
 =?utf-8?B?SnhzM2hkYkNrVXJSWnhNOTBlUnJYdWpTK1AvRjhTMlZGTDU1N2lZODA3WU54?=
 =?utf-8?B?cXVFa1ZnMWVGb0NGRmNhNU9PY3NJOXVWT2doSmZIRHV2cEVpeEF0UjFMVzN6?=
 =?utf-8?B?azAzaGFEVmkxZDAzbjZOY3NiWVBVdlpIb1AyazlqRmdGam1DNnMrYnh3dEpv?=
 =?utf-8?B?a2ZxQkZuSnE2MzQrNS9uY2F2N3JjbERIUFVmbVBPL0RvcTBQK2U0YnY4Z1VB?=
 =?utf-8?B?a1QrMkJ0RnlrUndqSlRLcEorcWVSQnltMVEyU2FmVEVRSysvM3RSbWhpeGM0?=
 =?utf-8?B?cm1jMThhbkhuM0hYMkE5ejdJb2NqUEV3d0RoTWVGMzlsL05VMENLYzRmc3lj?=
 =?utf-8?B?TEdRT2V5MHhDSERUblpmSnJXWFRraS9CdUpWSUl5K29JbjRXV0pNSHRDMnBk?=
 =?utf-8?B?Z0Nmd0RpeVZ6UEpPK2o3SkJKTkpQTDFVanNsQkJKYUFKc2xHQVVjaUdMMVRr?=
 =?utf-8?B?d2tuOVloZUgwNFArWXNqSGlGdGxwNVhuSkVsSnRER3FIVThHQjRBOUNCd29m?=
 =?utf-8?B?Mjlna1hRano0UUZlNzJmeG1xQlhpcDk2WXVnN1l4b0ZYTXJrNmtJRjZ4cVIv?=
 =?utf-8?B?K1JCdmdZUzV6OHk0UVhxam5UcHhBMzNrTFFSdDY4SzJtdVlDd1Uzbm95bHhZ?=
 =?utf-8?B?TjFKeUE5aG9qV0psWnMvU0I4T2NjaTU0Tm8vM3F5WWV3Q2lPOGZ2UUdMTVNU?=
 =?utf-8?B?K2U3UG5CdjVweDJ1YWs0cjhzcmNsdGUyUkRyZnpCMnpNTGtmeFlkd0lqcEFW?=
 =?utf-8?B?SXZWeGUvTVB3bTBzelBzOVhOUHU3UVdZb3hNdGFiR00xY25aN2hKcWVNMmxU?=
 =?utf-8?B?amIwb1V2NjN4LzNqREN6dk5JemM0RkdvMTN0UjhCK0hWTWVIQUw1MGI4bnY1?=
 =?utf-8?B?M2tPbVh4M0lGTXJsZDJzSEVUMW5BNWNHczJUR0RqOWtWbDhUdGh5bUtoL0pT?=
 =?utf-8?B?RzRrOUdMUGxXU1lMUk9VNzgvRkxtYnFQTThuQ0RpK2grK01mMDRTMVZ2cGps?=
 =?utf-8?B?UnpIdWhmSDVTN0ROWGc0QXhZY1JsS0E0V2RGbm5RaWR0UGtLZko2ZzVZWmVZ?=
 =?utf-8?B?VWJydVUwN2tnM2lGcGxKMTlJU1ZmRTJmWWhOa2paV085aWV5QXFBU082UnhE?=
 =?utf-8?B?MHR1UnBFbWMzTEhPWGNPUkppcEZvZExYL3dlZ3p5eFdrL0tFcXNFbmxkNnA3?=
 =?utf-8?B?L2ZYaHNUK3VvcFZWNzJFYy80ckdzeUF3MEtqK3N5ekowYW5UaUJuK2xkcmJ2?=
 =?utf-8?B?RTM2dE00RFVOWG1OVmJMSkdCUCtvVW9aYjR6b0JsdUJ6L1o5TVpMbnlJREYy?=
 =?utf-8?B?T1NENzR4bzF5aTFONTExb3VlSzVMOGdNU0VIV1dFUnZmazBlSzM5SmQxajVz?=
 =?utf-8?B?dDBabSttYXRldm5JemZ5VHRmcWpYVXVleUtSTTl6aFFVNUtpQkRkbzNsbzlJ?=
 =?utf-8?B?Ukx1TkV4RkprRWlndUwwUlNUZ2YzSEJLOElQQjlTRGN3c3o0bHVuWml6aG5z?=
 =?utf-8?B?Z2gxTkdWZjMwaDNObmhWcnlPaEkzZVMxSnN4UTd2YWZ0UTNlUWxRWGdQRlRC?=
 =?utf-8?B?T0phb29UejFXMmoxNVZaa29QYVB6eGxjVEdRa0hsM2pQVWdKeEdJQlNjWEF2?=
 =?utf-8?B?b2l4aVhjT2o2NTExbHlYbnZFOVdsMkpIWlBXTm1GOFh2Uk9HelJlZz09?=
X-Exchange-RoutingPolicyChecked: NR3pBsE2UbstM8GwpJMo0CSlUQk09LGqx8AoDiK4HpsKzWH72QxkYRqjkc1m8b/HzZESX8XBz2de5SOb+EZYR5DoweK6xr5Ohc02yebmS9CF9Bv/7Os30aiyFH4p6F8KsdohzBE/rvJK2ejhvBp9QTy/y7qmGiEL2zUXpkYoOwz7U8TG/43u7Im2+7WjPoSdd9nWr3pQLC8Jo8IZF+EG3Qi1DBt/LPfYgzFmmyqftfG2egrZS6VfKQCh9x3eReP6dEkeeQ1u6r+l7Wtyt8CpI6UzSY8J8Y48h1vjEy4PH5KH+7bTi3OmDF7IW0comHzk+vXrMN8dPr6ZwFGCiuvwPg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b1cc2dfe-3198-45f6-a9b4-08df509fd910
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:12:38.2425
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eOyfbkqPRTfCgJy87Ewfdjs/EAahA/VqXC68i1gWk1oHx161bAGQy7dBVV0ow3SkDxi2fWGlm8OoY9QOkFQ39RcueaSzqDBtAo0CEG0AliI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4894
X-OriginatorOrg: intel.com

On 11/25/2026 6:27 PM, Sohil Mehta wrote:
> 
> KVM now activates the secondary VM-exit controls whenever hardware
> supports them. Print them next to the primary VM-exit controls in the
> VMCS dump to help debug failed VM-entries.
...
>   - New patch, split out of FRED KVM v10 series so that the dump covers
>     the field this series adds.

Yeah, this looks nice to have in this series as taking the secondary
control part from patch18 there:

   Reviewed-by: Chang S. Bae <chang.seok.bae@intel.com>

Thanks,
Chang
