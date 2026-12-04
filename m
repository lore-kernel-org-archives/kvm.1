Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796369907;
	b=Jxu20GWtI1jTkdIiUVB8HRRPwqk3Mq6hW6XYKfhNrQENP+RBfj5Kx+5UGCe+5Rx5VykJ
	 O1U4+KuKFjrPsTgB3m51Akl0k36FVvXCiGE6wJToXnx0GhZGAfP3JI3gYj1tX4tYicyGc
	 RlrL29le9CI+djLT+jGt0uKkW7CBvrqJ2z+34m/jYHaG1DD+AoaWG1+caygMK9XVKOmy3
	 qqBa0k5pTQNDbCn9FE80twDRi4pgXfka+BYq8pvL34GzRqHcZGdumM1FhC6Sh2GZAGXWV
	 EmllMFSEnsjHdG482cldUkGKEDpWUlyq23QeMf48xKZ5Z6z4d/IQ6L0lO7XoDq4J2Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369907;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Ac4FKnRfofo50AiLHspJ3v33Gqb5bvmP88/Y9b2MMAg=;
	b=mERLgQtD1hcsxGwYOPzYb5VHQJsxByP4UPbR3pUT1OZGmm9BlvqgyX97tthfNdOBe5mf
	 ab6D+btw7WFMSZ0IsWNsegqoF4P62V+qieQcivLOqn3voaGz+yvpM3vJyhW1ehBlXzYQz
	 8vIUNZPJU9+a6YWvZgsmHscsvUA+5a7AUhZsmYUHTEGgmsEPGuIPk34SFKFhEg42Hvw7L
	 VtGl9QmQXvDjUJq+e8ZXPPYCCbxf3Oegbc3/UVGUQ8mGtmPgXj1TA3B2jZvl2+RntQ7h0
	 hVrI0nt5+vU8ykFlNJV8lUMe2KX4Sak091KCXdKbYb9Pk4CywAAoDcQEnZtquWUUn/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mFQSGiy0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.77
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazolkn19013077.outbound.protection.outlook.com [52.103.43.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4201606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 07:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4201606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mFQSGiy0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X6YjQtK5AC2bPlWxfbyVWJsWvDKAv3EZ1OiTz27LL7EZLsBKhJtnkT4ihaBdvWYy23N6Q4vR0hsOqi+xfP+u8H7ic2SyWZU+y7Khaa/JWLw2KRk+FUvKN1g8Z6YVZHZCyoM2iyLG2/ENcsM21k6zI/bCMNdYULJZt+QuokoTrz7iy6J+wPGSjMT9xn6Ss1MwF5b1TX0mL8roRWo7nMyUijJRjz2RD3KJ0Wsj5yiG8wcFCmSy3Aj4m5bMbOXorFSNcWw/O4g4cyepDM4oU8p1bBF6R0AW+S7RtXSByZx4lXQaAvL5i0+TzinaXTy1C7/2VQ4QdyDSCEU6AnCss0rjZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ac4FKnRfofo50AiLHspJ3v33Gqb5bvmP88/Y9b2MMAg=;
 b=oN7YU+5+hr5t1m1JdJlQgCYEeTwHlnIH2aw3ljaifhj3IsmpIs/Y4gdBHAL5YPouMANMNEJKDeLBvDlHqFe1UaeFWkozYGaRHS7Sb4+QqNXt2avViBjqt7hQ5Q6tj/eJYfWGMrSpPcCBa/cCxxFbx4gfsUEd+9U6d1Y/+abcWloC86AV3xuZwRAz5ViiNc7cqwI0ZuysD/8uEKBGCpIzu70v43wF+Ux1aGawvYr0EKx+XAy9o6U8rqwbJDRDjUORrKiiIvtrIELhG3bFSWzeeN2SkXccPUikgJxHzfHQ7Rclz9QDi5ca0rHToKSwmRxVlj7vCi7WVSdbGrHO0PgaVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ac4FKnRfofo50AiLHspJ3v33Gqb5bvmP88/Y9b2MMAg=;
 b=mFQSGiy0oCkYu5xUxG8YuLst1X4MU4F6Zn23sdNIoyifao7JphW4KoSmyKaFUlQyQohtZ8d7EPLeuaMiJQqkOx/L8QbjQK0b5PiesfaGUAUL4hkFZIL5p07CquB7xYjtH4or2PBVDJ5krEstOr6+bYPtiOAs1RtdgCvy2rhHzWnbjZLN12IRr07WkhoFsMzaC9EgssytfeXmI11Wn43hAbokC2kYJQ9SfE72DIU23KZCmFUX+xHlZx0/qdAa9OpobqZencmGY92ibmS01UbF89sGvrreeAOtay80KHgsjZ7f/AS6YVZ2Y3mQnCNjBX5nyfYKGRoX1O5q57MV6qPdTA==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by SEZPR04MB6598.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 07:38:22 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 07:38:22 +0000
Message-ID:
 <TYZPR04MB7491BF45EA209959A33E57E4F34A2@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Fri, 4 Dec 2026 15:38:14 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] RISC-V: KVM: Avoid saving and restoring host argument
 registers
