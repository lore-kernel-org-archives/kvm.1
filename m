Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796304316;
	b=FpAnGw8/7qOuotPv5hA6RInUYmdb6kr+d/3vsYc32LAZw0ebCb1TS0Lpn4NtVBnyWQsJ
	 x3F1v2DTFGsDN+Z+1g406JqGSIVw+aqcbyvgRhWvoyTwqRjRYd1KxkYRdezy3fS/0Hoo0
	 sdsw2cvxaTOm9KAMMlkQegzTleaulPh2/Tzbb6xIgC/FBvd03MqlCa/SpxV9QTYsaiEbC
	 5ajFrukPaPflQekkIi6vrY1Fnt+bMpivT9bRIHjBTwT2+ghoxt5ZZIWYdE3XMPn+JNkhO
	 fRrq8NxneXOrYNQRSBdK9E8+p/phPlWyeLn7ZX2vrVX0m9U9ghNlMvm8kfYQYqVNiBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304316;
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
	bh=UxYNRXwIsM5Bdup3ykSpcV9NnQzjAdA3b+SJ0fsGHG0=;
	b=d5lHl6bvMQQEQHN/utCzBdOgVAmUEBA/H21jrMP55drlo4+s/CdzUzSqyZPqRmyx3pOe
	 GjgdkqsnhEhlkCifNPYk5FrntnYUQTDiwxMTHruW3a9hbzyfIUt3l/OxpSQlAxO+qhGVe
	 bUGr6n3UTXGM18x1oNzzuFUQimzZfqhPMmk9ZkaxLjCAyCRjSDF5+y2FsfB66upBT7fn8
	 5TSUSxsOri9aKULdKS4UGTL5hxbDSjmwjMEM0AMaLcH2Z7hFWYY7MfYZGkf8XgPv+Pbs8
	 IxSe0DCfxtWeziQsbhxou2t4yAw7TNrVkOKKxqpFa1CAixv5SHQWYGq8778onALDJkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="RAYla/Ex";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA99606A322;
	Thu,  3 Dec 2026 13:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RAYla/Ex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796304316; x=1827840316;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=UxYNRXwIsM5Bdup3ykSpcV9NnQzjAdA3b+SJ0fsGHG0=;
  b=RAYla/ExKDoj6xfQzUGC3fTWeh8I3GeDTTxpvdga2pbjWdh1fSlxFSfV
   A5T1+PKujSIWHpe1+36yz+v8yEg+xDVzo5+Pqh2Q0xWOVSLECWIn0gdcY
   sggRRnsEhhOqoxL5r1coZGrnTDmmL/Ol0iKvN0wlRNQOa2HAXicdr6uME
   W4ReJojeL0IzGCuMun8oGr2eVaxLcVJClordJ1jlsyTl+slUL0EYPANOC
   qxZRevidMIRrOgO/xemM6RyNK3eGvMf5ZfE/9e5lRNWOEYLtEEIZIz9wU
   LAcVM5UTgGxATCFUidQIbIAD0Ch858pAVkNDMnfTSOIMQEgpTylCVLhbI
   w==;
X-CSE-ConnectionGUID: EzY/v3MsSb+okc+5XhRVcA==
X-CSE-MsgGUID: jibPMQH2SlyR/cj//FRmdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="9937"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="9937"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:25:16 -0800
X-CSE-ConnectionGUID: DeXzV5S8SGO6P4g8FIhLHQ==
X-CSE-MsgGUID: eCQROC3PSP+O5tOQ1P/zHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14010201"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:25:15 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:25:14 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:25:14 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.39)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:25:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u7qnJhVfRAT5H/73nYvlMarULo+Js7TdZMFsnWzWcdn5cWhNALvpmnuQbDru/9sTqGjpMBCoXd1mN9aZm7T39QM7ESQ8V6JO6H4e+il0IwiUGTTR+BW8lzHPLUJ5aPQCst628foDWPBRcVNk/801fLVRguJuniSJYXOFhFmnm6atsXJMmn6u1q9tGeOzD27HIIBHucW1kDax/MMEaBC6WwjI6QyIY9hrEC4yMGHYH153PcSpiDr9w3TF165hUr7YcbYCc2Ndw8C5My+EFbhiT2A6IXLVNq6rmprmeX35pExXrhNAea1kTqLg4zvRkTbwebXgj0ue9m+VHCuwWqimaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UxYNRXwIsM5Bdup3ykSpcV9NnQzjAdA3b+SJ0fsGHG0=;
 b=FW4T7+MZauijONWff9xDm8Y0Tpaver9Mekp3eAqoVTzM8UUfq6yQYVgLkUPRQSDubn78VoiU9cylDYJHYasM4Pg4iHzCz0fK3iBj1dMITMhELn9OvdS6hfeCRnMsTyt2XHoCKX2Ilfp1+UMUiXgCExh4aanAjekVy5JBpXBS3M3QM4jrV92fLCA1AOPD32NSb5AU52n+zUIVu21Y0Ca+PK3t/4GtFICjdrUDGnk0FHMfYQ7MG4yAvlFUvsspAdZzJjQ875qHhxsk1mh8uEnH32l/ZI+fFe989RKJqrjFOxGBV0r64v/eKIkg5DhldKM7zbhXzJOyLm9nbneJ+lLTYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DSVPR11MB173328.namprd11.prod.outlook.com (2603:10b6:8:3e9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 13:25:07 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:25:07 +0000
Date: Thu, 3 Dec 2026 21:24:55 +0800
From: Chao Gao <chao.gao@intel.com>
To: Sohil Mehta <sohil.mehta@intel.com>
CC: <kvm@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Binbin Wu <binbin.wu@linux.intel.com>, "Chang S . Bae"
	<chang.seok.bae@intel.com>, Zhao Liu <zhao1.liu@intel.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] KVM: VMX: Support the secondary VM-exit controls
