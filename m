Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797371125;
	b=LnYryH3ZNOCmGZmqJilYwf7vDv0oYDbk71wxtR36yPlvqvns8D/99sJd+5FRv6nhLYdX
	 aR4yaPJZ6SThf5oBStIV/0HLPeSTecyvLaQc4AuPeMRPZji6k0Ll4eFV9KAAmmzqf5Qd+
	 DHW8s4XFW5n+ujxstXFgJeNxA2J2/sfFvAzYVASJbULtvirIy2svHlLp0O7hdecP3mXPC
	 vK/6h+c7RvBbAnzaImiRvXBhFsy/lWX9KQVkhe4idPRt7GH06N6SnxAbZFtvUKvtXAcjr
	 FFO6GfcB3zhWo4qeGrKviXZBtMPVL6AxMYCF2ebCobb1kFOgrcuwagn7oXq7pCuczzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371125;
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
	bh=xzl9fW4IZO8zjUL/k9rDxZ207SGi694W2YukaMKWBbo=;
	b=CRjpGG8/T2U6PcE5u+IdlO0rzoVfOsSV44cEgrTMXECjz4/ncnKrpLQB3Pgt7szJSHVU
	 xVb0nvg1UMT7kzaafgC3B8Nudhy6TeQPWtDtEmawPxq2t2SQhdhXy3qLRi8iT1UhvjGG9
	 Gh083EobF14/yJcRXKPfpPkwnfYHF/erXSazEtwKRC6nw32E6U6La5IF5AjYc6KdD7Qo0
	 OiYwr2yX4P8W7QLBwI/eQeQhuCgzHpjB6FUa7nRinL9BG6XFg829p0QluSTSWvt1rzrS9
	 SXgXaoKjj3rvDMi6Cd1f3ES+D2uF2E2MoXlhnJb3VrlmiUZyiqAZSOEaE8T1wl8xp4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HM5oYHoO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D3C606A31D;
	Tue, 15 Dec 2026 21:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HM5oYHoO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797371125; x=1828907125;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=xzl9fW4IZO8zjUL/k9rDxZ207SGi694W2YukaMKWBbo=;
  b=HM5oYHoOo3ZLRTlCkvn0pghcVoQ4pbydlW9eTlbh5fS24zFTz/vGc+Z4
   D/XC6P2xvqB3NRXCh8GgRWDitFdnw5Ij1hBT1un5S7ZPz0JPvTzOfr2rI
   t1dbZHilK8XSJtwCP8rWMca6XGJY9NwXjOXjEcXfZfgLNzEPkEYejEqDp
   3NZ6NKtDNVAnhk+3wVXmGqtF3xptn09IMn1Y9GofHkfuMOAJ9P4UlksG+
   fJlWEdE7Taem8oQuS8exdlKFwd9DZ7rIuSmtf1YDEuO1/Q3Olc+Uh9R1T
   7h1qTSNJEIY3WhwZW7rs9AhibGmJDsqrA5ogQJsa5qFUY8PB42wV9eODM
   Q==;
