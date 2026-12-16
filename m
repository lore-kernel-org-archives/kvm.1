Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797433141;
	b=34dwlPkgUxSPpO4b156LUWz5lxWAE4FW+p93E5Ny0QZb8l0ce8HCfffFC6rp1b4lpA48
	 q+Hv1oXdz+Xb2PhulkyviQBegAvecKGWcpskyrseABLgVTIw3MhpJeCQFypUOCs9Swl/d
	 NpTEJP1oRdNDwrZxF8MfRkm4QteBKVQhaMPupJ+W+mu7TYFBfKiZYtg8Tfu55q6Eo8TZG
	 CmqXghnA0Hfc7qt++HuUpdGjZLli8UUIJuu2IoTlex/7xxkZjD5c7PDpaNq6/edTeAZBr
	 PY3zP4LcQxs/b8tywjH2lxKs6dn4UHli0ULRnOgb/uttFMB0D74MzmFNzRxxmpAkIuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433141;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=yRCL6EKJi/oTDLIhX8glQb4hmAEljO/MjQIXAOyAfEI=;
	b=yA5WohfcIVSVgTVzgyRIuQCM0cSdg72bN6kCtjFmG/EbJia3hiKvsyLU0t1tL4YxYGsh
	 nTb22AJahPeAnwiqV5/XmBMHpI1oAgLRIXtTRzffzDo82ny7h1wKDvgyWXvIcJfoHuxbM
	 4E9WqOhDqAD56jk0CSipRe4DqtvfISkioU1eTccpayZAX3SYDM6d2w7+A+naAbgTOeKkZ
	 ZbjKHU9c9+llz5TaBGFlwXt45l2Sj5MOAdpvAvIMo8Df+6biDKv0x5Ud2XNgyrAIXO61T
	 UAt+GJAtpVcrA9th98ZwpNC2qTOAXmzYkm6Y76BjksFueD94mNhKjYQt5BBbCnD2Nhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hfL6MoNL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.36
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012036.outbound.protection.outlook.com [40.93.195.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB68606A31D;
	Wed, 16 Dec 2026 14:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hfL6MoNL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tWODTzuNPJLfQ3DF5/FCv11NtcyJ0CC0jT+k6RujePM6BvaERMxwtLQjYvn6VrTzdDLy80hqe1pH+mlPqGzEPuyKyn0j/6Q7TN+Tz39Wh1WrFiezhsPBSJEyQJ6DDx7YMvSqfGmJzfraFfmxgrxrfeZWKRwARp6oIEBc0gthpxO444PcTv9siLwLOlUOvjgDwmeqOqQyYzzqU58ya2e//FV1GVz3JQaj1pijYr223nXv/uorZfWiTsfz29DOQfLG4Yjx6D2UgTnEeIR914pc3h3+o9PtHwDs5RCK5/cVJUsP3T1L0YEJ+sppisrkAhVFiC7bW8OPoTxDIaSpQWmqqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yRCL6EKJi/oTDLIhX8glQb4hmAEljO/MjQIXAOyAfEI=;
 b=eAYsC+2IM3VXMLI3Cw25cyA/D3FC8eeLjhYejQYaYorkA1JHvfdCwwbiur2rnF4abgc9L9i3poInBwIyAJuk+dlizH/PqYfAzLLPghlf4JIpdIt0YXtSXhmr7k8elOPBOmrJjF/hjd0fixUXtSmra0KaKVb+8pyl5Zny0UL9RQ1EPn4iQc7fxQztBgHXKjXFglWtgigVQhQ2Dm/hf08VeY2nsi5uxcfnkZkeK3ahm46gjeSKMxJDxWF58d1gBRVeGsXnuAzZqZzXOh6czNnQyBszHFz/kJmje6/B7dA7gLCNIMJYELCbQZbUfXRrubg/afh08vQKcKj2mRizBliR+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yRCL6EKJi/oTDLIhX8glQb4hmAEljO/MjQIXAOyAfEI=;
 b=hfL6MoNLPJO4/clOZsplyyzEaOi4vM0+8Nx9tvK5HFE/icrsjG2oGhOcvqaFB3sWNdFoBJjBBaZmBquC/QdW9yaCJQve8YcVXV1PfKulGHzbsvHTS49Fz+JuP0Hn+SDYAAe88aQEK8oo+7sTQJ4uTl6xlZOa60CGr7udt3ZzFXE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL3PR12MB9049.namprd12.prod.outlook.com (2603:10b6:208:3b8::21)
 by SADPR12MB032656.namprd12.prod.outlook.com (2603:10b6:802:107::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:58:56 +0000
Received: from BL3PR12MB9049.namprd12.prod.outlook.com
 ([fe80::ae6a:9bdd:af5b:e9ad]) by BL3PR12MB9049.namprd12.prod.outlook.com
 ([fe80::ae6a:9bdd:af5b:e9ad%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 14:58:56 +0000
Message-ID: <40f18cfc-2474-459f-bf1a-7332081cac8c@amd.com>
Date: Wed, 16 Dec 2026 08:58:52 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] x86/sev: Add per-node RMPOPT windows for >2TB
 systems
To: K Prateek Nayak <kprateek.nayak@amd.com>, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, seanjc@google.com, peterz@infradead.org,
 thomas.lendacky@amd.com, herbert@gondor.apana.org.au, davem@davemloft.net,
 ardb@kernel.org
Cc: pbonzini@redhat.com, aik@amd.com, Michael.Roth@amd.com,
 Tycho.Andersen@amd.com, Nathan.Fontenot@amd.com, ackerleytng@google.com,
 jackyli@google.com, pgonda@google.com, rientjes@google.com,
 jacobhxu@google.com, nikunj@amd.com, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev
References: <cover.1796076281.git.ashish.kalra@amd.com>
 <f519de76c09b2ebcb8dbe8ec584abc5b07571431.1796076281.git.ashish.kalra@amd.com>
 <ab3812be-91f4-4ae1-8087-fe199630d829@amd.com>
Content-Language: en-US
From: "Kalra, Ashish" <ashish.kalra@amd.com>
Autocrypt: addr=ashish.kalra@amd.com; keydata=
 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
In-Reply-To: <ab3812be-91f4-4ae1-8087-fe199630d829@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: SA1P222CA0072.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:2c1::28) To BL3PR12MB9049.namprd12.prod.outlook.com
 (2603:10b6:208:3b8::21)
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
X-MS-TrafficTypeDiagnostic: BL3PR12MB9049:EE_|SADPR12MB032656:EE_
X-MS-Office365-Filtering-Correlation-Id: 184a458d-95a5-451c-dae5-08df5b851b98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|921020|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261022115727099003|261028144727099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	sK7Jl8UTRZpu2qzPQULkefuM8gX9P5KH+8Ywc7bz82yOOH+nSkc482pNaEXOWZBqx6Sp7K8JDytuBRgxTvOkKjHuacSZecsXXld11nRVmaW6Bshyku41yffNTVdaMkbZsikDSRo59wHXTt/b/Gk9OmJiCUrNnMPgJZWNpHq/Nml8rEyWkTJGOLHSncAQnr0oWycLsx5ppPnacnGXCt7VGNo4cH5MGYfv4RAvT/zzTgxMvUxUwNuEg1Gnk0z9BN72eguKCTJ7FQkjUBa3w3n8zCzA7Xfefxh0BybKFS6u9AUBKq/H1oj/QwldSiXMP9tFJTUBVINxSr5luouzaqDwgLQgqf9qdNtGeDNDROi20hLiRD0G/fLtbv5k/GrFCZ2jBKq7ZnqKp7PaYSX/aJqvNyPc3ItfHOQHJqkYQlvXmHYvyD0LH53mxFMhta43kXHBUHtxsGJ1OgLlAL/D6PDKakZnVxr/3VrBqK2hm2Os6qye2oF5WM2uoGxiFc3dlLqlep0b2O13d+Wbt1LscHaJgMQehf2HGSotiHr4+wplAAp2xODsQu1335R5R1ae443WTfENDR1wQi/oddBLOkzdpQPYGKF7A3Oq7RRlWDEtofJ9lpjbnHU0Ia8mpyWLXGGb/GwlLd+KaRr0QVyuv9cBkw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL3PR12MB9049.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022115727099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RS9SRmsrVGpWa3U3bjNzcllxT0JGakNFbWVDR0RhTFg1MS9rV1BmSmNvUHp4?=
 =?utf-8?B?RGNYdU02RUg4ajFUV1dPRTM0eWVCbmk0bXRwckxUQ2V3UWdnWWRkdHNZY0Z6?=
 =?utf-8?B?ZFRiNFBqYThRV3NuNU5HaUlCbGJRTW8xbUtacDllL3lUWjBxTU1Temhjb0xh?=
 =?utf-8?B?Q0tDUWdMK2tDQ2llb1c5NzA5RzBuc1lsRWdSVWdnTXJRbDN0cHdXRG5iMXpm?=
 =?utf-8?B?NndqdXd5dklNVnRSeWc2Ry83SmVVdzlQSnhpWC9lbWRkSS9zSWx6MGd6d1No?=
 =?utf-8?B?Tm5kRUpySGFtNFRRR1N6NiswdDBXK1ZsNXlKY2MzeURvNXM5QWhDcmNPTmVH?=
 =?utf-8?B?d1lZaTlyTUp3YU4vS3MrSW5vWWpHaE9SamJSTnlIYUtIN3ZXL0kxaEhVMUNn?=
 =?utf-8?B?MitJUHRwWXNUa2JDaEZVenRmYUdqVnloVUgwNXhKV0dhYXN4SVJWUFBnRzBh?=
 =?utf-8?B?UDRGQWFhU2FkTHJxcVNqRGtlUE4vb3Bab2VKcFVsZ0JKQWdYdHhrcUxXTE5m?=
 =?utf-8?B?SStEYU9DM00yejlFNXAyRkQ3aURCaFl4TVkvSDJMWkdSVFBtdGdYTkFRcUxa?=
 =?utf-8?B?ckZFbUpIcmkyOUVHM0pzQTBrRHk0Qm9RazZuU0Vzd3BqZFllM1p6TVllSlZm?=
 =?utf-8?B?ZXNGMVRwRDdwNW9Nc2s2NG5TczlkdTlmMjRLZEdZUmlaM0VhM0JIbVUrVzBu?=
 =?utf-8?B?blNHYkdGNlF6UVBnbEN4aDZOZlRDR0xCZVN5dyt4WXVpYkdibkE4R0YzV0J3?=
 =?utf-8?B?cGUvOGphMmtWL3h4aWNGMDBpVi82YTd1NDU5MDU5WWdDS0FGeldybFRoR0Rp?=
 =?utf-8?B?cStyV1hNT2E5YzBhRmpUTm53dFlMTmNLdzRNektMa3JlU1ZsTDdzVUNZeEUy?=
 =?utf-8?B?SklrM2tVcmhDK3VrUzdOY1JHOUcvYldHTzZ0MlIrdUV3T1ozMG9ubGgxbDI2?=
 =?utf-8?B?c2lZbVlZU1pLazNveVVFV3ZFUlNoY0U4YzdBMzE5VjluQ1lHS2g2WWM4L2NJ?=
 =?utf-8?B?VXRadS9wVjFVdjNPMVBkOXJSNjVnQVlOVHNScjBIS21HVmp6QW1tTzVLM1Zp?=
 =?utf-8?B?U1lsY3ZseStsL05pZmovbklsdTNGYUcwb3o2RGRGVU82MFJpVmJqbnlEZUc4?=
 =?utf-8?B?YlZlVjljUmVJbWkvUzZsbDhaaEpZZ25EeENTWVM5Ky9kTjNyMjlqS09xZHlS?=
 =?utf-8?B?UnRkZ2s2MXdtMXJ4dW5JbWRkMFZQVG8vak9Wbi9NZTlya2J2TS9tWUZjMjQ0?=
 =?utf-8?B?MERSUzNOMTFFem5oekdHVHBsUG9kVFZ3MGR1NHpSZ25VUWM3UUJ4azZham8y?=
 =?utf-8?B?b0QyQS9Vb0huMjgva2U4RS96R20wVXdSUXlJcVJmaTE2SlplRllOUlltSFpl?=
 =?utf-8?B?S2swU1l1TG4rM2ora1JnVFA4dEkzeHFlbUxuMVd2TmIxQjU1TGlCUHg1Y2Zr?=
 =?utf-8?B?VFdyOVA5d1FHVGNVUUJMT25FUEZ1bmQyUGRMeUxiNWtwU0cvSzl3NndZYjBh?=
 =?utf-8?B?T0xxa1dXNGpLLzk2K0dxWXZnRThGZG9tQUVNRy9aQVVNOERqcWRLM1djTHIz?=
 =?utf-8?B?UHZ4NFo4OFhtVTk1d1JRdHpsZWRSZjNURG5qNXVNN2ZkanRYYkMyOXMvSU1O?=
 =?utf-8?B?cCtrN013cEpkekMrcWxRdGh6N3RTTDhOVXV1bWtxQ1BRKzkrblByaWZMc0tJ?=
 =?utf-8?B?dVgvSUVHQ0VSUnNRblZIQzJCNE9CUVNVbHg1ZzRFWVhCdDlCTzUyeEthTDVQ?=
 =?utf-8?B?Q1FVQklaa0V6aEJUYVR0OC9DMEJDYVZzSC9lVGNKYXBPMUc1b0JYSWJQekJL?=
 =?utf-8?B?b200TllMRzdDTC9ZNjhZRStJNWJ3aVQweUFaOGxqb3B3LzJSejhvVXNNODVa?=
 =?utf-8?B?dFhRdnVabHAvRnJKaG1XODNiVGJFcVprOE94N3ZIU3E2MWNTVVlmbnliUmxD?=
 =?utf-8?B?WGZES0prYWtXOGNQd1A5NVJFZFoweE9KQktta2tEV3ptWFRUN0Y4bUVxSDJV?=
 =?utf-8?B?Tk5pWlFsN0FQNzduWmtkMnNzVnY5ZnRPVG0zVmVpMnh1TVZmL0labWRxQWJ1?=
 =?utf-8?B?QnE5M0RRTGR5Q2hGTEg5Mzl5WkFBaDJQc3l6QWxlRktvaUUxZ2ZWUkYrYURl?=
 =?utf-8?B?ZmpHRlhPeEQ1YVphdUxoaUwzcjAwTUJ5cHRhalAzMzBRa3FtRFZvblJyVE9E?=
 =?utf-8?B?UWpwYThNeTFaTXF1TVpTZFdOT3RSR0xBZndPdE4vYXRoNFY0dTIvcHBDalAx?=
 =?utf-8?B?cGkzcUpTSmJtV3FINjNyL0xQWHFpK3I0dEtsNkc2UXF3aGtMbHdtbURlNHRy?=
 =?utf-8?Q?ngqfC6cev+ODOhEHnb?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 184a458d-95a5-451c-dae5-08df5b851b98
X-MS-Exchange-CrossTenant-AuthSource: BL3PR12MB9049.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:58:56.3112
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cA3XEYszsjUjirS5NlTCtzIYai/3yCahzL1VYoCpmWuAvlY3PSzETLbJ7lPM4/ho8eqbRVT+gnZJXr3TRCj/UA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SADPR12MB032656

Hello Prateek,

On 12/16/2026 12:25 AM, K Prateek Nayak wrote:
> Hello Ashish,
>=20
> On 12/1/2026 4:21 AM, Ashish Kalra wrote:
>> +/*
>> + * Return the 1 GB-aligned RMPOPT_BASE for @node: slide a window across=
 physical
>> + * memory and keep the base whose window covers the most of @node's own=
 memory.
>> + * When all of RAM fits in one window, use the start of RAM.
>> + */
>> +static u64 rmpopt_find_best_window(int node)
>> +{
>> +	u64 first_gb =3D ALIGN_DOWN(PFN_PHYS(min_low_pfn), SZ_1G) / SZ_1G;
>> +	unsigned long own =3D 0, dist =3D 0, best_own, best_dist;
>> +	u64 base_gb, best_base_gb, gb, last_gb;
>> +
>> +	if (rmpopt_single_window())
>> +		return first_gb * SZ_1G;
>> +
>> +	last_gb =3D ALIGN(PFN_PHYS(max_pfn), SZ_1G) / SZ_1G;
>> +
>> +	/* Prime the first window. */
>> +	for (gb =3D first_gb; gb < first_gb + RMPOPT_GB_WINDOW_SIZE; gb++) {
>> +		if (rmpopt_gb_to_node(gb) =3D=3D node)
>> +			own++;
>> +		dist +=3D rmpopt_gb_distance(node, gb);
>> +	}
>> +	best_own =3D own;
>> +	best_dist =3D dist;
>> +	best_base_gb =3D first_gb;
>> +
>> +	for (base_gb =3D first_gb + 1; base_gb < last_gb; base_gb++) {
>> +		/*
>> +		 * Sliding-window optimization: the window advanced by 1 GB, so
>> +		 * rather than rescan it, drop the region at @leave that fell off
>> +		 * the bottom and add the region at @enter that came in at the top.
>> +		 */
>> +		u64 leave =3D base_gb - 1;
>> +		u64 enter =3D base_gb + RMPOPT_GB_WINDOW_SIZE - 1;
>> +
>> +		if (rmpopt_gb_to_node(leave) =3D=3D node)
>> +			own--;
>> +		if (rmpopt_gb_to_node(enter) =3D=3D node)
>> +			own++;
>> +		dist -=3D rmpopt_gb_distance(node, leave);
>> +		dist +=3D rmpopt_gb_distance(node, enter);
>> +
>> +		if (own > best_own || (own =3D=3D best_own && dist < best_dist)) {
>> +			best_own =3D own;
>> +			best_dist =3D dist;
>> +			best_base_gb =3D base_gb;
>> +		}
>> +	}
>> +
>> +	return best_base_gb * SZ_1G;
>=20
> RMPOPT can optimize any 1GB range right? Is there a reason why we would
> like to always want to RMPOPT a contiguous 2TB range from a base_pfn?
>=20
> What I'm getting to is, can't we just start from local node, RMPOPT the
> range given by get_pfn_range_for_nid(), find the next closest node,
> RMPOPT that, and continue until we reach the 2TB limit? Is it an
> overkill?

On optimizing the local node's range and then the next closest nodes: a cor=
e's window always spans the full TABLE_SIZE (2TB) from its RMPOPT_BASE and =
can't be shortened or split, and a core can only hold optimization state fo=
r the 1GB regions inside that window, since its table is indexed relative t=
o the base. So the only real choice is where each node's base goes, and the=
 2TB limit is per core rather than a system-wide budget.

Setting each node's base to the start of its own PFN range is close to what=
 the initial/first RMPOPT series did : enumerate the nodes and point each n=
ode's cores at the start of that node's memory (per socket when a socket fi=
t in 2TB). Dave Hansen pointed out that this wastes coverage [1]: for a sma=
ll node, node_start + 2TB runs off the end of the node, and at the top of R=
AM into empty address space, while nearby memory below the node stays uncov=
ered. It also doesn't handle nodes whose memory isn't contiguous, where get=
_pfn_range_for_nid() spans other nodes' memory. His suggestion was to searc=
h rather than partition, which is what this patch does. The search keeps ea=
ch node's own memory coverage at the maximum and uses NUMA distance as the =
tiebreak, so the rest of the window lands on the closest nodes, which is th=
e local-then-nearest ordering you describe, expressed through the choice of=
 base. (The one change from Dave's suggestion is ranking own-node coverage =
first: on real hardware a pure average-distance score could place a corner =
node's window off its own memory entirely.)

https://lore.kernel.org/lkml/b41a2b0f-3ca7-4f2a-8b71-5e8e189b41fa@intel.com=
/

>=20
> Also shouldn't we first RMPOPT the range where kernel is mapped? I'm
> assuming that speeds up syscalls from remote node / kthreads running
> on the CPUs of remote node.

On RMPOPTing the kernel's range first: the RMP check cost being removed is =
on writes, and kernel text isn't written. The write-heavy kernel memory (pe=
r-CPU data, stacks, slabs) is allocated node-locally and is already in each=
 node's own window. Forcing every window to also cover the low memory where=
 the kernel image sits would pin all the windows to the start of RAM, which=
 is exactly what loses coverage for nodes above 2TB. On <=3D2TB systems it'=
s covered anyway, and on larger ones node 0's window includes it.
>=20

>> +}
>=20
> [..snip..]
>=20
>> @@ -674,15 +796,19 @@ void snp_enable_rmpopt(void)
>>  		return;
>> =20
>>  	/*
>> -	 * A core's RMPOPT_BASE covers at most 2 TB.  Program every core with
>> -	 * the start of RAM to optimize up to 2 TB.
>> +	 * A core's RMPOPT_BASE covers at most 2 TB.  Give each NUMA node the
>> +	 * window that best covers its own memory and program it on that node'=
s
>> +	 * cores; for <=3D2TB systems every node resolves to the start of RAM.
>>  	 */
>> -	pa_start =3D ALIGN_DOWN(PFN_PHYS(min_low_pfn), SZ_1G);
>>  	base =3D rdmsrq(MSR_AMD64_RMPOPT_BASE);
>> -	if (!(base & MSR_AMD64_RMPOPT_ENABLE))
>> -		for_each_cpu(cpu, cpu_primary_thread_mask)
>> -			wrmsrq_on_cpu(cpu, MSR_AMD64_RMPOPT_BASE,
>> -				      pa_start | MSR_AMD64_RMPOPT_ENABLE);
>> +	if (!(base & MSR_AMD64_RMPOPT_ENABLE)) {
>> +		for_each_online_node(nid) {
>> +			u64 nbase =3D rmpopt_find_best_window(nid) | MSR_AMD64_RMPOPT_ENABLE=
;
>> +
>> +			for_each_cpu_and(cpu, cpu_primary_thread_mask, cpumask_of_node(nid))
>> +				wrmsrq_on_cpu(cpu, MSR_AMD64_RMPOPT_BASE, nbase);
>=20
> Shouldn't this preserve the MSR_AMD64_RMPOPT_TABLE_SIZE bits? I
> thought those bits were read-only and this write is clearing
> them no?
>=20
> Doing a FIELD_MODIFY() for just the MSR_AMD64_RMPOPT_BASE_ADDR bits
> from the original read might be safer here considering potential
> future extensibility of that MSR.

Those bits are read-only and set by hardware, so the zeros written there ar=
e ignored. This is the same write format the base series uses, and the scan=
 in patch 1 reads TABLE_SIZE back after this write to bound each core's win=
dow, which is how full coverage was validated on the 3TB system. That said,=
 a read-modify-write is more robust if the MSR grows more fields, so I'll s=
witch to FIELD_MODIFY() on the BASE_ADDR bits in the next version.

Thanks,
Ashish

>=20
>> +		}
>> +	}
>> =20
>>  	mod_delayed_work(rmpopt_wq, &rmpopt_delayed_work,
>>  			 msecs_to_jiffies(RMPOPT_WORK_TIMEOUT));
>=20
