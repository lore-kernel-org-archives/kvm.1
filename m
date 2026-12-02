Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796244422;
	b=XN3WlUy21dg1scEa/8+J+6ZVKATyZGWfUgGuQEQCgVyVTDIxIvig/OsnStvCmZZdkb0B
	 OgFbK2ziKfd7/vow9gVqaS/FtJch9A1l8h5wCC9aiPZmdxmoEhGpzM7cGv0x6nBwtxdV+
	 +qgAl1c9lMOBtmgqhp151nos07iAHs9mhBtyUF/HFiPHwyYkkanXHKW9olMJLuPYW4FOk
	 LQWiEwMo1AkyE7hpHytJtzPHc2HWoKRkafrOStTFZlMkNHTJ3vo1w2bFBlVY7gfSpQcQZ
	 /hQt2JmCwa38Ek8iXW6ah6M/FtZI3yoiCnf25UuC90KiXO31QxQypauhN0uHtLQFsoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244422;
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
	bh=CV3YNbUX5hO+B9QIlpiGlFcOr+bQOD8yY+PcWfz4mv0=;
	b=NWvSBwDCiU59mJ9vLLvNnormQB1YC6a73RY1faMlTJ8nK+lo4jPuEL+ixrzDmo2hnOme
	 itwhzf0/ahFvBUKk0+gJcdf0/go+tSV5P6BUy34yOj2FEriKBTZqja89M7JjYMW7cil8e
	 4CggdTloSIyoFYF1mhpB8IAtLSUE7mKDDq/YdaMquWAb8hbLA6m7ZCrSzDsr7qGUT7sZW
	 KqqlfViecNmoI3uefIKEGCLz/tqq9Po5yeE36A+uCOZSbEwrieE9p6VqtMRJupbK8fCcy
	 JoG8ozrPO6yh5bLE22IUvB877phM8X0kDYD99KlxVkYHbfdjCniUvU7acq22B9IEZYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jdk3AWA4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB30606A334;
	Wed,  2 Dec 2026 20:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB30606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jdk3AWA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796244421; x=1827780421;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CV3YNbUX5hO+B9QIlpiGlFcOr+bQOD8yY+PcWfz4mv0=;
  b=jdk3AWA4jNBkltTRP1wytPKsN96qoE16EdYwt4/poEpVkb9ybqw/YfBQ
   PcCcJvmPXjO3deXI3HdjtjJtI/Bm/t0ETk+Hy/6Eoo8JQIGNXzSOzqi1x
   YFjgiwES3Uyy/DvDActpozun/DJmnLf81bHJIMd2AXG5kuu/esk0/adGv
   R5641JLAKPXuOMN7ppJ71HjYsnpsveKDQsVwM9/IasMpR70VCtnNE3F55
   JtAQjTqRivwYqAI/PsjRm9jipLhWLjpBkqORKIKFaIA5yfFVQHb1IwL9a
   YlviQQb8UuNVBVDK+EHcubYTIO01xdl9eo1Ufe8Xr5Hh5A9d5qIP/2Vw5
   A==;
