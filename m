Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796428272;
	b=uWDpsMhxapa8Fg8ZVRKOSrYUDDowrkQJ/Lstk90r9EKitCCZ2DAVnVlxrRai/lwq5z17
	 OpGhVv9jaM+wc9Vx9zTC6Ia1TzlddZkURm7/jy08eE+8p2qKLe3mUnfsG7AfwqAGPyRcp
	 x6gtYYLHcY4pEPg4WqzyhiuHaPU6awrIs5Ef7xgEjRBC+OQY6kx/2UovDbt7U4Sx16HM2
	 aV2cbvIuehpOHO9gkUfZxMagwHTc1V4ceLFCoESUmmgIS0LCGG7r8LpuYCf7dOcvjMj+7
	 nUFSGEeZ1nlE21bIWrbJCzBgIFE32GzTIdctyZpWXZRbqaNZjNNUoXjWcemkJonsuhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428272;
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
	bh=Xs7s2KTraqcngk+A9FHGyYxA7gKdN9nIWSo4oip80JU=;
	b=Y35o/jnvlND89+W8i3uE3ruLf+b9D7iClBpUenlNMDYGuJ3rX1e3KRL0tx4Gc0usKbFD
	 +PJ9vxkGn8uyqKcK6Rog1AQbgs2twy1kzAu6S4z+leEtqcBprL+LaLwJScZDOi497fmzW
	 WIeBni3Z2chnhzezi2Gwjvf1Vvp6OVGOU59Egc/2NZjO3anmUpGBCOsS6kUPRMqrF8WqT
	 o0Q/B0YEinBwMihiuWlRp8tDUlM8l2ygBNIPgx6Rw1BWIfyyzJHxGRol4Qia+XZfljlmV
	 HEdwslD+X349u9ekTAFzKHuVarKj22OQMFrsdXR0ZOO0x0J2Hpx8Qvwzn0Zhc3BLk+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H8heymrT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.0
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011000.outbound.protection.outlook.com [52.101.52.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1121B606A322;
	Fri,  4 Dec 2026 23:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1121B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H8heymrT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wt98kvmGRtZ04ePb/36gyguFcDgsxy5RXj14xRkEbk18XNhAMY18v3ZMEEh8ocB2G0YMbQi6Vfb+jr4oHFKCqMV6VjOELgIa5KqKttriCNaRs411qssVRiN0WKBa5n4UHGDB5HBZuuKk3OmLeNyAU/I5CtsRsgsONYeEO8x9rVzjiuzIg4WnhvzHTwi+CGNkHKPFIruV29uVlxXfc8dyQS7sJdUpv7XF0C1ZDD+93JXXLf0d92vWayM10vKkjjAKrMdeyExMTPFqAZPImrU8ULRwUcm1JXD8nBLRxuEgV/0y/ozpPcr38TKUr3kXnX6+VruA/BwyzlFU5UjAbf2hxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xs7s2KTraqcngk+A9FHGyYxA7gKdN9nIWSo4oip80JU=;
 b=ot6hn+pDtfjlUHSmhq31Ght0qOnSOVKESRSTE4KP+nLnLCijlX5B4dMfahecIkAYKsAf8D49SmLPQSvCr51NfhcMra2XWqhxoCMemB2h1NiA87/f7BWh2BsQnyRYWN1E6pc0A4gbqMSXAtt4OlUdFOcM5mEY4TwXkxYFAILzPz3PghpoN686BJMrm2XNzoQ4wqBUgCDpACiDen2RfKxsglCn6I2xxrtPGcCzAIwIc2HT95bgaf9hrKNH0TuzskfncHJYzpssJHOhi//kDzacQ7WWXZRE1bAUv0z1LLAa+KXM6lAfhzSzWYiP8dtPU5ESN1MvwMmrquCOKdMHzXX4Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xs7s2KTraqcngk+A9FHGyYxA7gKdN9nIWSo4oip80JU=;
 b=H8heymrTnfruFJaBhbunGRa75MHwtBsnhbn1Mo8AEDZGvL7Q2n1mjheToUauN28ldSbQaaTW5VCd+rM/A8hUg1EPzKbdfiBcuVCYZ8v91duMWAW66wiB7Bf88MYWoEjJV0boz34stzh/h1r2QdtVMUcI2lZF3NTfzajkOWU812+i/wSrciNbke2iQMx/ICxrVlS1xs8OQAI8Ks5ZI4DHvMiYWZ1wPX4VbmNeopsA4KA1tiwZUAQ1KpWIgZemhXxZXhIT/MGbcW/FnSfD37xbBtCezBtZw434KEcJebvttO+LNkXEDSig59gecPa0OQDLqm+8sKgROwudJtS7b5TCrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY5PR12MB6550.namprd12.prod.outlook.com
 (2603:10b6:930:42::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 23:51:07 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 23:51:07 +0000
Date: Fri, 4 Dec 2026 19:51:05 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"Hunter, Adrian" <adrian.hunter@intel.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"seanjc@google.com" <seanjc@google.com>,
	"pbonzini@redhat.com" <pbonzini@redhat.com>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"Fang, Peter" <peter.fang@intel.com>,
	"Gao, Chao" <chao.gao@intel.com>,
	"tony.lindgren@linux.intel.com" <tony.lindgren@linux.intel.com>,
	"Mehta, Sohil" <sohil.mehta@intel.com>,
	"bp@alien8.de" <bp@alien8.de>,
	"Maloor, Kishen" <kishen.maloor@intel.com>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>,
	"x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v3 0/8] Enable DICE-based TDX quoting
Message-ID: <20261204235105.GI1691862@nvidia.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204184007.GF1691862@nvidia.com>
 <e289c7d89ddd45a267e83bf2212c22aadf98a9d7.camel@intel.com>
 <20261204185006.GH1691862@nvidia.com>
 <ea6e38329928876e0c2d7a78991a8d4f69431ad8.camel@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ea6e38329928876e0c2d7a78991a8d4f69431ad8.camel@intel.com>
X-ClientProxiedBy: SJ0PR05CA0116.namprd05.prod.outlook.com
 (2603:10b6:a03:334::31) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY5PR12MB6550:EE_
X-MS-Office365-Filtering-Correlation-Id: f5a0ce37-362e-4f63-1380-08df52617747
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|261021121427099003|261021123027099003|10067099003|261028144727099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|56012099006|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	iyXstEqzMctL3SEto2dZ+9Qs4nVKLpev+uMKQiJuMXoCaY2nr4GDaFu/5oe0/87TW+AwGWce/Y1HKPdvMS3EP2lUSewSRDTSCsHPJf24XdSVqTeoHmLZmwA1BnjlrLCZ/4NMkKaGCLvdCZUJ4mYhBPVrOmq+zMwxET25GGzn0tc6VNQrnVg05xP5aHTTnzhvr/DNVO0dTGPSu+WvsVS1GlP70Oxb8Nix9vfg8IyTwJOkdkAFPPxe/o30X/CnoOGGFDWPRgtQDZjAGoEWKgFGRqmeW2FZn026AyJd24BqmY7NuTKkJCv9vbhQAJa1NPGSjZBj+VmB5/vRmh8fv5KqloJfghbcPmSB/THixExnXoSlrYvYN21nCv53lmtJGX0dCMq1V0XSkPe0oyy3MvcYUMv3aLkYuJ/9VVuWWwHC1DstEFQQIX3u6cBhZaNJEOmAWfs9BA3qYm9HRZj/3MqBj6hd3fmjaCmJjPPtIbxPwNYUrnUhkZPSVw5huZbQ2XjKCXGz25o0W/JMNTl5LWviPV6P3iFlB8QagJk5Qxem9B+KBXMKTDNiNTdMqNq2sd5c9DnbwrUu26LeRH/gPNGqxTU+/kSAd+8iTpaYGAtMxa7MPIqZa6eJOHOX1vDdhqPZjMzJZQON5rChXwOTtan5Mj9lLyKp1OLxiS34VsNgdUE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(56012099006)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Vf4p7+W/LRPpPzk7bbAdXde/oyVxL84aOc2Us3EDUq4iAQk+fK3N4vCqHpfd?=
 =?us-ascii?Q?uZpceopJVduW/jaIENRFCY+JaADTKRkp8rzhI7womKn/asTU+NlfBGz9RAe5?=
 =?us-ascii?Q?zADUcibHvMmdR7q5LxExkbM8oxA0DvvwKM/V6g+KEDT1yh8X0IxClv0f0BfV?=
 =?us-ascii?Q?yO6ALpGntdqzFX0A1RfCtKIQHEydPVNlw55J/83taokwb8mZDc1vGDgEuE/f?=
 =?us-ascii?Q?YblHORO6NWQFy9VdIC6XmDtsJmCdZ6WLpzOpvoX2nHKTNO2/reZypX5tBqN8?=
 =?us-ascii?Q?1Te/M/Sw4E1Ewt2uJ52PK8T0SQNTAMsn/01qqiFmOQ0VTHno23wvUoXAdG3k?=
 =?us-ascii?Q?brVo7Vk4IolanxNXYRBVK45+uAhc92kVte9gJfGPN7tbivR7Ult3e9X7YisL?=
 =?us-ascii?Q?3z95swqUY6HbOXKZNIF8QCMFUqMhKuEnfBTJRP1W86SA1B0rvIPYZYbr1gEp?=
 =?us-ascii?Q?+mv4NSsohpxIaknAS+W/OFWFNjZVPSgCvEP57fRTxEBhf9OX+T3Kekk07tO2?=
 =?us-ascii?Q?1l69Glt3eRbVA0REzpi3V7+ygkz0JZuzOpqeWphSYJx5dxA3BOCz3O9tflV6?=
 =?us-ascii?Q?lFDEcnmK/GETpQRMJ08xnKzbk2FMu3BhUnz5iPzhoHo3gM0S22zjvWgoDOs8?=
 =?us-ascii?Q?ktMfo0AsX/tpWE0EhgVGgey+6FP/bomO7ngGr1MRSSH6EwClm7KJY8mvBz6n?=
 =?us-ascii?Q?3CkcrsMd2AIVC/IOvcjFUbHY/Z4BNx5Jk/i7QXLBmllfYcHUYTyZ53xtkBAa?=
 =?us-ascii?Q?sZCurrteBs1SkjdbVSiyjd3CZhwWFPIbJTKiKNzRhljT3GPxy9w6ANsk22ay?=
 =?us-ascii?Q?S16TYao/pZL5cXHd5ek3tqu1sqS3FXZoOVOByGLF5XXdSwQ96HBZn6VOAUtv?=
 =?us-ascii?Q?cqO3z2NH0A5ZFzZUHWsc4Ibfd6kbpb4TUAzLlnwBRZETjFJiL3GkGz4jX9Xy?=
 =?us-ascii?Q?On4DyFJJ9fMXO6onOfXZaorpPM3aDTPzDiLzIoTRx+vcuAvax8uLJSGUZquY?=
 =?us-ascii?Q?j9zNDdadGPLA4OycZhB4WWU9CnEEgNGR0k9t6Ugm2SpOEm986o94r437Pg9W?=
 =?us-ascii?Q?+6xZcdJNBK8EbgTZKQOQfm6cqMt//vV8Uy3OQxlmqiJ4MmwyXY+iVvOnG9/b?=
 =?us-ascii?Q?wxoWWPHL+Zf6HRV6At3PH3W369H0WoeVrKpuBlrQFM683Gh54z7JN12iDdDC?=
 =?us-ascii?Q?WvCjRRROPdgpxd1Xohloh1hSoOAnAecb3+yp+yuoNprLgB2OrT1vhOJB6Ac2?=
 =?us-ascii?Q?JFt4NFLGC9yb4WyY+/yp3mpbSGm+cLmSctMKvAecxIHRfRYC+QL4YG6/e3+t?=
 =?us-ascii?Q?pzDhnJrPtWZpDkRPkvEwY9YQcRoPaZnUGLulUdw/p28KFCVS8gHQVwdPicRe?=
 =?us-ascii?Q?TEu90INC9LvAht+qVtaZSFgG/Xp/LOFFUIQ26U3J2b8OMjz51bYOoWl3IlSK?=
 =?us-ascii?Q?PnRAUN5vxxrrss1u/u5G8gVRe+X8RkhguorVCyPgw/2MoIW5VI1i8fBgxZES?=
 =?us-ascii?Q?PxgL0Bg2U3/+pqKhRmgOpUiixbDhhKEU7eiHIdnR7URsrTbPSSzwuQ6RdPtx?=
 =?us-ascii?Q?uCPzmTgGK12csFa35h4izPZv4pz5N7/S5UBF9RJeGcsyS34boAn89T8yfr/R?=
 =?us-ascii?Q?3qkH2KYv5WWynOFJcuREEY6unv/hVUp1DJT9KBTmgv8/BNXg3sjMBHQtMKPJ?=
 =?us-ascii?Q?TeL47xlfavTEP8j7brCNr4zdWg5GZi1IpS6fGI28Ww5oRxq/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5a0ce37-362e-4f63-1380-08df52617747
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 23:51:07.7477
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TO4KYhW8/gVOv5Rqiy+Az5vw3mHG7bYDsqlxMG5ubG1swuu0ExtopH/ye2nUB2X/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6550

> > Well this entire 8 part series, a related VMM series to N VMMs, and a
> > VMM/host API to carry it.
> > 
> > Vs.. None of that, like everyone else.
> > 
> > Naively the guest can call into TDX module just fine, so it is worth
> > explaining why all this is needed, at least a little bit.
> 
> There is a lot of history on this already, as Peter linked. Here was an earlier
> writeup on that direction that might be a good jumping off point:
> https://lore.kernel.org/kvm/24a751d16ba0dc37aa7774df5739f39734cf9aca.camel@intel.com/

Ugh yikes, so lots of messy things in TDX design :\

> SNP obviously has a much different model on the platform. I guess you are
> thinking about ARM? TBH I don't know how their attestation works. If it is
> different it would be useful to know why.

RMM in general allows the guest to be interrupted at any time, and
when the guest calls for any operation via a RSI that operation runs
in a vCPU context and it too can be interrupted. So the RMM has the
ability to suspend itself and return to kvm to process the interrupt
in the middle of its signature operation without causing any issues.

So never get the mess the above thread is exploring, there is no need
for dedicated context slots, it just rides on the existing vCPU
context.

I wonder how the nonce is securely transfered from the guest to the
TDX module? I suppose it must get loaded into per-vm private memory
and then read out when the host works on the signing...

Jason