To: Tan Chi <tanchi25@mails.ucas.ac.cn>, anup@brainfault.org
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org
References: <20261203115329.491536-1-tanchi25@mails.ucas.ac.cn>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261203115329.491536-1-tanchi25@mails.ucas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0053.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::8)
 To TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID:
 <d8113a85-e1b2-48ff-949b-602eb4933ab9@hotmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|SEZPR04MB6598:EE_
X-MS-PublicTrafficType: Email
client-request-id: fa73ca54-4de7-43ce-8e78-7dce2985a62e
request-id: 19da34a2-cf60-40a9-af09-08df51d99208
X-MS-Office365-Filtering-Correlation-Id: 19da34a2-cf60-40a9-af09-08df51d99208
X-MS-Exchange-SLBlob-MailProps:
	iS5pQZgsAQDZd5pLvsexcGXRgbvG27NWkIHlJ4u7WpUmD6Qt5sF7mdqY3u4LgEVqaR3nQIVGb++dphgDIyRvvJDLM0s0Qf2JZo7nduz3lN62llZXHK5EBmm2XwGsOkyznmMRG4vc9NaomuLFRNnJQYuzL2vhESmsOi+dVD4tZrJtROm/bwT4XN8LP+q3PsOQbPi2NeTS6gLZDYxmIiyJ4lqXYK2hbbcv2V8fz/4Jf4vFYnN52FGYUa1EZBxPkYgt/6QcGwrSFqX1Q22vfe2GkmAli3xb74Z43p7di81JJj0cAZrTtVKp9jYqMbhjq4o61Sd1K16GXk6U1WvW1Hgc3LYu7Dc9FC/lwoyCUG/IalS6uYqKf4A0mxE1gqD67hQKtHSIUerLw6nsCAa70of+BuPDRwnv456I631YkZcwDFqA4miKkqaH6ngOSI6Ga52H5jtl3PYCLlBMjyeKBDRxYjKZXjW/v1qqipVnPzSAej9vnQ5hqMxXmjjh2NAabJOxOH23CusJg5nZxnPalCZglAtlrI2oZViLWXKUlrB7YI0USYrj+oRhhHumHuPtazsHRIHqmwAuPnuhGst3oLZb8iJk4tJwpkYwUDuMduGH4aV3znKA4FeJtYDZOj741YZAZbcCSIfAbTaMuCyvcRRvXmP9DmYwRwdB1eo7hOcgMlcHlHHzxHyHlS3rHUHPa/PApX/xDhq5Rejh2trFdxZefezt3o3a35PjRe/43zQImp+F7UvOEUHMcJdT4d3b5RyRoyp+Nv6IdYeLonK0mQnGxxwK0Rww1r5VRYCQnIMtvdZF6SllxDtTvTcnuM6HxAzr
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|6090799003|5072599009|23021999003|22091999003|24121999003|55001999006|19101099003|4140399003|25010399006|19110799012|8060799015|3412199025|440099028|12091999003|40105399003|52005399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?bTJZMUE4SldUQU1HMkpIZDI3bWsxcHhoT3g2elBnSS9qUWovR1BRZU5Oa2pU?=
 =?utf-8?B?ZGJRT2VNUG1GbEswcForVzhYNmZLS1NRZFhyQXNxQkZiR1pyTUppMm5ZRjU4?=
 =?utf-8?B?ZGNvZU1FYzY1Qis3QlNNSi9SMGlXb3RJTlJLazRkTi9xUjJ2Q3Y1NXZvUmtL?=
 =?utf-8?B?S1NROHBQQUhQbzFjZXpwV0pvK0hSemd1OU9ndXV1Z01QTk5lYUg1TGhYQ1JR?=
 =?utf-8?B?S3lVc2w2VzRBYytoaVZHUnovdGtSeldLNWwxZU45UHR1WC8zUC9tVENiQ281?=
 =?utf-8?B?MGJYL21IMVo3OUtmV2w1cGl1aU5KdndPN1hHT3B5d3l1MllNWnliSHkwVWdw?=
 =?utf-8?B?VTNlVUdGbFVxMEVHWndlTHpMc0hESFZzcW1jTU44LzRjcTg1eFZHQ0RXenVh?=
 =?utf-8?B?VkFBMVR3anhVQm9BcTdCaVF3UXdiN0M4OWRBY2YxL3FHUVN3MnlobzdSOFQv?=
 =?utf-8?B?OVJiNWxDMjFlcjA0bFpDRDZ1a1hJNEh0ZHk2aHpSVGFocU9iOWZaL3NCU0tl?=
 =?utf-8?B?dEJyUVJ0NFV4Vm4yd09VaTlCalNjT3hkakdQVDdJbUhOSWdwMUh5VVplcWU1?=
 =?utf-8?B?OUYzenU5NjZxSmViTTVVYzlIU3hLQnBJTmxOVDJGQkhyd2dmVEpyemVwU0ZT?=
 =?utf-8?B?c2dvL2tMRXQ0VGhacklzZ1dNclBuT1lHWTUxODVqUDg1ZzFXQlRnUThteWxz?=
 =?utf-8?B?djFlU1hvRk12MVN6Wkc4dGpneStTMERldnBzaHJiMjBBVmhpNUM0YytLa3RS?=
 =?utf-8?B?NmszeURENHZTcExhaE1lMmk0T2dtUlFqMVQ2TWZpemZLUCtlMXVFTUVvcUhD?=
 =?utf-8?B?Y1AvclQrS1FHdTBUNzRJZ3VNRlBObG5vb3ZLRHNMLzA0anV5Wk10R2NqTXJF?=
 =?utf-8?B?Nk1SSWE1Ym5wbjY0NUNCMzFOWFZwN0VISldYdWJsUmlWZGttZDRRRnpRN0Nt?=
 =?utf-8?B?VDB3a2NzeWJDV21pZFZ2dTJwK01EY253U2RaeGVLNXQwd0Evb2trdmtpV1Bo?=
 =?utf-8?B?QjU2RHh1NUtsUGdYZ3JkWFNvRVpDenkxMDVrVG14bDBBeTJhMlhjMjBWWjBC?=
 =?utf-8?B?MHMrWko0VFVSWTJ5ZlpXalErek9RVzFac0lDR3U4Z1NXMUJQQUZJeG55VzAy?=
 =?utf-8?B?NFo1YnNSREx1TnZHUkZJQTV3RndJdm1TRVBMbCt5ZWlFWEZBV3hzZVhzYVVm?=
 =?utf-8?B?djROWkZ5TENiWUxyN2NJOUY4cW15ZiszcEdEay8rVlRmcDh0cnRjOHdscys1?=
 =?utf-8?B?WlU3dkJwaS9VS2VteDBpY1prellrekxFSGx0alRzMUEwTHdlZjhCTi8zWEZ4?=
 =?utf-8?B?ekQ3ZmU1Q1ZSaDJ6bnlENjVEa2o2OEF2RGNLWld3TTZQZnVINXBlSE1XRW9G?=
 =?utf-8?B?czQ5MUlvZzlEbVlaQVVaQmlnMUhyb21QRWVpYUlFWm9IZ2RqS3pLbG5DTGV5?=
 =?utf-8?B?aUVvSWNEY0U5WEVNa1MrZWhQZWhoS1l3SDhtU25RPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWt5cGRJMHRZZzNyMTQ4NU04b3dudGR0Y0VITFJSODQzcHB3V1RjRlg0Q1Nk?=
 =?utf-8?B?VDM5QWlwbkRBOUxIY2dGWUtTUXVRVFRDM3Z5bWFwUnpKZ25OaGIxUjVKMFkx?=
 =?utf-8?B?T01Jd3pCRWdoUlZRa1Z4ZEV2Yi8wa1FxNVFxSjVZRmdQT05XMXJHTURRalc4?=
 =?utf-8?B?MTFFRk9Tb2J0cUthSmNiaVQ1UitGREtkUUZ4UTE0UXJsNE83S25aNGlLSFNx?=
 =?utf-8?B?ckFuRk56M1lUSkVvMDJ3L1NMSVBESWtEZnljNThwUUppNllzQk1uejN5aVVy?=
 =?utf-8?B?Y21DUFJJM25tbHJPbHNyYk9ZUE9jOStFblA1NXpJUVVlNks0M0Z2b0V2SUJ2?=
 =?utf-8?B?TlVRbzJ2SnJZQTJRYWQxTHNDVjZNWUM0MTZIb1duZ0tBSmpyeTJjVWFpM2VT?=
 =?utf-8?B?SlZKMWRaSFhjdjhCV2Yra0hTZ1BCbjIxVlBqVE0wd1UwNVdUWVJDQS9KRFFa?=
 =?utf-8?B?dSs4cjZCK0Zzb2lqRW1BdzhNVTVySEgwZCt4YlpLWXFCakd3bHZVU3NKMTR4?=
 =?utf-8?B?Wmh2V1RlZ1Z0RU1UOVIxaTlVSzZUaDY2RWM1Q056TGdpM1k2UnpUVVBRamNZ?=
 =?utf-8?B?alFmRzBubW5jQXEvMk1YdjlPWE9hR3BWenBxcjNqK0s3T3ZNWjYvRDZ6SGk1?=
 =?utf-8?B?L0tPRTNHdzlVUDZoRkc4bkdidkpORkV4WEVyOE5wREdaS3REQm4venh2ZDhq?=
 =?utf-8?B?S2xYVm1KUndidkxyTUFrSUpnMFFlYjNtMmZMOHZEaVZ4NE1aMHBiV3Fsd2M5?=
 =?utf-8?B?a1U0TnhvaXA3d2duOVNiQkMzSFBxWmZadERoN29MMU5VbE52OHZMT1QwbVg0?=
 =?utf-8?B?TGphZ3VNZ3NBRHNFZk15bEFjYVBMYVZ4MHk3Wmx5Q25vT3BIV1NLd2NvT1lv?=
 =?utf-8?B?SWthbkhpSi93dW14QUlUdktkdkFmY0pJVzAybElEVEJyekpFT3oxVXBkQWJt?=
 =?utf-8?B?SkozdFNKbjVhcXY4NDR6NE1HcTZUMWd1RmRHM09aaTN6b1pOL2xxZURDdmpk?=
 =?utf-8?B?bUIrWnpqbjZNNlJVblk0N3Q2dTV5aERIaTZXVHJnMEorR2FZZWV6Rk9TdVE1?=
 =?utf-8?B?MVVLc0VYZFc2Vm1uYzZFUmhpbnM5UE8rOU01VFhTdlVncFBFcXY0YTNjQldy?=
 =?utf-8?B?ZFAvamYveGJmVGVTeUpMcjdiWEJzVlV5OTdSYjJna3l4M1J4cnA5ZTB0S0RT?=
 =?utf-8?B?ODBQaGx4ajZ0OTNNeVJWckJraU5jUWtnUEsyUTJXeG1rMG1nODNaeVhweVl1?=
 =?utf-8?B?L2pxbTFZeWt1dktBZEI5ZVZ5THRvRFAzYmg3YXo2K2ZDREZVdGtvUUUrc3JK?=
 =?utf-8?B?RVpiTmJkR2NXdHhrak9pQW9NYXN3Z0w0QzVWelFUT0QwOHVYelJhRkNVeGZx?=
 =?utf-8?B?eElLMGpQaEZ5WUhVaGhjQmMxbU9uUmUzcGpFb1UvYUU3Mms2VHBjMWlMR0Rq?=
 =?utf-8?B?T1hZWVB4ZzdINlBqUC9uN000eUxTUmVYd0pWRWU3M09yQUNmYm83ckM3aGJt?=
 =?utf-8?B?Uzg1SDJSMjg1eW1OcWE5ajZySWtjaDdjN0IxVXEzMFBNV2dNWitWRDZWMjZu?=
 =?utf-8?B?aGZjUDRKSDgwbnJjVndrdStQbHlEQWhlNjR6bTZyc055Ri9BM2xib2pZNENG?=
 =?utf-8?B?UnBGcWtGTjI3K1J0eDBwSW5uR2gyNkIvYzJEZ00yWEtuVEFVdVE1dzlwNG4x?=
 =?utf-8?B?S1JmNWlFNW1pWlRBZEJLU2dwNFkwOUQ0U01Tcjc2WWprR3I0WFlRMFpHNjk1?=
 =?utf-8?B?d0NQS1g3UWFsbGVaY29ldmYvT3E4Y0phOUlqdU5UZW8wSFdCVTdlRzNlYmYx?=
 =?utf-8?B?eWVYS1YrTUJRVlgrZHB1U3cvdk1pKzJXQlp4WVRDdDhHQnFhQVFzeGNoZkJR?=
 =?utf-8?Q?/6mqcZhz5gTZH?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 19da34a2-cf60-40a9-af09-08df51d99208
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:38:21.9757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR04MB6598


