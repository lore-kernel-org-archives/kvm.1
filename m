Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748419;
	b=k8OuKkXi24wM0WfgZwLlD4VY+K9rcasV4mKHJ07bbh09iEOTebF0uyS0AvdbbI8E+HWF
	 LT3XeYtyfkY876alRFv2LaseMg7Rvsy3f7+RaMLGAR9baRUBj7hyCDvw8yNh9EZ8KKDNy
	 xUBfhBt0/kbAUCkb/JuGNDLl6z/5ieTaeAUy2Orvb472RbCu0Kae0Y/1SzcNNt/iqzFGK
	 6vRxHbiliz2Znmm6yU+TLQqnAQoqqRVENEw7yA7Zo4VHx19d/OcgYYa1xj/o19y7cUiv7
	 NeBRfpgz49Y05/7qwuCgRQXvTPgeLetajogfOVkYvMC4o1ciTdlLuGyWYS3gKP/WzSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748419;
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
	bh=0iKo4C0fAyWmrew/ZAxhZK1nolnhDIF0GVYFDezRhJU=;
	b=zEtZ9jv7SkQApFYmoj/CAXv99B4Dek7T2qmAHblpqiXMYGEkiHbC5CgAmuO410/R4yxZ
	 MNybFQCAM3pfBXk6ceCKA1fWNtm5O94ma/82m/yH+j5HNDA8j0f6gQYxSRK1uW0KPS20L
	 ezpZ0PtlFWNuBGxEUHUtZlHZ8Ed1++evjS8cibSRv9OR1N4b9A+2Jk1FS4JVSvrXEeDGM
	 smif1Os4sNqXubpvJq/xzhAGvfePSAglPvvKHAqdu4MAQe6IDymCbM5uv2V4mbolt9ENB
	 xy0TRfosmJQC/OkTaCNQzWmYhqoiNqINP1hCRWv3/+OAhrXsN4a8zZwM93LPtJF6y3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="4/cq5nHQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.36
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012036.outbound.protection.outlook.com [40.93.195.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3ED606A688
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 16:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3ED606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4/cq5nHQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RoUECNkxyMxhkOkwph6OwFAQq8DB6M8tTO5DQxOJj1YzkuG6cEvYOK5pBV3gZO9C0Fe6Y2pbA+uK30XzzzI1mzM5R6SoJK7MnT/CWL7ABNhWO+ra2/NswQPYWWsOr1ndDyaYnevWq+civlIWw4ZtpNmzqlyiGuDsaN+fiD6Ved6ScA0UcOu3LWyjlQG16GG49rorqoAvrzczoD6HfEvaCx9XlGZutQmNvlPxBCHmrfaVS/pXohid8mLCyfxhsNBAZhnepr0xPTCFWSdq077F6dDbC0nRaTvpn0kKdWW5rDfzGHxadvGNpiA0WqNP2uPNzUyszyLoxfkE/8f46L9RpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0iKo4C0fAyWmrew/ZAxhZK1nolnhDIF0GVYFDezRhJU=;
 b=dHAu1PI1D1eRnipakgesf8WMF2tZYSJp41Euo7rGD19DlVSct99x38hRw/Eu35Lw7navLD9ssbwe/OGq5OeOIAQDLQDmXHToIM7IgAfzQE1F8oxHmM6WHZHxyG6oaNGJ1TDeyefnW3KDyEN0VdNoHfqlF8onM3t+SGqhmza1P5E1oykd4fZhfZ+DIdbKRVZtw5YNxOd1WzuVrSrs3zsLPbninWZQNJ9REiYyYc8fHpcb7Ij2OuMPrckuZvoqJE5VoK/f0v7/Pk7lK6g/TGh1ebbjNxKaWFVFwLYsfW0c3eykN5zh/Mo60PJKNsUQYmVLUj6NU5rbbG7nWLbUaPDYQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0iKo4C0fAyWmrew/ZAxhZK1nolnhDIF0GVYFDezRhJU=;
 b=4/cq5nHQHOJsDyE3OBcj6Q0WNB3AAfibN0R2qdMScj442wrYCFnwRAd+0JagSjsiqj6ql3t/PPTLZM7fzClDJk46V79MA2wZ3jS0DoUUXRdqxUy+o6TXdsLEm04PjsqFLhG9orXO2NFiK9LaIHbcCMRWk+/VNGjMPd7WYuQHOV0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5310.namprd12.prod.outlook.com (2603:10b6:5:39e::10)
 by PH7PR12MB5927.namprd12.prod.outlook.com (2603:10b6:510:1da::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:46:52 +0000
Received: from DM4PR12MB5310.namprd12.prod.outlook.com
 ([fe80::1bf0:6a94:a990:14f5]) by DM4PR12MB5310.namprd12.prod.outlook.com
 ([fe80::1bf0:6a94:a990:14f5%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:46:51 +0000
Message-ID: <abc3c991-7471-4ebe-a91f-04c1f357ef2f@amd.com>
Date: Tue, 8 Dec 2026 11:46:48 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [Patch v6 1/3] KVM: SVM: Re-queue events that were never injected
To: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
References: <cover.1796503783.git.prsampat@amd.com>
 <d9dbf6391daef316ece8230ce836b8b1f1c6ec03.1796503783.git.prsampat@amd.com>
 <sashiko-outbox-251973@kernel.org>
Content-Language: en-US
From: "Pratik R. Sampat" <prsampat@amd.com>
In-Reply-To: <sashiko-outbox-251973@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH5P220CA0019.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:1ef::17) To DM4PR12MB5310.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e438775a-e292-4520-4c92-08df554adbb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9OJXECqU4Cy38avVXbrYjJz06z8jifx7QaRnYtGqCirN41jcXrn0PfYvJzHG6tppR1u1feRpAeNFj3jBpPLBecw5AtJNeCflHMrmbU/8/b0dTF7GNEK8Mk/SG/uhgbIg1YIanHrubvd+GFQ0fcCCJaoUzZEaBG9wB1/tA8pqz9zCmmpG0v7cXDQfM9883+KK3AERBv05+MKW7orvN1T8S1MEndbb97CcUCo0kRH/lnCbSwJk3Hn14mkQ0h9DOuCIA3R0tZZM7SDj/OoZCj5ZL70qv2DBqK/g+XhcKUq4e3Pz0xAjaxsIYtFZ4Wf4WH/dWHzCQ5fqEVkVvLQTGIctJ7z3iFF4fxCbIaP4HUFEvsVe0E3yEdsj8xZjtAF6+HFbyK2Pt2LkbW4x8PjStsCFNDI/SqNYiiF0kexofFCGgRZtkCROoVL8hDGp9Z7qvozhEQ+Afa3EcAm/T7txoafiFF+9+Zgv2cjGKxSzrafqHN51YDhLTDHP50e/ReMJZHIq9cz6miYe3nUOkGlyWXXntTQqHNfCpWhrJ/e7KL1kECy8gXJbTyRfkKL2kugaH11IVDnbDZrvGWMjCre0J5OdbLZ9Z3kSfnGGoz7XHrB26Bp5ZlF/lFmgLd53S8YTLDSs
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5310.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUhrcVdWM0t0WTcvUC9ISS9jeGE3eFp3SW5wYyszd0hyZUdzS3NweGtHcUtV?=
 =?utf-8?B?OTgydjJMbnBFdUs2bFNaeHJuOWtPY1d3RjVxOFBORnp1Z0R4S2I5cWZiN3J1?=
 =?utf-8?B?cHJSQ3l3MTBMUUpLT2YzZTJQcjlTOHIxNU9ZT1NBZ2JtbEZRQW1GMHo0akZs?=
 =?utf-8?B?aURBdHFEWGUzV3dlQ0FobXQ3MXpHNUlBQUdMc0JXQVl1Q0RHVEhlVHRHQzU3?=
 =?utf-8?B?TGxuekhnYUJUemFxcmdaNm1sd2l0dEYxcmdTMWFoRHpzdkVkSGhKM3JIcXQ4?=
 =?utf-8?B?amFGNGJnVXNUNjRoQjMzQnhzKzh4QWVmNTRiSmYwbCsyZlM5SWFvd24wT1Bk?=
 =?utf-8?B?YURrTjBtREFhNFBRcnFKUDZnVkRzM1VBOG5razNSc3E5ZDROOG9pZzRVNUp1?=
 =?utf-8?B?bFpPMG5lb3ZCUm04NG9xUFBNK1N5OS9hWFFqYTJEa0xoL3ljUE5ZY1J5UEVD?=
 =?utf-8?B?QzZvUGptdTN3bkM5dm0rZXJLeGlhQWV4U3d6TnRNTFZTNzdrYWM3Mk9PZlRX?=
 =?utf-8?B?V0NzSEJjNkpLREI0RlpkN2crazBTVHZHa1dJK05wVWRrOXhxamg4YStkRzFN?=
 =?utf-8?B?dkxFem15Z3V5M25pZzI4QjZ3YzVBbGdzeCtYZEVIMERhRFdRRkN1SUdxQVJR?=
 =?utf-8?B?TUZVUndUT25KbzA2Wm1IK015QVVtcXY2dGFYa1h0WmlxaEVmWFVqTDBERE9r?=
 =?utf-8?B?d3M3dk1XOVNRc0tGMVRkbURDb0xNc1BrZlZ6R3FVd0xabXpiNFhRdndkbko0?=
 =?utf-8?B?bmozcFRWREdxYTh6VVlmZC9sdEFJeHlBMHUwbFoxZmg0S3MrQVE1UFB1RE5Y?=
 =?utf-8?B?UUpiWUxFUWFNZG5kU3dJTGh6cWtjSWxnRmZndzNFcVE2Y09UeWEwNVNjbDNU?=
 =?utf-8?B?c21IYjFPeTNmbHBOeWtWUGxqWG9Sbm1oVlBKWWN2VXV5L091cjNSTXAyOXV4?=
 =?utf-8?B?Y1FRM0FkWHBva3ArM05QMWdrUUdaVlRZR2hFWnlFbnNRa1MxNFZCYit3Vmx4?=
 =?utf-8?B?cWhrcUxrOFNUVE1hQW8xNzRDclNTMmF3SHA0eU9pcllUK3NDdERuVVdmdHUv?=
 =?utf-8?B?OHI4K3l4NVZoUlNoay9KWFEvVWlkdk5nM1Fla1VwWEl1dGRwelNaTlBCcWJZ?=
 =?utf-8?B?cUl1TlBMRDFHdWtXMjZzQzdNam8yR3RlM1pRcmR1aUp3N3gvNVkvckFvYm1i?=
 =?utf-8?B?V1p3cnU1NHA1dVp6bm1BMWhxZlF2MmhZS1RiOEMwd3NGTFdJNFNXcTB4cTZm?=
 =?utf-8?B?c1J5cGFzZlIzWWpqdSt1LzAyaGJsM0h0N1NMbUt2d2d0KzhrclZQNGd5Nm8y?=
 =?utf-8?B?WjFBd2tCUnlaUzcwdGFjQUxhT1ZJL0w5NTZtSWdKS21ORW1IY1RFQW1jUmZJ?=
 =?utf-8?B?NTdaa2pBMUhmVTZ3S2NZNDNaZGRuRW1kSXpLYTZNNHpSNkQ5Z0tVL2pQSWZm?=
 =?utf-8?B?cVAzaEI4SUFNNjhYQ1gvMURXS1VvOElUQTZqT0FZVmg1WW5rcjVWZHhQQkN3?=
 =?utf-8?B?bStXWXphc3lWUU1yMGFKbmdwZk01VzdVek5XWmh6MENZRmpraGo0cFg2R3Fu?=
 =?utf-8?B?elUyUWREVzZLcGlVSE9iTjNldGViZ01hemhQdTRFNWtjaTNlRm9VT0VxZ2cy?=
 =?utf-8?B?NExPQXNuYnVWeTMvem1WMlhwOTlhd2tHeHBhTVQzRmpMbklRN2JZek1yMFdu?=
 =?utf-8?B?emdtdVdLSmROd0NuYTBZQVdlSGUrdWVPa1MwZ3ZXY3ZTWDhIRUsyajlVZ2lv?=
 =?utf-8?B?Wm9PRlBzQmkzcWZYZEJnTlN3ZFFUWm5LM3l0QXBSNFpEd2t2ZTgzUmhscnpC?=
 =?utf-8?B?Rk5SUEFISFJiVmpyQWovRUlYTGtMUlhaNGdITzFTT3dQWE83VVUyRzY0Znhv?=
 =?utf-8?B?Rk9QdllWbDczQlNGRjArUHpGc0NiVVcvSXJyOHQzaHphREswSXJqQXZIZXhM?=
 =?utf-8?B?UllYeGdXblNIbHJPMEZESjNkK2FxNmJZQ1VVYi85ZUFDYllRQ3pYY0Z5Mm55?=
 =?utf-8?B?YjhncTRlbTVaVE1HTFpJRjJlTVZzMlBERDVkQTBlU1dIaTRkWk5DdlVaTVVV?=
 =?utf-8?B?Tm1lOXM0eVZPWG1SOGc3eldZR3lLREt3Q3A1Ymd6UzY1YWJCcTZmSmZIempT?=
 =?utf-8?B?b2NVTysvMk5Cck5hRmxCOTJ5R21IdkdLRXNlUTJVRXFjdUNvYXl3UDkvL0Fl?=
 =?utf-8?B?M3lFOXdTcjI4S3NqRjJVdFR0cEdwVlR6a1A0ZnVlR0xicHA5TTVwTElYZGQw?=
 =?utf-8?B?OTBCekttYjhVR2dYRFBXcDQ3UmE3WnhDOHZHeWxvbFdhSDJrei8rZEFzWS9s?=
 =?utf-8?Q?wWOB9QaLE0bEeVy/3y?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e438775a-e292-4520-4c92-08df554adbb5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5310.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:46:51.4397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ocDomWWuLNL3O0Q5IQcBFgvzpyCdPeI7ZSTwAOuuxT9IAt7ucN5+LV758NgD9HWGnYqRn8YuPH/RM7ZEZp+QhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5927



On 12/5/26 5:59 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] KVM: SVM: force_immediate_exit self-IPI aborts stalled ESMTP
>   VMRUN in a loop
> - [Low] KVM: SVM: svm_complete_interrupts() clobbers VMCB exit_int_info
>   and event_inj
> - [Low] KVM: SVM: inaccurate EVENTINJ clear comment in
>   svm_complete_interrupts()
> --
> 
> commit 9b4d36c2e80540d699ee7d2ba230910d0fc05661
> Author: Pratik R. Sampat <prsampat@amd.com>
> 
> KVM: SVM: Re-queue events that were never injected
> 
> This commit updates svm_complete_interrupts() to migrate a non-zero
> control->event_inj into control->exit_int_info so undelivered events are
> re-queued on pre-entry #VMEXITs, and folds svm_cancel_injection() into it.
> 
>> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
>> index 2dd05cd6b7571..1d45bcc04112c 100644
>> --- a/arch/x86/kvm/svm/svm.c
>> +++ b/arch/x86/kvm/svm/svm.c
> 
> [ ... ]
> 
>> @@ -4489,6 +4490,27 @@ static void svm_complete_interrupts(struct kvm_vcpu *vcpu)
>>  	svm->nmi_l1_to_l2 = false;
>>  	svm->soft_int_injected = false;
>>  
>> +	/*
>> +	 * Hardware clears EVENTINJ field when it injects an event.
>> +	 * A non-empty EVENTINJ on #VMEXIT means the vCPU never entered guest
>> +	 * mode, and thus that the event was never delivered.  Migrate the event
>> +	 * to EXITINTINFO so that it's requeued instead of being dropped.
> 
> [Severity: Low]
> As reported by Sean Christopherson on v1 [1], is this comment accurate about
> when hardware clears EVENTINJ?
> 
> Per the AMD APM and commit 69b721a86d0d ("KVM: nSVM: Clear EVENTINJ fields in
> vmcb12 on nested #VMEXIT"), hardware clears EVENTINJ unconditionally on
> #VMEXIT out of guest mode, not when it injects an event; pre-entry exits
> leave EVENTINJ intact.

Agreed. A better comment here could be like so:

/*
* Hardware clears EVENTINJ on #VMEXIT, but only if VMRUN entered the
* guest.  A non-zero EVENTINJ here means VMRUN exited without entering
* guest mode, so the event was never delivered.  Move it to
* EXITINTINFO so that it's requeued instead of being dropped.
*
* This no longer implies a fatal VMEXIT_INVALID.  With SMT Protection
* and Enhanced SMT Protection, VMRUN can end with an ordinary exit code
* before entering guest mode.
*
* Clobbering EXITINTINFO is safe precisely because the vCPU never
* entered guest mode.
*/

> 
>> +	 *
>> +	 * An undelivered event doesn't imply a fatal VMEXIT_INVALID. With
>> +	 * SMT Protection and Enhanced SMT Protection, VMRUN may exit with an
>> +	 * ordinary #VMEXIT without having injected that event into the guest.
>> +	 *
>> +	 * Clobbering EXITINTINFO is safe precisely because the vCPU never
>> +	 * entered guest mode.
>> +	 */
>> +	if (control->event_inj) {
>> +		control->exit_int_info = control->event_inj;
>> +		control->exit_int_info_err = control->event_inj_err;
>> +		control->event_inj = 0;
>> +
>> +		exitintinfo = control->exit_int_info;
>> +	}
> 
> [Severity: Low]
> Does overwriting control->exit_int_info, control->exit_int_info_err, and
> control->event_inj in place corrupt the VMCB fields before svm_handle_exit()
> runs?
> 
> On a failed VMRUN (SVM_EXIT_ERR), dump_vmcb() then logs event_inj as 0 and
> reports the staged event under exit_int_info, obscuring VMRUN failure
> diagnosis.  svm_get_exit_info() also reports the synthetic exit_int_info to
> downstream callers such as trace_kvm_nested_vmexit().
> 
> Passing local exitintinfo and exitintinfo_err values to a helper, similar to
> __vmx_complete_interrupts(), would avoid mutating the VMCB fields.
> 

trace_kvm_exit runs before svm_complete_interrupts(), so it sees the hardware
values. The only readers that see the rewritten fields are on VMEXIT_INVALID
and a helper wouldn't preserve event_inj in dump_vmcb(), since EVENTINJ still
has to be cleared once the event is requeued, or a later entry could inject it
twice. svm_cancel_injection() already rewrote these fields in place.

> [Severity: Medium]
> As reported by Sean Christopherson on v1 [2], how is
> KVM_RUN_FORCE_IMMEDIATE_EXIT supposed to work with ESMTP?
> 
> On an SEV-SNP guest (where AVIC is inhibited), two pending injectable events
> make kvm_check_and_inject_events() set *req_immediate_exit, so svm_vcpu_run()
> sends a physical self-IPI via smp_send_reschedule() before VMRUN.
> 
> With ESMTP enabled, that pending self-IPI immediately aborts a stalled VMRUN
> with SVM_EXIT_INTR before guest entry.  svm_complete_interrupts() then
> requeues control->event_inj and raises KVM_REQ_EVENT, so every retry queues
> another self-IPI.
> 
> The vCPU can never wait at the ESMTP synchronization point for its sibling:
> it spins firing self-IPIs while the sibling is in host mode, and if both
> siblings have KVM_RUN_FORCE_IMMEDIATE_EXIT set, they livelock in repeated
> SVM_EXIT_INTR exits.


The event-loss part was discussed on v1 where a self-IPI that ends a stalled
VMRUN before guest entry leaves EVENTINJ valid. This patch requeues it, and
it's re-injected on the next attempt. Forward progress is still gated on the
sibling condition, as it is for any SMTP/ESMTP VMRUN.

> 
> [1] https://lore.kernel.org/r/arFYHRzNFT886BME@google.com
> [2] https://lore.kernel.org/r/arEuMojZa_kv9VXA@google.com
> 

