Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796766362;
	b=XFxPkQlHH50hSTumJt6sYjQ2SFalJTi6skQUI1wu/GahFqVmTRgIZocw24/OnUUvrMPX
	 XXpV8osQK8nUnZdgHNfcD3ZVayHP82shBClX2yemwMdTK16/ZGUCcUnu7RKddLfjz+Wx3
	 dWRKe37QkpibjiV0wFr1pGXejJUxRlTKibn/B2VJOFdv7y4VwlO84OmsUWnc7+dvVs5ry
	 ob+Qiyjh9bqyIzLOAzHikFtVhtnJ/rw794aWPO9mIyCB0rntDXgh7TWcPsVnOkke9lmKy
	 jv/H2aXQl+UM8nt5Pihm7x6NLcUfUSDeo/T1dx6fVqetn5XlbOiKR+am0iKArCtyiKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766362;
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
	bh=kxVatacosUAVwhddrepmFX6XF2saaK7A9XuJh6bgZOs=;
	b=Z5lmSfUXUwJf4MGCwrgQvrgooeMgapHc+Y7iLoIkMuVsBXHM974W5fi594jKqES6Zo/C
	 GudzPowjztMhghsEt8PzgHthaues0tgTO9teg4qlodXGzU8i9pnVBOSoI09DCbiIKcm+i
	 sdUv7jcw5IUlciNup843V+koNV2lCmdEWtlnCHSIFoXH8OGkm/A7byYHba2eTjIKJ4w+8
	 0z20tKaAyxK6vhI+Y/2SpHSqA3PLWm9kl4DMNhYHNPdrru/qsFfuYTtveSbnKGMlzpyam
	 6/z+vKJt/fdgstIMN3N6ppsRJ+rrdXZNY54/YeBe+qBPyYTdF/zVsUlWtzZI0RfXZog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCAQntyZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAF8606A31D;
	Tue,  8 Dec 2026 21:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BCAQntyZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796766362; x=1828302362;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=idoRGEzwqH3/jBv5i8Kt72k+jBtvl/6L9eVHORrDrPo=;
  b=BCAQntyZD0mi6tAQd7XPiFWdQqVuYUKm9dn+n1liJZe/1x1A4ixZ/kzR
   FVmdIUCwtW9VM4mT+gvJfpsUN7cp/YDWL8rKm5OQABm/O0Ht9JLPb42ja
   yMLsWkDH/jqqZUmG37z4/mPmDMA8mkEETtueLDutOaPGmLnK1ZalMjdCh
   PlDDPxwEDAd2EamEr7p2eHbdyA8aiOoon58On/taR7I03Qu7gpFjPLhkO
   3zU+udiRwTd6kpg5FyPm6R+LrN25YEk6+CgqgONbXBBT/TEibHzxK63Fr
   oI6mpkGCWc9lkHOUZrp7LEL4qFLFBVtCVPNsoITRP8ibO1edZavQ7PyaY
   w==;