X-CSE-ConnectionGUID: BQ665xxzQAm8Y3aLeBfTag==
X-CSE-MsgGUID: 3uefwzGJTD67dYIv3s3uRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445005"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6445005"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:45:24 -0800
X-CSE-ConnectionGUID: UtyqJZiiSoeVCwR+Dx7CJg==
X-CSE-MsgGUID: cSxQPzYtQNyuCbnCq/J6zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17343549"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:45:24 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:45:23 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:45:23 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.12) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:45:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EyW/OqanB3iLii+SqD2ExWk2ikBAh2TXGmOzhi6eyYxL0/D0IZ3bhI1hnA59lCGJDC/E8adyOT8WAVYwAAW1mGQB+7PtfTGnmZl3faLqyCcUe2fZEaiy3eWtsM8fIt6Q58vo1a8duqa0AEKuPgF2KAemvY85l29NMiNy58kYKUC/GCnAzjd+KyZEKJd6TQ7SlBAYeuJwA+X5mklS6zp2gTXZ3HjpZ+i7c7XsYFuirnVrQJlDgyMWVFxBt3EoFBpaFNLPg740Xb9CYvwelJ2A6Zm1AdzhctVJlpDpdv8XE9idssdPiqQjv4YwvmHSkFbi5Gy0lAvmwr1g5g5r0ja2uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xzl9fW4IZO8zjUL/k9rDxZ207SGi694W2YukaMKWBbo=;
 b=gWJGpnWIoPVQnn1ctxa7mkMBK5C2ELadppI71NxmyhkIZSsrTmvP79/1+iRqiBhsoBVJwGKfQG4JKuedKLE6YadxqnTOdOYzqsYIrgVVi4DdM8cKjuddQsw12TGNmSehH2klzGvTs0ek8pRKOcwwJtrxhSR3s0cM/BP5z0DlyD+xZkLrVdCivl2cVPTiDELN3YOerssPP0Ys3Q4OfWRwjBLG610UCvnDlKK52FedI/Hfb37tZHfC6qOU/OShJVW4q80vK87gvm6KxcXrnsEoAdgKEXKiYH0Mj1UhtaiOqloi+YFBa4vKzph+v3tzcBt0OBJCq8fWQ0vIM19COGZaYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by FT1PR11MB422970.namprd11.prod.outlook.com
 (2603:10b6:170:25::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 21:45:21 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 21:45:20 +0000
Date: Tue, 15 Dec 2026 13:45:17 -0800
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
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <ayG07e0o7V_4TaeD@intel.com>
References: <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
 <axttgROKUMxHzECu@intel.com>
 <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
 <ayB88djf7jh5hnp8@intel.com>
 <ayEGJ8aFRxekTJ3h@yilunxu-OptiPlex-7050>
 <ayEVSVnKtGDX15un@intel.com>
 <ayFc/OumW0wJz8Nw@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayFc/OumW0wJz8Nw@yilunxu-OptiPlex-7050>
X-ClientProxiedBy: BY3PR04CA0014.namprd04.prod.outlook.com
 (2603:10b6:a03:217::19) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|FT1PR11MB422970:EE_
X-MS-Office365-Filtering-Correlation-Id: 561d633c-9ad0-41e8-a29f-08df5af4b76f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 7u2R9+YY8eIE7L4ZiYMCih9fOgwCd2ak1I2BrrW6BYXTvLnxzm44CwQnhd5MfPWwYzRQvZVQ/K4PglunhkoUT9SHVmUGk3mukrTvmC9ewfbWFKIf66GA/UaPsApAvQgVuK0ueh0kMCZlOsBBLRfSCwFBuI8F/RYuR/4eJuz8OSSWFgIc07XbGZ4qG6UOvRa/7JvYibcok8C0EcpAizK1/XEirZ/LbClzvnlRkk++d6LkfhroBkPNn5KhHFjrftlL23iEuDR51aG6ILQneD+aY6J9J70uaWpgRtTYqRXLO6Xy203OhjafPoERfx4NC6P/E+vHF8b0Mqpwcl/a98GdNeFHRqW8Tnc8cxUo3qDRIp4I0Svs+ZcQn9LQRjRngL4nA9k2Xr4QhVtrbjOEdqmzaElfOKrn2dreFylP5aZbHC/iMQG9ruO6+Fmvvr6XSFsdn76sX8y09zbNCUIOgHLJN7mGWuyhPQe+dMbmRH5dXsL+a0DFuDTtdh6JYeuPULoGnVcnL3s3hBqfWeqCKu2YT8O2PgQ4DqIJRSoLPMYbxh7+HPWdzYoeQizR5ZE1XmXBA7xR/QTXDBImPISllqeyXxh0by034pjuHMPHUWM9WJt57jlbrtkiy+KGUfhyZorQxEvUx4j/IEsqJHQ2lO4cwA/NNsKRgaJZaPyeUKRunlE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yLV5S9Mr3RU9KLemp/pBIimvARjeaMrxzlXrbm/EmUkwWfPeo33uO8Z1rBn+?=
 =?us-ascii?Q?Yo1AffufgUJLFUUa3GhnhKq1CxsSIiwgWPWG2fFs15bCQgVeOok7KOCjyBQ0?=
 =?us-ascii?Q?5xkdV2Jfw7k+vPuhX1TIEcMePr8iwwlzITPLIbyFpgNz8wXwZ11SNR4gklYu?=
 =?us-ascii?Q?MNeM4XQulatTSncnhPao/JZIy8+xCj6j/zTtAYZMLByWAuS1/D+IIneI3Qm3?=
 =?us-ascii?Q?etc7A544SF7uqpg4AGR4ss2CnuOMNJEgG8bmuuZEpwDME0rmW/Nd4nefVcIs?=
 =?us-ascii?Q?BYE3ZPgCPH23fIeHn/MRlWRR5fSGJ88nUunQcR7JPGGurTBhuXBNoAbYffSu?=
 =?us-ascii?Q?xoerXmVKxtnHIERI/MvcPCnRG6s2S6OW5109dSpZlGvyf/bgAVrfejEdHrAd?=
 =?us-ascii?Q?IWHqF2LjYPOzYKjvSYwpXgQI2PA0B5AQ777IkK9VnzSzq0ntgAs5Hagv2ZcY?=
 =?us-ascii?Q?08zRDMKlIw3uMWVA+PiZcnpCo5jJwvQHEU62XV9UQWb/EINquN0cA6fS3eR5?=
 =?us-ascii?Q?fd4Dl7IsnPgaYOGm0HNLuJjIhoIZ9WrXFhSX82ZSX9RReDLSGpm/EsAzDUXw?=
 =?us-ascii?Q?z6hz5Vkf8uXe+YUITHPQEgci9B2WxSvyRWD46YV8tBmxU4VI3GxDQizibeJN?=
 =?us-ascii?Q?KPC2zChSvXFk9fcPRPgfv1WbbyuJGWH44eFd/AgHEmNnE+7oVy+WosZYXO13?=
 =?us-ascii?Q?Z4PeQha9uGqMfK9lo0R16m1meNZKfZY80qHN/Ol8Eylj8Z2fEAwYg3Ef2aQR?=
 =?us-ascii?Q?PRJ8QXhV8kV5F0UXhJGVN3xYWg+ePCQ+CHll0wB5I7kiwYcecmn4+BSJHjZ4?=
 =?us-ascii?Q?EGXZfaYLPyw2A6UFOezRo2b9vZYzMdPwxx/VtOrMMTI5TRI2klk+cpr2FY4F?=
 =?us-ascii?Q?cVdZgmhTSJPNw/2wyEA5Rp5kbbK6A5eH2c692cFX5Sy0ysPYEZijFZCsLB0Q?=
 =?us-ascii?Q?HnxXeZe2ByCmizL/xArHC5V7mjBzCP3cvA+MI+VScc2Rq0QXyJtwuO1nGV1s?=
 =?us-ascii?Q?/HzDup5bK/NmJNRRKIQjc9nUMK2azMu6jkIhTJuHqvAd5pDSfYVHTawJxwtm?=
 =?us-ascii?Q?foo71+lZl18vTjOZCSHnfUihSTlBmngzPzQzLdWmYwEgZq5d9aTz0higYDIs?=
 =?us-ascii?Q?573thJaMJ++OtXR8ogwjNqP1xgYRBMtieGwcOQxEwCw7RE5h86ezktvRsiia?=
 =?us-ascii?Q?HyFZxVuKMasn9/Gmxy1jDLBkwhBYXI1KztTm5al7bQL2brAmYWIZv5q7KcKi?=
 =?us-ascii?Q?BnHd9OsJO0mvvuqqPNwqqBD8jamb6+szOb4QTswNEcOJgeRcqHtvsxEsrlEB?=
 =?us-ascii?Q?SX3cPgRnJAQdMT2EwjMXY3Y2eXkHmEJvCc6LiYSO3g/6DnDl+Vx5ZzoJXywb?=
 =?us-ascii?Q?Y0Rd4gGZKjN6P+CWYwtzK3FgSdSKMFHghRbHhEFoM3wwM/STXlYoBrhkw8fn?=
 =?us-ascii?Q?l/V2pVPvbhNCzbGQdYTtMn4kP+DKK4c9aIPLYWDY2HNWDrDi7k3S0ck++Kuv?=
 =?us-ascii?Q?RWnxSBf8AHOjWxAjY6Y0olE1BSldcPq9F3jqJKVLyiigPcDBLMUBzVRU2Fct?=
 =?us-ascii?Q?TBxmLjWr3ISlOn/AoBiSYVuqT7nRAT6DgUssCQ/t7AKwO9LA0qIMarog2r1Q?=
 =?us-ascii?Q?RgT+tUQGEDH3apmCCw+Ju+e+EHtt5MqE9EC6r1NuFPmkC+Ty/XV1YfxNgJOl?=
 =?us-ascii?Q?HGAvqMm0frTuFlwK+0GaopKUtUbmzXtXE/yGBt48l7BnhoK0s8sJSmaJT71b?=
 =?us-ascii?Q?XapxXYzxYA=3D=3D?=
X-Exchange-RoutingPolicyChecked: dBQPUd1WvEDAF/7+oxPybhONKUUqrVlWvDNSTJIL2Ph4L1yrRrFy1hbX2JkKOXtbPm5fECbj3JiYahUPNLrKL1qep2ohlUKodv5Z8VEo3I3+KIcHlEXfzb/o70ZgVVZVzINmoHB/gVyoumP+f/n4J4dA3cbJ2hscR0BUF3uVsexVXsuLDZYPhh+UvtYkAHdSJgXntOK2x/Z3A71oswtiOODIckLN+ajtpqi9+52iaClfqtGBdVhamRx+6p6SLM/MENKJKBtU6vupRKUdu8raAmRGkwyALjXdOrVwkyNRh7bEzKXghiQSBdKzmeceb9WmNMFCZTnMD6E03qHZbkje/Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 561d633c-9ad0-41e8-a29f-08df5af4b76f
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:45:20.7635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k/+EFMP+EDzIuodbXnjbNUpAY2z4GDsuAgFlVHjubyHmDnOVBshMZPJH8rw1Ri1/OaXHTDOt2YkUE/sKgYbGCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB422970
X-OriginatorOrg: intel.com

On Tue, Dec 15, 2026 at 11:30:04PM +0800, Xu Yilun wrote:
> On Tue, Dec 15, 2026 at 02:31:49AM -0800, Peter Fang wrote:
> > On Tue, Dec 15, 2026 at 05:19:35PM +0800, Xu Yilun wrote:
> > > > > 
> > > > > No, I'm not suggesting any TDX module change right now. I'm just asking
> > > > > the possibility of removing the session_id IDA management to reduce LOC,
> > > > > e.g.:
> > > > > 
> > > > > 	/* Explain why use hkid for session_id arg, if feasible */
> > > > > 	ret = tdx_quote_generate(&kvm_tdx->td, kvm_tdx->hkid, virt_to_page(report),
> > > > > 				 gq.report_size, quote_pages, gq.quote_buf_size,
> > > > > 				 &quote_size, &cmd->hw_error);
> > > > 
> > > > Oh I see. So how do you propose we map kvm_tdx->hkid to
> > > > [0, NUM_SESSIONS - 1]? The module doesn't always provide as many
> > > > sessions as the total number of available hkids. There can be more hkids
> > > > than the number of CPUs (the oversubscription case).
> > > 
> > > But from your description, we are not expected to play well with
> > > oversubscription, is it?
> > > 
> > > And from your latest reply:
> > > 
> > >  1. TDX supported sessions < num_pcpu		=> -EIO
> > >  2. TDX supported sessions == num_pcpu < num_vm	=> -EBUSY
> > > 
> > > Do we really have to make so many policies? I actually don't think
> > > userspace can understand what they mean. Can't it just be simple:
> > > 
> > >    TDX supported sessions < num_vm		=> failure
> > 
> > Hmm... I was under the impression that oversubscription cases don't have
> > to work well, but should not just fall over. But maybe this can be
> > improved later and I can just keep it simple.
> > 
> > But even if we go with "TDX supported sessions < num_vm => failure", how
> > would we map kvm_tdx->hkid to session ID?
> 
> I can think of something like:
> 
> int tdx_quote_generate(struct tdx_td *td, int hkid, ...)
> {
> 	u16 session_id = hkid - tdx_guest_keyid_start;
> 
> 	...
> }
> 
> mm.. this is far from good. If you don't like it let's put aside this
> HKID based approach, unless someone feels bad that KVM has to understand
> the quote session.

Yeah I tried different patterns there as well. Didn't find a good
identifier to use as the session ID. Thanks for the discussion!

> 
