Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690073;
	b=VO3v4kG2J/uYPyhVVzIQp+oQuz2MeEfr36Saw5tUs7zSdfI500mFGiISaeTLlbnJCB2U
	 GJ+z4rCFpAzPBSp9tNaGGpa1gPVF7gDQj9YUGz9o/bV9i2HoSDZZiIPNT9mRz6pkFvPxI
	 FcUetaS5/ITWvGcwAOrQyoTfEkvd/4mymZxDkzbMplD+/3ZuleRGruXuVECljnAPweWbW
	 q9azYh72tbHdHAnjhOSJ5hTMTNxPRf4hKAdQArh3js9mhIjhVb93WsDNT2oZhY8XLIrpn
	 UL2VxV9g0WPj79TNxOBhc1TmbharjkxJWetmNCNbkqsLlSJtMsVaI7mc7INNwV5mbXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690073;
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
	bh=ETWhiIUf6CG7y+3WDYomXWyL45UQj2al8evYWqAO7wE=;
	b=QV7DGC98xF0vgUIWCG+N+LX9OXrDW9SjpbTn1Ks3jENe4q+IvpmPNZgGh4N0YUy/apCE
	 vDrLFOC6OBQXc9xmfTU2SG4ETaSaA2lb5VuKKqqoQz4hQAtogEevUyffyTu9U1QOitgbK
	 QGw3G8k+HyF26y3DswrC5V1w9de8RJlNHF2vQKiPKrWruIDEekvID9bl0+G4dwdxQFJiB
	 wNu2wgzJ3NWimKFkqJ3GrTug/Vzsx+qCVGcl1r3DzOOLlybcpRI1WphinyL4sI1dgnVW7
	 SOCCyQZPuNibgcdHildcqE++1UiFK0YekFwCkniqGrWLRqoGJMOGCgK9vE0JZVYfl/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UI5wAogM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.21
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011021.outbound.protection.outlook.com [52.101.52.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BD0606A69E;
	Tue,  8 Dec 2026 00:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BD0606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UI5wAogM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E0rOX0LMVVHHWBdLQX0diKy1q7foegxtNUjXAkgcD799IWUiYW1PILZupj0NHwNWRZTPd7tWwLnCJidgPHMxcCv4WYuT4IjAyv40YDkifWf62cxWP7Kf6oqdtYNSkHJQ3bgLZMNa+rSEReKmPCVT0JW8anjnyGPTHw3kNn/ah0N/1qPy4LIJL/KIaaUS3nMbu2zzrG10AEZ044HIExgwIbQ+k8T836YWp2yUdr7F3631JV/BwZH8rpBOWeSxBL2EMcY6uULWeRlfQLAVa/ZJHIfxWtOPRUNzYhlJubl6Cxs5poW1tq2qPTZFfs56+kGyknr+m2bD98RCf+Oj7c6g3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ETWhiIUf6CG7y+3WDYomXWyL45UQj2al8evYWqAO7wE=;
 b=VbQERZ481N+thN6JVUsP14ellysmPwRc4YTl3rMKeQYeeNJRPvvDfHfbm5XaT8j9vuixEn98W/mAJmnmn3sbaNcB+kYnwzIghW6ld1yKs/fZJnoHhc9jq4rTiA62X4lqtNbXy7xONjc4hTWCbhCEn4CEM743fiFM/dKLNUQWg2l9LG1vm81uUhm+0DROGnzeP/7o2nL4ic2lqESclUSeu5wMwz4dIWL2dvLwRy9vZDvS2mX9N6d1Lyd1sFy22rv+892bDcajQvjFRpWsV0172vZot/pbCcpLWRHcc6fwnTTJoCQtH/eYVyovd1mlsCPnMztbGLYfxQuXqpMXpncFyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ETWhiIUf6CG7y+3WDYomXWyL45UQj2al8evYWqAO7wE=;
 b=UI5wAogMvtOuGVPCZ4wvf9kEmy0Isc7RB9KYBFdyT8p/ACNw2TK3YZAI8Suxq8X3TXaV5hhuM6IeccEvwMYgPmpkJYD6bHF7VKBWYEbH/UVEMDIdOG64rnE7CuUkNRTfVSUGxhL6WzfPzhSOK2Htm77BfFafHYaImCJaOuG3wg8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL3PR12MB9049.namprd12.prod.outlook.com (2603:10b6:208:3b8::21)
 by SA3PR12MB121967.namprd12.prod.outlook.com (2603:10b6:806:58a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:34:29 +0000
Received: from BL3PR12MB9049.namprd12.prod.outlook.com
 ([fe80::ae6a:9bdd:af5b:e9ad]) by BL3PR12MB9049.namprd12.prod.outlook.com
 ([fe80::ae6a:9bdd:af5b:e9ad%4]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 00:34:28 +0000
Message-ID: <194f2a62-32ce-4d93-bee0-0b4b198d3f75@amd.com>
Date: Mon, 7 Dec 2026 18:34:25 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] x86/sev: Handle DR7 accesses in the #VC handler after
 GHCB teardown
To: "Nikunj A. Dadhania" <nikunj@amd.com>, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 thomas.lendacky@amd.com, Srikanth.Aithal@amd.com
Cc: kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <4f8dc645aafd49c65dfa5456f097b4d3122862e4.1796158168.git.ashish.kalra@amd.com>
 <896e1333-9407-4028-b188-160dd40f0c3e@amd.com>
Content-Language: en-US
From: "Kalra, Ashish" <ashish.kalra@amd.com>
Autocrypt: addr=ashish.kalra@amd.com; keydata=
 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
In-Reply-To: <896e1333-9407-4028-b188-160dd40f0c3e@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SN7PR04CA0013.namprd04.prod.outlook.com
 (2603:10b6:806:f2::18) To BL3PR12MB9049.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL3PR12MB9049:EE_|SA3PR12MB121967:EE_
X-MS-Office365-Filtering-Correlation-Id: c64267f2-b6ca-4456-f539-08df54c3045b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261102123227099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	MnPNialDX/oIjTJzoSeLSQJjAxAE8COv8JNp+Iy0WyZWCNKhuly+BEtkQSjpJI+D9tE3z8neopW/+9TSX3xyQxuAlfDbZxl+5z/eehFcSax7N21gBOsE7Gq3ZtPIGLpBIjBGVVbfo1C+XLMtBGfrCU4V+P2ZAKXhQsm5luZq7bkMlxUVGk6TmkWeXRxD2D5o/nDyGiWnuX5RMsBeT/kIEjNppC3QI8cB/OE4tacHMHxnP+N5imFSFJHDpA4lc+ZM/7mm9z25quz80kc1bpAT5iwJqejbWJ/HXmuN3GLAhS7iYGU5c5p8L3lTCHw9IvDF9TbvzHEnuvfy1A8z48Ni108LhDnZ3WCrAowr0fBwo/bnI3sr/uDYk61DD5Yws9fk10wtu6xP7ZXlaM5kRzSDNZfhwCWo+H7kmQVAEoUPN2nVafiWcZxNUW6gOL8rb4QyZSqIx6C3BVjrg/2No1erXq/T7rD3rdXKyHF+S+b5xa5XV1SO8gBaC8Sw4tHnK+7TZsvRKPZO5/AfgFG6tPOLmag3ySFoLwZcXeNoFgGccluoHTr1EaUM8gelp55HSfR5j8G8NjLGim40avhACd0MjnqQYfOEI+/Xq+X74wqQAVO26le7QJxSj7/G0tenVWAU/iWg59MzEp3caXi2jMAA52cJkNxdzQ1yFejvybnu7hQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL3PR12MB9049.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QXNFcm8yN25xZE9qZHJhRUZaN0RaZC80NURSODFRTzkzcG05d0daRVYxUjFI?=
 =?utf-8?B?R3N4enJxSW1MWW9CYjJoejhTUENQSVRYZVo3d1N5VFFXYXluQWdSRk5rVlJ0?=
 =?utf-8?B?S0l4ZHBrTVNpcW5mSFVraDhrTk1zWmszcWZTQXFsZkJUQThkQUhSUm5Hb0lT?=
 =?utf-8?B?azNBWEtNVTZyYXBxQXJycEpJUmUrdCtDd3FaUUkyem9jdGlGVFdnNFFxejlX?=
 =?utf-8?B?bmpZUFFJRCtTUTg1T2xoRkllYnpuNHRJSTdGT2hFU2RxRFdNYnZMazJUQmEr?=
 =?utf-8?B?Tkp4ajNia1FHbVZ0emlGV0RwcC9Rd3RtRzBtZC9rdFFUK2s1WndlSWgxeVNB?=
 =?utf-8?B?L2xlZUVNV3EvcmZIZ1Y2NE83alBjZHIxdFRyU05oSTdwQXBwQThGNGZwRzJU?=
 =?utf-8?B?ZkFFbHgvbVNiMzEyVTJoQnRtSWU0MHArMlRNcXBISHU4bXI1amx0KzNEVzNa?=
 =?utf-8?B?MnFMRlNzM2hYRnUrUm03N0pGT0ozUVUwSUF2cWpsZzNXdTZsSHpoNm9nUXhY?=
 =?utf-8?B?OEJONHFNY0pVUGZSYXBNbzhVRHUvVnFGSm83UXNiQVFZRlpIQjlQNzJFNFBj?=
 =?utf-8?B?dlVUWndCUzVNU1hLWU5pWGxQc0tzWUVRNzJ4WEc1ZWw0aHozdWt6aEJWdzZP?=
 =?utf-8?B?SlNWNFVBTG95MmVteTM4ODFWYk9TTlZCbGxTaCtVbGE1ODhVWXRpeE8xUGxZ?=
 =?utf-8?B?dlBCZmpVY0xOR3hTL3hTOUgzeTZWcHFJUmxvVTRObzh1NnlJTTdSdlZmbHZa?=
 =?utf-8?B?cGRWTWJMSWF1S1U1OWtVZTVBczRUNDFqSkxMMkFtNVpSVnBzcGhlMUV4VFBZ?=
 =?utf-8?B?cmZDS0hyZDBSRXMwYncxQW51K2pnVmpiQitMWDQwRy8yTUZUT2t0T2M2VWNW?=
 =?utf-8?B?SHF2cGdaOGQ2UlpjbkxGc0VIeitUdzQxSS9jTzdzZThqbExJeERJZXZSQ2x1?=
 =?utf-8?B?a2NlUHZqenByZWk3ZGFJMGVldDNMY1V0czhqZEREaGVxN1I5cEl5QmRVNXhJ?=
 =?utf-8?B?MEticEkzWTV4OEdYWmZGTE9kc3B6QVMxalpSS092MUs3N0pVdU9sOElCamdB?=
 =?utf-8?B?Vy9UaDV0Tzg3MTI2WTczVTU4T0NLK2g5SlptZXgrRFI5MENZRmIxOXZrZ0p1?=
 =?utf-8?B?VTdLekxPbk9IY3ozdVhmaStPc2I1TG85eFRJYnVMVklmU0NCeUpGOTJyejRP?=
 =?utf-8?B?U3N3dmhRSmxrSmowMGhkN2psaU5wS21CSmlkRFo4UmJmMG03M3g5a29lVGtM?=
 =?utf-8?B?UGhMcGxHNlBVK20rVXl1eGZMTXU0SG81dnBSMUxvOElVMk9NMDhlV3Y3OXpq?=
 =?utf-8?B?Z2ZOYUlBZmRGSVdCd2piTlpDNHZyeVZ2dExNV0ZTb3hyc0Q4OS82M3ZneXlz?=
 =?utf-8?B?L05EUzBudnJNRWxHZndRbzJuOFhaS09tUkJxYWFoMitZYS9PcWE2T1crdi9X?=
 =?utf-8?B?UFN2M0h4aUFScm0ydldrZGhmQ20rLzNqc05weWdoUDhuOFFXeVViZ2ZOM2FT?=
 =?utf-8?B?b1UzR0FoYUpOTkxFa29ZVnBFaEtVeDdBSnpwanFvQlE3QkxWQlhZSVlBa0N1?=
 =?utf-8?B?RlNCcEVVWnM0ZWVMVkdiM1RiMlYyYTA5T2UrREJueE1lekVVcFcwYzkvY0VF?=
 =?utf-8?B?VlhicnVYV0xJT016STc3ZFRta3BhK1BwNnBTM29NdlhLWmpPNExZWVpDRkxo?=
 =?utf-8?B?KzV2Vnl1d2JVQS9YUnBsaVAvb25VZVdOVWtieVM5c0ZNMXNWQ3BTRDRSUURs?=
 =?utf-8?B?azFWcUdlV3FESlRocXRYUzRXN0RsUDFldFVldUZ2cFp4S1lDcXFVRmJBellC?=
 =?utf-8?B?aVoxTjJKN09IWUUwMFFKMGcwcDFGVndxWi9aS1A5Lys2bm9YcXRRaGdoV2hD?=
 =?utf-8?B?Q0MzcEhscEZYZjRrUGgvdVplbmdsN041ZTM3ZjBqMXhQczRBNTFtY1ZZM3Fv?=
 =?utf-8?B?VnRCMUNaNWZMZGhzWlRnYUNZWk5lY2hMVzI2b09hZW1FOFFheGxXeCtMUnRj?=
 =?utf-8?B?Z3RuRi9LRHRYME5QWkJibnJZalV1Z1M4T0xnOVNkd1ZsTVRDRWwvVTZzRlQy?=
 =?utf-8?B?T2Z5V2lnUFZuc1cyZGQrQlRGMzUzK0RTempMeDdLZFdYMzA0WGdpVHpJeWd3?=
 =?utf-8?B?L3ZGblcrVkdqYjU1NnFtRW4xdzBLdFo4OGVzcEZ3RTRpYzdleVpGUkhMZFZD?=
 =?utf-8?B?dExlSGRYTThkOFdRTGRvck1nUTdVOWtEMzIwaVFUM0VkZXl4MnUxZDNrb2tW?=
 =?utf-8?B?OUdoaDRIbVV2VS91bkhHS29iWEVwQzAxUG00NU56WHFwUUdycDBlRkpkSS9z?=
 =?utf-8?B?TnhUSFJiVUZzRTd4Nm5ENVE1MTJCbDFJeVJFd0syRDVCQXNUSTIwdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c64267f2-b6ca-4456-f539-08df54c3045b
X-MS-Exchange-CrossTenant-AuthSource: BL3PR12MB9049.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:34:28.6076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: izIuT5DHiwQBXROHojr2udf5ItLTHRTCEmvgSzoHV5tipFiLGmg/jIVsXm9XDjkKgFK9I7LlspaM6vIgZd3yoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB121967


On 12/3/2026 4:49 AM, Nikunj A. Dadhania wrote:
> 
> 
> On 12/2/2026 2:30 AM, Ashish Kalra wrote:
>> From: Ashish Kalra <ashish.kalra@amd.com>
>>
>> machine_kexec() calls hw_breakpoint_disable(), which writes DR7. On
>> SEV-ES/SNP guests that do not have DebugSwap enabled, DR7 accesses are
>> intercepted and delivered to the guest as a #VC exception, which is
>> normally serviced through the GHCB.
>>
>> By the time machine_kexec() runs, snp_kexec_finish() (called from
>> native_machine_shutdown()) has already converted the per-CPU GHCBs and
>> the boot GHCB back to private, set boot_ghcb to NULL and cleared
>> sev_cfg.ghcbs_initialized. The DR7 write therefore raises a #VC that
>> dereferences a NULL GHCB pointer and the kexec fails.
>>
>> Before commit 3645eb7e3915 ("x86/fred: Fix early boot failures on
>> SEV-ES/SNP guests"), __sev_get_ghcb() returned the per-CPU GHCB in this
>> window. That page had already been converted back to private, so the
>> hypervisor could not read the request nor write a response, and the
>> guest treated its own stale GHCB contents as a successful reply. The DR7
>> write was silently dropped and the kexec only worked by accident. Since
>> that commit, __sev_get_ghcb() returns the now NULL boot_ghcb instead.
>>
>> The GHCB MSR protocol cannot help here: apart from CPUID, it has no
>> request that corresponds to an intercepted instruction, so a DR7 access
>> cannot be forwarded to the hypervisor without a GHCB.
>>
>> Instead, once the GHCBs have been torn down, handle the #VC without a
>> GHCB: verify that it is a genuine DR7 access and complete it locally,
>> returning the reset value for reads and dropping writes. This is safe
>> because, without DebugSwap, the hypervisor only tracks the DR7 value and
>> cannot load it into the encrypted VMSA, and the kexec'ed kernel writes
>> DR7 again in cpu_init(). Only DR7 accesses are currently handled this
>> way; any other #VC in that window terminates the guest with a new,
>> specific reason code instead of dereferencing a NULL GHCB.
>>
>> Fixes: 3074152e56c9 ("x86/sev: Convert shared memory back to private on kexec")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
> 
> Tested SEV-SNP guest with this patch, kexec kernel boots fine and
> the DR7 write is handled locally.
> 
> I also built a test kernel that does an RDMSR after the GHCBs are
> torn down. The guest terminates with 0x1:0xd (GHCB_TERM_VC_NO_GHCB),
> as intended.
> 

Thanks for this additional testing Nikunj.

Ashish

> Reviewed-by: Nikunj A Dadhania nikunj@amd.com
> Tested-by: Nikunj A Dadhania nikunj@amd.com
> 
