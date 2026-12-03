Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339821;
	b=ePiwi2UdBSratvF8mgT3Mc80uq6S6kT4Ur0S0Hg9VKOWRunzyTGCj3xDu6xoSE7YDf8B
	 RDJMJzYjEbHuVVi9Ur0yGpj/WFiDEBt2r741LVGUjNBWyrOxXpkbPwwdBnP9DKxR3Keqd
	 cEY38/qkR4OmC4NVQjV54S3JDJ40cq64hwE8Cy9QzTeIrpmd4CBmW4OZE74XhnFih0zvy
	 C/omrKNBiu7lX2LANov6TENLZURFU2gKyXFGilviV0LWtdDicH8v5QZvJCerqMMuaQweV
	 VtVmtMI4hgUuJC8P6d6WvkCaQvrB53/SIkVPUyYL+xwjVw8fGHyENfJFDcFeYpgLwjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339821;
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
	bh=VHXfleMAnBHXL0oPSM+MvSyJKcOWUzuLStcSpOOgWKk=;
	b=WuayR0EpnfMyaL+x3PTpIgFvzGtMYp2BUS94980SfYjvbXySgMgFiAirhni5HFmerYVH
	 BsX/p8O5Cy7hlm5+mPQCUTqUAEwoDyc5jEt3/Ftc0mdp6pf/OFofKwD1fbOWsI4x8qW7E
	 DzKSu8s1flwq21fhSaI4jwt07QP0E4oxjiUX9Zcwl8h+pKKi0tDh8j1aRmx6GFghJhZ+r
	 gTV8sgMMkbbqQsTK8A1lz/aCbRso1/gRSBaRGKuEDYBrMkDiK1jWCaM78Vy3Ltw5v4WYB
	 q+zJ++ygIj9+FazGBfuLviBOoB6UO3t9Id1fYe6QsHiSRyVIMRk6VcwdH8jFyYth1fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrfwqoDY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C19606A32C;
	Thu,  3 Dec 2026 23:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C19606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrfwqoDY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339822; x=1827875822;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=VHXfleMAnBHXL0oPSM+MvSyJKcOWUzuLStcSpOOgWKk=;
  b=OrfwqoDYVzQw6Iq1wsu1I2xOFn1GIuj+z8Gf0s42/Fker8MIeW/4+T2V
   8SS/AZXGCEXDuOJVd0Eumhu4+IWuviDCXAYBYTUbrrKjo0ZMRAMQNJAKY
   jce4ktCe1prjByvgkf5o/LZ1PPxk7dGmYlqKSemOUxzW5NsRwpivSz3A8
   m6aggckV+tfIwt0evVVr5A32JIoLv/cl8fJcrmbl6HOjQ0lTbiYzOc+it
   Ks5WABIa0x5AzgAd1EI7hL4TCto151Xmha+DT8Dz6DKeSAREEmzoCzUwr
   h4EZtKLUrbJmXL7tBHoLxNO0AkphGZ+lgt4pOF2IgU34iSH1ozFZwSUKc
   Q==;
