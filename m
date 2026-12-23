Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798019532;
	b=LL5Y5SMnTlJ5WBC/U5uSHTyjSqwXs1txpJFHVoKeO2KiXuOU7NVG+MiGU1oNYplBvTSw
	 13qy3bP/xPPjrIOeZIS8Woi+Zyzk5rrDSdpyuxHhxdP1doAevXKNWBXr+qBkPb9jnDnJl
	 /qC0WiV2lQYOBI6GCABZj5sF9+PgxOHH68z8DUS1/J5N9kafqFeZc2m+XcXbVZAZL4GbN
	 D8nm5qAODiySbqI3X79j8w0v5b4EZiuWPuKFxqrWvFTzds1S9KdBZ4RkQctA5FmHm9mGa
	 juUZjuKclXikhe6s/tB4T0JF0LPIKh7Yc01QsIeTZOK11CscODdk8N5+jdgx7bdqG3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019532;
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
	bh=Tu71+fxxmiKnjvNjemIlfmryzPtZlvdUa3CSq8RPUHw=;
	b=k9oq6mGr3gOH2clsgW2LRnarwixtJS5FZrWwtTBcvQKoO1LUAYgwzQxICOL2q9FxMCQr
	 499djbkRo0HWXrng4tEEmShk6kwGxZgdLpW8AlHuIJwy/i+hb7CKs6PRvPydaHa5Q99yV
	 2dkex5mGko7EBNV7MyZp6yfFSr6D0BHlx2Z6aI2jI+vDuJyCFXQbnCpgZeoxOxXIG2FjV
	 kUWudPtnPxjgiKQiwCFLHm6xngkmW9Gqb+KSM1DI/oo3VIFge3w7qIPIomNT+aCc+1Wb6
	 Z5HesQd7y6TtwGoEHrkvVcIy985zJeTz56RZiOmp+v+/DI0GDBTa79xJzeDuf2h8zJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jZiiM1i/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98343606A31A;
	Wed, 23 Dec 2026 09:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98343606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZiiM1i/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798019532; x=1829555532;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Tu71+fxxmiKnjvNjemIlfmryzPtZlvdUa3CSq8RPUHw=;
  b=jZiiM1i/jLymPa0TPZBSqTUqKS/jKw4D0Q9V0GUV+/+QUqc02HCDoSxN
   JKMTmLn+Mt71tDVRloGh/kFsQyZf+KsyQ1xPSgcNDkR7hdv7cGgBFCCBf
   NH841ieu/aTBw5Y69z7YksPi+HLvbkL5QeuxSxiyEx7ldBRajy9Dtk4GW
   8IDbZaOpWbLFoXiyTa+UYwpVYUYrL55idfG99bZnk2q/NhpyIf2P5C3u3
   +/vV4SCCgjHaK4PqVELPuQwdHartMuGMg0onMZnep0EC7h2WCYuJ0fz7B
   OvoFpYGJbLCROjswR+aXIfkQBdWdcVQe4B5ylZTo8/bU0JDDuMOefbvGB
   A==;
