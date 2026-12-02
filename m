Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796250981;
	b=10ru8ym91U0fFmN6cwqrBV3AhxxKDIx+/LqgMcIU3HFjnuXISvrHNWPCyzjwYe2gZODX
	 6v7L62411X3MEnacKrQ6pHS2GHxZsPRnvW5o89cwYvhSssSS7jbpeb17j17kTUqAy61Jm
	 qy/FaWIzjya2TDzeS9lDR43g1FwwLwUsHeRcXOsuHGmRfGE+OTUBQc439wnZgvfUVckWR
	 MK9S64opij+IfmIWfTEPOebtegvu1vvPejQbJKMiqiCtB/fnjtWtSdjp2s6S6CfM7Oiua
	 vY29uz0tUEUCGoqkJsnRnpBxgymkJ3sUg/f0OR8fmafBUNVUa4T4AICBbiwlWj3WcOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250981;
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
	bh=Ku9Wel9FN68V23EiMPOFZVc70bBPl6zfvW/PXFG7mvI=;
	b=l9oS/IM9sZFiGAOI4bRj8uvUxh2ajZMtARBz727+LWV6nV7desc+2uYt3KYQkhxo4mId
	 u+ActpjvDDnEYmJl13sjYQG9idt74nzb73ctazgPyceHiscEhoSOvkfzxrmf4FvSrY9GR
	 lMmLwZD/ssblqqWN8dJmddj6CHy5lJR1NlNsx+LYRLC5YvN1PpVvtlXKKBDAcosYh53SV
	 0F9mUrOMieFDqGaGaJm29XOaPezsCaHNjxFC6bO0lFD5sC0xdRDx/5BuA+7ImbLjfD4x0
	 bMzEneoOahe9scIc+ZOCKwmdPcFDtCjFhyIQ8r7nbscar7MVyMjMbMGOzJXOOk61LPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DeNKG0Xz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6437606A336;
	Wed,  2 Dec 2026 22:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6437606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DeNKG0Xz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796250981; x=1827786981;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Ku9Wel9FN68V23EiMPOFZVc70bBPl6zfvW/PXFG7mvI=;
  b=DeNKG0XzwdDZfne35hMfzqT76JaRsaC6yhNZ7UYTUR4ITJAeAvKV9RV4
   GXN9bTOtSvHYLlcrdS3r2IRgWJ7DZx/gNrMRh0uSmKDNMpZKwwtAHmM2K
   Xw6ASbLcJ9obaQxZbt3phyR04M8sFpX60D7wMWGmNJ+9YZ+XDHXbnf/nJ
   UCtsVM/n2vXZIVY6wPlLUk9gTSaxgM09sAboVhCS8/K/gPwd6idzkTPND
   lWsQ1RgK42XWhszWmb5v++v3QhxwsXiXejKCnvycVH/+SuaUgv+/eJ7d0
   Sgn7MArNOHVzranXV+BrZzFKS+bEnZXCYC6x9a13y3lMqoYswmhWpvtEc
   g==;
X-CSE-ConnectionGUID: JVs22HPLQ4uyvkRxPQd+xg==
X-CSE-MsgGUID: Y0KZ6xLxQHGBWSvtxpW0dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5188474"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5188474"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:36:19 -0800
X-CSE-ConnectionGUID: P49ia7B4RPm7z7msd9xwyA==
X-CSE-MsgGUID: y0YAI//wS+GSvMhghcocnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13946575"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:36:19 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:36:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:36:18 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.49) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:36:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=swDKVY4Hdi/dHFV3Rwp61jJD95vIc+UEz1XHFJT4IoB4RJb+h2U77B/uQmusi8k2DQS5SCx1FXMj8BlcsVxKENAkhpvh1WUvUyuEnIhAx0k0ZHDj02Z2bLaogJTFCuPnpHRMpPDDozGgZznkfMExKQ9gn0bQjvFMgLmrDPp4Gj0eIIM3uyr3AvNCpoVrICWtHOb9Qai2Q7lcHYmV2TFgRQkrZfkZkhqzXQzUcQvoy0NTbZQh2sEa4WSqncPf0JsGIZiSOw+AbiaJt3kUk8BSbASh5Yy7E7HLWPTvrrtSZhZNAxDfmcR8EjZ8qDnlTEyZxTOHrEzDy5tRvOVf/EVYfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ku9Wel9FN68V23EiMPOFZVc70bBPl6zfvW/PXFG7mvI=;
 b=gKF1pxlOQfSRp60gaDFnTrTBiMgjjKIlIYXr9spPD1KaJyr7e/NNn7DCqECrUh9atS9e1wr1mhfCm60NmGhap1VdOdiYJAUWWUPSGcXztmiSbkQFWuaTYC1Hu6gPy2anlHLnUnF1/urzolkkIfX1P37l9Oi9x7Q2mgf9bBruYBMXryCDSrKj/1EHfeCk+FJ+PcrG86EYj0bkwzMVhPU7af0I5ZJxZGIjh3AtejznDwIH8lLXm0TWKSCl/mi/wMmFadWbrR7SHQMsJ99Alg+B7WQgVVw2Ft5d1ljg3g4Z1ukoPk+DG9fT+uMU0r9cNMsAeM3yZpAzSLsHv/sDB3I4Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by MW6PR11MB8339.namprd11.prod.outlook.com (2603:10b6:303:24b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:36:15 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:36:15 +0000
Message-ID: <2e71e654-93a2-421a-960e-bc0db1025d15@intel.com>
Date: Wed, 2 Dec 2026 14:36:12 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] KVM: VMX: Treat partial support of an entry/exit pair
 as inconsistent