X-CSE-ConnectionGUID: j8avd9dVRGmzGlhUeFgmsQ==
X-CSE-MsgGUID: VYsucZ9bTr6Xx4kkRvEQMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5419728"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5419728"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:17:01 -0800
X-CSE-ConnectionGUID: YCqDmXYBS2m/MmbJbqD6Hg==
X-CSE-MsgGUID: g1HPhzXeSW2A9GByYPs8uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14306756"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:17:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:17:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:17:00 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.66) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:17:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZwKMk1RFNuzU1xlBGr3E7QhllbpWYIYuf+sWr/U6H9+v7eUOxbJQrzyaA+71X7uaUTnjVm8aMZQJy7JMMF66yiCkivR9Y9jilfM8amn+q3UBiyA4Fon0gIprx0r7NwXgkBORgk0bsqF4pOAbgJSKVgj8kDeqbqKqlADFfchVMcwqjK1KdRdwnZ8KfhKQrQDLXRSEN9b6Pps0dnSppVIMigpV6Ed3NdG5sxPvUhFJxq9GOz+TxWZNPe/3cS1XMNUwwKQihDx+8SuF/FEr0pBqky2QuB7O9VvHWDJNK4fkOv/Rr/jYw5WkMEXP8ueQt4vDABtGwa/rLFJyB6rhSF1qpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VHXfleMAnBHXL0oPSM+MvSyJKcOWUzuLStcSpOOgWKk=;
 b=yokDyV9od/w3I3NvFQ/EwmxFD5ATs9ieNZOxHDcwsIgv6TSn8xH/MWLgrshEvlQOu/7XTl2OMLH3jGfOIpd3+a92F4ANkW1svDlSNiCaeR2tEMC8jdPlfYlAkaYA97FXyxjFWzB2656wBED82vmf7kpDFpNv/4jrhWOUEZgsU1VrjKS5QxrzK2iIZfJrcKPANKUqakjXoZYcgWqaALfkkN7FBL2QZaGMjJLBfZaKAM1mBsT9w/OkSDqhXcIhtJ/UeLs3XF9oKc9w+OM1fPvQ6RiYHPVL69j2/9FsfGReQgO1rBwQH6A/cgycokXHZbKzqvbuAT1b8qVFD6IB68F65A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by CY8PR11MB6842.namprd11.prod.outlook.com (2603:10b6:930:61::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 23:16:57 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 23:16:57 +0000
Message-ID: <185bb378-feaa-4a26-b93d-8ee1bbd36107@intel.com>
Date: Thu, 3 Dec 2026 15:16:54 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] KVM: VMX: Support the secondary VM-exit controls
Content-Language: en-US
To: Sean Christopherson <seanjc@google.com>
CC: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, Xin Li
	<xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, David Woodhouse
	<dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, Binbin Wu
	<binbin.wu@linux.intel.com>, "Chang S . Bae" <chang.seok.bae@intel.com>,
	"Zhao Liu" <zhao1.liu@intel.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>
References: <20261203065149.2952509-1-sohil.mehta@intel.com>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <20261203065149.2952509-1-sohil.mehta@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH7PR03CA0012.namprd03.prod.outlook.com
 (2603:10b6:510:339::24) To CY8PR11MB7846.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|CY8PR11MB6842:EE_
