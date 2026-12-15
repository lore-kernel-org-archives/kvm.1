Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302748;
	b=sIFhLy3BOdSCJm4f6JiRO7OVGGSOoD8/TleXSLzMAuzvkn2/G84G42nHK3nsk+OMCByy
	 3wfBHNxYu8Kd43FIhJS+vdWR5KjLP2sHdD1u6ufU9Kz2q/5e4h1QwWUMvB09mNfjTGPd3
	 IobaM5sN2l3MyjskfNhp+KOGKevmOchYzfCPACMOF9oWwa/VONbEetUGoaFNRt+5JzQP/
	 UGOEj9ssVwPTvgjd+pWk/h7oFd3ZFPlV0I9DdZw9I1RFZkqilMBdJp9cEs+w35/TF31tV
	 +NqiL19f1zjAtK6g4EG7Mek0aNO4//C5dRTOh7NobbYA9k0mQecq0Eg7v8Dqshsuisg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302748;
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
	bh=7/yW6VWfyNgslxgig2nMpp38IvMMhYg1mGQNSonJkSM=;
	b=Qpu3Ss5ZFm3pxA0PSAM24vqnpgU1l2gl7Eb93364uCMMr8d1fYOcsqyszpoBYSposZyZ
	 Pfzp6PuLyZ+lyGDYm2DiktRPYjwZdmoGu6vZxU4pzvXJjx5CnDfZtfyl8nf3ZLvKZYxHw
	 A23gDYsRa+qQKiKRzfx1IKJiV3lxdF1nWUuoB44Ou+2gNjsurRsbdFVk6RWecXen4xAwl
	 CaK08kxGb37EQ44AnapFPwy9L/fxuuHnyLnKnKOZP6Z2HyTTLWX42NW4hHbGWKQwLN9VV
	 J6UM64e2GeUmg6NbwIC/2paiAwk8+v5VGH9J2VlcsoXpOSV0aGP69EYTDS7/SJ+yy+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fDlLmWW1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD9D606A31D;
	Tue, 15 Dec 2026 02:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fDlLmWW1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797302747; x=1828838747;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=7/yW6VWfyNgslxgig2nMpp38IvMMhYg1mGQNSonJkSM=;
  b=fDlLmWW1a+H4ku0CiCZPnWuNNL+JM2LBnjKCcEvtqIRWWedKbOVt18/X
   Viy2yn5AIqqgoKZZhtMqTkruOeJxt8+J2pyKEjZ09S4Fpt0ZTUflZVCWJ
   VwItLTQWAMvplr3SdHR2RiRfETl3XshO6Fx30+NxUTJKKv8vGwTQxXRJZ
   HdbOa2Hm0Yc0GGHzHVQXWZV2nDLbU4AYVI93RgafR8HO7nCWTq68bi+G8
   9u+nkkRgJg5AovIOfryadYSxMoe+Ze8zYsY9qO0ruquZLvXFYOo8AYgQh
   MXQwDB5x2tpxC8p8wAjfa6omvhXuz4jUkwfIIO+vCalaYDGAIyBOq7LYt
   w==;