X-CSE-ConnectionGUID: af2lFyJVTUCzS+zZbOcA0A==
X-CSE-MsgGUID: vRXIiiAFTlCBqKO5BHNmuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="70240"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="70240"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:46:01 -0800
X-CSE-ConnectionGUID: 0YDImu30Q2SuT0oGBLr2BA==
X-CSE-MsgGUID: xPomf3TRSxCRPGTj/Ts51g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15233109"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:46:00 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:46:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 13:46:00 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.44) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:46:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q3dVQIH65pOiuK4GdCqz1qSN19rBvDhpCe6yr4qQO5hnK59Xx9SxE0CJYliWs1yajApxNPX/YrnNrRct6VYc/uO6HAu961NRJHTgk2/SbvJMnLtwlspiRMbl52Z3iSE/GS8C81WdVdnJF6Cz6ZSMbxR5DimU+ukabVf/tCOoEy0T6F0joHWHFY2cN2z6Wp4vdr2+VAHzX5g6Q6I6tHe4BX0W6/eoZ7qk/gbKAwL2x0hZfFQgHA04RdsBvPEWCVPjzUUed1Cz8V33blZvumRc4ctdITq6lsIFZLkfU648+zD1iTRQpFxp5aqCr80vZ3oQXftVzOZ20MFCefECOcXCmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kxVatacosUAVwhddrepmFX6XF2saaK7A9XuJh6bgZOs=;
 b=rYzqQwHaINd2XvnLX13Yuind6HUPQBA7g/CV0+K7zA6rIH7dfrVJ/gp3g3UK7FW7yOrg7Xaqu0oq3AAPLIn+Rt2SMaAQxmBDeChmTPqGaRjdK80IUtcRxZyXFeIGTJfOgGr9iQorqpzzyfpjDmD6Wbkp1CT1ssWdC9ndVgSkW29yq211K0VycT+N/0AeFdp+ooCFj3tBhCb801Qk49bEWZbzq4wzm2od8d7AG3EBKsrN/JC9PlP/9A0/rek/cBRsIw6oux8ul415aHNtBipka+KFWvi2vEAIvE5Q9dlVzzb9uopfbPOHaTkqb5w5fUS4LsbnOAsVMzmD3Z9gpfvYmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH8PR11MB8286.namprd11.prod.outlook.com
 (2603:10b6:510:1c6::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 21:45:49 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 21:45:49 +0000
Date: Tue, 8 Dec 2026 13:45:46 -0800
From: Peter Fang <peter.fang@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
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
	Nikolay Borisov <nik.borisov@suse.com>, Elena Reshetova
	<elena.reshetova@intel.com>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <axh6igdgAvSGYDw9@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <59e339fc-c9b9-41a3-a03e-24e3f4a35482@intel.com>
 <axZg1Kzy4lbiryju@intel.com>
 <bb58fb0a-d6b3-4d14-9d58-4650a61f5c14@intel.com>
 <axfmfc0bYsdhLA-8@intel.com>
 <89eaee7b-fb6f-4166-b1cc-b207ccc67911@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <89eaee7b-fb6f-4166-b1cc-b207ccc67911@intel.com>
X-ClientProxiedBy: SJ2P221CA0010.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::19) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH8PR11MB8286:EE_
X-MS-Office365-Filtering-Correlation-Id: a72a4798-c864-43dc-3507-08df55749f9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|5023799004|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261028144727099003|261022115727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: gZvcyO/88DNUe24q7tQsa4V/tOxLk6eZg7mpuLDMGWRzO1KBvqmmryhhU3eQQVXtaPawSA10nC2w+N8dDY2atUebr5wNlD9Fyk1HtquzzDFo94lS1jNgtuuUViDyKD67tg8plScpOXemVpFhNaCFhvojkbYPEIiA4BH9sgMbW60DjFVQoqu1dh+sB5P+oms9Kbla+nlmNGg2EHcaunzrgAFkT0MWkdxRp1/WStIty2sIY+D5fNerjyI7H8wJlcEU3v4a3YudJabSXT98lYZLb7zvsEteg1qY+0/lTcC0Qb6E6KT4pfvR7QNQlv73a9Npp0nkruUALegdJryEyDZmPy4uKRLid+wJ2eipSCazD/oPAlsZW0y7kBwT0U2IC4u5AUst+FuWncC4+Ps8z4jhfblgeQN/9S4tk7Tdjc59uZpF4CQMk0fyF4HT+N5zYT5KlJKoGdIe8S0qZaOhwppm7Hp8fGLu2P1E0cUHxAU91wVBzJfXm/fxWFL7PAMbCG3/cNvFUdDAR1tutUrNvBJcDe8tdr8GRHbMbHqpIcs5itpnN26Ahr7fOakNVzN6nxq1YRsaSmke+Ea0Y7sK76whuu8Oje/PagYNA+jO0OuTUEu9qJrQbXEUnGJNX/DZ7DUaXrNl6XKavtbQz2KuVicJQv1UTOlzx3rFf/CkorDo2qE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(5023799004)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2WlKJctbXXXxxmStWkhepH9PbcsiJLPZd2lipCKcmdnefvqFic1EeBCxGR+6?=
 =?us-ascii?Q?X3foXr/mgreVSxDWPy4zdTk8RF/2lY+mSGcgbd+MEar35kLRh5tuQs7O6S6U?=
 =?us-ascii?Q?o74g0C7vXLbxpKyPTzIP/sGyIiahRZQ/tp5NQmN8I4avV7sMNvWl8WL/fjBU?=
 =?us-ascii?Q?240Z2zVG1c94Jb+eHIn5hUCRlhQbQ3Xp3EzVp3aoFWIBBlgEa8mqLpQBciab?=
 =?us-ascii?Q?4QE0WaIcHIDxd6RqbUcL6vnGJz/GZIKl/f9kn+/Qy/VQfkJitndQHRqhD57B?=
 =?us-ascii?Q?kWz3ynBmf9GI3uz5H2xBW3svl7I9vfuHn0e3wFI4qAa1SxR8kyT4m1zKB5b0?=
 =?us-ascii?Q?Dauh5t7a+d99XQA8lJQaXnXbdS/plEnTK+AEj13QQvVS9i9Da10KGtMKWu61?=
 =?us-ascii?Q?S/7ofX8H3yVpkOv8iXhrYIkBuFit8csrVarj9Ru4hSHvYn1R1ABoD24S68G5?=
 =?us-ascii?Q?SftVh8QyKTjgTu75LddzHLRXSePB+SR9mzp0WhRLohpvPts9pnLBEAzIfQ/F?=
 =?us-ascii?Q?UXPadT/Q/axTTKxSDi+R1C2v9PhTb9+G5XE91iSpmhMB6LayWHqxs0QZqVuX?=
 =?us-ascii?Q?8x0qgsfsrQtUTxmp52BM3NGE6kVLaHBb/Kk6yLqdyMwub3zqCiOJAHCS3DhI?=
 =?us-ascii?Q?R8dI5P0HGin/dCAE+8azFNeI/yNBv1v8aJrP/2OXlnwYbVUD8vOmGo5hOstk?=
 =?us-ascii?Q?LQ6t6eWAqlddxLouA2H1t801QeA5RECBnUvzx/bwZf5Gy1twvbCemeON8ZaL?=
 =?us-ascii?Q?DmcnPe8XEfBan97qfllzaGMwHD5WEcWL35fPVIogrYzUBbQlPb9Gj8mCrxC+?=
 =?us-ascii?Q?DiS1BSzl9uR/9hT6a9D11iZ+PP/y0Eg8xih8/Z0WjFvWjv561jkdEZXlxHka?=
 =?us-ascii?Q?346riOcsxs6ab6QqHvOF74vZQOztI6pQ1c6OKLTVvq4ChKyuuj5fKmL2wmwM?=
 =?us-ascii?Q?YuTVUjaREjCTIokukLTZhLucvYVS6Axoi27fWkNx60/pgGcl8pN5en/N50tO?=
 =?us-ascii?Q?0hsVh/lTk7fYbdTDGCbWunPlBk2pSF1vXIzAG7AI9SKw5gh0x5WpX7KKj9iS?=
 =?us-ascii?Q?niPi0MMcGjArJdvLTn4O8VH/49o6AWOlZ1APaziDNSpzWQLo7STSueXvMMWR?=
 =?us-ascii?Q?oYWGE6cTSaQQMVM7sEcMmLO1CANNPurrI0o2HI5ZkP88BD45t0AmIoI++CVm?=
 =?us-ascii?Q?/Kd0y1gKE+cywJUv5yDAP3BdLPEcqXfw+hZSMWok4nEVH/EF7MA+oEeaNMlb?=
 =?us-ascii?Q?93Ht1XRydZl5u9A4Fc3NvKkttmunRT/k3srzEufTv9JZwtbVBFso0VLFbHpV?=
 =?us-ascii?Q?cAfxphNtj4BVBMPqup+2byYWL75j+Wk1i3KA+f70aTU6JvY0v8uU7j+q/Jnw?=
 =?us-ascii?Q?1iw7NboCEt9POI2aFMqjF/oV6yDaygF8AafvUlQMN7Jzq6qKS1AgBVeu0s+S?=
 =?us-ascii?Q?Axbq6eEKy8dX8dEqnXXxboKsEX9FoIuluAutjJb49a48r/aicb8dLt0nwvSy?=
 =?us-ascii?Q?WvBkO3SdlPKOvM/AuNV33F6wrBW0zdoWu7kZOm+p4QnxEsWahHQPSoy5UeZR?=
 =?us-ascii?Q?2q5yttTND+hA7C53HQ1wOXpGQmwE0WE4NRFR7s1ccPb1dFsoILKe3AZMadU4?=
 =?us-ascii?Q?Wyux+S3qWaLR+xGnUG9m21s4lJDUYYck3cYKBnSQ9EPw8qSdxX5YvcgozWvl?=
 =?us-ascii?Q?jB706AhHi5TOlGX0DFASMGi1h/Ve8h6UYE6c8ykXelc2XhNuq4FfSBEtAcRN?=
 =?us-ascii?Q?BJm0RPPaKQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: LzJN2Yw/EYhT86IZxI956h3jCsNnbV3zssZPk/JqE5mD5fAtqttTDo+PKLY9v5BZic1cPb5hw2Q9IDVYVS6q9ywmAAi//6qU44gi3be3WJWFUdr5mGL1L2Ae9sVTvQVu9Xc3AiplDcivlLRXsCHAvvsKCZVYNbK0vW3/CfTPk8zh7teJFWOd06M4gSLbeK7khBbfF7Gaq8UcWyIWXlPKMAQIpRry1CPTMC2Bj2UHYXzHsYnnrVtMq4awH01ogBlzceHqLzL0vY2JMueP6XguvW9PSCTnI/nS3PClnoqwzFZ3+bzHf9tLeEtI1VkyR3HlmHnLJk91kFXgzewU3qaj7Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: a72a4798-c864-43dc-3507-08df55749f9f
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:45:49.4997
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4m+BP6fDGAjDzkCT9Ya2oSSBuThGIvQcHjUoL2/P56Tp4vDgoBQeUpUxYuN6YKtOr9evaa++m2PRxtXJcmfpMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8286
X-OriginatorOrg: intel.com

On Tue, Dec 08, 2026 at 09:03:19AM -0800, Dave Hansen wrote:
> On 12/8/26 03:14, Peter Fang wrote:
> > I tried several patterns (including a while loop
> 
> This is where the LLMs can help, when your imagination fails you. Try a
> prompt like this:
> 
> 	Show me a refactoring of tdx_quote_generate() that adds helpers,
> 	reduces indentation, and makes it more readable.
> 
> Or even:
> 
> 	Will the x86 tip reviewers like this code?
> 
> 
> which results in:
> 
> 	promising design, insufficiently obvious implementation.
> 	Simplify the list construction/destruction and document the
> 	caller contract before sending another version.
> 
> 
> *PLEASE* try to use the LLMs for good and not just evil.

I'll get some help from my LLM tools and make this more reviewable.
Thanks for the suggestions.

> 
