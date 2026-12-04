Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410213;
	b=bCA9pGtGoummwKpQxaRYLHQHkdRplHPDHpSt6qWjTRqc3MkXVPO6ur86Xa9jizC6wZAr
	 fAUH+JTM43H7O+QIaEQaSKNg7oIwDjyMNrBESCQ9dC+BcCqY6mwxrSHZdwKiEERCZ1QDY
	 XZZm5ianSMfWr0ZEXZgiMQKNmblxBOlhdDpxuib0Bt/dfP0JScEvxtM2Z93VL8IrhXHY5
	 nUPmxduzPnoFEH/mH1tiGLySDIirwF6x57Ta2J9P/6j3YLxH1UJJPik7UvIAbtx+ZacXf
	 nGJPTTOebJlMPd/iZ0lEP5AAbq+TgdSL7OMwAf7Qwmj/W5qzPOZNu8aLdybwYTpDx7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410213;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=j/XnJUPrKg2HyP+BTc1c5O3jUrtQz9GBDsfh0aJG2zE=;
	b=4jR8xVImZ/82z6aFMwakkpyg+v0ypgjb3IykPNZSDTOgCgclLCg1AlMeeoeDv+Xx0+KM
	 yolUnmSRGy6Mq/MUyVjeyC3YiKY60mt/6LQTtK5UIqSULj+RvKDoVOEl8D2R3Cj5x6tNH
	 0+QvGfyxXaVhS8BA9MlJJqq4Iys2gMnVjYUQoKgG1lhckLP+GMfVHLA5HpUIZWNorZ/s2
	 6Q+gZ+/c3WwAl1CBqMD5cqANO9OtXsvM6w8qdgpmKgRvl3SAlVAd3Lrk9r3ly+471oCVq
	 7AuGTB8WfBMPot6ys91lhB3a3WOHe5ruT9FmndfPjBLZs/gyGGI6LT0nMrE6z4YoUUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OBWnbI2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.30
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011030.outbound.protection.outlook.com [40.93.194.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38763606A322;
	Fri,  4 Dec 2026 18:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38763606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OBWnbI2u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qHDh7OC7Sw9DAVQ3XCT0DJj438mfOPONQp1a8qcch9SfBuYkFEtJrQD8cpXAMnDIrUMOoWSycXCvzSuEzE7mU8Blpf5i2x1AaT0YCE6US/8HRdTcej63SPEhvXcbSIJMaPeKSkKjpkl0uRSfI3No/2wTpIMDWTOpAFJ9PFIEd+Xxq6hXUmDOYYMmt2rwpCYVUrIi5dBkELOyAiC5PDeYCJlNPqjMS1SC9vLNwulteJ4NxNXSLxWkeD+9gp1bhW+SjaaSlVezjT0YihwXv1CPBuPvSPIbzu1+LxUQtNr7SQSUqLLHKHBPR/JOM2NxQshAnCvMiA839s/Js/dCIKNLtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j/XnJUPrKg2HyP+BTc1c5O3jUrtQz9GBDsfh0aJG2zE=;
 b=hc5fGd905U0ilnvEcInUiL96CrNKUEh/sjbrZ0UQFX/ssp53N1Epl33SPfMTa8x9UF4y6fJbXCtJT4S12EYN2KZKQ/l2+42erX7M1D12bQFd05DQy4PorhnddafGX8tUdMvZJZ5pAtLYG0FefCqmbHbvE3UEavadrvY3pbXfwewPd7X2/pwklNByh34dmaAN872vE6AZ1jNpZSXbmFk2IMlvffGAvjw9nGGImcNAvk25cYJQw0JQGFbp8ofNI430lUU7MdwMMY07glXzGMBL+3kNyh2vmftx/1ybZCcY/PkQEQGQHblZt/uwPFo8bBa33S03JyXEfbNH/HlutjPDgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j/XnJUPrKg2HyP+BTc1c5O3jUrtQz9GBDsfh0aJG2zE=;
 b=OBWnbI2uAwt3z0fhnVwj2TLBKuafR8P/OgIU65QfVLYMvg256PNuNdEQu0PZVeeBKMcG4s3lJmNrWMILZZRTqdKRj8Dy84PdkQ9BoQ2dRBXg/l2gQgsRiOT8YQAPwjuFQ7Jy55OkY/WnBZpDF0as9/PqHRrFiJumrkkWsV7XvqdVXuX9jIC8umat4f0FvTtLzKnaiqm1wdGfhouViEMxuXQzuDc18Z5kaQIoukCbloUJA9lI2B0VY2/Bn7KSmN/vbUGcJLPYh60OBMvaT4BnbcU51X1uBH6kY3MxVZrRI9/c4EfbDQ3uk+1eddW/lfB35GHaL2khXFuW5eh0nf3KOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY3PR12MB9577.namprd12.prod.outlook.com
 (2603:10b6:930:109::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:50:07 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 18:50:07 +0000
Date: Fri, 4 Dec 2026 14:50:06 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "Fang, Peter" <peter.fang@intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"seanjc@google.com" <seanjc@google.com>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"Mehta, Sohil" <sohil.mehta@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>,
	"x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v3 0/8] Enable DICE-based TDX quoting
Message-ID: <20261204185006.GH1691862@nvidia.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204184007.GF1691862@nvidia.com>
 <e289c7d89ddd45a267e83bf2212c22aadf98a9d7.camel@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e289c7d89ddd45a267e83bf2212c22aadf98a9d7.camel@intel.com>
X-ClientProxiedBy: IA1P220CA0026.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:460::11) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY3PR12MB9577:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b065935-0d4e-4623-d0e8-08df52376a92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|261026140227099003|10067099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	ImeAaeHOBncF58J9/o56gDQPhLQOZOiebDFxqkGpvdLdUe0uObZovJD6b7hvBGpL6+IdLywwbzY3N56aZPapiJEt+cp9urV8gZxTnzdC/SI02tvk4fzZZXhjtQVh+DtE6GM2SoWL8SHhrhzC4KBRdUxXxbG8ipALGH/5yEgn1SwyXDuGYxw3HppxVceS5IwF5vrPOPQdXXa1peLcjOv7WcG+lSloTo9mjDn+9iRoKSMfiAxM+q7N9qB6UKSIYlFnY1BblmVWls7xlN50HouW93Qz8CM0H7TtP14etK0WYMi3K87tKcWnnNBoXLqlav58lDJe/qe43sgMYnO0bvnw0VRPzWFrSipuSeahtEqE4S4TdNaRBUYjZnHdcZqCHtJxkFOmY7BhQv4tqtnwHnBrbzX//VQfVO5Ew1EK7Lp6xcsNux8LNwFKJ+I8jQLI0yAdc2MheRLGK3dCO9Q1F8auWqmE6rtE8yw9vwwuTlpglIqsU/gaOGvZ62+uq0CbGE0B2wVcCzYrtfim6HeHfFs/gfGNmNBa0eVzGIoueUKa1OzZ7f+1zgep/clDC9kIo4vrCMU/Toq8TW3UVEhJO5a4xxj+KlrcJszBgc4BXpjZkivQVsrtgJnqBTxjTrIBYJxbY8K8O9q5m8kQSqRQwH3Mfw6AOJAWWA46P0GS5CP/4UY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261026140227099003)(10067099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uwWYv7wMQgGxKHmYhcSpZA22iP4SDA1FrkWo/0GgbJ4UbIrkFCd2Ho/ROVm3?=
 =?us-ascii?Q?MhdVSlEm5SucLLEYj4KOO+8B76sIOBQ8gfcJ4jJzC7PM8skFR41LSt4GYoFp?=
 =?us-ascii?Q?gLMrCzTTiZ7lapeKDhshz0nJB2ADCBW83Ii9HZKtos0MizBC3aVx+qI/A2Ux?=
 =?us-ascii?Q?//6NPo7YQs0mas5rl05dhMktEY/9fzVnB9zVb2sN7C6U0+dNrlxL3TnbfTrC?=
 =?us-ascii?Q?ioIxHrIS0uxQ7myxzJ91YYxAHI4GgUOm/2U4aQULtdL/nsMidp16RdEXDVe1?=
 =?us-ascii?Q?zSKwVvJHrfPk5HyW6GQhWKvdvuROY+SpvpDJoSNRLcSMZDwqJMN8mSJDeIpg?=
 =?us-ascii?Q?g/ZQQwGNRRGbB+hM2EZKzTWdJnk6s1qeDBY1qXZZTqnGrKwN733OhQjh9Ao4?=
 =?us-ascii?Q?BvT+U7i9D2DuoQCmi/sUnUbjnEBmXJFZ7WjcPxsqQZxl/W/63m7hJ25vgWFB?=
 =?us-ascii?Q?SMbRLTNTIBIuiyMg+hyJRqK0zyKqyrTjqxZboixFuZQUpbuZsKqHCll/GUoW?=
 =?us-ascii?Q?xKk9eAh2WCkgLS26WyBpZ6PIEWg+g6W2VWMdDVgR20spqyXKilBMN7WBG7OW?=
 =?us-ascii?Q?Q6m+/nyNWUrDqsf14bUWY2v+1OauikHMvDnk041tr8Gj2WJ/j7lzFnRrrxYK?=
 =?us-ascii?Q?51tVplp9GopX0zkW6mbNZRzpdL8DYji/eq1GbvxNgBTYp9rEpPOeBvAkYVq/?=
 =?us-ascii?Q?ZTTz2nh3zIFAH8TI88bQY2j9a9eHaiHD2jwCbZqHs/3WdoNsqDC3g8WLiS++?=
 =?us-ascii?Q?lvo5Q2N7N16vJo33Q3lfONZ3lYPNkDjjnAdb/EqD77Xeb7iHl/qNu9kzOwfO?=
 =?us-ascii?Q?6KogcsKYZpOc9kFxHU6QGhv7jE6XW9NwV/apahgNne0vEKNktCEVv3rzJOwb?=
 =?us-ascii?Q?kN4Puday+881nj4LVlAvcpgpyyNF0agktDpV6gICzmAe6rfDt9N6NsooHGOn?=
 =?us-ascii?Q?/zVGz+LzD82RNhKtToMSwJE/JfRnyJuN7kRWeIK4Olhj7i2Dr9zVUPUntJHk?=
 =?us-ascii?Q?pet6b2SGz38KKaZs7crqde1W93Q9wECPlyebmWZGX/zVW9hNPFaFPoIV80ls?=
 =?us-ascii?Q?STEScBupjtfICQQ/kP0XcXA2sciEmv2mIKIzpDMH8P+fgtIS6Wp2uWvY0v9v?=
 =?us-ascii?Q?RBJ0ncsmmkE1slUlUP6GNfUahlnRtUnWtkzQO7JZzwEQmvjyTr6c5LVxETyx?=
 =?us-ascii?Q?gMj0Mrjdyq8Coo2ZF7D+r1sbTwD0Bti4n1/Dlr6Mn+pdECGc/gLSqcnav4W8?=
 =?us-ascii?Q?DGsIL8rTS8WNKH0LbQSCdVWLRlKkGYD+BNncKHLTMfYHMiYlp6FFVspn5E8Q?=
 =?us-ascii?Q?pLhqplJB1FklFmwwyNQ0D7ooYk24GgzV4LvWqfX+Lgkbht4UnmQh1gPqQ1CX?=
 =?us-ascii?Q?ti+hOu9EWsEtSg4q40y3xelqyg5NOfFWsGltyATibXYjO0kv9FzmBmvDEC90?=
 =?us-ascii?Q?0WgIjGmPPwd6XAxLgzwGM10CKeKu9R5X5ZRz6kP9F8hUksZF539uX/nQD+0C?=
 =?us-ascii?Q?Ek0Bn451RYlOiidkPDpMS/pQvi71qwHs3NeO1AG8fOt6uj3/GHN1a1CnPR76?=
 =?us-ascii?Q?3DbwUWljq671yb86/Y2ut/48daEf/2Qnx+0hcmExEfh8w4YZ+AOYcNNNYW0B?=
 =?us-ascii?Q?K13eDK/EwxUnht29Pg8KiZN4CUklMOFCsa2zxrPsFSjC6q1KVM29JRbaDMBg?=
 =?us-ascii?Q?jWHm2mCQU0gbppA1gGANHJYVddXwlm0ZlyM/94eBjXPxyBpJ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b065935-0d4e-4623-d0e8-08df52376a92
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:50:07.5347
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AIkZgOSOLbnJOwDanFtX30L5HzcRbcjHvLteZOIDop7p1VCef7K/nksA+W8WQqND
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9577

On Fri, Dec 04, 2026 at 06:47:52PM +0000, Edgecombe, Rick P wrote:
> On Fri, 2026-12-04 at 14:40 -0400, Jason Gunthorpe wrote:
> > On Fri, Dec 04, 2026 at 10:18:21AM -0800, Peter Fang wrote:
> > 
> > > Sean suggested doing all of this quoting in the guest, with a new
> > > TDCALL. After some discussion [4] and a follow-up PUCK call on 9/23, the
> > > consensus was to go back to the host-based design and rely on the
> > > current GetQuote flow. Quotes signed directly by the S3M are out of
> > > scope for this series.
> > 
> > This would certainly match what the other architectures are doing,
> > maybe explain a bit more why Intel has to be so much more complicated?
> 
> Heh, which complication in particular are you referring to here?

Well this entire 8 part series, a related VMM series to N VMMs, and a
VMM/host API to carry it.

Vs.. None of that, like everyone else.

Naively the guest can call into TDX module just fine, so it is worth
explaining why all this is needed, at least a little bit.

Jason