X-CSE-ConnectionGUID: nm9c2W+vT+GucEcX/TQFDw==
X-CSE-MsgGUID: 6EIXiumRRzuhHnyBXMvV/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7136166"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7136166"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:50:05 -0800
X-CSE-ConnectionGUID: Eqfhi6rkSA6NncjSQzLBeA==
X-CSE-MsgGUID: NizGyX19Tx2ZsxFQETRhnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19345620"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:50:04 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:50:03 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 01:50:03 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.20) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:50:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZlL2bNMr/MUaG3+HtNL1PldA4qlXRaZFv/hVMB2ofiEfdmkPmEE2DFTzfSw0Ou12bcKCtg8dh9mb6c4EYd4EyhjanNBlv2FUnxTMX3ICJRfNF9LMYBFqhFUoIz6a4qpNQGWsTj6g3ECcAbfixyCb7HpBIv0nH4CreY8bCv8TY9w4GjhT6xahVGyvV6bSinBmvrd3VFWaQUsnm+lgWnvvaOa0DkKb0VKewxAyO2u1OP/oaozTuq6oZMYExuPMjI27syGiD0UvKVrBt5I44drq+0mp9ExCjFQQR3WDFuQxZkoyTo0E/HKFB7r4AEqtQPzVsJuAWmzNJz9iYiOKntPLjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tu71+fxxmiKnjvNjemIlfmryzPtZlvdUa3CSq8RPUHw=;
 b=r+eIP9Nysvysc87HmOnEpRigNtD+oQSHqT7ScYqm8nuRVB0SU0RSCHMLSDw1QXVbuxj0HGlpgWCPoThhky1TLYBWVhA33xDYJjQ3sAK733PHlR90as7unP8IIR8dQPPmu2MbS+azXOem3UsAgR4sLpruFxXKJxevgs24gznu4ra7hZQeaOC6Q6/fFmSHBoDTZ9O7XvsMxq/TMdu9//LZZjksZ03wg/TNWIeG3IJV67Ulc7/dSDdsLW2TVxUBR/Aw1xgOOXAgilILe+Wz48ZG47Jgvl0tsLGT6C+IRuEIdesbbMDUJIpcsBjXUrZ/fPdGrFK47k1L2umNvrSbwkAS7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by CY8PR11MB7244.namprd11.prod.outlook.com (2603:10b6:930:97::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 23 Dec
 2026 09:49:55 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 09:49:55 +0000
Date: Wed, 23 Dec 2026 17:49:46 +0800
From: Chao Gao <chao.gao@intel.com>
To: Zihui Guo <youzih27@gmail.com>
CC: Sean Christopherson <seanjc@google.com>, Paolo Bonzini
	<pbonzini@redhat.com>, Binbin Wu <binbin.wu@linux.intel.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 2/4] KVM: selftests: Test non-canonical values of
 IA32_S_CET and IA32_U_CET
Message-ID: <ayuZOp9fQuaMTl97@intel.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
 <20261212061303.3478504-3-youzih27@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212061303.3478504-3-youzih27@gmail.com>