X-CSE-ConnectionGUID: 24VGga4/QjqzSpsTSRLE8w==
X-CSE-MsgGUID: Xgr0gwO5Qw2R/vmXhFOtLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5186153"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5186153"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:47:00 -0800
X-CSE-ConnectionGUID: RfxXwEP7Th+BjhIVddfbXg==
X-CSE-MsgGUID: fvzTcpXOQgK8sKxQMf6YFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13596390"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:47:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:46:59 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 12:46:59 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.12) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:46:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VponNmxX7pr6/bMWwLC0VGdCsIb9o+TMyTwN36m4exPTPd96RY76bFlKDxaiSsZdap3khmGSMVcgG766XlJ0GfFn+ZNLSkaXXRPh4/J9uM0xOr/iYHqdZ5lKKLtUQ/kjMjEu2zikUnTZLvBnQ7vrqLTyMOn1U771Tm3JlJgdC3KyUHfhBJQtlOrgAa+kiuWsSifSE5vz/kX/EoTCKb5CCj7lEUrOlof+rKtarnfoUKpXfP2A1crCLBhA7dGQWS2vMOd3lHHIoJgPNFpiJ0ateaBkNp7rp2aYecI+1Apk6cSIv1DinHzDCE8T2ECvEi5IIZGnWW7GKByjwktNksvqLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CV3YNbUX5hO+B9QIlpiGlFcOr+bQOD8yY+PcWfz4mv0=;
 b=TeLSOV0IsNS3oG8DVQSPFe1fFDpy/pyzHW0bfOqNqPjtbO8LtOyhagsKspXE+a8HePR5hS0JTpit77/yMJf+1Iln6jRKpwLY1mwlenW9WCIuuwB4zWCdGfEYd34JommWpU2GgNwVZ+AVXxQip4fklJ3UPcepH3CX6jhrb+V4zAo4hQmoPI/zAzECIyl+kfHYbd+bhD980qUIdS1iD0sl0HeYuThp/1XNSzkDEXstGSGUMRkcFL1CdjFrAC1jlFVJ0JqCyvEVIZZH7EtCGfbK8xHfRMIMyvESzhhJK6TmvqMzDIChMY0HF8T4GC+RBulDfL7TCrD01DEushqpEhdjUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by IA1PR11MB7366.namprd11.prod.outlook.com (2603:10b6:208:422::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:46:56 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:46:56 +0000
Message-ID: <154d3685-bf48-4d18-a2d9-40f2425fa03c@intel.com>
Date: Wed, 2 Dec 2026 12:46:53 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] KVM: VMX: Treat partial support of an entry/exit pair
 as inconsistent
