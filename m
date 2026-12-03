Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286337;
	b=1HeVGy0oh14+3XuQl5k4OZ2rrEOABOuarc3MqnQrJNGBdV+bDizDDbg3plbetLR07n+0
	 L3t0k4niC51SUEqQHWwP/jmfZaf98ETeiOczmZbiar4rkkbW/E1wYWALgUcfyxNXzJyxE
	 1FT8a1ctnqwjQzXEqIzpdfeqBiZRqfezOuQ/5jcs81SRTiYiY1DrLsIgrET6k9Qbez3MF
	 /7n4RunQhQUMCLpuCkYBFQl1cIDY6llXAVoyIu2ArfoMsLdrctAEjG9NNhe4EcJfL8w2W
	 ydTGjWhToVoHnBwUp2y295e2ft+vvY6mf4IrZ/yfjMjzru2npvtzCaKa0Xyjt4uL3fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286337;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:To:References:CC:From:In-Reply-To:Content-Type:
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
	bh=FUTQlrRhe2zWWjpRDHaozIo71/PNiuY6MMxUg/Cxwjo=;
	b=V8xyzSE0OzHFP3DTT7X/TqtGzs95JEHva7AHg1lz7YTW8vZ9bu6g12CVqwDvSKBe9V+x
	 aXK0MILB6tdXnVGjaJskOuXnnGFD+0yBSBHnMNdc3z++vqDgbZRGByLhRK/BEkcAYVExe
	 GrGQNK00OBJisiF6Dp+fvPuMIy1g2HE1GVAPXlUz4NlfcRGrh4rcrK019bNH3ud8vJBMi
	 LDUK01PbwJObA0MGBBZ0zqpHZ8Dek1i/2l+yLt2FQKm51A3ZJtvRpTYLtFI4/CuV1tGAw
	 xo4chTmHNXzraahLIpFUr1cf2CGQejYGgz8fICm61peXfZ6IItackcaPbKfWk0pNrig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ioLNiSU3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECD1606A32C;
	Thu,  3 Dec 2026 08:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECD1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ioLNiSU3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796286338; x=1827822338;
  h=message-id:date:subject:to:references:cc:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=FUTQlrRhe2zWWjpRDHaozIo71/PNiuY6MMxUg/Cxwjo=;
  b=ioLNiSU3E6vHu27ejz3azQVFPPKWs+nBERKnlGeH8Fd//r9VSWeekbje
   RwQKWZix2+3NNqAd8Z6drUM9Z62WlC9+P0LMDifSbRd59Lq5VY9EI7Xeb
   8nwAavaJiH5luIfbjoyBhs95N9stdg7vDiV990pR2EUahhpErj4zq9uco
   WQaFsA9e5V6qlURWcWiZV7uEq9ZjhVBj0FycK3UK1/rGk73rQHLtKRchu
   w7FoP5ADlCozmKCwoo7g8GOF+zj0QZy6Fjtmw2ZNvdwsWsSQPlldHfOp7
   mCBKESmeK4w+KczY73GcGLzxAsBILQcG4/xvwuCDdxdFhBoJy3uyenn5x
   g==;
