Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748431;
	b=ei1qKVAsJvncChXNBTnA+n9EKVJUe7kO8IY5vHQYAfNOFXSnzl40qhlcaNXT0l4RSaLj
	 lqtM2n+cL41+VQBqLonhpzlFDRKCDvxn4sjSEQTgmwxepB1EP8E5L9pjh7oF17GA8EuHV
	 Ki8A4cIrj/NHC5QJdMOahpHVYbw+MLzUZ9MJf3MtlMryXG4RrO0v0AwmWrDPaMB5rPSYP
	 p1wSrkVZhhHwkrHPRX9HQzukIR+TQ87vaKVzzEX6JX/+279X3VppPyeBff1ARt6w/JmHH
	 tB9CEHwQPkcyV3OVhGd9J+lhTxa4PIoBwapuzhLA7KTArvZX4tuzcTseBSUXszjFe4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748431;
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
	bh=ClEzjmUCGRkZve6myrkj3PJHgDviYZ8fs3UcICL5RCA=;
	b=5HymCn6HmpCDy7eu5VV0CAJa75RgVfEhj0SG3ePU1ur8/CjclbgkkZ2XNIIvpF3z5CVh
	 +0n5DwIlkPLpiuNW2dycJet1RbXkK+S5/wOXm28y66flHbSKLPpehsOOaw82FacKuR8Kt
	 l2fa3nXDC/q/IE6fC5GSDFT9nffR7iY3M6dewZkyYzXPjazRgrTuQevRy0WXh/YKhgE9h
	 e8XG4A8oNGUkG7H5XmZ8rL/KZ1sVBpeeD15K7CmwoR1JHT+JEk5x4SzvYut69QvnLwqmx
	 wflKcmE+PX8+jjgfGG095dHxBGu/ZXD3kdS0L6sIaOcvhI9cjCzzXP7BCh7cIE/6ETw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BVYF4lO5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.54
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012054.outbound.protection.outlook.com [40.93.195.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D74B606A33B
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 16:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D74B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BVYF4lO5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OmjxiWcy9JVsM7Z3Sc9574sJ0F5DtH1YprIzzgPKM1PRmHiklhP/IZ3EKq9M1FJDZk/G0p+D++ZTQG9+yztDvn/2h6kGl9YrxyCqDuW4Rpp6++Qku/KSimBxkKLF96DIGNh3sSEyeKo5ZoL8U0waexb1Ws88hGsu4Xwmf7Ho84RppmUV0xana8NijPQXSsxNQH1m2vdGK5owosZfHGntgut2oSnULYGnHhSbMJiJaj3SntBS5UQzOB0pUPKt9WLTy6EZleynj09OhHnzHepkaY9G7gTqDSjWxsgJoLsPwJp51z7B/mLbzEcXr2fUGuWdFrGaBQeGocPGe9ohWt7Drg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ClEzjmUCGRkZve6myrkj3PJHgDviYZ8fs3UcICL5RCA=;
 b=kd3SkeFiZwxBJVarc0IyOa6Yna9Jj0YfMtJvpKMV0VCO3Lmus0yUqoIYwIhMpLpJCJAeg/Q0uzVi4IvFQreyByEnlrTxoSJRP1ec6MeMF0KbIlrMOFcAgvtj06xLzNCcEtqaaYqolW3xJGy/d3U1pfChiMoibnz8MEOcbx1XcfPk+YX3zD2SOgyaTK18GEIT95pip9xgYYF9lREAkErBQ2mwwfQhBnRKL6DendJyNmj0Qvq9RG9vUg9joQ52HjH5ySJ5aknAu9nQrt8Ytd4KxvYjr9IgyhRDL5rjsegWaK73+FHdZm2eGPSCHbxcw8bZijuUEpAhsWonz7UbkEta9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ClEzjmUCGRkZve6myrkj3PJHgDviYZ8fs3UcICL5RCA=;
 b=BVYF4lO5VBSHX5hwzkgfaxUanYHnaxta2XLncbNPR/2YuyND3c835qI6LmPV2+FZiedolX/Sc7FIvdCH8775RuB8VA/IGRS5um2gKG4cI1p6eqpw/V9v3KdDB1LIjRTeKyBAHVbCcPk5GCtO5WqMw96WwQ/7NBdLyLu9lCs0kSM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5310.namprd12.prod.outlook.com (2603:10b6:5:39e::10)
 by PH7PR12MB5927.namprd12.prod.outlook.com (2603:10b6:510:1da::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:47:07 +0000
Received: from DM4PR12MB5310.namprd12.prod.outlook.com
 ([fe80::1bf0:6a94:a990:14f5]) by DM4PR12MB5310.namprd12.prod.outlook.com
 ([fe80::1bf0:6a94:a990:14f5%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:47:07 +0000
Message-ID: <e66b233e-f422-4c69-b604-bd9e6f7bbb64@amd.com>
Date: Tue, 8 Dec 2026 11:47:05 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [Patch v6 2/3] KVM: SVM: Add host support for SMT Protection
To: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org
References: <cover.1796503783.git.prsampat@amd.com>
 <06a05ba32a3e94f24fdf18a67be390f4f05b0582.1796503783.git.prsampat@amd.com>
 <sashiko-outbox-251977@kernel.org>
Content-Language: en-US
From: "Pratik R. Sampat" <prsampat@amd.com>
In-Reply-To: <sashiko-outbox-251977@kernel.org>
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
X-MS-Office365-Filtering-Correlation-Id: e97a8625-f500-4549-aaab-08df554ae579
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uxTJugL8l1BXScF0bph2IVMOt+Mt8qcXB381EMcSMzHjjwbKkRJXtYJ0F4BOLX8TYY6yI+Xqg2cqSg+hOMDzCBY30002ivJgxRP1Eh09Z6lA8yxgpfnplukHcMfo1hw+kjOOKc9sFDXwXeiPZqWMmJrm/5UFCOYterZThAV2GabqwxKduUtGrH8AMoCg4L6Byyi9WgpeV7Wxkk001w2fl0EYULBB8Y7RWj41yL0zMTOjIXvdQ6VJfZnrPL7aiEtI/npJOX9fNbYvdwl+muU8eec7ycZak3lclT0m883rJjpiM1Qs0JOACa+3P6C6B9hhZP+tMhB+j8YS1kcVPg3cDUIbrVfNmc0sup6xxY8/UDQmspfUv67kNog4PBBF0Jr+J9Bzs41KaZNPW/VN7m5bRB8ZWhjnl2IculDfI46on3B1DD4rQhCaKxaHgvJEKoAg6wphifhJWmYxXZEfq9lHWWmpLOY9V5Up3lCxMPrnyFf2wAsK5mdYysyFzckr8vqX0g4a+3uLhEkPxK0UanF3p3l9Q9lyOnK5q7cYPEygBjh9NoRNucN77ZUAYuYDFIxOYIf4TRNWaztCqScgaPu8XNouQaeMYQd/FJK62sCmYiSPwjsgeQiBIJlPraZHaP7FomGytksZ46EhFdikLmwL8c6eScNcyvhNYW1vhi7BiDw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5310.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0I4eHZjMUw4cnEzakJ4YzE5WUw4UDBwT3U0cUFDVWVOTjF6TWNnenA3SDJG?=
 =?utf-8?B?eWhBYTRMNnpma1ppa01kMXoxaE1DUmpNRnJmREhpY0wxcUxrcklibncrR09L?=
 =?utf-8?B?WlpTZTVxTm5WZWk5MjdTUUl3K05LM1VUS25oZzg0U0tub21MVkRkZGpLcWhD?=
 =?utf-8?B?ZXBOWkp2eGZmaFZVQWRkR040Z1M2d01qTE9XelR5enVzUnZ5SlM4WURaZWtG?=
 =?utf-8?B?SGZEN05TS09DemJPcUpkYjVpcElsT0ZtVGE0VGtxTlhBYnNNdEdLVUwvRVpk?=
 =?utf-8?B?bm9WSjdxVDVHR1VzVVFjZWJBeGkwZElONGVRZ0dVYUlIL2ZQRUs1MjN5bGoz?=
 =?utf-8?B?T3p4N0Y4RklOV0d3NzNzbjFtUnlpOG9HemtZRkhLL0NWZFh5bUg0K2JWaFZv?=
 =?utf-8?B?dmErNE5XZlM5cTVvS1FiNWlNcW5mT1Y3MlplbmpkTC9pYVRBNkZybDIva2dk?=
 =?utf-8?B?d2xsMVdyL0ZhNDZXRThZSmIwSERmUHp5RTlNL1lrbkFEMEJEYmEySzVLTDNh?=
 =?utf-8?B?QjljNmthVFRDcWxzME5IMWJ2T1hNc1lVME51bkF4dWdpeUwxWUd5am9FejVp?=
 =?utf-8?B?alpScUU2V2tPUDhWY2xZRFZFaWcrMlVscmdPMGdYOVdaZ2ZaUTFYRkRWdm1G?=
 =?utf-8?B?aWczM01mTktoY3FvYWRKSm1RR3ZHN3lXQ2c3MUw2d0NpK1dPY2ZGRGswUTdO?=
 =?utf-8?B?cDg5NlViTldqZkgwdk0vMGd6VlFtMXBzMlhnZ0FOUG8xaXZ6UGFUZTNETWlr?=
 =?utf-8?B?T296dUJRcE5YLy9WVHo4VFVMRFRzZjBGUUJKZFhaenVYQ3pGNjNJNHdpcEt2?=
 =?utf-8?B?V0xDa0dOcndyWGpQV1pKTnYyRTdlUHJCRDdNbnZ3M21zQURteTN4MXJLT200?=
 =?utf-8?B?MVN5TTBoWUpBTy9uYjNJRVNyYVNIcWpuNDAwYml5ejVRZ0tmdWhuWWtsVGxp?=
 =?utf-8?B?R2grbjFWSGhBZXJHTlN3N1NrWGR5MStjaFptb1JCcVBuR0lFR1Q2Rkh4UGxy?=
 =?utf-8?B?N0phVC8wc1o2cm55Y2tnTGlrRmdVYXFMZ3dNV0ozY3U2RTFHeUVReTVCUnZ5?=
 =?utf-8?B?dEw1cFhvRnlIelpzRUVvaENkTjh1UlpzeEhpSnVCUVNOYVFlZlhDMENSeWcr?=
 =?utf-8?B?azNYNHBnUFNnSmVJWmRNaFhSY1Z0NEdiOWNGaHJ1SXR1MzJkYWhLMXBUSFRv?=
 =?utf-8?B?a1ZuaDdza2hyeVo2dzQyK0lBbVlYTyt2WjBJdEc3ZjJMZnhZbjQyWHVXVXFw?=
 =?utf-8?B?Nk42NFZPMm0yQXNEbGhXQjNrN0RVQ1hLdEZCaHZoK2RmeWNPak5qTGVJdGF2?=
 =?utf-8?B?K1g5WElaakxZczdoSTE4RHd2K0xseG1RM0hIRnVXMTN5NDJjb3UwTFNiT0FF?=
 =?utf-8?B?MEtmcEc4RmZmaHY0NzVoR3pieXZWdlRIcFdHVGVzdThSdHA5bWRvdzljc3lz?=
 =?utf-8?B?K29YY09YdEtaMlJrQkc4N3c2NDQxOFBHa2lHWmhycmdDU1NPajVaRVpHQmhU?=
 =?utf-8?B?R28xRDg4YkFjRFFFek9haW1kMU1vSm9QckNpRXhlSUJONElUZWR0dzFuakdp?=
 =?utf-8?B?TFdmOFFCUWIxdTZhMm55Vkh3dkZSWi94UjNhb2xvbEJWRll3YUxMOG9RMldM?=
 =?utf-8?B?T0FuSnlIMHhTZzUwT3YyTjdJVzBTWkZxcXJWOTJGRkFXY2FQM3l6TG93a3V5?=
 =?utf-8?B?b0N4eTZCeS9XK0hYQ2lKaVpaM3RNMUhWY1BXbUozcmFWMlcvS1NjVitFRnFF?=
 =?utf-8?B?T0kzY1FaamIrTDZsdTIxN1BjOFNQaTAvN0d3K0h5WEtTRkRTa0Y1RURqbW9D?=
 =?utf-8?B?V0RiN2JTZTVpL3FMVXg1YnJjNVF2aUIvbnhMRzdjS095SFNtejhBa1A1YnRm?=
 =?utf-8?B?clNYMXc1YWxvNFphaFR6Zy9VdEtJOFVZQXBVcmtZNFgvOU81WVJGa0U2RVVV?=
 =?utf-8?B?Q2c3dW9neTBhVVloQ0ZsK200djIzT1NLQ09yMExxdm1MWU1nM1BhSkhlUG95?=
 =?utf-8?B?aEg1M0laRm5LMzdvTlJQaFBMdmRJekJSVjcyQnUrMCtETHRWNzMwME9Sb2do?=
 =?utf-8?B?Tk9EVjI3ZmYwdVpkeDR5bnpNQjRrdnVicEgweWlYY2c1NXdSWUd5Smwza0tu?=
 =?utf-8?B?VWtyOWU0b1NnWHlJeW9EeDdIU2hzeStWc0JhbEVhdFFVTmI2a1BWZkRPditF?=
 =?utf-8?B?TWNhVzhuUUJkS044OVMyQzArbjJ2NFpuRlFscEZ4NmFyalVRV2JjYXZTSEdm?=
 =?utf-8?B?bUVKRStXK3JYNDcyS2FiS0ZiY2xJMXUycUhJUy81eGhQMm1qcGovWkFpRXJQ?=
 =?utf-8?Q?EPCZi2SgonDtCg202Y?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e97a8625-f500-4549-aaab-08df554ae579
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5310.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:47:07.7620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +1zc8xVSZKxZLOUdt94FgLUlXClmylC53POUP9YkD+FIwn7oyU0GbDnt8cnzti4lNzAmLXfR1VCs1JPWxC7bLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5927



On 12/5/26 6:03 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] KVM: SVM: sev_enable_idle_wakeup_icr() uses x2APIC ICR encoding
>   on xAPIC hosts
> - [High] KVM: SVM: svm_vcpu_run() drops TLB and VMCB state on
>   SVM_EXIT_IDLE_REQUIRED
> - [Medium] KVM: SVM: spurious LAPIC timer IRQs from
>   sev_enable_idle_wakeup_icr()
> - [Medium] KVM: SVM: unbounded retry on SVM_EXIT_IDLE_REQUIRED in
>   svm_handle_exit()
> - [Medium] KVM: SVM: stale exit_int_info not cleared on
>   SVM_EXIT_IDLE_REQUIRED
> - [Low] KVM: SVM: 32-bit exit_code truncation breaks
>   SVM_EXIT_IDLE_REQUIRED tracing
> - [Low] kvm: svm: svm_complete_interrupts() clobbers VMCB exit_int_info
>   and event_inj
> - [Low] kvm: svm: inaccurate EVENTINJ clear comment in
>   svm_complete_interrupts()
> --
> 
> commit 1620d819054cdfe726666bc9ca1d59aff6c97c0e
> Author: Pratik R. Sampat <prsampat@amd.com>
> 
> KVM: SVM: Add host support for SMT Protection
> 
> This commit adds host KVM support for AMD SEV-SNP SMT Protection (SMTP),
> programming MSR_AMD64_IDLE_WAKEUP_ICR when virtualization is enabled on a
> CPU and retrying VMRUN on SVM_EXIT_IDLE_REQUIRED exits.
> 
> [ ... ]
> 
>> diff --git a/arch/x86/include/uapi/asm/svm.h b/arch/x86/include/uapi/asm/svm.h
>> index e806761850921..f9f972177b082 100644
>> --- a/arch/x86/include/uapi/asm/svm.h
>> +++ b/arch/x86/include/uapi/asm/svm.h
>> @@ -136,6 +136,7 @@
>>  #define SVM_EXIT_SW				0xf0000000ull
>>  
>>  #define SVM_EXIT_ERR           -1ull
>> +#define SVM_EXIT_IDLE_REQUIRED -3ull	/* SMT Protection: sibling not idle */
>>  
>>  #define SVM_EXIT_REASONS \
>>  	{ SVM_EXIT_READ_CR0,    "read_cr0" }, \
>> @@ -248,7 +249,8 @@
>>  	{ SVM_VMGEXIT_EXT_GUEST_REQUEST, "vmgexit_ext_guest_request" }, \
>>  	{ SVM_VMGEXIT_AP_CREATION,	"vmgexit_ap_creation" }, \
>>  	{ SVM_VMGEXIT_HV_FEATURES,	"vmgexit_hypervisor_feature" }, \
>> -	{ SVM_EXIT_ERR,         "invalid_guest_state" }
>> +	{ SVM_EXIT_ERR,         "invalid_guest_state" }, \
>> +	{ SVM_EXIT_IDLE_REQUIRED,	"idle_required" }
> 
> [Severity: Low]
> Can trace_kvm_exit() ever match this SVM_EXIT_REASONS entry?
> 
> svm_get_exit_info() truncates control->exit_code (-3ull) to a u32
> (0xfffffffd), and TRACE_EVENT_KVM_EXIT stores exit_reason as an unsigned
> int.  When passed to __print_symbolic_u64(), it zero-extends to
> 0x00000000fffffffdULL, which never matches 0xfffffffffffffffdULL, so traces
> always print raw hex instead of "idle_required".

SVM_EXIT_ERR today faces the same thing too since the tracepoint only carries a
u32 exit reason. I could attempt to widen it but that would a seperate KVM wide
cleanup outside the series.

Exit handling themseleves compare the entire 64 bit so this should just be
cosmetic.

> 
>> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
>> index b90c5f14c1ac9..ad802211ec4f7 100644
>> --- a/arch/x86/kvm/svm/sev.c
>> +++ b/arch/x86/kvm/svm/sev.c
> 
> [ ... ]
> 
>> @@ -3314,6 +3317,31 @@ int sev_cpu_init(struct svm_cpu_data *sd)
>>  	return 0;
>>  }
>>  
>> +void sev_enable_idle_wakeup_icr(void)
>> +{
>> +	unsigned int cpu, sibling, shift;
>> +	u32 core;
>> +
>> +	if (!(sev_supported_vmsa_features & SVM_SEV_FEAT_SMTP))
>> +		return;
>> +
>> +	cpu = raw_smp_processor_id();
>> +	shift = topology_get_domain_shift(TOPO_CORE_DOMAIN);
>> +	core = per_cpu(x86_cpu_to_apicid, cpu) >> shift;
>> +
>> +	for_each_present_cpu(sibling) {
>> +		u32 apicid = per_cpu(x86_cpu_to_apicid, sibling);
>> +		u64 icr;
>> +
>> +		if (sibling == cpu || (apicid >> shift) != core)
>> +			continue;
>> +
>> +		icr = (u64)apicid << 32;
> 
> [Severity: High]
> Does sev_enable_idle_wakeup_icr() work on hosts running in legacy xAPIC
> mode?
> 
> It unconditionally places apicid in bits 63:32 (x2APIC layout) without
> checking x2apic_mode, and sev_hardware_setup() advertises SVM_SEV_FEAT_SMTP
> regardless of APIC mode.  In xAPIC mode, the 8-bit physical destination ID
> belongs in bits 63:56 (SET_XAPIC_DEST_FIELD(apicid) in ICR2) and bits 55:32
> are reserved.
> 
> On xAPIC hosts, the WRMSR either faults (leaving MSR_AMD64_IDLE_WAKEUP_ICR
> at 0 after WARN_ON_ONCE) or targets APIC ID 0 instead of the sibling,
> preventing hardware from kicking the guest vCPU out of guest mode and
> stalling the idle sibling from servicing interrupts.  Format the destination
> according to x2apic_mode, or gate SVM_SEV_FEAT_SMTP on x2APIC mode.

Right. It does depend on x2apic. I'll gate both SMTP and ESMTP enablement on
x2apic in my next spin.

> 
>> +		icr |= LOCAL_TIMER_VECTOR;
>> +		WARN_ON_ONCE(wrmsrq_safe(MSR_AMD64_IDLE_WAKEUP_ICR, icr));
>> +	}
>> +}
> 
> [Severity: Medium]
> Is LOCAL_TIMER_VECTOR safe to use as the wakeup IPI vector here?
> 
> Every hardware idle-wakeup IPI will enter local_apic_timer_interrupt(),
> incrementing APIC_TIMER stats and invoking evt->event_handler().  In
> periodic or low-resolution tick modes (e.g. highres=off),
> tick_handle_periodic() unconditionally runs tick_periodic() without checking
> dev->next_event, prematurely advancing jiffies and charging bogus CPU ticks;
> even in high-resolution mode, every wakeup runs hrtimer_interrupt() and
> reprograms the LAPIC timer.
> 
> Consider using a lightweight wakeup vector without timer side effects, such
> as RESCHEDULE_VECTOR or POSTED_INTR_VECTOR.
> 

Agreed, the timer vector isn't a free wakeup.
I picked LOCAL_TIMER_VECTOR to keep things simple. It's a vector the host always
has set up, it needs no new IDT entry or handler, and the sibling only needs to
be knocked out of guest mode. What the handler does after that doesn't matter
for SMTP/ESMTP.

If the side effects are a concern, I can switch to a lighter vector,
either an existing one or a dedicated one with an empty handler.
I'd also raised this as an open question in an older cover letter so the
folks could chime in to say which they prefer.

>> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
>> index 1d45bcc04112c..6947447daa4bc 100644
>> --- a/arch/x86/kvm/svm/svm.c
>> +++ b/arch/x86/kvm/svm/svm.c
> 
> [ ... ]
> 
>> @@ -3870,6 +3872,9 @@ static int svm_handle_exit(struct kvm_vcpu *vcpu, fastpath_t exit_fastpath)
>>  		return 0;
>>  	}
>>  
>> +	if (svm->vmcb->control.exit_code == SVM_EXIT_IDLE_REQUIRED)
>> +		return 1;
>> +
>>  	if (exit_fastpath != EXIT_FASTPATH_NONE)
>>  		return 1;
> 
> [Severity: High]
> Does svm_vcpu_run() drop pending TLB flushes, ERAPS clears, and dirty VMCB
> state when VMRUN aborts with SVM_EXIT_IDLE_REQUIRED?
> 
> In svm_vcpu_run(), the post-VMRUN cleanup of flush_all_asids,
> vmcb->control.tlb_ctl, ERAP_CONTROL_CLEAR_RAP, and vmcb_mark_all_clean() is
> guarded only by !svm_is_vmrun_failure(svm->vmcb->control.exit_code), which
> only matches SVM_EXIT_ERR.  Because SVM_EXIT_IDLE_REQUIRED aborts before
> entering guest mode, hardware is not guaranteed to have performed those VMCB
> control actions, as established by commits 60d93c27859f ("KVM: SVM: Preserve
> TLB control (i.e. pending TLB flush) on failed VMRUN") and e27fc915c8f5
> ("KVM: SVM: Update control fields on #VMEXIT if and only if VMRUN
> succeeded").
> 
> On retry, pre_sev_run() and vcpu_enter_guest() have already updated
> sd->sev_vmcbs[asid] and last_vmentry_cpu, so cleared per-ASID and pCPU-wide
> TLB flushes are permanently lost, risking stale TLB translations across
> guests and host.
> 

Fair. I believe this can happen similar to a SVM_EXIT_ERR.
Something like so is probably needed:

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2556dd4b961f..2ab52f1110a6 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4797,7 +4793,13 @@ static __no_kcsan fastpath_t svm_vcpu_run(struct kvm_vcpu *vcpu, u64 run_flags)
                vcpu->arch.nested_run_pending = 0;
        }

-       if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code)) {
+       if (!svm_is_vmrun_failure(svm->vmcb->control.exit_code) &&
+           !svm_is_smt_prot_exit(svm->vmcb->control.exit_code)) {

> [Severity: Medium]
> Can returning 1 unconditionally on SVM_EXIT_IDLE_REQUIRED cause a 100% CPU
> mutual livelock?
> 
> If two SMTP-enabled vCPUs are scheduled on sibling threads of the same
> physical core, neither sibling is HLT-idle, so both vCPUs spin in
> vcpu_run() -> vcpu_enter_guest() -> VMRUN -> SVM_EXIT_IDLE_REQUIRED
> indefinitely with zero guest forward progress.  Neither CFS SMT balancing
> (smt_balance() returns false when no idle core exists) nor standard per-VM
> SCHED_CORE (where vCPUs of the same VM share a cookie and are co-scheduled
> together in pick_next_task()) separates them.
> 
> Consider adding backoff, yielding, or scheduler coordination on repeated
> SVM_EXIT_IDLE_REQUIRED exits.

Right, KVM doesn't prevent this but this is a userspace placement problem
especially if the user pins tasks on sibling thread of the same core. I have
QEMU patches that gives each SMTP vCPU thread its own cookie and core
scheduling ensures a livelock never occurs.

> 
> [Severity: Medium]
> Can svm_complete_interrupts() re-queue a stale event from
> vmcb->control.exit_int_info after SVM_EXIT_IDLE_REQUIRED?
> 
> If hardware leaves exit_int_info untouched on a pre-entry abort like
> SVM_EXIT_IDLE_REQUIRED, svm_vcpu_run() calling svm_complete_interrupts()
> with control->event_inj == 0 will read the stale exit_int_info from a prior
> exit.  For example, if an AP exits with SVM_EXITINTINFO_VALID set and is
> then reset via SVM_VMGEXIT_AP_CREATE (kvm_vcpu_reset() -> init_vmcb() does
> not clear exit_int_info), a subsequent SVM_EXIT_IDLE_REQUIRED with
> event_inj == 0 spuriously re-queues the pre-reset event into the freshly
> reset AP.
> 
> Clearing vmcb->control.exit_int_info (or calling svm_cancel_injection()) on
> pre-entry VMRUN aborts would avoid reading stale EXITINTINFO.
> 

I don't think any clearing is needed since a stale value from an earlier exit
can't be observed after these exits 

> [Severity: Low]
> In commit "KVM: SVM: Re-queue events that were never injected", does
> svm_complete_interrupts() clobber control->exit_int_info and
> control->event_inj in the VMCB before svm_handle_exit() inspects them?
> 
> svm_vcpu_run() calls svm_complete_interrupts() before svm_handle_exit().
> When control->event_inj is non-zero, overwriting control->exit_int_info and
> zeroing control->event_inj in the VMCB causes dump_vmcb() on SVM_EXIT_ERR to
> report event_inj as 0 and misreport the staged event under exit_int_info
> (and trace_kvm_nested_vmexit() to log the overwritten value).
> 
> Using local variables instead of mutating control->exit_int_info in the VMCB
> would preserve the diagnostic state.
> 

Since svm_cancel_injection() was folded in, the same behavior applies here:
svm_cancel_injection() already moved EVENTINJ into EXITINTINFO in place.

> [Severity: Low]
> As reported by Sean Christopherson on v1 [1], the comment added to
> svm_complete_interrupts() in commit "KVM: SVM: Re-queue events that were
> never injected" inaccurately states that hardware clears EVENTINJ when it
> injects an event.  Hardware actually clears EVENTINJ unconditionally on
> #VMEXIT when exiting guest mode (as documented in shutdown_interception()),
> whereas pre-entry exits abort VMRUN before entering guest mode and leave
> EVENTINJ intact.
> 

Ack. Have a reworded comment in the thread above which should make things
clearer.

