Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798165458;
	b=ZpcW5wn+g0/dwlgshJHL4tsuxJADHVxPeW6UymC4JTVuDhqRtmcO4FJQb+MxdMRDq7Qv
	 hxHykdmxrtaJEUraptSal0vRV+3up1SJBfYvLj2tlOVP+vzu2PG1H0mR8vsbiH5vb+mfM
	 CEtJLi9dt7QoDZBtKpEUoYSigS4QIavlT8xAwWccYEJXGCe5LbLnVE6WDCwktOiYXhoa3
	 j07sO4ftQyTY+xwtkcRcJHkUXp6R6ZhtZfVzOBDR48xYfn+Cd8IjkN9mXuhYh95tfQQ3G
	 E2GsmRDPjKYAoHCcDjR6yvWybDsIJpnEt0/MRiSSPCcqMmEPzXtCwu6Be9aGE2vAu6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=4Q3g69BgHXSr31TpVUGG47k4efvdhb55SsUpBBR/bKI=;
	b=hB8VCNEsKLUjK3w8Lbh8SZ3v0TybHIKdrqYJfagDAEfug8QW20p6wAPNbfzvuZI1jvP5
	 af+uOfhF/FNU+qwE8BkGtnmf57qdDT6sxW0w0IbrVblqL0MjTdldGgGHi2kUj+W7sk4rq
	 ikrkTLgXxWTWcv8Az1tTHHYhXN91mrtL6CRoQryMPBlkx3iQHk9z9hrUZhaMis5IDJ+R+
	 BJsZX9HLwWeJtOwwpjUMItaa7Ic5en2Li0F6IEvn7Mt/C6rakJQlPWxfh3Wt/Op/nr2uN
	 O+QG69Zjo4usi2QqolJMyotyRZ0Bd4CY/qI8x5wSS8U+LMwi8n/TjcoasFPIkSppLmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdi4r6Ov;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB123606A33D;
	Fri, 25 Dec 2026 02:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB123606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdi4r6Ov
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798165456; x=1829701456;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   in-reply-to:mime-version;
  bh=4Q3g69BgHXSr31TpVUGG47k4efvdhb55SsUpBBR/bKI=;
  b=mdi4r6OvGxO0sYvd+c2d4/Pl8wUKQa+/sZu0qVHMbaGN9JAFMeEAY7KK
   pCfECYfaX41qAetWVNU55NVI1gtvP+BpieKQ62hfJK9EwXYiagdXr/wsS
   TlrommAz3ffuCHjAjadBQJZpqEM0m0D5LIjb1Qv9XgZFDI8DipzJDZZKP
   86i5Mr3Cv3HP1yoLWRxrf+/uvnADrrDfNdq617rR43faC0COyW//G27U0
   pd4m9GvW4VDAcB0ckbdEBoTgfOZYQIMC22AN7Kn6hSgcYiEAiprkMjdk0
   19Wc8xC9pChzZKNF0vvovEJDpAnhucIcVDuzoq/LQ36zPHAKwS+eXcxuq
   g==;
