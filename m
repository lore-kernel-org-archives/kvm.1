Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796865014;
	b=Ckzze2+gfVmw6+/yljzSFv8EcDQ2X3wJLN3+By+hO4YTTgnPRawV8QzvX49A4fwDPDla
	 TqtMDZgLKtOxC5NTMhVN+iXIG7HWJ+IA1vixasUgvrlkBWRFzKUVH/DuXA/8YAcZ5U/c+
	 cdHhpnKI3TeFcIWW8qPG+RHXOAF2ouciWrxTVmWnnvizpesgDwXOKtxIxVr1LhBxMACWQ
	 LBwt0VbHelwhWqz3Yt2cHCMbX3TQbMCl0qvCmbR83hhTwyroYB89ZjgDkIMTtzjz+eTqH
	 sF2XZdWoDmZLxTszMqkdtCrrQMCLD0KrM1+gqnViIQ/XcKIKiWk9mUpIEc3/s0XzauQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865014;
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
	bh=FefDpM6ZJQY3x7j+KQfrTKcqh0Hdu7UJ1WZj92MJXsU=;
	b=MqM9naG/XPSk97IEsxpIoYf2/LKxkzzT7oKfShd5JpTEOzi7N8ZmRVy2qNCx3kPOm6vk
	 yEOMXGjMFAhxjWO+mFT6F/GF2GOzl7sqdTOIqV14sG0vQboQFT3jr0kx9mpzHufPpTanB
	 E5Yv89cCXINJwyvl1utVes1NqDw8gTR4EMlO0H4LEqSORYjaKx97DjdzBjn7hm0kTcfg/
	 C5Y2/17hCGam4JIdiA2sEHlWQ4H7GyQ4XhBEMOLbQWiy0FoFTP5Limn7f+5Io0XklxE5A
	 ymGmcZZ9m42eAe0zXzic5NrgQvWfETepcFnqYhKGr3Su/CFkmquxXg8EQYWAOR28sdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SXciqp37;
	arc=fail smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C20606A323;
	Thu, 10 Dec 2026 01:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C20606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SXciqp37
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796865014; x=1828401014;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=FefDpM6ZJQY3x7j+KQfrTKcqh0Hdu7UJ1WZj92MJXsU=;
  b=SXciqp37aMVZb0ig5qoW9Ypwml0kbNA6CHBoaM6a/i+bYoFyPTk6brF1
   wClw7z1ukJ4YPiFrlH9SIu5igLr99KDW7cjcHHxNxNLW5PB/3ZHgHCgzy
   wduFD6Kt3skTzeguRUYXalXKaHGgspd6392AeecbUT8mpgdXDXpxwCaCh
   rnhdN9mLwV1k2CqTaf6tegP02wA0imcXg/pLCJQ8Qe41ivhLJxVzWgsN+
   Fjq1PgmzjBTZSL1IKe+zEDA2klANzroVAULIsGZWchxQyUkegkHCZbkHB
   2z6qaVLxIpmyi/Aa5/pvN7lFeo3xSPy0YbgWityPVvjOw2ewtxY1HMS77
   w==;