Content-Language: en-US
To: Sean Christopherson <seanjc@google.com>
CC: "Chang S. Bae" <chang.seok.bae@intel.com>, <kvm@vger.kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Zhao Liu <zhao1.liu@intel.com>, Jon Kohler
	<jon@nutanix.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261126022743.4082392-1-sohil.mehta@intel.com>
 <20261126022743.4082392-3-sohil.mehta@intel.com>
 <11528fd2-7045-4184-bf27-b3b115327f7d@intel.com>
 <154d3685-bf48-4d18-a2d9-40f2425fa03c@intel.com>
 <axCQqf_PEixzRKwn@seanjc-mac.roam.internal>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <axCQqf_PEixzRKwn@seanjc-mac.roam.internal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0286.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::21) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|MW6PR11MB8339:EE_
X-MS-Office365-Filtering-Correlation-Id: 7964f3e9-5236-40d3-df98-08df50c4acc3
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022113327099003|261022105027099003|10067099003|261028144727099003|261021121427099003|261009223027099003|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: PaNBLWZdsRo0jEZEMnotIhJw0lIu9tYFSXWkmD7oZYIJC+7QLhCNWdKsWCa/4633R6oPdtf7VfDQNiQfb0wz7VS9nM5m0y+f9TAw5Z+poEKJ54HsFmzGvr3he5D8tbakpCpbJx0S7PnHpOgh7BDbBbQ+VcHhzvjxmxyCAG1RWolKQFMcUoy41XBdczO10kDzV74TQtxIA/NnFrYm2fdNR7ra5Mbp9scyx3EWmUsYI2mw0gUe66O6IyuVk7iprMLAyHFZFJ/o+c7nb4+LmRULbySfyV52sYQrS7ZXVx67/OzC6NX3BVFaNfxYfTKVSEt7Ku7x1dnx5kgpcpx4BAsLh8zAzrxLeXFZSzG29bvVbabnQtEpHxHDeSGFk4r07Kjf+kFPrFWtMgb2GEbQj8pXYn74Iz/0Z66YnqFO5634GAtR2ewgT62L0+gYWbIRUZviOQB5Pzc0pN0bx3hGxyaFXSWmeCowb1omeOS8YFHroPuRpP4rDGbTsC/YphLcRz1N1/dEEPEzyrJXbIG1IK3HnW9NrShycatZgzvgKedpLHkc7yYl5JvkU5Hz7lcrxofBJSKhgRCUqJQdSvzYwBSq6Cyzsg/R0qhedNe8OLJ0dzcDrdkI9v5twWqVbC/29DLsjRUjL/DFbk1GYEiXkOm7Bz6NOC6+ywRUecz4rsq7ArY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022113327099003)(261022105027099003)(10067099003)(261028144727099003)(261021121427099003)(261009223027099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OENTNURRSkUvTDhTMzJsWHlKcm4vcDNqdXR5NG5oazNveDFHRDc0c1N0U3p5?=
 =?utf-8?B?S0UrcFBlUmZwaE1UUnBoTkdRNVk1N01mQjFvSWxlVFAvSzZ2Qk9ueU5TcVN1?=
 =?utf-8?B?N092SDltdmI5ZHl0N3prZ1VBMFh1TVJOdkpxelYvSlRhWnBjSUZWNGVqWTBk?=
 =?utf-8?B?dWc0cUM5UndqNzZXSlBEL2k0ZWdFZ0JQb1FDdHZVN055WFhsQnJ1bXN3ZUhT?=
 =?utf-8?B?S1JLVWxabENOZXVxSjRBc00ydE51VEREeVV3REp0ZW1nL3R5MWhMN1A4SVlk?=
 =?utf-8?B?WWpFVXNhenFTZW56OWhJZ3NmMmx2N1ZaSE9CVmVURUVCQWU0RnFRdHF6aUFm?=
 =?utf-8?B?eitLaTRqR0tHMFRpS2g4a1JLSlNPa1E1S2hnSzQ0SDRyR2RLL3ZuTEltNWhG?=
 =?utf-8?B?b0hkc3pQeUVsWWcwelY2UHRQOWI5QWZWYTJlYm9kYkR1VmZiR0hYdU9ZWHdX?=
 =?utf-8?B?LzdrWmVXWkYySnIwSDU4Tzl3VWhTamdoeFVpckFMZ0xJY3U0dnptSUdXSEVX?=
 =?utf-8?B?Q2ZXM0Y3RHN5bzZKZzBObDJjZGxGZDh1SzJaSlBmeE95VUZDZVhYdDZodU1m?=
 =?utf-8?B?Z0xiLys5dzBubU5nVnAvd2NaTFcxamVreDcwMWttbUNDd1VpL1pTUUQwaWlq?=
 =?utf-8?B?dUJTYTVYYWU5ejV1aEVFZVNaSm1ENlRtNkNVMUxjOUJCUmVoWVFhK2RXaVlr?=
 =?utf-8?B?dFEwaG9sYVJmVVoxTkFtdkRJdGtlREgyN1JNRWgrK0EyUHIrZVhkcDAvbzJ0?=
 =?utf-8?B?Mk1RSUpTNk41MThSTzFKYlFUZWloUUZZM1VXUVh1aWdLbXQzdmNBMlkzOUxo?=
 =?utf-8?B?ZTdyZGcxWkYwdndMNHFFTHlTaTQ1dVVWbUxoRmhwUm9LRHdaeXdoOXltVEFv?=
 =?utf-8?B?K3U2T1hiMlJ0aEsxV3FYRllmOHF3bFJhRXZrdW05d0poWDA3N2dZRGIzVVlr?=
 =?utf-8?B?Rm4wL3NBV0pKaGN1a1h3NnVGdkFwQXZWZEVQcXQ5WnZ1NjduQW83aVB0OEMw?=
 =?utf-8?B?SnFVNlFJdG9ONDN4WEI3dWo2RlpNRmVLaDdMM1NHZTh4eWwzTmR3cXFQazRi?=
 =?utf-8?B?VHVWL0lydEVtWjNLYzZ3UTZvRjhDWEZsK0lYWTZtV0lDdDFqR1FnODZPSlRI?=
 =?utf-8?B?cmhoelhhRjZBTS9Md2s1a1gzdTFSL0pmdEplM0NiK1UwNXlQRjJCdk1ySmdl?=
 =?utf-8?B?NFZGbzQ4UkY0V3o1aUZmeFlRNTU2S1NoQ0c4UHgyRjloaEJRbjV4ekxZU21h?=
 =?utf-8?B?OWRtamMwYXBWemN6RUpGTzI2SVVjeGtmUkhVeVZ1R3dqSldTdHNvbzJTdnRP?=
 =?utf-8?B?eDRGalYyVXRMQlZycE9CamlyNWhKSG9RWGNERlhOTDZuekZoczlJM0pGcFp6?=
 =?utf-8?B?OFVlQ3JWQXc0U0M4S09hSzdYeTRrYmtjOG1salp3UHBoWTVFa0xOb3BzVURy?=
 =?utf-8?B?bXF0ak5hNFpVMERaTENzRFE3R0NGenB2YzQvTXQxNGNWTmZOZzk0cmZaNXlx?=
 =?utf-8?B?UHE3RlZMMG9aOGlJM2RjZFRaaWVnN1pyazZPOE5QSWNodEhXeHUwMWV5YllY?=
 =?utf-8?B?a0ZqR2JQVmROR20yVVNBSkFlc1NPb1VrVnNNK1IzRndpcWI3UE8xOUUzcDdz?=
 =?utf-8?B?ZnV2bnZRR3orV1pDNmUxWldONHpncUxZOXdndXdodUNIeDJhQm0wSGNpMnJM?=
 =?utf-8?B?Qk8rWHdZTGcyRDB5dGVDb3FFV2tuM1lCSElpbTBlcmtJSXNFTmFFUzBtdlhZ?=
 =?utf-8?B?bUUyU25JTWpTblZmMzBDY2hKSHR6QjlKSVdQTFBSUG53OXloUGlsdG1Ka3Qy?=
 =?utf-8?B?Q3pwUHVHQkRIb1J6clAzcFJnVklGS2ZWeGgvU0lMRmpvWEZkMU1mOCswMjQv?=
 =?utf-8?B?YXlGamo0NnhjSWlDRFhtdEJqNWMzRFkvSFJ4eitpZVV1Q0J3ZnV2U1dZeWly?=
 =?utf-8?B?c2VZTUdmaDE1enhscDY5RDVMZWNBVUlxa0ozeC8wYUxoQzFnYTRWN2NITGI3?=
 =?utf-8?B?bTdTRjZIaUZVMjRtZmxKNjZKUER6RW15STFYaXhRUnVVOUhDU01JSEFoTzNk?=
 =?utf-8?B?T2VBaURNUHo5ZlQ4cmdEQ093VnIybk1TZW11RmdjNDd3clBxKzBqNFlFZmJJ?=
 =?utf-8?B?R2w5eWdzcndtcHNvSGVwZkxHcG9oY1hXUG85bU1sZGhTNVRjUzA2OGU1dHJj?=
 =?utf-8?B?cjAwaHV5SHZRdTVBZVlZTjhtdVZIZ2puZzV0N1BHQ2hPTlcyaEhyOTR4d2RZ?=
 =?utf-8?B?dDVQbk5WNnkvUUd0akVZYnBuTDViZTBjMGZRaDBqZGpGWTkwRTlPa2dUSUIz?=
 =?utf-8?B?ZkZhcndlMTlmSXNRMnpUU3dkdnJ3azkrS2ZPU1NudXhRMWQ2eEpzUT09?=
X-Exchange-RoutingPolicyChecked: YPLfuwFd1fd3iaBLGBlhVsi++eipZleb25eLTChZD7gn+yHrv9ShFR1f/JioluzXv8aAU15O4JKff7YdqDj3yJr+OMPUNGdAAjNLVEa18U7/cDa1cpSXlcIAb9UW/BCWLP89LzXq/g8uufyChV1ReclY5ky3NLZulgeL26KlYnRWa25pESPlItRxo8B/CujMymw+W38MxNUbJkmFlkjAV6UJMzd2c5v8w12I4wZCxD3Xa/81hEyJhg+VWk32v8UNBZ7842XAu94lc1XcHPhyI26nrg97WbPUB0cXFvxZrtzFfi07FbIsJ17o2N7nJoS0uuAkhZvojtJdR++DMf4vTg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7964f3e9-5236-40d3-df98-08df50c4acc3
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:36:15.3636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m9CH1i6DlUIPelNX9U88mGg/BhEvVAmuhkFYbTKwFimA5ToYfLKPSuOJcOuGSJKIUNz7bJH5Qc04veM30OVN6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8339
X-OriginatorOrg: intel.com

On 12/2/2026 1:42 PM, Sean Christopherson wrote:

> Rather than
> get cute with a ternary check, what if we separate the two cases (all vs. nothing)?
> That would allow us to "fix" the M:N case entirely, i.e. to also handle the case
> where multiple entry controls are bound to one exit control.  E.g. untested, but
> this?
> 

I tested that this works for FRED's 1:2 (VM-entry control: VM-exit
control) scenario. I don't think the SDM has a M:1 counterpart but
future-proofing this seems fine to me.