X-CSE-ConnectionGUID: EcRPRmtFTVa5hGq2m+AXmA==
X-CSE-MsgGUID: NGE1jj1mT2qm56RwX6KfeA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7263480"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7263480"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:24:15 -0800
X-CSE-ConnectionGUID: 3m6q09uER5qL12zVno07xQ==
X-CSE-MsgGUID: ID6LjSj6SW2JKKv6gG0S2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="16301877"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:24:15 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 18:24:14 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 18:24:14 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.48) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 18:24:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LDuVy+om7fgVAsEi556AaAreeLkB43V4vQ4LBVT/yPnb78+exqaVGgQQeYBcDSDqEdn1z30ALDYHi7nC9ZYCj3USEHRURmXnItDSLlaUKJerQ2yxYUOH/RwGev5kZmtj/EqJuzm7Guox8Osz4YroYL7Hfko0WmH2M6rQR2sGyy0j4ZWBL2/EecAWtGKao8fdlCsK0eEH/DVsCyR/KJU323cramSAioZjkLgmVjOd7LRBSsHAtX5RWJ42irHbW33rCm7hcPxwX+MyP7ofUnqfNry5EHuSllJMYrwNLD6TdaVk44ZJiwCs0ZEPmJ0r1+Szi02qzSpssuJ+nm3GhnecAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Q3g69BgHXSr31TpVUGG47k4efvdhb55SsUpBBR/bKI=;
 b=nQILf6tg4rQiSztFL+tvxF8sG6B6fBcOXbmN48LDTNgSi/Sz9M25yYTy2RRto4T/SQb+6Vq6i+VLjE4JIFVE65P4dlpXRMlaAvabhgLR2B0Cwde7oTDQGwmVfRihspJxHLGAtdwlqrItL94n/p40arTM6zXD4e4eJoo2ulAhbzFIaJrpOZent2v4Q9k0+ai3vEfOOrpKdctAbZgMdZ5uBeex9kwCPrCa3DaUHQP8/LgM0BjUZtcE4Y8eGKatHPGUUJY2U8msvjxur4tROOrx8MjJD+PyQg+0kxlmZKhJzo/0jY0XfurDrsM0wcfUMvAHHD73OrQZW+7GK9xFG5UPHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20) by CY5PR11MB6368.namprd11.prod.outlook.com
 (2603:10b6:930:38::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 02:24:11 +0000
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc]) by CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 02:24:11 +0000
Date: Fri, 25 Dec 2026 09:42:05 +0800
From: Yan Zhao <yan.y.zhao@intel.com>
To: Ryan Afranji <afranji@google.com>
CC: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, <pbonzini@redhat.com>,
	<dave.hansen@intel.com>, <seanjc@google.com>, <kvm@vger.kernel.org>,
	<fan.du@intel.com>, <xiaoyao.li@intel.com>, <kai.huang@intel.com>,
	<thomas.lendacky@amd.com>, <tabba@google.com>, <vbabka@suse.cz>,
	<david@kernel.org>, <kas@kernel.org>, <michael.roth@amd.com>,
	<binbin.wu@linux.intel.com>, <linux-kernel@vger.kernel.org>,
	<chao.p.peng@intel.com>, <ackerleytng@google.com>, <nik.borisov@suse.com>,
	<francescolavra.fl@gmail.com>, <sagis@google.com>, <vannapurve@google.com>,
	<farrah.chen@intel.com>, <chao.gao@intel.com>, <jun.miao@intel.com>,
	<jgross@suse.com>, <pgonda@google.com>, <x86@kernel.org>
Subject: Re: [PATCH v4 07/17] KVM: TDX: Add core support for
 splitting/demoting 2MB S-EPT mappings to 4KB
Message-ID: <ay3J7S9kamnz84r5@yzhao56-desk>
Reply-To: Yan Zhao <yan.y.zhao@intel.com>
References: <20260928090729.15468-1-yan.y.zhao@intel.com>
 <20260928091021.15583-1-yan.y.zhao@intel.com>
 <90ecae2e769c85d5c32a2d31f004dd007f4f6774.camel@intel.com>
 <asncgdZbLRuPAEhu@yzhao56-desk.sh.intel.com>
 <20261224012035.1925124-1-afranji@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224012035.1925124-1-afranji@google.com>