X-CSE-ConnectionGUID: pkdyZUA7QVy4m2LjIv4i5A==
X-CSE-MsgGUID: qTo4/IPtQdCi14QU/wY1+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5123560"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5123560"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:25:36 -0800
X-CSE-ConnectionGUID: UORmhOzBT32kfTajd/VdCQ==
X-CSE-MsgGUID: LHVGK8CyTYei0g6DTJCTXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15395943"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:25:35 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:25:34 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:25:34 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.17)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:25:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sY5+evnnaKiIeD5Ta3bfhFqtOS4KPi/TFVFHQGdeyA+mG0s11n1oAP/fFXEFIkPpkXeK6GVqi3cMzsYAFANN6kQUnSqjsvabMatfEmEYVkzfygFMBslxqalcyhhLFFpEUH5P/v4xSwyzt+IaBO0rg230Dq4uyklxLUfBE9aZE6jHbPjnZ9Sh/jDwuAB/sVnOGyILAI6Pk6tEFaL5B3RWw0WXOnQUVJOinfPTU2P+qcK03P7CsEe3bZmBKg67iebR5irHAlzx/JEfjD0FHcX2OHwgadqU47wONi4g8oQNRA1n4aN3D5d/CwhrKgFb4St9kWl8B0tmIwQfqBb8/ylMIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FUTQlrRhe2zWWjpRDHaozIo71/PNiuY6MMxUg/Cxwjo=;
 b=uHq9abnAm5T3YMI3oMgAfiTew05+wU6UslhXuHesWtrWH0A29RSOiWkZhiyBNvChyRif8RrqBShObyfJggTSoh4/iqeodqdTTSnb7mKmEi2oq8qa4u0BUTk5vrWzRsv5wKsZw2II2pruAF/ZEE9PNIY/YPppqXYTbOoE0rOYvfevuz+3hW3tD6RNrohIRw+fh34VR7sWh5T7pcWCZMGj2UD6Ltx7i/urkwlBV9FFFE1Wtk5A4nR8SfXHkPDRxHu4l8UDfIF8vTbKzko6V95Ug+29Z09oRt1KJNf7X/2RqFW7ZPyWrQhrd3iZ+cHzmh0oTCwWddda6q+apTVq7zKdTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by CYYPR11MB8432.namprd11.prod.outlook.com (2603:10b6:930:be::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:25:25 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 08:25:25 +0000
Message-ID: <6294e225-2479-4bfc-b4d5-60d290f74009@intel.com>
Date: Thu, 3 Dec 2026 00:25:21 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] KVM: VMX: Re-inject an ICEBP #DB as a privileged
 software exception
Content-Language: en-US
To: <sashiko-reviews@lists.linux.dev>, <kvm@vger.kernel.org>
References: <20261202080224.4165883-1-sohil.mehta@intel.com>
 <20261202080224.4165883-4-sohil.mehta@intel.com>
 <sashiko-outbox-245215@kernel.org>