X-ClientProxiedBy: SI3PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:295::9) To IA0PR11MB8380.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|CY8PR11MB7244:EE_
X-MS-Office365-Filtering-Correlation-Id: 404344cd-c722-4bae-62b5-08df60da196e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|11063799006|4143699003|56012099006|6133799003|261009223027099003|3023799007|18002099003|261021121427099003|22082099003|261102123227099003|261028144727099003|261021135927099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: nCmG2cqfTJTKldqVnoIqM87ZibIHq/lB5iskaqrgcATyKvwcZ6J/8rahB/qNQEgCQN711YHEos/XHjXAihEkD++S7e0QxVQfLKba/lUPr4VtKgwcjJ7TOvFB6HHKHVuGuNLnJ5yJMsxuXHUxPaUg0r7dLlex6bvOtt4ftPVE6aCkQrAu08EArXa4JkI3SK6Uov+p8IyuUTqGdmBAlIFn5BY8fsruOxmVLqx5MOgTWuo2p5QZjwQlnFqn8da6mY1p8uqrIuPFN4e7WnUBaxT4kUmBnz1oO9FDWWMsrFuZdKnJ9GODHqEpj5naOTPui3ShsqgJWbfwQSCIK3qEgIFZQX/UAqQQx2J/8B4wsPAl3x0vc0SIQkls3WNp/ialggb46IroYCQW4ACEmbL1c2iRu4D12pzcflC4Fl4XxakYKFldNekJzNnDsnoU8eEiZhTzqX1QZTfD3KcjfA2Iu/BJwmBK/2TODhJJp9OAkw/dOI6ndeqzNQsGm30RCpdGSHrVv5oWnXuCs4ciNgwNLYDQgoO3+N8WC7DPs28lkPNPOj0F/QaF08HR4z7ahzjXnxeK4diHQ/+LV2Yq0oiprtL5t7eHxJoU2+ejkt+cEpFd7AzA4XAhNXvXx0+au+j4ZAHsBGI/2v8E9gnbievToxDfXw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(261021121427099003)(22082099003)(261102123227099003)(261028144727099003)(261021135927099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V5WBPrjidmfN5i+8UWmZLNFEasZRP7aTmEbhuQiFb5MqIROgltzKfFUAbxMZ?=
 =?us-ascii?Q?LQjgetfHjys75wTDX5AhXk9Vx0cJv6UUteb7FzuF5MDyDwdwKpC65TmpjE1X?=
 =?us-ascii?Q?Ud8Tx1/s0E+a1gCoEJLmRAMKFmT9tPF7rUpeWoMvWS+lqSGYQbx+ujBOzpA/?=
 =?us-ascii?Q?OYnE4lQqR8wCOVb4sQqFDiENclNvVYUhYs86kLgPPkYTLo0LYLIoQbFsi1mX?=
 =?us-ascii?Q?BNrYq8yRzoGG9LzHS9c7vYmCTNCylOVQt2IKDskAukQKQDMNzAbifETEXnsF?=
 =?us-ascii?Q?EwyMyWtFHIAvGA8z1kqhdWpyC2Li8EJTSNtmQWZ0pyydwHZbGtoWZXwx07aB?=
 =?us-ascii?Q?ntBGDAkRGVhkaIy+Yo6HUI9GDjWi7tnwxWd1UdMc4y+UI6FDeQ/mLIW+tc4q?=
 =?us-ascii?Q?g8zdxGOCk052kPtmYTnXTxuGu5ncjFviotHpEZEzBcbn1hzOiJ0XWikgbKbg?=
 =?us-ascii?Q?ep3wMEZ4krEd7ZQPbcAM6kp/jLmEvoN2Q3FgBbbCp7PJtbKoL9Ycff/L2yOP?=
 =?us-ascii?Q?BSOr/2R3OlrXyt+fEJEbvaIx5G9BeGv/r25PLaHR6OetDc3LzlJeqIELCZPK?=
 =?us-ascii?Q?Gi79smWBuUh1CZ7J6dzEuAdjkoKbxjPb+3+hVKd+NUGmJ2+yT4IaYy/uHBR3?=
 =?us-ascii?Q?G+DiLGKLErRiJwTKUS8l30ncYdxJflpS+k9r+VB7Dh4ggKbpT6gWTwyXexOY?=
 =?us-ascii?Q?i/YMiA34LYdRGBRrJipK2a8sr/DYzRkDYtUKFvRK5D/QQqSPaAmfYwmltLxj?=
 =?us-ascii?Q?V60aX6prit2H0lc8Ejq0tAUvBSPD1TwypzYwqAfrafyNufG8nuObmB5SKQiL?=
 =?us-ascii?Q?1tQ4YROsdPOliM6GzNSHZR1TwERqpQosIoDILZg1P/pm3na0NdbsmNjcy9n0?=
 =?us-ascii?Q?D8vwtQs2LMhLYMVsJ+OMWe3N8/GM8bkjfkYq3mHXuHVnWxJuEn36/oNdbXFl?=
 =?us-ascii?Q?4Qseh8U25z5E2laR1ZAS8A8KH6XK9HHD3Z1IbGS5coY6XDShsEc1c97zPmfU?=
 =?us-ascii?Q?CD16lJWAe2xz5UmGq9gBmLXZsPKpJGjA1lkg0G0gvzErSbxjb8U1PiDi6Ylw?=
 =?us-ascii?Q?u1Bs4Q42XPAgLDccWzDdpFvfWXBj7kGKTBDrJGRkI4dhnT0kGt0GwrfB1n+6?=
 =?us-ascii?Q?4mUgmNH3ZVH30ywUBhOfLaNpNWpAYHEREAs4Gv2H5mZ+kg/qXDLf5nXYUOgS?=
 =?us-ascii?Q?yq6WwOJSSK4s8tVcBUfmcpU2YrnUgUaDhgV29zxBZL4YEUWSlVNuAeRGP5cf?=
 =?us-ascii?Q?lyyXpZ0VVTTOrKK5Wb6/KbuxMKz2Zu5CElzOel9gG+dLrrbUC5S2R0iCBqNI?=
 =?us-ascii?Q?AErvyIIn6tKyNIxKJmPYU2z77WvRSiQhkeNGVenJyDPg+anf1O837JDj/PUy?=
 =?us-ascii?Q?w9YnEeErERhUZ2R9Q1assxwyxIQR2RDVUOxOu5QmxXOto2tnuws9u6V24sqZ?=
 =?us-ascii?Q?pQLZPK/f58AEHTrVH4L8NJT8mWd8/1Q85znVTfA+/qkcixPX5Vxqtyyx/kUH?=
 =?us-ascii?Q?ll0ijXKzvDA6+oKBfOH+BkFbCamS3w+cXi00AoKRnzEdAuipDT/HEXYJprkD?=
 =?us-ascii?Q?iJ3rrsS8EV6ub+frxFJ/sEaPqfcQDvGu8nq8o/6pp4XIWlaCeqJ1ZuFpIRiH?=
 =?us-ascii?Q?+r9xFUrNF3S64Ykczt10qSFNmDBQ6na/8Wj+ubSmqjRbx5U7eIGgzKV2uGq0?=
 =?us-ascii?Q?17y6xT93l93wZFmpe3FfegBFWndeyHfbWWDYXn45aXdMw+HeqUnA8mQf6lJa?=
 =?us-ascii?Q?xXPMkBTn2Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: VH6BnrLJ2E/hZ4JZ3o7AIebp1unoD/IQMSU3L3xSMOXHqCJJELBva6yspRy3o4BrHFOpiyPro+wDRSzrvDTtPJWbiUKqHN3aawzBRJ1nD/j6ie5yBNh0IxekRLhrh9OmEn9ehxdQHEtRldVwtSGy6eO9ousyD2vxBx5P9E0HQa5D10RS0eoiYN9BFvHHN+Q/YBFSk0DjYzkM2/yNo02/OgjQ3MTacBoIqTys0CtsAU0KUeAW06H0QwWCE5L/3mYjaGzA1LhmhF+1yjakSSbGxVESEH4nWuJQvvi3l/8O/Tg8cqsbDEe8dAV8+LCb+wflFB86lwS/fvhLA7iz96mdrQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 404344cd-c722-4bae-62b5-08df60da196e
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 09:49:55.6884
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0v3Jv2eJQZ/FrRn/51GroO1nrdeK+n4hsRJ6Zasw5vgxMmJX4WqosecwAyGkTlr4+/agHXI1VgqRA+Gy6fiMkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7244
X-OriginatorOrg: intel.com

On Sat, Dec 12, 2026 at 06:13:01AM +0000, Zihui Guo wrote:
>Add msrs_test cases that write a non-canonical value, BIT_ULL(63), to
>IA32_S_CET and IA32_U_CET with IBT enumerated, and expect #GP on the
>guest's WRMSR.
>
>KVM passes both MSRs through when the guest has IBT or SHSTK, so the
>guest's write is checked by hardware. Also verify that KVM_SET_MSRS
>rejects the value, which is checked by kvm_is_valid_u_s_cet().
>
>Suggested-by: Chao Gao <chao.gao@intel.com>
>Signed-off-by: Zihui Guo <youzih27@gmail.com>
>---
> tools/testing/selftests/kvm/x86/msrs_test.c | 19 +++++++++++++++++++
> 1 file changed, 19 insertions(+)
>
>diff --git a/tools/testing/selftests/kvm/x86/msrs_test.c b/tools/testing/selftests/kvm/x86/msrs_test.c
>index f7e39bf887ad..103ec7eff703 100644
>--- a/tools/testing/selftests/kvm/x86/msrs_test.c
>+++ b/tools/testing/selftests/kvm/x86/msrs_test.c
>@@ -57,6 +57,12 @@ static const u64 canonical_val = 0x123456789000ull;
>  */
> static const u64 u64_val = 0xaaaa5555aaaa5555ull;
> 
>+/*
>+ * Non-canonical with both 4-level and 5-level paging, with bits 13:0 clear so
>+ * that only the address makes a write of {S,U}_CET invalid.
>+ */

With the alignment check dropped from kvm_is_valid_u_s_cet(), only bits 11:0
should be cleared.

And there is no need to mention 4/5-level paging. How about:

/*
 * Note, clear bits 11:0, as otherwise a write to {S,U}_CET would be rejected
 * due to reserved bits being set instead of the value being non-canonical.
 */
static const u64 cet_noncanonical_val = NONCANONICAL & GENMASK_ULL(63, 12);

>+static const u64 cet_noncanonical_val = BIT_ULL(63);
>+
> #define MSR_TEST_CANONICAL(msr, feat)					\
> 	__MSR_TEST(msr, #msr, canonical_val, NONCANONICAL, 0, feat)
> 
>@@ -307,6 +313,17 @@ static void host_test_msr(struct kvm_vcpu *vcpu, u64 guest_val)
> 	TEST_ASSERT(val == reset_val, "Wanted 0x%lx from get_msr(0x%x), got 0x%lx",
> 		    reset_val, msr, val);
> 
>+	/*
>+	 * Hardware checks the guest's writes of {S,U}_CET when the MSRs are
>+	 * passed through, so verify that KVM rejects a non-canonical value
>+	 * from userspace.
>+	 */
>+	if ((msr == MSR_IA32_S_CET || msr == MSR_IA32_U_CET) &&
>+	    vcpu_cpuid_has(vcpu, msrs[idx].feature))
>+		TEST_ASSERT(!_vcpu_set_msr(vcpu, msr, cet_noncanonical_val),
>+			    "Expected failure on set_msr(0x%x, 0x%lx)",
>+			    msr, cet_noncanonical_val);
>+

I would not special-case the CET MSRs in host_test_msr(). The __msrs[] table
already has a reserved value for most MSRs. Can the host write rsvd_val for
every MSR?

e.g., add a host_test_reserved_val() that writes an MSR's reserved value
from the host and expects failure, and call it for all MSRs.

		vcpus_run(vcpus, NR_VCPUS);
		vcpus_run(vcpus, NR_VCPUS);
+
+		for (i = 0; i < NR_VCPUS; i++)
+			host_test_reserved_val(vcpus[i]);
    

> 	if (!has_one_reg)
> 		return;
> 
>@@ -388,6 +405,8 @@ static void test_msrs(void)
> 		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
> 		MSR_TEST2(MSR_IA32_U_CET, CET_SHSTK_EN, CET_RESERVED, SHSTK, IBT),
> 		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, CET_RESERVED, IBT, SHSTK),
>+		MSR_TEST2(MSR_IA32_S_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),
>+		MSR_TEST2(MSR_IA32_U_CET, CET_ENDBR_EN, cet_noncanonical_val, IBT, SHSTK),

Looks good.

> 		MSR_TEST_CANONICAL(MSR_IA32_PL0_SSP, SHSTK),
> 		MSR_TEST(MSR_IA32_PL0_SSP, canonical_val, canonical_val | 1, SHSTK),
> 		MSR_TEST_CANONICAL(MSR_IA32_PL1_SSP, SHSTK),
>-- 
>2.43.0
>