X-MS-Office365-Filtering-Correlation-Id: a259689e-e291-4ee4-ce6d-08df519386c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|1800799024|376014|23010399003|10067099003|261026140227099003|56012099006|261022113327099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|11063799006|261102123227099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: ge3RgBycdh9PbPtkTHwUulpr/M8FcCmNpFjVJ6UkSSq4VLkPDJebT5Q08zKwrmOPattaTw09QoGaSj6BowssBsiwjp04N+sNDOlD7LYAPktEimlW25xkkH4ckIy1J2x6gdvBtzECfEQ2Q9nSRTgfeCmPhdJ+JXPdtOVJC6ueaq6vlSiN/Nl0ltI1HAs2JWVSSGAcLDsvTAExojOpZBcFmEBbsT279LJzcU6FGm5tqTc5MzOEJ9jhE2eABCsxTEix0gePSlLn4l9Kf+kLLVyvytt/k1ZJvtaJhj397AUgNJ4wf4Nf+zKbQyxfFzoZY/exOzx3EXOSU3PhTL/jQTsTGVFMiIovqD5c3okMyoKrQevtRbClkBpCl7lY5eCnyerGWeDNaWGvczD90hnUzdD59vWa11bEfWCgtrSqVN8gAZ6GGQ8plBvNE8IpA87iITYUkvilnxKVQ1lFptdqjp+djEoDkXPBRCXZyrhUVrUqcIkrdW796jGb1KAZgKZZV9lYx2HA0HH5P6KJSg0HFdDvTT5fduqR+3v+Nez/MklR97iHkQSep9nJxI6cALiYFo5QioZCP5sZkdzQb1ohOsBiXY4+XmrGAwNXqiNXcQz06YwmQgONnQeAiZS7XVx3UmnbF+7/w6eXH4h2pXMWumjQJSsFr4yq5szRzS44XNVZNoA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(1800799024)(376014)(23010399003)(10067099003)(261026140227099003)(56012099006)(261022113327099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(11063799006)(261102123227099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VmZGY1AvaC9wWmkxTytzT2pqdVBqWm1PTmoyMVdxTWIzRFYrc0k2cXEwaVln?=
 =?utf-8?B?SGhab01BNGI1WXM3akNZbGp2K0d0QytjSVNqc2ZsN1Z3QjJXcHJuR3RUMkE3?=
 =?utf-8?B?ZHdtWjgzcWMxQmhVaUZjUW9ielFTT3RkR1pNMzVZVjlLUWU2bnovUW9mUnRn?=
 =?utf-8?B?MlNYMjBSRy9yKzhrWWdIN1JkKzg4bjhVOG5xbnJZaXpzSEZWaEsxUGY1ZVRJ?=
 =?utf-8?B?ZldVTG1tZHkxQVlqZ0NSZmF5em5TcDhpb3MraG9nNUthaEVJNlFJVzVibDRS?=
 =?utf-8?B?c1k3dnJpOHk4T0N2WFlsdktvZCtmdzM1ampGUUNSM2Y5eUhvdTRlbDhzWklr?=
 =?utf-8?B?MkZDUWFHcWlBZXRUelB5ZG9FS01OMDhuVTFjQUp6eXg3T3FIT2EyRW9PVzlr?=
 =?utf-8?B?WUdNWGUyeGtKM1ZGamRDbTBsbWRGS2UrVE9WR3RNb2p2MlYvQTRoTEFGaUk3?=
 =?utf-8?B?ZU9jbmtNcWY1NDdnajEwTmgwaEpWN0dheXR1N001c3dBakFwYTF0S29aNnZ1?=
 =?utf-8?B?Q0tpTHJXNXdTaEQyWXBXekJaU3doSHBvaERtK0k0VklWRFlqeG1QRzcwQ0hu?=
 =?utf-8?B?anFIUTd6WWFJSitoYWtsSHVJSDBzcVY1di9sa09HaVZPdHNsVzVBUVVOQmFW?=
 =?utf-8?B?YTJEejVrelNZeGFiekFNQytUZkwrVTlZS3dxNk5CaVR5UmFhYnplQ1JMa0Vo?=
 =?utf-8?B?eEUrMWx2Y3Q4M2I4bFpqYmEvQlBobHJpN2dlbGR2RjB6eU5meGxiTTh0ZlF4?=
 =?utf-8?B?V2k4YmNFc2ZDZWVJaHpqRGVwS0kxV0tSTk1iUnlhazdrMTdPU1l2elRBM1I2?=
 =?utf-8?B?aUxMWlplTDY3Mkk5RUVVREh1VTYvYjhocVVXOFhFczAvTnVRWERXVnczbS9M?=
 =?utf-8?B?VGtCZk9CUFd5Y2g2WmdrdGtySExMWnZYb1ZYK2liekhKbjhVb2ErcXh3WFRI?=
 =?utf-8?B?Vjc5QkFVaE02eC9jN2puY3VDeTdqY21zdHhkQWh2d20zRGdHYVg1TnN1TW1L?=
 =?utf-8?B?MjdvNXplL0JHL3ZhcWgzRTFRNWpMdHRwaXZZV0NsdnpLS0xRS2FWUE1KMDF5?=
 =?utf-8?B?M0k1MEszUHI0MXZkbXdIWU54c2dFbWFjaEJwMU8rYy94T2xHMytKYkRsRExY?=
 =?utf-8?B?V2NmTDVLY2Q3NitEaUk2Tk1ML1I5MGFGOHZ4anl5VVpTQkdJOXRNQkVzMk8w?=
 =?utf-8?B?aW85NUtZZGQvZm4wNGJwM0pUL2VCa2FITXlyNUtBNHFvbkYxYTZ1VlF1NStP?=
 =?utf-8?B?YmRacG1xeEtxS253K0pwVm51eG9neXBpWmxIVjFEMEZ6bHZJd3VlWW8xODVj?=
 =?utf-8?B?SlUvL3gzcXo0MWsxamNtRVZDNklJTzJWSUVRQW41dDl2VjhVMXlidUV0c2xk?=
 =?utf-8?B?UytydUVrclhqazJWNTJyK04yQXZyTGJYbWhFTUhlYWxmaFlFTlJNZU1EOXZN?=
 =?utf-8?B?UENpajJ1bWhyTlQvWVozMUJyNFZzbEs5SnIvQ2ltRHVyVU5ZNnYyTENjdGFC?=
 =?utf-8?B?dWE1ZEkzeHdPNUk3YmtpQUZGNjVCY1oxbFdJZmNjZEN4K0RxWGJ1dVI5ODFB?=
 =?utf-8?B?RHovYnY0K1IyNUVsS0tDTVRkZDNtREVMWXFUU0NNRFl1QnYxOHRha1BsaG96?=
 =?utf-8?B?c1RoMCs2OG9GZmpZcllXWWxyOEtiTGF2MDdnb004aFBmeUJmbTQxanV1T1Iz?=
 =?utf-8?B?MnlCVUg1ckFUSHpQdGVRNi85R2UyMXNoMnVvejU2YW51SHUyN0gzNzY3cmdM?=
 =?utf-8?B?TzNHRXF1Mko5T2l2VFRGWnA4Ykg5SFd3T3JBcWhPbFFITGYvVlc3bVE5MHdt?=
 =?utf-8?B?akhOT0k3QXo5VFZXQWQ4ay9pTDBWeFRTbFVmakVob3dpNjhuWC9EWDd6MDRo?=
 =?utf-8?B?UVFYTFhFVXoyTG9SSzcyNTBoTkY4VmxHaG5UeHkxZzJpUitnOEVvekJ3R0tl?=
 =?utf-8?B?TDJHcWhLV3Mwb1pPMllDN0FtQlB5ZVFkNTJRTFpvU0x6Mm9pTTZkZng0TUZ0?=
 =?utf-8?B?WE8vT1R0dFo0UkJJeU9wZG5EWUcxN2JTN3dtbm9vWHFIM1N0T0ZjYVQ0TnRL?=
 =?utf-8?B?ajc1dCticTVHd1didDhtd0hjNkNjUkJKenVuUmNCcEh6R2hQTy9DWUxjMlZH?=
 =?utf-8?B?MTNxbkU3YzR6N2Q3YkkwcDhhWFM3cjdYNzZtWHNQS2VmRnNwSXgrQVRWYlAz?=
 =?utf-8?B?K252Q0hTYUxLVlZqcGN2a0NnTXdld1FDS2Mwb3VMdERtMEUwK3VCNElWWDhU?=
 =?utf-8?B?aitWTklMVHZTOGY3eEdKL0o5aE56eHVTU05wQURJTDhKcFpqM1h5SC9XbU9z?=
 =?utf-8?B?YVl5UGNyVXZtanV0NTRsa3Z3NmxXZXhncVdmanp0cEpYellRUHNCUT09?=
X-Exchange-RoutingPolicyChecked: Er44FBRzv0xNfLVFjwIK6dkqeWiIi8GqqgNJ85lHV4s7qkYLhH6ZLUn6H2BZ0+BHO6Q/B3Q4ljgYn++e9UdMLCUGy9fQmm/lc725twER4P+KwllISldQ+D+7lOgXiadRCUudMLnHvLZVag62a+ftQUwHZRJk0L/tx58vO/TXx1O4xgmY2k1v2o9gsBccyk5qjUlKQiVh7rPUiyVkQ12RYYqJKICvLNlHTtkYMFhHAasqNj/wIbv/1Cw7G+qNIsSkZEHm8e/zzJETnFMUWyjM6irVEo+Gyi8xgXYH4mKsWIyI97+TCi5KDexTowAcaS0Rvt8MdupJ2Bg9xzdZZi8xIg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a259689e-e291-4ee4-ce6d-08df519386c3
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:16:57.4346
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZkOARTWd6QXbbpCrHR4EdWoKYti8pP2aNnQYWPs0Wo2iieHw7pQOYow9cNP/5pPj78lYMQ8VgEeXtZr5lck5PA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6842
X-OriginatorOrg: intel.com

Hi Sean,

On 12/2/2026 10:51 PM, Sohil Mehta wrote:
> Some of these patches started out as part of the FRED KVM series [1]. I am
> working towards getting the core infrastructure pieces ready first then the
> FRED guest support followed by the nested FRED support.
> 
> This series focusses on getting the secondary VM-exit controls support in
> place independent of FRED. Preferably, it can be merged into the KVM tree
> separately. Otherwise, I'll place the patches at the beginning of the FRED
> series for a combined merge.
> 

Are you considering this series for the upcoming merge cycle? It seems
ready for your review.

There are a couple of changelog nits and a minor update to patch 1. But
all the patches have review tags from Chao and Binbin. I am thinking of
sending out an updated version later today/tomorrow.

No KVM behavior changes with the series, so the risk is limited, but
there are no gains either. Mainly this would help reduce the load on the
FRED KVM series.

Thanks!
