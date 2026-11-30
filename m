Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021213;
	b=O4VYuzaTb8gniKLgXDthxZ5KgNa2NfPvcCy57ecLRQoslQdQ104kzb6LzvXM0fgwtoeh
	 Pvu/BUUfPLewuL7L9UpxUoFD5KlPFrSHz7qp5d5Bh+l8b4BZ6wHd9HUj0n9h5RtsfgnPz
	 Qnm76rV5epH4h/y1MGMPsJcCDsmOp9nRiGEudCsaOmW97Y4fNNKkpsYpHQ1nCHqkj4zzg
	 mtJtwE6iFz0qdXwM265ervGY7DvzzLw1OfnOL4ipxVsEfYq0IA18noYWKEdIrMV3ksMBO
	 bLV+8tqv/Q0Wfp/mqoIBsv53xeV8lqimQIY//oVkLk8nmROVlV3dOCtZiYvolKnxkKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021213;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 CC:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=T9fIgQ++iwrUu64lAGA8VQHCXr7hzEMZlqqA0VBFAI4=;
	b=XSaB+4FzjeD81+77//zaprikDzPY7lCwc82DntrWEC9DjuQ9azhDs8NPtYx915vJIRKI
	 SABPCkRqzgFwyNHvlilvdSHXMs5NKOlfp/AN5WoSsSm10T2RQs+ausrJExQmM18JJkFZk
	 ZEQRCfg4vZ3rJJBhxKx13VLVqsqm2fDMs3PCQLvPVm8q0bfShRVD9RzsbopUUjxF4vRGW
	 cEZngt6kCb2o9wTJKHghfaQSywmxwse23ryV1uUcwkolc0xkoFAm2ipy13hyI6AEVFioS
	 ImUH8GmYwNMfKnYJoRuJENTElOIbrHNNnPnC7Err2/4kgLTxBexYWJOmuyhR+EStcyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="WX/ONtFZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.19
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011019.outbound.protection.outlook.com [40.93.194.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE74606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 06:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE74606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WX/ONtFZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ep/TwGMA2pEHZFslO3BI3gXFZeAC6yelDlhROajJBzGr9ze6jnYd3LFkqiRA2U8vovGt0k/dw1kP70cpby86LfACB8YBBTOoDUHccYb07UK0I9QLzn8UkmMvjVTudo5RlSqWaHvs1dFKlsbuD4NJQFaotnm44mPqJuVQZAt4seN7ZMTwKdSXUghEB9BOQgXdiqUVrf+I0xw1Sb0SCYnIiSyya57a7dtB0MJH/mIv3hpoqGZSmXLRO2Nkl1rySOzc2ObccWPa63VlfF3c+I71GFYd25nyJk4BKJgyKfTWkK5PL99Pr0KPec/xd/JnTiT+wbQMtwvX6V+mDZHmFEFlBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T9fIgQ++iwrUu64lAGA8VQHCXr7hzEMZlqqA0VBFAI4=;
 b=OvBuwrMNSlV74XVF1zQYaSJ6JPSt3VlxrPZs0ynQMAtGr8CDhc0v3weOfmNTbJkNEouGoYrjsMW+hB18zN5mNs8riQIY7auiMni+nH1VvxPSi17IqyxgAHuJ6ddnXXcnnW8k8ExCmRkfol1ggAf9mUJ38VyjVatylZPv6jaPkLaA7oXXnqMiIXB+pgFhJl2krPXbdemN9Vg2cvTwwfmq+7PNwySVZ+65QdT+XDsIgD/jX7F1e8agVeeubJFsGK2K4LttMxMJH24qBScxibF5KBbqG2FnC8Olc2UWPJCMJVbu+eGnZDXmooiX6OZPsWcbDIZV3DxnCbgmfYDedZXJ0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T9fIgQ++iwrUu64lAGA8VQHCXr7hzEMZlqqA0VBFAI4=;
 b=WX/ONtFZ24VnVcgKAb5GnIVRnzGPykr+5yOpCunDu+xenArl35BLQzrZmFVAhGu9/JedkV6vrFt1RLfM5yT1feaMBNVUjMnFUX/+/binlPO14w4/VGjqtzYBrdBQb5RZpcEiJTRZz+LtAUcB2sJJyqlpVxqVf435QZtpnBfouhs=
Received: from PH7P223CA0018.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:338::35)
 by SA1PR12MB8723.namprd12.prod.outlook.com (2603:10b6:806:385::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:46:49 +0000
Received: from SJ5PEPF000001D5.namprd05.prod.outlook.com
 (2603:10b6:510:338:cafe::28) by PH7P223CA0018.outlook.office365.com
 (2603:10b6:510:338::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 06:46:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D5.mail.protection.outlook.com (10.167.242.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:46:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 00:46:47 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 00:46:47 -0600
Received: from [10.136.44.188] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 00:46:46 -0600
Message-ID: <1f65d421-c510-43ed-b4e1-e6a0568149cb@amd.com>
Date: Mon, 30 Nov 2026 12:16:40 +0530
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/12] KVM: SVM: Advertise LbrExtV2 to userspace
To: <sashiko-reviews@lists.linux.dev>
CC: <kvm@vger.kernel.org>, Shivansh Dhiman <shivansh.dhiman@amd.com>
References: <20261019210532.378628-1-shivansh.dhiman@amd.com>
 <20261019210532.378628-8-shivansh.dhiman@amd.com>
 <sashiko-outbox-178255@kernel.org>
Content-Language: en-US
From: Shivansh Dhiman <shivansh.dhiman@amd.com>
In-Reply-To: <sashiko-outbox-178255@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D5:EE_|SA1PR12MB8723:EE_
X-MS-Office365-Filtering-Correlation-Id: baaaee54-2114-47ce-7096-08df4eadb52b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261026130827099003|261028144727099003|261026140227099003|261026121527099003|261026135527099003|261022113327099003|261022105027099003|261102123227099003|261022075727099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	oozdgmLTPDFFbvbjAdfibizSKjZSwX54df21yRQgFfxPs1hWs1NL7eFBxyJLZ6IHvWu19YKTbJo3vEfTHTFNV59P1mlKE4+gzSOFxJI5Sf2Wch10pNMfhFmu4eujWfkviQwke/nfH1P3Dmn7Y/p4pJV3OCy+12Co4QRerkmyZZoFwTQt47fColDu8vnBuqRMCSL+MTlOldjWiId61/NdbNc/Dzw+QRCz8FRciJzQ2jTwfUZ7S1cWS8DgQJEbsluBjyTAFrs34zi860FuIFHIornreibE+p8v4bPWzJKm/ZGH6iSno2Fi71snrd4+PjBXFVgYCh3I6bk8+QGT1WBRXhPehuct498lrQabXun4OXKO/lxScQ68UVY5B1r73JZCz1+Zd8hE7t4DEVrCK1UAFCdnLm3yjHjhz9/XWDgMqQqhtGNsXCLFRbUOe65BnTNulMwuqTpL39FOW1PFJX+T4iMzDjRL3XEwleqJKxPa4B64FVMt2KTvEzGZacVL2KME4isySlZfyGbAkr4/k8uM9ULgrmivsqJoU7GWZumnTayxsGz7chnzHh59BdTFuZBCfX5mGRwMAfkNxKtfvBi4Be0ahHUODAn0HKJg8kJxxyr83MbiWn5crTyiud/rA3uNl0SB7kOLM3MEZ5NxpDBjCpms/rg4YGOeduNhhmm+xBOeVU9vibko0htiBgbQJMots23reXuu/DATyt4i1PgrsQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026130827099003)(261028144727099003)(261026140227099003)(261026121527099003)(261026135527099003)(261022113327099003)(261022105027099003)(261102123227099003)(261022075727099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9eyG/zKYf2M8qbfCd22X5tzAM+p3Vs+xDwm1MOA9K71g/DBNN5Ut4xYUq3+nacgCOc2O2ggq5K/jyrW3MXakrgcFzCoBkog+kQsyMGwbnOtjGKZZUbvSYz4kxRgh/cJt7JsLmJQkCrA80IsA8A4Fmt6ayorfcJDDSP77PsN+2/kwJK5zwMg/e3FiaoPuWQQ0BKxLQSecbX7K/Ddwp8Wmv7QDvXe/uFtX668PzyLyMw0XvEacVSkr2MO6FsuWVOAwgW3jui13Ei7WBKjZE8QxI0XJkOWiBcPf94jfq+7H3UMGH2EHCTiFB6cphKmA0y2OhAS6Ez7zTYkPWSpwjwdjukBAn+VDhbmjiKYDITmjpFVa68D6Xr7ia17mjGdL0QfnEh935YrfzjcGPbtkQ8Xcfujk43CtPEI4hzWLuO13Km8jbBx34a61WyhNQSG47oJ5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:46:48.4279
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: baaaee54-2114-47ce-7096-08df4eadb52b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8723



On 20-10-26 02:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential issue(s) to consider:
> - [Medium] KVM: x86: __do_cpuid_func() reports lbr_v2_stack_sz when LBRv2 is disabled
> - [Medium] KVM: SVM: AMD_LBR_V2 not cleared in svm_set_cpu_caps() when !enable_pmu
> --
> 
> commit 7e80a77e67ad5de914e6e6583e6c7b559aacbce2
> Author: Shivansh Dhiman <shivansh.dhiman@amd.com>
> 
> KVM: SVM: Advertise LbrExtV2 to userspace
> 
> This commit advertises X86_FEATURE_AMD_LBR_V2 and reports the LBRv2 stack
> depth in CPUID leaf 0x80000022 when LBR virtualization, the mediated PMU,
> PerfMonV2, and a 16-entry host LBR stack are available.
> 
>> diff --git a/arch/x86/kvm/cpuid.c b/arch/x86/kvm/cpuid.c
>> index adafd6fa2c542..bb24d83621328 100644
>> --- a/arch/x86/kvm/cpuid.c
>> +++ b/arch/x86/kvm/cpuid.c
>> @@ -1258,6 +1258,7 @@ void kvm_initialize_cpu_caps(void)
>>  
>>  	kvm_cpu_cap_init(CPUID_8000_0022_EAX,
>>  		F(PERFMON_V2),
>> +		SCATTERED_F(AMD_LBR_V2),
>>  	);
>>  
>>  	if (!static_cpu_has_bug(X86_BUG_NULL_SEG))
>> @@ -1904,6 +1905,8 @@ static inline int __do_cpuid_func(struct kvm_cpuid_array *array, u32 function)
>>  		cpuid_entry_override(entry, CPUID_8000_0022_EAX);
>>  
>>  		ebx.split.num_core_pmc = kvm_pmu_cap.num_counters_gp;
>> +		ebx.split.lbr_v2_stack_sz = kvm_pmu_cap.num_branches_lbr;
> 
> [Severity: Medium]
> Should __do_cpuid_func() in arch/x86/kvm/cpuid.c check
> kvm_cpu_cap_has(X86_FEATURE_AMD_LBR_V2) before populating
> ebx.split.lbr_v2_stack_sz?
> 
> When enable_pmu is true on an LBRv2-capable host, kvm_init_pmu_capability()
> copies kvm_host_pmu into kvm_pmu_cap:
> 
> arch/x86/kvm/pmu.c:kvm_init_pmu_capability() {
>     ...
>     memcpy(&kvm_pmu_cap, &kvm_host_pmu, sizeof(kvm_host_pmu));
>     ...
> }
> 
> In svm_set_cpu_caps(), if lbrv is false, enable_mediated_pmu is false, or
> kvm_pmu_cap.num_branches_lbr is not SVM_LBR_V2_STACK_SIZE, KVM clears
> X86_FEATURE_AMD_LBR_V2 while X86_FEATURE_PERFMON_V2 remains set and
> kvm_pmu_cap.num_branches_lbr remains non-zero.
> 
> When userspace invokes KVM_GET_SUPPORTED_CPUID, __do_cpuid_func() for leaf
> 0x80000022 only checks enable_pmu and
> kvm_cpu_cap_has(X86_FEATURE_PERFMON_V2). Wouldn't this cause
> KVM_GET_SUPPORTED_CPUID to report a non-zero lbr_v2_stack_sz in EBX even
> when X86_FEATURE_AMD_LBR_V2 is cleared in EAX?

Yes, thanks. I'll set lbr_v2_stack_sz only if kvm_cpu_cap_has(X86_FEATURE_AMD_LBR_V2).

> 
>> +
>>  		entry->ebx = ebx.full;
>>  		break;
>>  	}
>> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
>> index 69f9ea746bb6f..ea7535ccc3fe6 100644
>> --- a/arch/x86/kvm/svm/svm.c
>> +++ b/arch/x86/kvm/svm/svm.c
>> @@ -5843,6 +5843,18 @@ static __init void svm_set_cpu_caps(void)
>>  		if (kvm_pmu_cap.version != 2 ||
>>  		    !kvm_cpu_cap_has(X86_FEATURE_PERFCTR_CORE))
>>  			kvm_cpu_cap_clear(X86_FEATURE_PERFMON_V2);
>> +
>> +		/*
>> +		 * LBRv2 requires LBR virtualization and the mediated PMU to
>> +		 * let the guest own the LBR stack, and is enumerated through
>> +		 * PerfMonV2's CPUID leaf.  KVM also can't faithfully virtualize
>> +		 * a stack depth other than the architectural 16 entries, as the
>> +		 * VMCB save area provides exactly that many entries.
>> +		 */
>> +		if (!lbrv || !enable_mediated_pmu ||
>> +		    !kvm_cpu_cap_has(X86_FEATURE_PERFMON_V2) ||
>> +		    kvm_pmu_cap.num_branches_lbr != SVM_LBR_V2_STACK_SIZE)
>> +			kvm_cpu_cap_clear(X86_FEATURE_AMD_LBR_V2);
>>  	}
> 
> [Severity: Medium]
> In svm_set_cpu_caps() in arch/x86/kvm/svm/svm.c, both
> kvm_cpu_cap_clear(X86_FEATURE_PERFMON_V2) and
> kvm_cpu_cap_clear(X86_FEATURE_AMD_LBR_V2) are inside the if (enable_pmu)
> block:
> 
> arch/x86/kvm/svm/svm.c:svm_set_cpu_caps() {
>     ...
>     if (enable_pmu) {
>         ...
>         if (kvm_pmu_cap.version != 2 ||
>             !kvm_cpu_cap_has(X86_FEATURE_PERFCTR_CORE))
>             kvm_cpu_cap_clear(X86_FEATURE_PERFMON_V2);
> 
>         if (!lbrv || !enable_mediated_pmu ||
>             !kvm_cpu_cap_has(X86_FEATURE_PERFMON_V2) ||
>             kvm_pmu_cap.num_branches_lbr != SVM_LBR_V2_STACK_SIZE)
>             kvm_cpu_cap_clear(X86_FEATURE_AMD_LBR_V2);
>     }
>     ...
> }
> 
> When enable_pmu is false on an LBRv2-capable host, kvm_initialize_cpu_caps()
> still initializes CPUID_8000_0022_EAX with F(PERFMON_V2) and
> SCATTERED_F(AMD_LBR_V2), and svm_set_cpu_caps() skips clearing them.
> 
> Because kvm_vcpu_after_set_cpuid() populates vcpu->arch.cpu_caps from
> kvm_cpu_caps, doesn't this leave kvm_cpu_cap_has(X86_FEATURE_AMD_LBR_V2)
> true globally and allow guest_cpu_cap_has(vcpu, X86_FEATURE_AMD_LBR_V2) to
> be set if userspace passes leaf 0x80000022 in KVM_SET_CPUID2 when enable_pmu
> is false?

Makes sense. I'll restructure the logic here.

> 
> With the earlier commit ("KVM: nSVM: Propagate LBRv2 state across nested
> transitions") in this series, svm_copy_vmrun_state() and
> __nested_copy_vmcb_save_to_cache() check
> kvm_cpu_cap_has(X86_FEATURE_AMD_LBR_V2), while nested_vmcb02_prepare_save(),
> nested_svm_vmexit_update_vmcb12(), and nested_svm_vmexit() check
> guest_cpu_cap_has(vcpu, X86_FEATURE_AMD_LBR_V2). Wouldn't leaving
> X86_FEATURE_AMD_LBR_V2 set when enable_pmu is false cause KVM to copy LBRv2
> state into the L1 MSR_VM_HSAVE_PA area during SMM transitions and propagate
> DBG_EXTN_CFG_LBRV2EN across nested transitions without mediated PMU support?
Ack.