X-CSE-ConnectionGUID: r2yxoBhxTJqpBTFrgZVJPw==
X-CSE-MsgGUID: P1cGh+DrTV6mLhvKeZixUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5793044"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793044"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:10:13 -0800
X-CSE-ConnectionGUID: aBvwQbRDRyevZqY3Kqrrug==
X-CSE-MsgGUID: U2qmPTUETSaKqHkNgHdMjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15569765"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:10:13 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:10:12 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 17:10:12 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.55)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:10:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xfoc3myqhy45sRSy7fRK4LP0jKXMHcxF73FXeZ3sxiK8vBpq/lFScLY6i3XAwWcD5bnA6wtzS+kUExmm3NKXl4QRkE5jlOuz7748OiRGBw0StlKGQCqz1chsEB+0x7Z3Vf2tphCHWiaw9qZIR69vpZtUKuOvkJC9DPCL2gqRhZaAdYRz2fPjtd77/LMX9gYsPK9yTs+MGWMIuPyHN6Kf5niprN/S2iXIVmtfF3+HWQEc4fI4Y5cIiqnBtYc2M9FMs8XV19P+bM3fDEvbPQnftpogZo/QxXL/Ow4ycYLBypLYSwAGD1rfaUjIClEQTKl4Zu3GM58EFSpsW7nSOR1aHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FefDpM6ZJQY3x7j+KQfrTKcqh0Hdu7UJ1WZj92MJXsU=;
 b=NGt0IKQUpqHCvSlIaOfjyJnYbnn26hEemqvjE0wXkelPaLr1Nq3eOJ4B2Voxbz7AkDh4JYH+W6Ax5w/O0r69yaOcBxpNQyVqqOr30Xlwr3e436hg0yZ5zN6uJ4NCjYU65fLO2p2sf+9d7cC0/rNMdp4Ju0+zWNzvWCnwDpRxpIEuLdqGWpPNU1+vT6sZ3s+whlMluOL6dyqTROk0XfgOt56oGJats1YLQWHq7flRAWxngiDFfePN1NEgE1X18zxzSX31z2I8pSJ68/nxrmE2Eh4K0/n5i3KnWn60wjFjr2g+Ta62i9yCsDOnys21K1dAvDSpVaewghfiDN5R+wXQIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH0PR11MB5190.namprd11.prod.outlook.com
 (2603:10b6:510:3c::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:10:04 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 01:10:04 +0000
Date: Wed, 9 Dec 2026 17:10:01 -0800
From: Peter Fang <peter.fang@intel.com>
To: Nikolay Borisov <nik.borisov@suse.com>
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
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
Message-ID: <axn76QgLsAWX2p8J@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <02b242bb-088a-42b1-8760-87483a36ecff@suse.com>
X-ClientProxiedBy: SJ0PR13CA0236.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::31) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH0PR11MB5190:EE_
X-MS-Office365-Filtering-Correlation-Id: a8bcac1a-cca1-41d8-7862-08df565a529f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|18002099003|261028144727099003|56012099006|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|10067099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: b58e05H6fiW6M897SxE1PSI3m7OBolTD5J3Wt89XVEijd2c5WR46vmG/Fj2MC1ap2hbHkMDjaCPWbWaM9JooxBORKwWfIWJmZWq/E2sO0ZKuL8ZN1xgZ1mpYIZ1OscwoukD8IgrfGs/dbFKwRF5vnURh5rwCoMXpgWr5/SE9umOYYZMC2+wRNwbzgnoJzlZtVqgxOJYGcSEI/Vkmi4nVXER6hgAO1w+qnitjRqDk16M1WPoh5y2Nryjq6ZSlKkRYzi6IgiMovflQcFfJxAlTihmbFqerAZdbormTvm1rDsOTNrzLQdNGKY3KP4QaqOaUIPA6GNG6OYki6g1wrNVEa1OZRciUY06i6QZ8xcFW02usqhiLOzT7eXQYfvmtbAe04Kb539n1WAzOVET0XHxTZZsZNM00dYZT6fnsMDo0rldyPFPZuAgyDunMmflTjKmF0PIAiJmKGI+o5yi4Fn0WHUVOZ4O7hln2JRZM6BgDpPUoR7ZpKiafi+p6OqVDy+bsmnQSL8KPheJ+Y1ceBUpFy2ZzNj081M9vlghSM58iK+xQ/SViITfCzbRSAN6k4xpASXKec/xSL/2d14Iy6cIC8nFI79njrCrDtakYnit3LESOimTV6w4r75XGYiusp6MrVJDxYO6mCYoqu5OPvrZzL+vYlipxvlbb6XXSrHfd9fg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(56012099006)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(10067099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SC5ZvDuPadXO/t5oYE1s5GbQwUp4iXrHxppyjcMjbAdsn5mCGApFbdFitqaG?=
 =?us-ascii?Q?akG332ngaof/Ykz0VZUFwTMG2FwzKMFmgokwEXPp25ooNn09/RY2+AYdrYMb?=
 =?us-ascii?Q?/ADMrjYZFzsQRIgY9zil0oz/vaPK3Ws8nRWVVsiHUKVqlLUFkwz+OFjI8Ffy?=
 =?us-ascii?Q?pcdkcFnrqX0vTl6npyeHNzUZ1Taa881aqU/SSl6kR6PNFVWoWQnitW7kuJXr?=
 =?us-ascii?Q?XjKgn8fYzNjuZKEslAKO41Ogze+vhx+3RBp4ID+76B9IrZQtUfhIEb5AKdb1?=
 =?us-ascii?Q?fIjyvNhqKDU/7De1tOdGZKfzRB/aSl6J/leB7qHVc8RE+hLwwhNcgvcMu+yn?=
 =?us-ascii?Q?fJSlP3L6ttSZxDRPBKE6tKcqBEAf04KfnpUWfQT33vrwCRUQYRDu1GFtf4uZ?=
 =?us-ascii?Q?6g6hkn5RkSE5XtevEVWzN4+TnEtvmvzkcW5n1DL35Ws34Gc93hLq95tGM9gH?=
 =?us-ascii?Q?P5jsmmNY7xWqH8npJm8tBZgmmAE+Ie1HvZbIRj+9OVj0ysDjNbo0ZHeVaysp?=
 =?us-ascii?Q?bx5EDaHtjQFLP23qcZpXq5P+CDkHOPNIwWFFNjFFgpxV1zGSMJrG66GJ+Mti?=
 =?us-ascii?Q?lic0DqhQctT8Sn2xAwp/364W2vrJMsljD5HOsk3zFdBeHlPOIWKhi34nri2f?=
 =?us-ascii?Q?Pigo59yTAnWuLmH4udvliIJ3X3pSht0uWltyh4+9g/pCHFiYkXcnkX+ZGuWa?=
 =?us-ascii?Q?IMC9Rx1EcsL8sfPs9Gsbp0o88g1LmArcCi/yOT43qu2eUhTHI+a9E3vP7PLI?=
 =?us-ascii?Q?ncO0q+e/EgR1EbzYPiBgKxntrl5hLsoFr+LfzjGGHTiAGRxQLSckuScgWOK5?=
 =?us-ascii?Q?KYzFkRsdVDwDAYvEqP1lV1Db1uu8e5Q5SZgb/TEMXLASyfzT9LM4QfRiTCBO?=
 =?us-ascii?Q?D473KO4Xw3igT/au57PMnsrVH9fCHb3I/mcixHsXNNOk0j+nj3PUhIR9KtAF?=
 =?us-ascii?Q?cUoj2Yu9ABDkECpa2JW4pAfKgzuA9tIblnZWZx/mJvBlhZqcGVCwxlE4NYKT?=
 =?us-ascii?Q?kh536gradmRyoroPtQmrs05xfHPFqIo3uBqcHWT20Saqa7f832oiZKgVonm5?=
 =?us-ascii?Q?M5jS2RzivkZIP1EtddzwfxvOAQq/6jj6cAOlpDQNXpFKpJsGRuuIeVnosDaD?=
 =?us-ascii?Q?9lEOiRCq0OJcFziqGhfwlwDz6Q2Y5WHiom8DxjIdIBTTflTZ9o0YM9/zzd1u?=
 =?us-ascii?Q?dEucmauVL3+i+ykV3TDrhLW0V8dLk0DQkMtRLfL11E/l60+/8qAGVeM6o0uT?=
 =?us-ascii?Q?yZz/id+HBoFnyG5an4C3+LsRu9Gr14mbAUJQhX0IdlTqGrSfiqXmhw8FKm/N?=
 =?us-ascii?Q?zxZL6Pwi/C3ZGAzVz01T1F0plvGH49nQDH1BH19ciLBU2VWGI9PN/rviwY7R?=
 =?us-ascii?Q?kVwU54d95ETHr0nUxaYmRMtmykfPbLnjtxP2qX6h1gO+xAvByHTZjBG4T1dR?=
 =?us-ascii?Q?lhPKFb5jOuwDtI/cYOPpqlIQQ4ABzcSR0hVF29qvtHV6DGLN/kzg3nf4Fj/1?=
 =?us-ascii?Q?LqOq0lmD3cHFNBAj6xwcbyyV5QTfOZFEbbtHsNuTU7zgCxkuYStYFfC3AfY7?=
 =?us-ascii?Q?r+vDD95Omb0739G2XnXep4aj9wZkkg7lwQ092WO8cKAdquGpelSyUTNvsZPA?=
 =?us-ascii?Q?NvAVoR0gzTAJoJII+iLgIS5Fdc6trC4+NbdAgyFmVzfIk/PLP6jkn+C4vlZk?=
 =?us-ascii?Q?RsIKA8aFdWdufFtOTr2gtpbORDtZ4KUYutFGw20BD2SEFKT/6Ef5rS8nXr/5?=
 =?us-ascii?Q?7YTdpEGijQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: G9ib2uikERq6AoANsBgm+HzFpfzhOx8vq/xg1r9NG7WBr2R59mTHVX8RJeTnbyHRxtplvyMf59wrDVhHDaNuE9b7V1Xcw2qA5vJImSTJncUAyLSsArPeIRiab5r1RpKq1DRAgmQbUKJLzWWxATHEg8DucJ6LumH6fYu1abMlfqVGjO2g4WTZH6t/LXF78oQ6Y8uI4l8Efhmm5e7afazGOsQMUcPbA2jfOn/Z9Sb/QyRP66pPx1ZxfUQXq9eJorIDmhyOsIReuCh/v6xQ8TtlZKdnXhYKhARZNqncNwcwVnUbyae5vsfRkLIhN7+C/fWBpFOqqMjurj3qmgLzEm8JxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a8bcac1a-cca1-41d8-7862-08df565a529f
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 01:10:04.4134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6Su5Ar9ydZ5naxeuKtsEv8CeU6mVtQgaxH0/zM5vucLNJx2JL/epr9yYQ30b8g4eYrBROWXkZrnW7fB4lI7gag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5190
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 04:40:39PM +0200, Nikolay Borisov wrote:
> > +
> > +	/* Populate the linked list. Allocate new nodes as needed. */
> > +	for (int i = 0, pages = 0; pages < num_quote_pages;
> > +	     i = (i + 1) % HPAS_PER_NODE) {
> > +		if (i == HPAS_PER_NODE - 1) {
> > +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
> > +
> > +			if (!new_node) {
> > +				ret = -ENOMEM;
> > +				goto out_free_nodes;
> > +			}
> > +
> > +			/* Write the 'next' pointer. */
> > +			node_entry[i] = __pa(new_node);
> > +			node_entry = new_node;
> > +			num_nodes++;
> > +			continue;
> > +		}
> 
> 
> According to the spec if there are no more linked entries then the last
> entry must contain NULL_PA(-1) this is currently misssing from this code. So
> even if you make the LLM fix it or use the version I provided the NULL_PA
> handling must be added, because otherwise the TDX module might go off the
> rails.

Yeah, my previous versions were more conservative about this so this
used to write NULL_PA to all the unused entries. The ABI spec [1] also
says the length can be supplied separately and the TDX module will know
how to walk the list. So in this version I just let the module do the
right thing since the length is provided in R11.

[1] Intel TDX Module ABI specification, Section "Physical Memory
    Management Types"

> 
> <snip>
