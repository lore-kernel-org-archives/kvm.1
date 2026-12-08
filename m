Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748441;
	b=11x2C6lEDdREi7D6s5gS4i7AQsftAZ3cE2XykWUWGGBKNHSoS/JKPwEuj+VjftYijrTN
	 hxvH1DjlKA1KQOV0uCufosXefDvb3wGfr14ua9NfKf6RmO0kmlzeQA5HU8LXPRYkEKjcN
	 3uHYsQU1ZDDy/MJU5LQ2Iow7Hawq2TQZlVngouT/0cjTRxFPbaqyFyc+8S8b/h/RSlifx
	 YR0K+yILuSQJPPHkmgUl5unfbPJWsZjfj/nm3nncHpkBF6NvaJ8KGSqAwrNlrKaIc1C6J
	 ApKjSnCx4mtQSwLkUGModkUkNxxL3qLnHzyI7rCTnI9nXN/08/5cjh+Fk7iRC2EKssA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748441;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=09y7QTNFcuw9PAhPxpYD5Zk1cz4amj2ch5ntX2riLMs=;
	b=zPcNbhNaE1FN8XKJ21ZT4Nf2sHMmG+W0+o1VuAPqiPcU+AiazTsCi08h8BzqQGLwxLvr
	 oczER8k7Zav3sXuT5UbVh/07tpWhUPPOFw5J7UsQrwKrH5gU8BKmucIqjSSL/OznDV9fV
	 iQpgc7PCRzr2F9Tr7H4lyogszwQsZOcYSCQurSnaPV9S6unKDLW9EATzoQ7TY40BoTQal
	 8a2iX8naJiNLXKGzvoEvX/hagjMLjRVbqMPKWk49RwHY4FA8jv9NLFgXcJj17XU+lVgTw
	 Mmd38gM3IwsZF9zGXN335eWNnFCknz0keOGGflkuUDWUNg8GXSPxUlyppBpJTcjsoCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FI22rMT+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.3
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010003.outbound.protection.outlook.com [52.101.46.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F2E606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 16:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FI22rMT+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=usgyUeoQPjXIXTEz/VoEDCpkRyqv+iRN3gKmzhdz/Bs+WeiPB1RmCX2EA9B9SrU697+Rhb9vGqwsDOTCwb6JriwbO1igCAKcnrLK6TxdWhIVs1RRYSw4EbLis3OUHtSXliyu77U7jnht82pNLRk8z+SNZqqN+iTAR6wiAfZkMPPgP0TJFriJrL0bKim5B4SZgGSYUq7qCnikvpCoDhpLh7uKrcjhp7cOc1G/asQbTkAeFwvqA4SF9/Y5t3/xYOT/T9xQF8MUhJPkx6mv6DysvW+/CV57IEHJD37cp4cpS3LSEvgDML/Z4PDSR0Qu4LqDfvDbNuut1BuM3PDud4HkwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=09y7QTNFcuw9PAhPxpYD5Zk1cz4amj2ch5ntX2riLMs=;
 b=vuwcH/fRph/iDbRgdaJF5GlDeQD5L4n8axx+e5ca/Cb7/AmUJjiFKHPYQUHNvEfIrAcUSUM2ZAB4RVkGnWb5vKV8yMkKxHal9VGyMSzHJrvPnATNAQf1WafR6BwdAIK97jDU42O0SVWqgOlT4d9SGA8f7t/hrIZ+Z8+wsFlWUs8YDhn64BGOJuYjEBSJ9D+uCvBE7rC++67+mxwYW4of0sFtfqTu0yJaqXuRSMKrNlK9RUjT8xwNWlctGUQg5kMHw64pgxdTrqZad470KJZsvKlPFAM/bAaGHPTBeErUodFW/+6r9jNWvtxmvXb0vb6/a1M6HGn/C21D8e9w99ILvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=09y7QTNFcuw9PAhPxpYD5Zk1cz4amj2ch5ntX2riLMs=;
 b=FI22rMT+8DMuOSNYLTNYcXDDe25bfF8oL/UgBLgYpxN3rIGmX8jziBgbmALGXThNrsjziQB4WsQeGlxfiVKvubav/xmBatiCl8tNNhqLkAVWYsG3r7MxiyUB63ycQt17MQ09hPCRVeW47CF+8dEmej/UcjPVO7vSJpiqtW5X+Ck=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5310.namprd12.prod.outlook.com (2603:10b6:5:39e::10)
 by PH7PR12MB5927.namprd12.prod.outlook.com (2603:10b6:510:1da::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:47:15 +0000
Received: from DM4PR12MB5310.namprd12.prod.outlook.com
 ([fe80::1bf0:6a94:a990:14f5]) by DM4PR12MB5310.namprd12.prod.outlook.com
 ([fe80::1bf0:6a94:a990:14f5%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:47:15 +0000
Message-ID: <9795b50a-a58e-429e-86bd-74db7cc2d75f@amd.com>
Date: Tue, 8 Dec 2026 11:47:14 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [Patch v6 3/3] KVM: SVM: Add host support for Enhanced SMT
 Protection
To: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
References: <cover.1796503783.git.prsampat@amd.com>
 <faf50c7c33e58394b725c5528961dae8335c9536.1796503783.git.prsampat@amd.com>
 <sashiko-outbox-251974@kernel.org>
Content-Language: en-US
From: "Pratik R. Sampat" <prsampat@amd.com>
In-Reply-To: <sashiko-outbox-251974@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH5P220CA0003.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:1ef::21) To DM4PR12MB5310.namprd12.prod.outlook.com
 (2603:10b6:5:39e::10)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5310:EE_|PH7PR12MB5927:EE_
X-MS-Office365-Filtering-Correlation-Id: 669e95c3-7120-4288-e929-08df554aea48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1O/VQiubFCveC7hQgX9HrUg8oQCjXkrkQTu3AKePb7V+oegU03PFkIoHMydzuFZosJIxXiKlOjsuYTAIV+lUIqOGilktvU+BeMPJXoEUjtwJlGU7XfchpeGJw81GwqNFgxq9I1ttB7yj9Q+xLG2/xMByBExlsQULR/k1jav0lNINa+LfnjP4XiwBiG6KdL3snt0NUwq9z+qIoHcgpGPiY1nA2qIXLm7dt2Xv7Aa4uAmO6KnePwcfcVhJcCpKinbA4OhIAAvStWFSWNhu2UdVgFnQ9DwpmH1H5TcDdgRFBd12KeR9u87+2exxEkQ869NFDPSOPAQtn483dfl+2BGz+GVMOcALfmx3mlspp3TIiZrmkbpgtUdw1hrQ3AoAkEAV1PYLQA413FY+dID6A1SaOoGMskeK72nTFDVmwLVwni1VSPWaAf3uwj/FG5ISM56mZkIxaLGI9Jyag5zDFIIkBWDwtN6/YxrqdO0/dpvRnqxrlRBmqHAGxoUpwgJcDr5JxklHDCZ23iR35obAz8+XnDPQRi/PTlT7sZaH81eiIxKlWiBCa7qgs0WRBPRnhTr73eyQp2jPp9kM8xVI81cmVZr2yY65AwO3JoWW8aaV6+SObIVA+xX//nEIhx/eH1mEj7idCfwDHBho2wWXsf0mwoDBvUOFy12K07iKdkemGvM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5310.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDlUdjhQVnRvR0VIMDFxKzNWa3FVU3VBcW5zS1VrZ3g0WFVHYlJSenJUTDRv?=
 =?utf-8?B?bGRlTFcxWTkveTU4dEFOaWFsdStRMUd1ZVhtaE8xZmtBbHFRYm1JdEpkRCtl?=
 =?utf-8?B?aDV6d09RWDM4OTZsOUx5SEFhdUd2SVh6K0JkL1I0SUlZcnludUpNOTFQeThz?=
 =?utf-8?B?QXR1NEppZU1za1ZrWFRHendPb3NRb0lXRDUvVlBOOE56aU90MktVUXdxZDBi?=
 =?utf-8?B?ancwc29xR2lMZ25xcjAwQUpPV3UzTHdsRWJkOTE5ZlJObEt4SWpjWDR0T0ox?=
 =?utf-8?B?SktkTFVWeHhXcXpaOFZEaU03Y2dQd00zVmtKQ2tSd0w1eGtwcHFaSE5NK25L?=
 =?utf-8?B?dTJWSzR6TUcvaXFXNnZwUWtjVTRkTDFTNnc0OXhYdkFQS0hCK1A0OGR0cFNs?=
 =?utf-8?B?VEhlcXRyYUdwSC9pZTZFcU4vV0ZQYXNqOEk5bWYxSktuZ1pvR0VleFJSNjl3?=
 =?utf-8?B?d2wxT0VNNW82MDBReDhPR1JvZXIrN0daMzcrSWVVU3dxWTM3UVJCcEpVQVpV?=
 =?utf-8?B?WUJKTnkveXMyN21pWHhXY0tzZWYwQWJ3a3c4eE1PeVI5VEFFT2VMREc3U1Vm?=
 =?utf-8?B?N1R0YXNmaVA3enVBbGpyS01OZk5YYlRGZ0R2cFVTSVNMblE2Q3pPaERZL2Mv?=
 =?utf-8?B?V0IrRCtQclZ0OFZ3dWlQYnhCWHNaUnpWU3ZYeXVUUzhGdUN1cVV2WmV5eTQv?=
 =?utf-8?B?M0I4TnNyMk1XdWp3ZUdWMFp0TDRrNzN0eHFiL3h3UTlVeVY0YUpJUDYwdDNI?=
 =?utf-8?B?clN6ZEcxdG5PaTZaS1FYMTNrUnBQbjM0YU1SaitBc2xMN3lWZjN4THgvMDl2?=
 =?utf-8?B?THV1RDJodE1BUzl5NEYyNjQ5YzNhMEZpa285TjJzeFNlbHdaclFMckVjVjlF?=
 =?utf-8?B?WEU1UlRHSkJqRDV2eFBBT3NUb2ZDL3pJTzgyVm9QclVvR2tKQ3dMaWt1aFc2?=
 =?utf-8?B?TlpjQXRsQ2lkRG5rU1RySXQzTFY1N1hTMytXQ2poQVZYdEgxVHdVemc0eS9Q?=
 =?utf-8?B?MTBzRkpiWWJ5QTlGN1hDY0RNYmtmYlVzaG5MSXFCdDRzTWkzaE9vZEFVcDRz?=
 =?utf-8?B?UmxpUXAvZUdjWnZTdzRiWmxiL04vMjhuN2tlTS9abXpnaFhvbFhzU3kwVFVs?=
 =?utf-8?B?UTJkRmo1S2MrMUk1TkpwRkJ0Q1J3R2Q0SFZMaDB4SGVvS0RHLzdIdTlOVkdy?=
 =?utf-8?B?OVR2QitOcFlIMktsUVZQVStjeUR1aEY1MnR5LzRjVWRwRU9wMXl2dmE4OGJS?=
 =?utf-8?B?QzNUZSs4c1FKQzhvM0l4eXJHUUtpQ01RRWNzUVhjK0thanNSSW0vSnhteUVV?=
 =?utf-8?B?R3A0SzBRTjQvTmNoSXZ5RGpIZ1RPbTVvR2RoSzhXSE5FREtOUVJBRnU3cklt?=
 =?utf-8?B?T0F5aElVdzNWUkxYYm4zbkxQdi9uQXFjVW80MkxyOC9ob1F1TElxZmZSVU04?=
 =?utf-8?B?bW8zVllORjV3S3FIazRJK0hubGYvWWF0V0FMYmhPRE12VlRCUFk3UkNNS3Av?=
 =?utf-8?B?am9xVVgralVEUy9SMStDZVlzdmwrWng3NVhsTDZ1Y1pqQTdKN3hkQ25Raldo?=
 =?utf-8?B?SjN2WHlYVmJHa09MU3hGSVBPQU1LQXZ3RHR6bDBiR1pubEpLcmxqNmJwdXlL?=
 =?utf-8?B?d2Myb25YYmhZWVVNaUw1R1FtRkVNS251NTZMVkQvMnY3Ync1NzBDRFFFZ2dn?=
 =?utf-8?B?cXlvcC9IcnVLOXFSMnYvekZpNlFvNEpQM09BNzNEVG5iOFNTNklLSjB5T0JY?=
 =?utf-8?B?eVd6SEduYzAvMlY0S2RoNGxqOG9PL0txRmkvUEZFcy8xNjFlandWdEo4ZmlN?=
 =?utf-8?B?TVNrRnFJSXp0S3djb21YblROVlMzOE80elpxa2w4MHR2empybXIzRWRWblhS?=
 =?utf-8?B?MzdEM3R0NTN2VFBKRVNGSDcvZnZWdS9PYTB3Z1hJSCs5MkMySjhkSWp6dGFX?=
 =?utf-8?B?Y1pCVnlIZGVid3VtZkF3TTJCMFphYVNRUzVHS0R5aE5EL0dIenJkZDAzNnJr?=
 =?utf-8?B?dHpzcG45SUhERWdNVjRPc1RPTzF6cElrNWg5cW1RY0ZSRWIvUW9TVy9YQTZD?=
 =?utf-8?B?MnRRTWptdEdCTXRLWXE1Mm9SRGhYcjVQTFZyanpYNVNSejJDVks5eWVaR0g5?=
 =?utf-8?B?aFVwb25xWnBLYkx4OWluTkZkNGJFZzVkcmpvUmFrSWNqUnhYMUl3cUpvb0Vm?=
 =?utf-8?B?R0hvNjA2RFdxSXZQalREVWpEN2xqamRGdWd2RGwzdWlsa1NpRncwM09ORDFX?=
 =?utf-8?B?eGpKZXdnMGlISGdqYzF2TGZHdnhnTFZ6YXp3bmpxV3hNM3V1cEEvQjFiaVJw?=
 =?utf-8?Q?laA54pn/YShA7oqUUh?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 669e95c3-7120-4288-e929-08df554aea48
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5310.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:47:15.7920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rvUIfMmmkm9TlbV6SCIPKbgRJT+pDKt066IjX1tX8L175v7lssO4zNn2G6xTYsd10tPy+f4UrWXsfPsS1jGf1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5927



On 12/5/26 6:00 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] KVM: SVM: sev_es_sync_vmsa() uses nonexistent sev_es_save_area
>   fields
> - [High] KVM: SVM: svm_vcpu_run() clears TLB/VMCB state on ESMTP/SMTP
>   aborts
> - [High] KVM: SVM: missing vcpu_id and vcpu_sibling_mask fields in
>   sev_es_save_area
> - [Medium] KVM: SVM: sev_enable_idle_wakeup_icr() ignores xAPIC ICR
>   destination format
> - [Medium] KVM: SVM: sev_enable_idle_wakeup_icr() misuses
>   LOCAL_TIMER_VECTOR for kicks
> - [Medium] KVM: SVM: svm_complete_interrupts() may reuse stale
>   exit_int_info on ESMTP
> - [Low] KVM: SVM: plain read of writable esmtp_timeout_ns in
>   sev_es_init_vmcb()
> --
> 
> commit 44efccfc3cd4956b61f97b12386bb66eb255647a
> Author: Pratik R. Sampat <prsampat@amd.com>
> 
> KVM: SVM: Add host support for Enhanced SMT Protection
> 
> This commit adds host KVM/SVM support for AMD Enhanced SMT Protection
> (ESMTP) on SEV-SNP guests, including feature detection, VMCB timeout
> configuration via a module parameter, VMSA sibling metadata, IDLE_WAKEUP_ICR
> programming, and exit handling for the three new ESMTP VMRUN exits.
> 
>> diff --git a/arch/x86/include/asm/svm.h b/arch/x86/include/asm/svm.h
>> index 72466901d791a..e30eb48688ae1 100644
>> --- a/arch/x86/include/asm/svm.h
>> +++ b/arch/x86/include/asm/svm.h
>> @@ -165,7 +165,8 @@ struct __attribute__ ((__packed__)) vmcb_control_area {
>>  	u8 reserved_9[22];
>>  	u64 allowed_sev_features;	/* Offset 0x138 */
>>  	u64 guest_sev_features;		/* Offset 0x140 */
>> -	u8 reserved_10[128];
>> +	u64 esmtp_timeout;		/* Offset 0x148 */
>> +	u8 reserved_10[120];
>>  	u64 pml_addr;			/* Offset 0x1c8 */
>>  	u16 pml_index;			/* Offset 0x1d0 */
>>  	u8 reserved_11[526];
> 
> [Severity: High]
> Does struct sev_es_save_area in this header also need vcpu_id and
> vcpu_sibling_mask fields?  Neither field is defined anywhere in struct
> sev_es_save_area, so compiling arch/x86/kvm/svm/sev.c with
> CONFIG_KVM_AMD_SEV=y fails when sev_es_sync_vmsa() assigns them.
> 

On x86/tip tree which is why this probably fails to rebase correctly on.

> [ ... ]
> 
>> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
>> index ad802211ec4f7..915acb2c973e5 100644
>> --- a/arch/x86/kvm/svm/sev.c
>> +++ b/arch/x86/kvm/svm/sev.c
> 
> [ ... ]
> 
>> @@ -1035,6 +1046,15 @@ static int sev_es_sync_vmsa(struct vcpu_svm *svm)
>>  
>>  	save->sev_features = sev->vmsa_features;
>>  
>> +	if (sev->vmsa_features & SVM_SEV_FEAT_ESMTP) {
>> +		save->vcpu_id = vcpu->vcpu_id;
>> +		/*
>> +		 * All vCPUs of a guest are put into one group and can be run
>> +		 * co-resident on the sibling thread of the same core.
>> +		 */
>> +		save->vcpu_sibling_mask = U32_MAX;
>> +	}
>> +
>>  	/*
>>  	 * Skip FPU and AVX setup with KVM_SEV_ES_INIT to avoid
>>  	 * breaking older measurements.
> 
> [Severity: High]
> Will this build with CONFIG_KVM_AMD_SEV enabled?  save is a struct
> sev_es_save_area *, which does not have vcpu_id or vcpu_sibling_mask
> members in arch/x86/include/asm/svm.h.  Adding those fields at their
> architectural VMSA offsets will also require updating the reserved padding
> and the compile-time size and offset assertions in __unused_size_checks().
> 

ditto.

> [ ... ]
> 
>> @@ -3322,7 +3345,8 @@ void sev_enable_idle_wakeup_icr(void)
>>  	unsigned int cpu, sibling, shift;
>>  	u32 core;
>>  
>> -	if (!(sev_supported_vmsa_features & SVM_SEV_FEAT_SMTP))
>> +	if (!(sev_supported_vmsa_features &
>> +	      (SVM_SEV_FEAT_SMTP | SVM_SEV_FEAT_ESMTP)))
>>  		return;
>>  
>>  	cpu = raw_smp_processor_id();
> 
> [Severity: Medium]
> Does sev_enable_idle_wakeup_icr() handle hosts running in legacy xAPIC mode
> (!x2apic_enabled())?
> 
> Later in this function, the ICR value is built unconditionally in x2APIC
> format:
> 
> arch/x86/kvm/svm/sev.c:sev_enable_idle_wakeup_icr() {
> 	...
> 		icr = (u64)apicid << 32;
> 		icr |= LOCAL_TIMER_VECTOR;
> 		WARN_ON_ONCE(wrmsrq_safe(MSR_AMD64_IDLE_WAKEUP_ICR, icr));
> }
> 
> In xAPIC mode, the 8-bit physical destination APIC ID lives in bits 63:56
> (SET_XAPIC_DEST_FIELD(apicid) in APIC_ICR2) while bits 55:32 are reserved.
> When hardware writes MSR_AMD64_IDLE_WAKEUP_ICR directly to the APIC ICR on
> a synchronized ESMTP exit, an xAPIC host will send the wakeup IPI to APIC
> ID 0 instead of the SMT sibling, breaking sibling kick synchronization and
> delivering spurious timer IPIs to CPU 0.
> 
> Formatting the destination according to x2apic_enabled() (or gating
> SMTP/ESMTP support on x2apic_enabled() if x2APIC is required by hardware)
> would avoid this.


Addressed in patch 2.

> 
> [Severity: Medium]
> Is LOCAL_TIMER_VECTOR safe to program into MSR_AMD64_IDLE_WAKEUP_ICR for
> ESMTP sibling kicks?
> 
> Every synchronized ESMTP sibling VM-exit will deliver a spurious local APIC
> timer interrupt to the sibling CPU via sysvec_apic_timer_interrupt() ->
> local_apic_timer_interrupt().  On hosts in periodic or low-resolution tick
> mode (highres=off or !CONFIG_HIGH_RES_TIMERS), tick_handle_periodic() and
> tick_nohz_lowres_handler() unconditionally advance jiffies and charge
> process time on each delivery.
> 
> Even with high-resolution timers enabled, every sibling kick runs the full
> hrtimer_interrupt() path (acquiring cpu_base->lock, walking hrtimer queues,
> and reprogramming the hardware LAPIC timer) and increments APIC_TIMER stats.
> Can this use RESCHEDULE_VECTOR instead, which KVM already uses via
> sysvec_reschedule_ipi() to force a CPU out of guest mode without touching
> timers?

Addressed in patch 2.
 > [ ... ]
> 
>> @@ -4865,6 +4889,10 @@ static void sev_es_init_vmcb(struct vcpu_svm *svm, bool init_event)
>>  		svm->vmcb->control.allowed_sev_features = sev->vmsa_features |
>>  							  VMCB_ALLOWED_SEV_FEATURES_VALID;
>>  
>> +	if (sev->vmsa_features & SVM_SEV_FEAT_ESMTP)
>> +		svm->vmcb->control.esmtp_timeout = mul_u64_u32_div(esmtp_timeout_ns,
>> +								   tsc_khz, 1000000);
>> +
>>  	/* Can't intercept CR register access, HV can't modify CR registers */
>>  	svm_clr_intercept(svm, INTERCEPT_CR0_READ);
>>  	svm_clr_intercept(svm, INTERCEPT_CR4_READ);
> 
> [Severity: Low]
> Should this read use READ_ONCE(esmtp_timeout_ns)?  esmtp_timeout_ns is a
> 0644 module parameter updated via sysfs under kernel_param_lock, so an
> unmarked plain read here during vCPU creation, reset, or migration races
> with sysfs writes and triggers a KCSAN data-race report.


Ack. Will use a READ_ONCE() here.

> 
>> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
>> index 6947447daa4bc..affd0e7982d54 100644
>> --- a/arch/x86/kvm/svm/svm.c
>> +++ b/arch/x86/kvm/svm/svm.c
>> @@ -3872,8 +3872,12 @@ static int svm_handle_exit(struct kvm_vcpu *vcpu, fastpath_t exit_fastpath)
>>  		return 0;
>>  	}
>>  
>> -	if (svm->vmcb->control.exit_code == SVM_EXIT_IDLE_REQUIRED)
>> +	if (svm->vmcb->control.exit_code == SVM_EXIT_IDLE_REQUIRED ||
>> +	    svm->vmcb->control.exit_code == SVM_EXIT_ESMTP_RETRY ||
>> +	    svm->vmcb->control.exit_code == SVM_EXIT_ESMTP_ILLSIB ||
>> +	    svm->vmcb->control.exit_code == SVM_EXIT_ESMTP_TIMEOUT) {
>>  		return 1;
>> +	}
>>  
>>  	if (exit_fastpath != EXIT_FASTPATH_NONE)
>>  		return 1;
> 
> [Severity: High]
> Does svm_vcpu_run() drop pending TLB/ERAP flushes and VMCB dirty bits when
> VMRUN aborts with one of these non-entry ESMTP or SMTP exit codes?
> 
> svm_vcpu_run() guards its post-VMRUN cleanup only with
> !svm_is_vmrun_failure(), which matches SVM_EXIT_ERR alone:
> 
> arch/x86/kvm/svm/svm.c:svm_vcpu_run() {
> 	...
> 	if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code)) {
> 		this_cpu_ptr(&svm_data)->flush_all_asids = false;
> 		svm->vmcb->control.tlb_ctl = TLB_CONTROL_DO_NOTHING;
> 
> 		if (cpu_feature_enabled(X86_FEATURE_ERAPS))
> 			svm->vmcb->control.erap_ctl &= ~ERAP_CONTROL_CLEAR_RAP;
> 
> 		vmcb_mark_all_clean(svm->vmcb);
> 	...
> }
> 
> Because VMRUN never entered guest mode on SVM_EXIT_IDLE_REQUIRED or
> SVM_EXIT_ESMTP_*, hardware does not guarantee that pending TLB flushes, RAP
> clears, or VMCB clean-bit updates were performed.  When svm_handle_exit()
> returns 1 to retry VMRUN, those flushes are not re-armed (for example,
> pre_sev_run() skips TLB_CONTROL_FLUSH_ASID because sd->sev_vmcbs[asid] and
> last_vmentry_cpu were already updated), which can leave stale NPT/ASID TLB
> translations or stale cached VMCB state active on guest entry.
> 
> Using a separate predicate in svm_vcpu_run() that covers all non-entry
> VMRUN exit codes would preserve pending flushes and VMCB dirty bits across
> retries.

Addressed in patch 2.

> 
> [Severity: Medium]
> Can svm_complete_interrupts() re-inject a stale event from
> control->exit_int_info on a non-entry ESMTP or SMTP VMRUN abort?
> 
> If hardware leaves VMCB control.exit_int_info unmodified when VMRUN aborts
> before guest entry (as with SVM_EXIT_ERR), and control->event_inj is zero
> on that run (for instance after userspace cleared an injected event via
> KVM_SET_VCPU_EVENTS, or after a prior X86_TRAP_VC exit),
> svm_complete_interrupts() skips its event_inj overwrite and re-processes
> the stale SVM_EXITINTINFO_VALID entry from the previous VM-exit.
> svm_cancel_injection() already zeroes control->exit_int_info for this
> reason, so clearing it before VMRUN or on pre-entry aborts would prevent
> resurrecting old interrupts, NMIs, or exceptions.

Addressed in patch 2.

> 