X-CSE-ConnectionGUID: BvP8orp3RBCO9v2CUNo1sQ==
X-CSE-MsgGUID: 5oj3XcUETOuwPqFRMVytgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6219455"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6219455"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:45:46 -0800
X-CSE-ConnectionGUID: HvDkyOo7RyWzcD2GGo7XBg==
X-CSE-MsgGUID: FVBel3NLQZSO4bUbdmG0VQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16628540"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:45:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 18:45:46 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 18:45:46 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.35) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 18:45:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPXZ1eWa8Ufbbm+UFBP0eUQsbGZd66QZEYtYo64hbZCa6LFek6DOqYCFa4V3iSY02yv6RmQnYLpV4Xp3SGf5rQ/ZWs7W6VrRSa6R48EJeurFd+borpuQg97eDusUtNuxc0DeQlY7Q2R33g+ig24oOt9Die3l5kspHuQintug8OJl+TACgeABcNYyew+mADYYUCv7Fw9jx6dBkCWxg8U9LE5awE97cTEAHkcueL2RoWtMZU4puZ9rEfHR9VD5vpnYLVpxqMeosMDqupbSoqOx9sOljfQQBVv74+N6z1/ctn6ZogaT3CjVtXH8+qFnCBbird59atvhl3Ezcs2CVd16gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7/yW6VWfyNgslxgig2nMpp38IvMMhYg1mGQNSonJkSM=;
 b=VG2kE1BkWwEAJ+A2uk2xfJds+dHfiSx5Na6uaZo9981Z249OekOGrSzWc/ADO4JZYpiszjoQSfKPqfN7+ITdh4jk8KvhLnIVLaUB3yD8vKLMR3exAzD3CK1Y8rzmiGNpB9St3ZNhQtIUmm4LOG0I5cPhKMcQdsssv9br8mvoZYE2gmNpWYbBD4FmEGbOgWgtPtXM/uZgZ7SOWv2CStK58n07KlGkC/Z0XVNS3mVcTpaOIejvYZXNRpEI/l/i7Ld1pu8C0nR4u0sBUPH87fvA8VmFyQX8ACdCPDlgZ2Wc75INdbvRzNj7MbyL/QIMFWvUT9V9vzgnsA6UA0D1nVP+xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by CO1PR11MB5124.namprd11.prod.outlook.com (2603:10b6:303:92::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 02:45:42 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 02:45:42 +0000
Date: Tue, 15 Dec 2026 10:45:28 +0800
From: Chao Gao <chao.gao@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>
CC: <x86@kernel.org>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Kiryl Shutsemau <kas@kernel.org>, "Rick
 Edgecombe" <rick.p.edgecombe@intel.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, <dave.hansen@intel.com>,
	<kvm@vger.kernel.org>, <yilun.xu@intel.com>, <xiaoyao.li@intel.com>,
	<sohil.mehta@intel.com>, <adrian.hunter@intel.com>,
	<kishen.maloor@intel.com>, <tony.lindgren@linux.intel.com>,
	<peter.fang@intel.com>, <baolu.lu@linux.intel.com>,
	<zhenzhong.duan@intel.com>, <artem.bityutskiy@linux.intel.com>,
	<nik.borisov@suse.com>
Subject: Re: [PATCH v6 1/6] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Message-ID: <ayCpyA8KQBuNROU4@intel.com>
References: <20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com>
 <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-tdx-module-ext-v6-1-f6d8510fe498@linux.intel.com>
X-ClientProxiedBy: SI2PR02CA0005.apcprd02.prod.outlook.com
 (2603:1096:4:194::6) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|CO1PR11MB5124:EE_
X-MS-Office365-Filtering-Correlation-Id: ce37505c-e5c0-4e00-21fa-08df5a5582a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|4143699003|6133799003|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: I5f59RLrOWywTgWncoM+Or3tYPVdINeQ5UFpe1mlkP7R7nRd5L7OgDU4jyRSrUpWcfYDl4VhOXU6HO2TQZaDc7a/292EPCPhJ8ZZsVW231iIrxUXWrGTjVLDI/p83P6UDzxYMjeQR/VZ/eUbY8QRrfwGBNQEpzOS6+nz9nr5wgaqg49zB2O54KhdHB0K4THRoEnIMc3ZalWTqxAIl/pwbStJDvA7p/fXQ3Y10JXp59eo+8LUbRTb3PtlzKTQEpNZOG7usJ+LBRD9gN1uouwHQVG31tgDTQ/miYGMjE4IeV26f7DehprvJe04mNQA6/L0tIu0eJS8tX0gQbRx64X76FRWppDJrWx3jTV4tPoyO6Pp/QaN0UmCNO/hD0gK+oiQkKwgbbSflM27hofg7NsozOFOo2BHJJJC3Q6mMrBMbuTan1yX33uGmu5TXrK3O/VONyWIxnK0MWuQ1sJOMLfDD92JPtdRS1wTlmrWJ8pMkuXbz4zngb0/2HnwQGe1wywjpmw89k9RckJJv5YJO37YfE1eV+r/1/wzwkxYiKNCSoyaeVFxzfyj6ytFYmgHoo6a4ny0A0h9Wxj8dSwqiZEG8YAwv6nsCFoPsc+Y42RWq19M1B+kS0rWFM+mOJBmbnjP
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DZXnivN7gskbZ3lL5j9aLwwOHIk5DfqnI1ADfIAfLAnw0s9xU9c0ojbHV1Gh?=
 =?us-ascii?Q?akpaTW/gwluFQJwQAIzVi8E1CurjW+KuW36nioCrsxLZpIQjjTRO6cVpLvQu?=
 =?us-ascii?Q?ccPzYqDMQLKte6wQkL38hv9Ccq8DSElg7hjUmJJALuxFevqDjmUzrY8jL2uo?=
 =?us-ascii?Q?GW+WLEo2PhsYwiGDKk9fYEKFFVCc5Jcb9q3togT1+Nyiq+3Yb8k9LMxpQq0i?=
 =?us-ascii?Q?4gGx/soxTjbvAxW8sEUrLGP6yHAmpBA7HbGFkzJnrZDjMYEhjK4KuZfQ2R/Y?=
 =?us-ascii?Q?Q5pT8kalTpGKCt+GwudK3en+LMzEzBO8pCIXGunpcfUF+Blf5MFLPBFJI+Ao?=
 =?us-ascii?Q?YhCaAAB35gRzv8+ah9NOJeBiCRZE2kf4q5PsCEMJzWkl6PaVIuJfY+rtRe+X?=
 =?us-ascii?Q?49Tr9jDHskbhfRJR/wA8fgV41TDdul4e3WY3C4BmwAgGuj5xSDCeBqeNCSx3?=
 =?us-ascii?Q?JNqLga+Wa8ZIDJVcxV3QkNpMcDxU1irQzK6uThLDD/lDFuvYQ4+iJAqybRdD?=
 =?us-ascii?Q?sfqYwQoRv3X2+XKTKEyLNILD0ZMzzK2TWGqQ0kBgcV2FCXVNk08TLFu4IEFO?=
 =?us-ascii?Q?IbBC+t6/zQqkfyxd4BqtuMCEEFTkSwzz7JPqfPGw3nGHyEdGDgVORhq3LBt6?=
 =?us-ascii?Q?nqaOUwyZl7k5HWLG8waQgo2UWRm6X7TBR0MwIrZUO3fSXfWXYtXRQFFqTJlo?=
 =?us-ascii?Q?l+bJ3p5BXLBhV2j3MliTwI/LRIoPme8EGTpQLtbT68SCHsI5lnTf+RrpvPhk?=
 =?us-ascii?Q?DYpQZZ/BaSnWH4+oM9NJ6McBJLA/HV9RslMQ7I18WvK/95HhGpTd+9gC47SK?=
 =?us-ascii?Q?ZPb7kpPL5XKspgzorvZ8ZS4WmKVZjBW41n/td8h7iBGrhq2cXkXrp3unblag?=
 =?us-ascii?Q?FCrQ4GWamE6Ul4ovpflQKUkOzMyiFxYuXQZyiJckgQs0DuPTxHdGd36hSKNG?=
 =?us-ascii?Q?Zf8IonPHySSAyVJZXpSUqs8Qq9R5dbAn+SRpRakK5GVHcd9uDOE1Lp4Ni19c?=
 =?us-ascii?Q?ak13m5jao7YdIbuVRPIehZx7FsT3+8eUVUQHcVsa3noLA1bKciE0hwtKrlwq?=
 =?us-ascii?Q?IkLmG25xsUImcieVl9SfM3FCT8aR/r0639OFOHugN6qtCvbtgc4CnFPTHnEE?=
 =?us-ascii?Q?xCsvKd7PP/X09wc9QX50Y9d3FXp1Qldkl5TtGW5CLPNVwJXsoNiI8S2wpbCc?=
 =?us-ascii?Q?x/l+PjyF3vfGXwkAiLzl/KFlLdqWTFbLm5gOiNNRDFvpan1KEU5HMo1UuMng?=
 =?us-ascii?Q?/KnfXKIdDW/5NBjymRhbhOmxNNHYy0o4D64TPPw17IdSPgNUrIWbfQjy0eof?=
 =?us-ascii?Q?A93L7277Ha8cnORSjTtpAPGD1KcJOxdj6MdPC8HmkuM91nP5SF9ootwbQqBX?=
 =?us-ascii?Q?QC1cbIeE8P44AO2MbRWjDLzdbI3ntugXr1oyE4pN+1tFN0ggHoM0PPMnCpfN?=
 =?us-ascii?Q?+cDfiuM9q4F+fbLXT9y9vjvLyhoD6auKG6hhFeFUkcgg130hOfG492o1adzt?=
 =?us-ascii?Q?IbQ5XUhS0CSal5F702U/P6Hp8H7J24Z1OK41lIVRQ9x1fBaYSp8sAFr9OLDa?=
 =?us-ascii?Q?O9J5F3cMVq8H4PxOFBojxHKEMZbYoYotwEYucUx2z7CzOhR4k5/+7XxoiV6z?=
 =?us-ascii?Q?wQC4vp0rIvBucLXcU+vq0H3PyVvm4IRPhzhLBw+ei6uFt/PtOW2Pgf4ZFtkT?=
 =?us-ascii?Q?G4HuRTdV0foX6Gn3HkbdDgFX3UC3Uv+NmXJhizS6Bz1v6OZngv4kA+zStZRC?=
 =?us-ascii?Q?pok+ViWyQw=3D=3D?=
X-Exchange-RoutingPolicyChecked: WAcrUCJ+c/wO/Io/+SuL7TYrn/UVTjUEXr4oJ0N13FVsf60NySPIUn0xuWBFqIsyJyfPr9gKkN6wCc5CdRG88LC4yLBH7p4B2hYkgi1VlnxvWThBdTE928s/ExEJR/X2/KzF6uzs4B4S+wQpZkCkRbe2+lYAl+JGb81MqF2nKCw7U8KELLwrX4b9z2/BKpVv9mnKiGKQElyabMH2rCIU42bxRIHYcLhO17uURijMlm1M4DWw7oi7d724YY0Iyw8JzwZGtM5pUniqw06FneR+idvZxMnS1215ZdSwnfy1tMB4JNrld34+T7LlGifqC/a4ZvAJwv4PacwVBIavnoFENQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ce37505c-e5c0-4e00-21fa-08df5a5582a7
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:45:42.2754
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r7Klty6GYI5ZwmaSAt9KrKp9W7raiRqLy6YNbzTk1i5RODSaXsSZCZ1YDIhCWrz+V54/fc6nfIyWCbgPhsxUhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5124
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 12:43:25PM +0800, Xu Yilun wrote:
>TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
>is not exposed to external callers (such as KVM), also because the
>level of TDX ABI details needed to perform the call is low enough to
>flow well with the calling code.
>
>But as more configurations are being added to this SEAMCALL leaf, more
>ABI details are leaked into the surrounding caller code, which decreases
>the readability of the caller logic. The first case is that the Dynamic
>PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
>supported by the loaded TDX module.
>
>A follow-up case comes as the TDX architecture has introduced a new
>variant of TDH.SYS.CONFIG by adding a new leaf version for it. The host
>must select the version to call based on what new features are supported
>by the loaded TDX module.
>
>Before the version selection makes the caller logic even messier, move
>the register ABI operations into a wrapper.
>
>Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
>Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
>Link: https://lore.kernel.org/all/20260904215841.303070-10-rick.p.edgecombe@intel.com/ # [1]

Reviewed-by: Chao Gao <chao.gao@intel.com>
