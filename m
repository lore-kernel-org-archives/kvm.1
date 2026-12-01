Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137491;
	b=HFP/+JiMGgASBs2wW7IzR0rRA5pP0oQtAfmIWfSavZjaowvcraUEfKHyv5tnqYTQUKQM
	 7D51ye5w+S4nlK9VJybGaaHmB5QndqeVnUeGsEe2r7rig4NFYr8OygTaaOCvzmnd12XyJ
	 E/4QGODJ+Ci3trt/Y4kTJqeY+PbVaDEt1tPGjJUgeny50vs1f6/8W0gOCKQgJvt7YhQQP
	 XrEeks1WeBY4hnM99OS7//FEsqShdZdRA5AAePdKSNA7i14p0SwG9XyzRABm/M6lwiFM8
	 CDh5J98MCjVAjdnRtKuwNsCru1GoHqRdpPD1cASBL0vpDCee7hP+7gT+8gOowtv27Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137491;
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
	bh=nESGhItuXWLHmrO14OL+nbiJ69q8kNI7Yhlody/0SjI=;
	b=mdyxkzIZxtWcs9TtWCrivIK22vca+YjKS17h/NHXNBtWFdn2sHbbpHVnHYC3+H0Sb3jy
	 5xaWJZdOJKJ9erpsnMuE6fZ/ss0XVCTMLXel73T8jQsuv/Q3IwTYwuELqW+xwZbRoAErX
	 riikgpc3eFHLjhhdmNfOUnO8BiGKhOVqkQj8AkFq69h4uM+SeOR7VdeZjYJoSrWLmA3F7
	 08krfBFK4t9Ox+YmJIpFkR73hKGTkZz0xkJOgvFEIfxaerUv6mxN4nje7lXezo2LhI+8G
	 D6msmoku4yWnfHS6VI9DXjCaf7nW6ZOa4BYl8VaDI/vc3Cw+lC6j5EmvhHUV5UQ6TBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ady4jpJ8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.9
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012009.outbound.protection.outlook.com [52.101.48.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96624606A33D;
	Tue,  1 Dec 2026 15:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96624606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ady4jpJ8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uzUJvWdYGiiClXbu3rll+cE/dVQII4yBqz6zcPGVL3jCe1FtkkUp2H8/TDSdxrYjAmm+8RC+zYDRIHFhZJEo+ma2eSQ3BvHTLY5tJQeeW59ezWNdji1l/Zexko7G99fSeHrDchYuEDuMu42vgAi1nQB4HwrNpquuE6Ge2ki2ohXtLwyQ6Q7Yy1/pBCjZJU55vAqSf4PIRchOC2My9v5YixM7DyF6F1wOMvMEDqRwCX/8jGtN4i9/OxxGjIa06I/wYrlHwEa/ZDcDY/paEjkWNpeIaMvPc63Ml9n/oiKFvsdz/Srz999gXGTEUzvu64uM0nktZzA7DmChkOLUPitW2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nESGhItuXWLHmrO14OL+nbiJ69q8kNI7Yhlody/0SjI=;
 b=Qa5vDqKlYubTnPL7d2Tm0tFs8yfvSJzhNVW9pqe8HzqfjXkc4Xn36+32w1ayZUOmcR45DZhzGuIXmRsBu9dfawfW5W+rmgbF50wVKJe/aklZXTT9Vg5cqfxU/bmZ6kdYAP6GpVrT/hhoDS2QoCnEHP+S3m3Zzwyq1M5cbkZqtvIMZ62l8Rza8t/EnsE7YCQ4M8QiHdxMRsfdlQaRiJvl7RT1kLqPT7VRmxD5pszpDN1SD26pGoAgVL3187twlV5VG5rLPF9pj+2rb/KAMrc5SSAGuvqggRW++mit6OXFs55zSKbTThakSkQPOJ/UpSw+2FwGn1oEayMXFh8Mhxyudg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nESGhItuXWLHmrO14OL+nbiJ69q8kNI7Yhlody/0SjI=;
 b=ady4jpJ8ceg+bFnGDlZwVEAmaDWszgPIAiXdi34Og9XRTEyA4kCWzipi5jnYvqeJbEX4VxCEzRdFiNqNLTjCPJBlPJEOOcdJRHcnnwbTvZNgi7eoZ0FTzLxNLFjcm/ChAG2chRAqznRF6VpSG/IvPi2NvyuFIQxMbC2o0iV6fbE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9066.namprd12.prod.outlook.com (2603:10b6:510:1f6::5)
 by CHBPR12MB790180.namprd12.prod.outlook.com (2603:10b6:610:33d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:04:48 +0000
Received: from PH7PR12MB9066.namprd12.prod.outlook.com
 ([fe80::f71e:4264:146c:b356]) by PH7PR12MB9066.namprd12.prod.outlook.com
 ([fe80::f71e:4264:146c:b356%7]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 15:04:47 +0000
Message-ID: <10e893c5-0159-44c4-b3d1-70d8dafe9d53@amd.com>
Date: Tue, 1 Dec 2026 09:04:45 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/sev: Handle DR7 accesses in the #VC handler after
 GHCB teardown
To: Tom Lendacky <thomas.lendacky@amd.com>, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, nikunj@amd.com, Srikanth.Aithal@amd.com
Cc: kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <55e961099c4169dc8b3853d4b05a330c572e8b21.1796075019.git.ashish.kalra@amd.com>
 <93385669-c210-4b99-a85e-0de930ece9b9@amd.com>
Content-Language: en-US
From: "Kalra, Ashish" <ashish.kalra@amd.com>
Autocrypt: addr=ashish.kalra@amd.com; keydata=
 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
In-Reply-To: <93385669-c210-4b99-a85e-0de930ece9b9@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA0PR11CA0057.namprd11.prod.outlook.com
 (2603:10b6:806:d0::32) To PH7PR12MB9066.namprd12.prod.outlook.com
 (2603:10b6:510:1f6::5)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9066:EE_|CHBPR12MB790180:EE_
X-MS-Office365-Filtering-Correlation-Id: 2191e223-3c10-42f6-11fc-08df4fbc70aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Tw2nOZpYTld0BbGaGV5Ng2fffcpMrlkN9kvuKpZax2ir7D0qvWs0//XFI1yzMk3XbnObXoxvTPhqj4e/papcbxaJVYgIf8yv42xB6BJrvpveX+3Z8TprmEfE0266G+2LjMsRyOsAvBSZqZheSRECHXUTbV29Mzb1/DJLwjiODD8612IgKArsXWHguCuP/D2AAeuQwrfbiERTlRM/osz/hBSK6asLEnwsEa8qmIIITReMCfj36nZ5hTK9tmtNXKZ1fSpgj6yDW+xb4mVZVijpR4bT2/LtZKEkkWAvr1uczeaRzGISintXINXsb5kNz7BDZn/vGlBW6QzzDoHfV3FX4Ek1/ov6UeXPKqxutUM/7XP4ea0eOmkQyHxiRrCqYcipTv4ikuevgWrgIF4uWaLrnLM+CMRd+Kdhu/yEprlFITgeetqfMoTKnhmvmAMmu08BZPLVXxYSdTGh/95ltmse3qM9Ek18zsv6IfRNREUZQwl2lNaRKbb3CqSFJ+xuX8naB3428MJXGOxuSWoFWIAVhmA2UKJtv+LoMea05eh/rX2VGNN5NedVJwp374ErbLpDV2VO8rJ6WUTlcZFYgaMDuLnIoTQZyi8Jojto+2yy4zi7m57h621rMXMkwXEOPw5c3CBHkovCzRqPb6pJjRNTzNjLMOc0XWvzhRYc5jnZXlg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9066.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SVlzOTFHbWlteGpwVjNPQVpIWTdOOWRWL1A0V0RNQys0YWlDVUQ3b0xjNWFR?=
 =?utf-8?B?NytETnNYYzVBQXpjQWMzTmZ4OFZVUE9GRmpsYjJJalhmcEhQei95MkpmdHh6?=
 =?utf-8?B?d3dZT0hJazlTL1RLeC9XWDJKTVBNNVdkRmRMQzNuUGZTMUJaMEdqVWhSMk1y?=
 =?utf-8?B?VlhQVFNwMWQvKzRqbTMwRjRHNW9Rb2xkL3I3YUVDd1FuNWM0Q1ZHUjJIVjlS?=
 =?utf-8?B?MnJIcnZsL0NKaEtlaWNGb3B4amZUSkpOdE02WEJzN1NtdGVIZUtxOHFyaXJZ?=
 =?utf-8?B?RDB1bVdkRFNrMFNlbkNiZndzTkRJeUtNV25hRkcyOStKakdIMHJ5dmxiQU0w?=
 =?utf-8?B?Sjg2bHRlakZmcHRYM1F5OVpJL3ZYbTRhZzFRWGlQSDYrc1pCdU9vQTM3WWVs?=
 =?utf-8?B?d1d3TUM1TDJOV0c2Q3oxSkJ5bG5jZ2ZTMWRLcXdZVEpYMEZiV3hjSzlhcnpu?=
 =?utf-8?B?UWRycU1mRGdmSWNyZ0FSUmRJVWhEaVNCV0tWeGNQQU5wRWlWeTA5aVRqTmh6?=
 =?utf-8?B?NDVaRmtyKzJhMW9hVmNkVWc5ZDdXbG05QW14OWFGc1MyTjNnMzZMWkxiSnQ5?=
 =?utf-8?B?TzZTMytWOVl5UVhGL3NzdnRBQzVmK1pBMG8wblg2SCtWMzBZWUdzdFdVUTlF?=
 =?utf-8?B?ZXVNaVl5K2tqVlcvMTdxMExwZGp0NjJnT01JVU5tOE5XR3l1SHpqMWF1b2M2?=
 =?utf-8?B?WVZvZUlpVnpXOENxcGhjQWFrRk9qZDEwNW5ySU83VG1BZ2JZR0g5dzNTY3hl?=
 =?utf-8?B?MmFBS3daQ1Q0akNlUUQrYThHQlZNUG9uZkl4N0FkaVp0L2Nac0c3L1JjZG53?=
 =?utf-8?B?YkgreVUvaVZ4VHRNQ3J6YjZaZWFJamRMTFV1NGQvUjhicXBqNFF2ekJlYTRC?=
 =?utf-8?B?NTRCeEZxd0dPS0tQeS9lY0V6MlQvcXFHY2N0bURTRVUyM1A4aGZCYkplcG1B?=
 =?utf-8?B?UFdvK01RVThqNE8xWjlnbWxJUVRZQndsRVhNUHV3a1RnQXF1MGFySjRrWEd3?=
 =?utf-8?B?UkNRaHQ2VERkVFUyelBxN2FsOTUrYlRvcTA5Q0xmWFhDSXdsWDZuUVlVUitn?=
 =?utf-8?B?S2hGQUlDM21HRjIvaU42bGFxM1drY0NFNVhNV2lLNVoyUG1VVEYydHFqWWpz?=
 =?utf-8?B?bWpZZ1hpcjd0aFhQcHhWeHV2Smx5ZElrNDJrYlpWSmRGMDJyT1hSenFaeGJ5?=
 =?utf-8?B?Sk12Nkt4VzBIcUxqYTVLNWZVNFdvS2hhUGQ1c2dWa1FLNmJSZkNBSkdPQ3l4?=
 =?utf-8?B?alFNeEE4Y1hGR1Y1ZUorei9sV012emRnT3h5TDQ2eWRvRG5pT0oxMXFaZyta?=
 =?utf-8?B?OHY3VUY4TmNUWVRSWU05ZFUwd1FlRXpVOG1nMkF5UnM3MXhjMEl0cEc1WkFP?=
 =?utf-8?B?Z1l5dTRsTFQ4Z0dZSElPMUxRVE1vZ0FVUEVIKzdzdkxsUStRUE1wV1lQaE9L?=
 =?utf-8?B?QldONTFlekRiblhaSWMxb016R2NlT0trbExaQ3pRWm1ERXhsdCt5UVFBTUdm?=
 =?utf-8?B?dzkxa2cvcldXRldyNTQ3bFVwckhsVTY4ODQyUGxQOHQ4aENmRU9KZERuK1Jy?=
 =?utf-8?B?dDFDTVBFbnR1T1lrdTlXdGhvc2JCU1I1ODBPWTdNUk5YcGV2bVp6TUpRS1g0?=
 =?utf-8?B?b2dneEMyNE1qc1E4aUdwMG1hS3dndzhnU0FTSVc4YmU4RGo2L2lMQlptODNB?=
 =?utf-8?B?S255YndNTUhzNWRPUi96MGl4aXNIWDYzZ21KY21USmIrZzRLcHlTRlF1aTAv?=
 =?utf-8?B?NWpHOE40a3BDRnlWVWhOY3Zhc2F4Sll4Q1RCdHlwR0hScGljMlhaREV5ZlIz?=
 =?utf-8?B?STlsWVhFN0FsN1lzL2pUY2Z1cXdiNHFRTm9kN1FSVnZmdUNSTmszd3RIMWRG?=
 =?utf-8?B?Q1Q0bjM2aXpmbDBjNTJlMUdIOGVVM3BxSDZrOFdWdFVmMUZhZlhLbjRzYUNj?=
 =?utf-8?B?cVp5UDhhNHZTcmxBS09kNHRwOXFrKzlOTWlUVVJLbmF3cy9mYzlrSlhFQy8y?=
 =?utf-8?B?Y1k4R29yTVA1N1ZmRnRxajA3aW4xRklPNStBbHlPKzg3UllXdVpVaGt4Z29v?=
 =?utf-8?B?QkFHUlgyZ3cyaDlyTXVibHI5UkpHMXBPYUs1YTh0THNLeEZzWUhLcTJEUXB0?=
 =?utf-8?B?S0wyOEFkM1k0YWdWdVE1K3AxeVBqNys2MlhGTkdrOUZwRVJ4OGlKVmVrWnZn?=
 =?utf-8?B?NDN4S25hZUFjQzVCSzRjTUFGcEdheUsrVTFxTmduSG4xRGI2dE1pQzNtcnZF?=
 =?utf-8?B?WncxQ0VrdWVBQXdpRlJiVkhSZ1ArVWRIc2I4dWNRZWNSV0RFcHNxVEJ3c3c0?=
 =?utf-8?B?T3M0UXY0b2hrRFNRREdsR2NJeis5RFNuOVA1eUN0OUJuZW1JRTF4QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2191e223-3c10-42f6-11fc-08df4fbc70aa
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9066.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:04:47.5229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h46sEzTDS611mFKdTMKAxinr+Vsm/zNUHciJbuVXegNBwTRPj65t/Y43KnpDoyjqqE37qhgWx56ASCEa8v6mHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB790180

Hello Tom,

On 11/30/2026 4:53 PM, Tom Lendacky wrote:
> On 11/30/26 16:12, Ashish Kalra wrote:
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
>> GHCB: decode the DR7 access and complete it locally, returning the reset
>> value for reads and dropping writes. This is safe because, without
>> DebugSwap, the hypervisor only tracks the DR7 value and cannot load it
>> into the encrypted VMSA, and the kexec'ed kernel writes DR7 again in
>> cpu_init(). Only DR7 accesses are currently handled this way; any
>> other #VC in that window terminates the guest with a new, specific
>> reason code instead of dereferencing a NULL GHCB.
>>
>> Fixes: 3074152e56c9 ("x86/sev: Convert shared memory back to private on kexec")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
>> ---
>> v3:
>>  - Handle the DR7 access in the #VC handler once the GHCBs have been
>>    torn down (decode it and complete it locally) instead of skipping
>>    the DR7 write at the hw_breakpoint_disable() call site. Any other
>>    #VC in that window terminates the guest with a new reason code,
>>    GHCB_TERM_NO_GHCB. (Boris, Nikunj)
>>  - Drop the Suggested-by/Reported-by/Tested-by tags since the fix was
>>    reworked.
>>
>> v2:
>>  - Move the check into hw_breakpoint_disable() through a new
>>    snp_hw_breakpoint_disable() helper.
>>  - Drop CC_ATTR_GUEST_DEBUG_VIRT and read DebugSwap from sev_status.
>>
>>  arch/x86/coco/sev/vc-handle.c     | 35 +++++++++++++++++++++++++++++++
>>  arch/x86/include/asm/sev-common.h |  1 +
>>  2 files changed, 36 insertions(+)
>>
>> diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
>> index 954df836ac65..f13c6c6769ab 100644
>> --- a/arch/x86/coco/sev/vc-handle.c
>> +++ b/arch/x86/coco/sev/vc-handle.c
>> @@ -873,6 +873,32 @@ static __always_inline bool vc_from_invalid_context(struct pt_regs *regs)
>>  	return is_vc2_stack(sp) && !is_vc2_stack(prev_sp);
>>  }
>>  
>> +/* Without a GHCB, only DR7 accesses are currently handled */
> 
> Move this comment to above the if check of the exit_code below.
> 
>> +static void vc_handle_exception_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
> 
> s/vc_handle_exception_no_ghcb/vc_no_ghcb/ ?
> 
> Can't this be a bool return, too, like vc_handle_exception()? That would
> be consistent, though you would lose the ability to terminate with the new
> termination value. Even if you keep the fail: label and unique termination
> code, then it simplifies the call in vc_raw_handle_exception() that I
> comment on below.
> 

I will fold all of these (and below) into v4. One exception on the rename: vc_no_ghcb is already the early-boot #VC entry point (head_64.S, declared in asm/sev.h),
so I'll use vc_handle_no_ghcb() instead. 

For the bool return I'll keep the fail: label with the local sev_es_terminate(), so the specific GHCB_TERM_VC_NO_GHCB reason isn't replaced by the generic one in the caller's failure path. 

I'll also add a DebugSwap check, matching vc_handle_dr7_read/write(), which Sashiko flagged.

Thanks,
Ashish

>> +{
>> +	struct es_em_ctxt ctxt;
>> +	long *reg;
>> +
>> +	if (exit_code != SVM_EXIT_READ_DR7 && exit_code != SVM_EXIT_WRITE_DR7)
>> +		goto fail;
>> +
>> +	if (vc_init_em_ctxt(&ctxt, regs, exit_code) != ES_OK)
>> +		goto fail;
> 
> There should be a call to vc_check_opcode_bytes() here.
> 
>> +
>> +	reg = vc_insn_get_rm(&ctxt);
>> +	if (!reg)
>> +		goto fail;
>> +
>> +	if (exit_code == SVM_EXIT_READ_DR7)
>> +		*reg = DR7_RESET_VALUE;
>> +
>> +	vc_finish_insn(&ctxt);
> 
> Add a blank line here.
> 
>> +	return;
>> +
>> +fail:
>> +	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_NO_GHCB);
>> +}
>> +
>>  static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_code)
>>  {
>>  	struct ghcb_state state;
>> @@ -881,6 +907,15 @@ static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_co
>>  	struct ghcb *ghcb;
>>  	bool ret = true;
>>  
>> +	/*
>> +	 * The GHCBs have been torn down (kexec). Check here rather than in
>> +	 * __sev_get_ghcb(), whose callers may fall back to the MSR protocol.
>> +	 */
>> +	if (unlikely(!sev_cfg.ghcbs_initialized && !boot_ghcb)) {
> 
> If this scenario is in place then __sev_get_ghcb() will return NULL, so
> why can't you just have ...
> 
>> +		vc_handle_exception_no_ghcb(regs, error_code);
>> +		return true;
>> +	}
>> +
>>  	ghcb = __sev_get_ghcb(&state);
> 
> ... this right after the call:
> 
> 	if (!ghcb)
> 		return vc_handle_exception_no_ghcb(regs, error_code);
> 
>>  
>>  	vc_ghcb_invalidate(ghcb);
>> diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
>> index 01a6e4dbe423..197f31cd0b98 100644
>> --- a/arch/x86/include/asm/sev-common.h
>> +++ b/arch/x86/include/asm/sev-common.h
>> @@ -209,6 +209,7 @@ struct snp_psc_desc {
>>  #define GHCB_TERM_SECURE_TSC		10	/* Secure TSC initialization failed */
>>  #define GHCB_TERM_SVSM_CA_REMAP_FAIL	11	/* SVSM is present but CA could not be remapped */
>>  #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
>> +#define GHCB_TERM_NO_GHCB		13	/* #VC that can't be handled without a GHCB */
> 
> s/GHCB_TERM_NO_GHCB/GHCB_TERM_VC_NO_GHCB/
> 
> Thanks,
> Tom
> 
>>  
>>  #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
>>  
> 