> +
> +/*
> + * Note, one entry control may be paired with multiple exit controls, and vice
> + * versua, e.g. if there's one entry control to load guest state, and then two
> + * exit controls to save guest state and then load/clear host state.  For pairs
> + * of controls, KVM expects all controls to exist if one of the controls exist,
> + * so treat a "pair" as consistent if and only if all of its controls are
> + * supported, or none are supported.
> + */
>  #define vmx_check_entry_exit_pairs(pairs, entry_controls, exit_controls)	\
>  ({										\
>  	int i, r = 0;								\
> @@ -2727,7 +2736,11 @@ static u64 adjust_vmx_controls64(u64 ctl_opt, u32 msr)
>  		typeof(entry_controls) n_ctrl = pairs[i].entry_control;		\
>  		typeof(exit_controls) x_ctrl = pairs[i].exit_control;		\
>  										\
> -		if (!(entry_controls & n_ctrl) == !(exit_controls & x_ctrl))	\
> +		if (((entry_controls & n_ctrl) == n_ctrl) &&			\
> +		    ((exit_controls  & x_ctrl) == x_ctrl))			\
> +			continue;						\
> +										\
> +		if (!(entry_controls & n_ctrl) && !(exit_controls & x_ctrl))	\
>  			continue;						\
>  										\
>  		pr_warn_once("Inconsistent VM-Entry/VM-Exit pair, "		\
> 

This looks good. I'll incorporate it in the next version.


> Heh, yeah, because multi-line block comments inside of macros straight up don't
> work.
> 

I wouldn't say it can never work :) call_on_irqstack_cond() does it
twice with \ at the end of each comment line. But in this case there is
no compelling reason to do it.

