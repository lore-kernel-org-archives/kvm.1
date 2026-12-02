Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206231;
	b=hzKZeosIfXMn6j6NwaQxBh+R9JklKI1A4gSmCQnVTgTibjqaXTEgEVqu/pm28DO/mRfW
	 0RI1EUjozVTcRj7LMs1JXpT4oIDnFbABpQUqybzCHqqgaV3gMKQf51mLsOSteFcoVugew
	 8ZosiG24cNWrOnmW3lfMUu1CGIcmM65RHnUubYzbvgpFj83GAgJLMl1tfi1qDbearOcRW
	 0u8JE/tn2O/0ur1mfvBopIUBQKS04haNBdt8SBMjNV7bf8jd36K/kjFBa46DaqyYe//91
	 +Z1LfqGXAlMKsrGpa/gXiUhsWf7pZ3zA4FiK8WF5dfL4BZQom3wN+7qEbzDY5TeopEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206231;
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
	bh=hT4TNjZyhBucnCb7HD1cc53KIsr22sFw3ND+L7HTt+A=;
	b=lxGLxmW5tsrOY98J+Twz2dWhEdSfj2WxIRJ+hsBLzP9au16BuZrdRrsbuD32Var1ANJi
	 5WeG5mqHh7DGeHBahErq2D1D6iGXY+aQsQyuV2GOgCzLT9VPImjzOoVRhy4kW2l2Q0oEG
	 L3j4sLrACyWQev9+SQ9W0yjA1FXQ4bDBtuP1vB+eTM+SBfNJnXaQoKp1vdP0fKwTtOyha
	 fHHimrkb4khzNUzefi+SNc2Wuyd1rF7nYtn7WBPeSZx7OmPgdHu2cfPI9XHpdkJZk1nKd
	 iTZOvVEabB76Q13yawxT2xue3FHRa1bLcTzuel4kGePwbtZVHnLIC+mJQmMJoz5mtaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1Jrfu4nL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.35
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011035.outbound.protection.outlook.com [52.101.57.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122FA606A322;
	Wed,  2 Dec 2026 10:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1Jrfu4nL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xK241MFCOTmgvQ6Guhe+XPBR9nFchrCy9DZ0mtCcDC23nHJ6CyKe6RMYUWqYWtpm8UTjHKP0TeNmLLAyfDw/5np36OAKCoFbAaJ1/Nt0RT6GaxQXmL/4oMNAf2/BPvs1LMQjthPExe+Q3MeraDyM1p1K58etH72xEKBy1YohPoXML7/QuRT64/LlWnZe1zbeSfgtd0j6ZxK88H4m2lyUArc2E0oXHJjPq7voCXSn2ZJGXdxIJmmQT/mlhCOxGkeBdaw9BE63vpJxC3uzq9c43ajuccjcugLeV2GbG93ICYf7/RWNGx1Y8emWw2ACJ9Mwtm4IpS/FESa87K71DDNNCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hT4TNjZyhBucnCb7HD1cc53KIsr22sFw3ND+L7HTt+A=;
 b=Hf48iGQr0g1HVosXGrAPiBlki86kQjTM2jub37akRJzpuP8+90tFSYnLN9l36SdkGsOu3Zxr/i/I6ARIBh2vjL6XMe/8l8WMHhGFsED4pA2MFs6eqrFXmvOK/Oulue7S0yFI6K3mtZmUFgvy1YPLnHa/e2ii4U6ArGe4QLhPA9LOcVKhT8Ny8pMVKFWCL7swe51FJmuZ8bUPOyqGwDqTouO5PSGLd3wuBtQ1lbHXL7pA5p67RfIdmv8lyssOUvApqYSZrynf5vwVYHYzc233oyEQPgzAOEgS41KzNZQsvEnCt/TItDEmlkbOM9eFFL7aRNCfdX6dteqjs2HtP7j3ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hT4TNjZyhBucnCb7HD1cc53KIsr22sFw3ND+L7HTt+A=;
 b=1Jrfu4nLrH7Bb4qPyszOnxv0HaSBGNsvj4zN6Esa8HtYwCM1J1LyUUKrgIv3B6I3DahEfrvHt1dmK6a5F0T4qs8n2j/i85kZdxBVnpTu7HtbW3XbZsneJuuMEcGfHC0MvZWRtp7GXyJKAa9Y4HRMLn1BDn6plpbR8FVdPdEIAhY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BN5PR12MB9511.namprd12.prod.outlook.com (2603:10b6:408:2a9::14)
 by LV9PR12MB9830.namprd12.prod.outlook.com (2603:10b6:408:2ec::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:10:28 +0000
Received: from BN5PR12MB9511.namprd12.prod.outlook.com
 ([fe80::4d8d:5f91:6c3c:dc8c]) by BN5PR12MB9511.namprd12.prod.outlook.com
 ([fe80::4d8d:5f91:6c3c:dc8c%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:10:28 +0000
Message-ID: <c1b8d147-44a8-419d-99fe-dc00ee1fce4a@amd.com>
Date: Wed, 2 Dec 2026 15:40:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/kvm: Use RCU for svm_vm_data_hash
To: Sairaj Kodilkar <sarunkod@amd.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Sean Christopherson <seanjc@google.com>, Thomas Gleixner <tglx@kernel.org>,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org, x86@kernel.org
Cc: Suravee.Suthikulpanit@amd.com
References: <20261201055848.4874-1-sarunkod@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261201055848.4874-1-sarunkod@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0122.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::12) To BL4PR12MB9505.namprd12.prod.outlook.com
 (2603:10b6:208:591::16)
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
X-MS-TrafficTypeDiagnostic: BN5PR12MB9511:EE_|LV9PR12MB9830:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d6c7d18-55e3-421b-9091-08df505c7d54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|921020|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	PwI+w6YNIw+1cRtFhJYcgjDtl7tiK6ucbxXAxSZ/KXuZHKdWSa0i/UlrlEXNeZxHZP1W0zyC9B2VIA1ZjWtNNnfRrPA++9rGZwThK0rivQq+Iv7VGn59fxV3bcisGAiHTe2rSFChdBat/L7WctIkXmspt5rgQE6xRg1912IULpOGnNmJNCxWZPNWUZkNfeHgvch0DJlZC9bpvIRE/x6uzG4Y0hkvnjpG+8WaI1gon8l+spHPwBAbwrzeOEwAzOPuft8q5ho4m9MvFJ82SvgDh2Zxj4qIDIJq2DS78cvfU1IPLdgwM1Jj/rJOnoEuGiJapcgq2lh9cMbR2byLiW/56YEqTiQEbTB38EWb9l/sHWL/QqbXoZefAyJ812iTgyUizFpr3InBLrJz5jEN6DLrC1y5zkGQ33PWgJWF9dx42awJk5Y6JAJ0xcerfA9yAUM4MVXmeUTkOruJYo//SXsiQQ2mtC80AdTxcFmv2f4CeT+aOlKVW1BPPtN1kZ5ZN94LCqQcXvQEwzRDZ1ZoSuSbfzT0Imimv97c/l8RDKhPK1FgMxm2tti+YYEYZxj49igYE4fX1+7nAPEE0U+JUtk7NxCPDWrHapXTLv7BKWb6FZIdp679xUeW4OhuB/xduiD0qtDbsNAbbx0rGPPtJvmrhOn5IVY/f0ec1cvTV6jNB02gHHnluUSDqX4/5oVNdwJRzR224CxFJWAj8jW+goGb1A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN5PR12MB9511.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aU1HV0RiV0tUQXJsYnlGMEM3ZW1tdFhZanRBU1RvcngwVjNyZHV6VDVDUjFh?=
 =?utf-8?B?UmlwcnNjZ1JOOUhZOWY5UUt3d09Nd2xXek44dy9QemxKZldQVUl2bGFkV3dB?=
 =?utf-8?B?MjZ6bDVjd2E5R2FqcGU4Y3F5V0lYSTE2MnlobkFTaWdPUDIxTHFTc0pRUkxZ?=
 =?utf-8?B?ZFZ6OE1OTG1aTUcxYWJlUExQNm1FWEVoR2d3WU5VcEZyK0t1ZXM5dml1Tjh3?=
 =?utf-8?B?YjRWcTZJVWZyd20zckpCeG42UXI3dzNmV3BkZUx3WEUweUhjeWx2ejQrSVVP?=
 =?utf-8?B?cW1VL1RSSk12dFNXcFBjTmk2MlFvRGg2YWc5YnovRHNBdUJXelZQbThIRzM5?=
 =?utf-8?B?L0NYcktNdi9pTWNjMVkwVzJHdXRmOEJPeWRiTzF2ZFpaTUYwWVBnZWhoZXJx?=
 =?utf-8?B?SklYMHY0YUNMWVQvWmhDR2E3OS84UjVUOXhUQVk1M005TmhCQXB6THgxbnJm?=
 =?utf-8?B?QU15bElqaGZQd2pzdjlDNXkyMkVrYlJ0ZlV0OWxaNUcvQ2RuRk8vTlZsdmNy?=
 =?utf-8?B?T203WDY1U2lvUUxrd2phTStPNE1PeVZZL1dwR0NMMTBYNW93N2EzZ3pQZ2FF?=
 =?utf-8?B?bnNHT3hCOEpnZUlzOGE0aUxmMFpNdE4rRTZxRHJPQ2Rxd3hrRS82WjcxMkRt?=
 =?utf-8?B?Um9UQnJjNUxtdmJzdnI2SjF2bHpjVnhoQ3IvM3J5YmFBUmsvRFN3RFIrUFBX?=
 =?utf-8?B?TEE2Z2g0TGU1ZmJoeUszTDNiSFIrSlUxamxsSmtZK2U4ZmdlYis1eUl1ZjFw?=
 =?utf-8?B?bFNrMFBZQTRlZCs4OXRSNE8zbjkwQWw4V052TlRoWHZqbnllZVdWOEltNmdP?=
 =?utf-8?B?b1hKOWQvaStDcmZZaW9zUXp4ZzYyQlR1QlNkRWl4d0haUFZZb3M5ajlUNlc0?=
 =?utf-8?B?NzdlRFgxM2h6ZStIQ0krcEdyKytQQmZxMlIvYkEzNUlQbmwwZUdXNUpLUGlV?=
 =?utf-8?B?SDBJUDY3YVd0cS9kY0pVS0h3YjM1MFNNNEM5R2t1WjdHSFlyRGZvNGYzcHJy?=
 =?utf-8?B?OVQxd2p0ckpBdkVmQUU1WmVoQldiV21maGRZR25QUmFQYkhnRHBjc0w5ZFdz?=
 =?utf-8?B?a2lmRWtXY3JTLzQvYmR2TGhRWm8vWU5SV3BDMk1BUlQ3SlU5MTVTTnlnL2ln?=
 =?utf-8?B?M3djUFFxMjFDWndNYnpDN291Y01HYjFDWFArVDYrNnh4YWQxYzJ3dW9OVzZk?=
 =?utf-8?B?YURBYTRqNmlHSFozbmJybXljN2U2VElLWjhoY056K2VJT0FNVTZ2MHJ2SE1E?=
 =?utf-8?B?TDMyYlJVOVgwWTFVUVZ5amZwNm9mblpTdVJRNVlvbUFaMGhrWHJ5ZTdtaVV1?=
 =?utf-8?B?L3k1OW9zQ1czUzE4bmxIWXo2d0JXdGNBSnYzd1l0MmwyWjhuK0pMMHhLeEs1?=
 =?utf-8?B?Vk1WMlQyNzBTSncxTWtDTVhjeVRpM3JCQlIzK0tia09PaFZYRjgxOVRZOEt2?=
 =?utf-8?B?VTlSRFcrTXV6Ym9pcTgvSXlrY2ZYT08vQVFvblZFMWNUMVI3RmZpZXo4b2dn?=
 =?utf-8?B?RXJyeDRaMmhSRG4ycmQ5S1FEU2VsRzBFd2Uwb2xTVmFwRXhaM1crOHV4S1NG?=
 =?utf-8?B?TTJMN1ZUekd6cEJXdVF4YXQxSlRHTG5BOUV1QkN1L21IM2k0dXo3NnBhK2V0?=
 =?utf-8?B?VGFjWEQrM0hwQ3FPTm5HalhqRnRQU1VDLzVyWGJjUndRbmh3VXhUK3doZGZx?=
 =?utf-8?B?VUI5ZTJIanVYS25VQWVRWklzdU9vSC85bTl1TVZadnYwN2JwSkpGWGVvdVZR?=
 =?utf-8?B?a3MwSWs4VDJKTW1zalVtQnQyYUZ6ZS9KMVFsZ3BwVW0rZEo1ZWhKeENGTDc0?=
 =?utf-8?B?L2p4UVVycHFGVk9yYkxOSHZFTE8vNWN3NGtXVDJ4Q0VSMXk1L2tlRWplZlZi?=
 =?utf-8?B?UmtuZjFldExORFNmaUx1aUptb2wwRXQxUUpaT0RjVzdvR3FCOEQxZUJvbngv?=
 =?utf-8?B?SmIxcEE5UmRRK29iNFUxZ1A5dEhESkUwMEVOS3FOTkt2UUwxWGk1YTNWbHB2?=
 =?utf-8?B?UlZ5SmFlaGlZUFQybUJ6M2doRW1QQlFWM3BPS01GUTlsd0k2UFBuN0orc3lZ?=
 =?utf-8?B?TXdwVnBPbWozSVVjVlpQK2ovNjhacmk4UUJQcGlEdFJwYndqaGl0dTlLaWdh?=
 =?utf-8?B?eTY5TngyQy9tRFRXSDllL1ZjMkdYMWxnVDJxZXJiTkc5dmk0Wnk3eU93UW5I?=
 =?utf-8?B?dDJlenlqNzM2Zm9wM3VpYTUya2R1Vm5kOS9WQnVSeWs2d3FtK2N3Z3VRc1Z0?=
 =?utf-8?B?bWo3S1BhQTltMk1TakdlNTRDL3k1RGF1QnhkNjJoNGo5WGV1cFFUOC9MV0dB?=
 =?utf-8?B?MTBWWWgrT2UwRkUzM0Qwc0FEd0l4My92MG0xUERDa2I4UiszOC9tZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d6c7d18-55e3-421b-9091-08df505c7d54
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:10:28.2415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cPgqTSuSkKyVTs4jPz0GVpSeqh2ycfQt+qjU8z2lhQSIjovSbEV64wOoOU0Dg53Oqwxa6aF/gEAlLOrf4YV8lA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9830



On 12/1/2026 11:28 AM, Sairaj Kodilkar wrote:
> GALOG notifier iterates svm_vm_data_hash to find the `struct kvm_vcpu`
> for the given vm id and vcpu id. Holding spinlock is not ideal here since
> it allows only a single reader to iterate over the hash. This degrades
> performance when interrupt rate is high and large number of readers are
> waiting for the spinlock. Hence replace spinlock with the RCU.
> 
> Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>

Looks good.

Reviewed-by: Vasant Hegde <vasant.hegde@amd.com>

-Vasant