X-ClientProxiedBy: SG2PR02CA0170.apcprd02.prod.outlook.com
 (2603:1096:4:181::22) To CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20)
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
X-MS-TrafficTypeDiagnostic: CH4PR11MB828026:EE_|CY5PR11MB6368:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c226810-8c5d-496e-bbdb-08df622e295f
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: RVgGHOHHZvdjacakI9Tg51e9VKRvAZEGiTkkGmVRNE0RoQcLlayUUS6KyjjbM6n2ivzikEIp/B9oNnGiqrkZyQQb6DkWl5yFILy8/VR3Ciw8dVWargafaXnilooXZQeP5bG+6G16nykJY+eVZ2BrzRzwE4CZrYKjTTAnrcuRXoMhVV7ZAMX/6QUusDw1JZoKspdSynr3UF+Fq/8Wt+FrE6+9ePhKZKwZ6r9NQoJ1oRtyYqPhOurr+5arsevOqt/8XTqiJExzKqWi3WnFfROLFXOOpCbOy3O++sndVNuyusRbUk98S6fqJRsgFr8pvTqBwz4EmB8ISm6Sd+1DknD6ycA5NHKEaikD1icUqTuNg+BI6rlej8XlIqj+2Vai4vcQRAgI8xVwCiSAfPa1BY8YlUhTRBHMahJYHmK1SCjFBKQREQ7KeHx79qqDFJMJNUpcjPCDFTABIqe4GuMJ18ozRMD/oc+d3JFmdRAs98ekPG5ihjODklms7eBrEZZMCIb6OoqbK+om7EHjZP4wGVg00J0M3wKubUwlsVdka8NPF9c8E22HexTEkSzJGeNtUyfvN5KZNIGbR8amAYqVKMptf6NKCk3T4me/oYyPx2NHk7eJBMg1y0SNs9W+dntlXJhHWd9ZlgRSvdWccjZFZIx94cuHeLuPrigDaa4k4Nv+o5k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH4PR11MB828026.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?na9ZX5QPH/lvaZhcZqqcOr0pQclJcZRuw6vypnoMlewv7Pkw8sd+y8iEpIiu?=
 =?us-ascii?Q?zl23oEwkSqbx08oZm0DmlrEuXhT/UazUJWSZlrpy/zgNC2vqAc78P5ORImEA?=
 =?us-ascii?Q?fOVNN8Ipe1GtyOLr1rdk+f1/K0ozjVvUWL9vd7fu0Gmund41xAFLoxmymvUk?=
 =?us-ascii?Q?0UfBG/Vw6MgDDuNLpMw50N2rVcquHSFUgeEJ1KDV7KJVEMmvEW2UXv5k2/Bi?=
 =?us-ascii?Q?jQrZqN4tIJpSgqeZPVulIT4TFZgiEk2rjfj1Q9w9YxS9sSQhh0hezPkHU/qe?=
 =?us-ascii?Q?iK2/iBxWlKaH/jV+lkowEly8F58Sfa6XfIr3MZXRTB67dPlnoIfnKwgLw3gH?=
 =?us-ascii?Q?XLzxC72zilmuhrTJB2T7uIIOvm6ZzHRalpyBCEusPJoRjJIL418LO29iZkQr?=
 =?us-ascii?Q?PPOqtcM5K9jGzpV8VJY+lc6+XyWEc19BXcN0c1I+ScKt/fjnkQ+A2EitO6vK?=
 =?us-ascii?Q?RdbVLQ+DQzflX4jI7p91nMNCsZhCxVB3oAcRv4uh8CDYFnp3BVL+JU8cS4d+?=
 =?us-ascii?Q?7K/DDVoe8KXFb5fcp6ym/jhenU/RZ01VZ3O9vieNZnnwBIiTKPKCPdo//hne?=
 =?us-ascii?Q?xQtykF5tb1xPcy72T/v/imO0j2tSdjfRQOhMetfcdigZ4LGhXOVOBHmrXGYw?=
 =?us-ascii?Q?RevtwAsucy4CvP1sbhHJENsL26HgiOW5NFtswziDnMYw9TcYQfuxuB4MgtOL?=
 =?us-ascii?Q?r5Gvjy8p1hc5LcVjAuV9TykjXIbjfFgxwTV0YR1TOoxXmQmFZXl8psyz4R5T?=
 =?us-ascii?Q?E7sxxZQeJ0zw/etAPab2GlHVnO25aCZWDjmMfWUmUsrKwIiGZ7g9zdAuFdFt?=
 =?us-ascii?Q?MwVbqjJ+y8qtBSCXn+C9Wq9Wyi2JP6uhhPPfJ8xZmDuOniXK9P7kr2DhAioC?=
 =?us-ascii?Q?ScooUNO8ME8ETSU/NliP5q6/0wwb5uriH2GBz8Th6IVJ/HBg0BhLaZL2inEs?=
 =?us-ascii?Q?wcH9y/vRTLOZ7v4yomLv01Qw+zXQp6cKNgaSNVFHn1FGyrPlUFOFNRzxiFqT?=
 =?us-ascii?Q?pVhZhZKYDJbTNmRnwyAGgmVTEkZdlIjZ57AP3rAx/uxZgCAUhb1FL3Tq/FQt?=
 =?us-ascii?Q?FqImqyV1mQYnw8t/nIteiGvAT2eXBnKLmhkkzv60wlM9tOdDG5HZAqrcbopq?=
 =?us-ascii?Q?hjog4cBo2mhfOWGHG0Nb+aoGUogIlvSX1SoCKi47I9uu15lHvLWr4/cTB2uI?=
 =?us-ascii?Q?cBOVCN49d5uA1TEh2jTWAhBPeD7Y1J/PGhPaQHpyvfBviSwv+8L6urFP5Z9d?=
 =?us-ascii?Q?at+vrIgtpa3XPC/cBVsr2RF6dM/3mtU4zLMWAiMj3R8kmMu1r0cVOfLg2qjW?=
 =?us-ascii?Q?sPJt1M1VnqOsoK3qm/IFft+gr3wIzzAwGX3bzh9YvhWezyixiaq2Gm5UVP0j?=
 =?us-ascii?Q?dNwAkImt6VFywViGC2FVbbZY9ltbjHFnFksXSJLbuTSrevVwHzfz1MpAGub5?=
 =?us-ascii?Q?kPUHhLbP6bBrFH2Q94jNtOkusiaI/a9f3iydWvSZgBqImdZ35lk+SKLRnuSc?=
 =?us-ascii?Q?o4jwFk0FyCy/8EY2ND0Y4ltO7VB8C/3aAeV2YQfQNYlOrYo0HpJFFPzmLdCU?=
 =?us-ascii?Q?9ihEF16bsK4ENWhFKhsQLPCQCu0gRAjCqS3j6oTEh2ClqVHV2PB0BEHHBO0n?=
 =?us-ascii?Q?UiY+/MPWwLp3+YvnLzjxe/1ZV2thAOeN/yyL5mAu8PltS44cMIVChgqr+9JF?=
 =?us-ascii?Q?QTga9uw4IRkiT93X70FwrwzeEN4oQtiWTMrh8dV4FuNWhJWj8iNO4TqGRwf7?=
 =?us-ascii?Q?dcsZLIetQg=3D=3D?=