CC: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin"
	<hpa@zytor.com>, Xin Li <xin@zytor.com>, Peter Zijlstra
	<peterz@infradead.org>, Andrew Cooper <andrew.cooper3@citrix.com>, "Tom
 Lendacky" <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>,
	Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, Maciej Wieczor-Retman
	<maciej.wieczor-retman@intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Yosry Ahmed <yosry@kernel.org>, David Matlack
	<dmatlack@google.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <sashiko-outbox-245215@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0054.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::29) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|CYYPR11MB8432:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ad08e2e-2426-4867-6ce5-08df5116fb02
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: /vAdEA0mUL7UmBjYBM4j+EEk7UjVS+4oiOI74IyXEu9/NddXoSO0A7lCk81pDCQUz3xg/4S1yanRKtrFvJc92A4Ds10otitVwAE72guH62NJKgEL5maskgctaEuyJi3eAPUhC/vwtrFU786xtySSV/VV/l6LeogKPRsl+sANuY1KPGHnjRgik4u+7odKrUz/PPM/Yk2bigQ8kL48Na4oyeUTvv6wbEUCU598XvUBr4k0z7qzKWHI+A1xFe/L8TceKDlX6ttXuQkWCU2tIpUOqqDLMTFc6n7p+2sDHAmGXyT8a/+LRQEbyc/1KD/eIius5SPB32FInAe0/v+YdpknsKSPfFSNqbY73aw+q/EqzWU2GZ7QAKuTWb4zinFjKKb4byOvmwqjnq3TxhlE66eWPKEwxyi9QLiLYQExO2GeWxftNdtIS0CptqIEiWjmFyUttK5ebK6D7xNOuYH/b4HPt58heJW8vbW5aApaYxQJ6T3/SS7oAphtVo4fIui4tsz/hw/9kOWSJ/PsgCD3WBloVsPPIts9vjP9Lqzrr33E4bmiIQ9aIxbu271/FVKAL5/SHjmWp/VC+UQZhFc2fzSdqmAa9mnd6s6b2ZYw0ZrO/Ft6N/WYJGA8IHWJe2Y3VgMXETvy9NBntKVrTfL2Or+VfW/l+nEny/R0NLHITYf5dwE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWFMaXlzaTlvZUpyREF3NmU0Y0t3aU50cmpIVWxRODUrcjRkdUdubjlWUk4w?=
 =?utf-8?B?M2JqeGJya2I4dm5KU3JIUUpveU5KanlISE93MW53VGxkYkFqQTlRUFdacGFk?=
 =?utf-8?B?anByS0k1QTk1enpPYlF2N3p4TkpTbEZjNTlsYzJKWVhQOHArQlU1eTJJSDZS?=
 =?utf-8?B?ZWhJTzEzQjN3NGZJZmJCNFlRYk1qMHFqOWRqTEMvZDNFd3BsQ1FBSStndmdI?=
 =?utf-8?B?blJPa2MwVXdXNlMrUFVScHBva2JKK0VMYkJ3QkRzYm5EQnJuQUdtVlEwSlZZ?=
 =?utf-8?B?TmNOU0dRL3FweTdxVjhBNmJNTGxmZjZScXQ0QXRndDB6TVhTenh3THE0S2Uz?=
 =?utf-8?B?dDJJZWF4LzhqY0hYQ1o4SWF0Vjl1VDgyZ0QzVlRZVWF5cnl1Y2dpZFZOOTB4?=
 =?utf-8?B?bnNoRTZiV0ZMcTB1OUd0aGkyeG5HVGRodmhJVTlEUk41YVUxV3BDWlVjejc1?=
 =?utf-8?B?UDFUWm9ybndINElGNzVodU9QVGNycXBXdHNWSG52RFREWjl2VGd6b2RKUmNx?=
 =?utf-8?B?blBVdGNpRHBKZk51THRVUGVDRkkwVjFMYmZ5WDhFK0IrMGhEY3R5d0JpVzl2?=
 =?utf-8?B?bVVWUG54b2RpSmFWWE96RkxuN2V2V1JndVpLZ1BtVkV3UlZEdUVNakVCdTNm?=
 =?utf-8?B?ajZuSWdiWWN2RU5hR2lqNnpQRzVuT3IyVExOMjg1TVFISnR6dmkrWXZZblFw?=
 =?utf-8?B?c1ZQWHMrOVJJZ3Y2SnBCZmMxMDBVZHp3UGIrVEFBVFgzTVMxQk5iTS9KSlpY?=
 =?utf-8?B?QXpVdHpaMnBGbEdnOExiWE9IeDR0VFVBZmFJcm5lV1pYSG1tdVdoNUF2WVJQ?=
 =?utf-8?B?aUJ4SktzUVBmK25OUkZHdVdTU0NvajF3cTRzbXd2TUs0L1BldmZJMndRSGU0?=
 =?utf-8?B?SjA0QzErRUtCMXBUTXpsc2dmMXdScWEyUU1ZMXQrTjd6a3FnckIvRndPNldQ?=
 =?utf-8?B?SVRGYlNuZmJGWlkycWVscHNvK2VNaGU1K3ljV2E2TEhwSUYra3FLeHduNVYr?=
 =?utf-8?B?Vjg1T3MvemRVT3VaZno2bG0wbUlTY1gzeFBCNDBOZDJPOUdra0dIMTRocHNv?=
 =?utf-8?B?UjJ2Vm52ZDdlZmhTZjVlS2FSdzBQVjVhRTNrQ1dNemlLTlFadnBkcEg4aFdZ?=
 =?utf-8?B?TEk2LysyZEtNb1BBK1F3UEtiaGhhOEJ4Uzd3cUtvTUdLOGlIQ1ZSS0tRdW5L?=
 =?utf-8?B?MXZmV1RUSUo2UjhTS3htT0UzQTE0ajhzRGJTazMyZUNnRC82VGhkRUF0cnUz?=
 =?utf-8?B?c3VpOEpkMVpwV2R5dWNFaWg0aWMwaFBicE1qcU54cFVCOVF4aHJ1aVhmeVpO?=
 =?utf-8?B?MEhrZnBGblMxYm9CbCsxTTd3TTNaWjhYMjh6WVFXcE9yNkZLT3MxRGVNNzE4?=
 =?utf-8?B?alpXNEZuelpsVWxXdlNPSEpuRUNvMkU5VEhlS3FrcFp4aitIazFDNWFxc3pM?=
 =?utf-8?B?R3V5Ukx6anY4ZlBFT0d0OXVZbDIyY0szUDdpNWhhVmk1clpuaW1lbUFPK1dm?=
 =?utf-8?B?eEZWZzQvcEhqUVJPMmNkVEhXcW9Ec3hUWUdocW5iSmVuejVDNjY1UlNJbVZQ?=
 =?utf-8?B?VEk1WHc5aHlyTkJvUGEyMDdRSVNKaVExNkpkMUp4MUFPOUtFZi9qRmJRcjNp?=
 =?utf-8?B?R3RpVFNRanhBT1ZVRzFqMmVIQVB3V0VWYTJUcDFIbWxyVVV4NHNYVHFiS3dj?=
 =?utf-8?B?SExVVVFBd2phbm4zT3VaMW5qOEhtelRnN0p6b3RnRHBMTkw0cnZ5cXg0ejN3?=
 =?utf-8?B?Y0ZrMmE0VElqdG5hc05QekU5RE12OGFMbFRSZGNpRlFaU09Qb1NqbnNJcG9H?=
 =?utf-8?B?VGNESUJOMEUzQWtyYS9CUFVWN0FLa0RMcG4wOHB1V3VSU0UwSE53NmdEbWNK?=
 =?utf-8?B?MVVjV0libWJkMk93VGZDK29QK1JidHpYaXhtLzRSOWtWZ3dmL01XM1BzbkUr?=
 =?utf-8?B?R2xMZEp6K1dXU1NsM2QxN1FGSmZaeWpoKzBISVh6Y0luYS9jVzlxTjFJRTlN?=
 =?utf-8?B?dEZSbWNxclhsY0JYQnMxVThwdlN2aDMxUG1Xc2NIWTU2MnNDQ1k0U3V1aW5T?=
 =?utf-8?B?eE8wenU3RGV3VkgwWGpZYjc1T0JMN0RiOXorN3lMWTdLMHNFaXl1UTFtRnht?=
 =?utf-8?B?bXQ0UjJZRHB5K3lVY2lIcFl6T1ROV3hmcEF5Q0dERmp4cytGMEhJK21DU0kz?=
 =?utf-8?B?TmgyNllKc0E3Q2cyUVo4b2ZCK3Z0bXBrY0NzRm5hd1hqbTdobUNjYTQ5Mi9R?=
 =?utf-8?B?U0Z2dHJBOWtyTXFudFpMR3IrNGtsY2R3ekNCQ3lsajNpNWpWL2p1K0VMYllq?=
 =?utf-8?B?d0RiTm9rUUxGN2t0UFc5d1VrQUlwV3grV0c5b3dTUVdvM3hKUG9nZz09?=