Content-Language: en-US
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
 <20261126022743.4082392-3-sohil.mehta@intel.com>
 <11528fd2-7045-4184-bf27-b3b115327f7d@intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <11528fd2-7045-4184-bf27-b3b115327f7d@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH0PR13CA0004.namprd13.prod.outlook.com
 (2603:10b6:510:343::15) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cc6b937e-004b-48c3-3906-08df50b5676b
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|7416014|1800799024|4143699003|11063799006|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026121527099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: lYOMbioHzdK6RdNGTVHkOnTzUr3byguBBHhizdSNgcyIeaa26w3UB7IaA4h4b2skbxtbbZL/Ywdo4YKjmnIeQI4a1eoAsEpAzlz/NtfZlzeAYgTPPSbHYx+7VMUSsjh3aMuQY4GyUplYXFAtuwBIk3w4rLIpjdjo8gEd4lR2BKmog1T9M4aQ8hQy81uuHzz9omR91yk8xgp7/sMjGzKyntbTLPbWIqJZUfm6Erv6PxtEAfAsqSglBe5J1m8LIK9fYgknuGmPciIohQWJij5tbBfYfhWCR6Q1G3UgjwtjvMboh2Qig6RldsPDd8HA5qzsw7jsf+pHXk9ft7HomAvWG+qU94sRlt0WoZ3dhLKABS8Mwq3rwc6DHavmlxZSbK1u1wXY+etuWwjoiMyHygzmvTvpsTm7XpEGgMDQsWKbZ5gIItIqGcHhDC9PjgzT+DzY1zSg5TrlqMkIn3EgggxLU3oFx+GPxXti2my/18ELVLU5y1TbbmS22WhKNbqRP0C+hQAQvZOaWh1h23ukC4H1OSz3AJ7kPD4QsuFoxFzOtsWXAfN/83Q/Hf6sWHd+znWpRIqO02L3vkwwCboaRNe2Ro8CJqQw5zycl31KwKsxyMBOUQWarsEnoXYZJrO7wgPMySfrxvTfpCiVb5uPrwvDY7t142bFa/9jYqVLVm0i3r4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(7416014)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZnNPeXk5Wkdjc1dJZlVXdlNEajZ4ckZyeC9NOVVqczhKLy9CQitTSy9nUFI4?=
 =?utf-8?B?dVZDZnJGM2lJMXZjRHM2U0ZaRG8wMVY2ZkYvMEtwekwzd1VRWTVGSDJlNGps?=
 =?utf-8?B?NDd0SUZGY2pMRjZWcVdLYTF0YitJN29XTFR0YmlVSUtHaHF4Z1k1dmJDYmts?=
 =?utf-8?B?dnphK0RwMVgyUkVtb0dJYmIvb2pVeGxMQWNBbld0ckdLZ2ZGUDBTdUlDcjVl?=
 =?utf-8?B?dW1mMUN6TDBxWlowK1ZEWDVmT3ZYUGZPODUzZTc2NHFxd0VRd2UwY0ROdjNW?=
 =?utf-8?B?YlRlU0V2ZXFaWk1rVnZJakhIQmpLS0h4WDdhc3VCTXdzcWdqVFlxVXJFb0Vq?=
 =?utf-8?B?c1NwNDRKekh1MmkvUEV2M2pYQi9BaHVpUFNCb1pnQjU0R0x2d0RWcGNzRERo?=
 =?utf-8?B?TVVXR3ZHY1FuNTQyZzlkNExYYTVhdUtMZnJrM2V0VEJyQ0JNUTdTTVd4S0Nk?=
 =?utf-8?B?UjV0UEFWeVpkcldMeTBGRjFjTEU4VVRsLzRTd3lvcDBwcGxFOFRlc2FVcWhD?=
 =?utf-8?B?enROUXJFNC9MaS8vd01nRjFQUE93NXBYc1FiRVVORm5WUUIvMzN5UTloZTdN?=
 =?utf-8?B?TEFsSGFRcll2MHdES2hOS3krcHJVcjF2Y2Q0NGRIc1VSbExoQ2ZPcCtHa0w4?=
 =?utf-8?B?Z0xyc0JzZm9xd1o2NTJIV3ZMZHluU2IrcUt2a2dhdUp4bXN1UVhlMUtSeWNv?=
 =?utf-8?B?TmVxUmprYVY1NXprSVBtMlg0TU1oZW5meXNzWDBLc0FpNzRTNjdOQ3hsaS9w?=
 =?utf-8?B?K3ZXMlVVZlpSV055ZTdacWg2a0huZjY1bURrc0cxVC9jY095b09MZFdQYWds?=
 =?utf-8?B?empmd0tnd1VFZnFiSVR6S1BjTDl6bE9JMnlFbmcyQlEzZlBGYTVvV1g0SzNX?=
 =?utf-8?B?UkhtbXNOejA2SnRLbm5sQm9YWXpEY3JqQUhrU2xoc1NOVmRVUEgwcFMwa1Ba?=
 =?utf-8?B?QUUwdFhyT0FuZUkzY3pJMEl1VWtnODhoN2FHZW52UG1iOHFnbTN1bFRZWnNm?=
 =?utf-8?B?QXRlbUhCRVZFdURSZkwrckRhSHAzb2NLelM4Y3duWlluQWtuZU1XVGpldzRX?=
 =?utf-8?B?TFlMSk5aa3hMbU0yUTVKYnBDRXYxcStOT3RISFduRnFiVXo5Qjh6L2ZCM1Fn?=
 =?utf-8?B?TkdzbmpsVUc0S05BZHBkdS9EaGNoY2VLd3hBR0dEbTVXd3NPQk9WT0xHYUR4?=
 =?utf-8?B?WDBudS9ubnBkY1dBMVpLT0pjZUJzSFdiSVFmUkczcXRKUFc4OUx2Rk9RczQx?=
 =?utf-8?B?NU1NYTBVdGF2YVZKNjN0eEpCVHdHcjFMU2QweDlhMnJLQ1hzOFc5RHBmTmto?=
 =?utf-8?B?aVJydUE2TkYrbWZDL1p3bzhzY2t2Y1d0VlJZcnFvUlQrbk9BaS96RUpwaVVI?=
 =?utf-8?B?azhyUFc1L3g5clc0SFFjZ2ZtUHJkNmNnQk5NVzJRejVSMktxQ20zTG9neHR5?=
 =?utf-8?B?WG1pREhTQmc0eGlOeStuN0EwY1VTcXNZYzNnVmhsRVAwNklhVXdzVDRnd0g0?=
 =?utf-8?B?dlR3ZHhoYTJKMTJoZzNlR0dJM3lXWXo5cTlnNmFEUGx1ZFVwcndwc3dRa0kx?=
 =?utf-8?B?d3B6RHdWSE5JTlZrZm5PeFZkV3FhVkNGM2NxdDE3WFFlQnV4WWFCTkZKSDU2?=
 =?utf-8?B?ZTBBTzZzaEUrbmpwN0ExUWIyQ0RJa01VZkM4Z3ozOGZ6dUhzOURtc0RlZ01w?=
 =?utf-8?B?bmZLTldvd0pqQkMvd21hNGtZcDFvaWtiWjF2SU9oTFBmcXdWTUI2U3l1NlFZ?=
 =?utf-8?B?Um5qUzg0OFhsYWNvWXR6MlBEeXRXMXg3eGszWGhWNVJEVm1lek5JcVo2SUFB?=
 =?utf-8?B?TlBjOWpTWGV1UHp2UmN3NitHemU3TUtPb0lBMkpjdC8xcXJIcERIQjVPWnJP?=
 =?utf-8?B?TStjVVdOTW9vcFBUWHR2aWNLcTgyck9oS3grR2RXaWdmcGRpcjdGMk1kN1Zl?=
 =?utf-8?B?bXkxMU5BYjllbjlhUklaVGNmZzNVQytvcGN5MS9kM0NrWWlRMkxQdENSeUpr?=
 =?utf-8?B?elZiYnBlbXN3eVFuWncvaE8xVmFVakY0dWtvdXdYUG9IQTJlbzR3UHlUeVJN?=
 =?utf-8?B?c1g3Z1FvN0JFdTdLenJsL3JaNDRoeGRsWjJ5M3puOU5KQVJqTzlaQzk0eXZm?=
 =?utf-8?B?amJva08rakxiV3g1SjlHWkpQaTdycExLbGVkTHBrcW1UZjkzcTc2RGRJc1hl?=
 =?utf-8?B?T3JVaEZrKzVhVXdzWHdzbEgzNVVkRWxXcDU2aGRRQTQrcjlZYk1VRjArNktM?=
 =?utf-8?B?K2dVZDBrcForbzdjV0MxV3NxcStmUCtnMmVkLzZLSDR2cHJLOTk1clZxekwy?=
 =?utf-8?B?ZzVuUzdybWYrNmdVemJEMzJzaDByaFlHNUF6Uk9mb244R3BvQkVIUT09?=
