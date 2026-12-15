Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.105
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335806;
	b=KPlNvZ/321mcKW2Gfq/JHBAg+X9jPv+KbQttMAP3TECDx2jhxyJWn6y6Ff+yGuJgOcff
	 C1Wx0JfB/zPoMytAnEj5FCxagiDgNBDGHdGf9NiK1dfDpsgXwqLC/9ltVNYa73wwoqELm
	 0zFnbkuAjC5xrPXPbglxZXSwKd0W31ynStaM1XdukvJoB3O50neoWwdo+JUJdBPmLubXt
	 8YW8qpMQGqzYLyIP9LURvxE1UP+fm6h6o9S2DYdlwztAs4MG6EZQvGzBPUrPFQyC5bRKG
	 5n9ZRTrJ4kj7CWQVkkoR/BlruT5xp7Iko1vvLi9EgtsY6IIWd4wOzcY5Q678pqcU4Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335806;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=o4HnvXNAO8rcgAAQADzudVeRhjYc0RMLtxle1YVqL+A=;
	b=EwskhFGI+etusBz19B8C2C3pv5Q1uZCVx4+LkaBPyQ4eTYMfYxUkc5QBFIbh3J8+/xqq
	 MiFe9XB5KTgbhToMhlsay8kA43q/o2QbYoJlvEp3jnKTcXL/S2feSWmuQt7taeeGOwz2w
	 kEK7UXGBBvGnUBJs/lJfStMtxdUEigqYbxddmR1WpQpYkVg8JqKNzTS8kqajywIB1D69H
	 VJFV+9gRTA1e+FSW1ohH8sLHkXlJJM3CzVSE7EsLfXNk7KtM9JeSQEdb0ou31TGJ83nRH
	 zj3uSJJSknFeRAFl8by3UlNkgdyZExrmQXguvZ/3emHQSHPfsQbmxPGHTOnh2FYAW2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=Sh6PF3Lh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.105
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022105.outbound.protection.outlook.com [52.101.66.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A87606A31D;
	Tue, 15 Dec 2026 11:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=Sh6PF3Lh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KT1bmk7h2cjLkmaQQNgoDge3ZVg19BK8Gt7BJIRyINWHQ1T/ZwMXAWhmrO7C2iL1CDtpB8oOk54TTjN5PaJYP76EdsGYIO+lO1EJMfz+0bbf/NLFE7F7sJHkD2v7XB6eQaJYq4/PMwkMomSQgNejiVaRkZxY3lk9ZNFXRXUc5zL/cu3UoLvHCTZcVo1VlbuUpW4oG0raNvTE8aNhZX3eet1qMgR/Pn5vy3/raGTdPx264XCsHyCs+XzIEyOPtuFYASLs65r1L3BNE+krcdcb08gd22UBYEERYp61ZS2cT3yfU0cxExDS1hLVlULg0GkUgCKT8SvAunMdHWWT3UpYzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o4HnvXNAO8rcgAAQADzudVeRhjYc0RMLtxle1YVqL+A=;
 b=aaU59+/dXaOWSUO0oOp6msIaZyO+D2wPacSt6GgK6GdYpAdw8G6r8bjCaC1IAg5X+iKiP/DGIxlE1ygOVcR2ov0PCXIRPf33ZHq2YbSgWDtnMZ/DjXI+YHkaYTm3w36nZBV347SYMk7x8iazwrdG+rh/8/shnQ6n1fkACClQCxwol9NDpfokgJFHd1cpm5A8BPC7nssTJJy0nASpTiVSDavuh9Z3v9P9TKDnx15+sJQYOPUpluc79eTLLGnESqFIswkNDc+pbKAHmqYCntVbXOmTKFrLTao7bKBRE2xiCaqlbm+JLpeUMrHgywKq6IKNoYjNsqg6CaeAdi777a/sDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o4HnvXNAO8rcgAAQADzudVeRhjYc0RMLtxle1YVqL+A=;
 b=Sh6PF3Lh7Yd4fTwuN/OS/YpjgjBmD6587F/a93UyiznxJCTA6w9zFVcMI1UpxFk8Q/vNeoY2uACKNP0wrHylVqhqHWWXn+EesjPKMkcOXnmC+yrafHy+whgktfAbj1VeWGimhoCpwPd7V4dQHOiEP30MMW/gI0k3KBn7fMkgpRW7cGovcvsvn2+kdioH4hJjDFD8ELPXxNd7rw4W91L7fOh1yKt7/tXbRGYodgmWs+p+/SfVzaTc2YFLOzP1VOqP4H+fVy5T5lHo0wUtvalCqNNEhryvmyNjsjY5EmzkqgczyRspcT8aj9m3eqV4PTzGA+nOPIOmruG2pMpjRHidMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by BESPR08MB624620.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 11:56:38 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:56:38 +0000
Message-ID: <4cb20dc6-cbb1-411f-bf16-f32a01522e6f@virtuozzo.com>
Date: Tue, 15 Dec 2026 12:56:36 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: x86: Fix lost EOI when unmasking a pending level
 IOAPIC pin
To: "Denis V. Lunev" <den@openvz.org>, Sean Christopherson
 <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261029-kvm-ioapic-eoi-v1-den@openvz.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261029-kvm-ioapic-eoi-v1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR03CA0048.eurprd03.prod.outlook.com
 (2603:10a6:803:50::19) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|BESPR08MB624620:EE_
X-MS-PublicTrafficType: Email
client-request-id: c0f8f94b-0388-449f-96bd-93b209e0111c
request-id: cbba172b-0c94-4334-99d4-08df5aa27969
X-MS-Office365-Filtering-Correlation-Id: cbba172b-0c94-4334-99d4-08df5aa27969
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|376014|1800799024|23010399003|366016|56012099006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261022075727099003|261026140227099003|261026121527099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Cf47HazYDEc3q08u6AHpVi1lfZgFzXJOwKAYAEn1FkjqABnsOM5r2GtMQKOJmn3u4k9aw7Z3DOABJptHLuxITtqgDUx8+Rbob7FG7UCm2+mWS42PFaF8xlHvU85tf/hIOwIbLd9iEEwjclbHD8+vFMfvsjJiHpjc4AyNK0BlbtyfOM+D+rlKmxIjN4M5hYnJdTXaN4neVGhXB6O3Ix/ls5OCBhvJ2m6syIKFM/jMNnovMjsGBdL2/q2vCn478UoXcum8HhSZu7uQLGfY6lB3ckWK6GktRn8j/ABl7bWxu6eV8Tv2rWg9ySUzN6QVRk5pSBUa53YACjAd48EGhZG6m75Q6qMhqiBR5cYyVfSwqS4TvXqTKdys88Lrkyi2Ev2HSlu69PuyMr/WgoMbhfwwjuPQcPkwHLpGDqmsH94r1VZ0ezSADy8E9j0aand3jW0lwxEDklzq0s4jHYE1eWuDtP9ckZeCeNj0v+yC/ZgBLmy5HkPbccNxpjrLJ9CmgeC2emXTQs5x3ArdH/9W7cyWfJpD0+QP74B1A+c4sSykgHWnXu1DR/YE9+JsdlCTSo1RppMr5ZF4MD3AkGvnfS7odv0m7Ql+KwkRbEbc7JXb/qiCS9Acl7mSP33NFSKEtWnMK13Y7k/GsweUm8jb2PYgjIX4iKHjFQs+ILsgaN9RoeA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OE9HMm40SzltaTR1QjV1elBmYTlMVEk2OXRDdmtEZ3pYN3ZESU5SZTNMamdM?=
 =?utf-8?B?QXlnNjlURHAyUlBDejU3RnlZMy9rVUorcnNrZDNxTXQwc3lKR0MyOUhpRFBq?=
 =?utf-8?B?SVM3L1FxRHJycCtmYUplQk5keTdqOHNPMlFoR1A4bGhRd0FveWNEQVJYTUdL?=
 =?utf-8?B?dmU5TVBDelpKVWc2eU5YV0I1TDdPc3ZLRGUybDdrY2RNUDc4VTRKamtwN3hR?=
 =?utf-8?B?NWVXSTF6U09oR0JyWmdYL2ovWFk0S0Rncy9wZ1FYZFhWa0JHUDVnUjN0SVRD?=
 =?utf-8?B?WHFCdXNpMUZJeElGeW5PRXFKRFhTenYrcEU4bmcwS0MzZjJ2OEZqYUxnbEFr?=
 =?utf-8?B?ZWZyY1lSVXNJZ2h6K3RxYzVTMTZqbGhwM2plY0JkV014OTVaRmgvZmhTVVpt?=
 =?utf-8?B?NlNNTmh1TnJ4ZkNKTkhxOTVybUx0S1ZNRUlxTE5UQngrWkFEN0E5RUZLVWtv?=
 =?utf-8?B?bzZEL0dUR1h0K2N2NE93SjZ0RzFKWHBMR0Q4R3J1UUZOcVdvUEFRdnpVL0Uv?=
 =?utf-8?B?cXZ5YmJoZFFHZkI1bEtpZUNwY0Q5amFyaUorNHRkenJDSldLL0l1cmx3UjMx?=
 =?utf-8?B?dStCRW9rZEdhbmJLa3pldWJHMmNIOHJZWmd1QjcrcG9JN1ZRdjJPVWpqaWVB?=
 =?utf-8?B?N1NLZXhKM1BCcUJYdjdhN0RPMjRoc1dMVkhvT1dyUkhWTVVQREtTK1YvVWRu?=
 =?utf-8?B?cnRoZ1J2RWNhVmpURlFlQjZFRE0xd0xHaFRyb090R1hVY0FRdVJXRkpMV2k3?=
 =?utf-8?B?R09WZ05xMzc2L3RQbGlTVm5pT0g4MEhnTHlJelNrUS9jckQzdE9Obm9nMWYx?=
 =?utf-8?B?VmVlUmNyNGdvMGJieXR3WThsS0ExeUx4bWZvelZaUGRTK1ErOTh0cDBkb1oy?=
 =?utf-8?B?M0Z4eGlIVVZzaVg2N1hlcDJuN1QyWDdnOHlPWEVCWVBXMk1ETWVOdTVZTmpX?=
 =?utf-8?B?WDlTMnVVTGZHVWl3VFFlam0zVSs1K2tmcFdkR0duYVRyaWJnZDVDTFdudXhh?=
 =?utf-8?B?MmsxaHozY241eEpJa1dvYkxwVTNaWDRuMyt3aGZMdDVsQXpIUFRob0lKOTlz?=
 =?utf-8?B?bk9iQWp5U3hVRS9HL25JaUlMTEdobm1wRnlGTGxSZXdHUktCRThMRTFyMFhZ?=
 =?utf-8?B?bk5ZRUtqbExTZVRwOGFtb0RBTUdmN08vWEpORDRmN2xad1piRVRrbGIyNXJs?=
 =?utf-8?B?cldhYitqUGQ3ZVAxeWwzNmhFL0tQK3hoOW05anRMZjJybFZYd3M2R3U2RlJa?=
 =?utf-8?B?UTZNOVJtT2tkU3BjQWROeTVsSTIxbXNscnkwcEVuYWZISFJGSml5TWNLWHNS?=
 =?utf-8?B?WEkzMkdKbTFEN3dhRWlkTXovZ0JkT0NPeW5xdjRiN3hJQlFRdzRrM29ZelR4?=
 =?utf-8?B?OXRTc1JpeDBTK1FadU5xQlRUM3hJWWJHOWVCOTk0MHVKQ29sMUU3cWE4SE53?=
 =?utf-8?B?bm5sVU9tSUdTKzNwc1FmRStNSFZUa250cXVQL1AvRVVjUE1NMVBDY3RoL2dH?=
 =?utf-8?B?bzNmUzV2MFBmb0hlOFRCTURJMDcrRjJkcU4vcnRuVHpDNEtFZExtTFZ5dmlO?=
 =?utf-8?B?SUJQa3dGQUFqOFB3U2hJUURPcDJhdzJ5eW9oU2pWSXBrUTR5MHQySENPN1lN?=
 =?utf-8?B?S3hLcmtJMXFVNDArclQ2eThIYnFicmFlaDIwWitMMEJRRzRNVlZpRlMvRnVZ?=
 =?utf-8?B?NEVRVytIcFRGUTkxVmg2cGtMQVdiVDlkcG9XUk54bHEyMS9vTEZNa3c5OW1X?=
 =?utf-8?B?SnI2MXNNcXcxS1BSRmNYcmFaUjIzWllzUnFKNjN6Q3Foc0lEblREZW5HOE55?=
 =?utf-8?B?ZlBZbUI2MG5TdTNIalFhRjcvMUtvbE9tdWF0Wndvd3M1Q1MrakUveXp2MlVw?=
 =?utf-8?B?ZTRPY0hhRTh5YTBkVC96V2ZPeUxMa2s3cHF1K29ObEphSnhLdUpTbDVJRGti?=
 =?utf-8?B?c1BGK1prcmF0REp6T2FENlhSY2ttYzN6a3BJaldxaU5FTmNnL1BUUGM5cGlY?=
 =?utf-8?B?VXN4emFGVS9EZEdLUnRSbkVqZzZwcFVydzNMNjlnYXVpSWtXeGRlclltZ2w2?=
 =?utf-8?B?empQQi9tT2N1YjN2RkpCRE5TV1NGUUtsS2JQazF2c1BrU1dXOEZya2pJN2Iy?=
 =?utf-8?B?MmlWTUhQbkJTVjBVNGh0YytRWmhxVG41enJxSGpRSDhYakJwdkpxWmFnNGVD?=
 =?utf-8?B?VlhUZGI2ODZQZThXbVlKTTQ1NG81b0pzclpEd1RQdHZ2S0lVa2UzMlBIaytE?=
 =?utf-8?B?WGVnbmlvaVlkNnVEZVJEK1FuaDdHak94OFE0N1FhVTI5VE1URHNTTGRHV0Nh?=
 =?utf-8?B?UFVORWhXcmN5QnhXU2NSTGZ2blEyMUJTL1dscTZ4VTVHZE1wNnJpSmVlbUVD?=
 =?utf-8?Q?lD1Bd8LOwf3Zw+slyw+CliHwq8S/JzMr+z3CauLXfHn3l?=
X-MS-Exchange-AntiSpam-MessageData-1: pS3vOPOdF2USRA==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cbba172b-0c94-4334-99d4-08df5aa27969
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:56:37.9348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QJN4lYMY4COwbuelSWzhFVJQb405B7bWoO7NIyv3u5Zho0rmix9cajB8GNCH3epVPE8UTW+NHx+satnKDTqZxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR08MB624620

On 10/29/26 21:02, Denis V. Lunev wrote:
> This email originated from an IP that might not be authorized by the domain it was sent from.
> Do not click links or open attachments unless it is an email you expected to receive.
> When the guest unmasks a level-triggered redirection entry whose line is
> already asserted, ioapic_write_indirect() injects the pending interrupt
> first and only then asks the destination vCPUs to rescan their
> ioapic_handled_vectors and EOI exit bitmaps. If the same write also set
> the vector or the trigger mode, a destination vCPU can take the interrupt
> and EOI it before the rescan. A posted interrupt reaches a running vCPU
> without a VM exit, and the EOI is then either virtualized without an exit
> or dropped by kvm_ioapic_send_eoi() because the vector is not in
> ioapic_handled_vectors yet. Remote IRR stays set and the pin delivers no
> more interrupts until the guest reprograms it.
>
> Linux programs the entry masked and unmasks it with a separate write, so
> the vector is scanned before anything can be injected. Windows writes
> the vector, the trigger mode and the mask bit in one go. A virtio balloon
> on INTx whose line is already up when the driver connects its interrupt
> then stops receiving interrupts for the rest of the boot, and the guest
> ignores every later balloon target.
>
> Make the scan request before servicing the pending IRR. The request
> waits for the destination vCPUs to leave guest mode, and each of them
> rescans the routes and reloads its EOI exit bitmap before it can enter
> the guest and take the interrupt.
>
> Fixes: c7c9c56ca26f ("x86, apicv: add virtual interrupt delivery support")
> Fixes: 3bb345f387dd ("KVM: x86: store IOAPIC-handled vectors in each VCPU")
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> ---
> Reproducer: "[kvm-unit-tests PATCH] x86: add ioapic_eoi_race test for
> unmasking a pending level pin", posted separately. On a nested Intel
> host with APICv and a 7.2.13 kernel it loses about 95% of the EOIs in
> the single-write case. With this patch it loses none, the masked-write
> case never loses any, kernel_irqchip=split is unaffected, and
> x86/ioapic.flat passes.
>
> The symptom in the field is a Windows guest whose virtio balloon is on
> INTx: the balloon raises its line before the driver connects the
> interrupt, Windows programs the pin and unmasks it in one write, and the
> balloon gets no further interrupt until the next boot.
>
>  arch/x86/kvm/ioapic.c | 66 +++++++++++++++++++++----------------------
>  1 file changed, 33 insertions(+), 33 deletions(-)
>
> diff --git a/arch/x86/kvm/ioapic.c b/arch/x86/kvm/ioapic.c
> index 0d59b9c758c2..8cca333cdc9d 100644
> --- a/arch/x86/kvm/ioapic.c
> +++ b/arch/x86/kvm/ioapic.c
> @@ -384,39 +384,6 @@ static void ioapic_write_indirect(struct kvm_ioapic *ioapic, u32 val)
>  		mask_after = e->fields.mask;
>  		if (mask_before != mask_after)
>  			kvm_fire_mask_notifiers(ioapic->kvm, KVM_IRQCHIP_IOAPIC, index, mask_after);
> -		if (e->fields.trig_mode == IOAPIC_LEVEL_TRIG &&
> -		    ioapic->irr & (1 << index) && !e->fields.mask && !e->fields.remote_irr) {
> -			/*
> -			 * Pending status in irr may be outdated: the IRQ line may have
> -			 * already been deasserted by a device while the IRQ was masked.
> -			 * This occurs, for instance, if the interrupt is handled in a
> -			 * Linux guest as a oneshot interrupt (IRQF_ONESHOT). In this
> -			 * case the guest acknowledges the interrupt to the device in
> -			 * its threaded irq handler, i.e. after the EOI but before
> -			 * unmasking, so at the time of unmasking the IRQ line is
> -			 * already down but our pending irr bit is still set. In such
> -			 * cases, injecting this pending interrupt to the guest is
> -			 * buggy: the guest will receive an extra unwanted interrupt.
> -			 *
> -			 * So we need to check here if the IRQ is actually still pending.
> -			 * As we are generally not able to probe the IRQ line status
> -			 * directly, we do it through irqfd resampler. Namely, we clear
> -			 * the pending status and notify the resampler that this interrupt
> -			 * is done, without actually injecting it into the guest. If the
> -			 * IRQ line is actually already deasserted, we are done. If it is
> -			 * still asserted, a new interrupt will be shortly triggered
> -			 * through irqfd and injected into the guest.
> -			 *
> -			 * If, however, it's not possible to resample (no irqfd resampler
> -			 * registered for this irq), then unconditionally inject this
> -			 * pending interrupt into the guest, so the guest will not miss
> -			 * an interrupt, although may get an extra unwanted interrupt.
> -			 */
> -			if (kvm_notify_irqfd_resampler(ioapic->kvm, KVM_IRQCHIP_IOAPIC, index))
> -				ioapic->irr &= ~(1 << index);
> -			else
> -				ioapic_service(ioapic, index, false);
> -		}
>  		if (e->fields.delivery_mode == APIC_DM_FIXED) {
>  			struct kvm_lapic_irq irq;
>  
> @@ -451,6 +418,39 @@ static void ioapic_write_indirect(struct kvm_ioapic *ioapic, u32 val)
>  		} else {
>  			kvm_make_scan_ioapic_request(ioapic->kvm);
>  		}
> +		if (e->fields.trig_mode == IOAPIC_LEVEL_TRIG &&
> +		    ioapic->irr & (1 << index) && !e->fields.mask && !e->fields.remote_irr) {
> +			/*
> +			 * Pending status in irr may be outdated: the IRQ line may have
> +			 * already been deasserted by a device while the IRQ was masked.
> +			 * This occurs, for instance, if the interrupt is handled in a
> +			 * Linux guest as a oneshot interrupt (IRQF_ONESHOT). In this
> +			 * case the guest acknowledges the interrupt to the device in
> +			 * its threaded irq handler, i.e. after the EOI but before
> +			 * unmasking, so at the time of unmasking the IRQ line is
> +			 * already down but our pending irr bit is still set. In such
> +			 * cases, injecting this pending interrupt to the guest is
> +			 * buggy: the guest will receive an extra unwanted interrupt.
> +			 *
> +			 * So we need to check here if the IRQ is actually still pending.
> +			 * As we are generally not able to probe the IRQ line status
> +			 * directly, we do it through irqfd resampler. Namely, we clear
> +			 * the pending status and notify the resampler that this interrupt
> +			 * is done, without actually injecting it into the guest. If the
> +			 * IRQ line is actually already deasserted, we are done. If it is
> +			 * still asserted, a new interrupt will be shortly triggered
> +			 * through irqfd and injected into the guest.
> +			 *
> +			 * If, however, it's not possible to resample (no irqfd resampler
> +			 * registered for this irq), then unconditionally inject this
> +			 * pending interrupt into the guest, so the guest will not miss
> +			 * an interrupt, although may get an extra unwanted interrupt.
> +			 */
> +			if (kvm_notify_irqfd_resampler(ioapic->kvm, KVM_IRQCHIP_IOAPIC, index))
> +				ioapic->irr &= ~(1 << index);
> +			else
> +				ioapic_service(ioapic, index, false);
> +		}
>  		break;
>  	}
>  }
>
> base-commit: 5b0764a53235d3c77e1ed674e836e1b3fe1a4b1f
ping