X-Exchange-RoutingPolicyChecked: Hi1qwBEQKHiN0ZyLpmJ9RrJDvmsC+uUWXcu6U/Hwzx3dCjhSq1RF7pjc4ltSntwjixeEc+PH6N7Ea0PiCLkPU4+Aq67FrGp79cx9wjdr5i0mIhOsGHsblVqc8acUOqBuSbB3VHX7DEA3XrTlMhq7u0duRphagpDqtEw+o7NSeSqMw2NVSzkKpmUpgXAj9wO2Wl1LdMJZo9HKWXX1tRbWcYH3w4Mncdsc5PSDMDGpROxXqO6AQbjRYm/eGyc4r6or6q+GCRmib9FQCwUv/8vYd2ohPy71CMlxX12QTvGrNoMi9xJ4dLUB0kED7OvXo4Ftv9PkQyJrfgeIRefAxCnIAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ad08e2e-2426-4867-6ce5-08df5116fb02
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:25:25.4063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 539BXgOpT7MWWIfaPOMNr5q5J8sXTwMfascMZLhyaalVAwh9+kb3fZLJs9t1MOs+9W4CQaG5/6wVWW1oYhdnEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8432
X-OriginatorOrg: intel.com

+ Everyone from the main thread (because I am not sure how to dispose this)

On 12/2/2026 12:35 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: x86: unhandled ICEBP payload in
>   kvm_vcpu_ioctl_x86_get_vcpu_events()
> --