X-Exchange-RoutingPolicyChecked: jHd17LqzZfNi4/KfHC4rJCqFYZRcZYou1vt3tpkBqm1ZIRpl4OTbDzqyhjeSRrMlHh5syynt/bdW5qHEPYDthuNlBxfP2EVz55pCeA6kV573wwAmo82jMqssLpqsgRikenIxw12tn1WfAw/JvuNgy1e4r6tGUaA+FoxzHTQDTTJurRNLRl9TfLicHEYOy0r0eMGUyDmIwkjwKXO6oBNe5aeyyt07NZF3XFqoZrA5FEvOVZjXdJoAFtRFwDFUG3dFXf4x/ZjEtEftA7Dm1rkPZ9PH6zRdZ+t4pQJek8hQZhcXMm1vMMjcYlLG7mhjNPavKnrZHBh5/+FHzbPgAX75Sw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c226810-8c5d-496e-bbdb-08df622e295f
X-MS-Exchange-CrossTenant-AuthSource: CH4PR11MB828026.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 02:24:11.3261
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lVChjDDM6sEq1Z2FDrOZNAEcDRg6U5nfyPtax6NoOXwJkIOAGSY7DnUk4QPiIh++B5y8xi9h0wozXvhsiKVrow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6368
X-OriginatorOrg: intel.com

On Thu, Dec 24, 2026 at 01:20:35AM +0000, Ryan Afranji wrote:
> On Sat, Oct 10, 2026, Yan Zhao wrote:
> > What about:
> > "Something severe went wrong. The VM is going to die.
> >  No need to unblock, which could potentially fail as well."
> 
> The mirror page table is updated before DEMOTE is called:
> tdp_mmu_set_spte() updates the mirror page table and only then calls
> handle_changed_spte(), which invokes set_external_spte() ->
> tdx_sept_split_leaf_spte().  So the mirror page table is written on the
> expectation that DEMOTE will be called and succeed.
That's true.
With the initial huge page support, DEMOTE is only invoked with mmu_lock held
for write, meaning the DEMOTE is never expected to fail.
 
> If DEMOTE fails, the mirror page table does not appear to be restored.
> It then describes 4KB mappings while the TDX module's S-EPT still has
> the 2MB mapping.
Therefore, a DEMOTE failure could only occur due to severe bugs in KVM MMU or
TDX module. In such cases, restoring the mirror page table may not add much
value.
Moreover, when DEMOTE fails, the S-EPT entry must have already been BLOCKED.
Therefore, restoring the mirror page table does not help without first
UNBLOCKing the huge mapping. However, UNBLOCK itself is very likely to also fail
when severe bugs are already present.

> With the mirror page table and the module's S-EPT mismatched, teardown
> of the VM will fail to clean up: KVM zaps and reclaims based on the
> mirror page table, which no longer matches what the module has.
> 
> Is this expected, or should the mirror page table be restored when
> DEMOTE fails?
This is expected. The purpose is to simplify the initial huge page support.

