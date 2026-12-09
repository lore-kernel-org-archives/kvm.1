Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807723;
	b=TLp1SF5JfRIhlbCPGQzRpCTq1gbEbcI5ygBNPdhtQr7owK6176pffq7424samODK1CFE
	 Fg2UZgHwCY+tRulyEdxfJ1ipQ137sKf98UKHF0PVt3vc6q1hFyPnWwke866dHSYBLl0cq
	 D7DjGdyl6Mq6XM1QtgLV+a4lAPils3uEVhWxxkMxfca0B1MU9cuVBluXpVvY00h3/CRQH
	 a9sJZJC5afRu4ewiszWGtDQmib8WgISk1XJUxB6D6DyXJKDVn1j5AJj6nbRIF6eiG0/0A
	 CuHV6uMIWzI+Qi2kBeq+LsDgcAZlBJzvp5jIq8S6Yt+ahZciiBr3BrEkHv9ILN9/bMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807723;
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
	bh=z2lZ5qgpvaE76Wx3FJQJ1yZgrup/Q0ZDjtxgBd5E1gw=;
	b=rlOo2ED4oeYu+KGh6bJm0LQCc74zDffS0P4zGae85vp6+TJ8djGEs+36WKI6c6iAPNe5
	 sDOrO9JCq/xSh7Xq+Isq528H1DXPV0HoGaDhROWoVzAp12p+v+Qbj4bVY/NKRtNeUdCfv
	 TYmG7DVvQkntPvoNtahGqY1J1b/o38Y6bqXUCe+j6cDWgyvvphalACLpJhGDenpHMByyc
	 8SuRtq7WdRx561yRZ+Dn9/m8AL0HZbxdZ1RVuBox92VcpXMokdbi67xK00gN0irnfIGzu
	 n4Cd4+swGVeN1AAYtaHsevV16jSSMgXrO/Tjlcu2B5TBxGYuuAtmqgO0XaHdwL3wrwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvedTzcf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BAB606A32D;
	Wed,  9 Dec 2026 09:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bvedTzcf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796807724; x=1828343724;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=z2lZ5qgpvaE76Wx3FJQJ1yZgrup/Q0ZDjtxgBd5E1gw=;
  b=bvedTzcfdLHZxsI/41QD6t9cusr4LpoJlbyJhSzIcZEyK5MgdI4OP5Rn
   8KuT4VfM+g8YOcj88OoWQGxTJ2EIIIKAwYJpQkH+RgMkmDAru5Zlei4pD
   IzAj8PWxWbpHiFGwibV1XT22Hb5vPUZ+XqtM6I15Nzs9OgAXd05iuHYdE
   gUAXy5/P0gAaN2bUXsYiWuqUD57k9h9Bpg88x42r1q3nO+HPZaAXaiYVh
   1lcz3loO0Qj8AT0AEBeGVmcCS0SpkzPDWNqw+TOvnpxN0iLZfcgyWK4dy
   vpqXgK+db9DgXH3/g3xIMbuUCP8eDM1aTMQf9SAmKd2HOvLbeGyz6xbGO
   w==;