> [Severity: Medium]
> Can queueing an ICEBP #DB with a payload and EVENT_TYPE_PRIV_SWEXC corrupt
> guest state if KVM exits to userspace (for example on a pending signal)
> before injecting the exception?
> 


The window seems real. It happens because patch 2 leaves a queued INT1
out of the vCPU events like INT3 and INTO, but those don't carry a
payload. So the payload of a #DB that isn't saved still leaks out, to
userspace or into DR6. However, I don't see how the guest state can be
corrupted.

My LLM says:
 - Without KVM_CAP_EXCEPTION_PAYLOAD, KVM writes the payload to DR6 when
   userspace saves the vCPU state. After a restore, the guest
   re-executes the ICEBP, and the new #DB writes the same DR6 bits
   again.

 - With KVM_CAP_EXCEPTION_PAYLOAD, KVM_GET_VCPU_EVENTS reports the
   payload without a pending or injected exception, and
   KVM_SET_VCPU_EVENTS drops it.

IIUC, the fix would be to leave the payload of a queued INT1 out of the
vCPU events too, and not deliver it early when userspace saves the vCPU
state. Maybe something like this (tested with a throwaway selftest),
folded into patch 2:

--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -2978,6 +2978,17 @@ static struct kvm_queued_exception *kvm_
 	return &vcpu->arch.exception;
 }

+/*
+ * The vCPU events API doesn't provide the instruction length that software
+ * exceptions and INT1 need, so KVM doesn't report them. As long as the
guest
+ * RIP isn't advanced, the guest encounters the exception again.
+ */
+static bool kvm_exception_is_reportable(struct kvm_queued_exception *ex)
+{
+	return !kvm_exception_is_soft(ex->vector) &&
+	       ex->event_type != EVENT_TYPE_PRIV_SWEXC;
+}
+
 void kvm_handle_exception_payload_quirk(struct kvm_vcpu *vcpu)
 {
 	struct kvm_queued_exception *ex = kvm_get_exception_to_save(vcpu);
@@ -2996,7 +3007,7 @@ void kvm_handle_exception_payload_quirk(
 	 * safely defer delivery of the payload.
 	 */
 	if (!vcpu->kvm->arch.exception_payload_enabled &&
-	    ex->pending && ex->has_payload)
+	    ex->pending && ex->has_payload && kvm_exception_is_reportable(ex))
 		kvm_deliver_exception_payload(vcpu, ex);
 }

@@ -3016,14 +3027,7 @@ static void kvm_vcpu_ioctl_x86_get_vcpu_

 	memset(events, 0, sizeof(*events));

-	/*
-	 * The API doesn't provide the instruction length that software
-	 * exceptions and INT1 need, so don't report them. As long as the
-	 * guest RIP isn't advanced, we should expect to encounter the
-	 * exception again.
-	 */
-	if (!kvm_exception_is_soft(ex->vector) &&
-	    ex->event_type != EVENT_TYPE_PRIV_SWEXC) {
+	if (kvm_exception_is_reportable(ex)) {
 		events->exception.injected = ex->injected;
 		events->exception.pending = ex->pending;
 		/*
@@ -3033,12 +3037,12 @@ static void kvm_vcpu_ioctl_x86_get_vcpu_
 		 */
 		if (!vcpu->kvm->arch.exception_payload_enabled)
 			events->exception.injected |= ex->pending;
+		events->exception_has_payload = ex->has_payload;
+		events->exception_payload = ex->payload;
 	}
 	events->exception.nr = ex->vector;
 	events->exception.has_error_code = ex->has_error_code;
 	events->exception.error_code = ex->error_code;
-	events->exception_has_payload = ex->has_payload;
-	events->exception_payload = ex->payload;

 	events->interrupt.injected =
 		vcpu->arch.interrupt.injected && !vcpu->arch.interrupt.soft;

I think even though it doesn't fix a guest-visible problem, it does make
the handling of exception payloads more consistent with the API's
limitations. KVM_GET_VCPU_EVENTS stops reporting a payload without an
exception, and saving the vCPU state no longer writes DR6 for a #DB that
isn't saved.

This isn't really my area of expertise, so I would appreciate feedback
on this. Does this seem worth fixing?

