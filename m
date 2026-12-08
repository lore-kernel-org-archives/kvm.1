Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740237;
	b=cHs9TWJuVHViNTCbFbubH+Cyw2EK89HoNTVHFJzlNN3UDhFqyHMf5kRbKk0cqqFuLx+s
	 j72/88+2CIoaAFsRoE7eb30BrsqJSWeJ27ntCodw8kjQ62NnyFGxdwfcoTiKZqBgYgtEK
	 Nb2k3MRirP2WsasBtd3W05HHYLClfppr83WyIc58KjmgYxVE9r/8d0e5XY3qSlFa7ekBl
	 d8+OB+pEXvoKZLwWz9XoEp4/fr7OY4DJP4Is8Cri3hjvF/2MvcDhWu9DSiV05l0t0yba6
	 5EQ2wGBpiZYZJtzpCRSQ1OdDY7+Ltx7cnqynafwY52hYo9ipTMsdi8plsLNMWR7CEOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740237;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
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
	bh=bawRspt704HRhhKTEbWecsuOfESDX+F2X4/V43cYlmM=;
	b=wBrqCcE4zBXNQ0RWqCZLFFuxfGZmnhlhde79If2vo8RlZBibURkCLtzOmu0GKo4rqEZ1
	 Zs2ciBRtMyyXSSFf6WCmJYrZDl7mC80suQNq0yOXXCgmb1EWI06kiAmCETtsyizxL/eJd
	 ImG8yUYx2gSglWqrvOusqJ0qPLuyBzkDa5K/BSKFboOOF1YspMDPTy7lzJlWieSVMo2PU
	 1K04W6rWugnTv18NIp9SLSViZYxuc8tsJYfmRGOftDIkW1Yq/nnkKaq/oMDoifPU5B7qt
	 wBus/JOHC1gvbwMh1vpa2UIhWCNvOdINqQSyQCfbCWm4ZtEvkOrBnu42yCU8uqkb7Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HiNl0e5l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.42
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011042.outbound.protection.outlook.com [40.93.194.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349C8606A31D;
	Tue,  8 Dec 2026 14:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HiNl0e5l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SnkZlyC7+Jb2lrocplRVP6wZfEiAJ3DGRgh8wSIys1c0VIRCY1WY051bYkXxFfjgXOs2+wYLqphbUTtUEjMB0xuVaChLR6Y5nL1SfnK2kE8o35+0C3UwA3poO4ISqFHUEIrXjeIhlnmdg3ACe+4Us99uclxKwb8plRJmlzmZgGAfS6uioWKXe7v6FVA9v7d+KgXWtc1PLG6jOnp3WpeG8mYQyMZPcPaG+1VywmPZ6T+a4ASvoKFP/J6ecy0z4hvKcEfU8dbhXUDZ7BgzrehsbY3yhl3WgOtbm9fXRraeefJZZaDlkseklcBpPO9POZbZQETswMhXc1IUCXk6zMQ55w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bawRspt704HRhhKTEbWecsuOfESDX+F2X4/V43cYlmM=;
 b=EzLJD+POQdh7c6fEwPRJ4o4SWzxnQJbBU5zB1sY6Ymp6eOxy4lf2wZN/R4cyhy5WBGhssYYBBGZ8XhT/Op2iJVvcjsumDi76Bx47z1daDuO+isIMd+lp7AIbs8LHGiRowxPRz548Sgr2nG4ZTyASycr3Gv6tEVqJF8GMkmNtk3dtmQoETWL3Hw9wIXOytlEzI0D1c3NHfWlkUosZuyh6pFiSRFyCpyx0TpL2fI7Iargwd/NCYY1/NA6eVyV/DlzVe4hgAVVK+vlZrrvSpL7CQ2wRf4ZeP8LU2tieFMfJW22MbbBmwy6HPs+JQryTU0I2md4EzB+jLSu4zq/FXUJdFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bawRspt704HRhhKTEbWecsuOfESDX+F2X4/V43cYlmM=;
 b=HiNl0e5lyOUIWpErLL/eV2/5n0DCXMlE9OjCh5QzpVIFXqth0xJA5x5iSiQ07O0qVPsdltkuitwlRdJiFZcBoVNs1jT46MnXjcVqNKEARlXYh4sklj/hg3ba1sf+FlX4jAc2U+Vdosppr1seShmVrvqiomwG5mjEByFYQkPF3Ck=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by PH7PR12MB5653.namprd12.prod.outlook.com (2603:10b6:510:132::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:30:31 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:30:31 +0000
Message-ID: <b7658aa4-52ef-446c-8a0e-91d776496d2c@amd.com>
Date: Tue, 8 Dec 2026 08:30:28 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] x86/sev: Handle DR7 accesses in the #VC handler after
 GHCB teardown
To: Ashish Kalra <Ashish.Kalra@amd.com>, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 nikunj@amd.com, Srikanth.Aithal@amd.com
Cc: kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <4f8dc645aafd49c65dfa5456f097b4d3122862e4.1796158168.git.ashish.kalra@amd.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <4f8dc645aafd49c65dfa5456f097b4d3122862e4.1796158168.git.ashish.kalra@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BL1PR13CA0444.namprd13.prod.outlook.com
 (2603:10b6:208:2c3::29) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|PH7PR12MB5653:EE_
X-MS-Office365-Filtering-Correlation-Id: 15d3101f-6308-4949-5fa3-08df5537cfd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	n97EngcpWElIzp9vwdDdAtNCf8obx2vXY17sPRpD07qTEtGZMzI4oZWvM+j2sYMcskcE8yb5iPu1zfMfTKcSYHyiG+k1wcBpUx0XF/wesCCicU9qdOs5E9btvZ2FAIXDmJ4oFI3ziP23D9xyQ6BTwsgkBiofofsQYKXEKaSObyWFWG+YawiXzrdbAhlXyxAbKdmQk01e4AKBQ4QzG4gQPrWJ7XSbTF4UXvpJ20KTJR8z/qiDdePl8Mh2FwK1mwROvHFXaC0rJYNdsSRhyuKad8Lhk7RV0sLhGgPa+7KJg5fpyMA9zfWs27xFtOAx+nrglFDHkPdRmg77bD088DVjCNzVXzHhA5CimSzoQcu4Trb+jbYr+Anbs6N62uGc9+amWyoElaD/T+Xp90g1gcXewa2wHJkFph5VE1ql9myM5jhv5iZETMvkP0CcSMKcjupF178t713Da8J2Cpew6GX803KJ+xdFOHR4K/EcFv/wldWzoEeW7C7Y06KdVQX+1cLwJy7sn0K7iP3jwPsn+8AoX38S1VvkCn+3QhQKKU5fTkPfC5sOZiDiFbcM81kQlSvEG8hYjSofLqkGSdqKWj8D034YWcxaXK0sZ3zxW94sIj4e600QO2wuTec81zL/Zpxw6fPgKkDJFmWQmef0qs3WmXBYCAq8fs2RYWaGZbufGy8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2laWkRWQWVmRWpjVExtcHNheUpKVCtrNzFYK2dWOXAyTkFjR2p5NWlmVWJl?=
 =?utf-8?B?OStxNU4rOXM2Z0wzbXc4M2Z6TnlhVU0zeTh6OSt4aHVPQ0hGU2RUeS9UWVdw?=
 =?utf-8?B?RkNJMnNvODY5Y1hhMDdHcWl2WGhJeFlqNmVBRHBsdG1jRjNsMDBieitmc01W?=
 =?utf-8?B?NDZLYzkxMGNPV1FmcFNJVWJZbnpVYzJWZFl1WitkUUtkczZieDBNbUdZZGNO?=
 =?utf-8?B?RDQ0dXBmQ0M5MHNrTnZwbzBrditETlNjQXViOG52WDlqUDhTNlZIZWIyN2Jq?=
 =?utf-8?B?Rk9mUWMrV2xvaE9WWDVORmlpQ2JLbVdsL1M4RkpRWFk0NEp3Ly9xRW9INlow?=
 =?utf-8?B?K01NVGpWUnMvUUdIeUNxTlcrWDNoaFNGUytjOGEyWTIrTEV3ZmZvenRwSlh0?=
 =?utf-8?B?WEk1UGZWL1NCMTY3bC92UGE2dG1NVlRNVmlzcXhCQ3dEd2pRbnFabE9hZTBV?=
 =?utf-8?B?Um5CeU9pck5ITWo5cXZ5UFhFOTI4M1BDWlhNbkRnTXluVVpjdHlwOXpHZTB2?=
 =?utf-8?B?RmpUVHdMY1lQb0JINmlWWEpKeGJvU3NGSnpuMGc2YitLQlVRREtlWlpDeEpY?=
 =?utf-8?B?Mkl3NUZ4Y3prS3NZZVFselRLemdKb3BBNEh2Z3NnOHBtTklPbFVBQUhYUEN1?=
 =?utf-8?B?RzAzMDZ4d0xMQkZkNEFaTzVlQmZiaUQ1K3VWOUxnYkVqdGFtT0FrVEg5dFlL?=
 =?utf-8?B?TkoxWS93ZFo4UHhuVktqZU13aTgvaFp3R1BqRUYzd2RrNnJXWTBqc01yQnJ2?=
 =?utf-8?B?OWFuT3l6Z2ZvdG1SVWx6T3VSa2lLUndOTVZ1d0hYN2FycmIvNlJubWFvOFRs?=
 =?utf-8?B?RkVRT0oyNmpvOHdTT1R6WlkxdWhVait1YUJWbzRwSVd6TVU1QTRRTEkvWk54?=
 =?utf-8?B?aEllZUFOTHNhLy85dlhJN3RINWFCSzhxK1l1VVc0ck1Gb3dsZlZvVHdSUEZI?=
 =?utf-8?B?WVRnZFh6S2FGODVvTzU2Z0lQb0cwaHJFT2tsQS9UNFJFaU5SVzNNd2RLZm1y?=
 =?utf-8?B?eGo2RnAxUGY3M2Z3V2s0dUJRV0pDdXZQeVJEYTc0ejNSQnBoQmRXUTNHZE9z?=
 =?utf-8?B?WWx6QkxYdlFYK0xDSEt3SDhGMitSNHlLNG1CRnV0eVFKRmtid1NpUlI0TCtN?=
 =?utf-8?B?MXBleHpMV0xESTdBWTRyeFdpaVlaUzlRQnpxYkpEZDRHb2JYbVB6dGtoS0Na?=
 =?utf-8?B?TGw5SmV6dExBZ0JhcDYrOVJiYW1ERWdxZ0llakY4VDZTb21iUWh4Zk8wTWpQ?=
 =?utf-8?B?cFZMZktrWjRHRDNSNUdHOE8va0t2amx5UGw2NllFRlorbHEyUmhmZ2JvUjQ2?=
 =?utf-8?B?TllMcFoyTVB6U0FVeFpzNG1Fd0EzNEVUcXFITlI4RERJUDczWUc3WDJ3ZXlM?=
 =?utf-8?B?NkNTRjJZeXlzVTdGei95eE9FZHdOTW0zcEIxTTV3bkROUVVhUUQyakJLeG9t?=
 =?utf-8?B?cS9uNWdtdW9xV1F2b3ZGZjZWeVRZRE1tRDJkMGhxREI0VXpoSDNUdU9YR1d2?=
 =?utf-8?B?YzBZc1hmV2lHalhXNytscHRVcVJHcTFKS0JFYk53ZEFDQ1k0RlNtM1RjaUdo?=
 =?utf-8?B?a042UGRQeDNkbDJoNUpDN2w1Ynl6d1lOMXMxYjdYNWFwclpJdzF3dXVtam01?=
 =?utf-8?B?Y0pCMGxLaDdwTE9zb2x3NGpHNUhDYWoyeVZRbzFUQ09ER29GZ0F4MjA3alBN?=
 =?utf-8?B?MDFmdCswSWZmc0ZTT2tOV05hS2NnNUpBdHhzdUpGS0pvNFdIam1uYXh1Nkg2?=
 =?utf-8?B?Y2kwVW1LQnA5eU04Mk9ITWxHU1dUU3M1WmpJUlRPZEpaWEJYRE9LOUtqN09i?=
 =?utf-8?B?S2pPekNYVmxyaXVGSXVEdHh6ZDBiVC9DQU53SWZsbFRzK2hWb0NrVHJjdG16?=
 =?utf-8?B?RjJvYXV2OGx5RGsvOHBwbTNNLy9ReVgyTG1TZHVaYmpRdmhtTHVPTzhxYjdj?=
 =?utf-8?B?a2VHU2VmSnUzWE01eEJ3MjhsTUNQYnozckljQnlHWG1XU1did09HTzJaeTBJ?=
 =?utf-8?B?ZFE5R2F2NU92MlhabjY4THo4L3M1U04vZldQOGt1b2dYQTBVeHl1OTk5SHZG?=
 =?utf-8?B?bW93Vm81WEdSZ2hPd0FnN1JuaFlXUkxReFp6dnVFcE5WTzVCY0xWZEpLMWJ1?=
 =?utf-8?B?VDJ0bGJGd0RxaEhHb2VYa1QySHcySmpnZ2VxOGxmTFZFZkRIaXZPQkc3Zzkx?=
 =?utf-8?B?OWFSMmN6MHhhVllhTTBCNVZiMzNWRDJRZWx2a1MxM28xa3pITkloWHlpSVNr?=
 =?utf-8?B?alNaaTY0UjkyOWV5V1BtWDN3Q0M5QmhTSkRnT0JVaUx0N2puZmcrQkJBR0lz?=
 =?utf-8?Q?CFmyU6JIgWfpFs5HvX?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15d3101f-6308-4949-5fa3-08df5537cfd2
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:30:31.1725
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HPa8kP0zXe43t/fRL7dmh70Cr5wl+LOEkDdPZ493DnyrhWOzQ69CexEUc6VWCXBWGV2Zjcl0W7ZOXNJziVgt4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5653

On 12/1/26 15:00, Ashish Kalra wrote:
> From: Ashish Kalra <ashish.kalra@amd.com>
> 
> machine_kexec() calls hw_breakpoint_disable(), which writes DR7. On
> SEV-ES/SNP guests that do not have DebugSwap enabled, DR7 accesses are
> intercepted and delivered to the guest as a #VC exception, which is
> normally serviced through the GHCB.
> 
> By the time machine_kexec() runs, snp_kexec_finish() (called from
> native_machine_shutdown()) has already converted the per-CPU GHCBs and
> the boot GHCB back to private, set boot_ghcb to NULL and cleared
> sev_cfg.ghcbs_initialized. The DR7 write therefore raises a #VC that
> dereferences a NULL GHCB pointer and the kexec fails.
> 
> Before commit 3645eb7e3915 ("x86/fred: Fix early boot failures on
> SEV-ES/SNP guests"), __sev_get_ghcb() returned the per-CPU GHCB in this
> window. That page had already been converted back to private, so the
> hypervisor could not read the request nor write a response, and the
> guest treated its own stale GHCB contents as a successful reply. The DR7
> write was silently dropped and the kexec only worked by accident. Since
> that commit, __sev_get_ghcb() returns the now NULL boot_ghcb instead.
> 
> The GHCB MSR protocol cannot help here: apart from CPUID, it has no
> request that corresponds to an intercepted instruction, so a DR7 access
> cannot be forwarded to the hypervisor without a GHCB.
> 
> Instead, once the GHCBs have been torn down, handle the #VC without a
> GHCB: verify that it is a genuine DR7 access and complete it locally,
> returning the reset value for reads and dropping writes. This is safe
> because, without DebugSwap, the hypervisor only tracks the DR7 value and
> cannot load it into the encrypted VMSA, and the kexec'ed kernel writes
> DR7 again in cpu_init(). Only DR7 accesses are currently handled this
> way; any other #VC in that window terminates the guest with a new,
> specific reason code instead of dereferencing a NULL GHCB.
> 
> Fixes: 3074152e56c9 ("x86/sev: Convert shared memory back to private on kexec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>

Minor below, but:

Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>

> ---
> v4:
>  - Check that the instruction really is a DR7 access with
>    vc_check_opcode_bytes(). (Tom, Sashiko AI review)
>  - Terminate if DebugSwap is enabled, as DR7 accesses are not
>    intercepted then. (Sashiko AI review)
>  - Handle the NULL GHCB returned by __sev_get_ghcb() instead of
>    open-coding the teardown check before it. (Tom)
>  - Rename vc_handle_exception_no_ghcb() to vc_handle_no_ghcb() and
>    make it return bool; vc_no_ghcb is already the early-boot #VC
>    entry point. (Tom)
>  - Rename GHCB_TERM_NO_GHCB to GHCB_TERM_VC_NO_GHCB. (Tom)
> 
> v3:
>  - Handle the DR7 access in the #VC handler once the GHCBs have been
>    torn down (decode it and complete it locally) instead of skipping
>    the DR7 write at the hw_breakpoint_disable() call site. Any other
>    #VC in that window terminates the guest with a new reason code.
>    (Boris, Nikunj)
>  - Drop the Suggested-by/Reported-by/Tested-by tags since the fix was
>    reworked.
> 
> v2:
>  - Move the check into hw_breakpoint_disable() through a new
>    snp_hw_breakpoint_disable() helper.
>  - Drop CC_ATTR_GUEST_DEBUG_VIRT and read DebugSwap from sev_status.
> 
>  arch/x86/coco/sev/vc-handle.c     | 35 +++++++++++++++++++++++++++++++
>  arch/x86/include/asm/sev-common.h |  1 +
>  2 files changed, 36 insertions(+)
> 
> diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
> index 954df836ac65..a233ea5c867e 100644
> --- a/arch/x86/coco/sev/vc-handle.c
> +++ b/arch/x86/coco/sev/vc-handle.c
> @@ -873,6 +873,39 @@ static __always_inline bool vc_from_invalid_context(struct pt_regs *regs)
>  	return is_vc2_stack(sp) && !is_vc2_stack(prev_sp);
>  }
>  
> +static bool vc_handle_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
> +{
> +	struct es_em_ctxt ctxt;
> +	long *reg;
> +
> +	/* Without a GHCB, only DR7 accesses are currently handled */
> +	if (exit_code != SVM_EXIT_READ_DR7 && exit_code != SVM_EXIT_WRITE_DR7)
> +		goto fail;
> +
> +	if (sev_status & MSR_AMD64_SNP_DEBUG_SWAP)
> +		goto fail;
> +
> +	if (vc_init_em_ctxt(&ctxt, regs, exit_code) != ES_OK)
> +		goto fail;
> +
> +	if (vc_check_opcode_bytes(&ctxt, exit_code) != ES_OK)
> +		goto fail;
> +
> +	reg = vc_insn_get_rm(&ctxt);
> +	if (!reg)
> +		goto fail;
> +
> +	if (exit_code == SVM_EXIT_READ_DR7)
> +		*reg = DR7_RESET_VALUE;
> +
> +	vc_finish_insn(&ctxt);
> +
> +	return true;
> +
> +fail:
> +	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_NO_GHCB);

I know this is a __noreturn routine and that's why the compiler probably
doesn't complain, but just seems odd to not have a "return false" here.

Thanks,
Tom

> +}
> +
>  static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_code)
>  {
>  	struct ghcb_state state;
> @@ -882,6 +915,8 @@ static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_co
>  	bool ret = true;
>  
>  	ghcb = __sev_get_ghcb(&state);
> +	if (!ghcb)
> +		return vc_handle_no_ghcb(regs, error_code);
>  
>  	vc_ghcb_invalidate(ghcb);
>  	result = vc_init_em_ctxt(&ctxt, regs, error_code);
> diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
> index 01a6e4dbe423..b0a64a49875c 100644
> --- a/arch/x86/include/asm/sev-common.h
> +++ b/arch/x86/include/asm/sev-common.h
> @@ -209,6 +209,7 @@ struct snp_psc_desc {
>  #define GHCB_TERM_SECURE_TSC		10	/* Secure TSC initialization failed */
>  #define GHCB_TERM_SVSM_CA_REMAP_FAIL	11	/* SVSM is present but CA could not be remapped */
>  #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
> +#define GHCB_TERM_VC_NO_GHCB		13	/* #VC that can't be handled without a GHCB */
>  
>  #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
>  
> 
> base-commit: 75b8262a97abcb972ef897dad5f94d425157b635