X-Exchange-RoutingPolicyChecked: P8yTKorefRtq1LmzHRA83Y2/ya58MAi4c1Nmf+NQjQwxeYezLlGJoYkac/94Gl01pb/J7caTK2lUirHmCOIDz2z3UAoIGWJuKDJIBn49nnrRzQdwYrXXsN4nXwz9iJgQXOf/sdAbKQv1lOy1vdgkmeuNrtP3zRgtSCzZ4iIx4hKOeQX6QLdTV5aiBS1aE/+UyLzBj0/Lj7gbg3OB30M/LS6tTrKwP7qGD9f2dnTpR2OtYNOgyXA3sdBuVn8SfhkpyBu47U/+IKnUIfyPX3JZ4u71Kw4xuIIEKjMt7i72X6e5xxCQeiQPstuftMd2yrHopB5gXBjw/QFxtCv8GLPBPA==
X-MS-Exchange-CrossTenant-Network-Message-Id: cc6b937e-004b-48c3-3906-08df50b5676b
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:46:56.5379
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FKBkpY5VjQ9YpiHF18CnBVrXWIO6MSx8LFPDWwhYbuvnU+N1c5OlSUqibcly4LjAfXJQ5uGdTS9H3Tl0QmhPqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7366
X-OriginatorOrg: intel.com

On 12/2/2026 10:12 AM, Chang S. Bae wrote:
> On 11/25/2026 6:27 PM, Sohil Mehta wrote:
>>   +/*
>> + * A pair may consist of one entry control and several exit controls. It
>> + * is consistent only if all of its controls are supported, or none
>> of them
>> + * are.
>> + */
>>   #define vmx_check_entry_exit_pairs(pairs, entry_controls,
>> exit_controls)    \
>>   ({                                        \
> ...
>> -        if (!(entry_controls & n_ctrl) == !(exit_controls &
>> x_ctrl))    \
>> +        if ((exit_controls & x_ctrl) ==                    \
>> +            ((entry_controls & n_ctrl) ? x_ctrl : 0))            \
>>               continue;                        \
> 
> Nit: Since this condition is a little difficult to follow without
> explanation nearby, perhaps better to move the comment down right there.
> 


I considered it but a multi-line comment inside a macro body felt odd. I
don't think any KVM macro or other arch/x86 code typically does it.

The comment describes what makes a pair consistent, which is what the
whole macro checks as well. So, I think it looks okay above the macro.
I'd prefer to keep it there unless you feel strongly about it.