Message-ID: <axFtp4sB6zlkiYXR@intel.com>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203065149.2952509-1-sohil.mehta@intel.com>
X-ClientProxiedBy: SI2PR01CA0045.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::19) To IA0PR11MB8380.namprd11.prod.outlook.com
 (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DSVPR11MB173328:EE_
X-MS-Office365-Filtering-Correlation-Id: aada15a4-e6d6-4b51-2854-08df5140d911
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: ATW3iowyYSMEmluiDavYRjy+bvccyKwUKtE3tUcWWya9R4xJeL49x61iWEaE7lchAQzObY0eqcXXv0SYNQALdakt0ayaIpkr7RyyqDRSh2CcYbh4E+a/AxT2WL+pmT3/z4bycHjFZEfyWqCeTamr+LY+jP2X4csEOxTv7nbak+UqFgQV6+pt2dpTesBp9caXt4m8/VCJwKq5Mwj04Lt/+NPT6ABScZSC8SoLcV/OYYevI31Wpree0+Zcw81wA8YqF4NYJWr2R7XlYZLrHpnDXFO0xm+Hb5hMMpLt5keMduMWf7hIRCes23/tqK2kkeZmITc757I4xBE5vWJ4ucDUgvF9whEFNcUZJ6+SGrGu0ALgGjoIIGGcjn/CgQDbUqMFIbjvgh8iw5Tlbl/64H5PaKwD8lZngUdlCLvR/a6zsF78XpyoKnOliPgBrFqg8LeYG8LLTHz3f8S/wpD95CQSNJwhzcLD0Qvi4EEWcel6mMC+OFTP8B9N7jJ8DJ7l23llaTvZeKKS70c90F4IAMFfGYnXrw486BerLJfYFCuppqCFNjEUlGjUpzOM3eNEkhw2gWkpF84orU4jH+yupf0y5mysF9MvXmDZnaloniQN/a6Q5gCidUdEA8CiuD3RzMIeFLsVL805F+57EHcPZKKID2gx07xW0iOGHLCZl9ZPQLg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AXomN0c3c6A/X+XwqFYFYrbp45SOZhK46Mq5NOWhDXFS9F6vJ4wySgcwQac8?=
 =?us-ascii?Q?pX74oa0365UjjTwayOFeLaYpK/Q4RCx3OnrEBfQtFYz15xs9AK5V2slzz9dA?=
 =?us-ascii?Q?cb2b6JzJhpGDiwQjujkoNnSUlakvPCW5GZm787u3VoN4ifEzI4srEUvcOtB+?=
 =?us-ascii?Q?h78tPtHoB2QV9wWQkp36BOhjohi9+OT6ZYJCmx4zHNnjFa41e3RY5zX/9E31?=
 =?us-ascii?Q?DzNu+C8MEq4AMiXSODWhO50sxIwBxglE14dMC6hws2T479XRawqCB38fugcG?=
 =?us-ascii?Q?3hJ8uvrFzGNo3tsO6pq4F8dhsvhZiWfEDswrxQ9AEhfJnVxbp7Io0G3hjVaD?=
 =?us-ascii?Q?ALv8pFfnnq0GglJdb0mjdyJIbL/zeEFstCJXEwI8cxCxktTeN0K+VFgZOh4v?=
 =?us-ascii?Q?gwFE4hiJjsA7OX4MSFm0XPFm2Gn2KVXA9iNv4p2QnyBVB/t1Ha2bKSz1G+IP?=
 =?us-ascii?Q?10Y1WHJWcpmTxQphb4lbNmt7wShVUCa0RtLO1AJxOywRZ5FNo9ESbZBnxdD7?=
 =?us-ascii?Q?nkJHUO3DEsI3WeaD+37YDGhBLUsQTo13Vx0ONaWNY9NpfLNZGP7legziYZsD?=
 =?us-ascii?Q?M1S1guwugGWhoG0obwBkz8JLiHtGxBjHN5IWUC7RgM9ixdCXGwDda0TUavGQ?=
 =?us-ascii?Q?0tI0AYyrpW7e27zXwynZEDES1pKHV31dv2AiXkg4sxop8YJxTnjMhfDVLP+e?=
 =?us-ascii?Q?HhY7WSV8VDCMgZoCNuO/nvg1MJCfl3VC4mu40q0OQ5rBOPBtmIEXCOlbz/5b?=
 =?us-ascii?Q?WSIWqNmULZGqFXk70s3ALGQKzlkYAEiOrFnD2d/3oCbrja9/WBag4VW/7dPO?=
 =?us-ascii?Q?bcqC9kJFLDzXdkfAoD1VYzkig3KtxL1jobet+8sB3Ig40eixGuDHPczNn1Xd?=
 =?us-ascii?Q?1k+JtebAY9cKE9lUmblX/yjbq2gupAhjzBkImP9YwbUEqIdtckDaEvwoCA99?=
 =?us-ascii?Q?yHQs9flVeClwem7/U50GC+Qo0sgEsoTgg3jnoqtAcsH0MQUG9x/mDSAjw+tD?=
 =?us-ascii?Q?dfTnhrJsUy+7CgmTjs5m8U688rocc/McirSE0ZzOyswOTPYz2Qa9SImNfzkT?=
 =?us-ascii?Q?pECEPcXeTAP7QQDVZzXrMQvuASDwrYJoauqgE6u9hvWJKWQfCx54f06hrtNs?=
 =?us-ascii?Q?sHfVHFXZSd9rB+hyAi4zFkdJzPI0NjN5vk/dpA7KuhT+ZAPc/emzX2PGm7vw?=
 =?us-ascii?Q?PwnJxGH1jVayD0QEyxMLPsSdQSVZHCv5CIYd95zJ4klrJvAAhdM2LZbpbQcU?=
 =?us-ascii?Q?PICOLfprMSfeDCBk/S6HxT3KY1VjD0+RYKxxtYbVXEPrC2+5iPK28OfV0uyS?=
 =?us-ascii?Q?DIWv6g3z9LmCJnucdBD5EAoiRPFw4YIb0EETFlzcOZCqAb3R79nibvNZUtoO?=
 =?us-ascii?Q?twJMXaKomhl0+sIRjdPctuRinMU/U/kw/wBurYc0tQWTzRU+BRN5GNqcGVeL?=
 =?us-ascii?Q?hvTb7c2bMipc3jomzIvLSoOl7zkOBuz+liKmrj1RoFZXjDKT7gyKLv1S6yQP?=
 =?us-ascii?Q?ZRqrJaSZMG0qi3sxu7QK8bLbLi8TYL1dnt+GXB/OIaEjm8hCqID8ErnqOClS?=
 =?us-ascii?Q?wzvQpzYoNF3GNFMXhEco8O6dSGKRMe3tba4FVbphK3RYwHXWd7CnIi3T4br2?=
 =?us-ascii?Q?/ML715qQWfNK22aV5UhzIH7g+RQuNczR2vOZehPYIl7RbHQDhO/584R6wlw/?=
 =?us-ascii?Q?fJ6ZDZXSXEHa6yHydB1pRrxh1tqx6pnXi50UHp2Zpd/lj5wZAcx0qV+CdNSY?=
 =?us-ascii?Q?KTNjvvB1/g=3D=3D?=
X-Exchange-RoutingPolicyChecked: T3LYLjVRu4tF5apc92s0RFM7ALn6rE4NU1XWOPCspqXI/+SyYVM3IcdcnZEt+m1G/fV6CKL9YPAzPOmrNsSmRV9aN+z8QtrKzMuTKQXifUaTtKhZhf+Di4mD0pAdXpNEq0Vbx5n5NekKOEuq3Gp8igoOvf++DalDbrvlOBWUuAPqVEra2Qs+o68eWMPBu1BudjsdZT0XCc5DJGyRMq9F2kockPsS4hOOxTjEYgUfhd9UCizNF7FN0dphvdBKkMGdl0/4+zSBR1sdYYyFT3hV8xFDUUhbrJ+kWDvdsyDmK+MqHtuzxBNVVxo7UrLedPg9EwLXxJSHp5IxqxnKIyOvKQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: aada15a4-e6d6-4b51-2854-08df5140d911
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:25:07.2685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KGCXx3zgF1zeE8mWNnWQAaz2U7VVHqQp/fURftQJGcmx7MvjY9V5c6/0gzNDh9pwfQeR63cQIw4pO8tlDLIS9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB173328
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 10:51:46PM -0800, Sohil Mehta wrote:
>Some of these patches started out as part of the FRED KVM series [1]. I am
>working towards getting the core infrastructure pieces ready first then the
>FRED guest support followed by the nested FRED support.
>
>This series focusses on getting the secondary VM-exit controls support in
>place independent of FRED. Preferably, it can be merged into the KVM tree
>separately. Otherwise, I'll place the patches at the beginning of the FRED
>series for a combined merge.

The series looks good to me. I just have one nit on the changelog of patch 1.
For the series:

Reviewed-by: Chao Gao <chao.gao@intel.com>