On 12/3/2026 7:53 PM, Tan Chi wrote:
> Host registers a1-a7 are caller-saved according to the RISC-V
> calling convention and need not be preserved across the world
> switch, including the NACL path.
>
> Remove their redundant save and restore operations, saving
> 14 load/store instructions per guest entry/exit pair.
>
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
>   arch/riscv/kvm/vcpu_switch.S | 18 ++----------------
>   1 file changed, 2 insertions(+), 16 deletions(-)
>
> diff --git a/arch/riscv/kvm/vcpu_switch.S b/arch/riscv/kvm/vcpu_switch.S
> index 47686bcb21e..6613451fee1 100644
> --- a/arch/riscv/kvm/vcpu_switch.S
> +++ b/arch/riscv/kvm/vcpu_switch.S
> @@ -12,20 +12,13 @@
>   #include <asm/csr.h>
>   
>   .macro SAVE_HOST_GPRS
> -	/* Save Host GPRs (except A0 and T0-T6) */
> +	/* Save Host GPRs (except A0-A7 and T0-T6) */
>   	REG_S	ra, (KVM_ARCH_HOST_RA)(a0)
>   	REG_S	sp, (KVM_ARCH_HOST_SP)(a0)
>   	REG_S	gp, (KVM_ARCH_HOST_GP)(a0)
>   	REG_S	tp, (KVM_ARCH_HOST_TP)(a0)
>   	REG_S	s0, (KVM_ARCH_HOST_S0)(a0)
>   	REG_S	s1, (KVM_ARCH_HOST_S1)(a0)
> -	REG_S	a1, (KVM_ARCH_HOST_A1)(a0)
> -	REG_S	a2, (KVM_ARCH_HOST_A2)(a0)
> -	REG_S	a3, (KVM_ARCH_HOST_A3)(a0)
> -	REG_S	a4, (KVM_ARCH_HOST_A4)(a0)
> -	REG_S	a5, (KVM_ARCH_HOST_A5)(a0)
> -	REG_S	a6, (KVM_ARCH_HOST_A6)(a0)
> -	REG_S	a7, (KVM_ARCH_HOST_A7)(a0)
>   	REG_S	s2, (KVM_ARCH_HOST_S2)(a0)
>   	REG_S	s3, (KVM_ARCH_HOST_S3)(a0)
>   	REG_S	s4, (KVM_ARCH_HOST_S4)(a0)
> @@ -161,20 +154,13 @@
>   .endm
>   
>   .macro RESTORE_HOST_GPRS
> -	/* Restore Host GPRs (except A0 and T0-T6) */
> +	/* Restore Host GPRs (except A0-A7 and T0-T6) */
>   	REG_L	ra, (KVM_ARCH_HOST_RA)(a0)
>   	REG_L	sp, (KVM_ARCH_HOST_SP)(a0)
>   	REG_L	gp, (KVM_ARCH_HOST_GP)(a0)
>   	REG_L	tp, (KVM_ARCH_HOST_TP)(a0)
>   	REG_L	s0, (KVM_ARCH_HOST_S0)(a0)
>   	REG_L	s1, (KVM_ARCH_HOST_S1)(a0)
> -	REG_L	a1, (KVM_ARCH_HOST_A1)(a0)
> -	REG_L	a2, (KVM_ARCH_HOST_A2)(a0)
> -	REG_L	a3, (KVM_ARCH_HOST_A3)(a0)
> -	REG_L	a4, (KVM_ARCH_HOST_A4)(a0)
> -	REG_L	a5, (KVM_ARCH_HOST_A5)(a0)
> -	REG_L	a6, (KVM_ARCH_HOST_A6)(a0)
> -	REG_L	a7, (KVM_ARCH_HOST_A7)(a0)
>   	REG_L	s2, (KVM_ARCH_HOST_S2)(a0)
>   	REG_L	s3, (KVM_ARCH_HOST_S3)(a0)
>   	REG_L	s4, (KVM_ARCH_HOST_S4)(a0)
>
> base-commit: ffdc855900a894034a63a46d699e0326dea3c991
