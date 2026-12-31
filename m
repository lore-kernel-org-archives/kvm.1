Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798704360;
	b=QR1cIbiyUiX+SoPv+efuNZQiu72lqLuEp+lS2njezkfq0u4TRxqG/JGjTA6UdN+DKHUH
	 2LIzNll67kIB8gATG41SB4nbQ+qSObc9jBEWnviK9y05lIrkjU3DQy2710tgj5zX+950/
	 e99753GBLCaURrmGgI9/0LyXpdWNSFkBNWgxcH57R9Un40bYmUj4UbjqUjB+ZinOK0Pew
	 W4ts2pQk3qpOqa/6ib7/WeBTtITEgkNzsXgdKtc04EW8HWaxjqe1+3Yz+czKeyXGjbebX
	 lF0VC+Mk6AovNqK9sDt0uBAAMZd72555UlbziWuJXTDL8DUKR3uBX6hA3x98T4fRSew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704360;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Uq9Cf5asV3ioBB/0l0/P5f4WAZ8C1A4q2gJpp2k0sNU=;
	b=ePeTvVIwv5iXUoTfsC4HubfNYXjEBNLM8LCUChg62fzianQVbnUFhSNWd91NAnpwJXOI
	 3G9slqUkBmB0JvtD1hizGiBiCcFAX+uUxmpN2mayRpfLVmDqWjyhzV0bLh53bwx+h36tf
	 aAMEq6zbwlxYjCFAeVItGlPg8sSeoNoJKdySpUOLWf1P1HdYe7XuFRQKyA1THNtDGOUQg
	 gio5rroS2rLbHFQLsTV9KeMjfBVzAxstW7U544a2ITMjHmF5WEc5oUB0HnpJNDYtwQLLr
	 Yus7Sb14Tudf2r2EG+CmVMLfyTSnmMcUEwjTIfwwZjdl8y6Ga2XLpNNn636F2Z0mzUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u1exKNGJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.50
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011050.outbound.protection.outlook.com [40.93.194.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54D4606A31F;
	Thu, 31 Dec 2026 08:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u1exKNGJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aTBBA7Uep6DOvq8uRMNsJyZ1VcGIr9xQ2qFb73JcC5Md3gBjvGaCbu/eklvHRBQWfjA/iRCZ2nmF9E/3FnZebjR8D52pjGa7QWL8lKzBBioHYRdRnuV8GQUgG6rD2b7O8jDUX874oC8AjATZnD1LjGB0+wsfGS/D+WaPUlejaP2621lXmhdjHEXUquiXU5L2nnUYEx1YIaW25zbyMC/QuBgRk1ohk5C/R0NDunqlT0UPViGkhri4nZdNpIGKAl36/pzt/qbanedWrFxZwlKn2H1dLjEmTwpqm9zT6riezY5dHAUjy9t4Y+hZgFGyVMCUBr9D+G8ttkAOehMM1v6yKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uq9Cf5asV3ioBB/0l0/P5f4WAZ8C1A4q2gJpp2k0sNU=;
 b=h5sFEfySRFJeCpzbfL/XCSIQ/xUvwVplDAsnQrxbjGz36//LN4JqkqAr9w14grgkUyUopTTXe0j5aVjUdMkGZsuHt1Wz5S5tCvyE6UR3j/INkIV6AUxkxMcw64DrB7TdARMv73VjIN4ZlO0dpnGJL2sv5Q37zBgHtnCBOLVIyfuKy2+XJoZ/GnGcodW1ueo6FqZTHDVw9E2AUSNH4a2Gd3vNIQtOD9VSIytAZ+drVMrYK7UD+DR68zYbGVuqbwCPRvhM6S36vtYymNryeBDKoDZ6YDw1/q//W6Zl1l5QPJeIqqPAtAsj7WP/0CZcNGoz7DysWxd411iw2ElVq1i2kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uq9Cf5asV3ioBB/0l0/P5f4WAZ8C1A4q2gJpp2k0sNU=;
 b=u1exKNGJnvz2owrf7XoF4gKSXlT1XKu+nnzz1GeimvFj9kAPeYV83gJQJhUV3gXdcIwQSz4WgOFsYaEGCljw7Kt5I5kMxmqCDAWQdwzMZUqxJsapJO9djAYbx7F9V1+CONm6bDHqdRcEJ5ph9sjeic9rnhFfJGdswa3cCsRqMKo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH0PR12MB8150.namprd12.prod.outlook.com (2603:10b6:510:293::21)
 by SA1PR12MB6871.namprd12.prod.outlook.com (2603:10b6:806:25f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 08:05:55 +0000
Received: from PH0PR12MB8150.namprd12.prod.outlook.com
 ([fe80::ac8b:a9e9:c853:2e52]) by PH0PR12MB8150.namprd12.prod.outlook.com
 ([fe80::ac8b:a9e9:c853:2e52%6]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 08:05:55 +0000
Message-ID: <032b7ee8-83c7-4629-862b-8c664c7cba79@amd.com>
Date: Thu, 31 Dec 2026 13:35:37 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] KVM: x86: Re-evaluate pending NMIs when entering
 SMM
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>,
 seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 mlevitsk@redhat.com, yosry@kernel.org, jmattson@google.com,
 amirmohammadeftekhar@gmail.com
References: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
 <20261222114817.2449710-2-amirmohammad.eftekhar@cispa.de>
Content-Language: en-US
From: "Shukla, Santosh" <santosh.shukla@amd.com>
In-Reply-To: <20261222114817.2449710-2-amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0116.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d0::8) To PH0PR12MB8150.namprd12.prod.outlook.com
 (2603:10b6:510:293::21)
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
X-MS-TrafficTypeDiagnostic: PH0PR12MB8150:EE_|SA1PR12MB6871:EE_
X-MS-Office365-Filtering-Correlation-Id: 5176f370-26c5-4acf-b2af-08df6714e527
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|7416014|1800799024|56012099006|5023799004|11063799006|4143699003|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ujGhw3Pz2Lstt29Y3FkAeLbiI+7jOL5ZH/dqrTQQqLxCkylVGtbj/CdTTy8seRirfyYZJFeaPeOgcu0izvXkSgMbcc1GA6Qpa2i5p7CMA7g7IZgzjlLAN2BKKQ6uZCKPcyDjtq/URVAaHk3D4LFLKsn5QI0Lr2P4bt06FQq/1C/FV0RG7zm55zuIuNy1zcAYUQvplgA7YlMuK+jCAlcp6zODdVpGP8vDFbp58O4OQFB7ldTniSXqVmwxcTCCIqSHV2ihy7gtFIszn7Z1S/dCafgJpUansilpCrM7QOd12sJs3ASr3LZ1WxOkDYtVSA4jZknDBPA8HjBDdrFBt4BXfoO0reR0qIEKlts8EVmhJ+hvAPEAOV/vi8bZDz9FLnjwJMa0XoYUVFmd8An3IEnSDd677Z6lA60Ze65YYWUDIHiZL3sjCG6SIKynKpmK4wFF+CDfyA3qZImfsdAebkcyF7B3NPYShsQQHzjNJzijHzFDeMTWTma0mosv4J97aO9t2cCSrK4/ZGX0YcOVg+u5oqOaJuttIDjIVn6KElyTcj2QiK6RZ7v7AGykIWqoezIhHoDd05DDvT3snG39CCeAaeyHhZS8VzGrxdsp/uLCQzmXPdq+A9yoaSUujdgITcuva8WaGviRg8fZNAerB1xGm1IwwWdfWW5hkTV2wE3aDm8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB8150.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(7416014)(1800799024)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUl5UzBheEJKUlBxTmhtOG5mc1pyRGZPWk4wTGc4dk5kQnNXR3hjcHhBQ1BI?=
 =?utf-8?B?YzMwem1sUlJjSWV3aXFuY1BLaitxQlQyUGVaR1VmRnZOYVllMjBldkNpelRY?=
 =?utf-8?B?bDlvRWZoRVBvV3NkRU1TaExWZUF0Rlp1M2p0R3VGOXNMZ2ZmKzlzdWdBM2p6?=
 =?utf-8?B?ckI2SXQvUE8vV0hPa05EM3JHWjRPMitBdzl6Sm1Mc1pZdE5CSGZvdkNLTEdY?=
 =?utf-8?B?Nng4RzVwZzR1bXdjODd5K1ZnSVJIM2MydHRKRUU4bk1xaXhnTkNOVUpRdXIv?=
 =?utf-8?B?Y2dOOC9KVVhOTUgxTHI5SkcyaWNqUVBlNVpBbTVhTzJiRDdkbjJRS0pvak8r?=
 =?utf-8?B?RXphUmtCL0FIcGczYk1jbHIvTVZydU1vbUJuOFBDWFZ3RC93RlJLbjhNVGtG?=
 =?utf-8?B?S2tKY2FPWFhHQmRvNlVRang5MnVHbkMrdGdIUVJzSHpkWFlvcDB2aStYWEdF?=
 =?utf-8?B?ZmZwc3Y2YW9VNUxlNkpUaWNuME1VWUhqWUtCZ1pmMkpEZ1VxTHZ5NGc1T25w?=
 =?utf-8?B?Y0ROS0p2a2o2dnZ6ZDJLMGdsWUlNV2lkc3loa0xUZ1ZiYkhwZVZwNFZaRFdC?=
 =?utf-8?B?TkM1c1dxTkFlQWhEd0xITC9CcTZVdCtvd2RRL044SG5DRG53dGUyNllRY1R0?=
 =?utf-8?B?ZGJ1eDgxQzlReGJUMy9ReDAyQmNmaHBIZE1zdGU5TjNvNkVnQ1dYN2cwNnZz?=
 =?utf-8?B?cllndEVZRDlZVEFHTXZubnl0KzRYRS9HdFhzampQcjFxUGJoNE4xNHc3WnNG?=
 =?utf-8?B?U2NSaTZnZEVSQmhud0owTzljZWJDN1lFcDRRVnZuUmZFMXVZMmt2UEs1cmtw?=
 =?utf-8?B?QTZrRnZWTndzblZmaFk0dllUN2M5S2xzVGxFSWoySmpVRWVjYWJQZFdPNHhH?=
 =?utf-8?B?SGNVT3R0bU9DSlM1Z05NL1BvNGtPN2FBK3lESDFIZjByMkhHS1EvMlBxUCtG?=
 =?utf-8?B?WFZGNExnQ0FlMThlSkJMbnJUR0poQTUzSWs2WUFpMW9rdkIrTE4vUnVkbFMr?=
 =?utf-8?B?NHJRNXYvNEtKTG9wSXNBY3JnRGhJSG8zZHdyYmtpTGoyRWRjSVlyVGZKeWd0?=
 =?utf-8?B?Y2RFNnpzaXdBQVJDeEI0dDZORy9ZR2o5T0tLL1hCV3JRMUp3b1dSNjBXSEFN?=
 =?utf-8?B?UGI4RzhFRldQQmZXMnJWaUdTYnlIcXVrcFlDdFcxZ1REdks4N2hhZmZ3em5T?=
 =?utf-8?B?WHE4UTJCQU9MV1lxSmpIb251VXJVTXVzSDY4VytqN2htajczMWplelpnZzJu?=
 =?utf-8?B?TjByREJnVjRhTWdwRU03VEttNkxjcVhndyt6UE9HQ0svbmFBZ1hEb2d0ZHFS?=
 =?utf-8?B?RXkrelM0Snh1cVhxbDUxMlFzbTFCTHNYRU1zMTB1d1pZazVSbEwzenNKckRL?=
 =?utf-8?B?eFVPeHRlOG9UTkxOY2lDaVMxZ3Zua0FndjlnQUxtZWNQMVRLOHhhcHVSMEVq?=
 =?utf-8?B?aXR3TkpocmVLVzNlRWtiOUdpTUdEaGI1ZVdHVThRUnRjSHphZzR2VHVWNWZy?=
 =?utf-8?B?aXJFbVJWRllIZm52akZocHRsWm0wQm9BemZVOXZHWVpDeGV0Uk9GbkJYSzd5?=
 =?utf-8?B?cDBEaVZZUTRYdDBlbm41Z1FEYlJSTjh6UWszdFg5aWIxZnZ3b2pSdGlJdGZL?=
 =?utf-8?B?VmplTENxQjRwazdjOS9oeHF1KzBWdVEvaGFqTzdJUkVYbjFsbkxqSXd0bkJj?=
 =?utf-8?B?d3JCK0llalRHa3ByQnFOdXJvMFM0T3FFMUpibTRYVEtvTDh4U08rWndHZWw3?=
 =?utf-8?B?b0d4NVN1TXNzcU1nS2NaeXBtQU5ZQTNoSFNGUjd5VkN6bE43ZU1VOVIreXJx?=
 =?utf-8?B?b0Z3Uy9xOWZxYzRoZUVwNXZobjB1NCtOb0FZVHNjTkdUbHR2cGN5Z20yaVdi?=
 =?utf-8?B?YnFJQ0V4Q0VwUlQzaDhMTlhUaXFUL1VoMFpKaU5YRTJ1d2xqdFlFRVlMaEti?=
 =?utf-8?B?YWtQRnd2TWVjMEJGaFdybFV6WXhxYzVZcFFBTWVraUE2VmxHelhlNkZqeENM?=
 =?utf-8?B?K2ptN1lGcXFjcFRhZitCOWNFbkhSZnRxUkp4dHNPbm9MV1JoNDhsQUpaL2Nz?=
 =?utf-8?B?cWdNYkxsZFVaUXVkWDRzbDJ1ZE1rMEZONUpWL3R4cW12a1lJSllpQ2J5aGgw?=
 =?utf-8?B?WUxqcTZyaFl4cTJubmU2dWt5LzJuVjJrdDEvakNKOU9QS1pCME5iVzlQYXhm?=
 =?utf-8?B?OUJhek1TOW9sZTRsS3RQK1Y0Zlp3ZFFUQ0ZZdmhWakI4OWdZcVg3QXVqQjkv?=
 =?utf-8?B?UU8yL2JNcGZLek5ndTVFSlZiTHZjN3RHKzdpQ3hOZm5vUHZVeGpxN3FMVVJP?=
 =?utf-8?B?cWREWks1c091eWg5T1NLd01hS2RkOHVLdGg0UTdPaVl5VXpNYUJkZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5176f370-26c5-4acf-b2af-08df6714e527
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB8150.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 08:05:55.5271
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XlhhiyVAXPUb/pA1toYnp5nDbLOFC1Nsbo6LkJwRunt5+xE99zFyzCKSw1qbX05MJZp+Us4JIdviSpcQ7IOY6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6871

Hi Amirmohammad,

Thanks for v2. Calling process_nmi() directly is cleaner than the
KVM_REQ_NMI in v1, and it avoids the stale request the bot pointed out.

On 12/22/2026 5:18 PM, Amirmohammad Eftekhar wrote:
> KVM allows two NMIs to be pending while NMIs aren't blocked.  With vNMI,
> one of them sits in V_NMI_PENDING and the other in
> vcpu->arch.nmi_pending.  If an SMI is pending at the same time it gets
> injected first, and enter_smm() blocks NMIs while both are still
> pending.  On the next pass KVM can't move the software NMI into
> V_NMI_PENDING, so it requests an NMI window with NMIs blocked and hits
> the WARN in svm_enable_nmi_window().  After RSM the guest takes both
> NMIs, even though only one can stay pending while NMIs are blocked.
> 
> A guest can get there with an SMI IPI and two NMI IPIs to a halted vCPU,
> and userspace with KVM_NMI and KVM_SMI.
> 
> process_nmi() already limits pending NMIs to what the blocking state
> allows, including a pending vNMI.  Call it right after SMM entry.  Don't
> raise KVM_REQ_NMI instead: the request would stay pending if KVM_RUN
> returned to userspace before the next VM-Enter, and a stale KVM_REQ_NMI
> keeps vcpu_block() from blocking.
> 
> Fixes: fa4c027a7956 ("KVM: x86: Add support for SVM's Virtual NMI")
> Cc: stable@vger.kernel.org
> Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
> ---
>  arch/x86/kvm/x86.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 8633f92d4d64..b7fe767263d7 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -7768,6 +7768,15 @@ static int kvm_check_and_inject_events(struct kvm_vcpu *vcpu,
>  			vcpu->arch.smi_pending = false;
>  			++vcpu->arch.smi_count;
>  			enter_smm(vcpu);
> +
> +			/*
> +			 * SMM entry blocks NMIs.  KVM allows two NMIs to be
> +			 * pending while NMIs are unblocked, e.g. one in hardware
> +			 * via vNMI and one in software, so trim them to what the
> +			 * new blocking state allows; otherwise KVM would request
> +			 * an NMI window with NMIs blocked.
> +			 */
> +			process_nmi(vcpu);
>  			can_inject = false;

I went through the cases by reading the code. I have not run them.
- vNMI on, two NMIs pending: get_nmi_mask() is true after enter_smm(),
  so the limit is 1, and the V_NMI_PENDING adjustment brings the
  software count to 0. The extra NMI is dropped and the one in
  hardware stays pending.
- vNMI off: nmi_pending goes from 2 to 1, and that NMI is delivered
  after RSM.
- SMI taken in L2: svm_enter_smm() calls nested_svm_simple_vmexit()
  before kvm_smm_changed(), so is_guest_mode() is false when
  process_nmi() runs and vmcb01 is the one that counts.

One possible gap, which the patch does not touch: KVM_SET_VCPU_EVENTS
with nmi.masked=1 but without KVM_VCPUEVENT_VALID_NMI_PENDING. If
V_NMI_PENDING and nmi_pending are already set, that leaves the vCPU
masked with both NMIs still pending, and nothing re-runs process_nmi()
before the next VM-Enter. Is that reachable from a sane VMM, or is
userspace expected to keep these fields consistent? I have not
reproduced it.

Thanks!,
Santosh
>  		} else
>  			kvm_x86_call(enable_smi_window)(vcpu);