X-CSE-ConnectionGUID: RsD8QV2CT8OjcVopbM7diw==
X-CSE-MsgGUID: aMIi0UvRQmW3sx+tqzaWxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5659357"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5659357"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:15:23 -0800
X-CSE-ConnectionGUID: W0qP/uVXT2WymQ8cjapixw==
X-CSE-MsgGUID: KMxtQOMYQC+u97PyD3kPfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15339513"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:15:16 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:15:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 01:15:14 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.27) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:15:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YTEhYIeVu10exNnsSq8l5/3YrhS0/2Z62LsdZsoDGk+40Ky0+ML8ldq9moCAtAXS5Yuk84UCtqZ87Hz2s682ao+GU/DW6zuTZcrkrWloojgEjdH1JiAyiWzYUEKubEFoRVpd6oufNvAz+/eY+LSFKVVYgSMeQ1t5fGN9pNGC/OSBk6Tl8bmdLhdgwNcAHQKfHerUFQ3v2hCIdQZK55N5KsAS2z/Dl1QTCPeNemp9TL00NQhA42XSk2hbG8knLOypQKuT8+fci94QbJ5F3GoUBolmox8RKqtuR/ZgLCNlTD/mietIXn/3lp2hccoxCKeyaG+8+vVBW9NLgM+dFSgVpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z2lZ5qgpvaE76Wx3FJQJ1yZgrup/Q0ZDjtxgBd5E1gw=;
 b=uDJAfgVnUMGvnnE/aLm90KbCwHikhpm9yVpXD3Rg0PjlwECZOERQHBfPeo4tWrGtQxJHsJFlpHJpfOwcTQnJNsC+ae0nEFW2l4iFIew9rVQEtetWdq5l381gxwn4vCIr3a0YRLmAdLqeVpr3FuoLVbq0/fQKICytor+s5T672DIkdHZxY2uK6HIbLJFHrCm+snwj5sjsWYRUYnlsvsemUiVLbc2BF3ugUKht6qxuApTT+hMnJfL7p9hdBc4FR+5nDd3z4JNbkXEvz8zXFTkWqW8P1e+bGCkyV1Aw98wiT44CJ3iIg2z21E0NiIha3ld3g0CME0wUOKvfc/isHCkClQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH0PR11MB5877.namprd11.prod.outlook.com
 (2603:10b6:510:141::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:15:11 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 09:15:11 +0000
Date: Wed, 9 Dec 2026 01:15:07 -0800
From: Peter Fang <peter.fang@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau
	<kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-kernel@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<kvm@vger.kernel.org>, Jason Gunthorpe <jgg@nvidia.com>, Tony Lindgren
	<tony.lindgren@linux.intel.com>, Chao Gao <chao.gao@intel.com>, Xiaoyao Li
	<xiaoyao.li@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta
	<sohil.mehta@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, "Kishen
 Maloor" <kishen.maloor@intel.com>, Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 2/8] x86/virt/tdx: Add interface to check quoting
 capabilities
Message-ID: <axkcG4ofKFnixvC5@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-3-peter.fang@intel.com>
 <axe0r5ICpmAG9ILA@yilunxu-OptiPlex-7050>
 <axg9wNKRALLGTS9J@intel.com>
 <axjyUydxAk+mGLli@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axjyUydxAk+mGLli@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: BYAPR21CA0018.namprd21.prod.outlook.com
 (2603:10b6:a03:114::28) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH0PR11MB5877:EE_
X-MS-Office365-Filtering-Correlation-Id: a2c44250-6441-4919-3c0e-08df55d4ed7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261102130727099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261009223027099003|261021121427099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: fX8WOuhoM7YEXGXiwTU6FcCvVbvnzi2JcEk57kVcry60+4AD0/aiCUyclSSbydCe8FFi18PHWrc1Rp1cIWrUWuvBb4utj4iS0iKPvmsXFQlJ1MoHHk9KgevDAndvqyUmL6132+8c0Njqjb9IM93Da4iPW/ZId0fvxWrziflQCPCmtjd9FTtfFmfI63Aue27cMINiWDD0vxb1j7LGDQeU7LjDX9QYsPWxa4fO8/rJuO9fP4tJs+wsnd5ri4dRTIJgWgPINvchO0KdaEHJfCuGhFukHiJ11HIxZZKTGriwy5qM20x6tgNMvgOEkbe56pse1wml2rv+U0dk3MmAfyLfHGS0CJNI+vNuYuKSnMdIBgkNJZQqZj8/2yQDqC060hhGyId6mAQgAMLlRGKBDRpqlp3e7r7D7y+TyuYeKLlbFh5/zTDOiYojzL6k3spA3L3FDyIXH1ewau+LQGyG8SOQFkemYp4Jqrxbb16bkHUaYgZ4ixjtWO+6c+jF/e83fA+4fqujLYsTK1JqrYz6x2p7qzDCA/XWV7Bv3d1gE3RB+vjU6Z6CHIMSJ4kAdNjlf/NUjC3zHoq2HF7r81WNtGrQ1CQlpuWcaywcUatlNGfu7DN4+6YIroztG52lPoht5imPbio4TkMGMZ9viUjL+uGmOIOGw4beX8TdP0z1ffwg8jE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261102130727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?65Q6NFk+YSnAik0dxFzybT2Rn+06rywaY/LAdTU7+Es9cWXeMPh6Vfi/xlVz?=
 =?us-ascii?Q?MuGZRNFygiX7cEszJ8YSXNk2ddnk00D9I3eQQo27leAjR9bLGQWYVK8eZVes?=
 =?us-ascii?Q?N+2WNEpTo1YCs1cBvtEPDK4+PL8MFGATAjVtofhvMcnbr/6NBQh8p/va77o1?=
 =?us-ascii?Q?avWQPy9qxEHuxRbGtEW5B7jEyuOr/td/npm4y6xfytPqzrna4yE5jAzLxWLG?=
 =?us-ascii?Q?mxV2GEf8GaviZY7bViZSBE8v7lX5eKGfACLAhLd4i9PEu1IEvBYp5zWsHHHH?=
 =?us-ascii?Q?5iue5NcpEeSkmxaNbYL2BwBUnNWtVGjuOyxV7az/dwnd0tmMpO6s6lcpK8XQ?=
 =?us-ascii?Q?pNn/h7iPtrZxU2O35O4rzKg6L1qnZz9FkCG1hJXGpGwvV8Nx1Tnng2UD9uqM?=
 =?us-ascii?Q?xNDduTePN9OWUGNxAkqqmgd6/lUHceC+4hTH8KGkDMvEFHyPEY5enElYYMNV?=
 =?us-ascii?Q?zEv+czhBwVx6KFui0zO831dg+KN4YQrA++8pypBDs5uTpLetYJ7ce9b4Ahms?=
 =?us-ascii?Q?Zwbz+lLfqujkn2Nj2kEowx8WfO0XjJT2NjsLzHLTJlN4RW9TTq9mqGikwS2j?=
 =?us-ascii?Q?j7b4c5msYDnq/OF5oWq0k4GvxD5r+OEvWb7SsVR3NHrOJYoooKwQG83uEKAO?=
 =?us-ascii?Q?RdSfZ8nS1n4AgIrqJg/HLx4TgnPwC3Kz8D2PfSZW60KATrdhywCCt0VDfieA?=
 =?us-ascii?Q?Vx4in3a5MRtlUQU2CJqlCTQesCkz6Jowhc9sW80YcSg7VcjQSNc5yGQeeT9Z?=
 =?us-ascii?Q?1vV4LiDRRhFasct08MPBriiNsmPe0BktoFAb1/7AB247d72gylMPZXPaBX3P?=
 =?us-ascii?Q?aVLgnnqn6EBDnnmaVTXf1YaH8FSp69KLlDoktQZ4oPDFnpCRtYgTKChj5EsX?=
 =?us-ascii?Q?DbFcdjX1rw5MSwOJsMevmDg7D1ir/1AqGJ+pgVK3gikecRFmkSRu7xRrDHk2?=
 =?us-ascii?Q?tdKe49eKzjJq6g/8pKlKOgw6tyFPvg9tiIjEYth/lqn4drG2vrwTUpcUWqRl?=
 =?us-ascii?Q?Gcqv5VgVPrd5wc+pwDxOBBMN7+MVwuxSC1/EF90qV6Y8ha9Nklo2xhPYe/mN?=
 =?us-ascii?Q?vgCpC0AQd31u9g5ouwzFUJzhR9bFrCZrI8M3ZUH+Jf5ZkpkuoHFmzIFPm67O?=
 =?us-ascii?Q?88uUp+xDtGdCFniZtZjtzi3UxXxYMbmQknY0sH6OHj2WZT4QDe0g46yWwnb1?=
 =?us-ascii?Q?nTcheCYW3xQXx8T2VEA3wAMoXRjldMhFNe4+9vlpK958J5FAcbeuQAngjpnG?=
 =?us-ascii?Q?M7E4N3IK6EOQOj93ZBHQYfgXoEVRYX32yCjcmlz3HKxemhkAaQInLqaOLUji?=
 =?us-ascii?Q?sZPAOJDaA7XHo1P8gTMk37sdRnvTKj5E2WvN+G2dvG4NfBuoyZs35NK5dzbs?=
 =?us-ascii?Q?Ym39zDLV/zxqtKLp026tNvs7eqgtnXFWeQUt8A49imJErGnrpk7zrfRrqtGm?=
 =?us-ascii?Q?H1UxIeP3lonb8cXFu7uiwKjVyLcZLZNNmqnDWTdp76jJG/IxmirBmhfZ3Zzu?=
 =?us-ascii?Q?lXkzpHkC5USsKSW276RvihDP/oVrb6twE/csd3pR3FBCrAHIZBRzK5fyW3I7?=
 =?us-ascii?Q?ShcxBwIUCdpgoNdRzQAzFZGf/6syxku6GodoCIiIVihmhnpleGa0/myvuLsK?=
 =?us-ascii?Q?2gAuI3gZgLNy2nCzRPz84Zu1p8gxdS4L4814yW0B/gYH8fxE9NqmBjIOxoos?=
 =?us-ascii?Q?WyoxX0AFV8aDDHbB5HUzdPATMjD0Ah2d9UT6ZR6dJxekyPLhbbS4/YXSrUZB?=
 =?us-ascii?Q?IsJ86EPzew=3D=3D?=
X-Exchange-RoutingPolicyChecked: fXHewpKJ3PV5EMmnw+WncBxrZqd7yd6Xa9hA1BC7cleHXBYOQMbeWUIQHAIrQYsswByUCd5xP1YRpSqcaXMhjoj3aFcieZ3HLX7gKkot3BySN47SFfRhE9QVR1kubrDcUyxu2iRhlSc99mKZmav7mFow/gEWZERN4a45Y/xqn2PH0Z87mb3PiAs7WiAomfWrSqOlpX5iL1MDxm0hoMl446sVZKHDqSKjLqPlRCrkEBaX5Kz1l1wzN/7ClrXu+kKBFh2yhR+01lEEL1p/v/DJFniJDt31Uha2jT6v1vG53pnkC1jJCNV6wtcYyYZP2dmvQnY+xQS/n8K+ud5s3cjXpA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a2c44250-6441-4919-3c0e-08df55d4ed7c
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:15:11.6772
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hJ4jLXRN+d/kc3LINM6dj+2+nFq4NLBAue0ze48GV4Jv73x6q9rXWF4SnGjer1vZnmIsYUYIQofjH0+xUljfeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5877
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 02:16:51PM +0800, Xu Yilun wrote:
> > > 
> > > My preference is, we don't introduce more concepts to TDX feature
> > > drivers, e.g. supported and enabled, supported but disabled, ...
> > > 
> > > And if you want to mutual exclusion with DPAMT:
> > > 
> > >   static inline bool tdx_supports_quote(const struct tdx_sys_info *sysinfo)
> > >   {
> > > 	if (tdx_supports_dynamic_pamt())
> > > 		return false;
> > > 
> > >         return sysinfo->features.tdx_features0 & TDX_FEATURES0_QUOTE;
> > >   }
> > 
> > I see. So if I use tdx_get_quoting_capabilities() as the exported
> > function, would you still prefer that I add tdx_supports_quoting() with
> > the DPAMT check inside? So something like:
> 
> I think the tdx_supports_xxx() always helps us prevent the ongoing code
> being touchable until full supports done. So I prefer we have it.

OK I can do that. Then it kind of decouples with
get_tdx_usable_addon_features0() which is the very reason why quoting
may not be enabled. So there's some tradeoff here but I see your point.

> 
> > 
> > int tdx_get_quoting_capabilities()
> > {
> >         if (!tdx_supports_quoting())
> >                 return -ENODEV;
> >         ...
> > 
> >         return 0;
> > }
> 
> How about:
> 
>  int tdx_get_sysinfo_quote(struct tdx_sys_info_quote *sysinfo_quote)
>  {
> 	if (!tdx_supports_quoting(&tdx_sysinfo))
> 		return -ENODEV;
> 
> 	return get_tdx_sys_info_quote(sysinfo_quote);
>  }
>  EXPORT_SYMBOL_FOR_KVM(tdx_get_sysinfo_quote);
> 
> I feel bad that the following patches enforce the callers to prepare &
> input 3 variables but they only use 1 or 2.

Yeah... I wanted to use plain args and not just a struct which is
another level of indirection. But this probably will make KVM cleaner.
Thanks for the suggestion.
