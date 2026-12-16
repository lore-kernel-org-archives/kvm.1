Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797402332;
	b=UGxfdgtyHFCQkcKLYVgdSjd9G7bxTTqNR0HgGdYrOms6FgJq0ODLqOhaputa2inrZnTQ
	 ySPBJ8oG/VUw6qgjKCMi1vs53xnuAPifcEdtGMRvu9Wf/5qN7EZ8J0uBVmyXBX8LB4qQ/
	 v9gg2ILOwLRmzAJDZMkrqwJJTCLVOU/35LGx52dXmVAvecIlbZU4WZUeqIAGUqAYXlfS5
	 wHpzmkVfOebafaHLwriXWiVx4LygXVI6oagRh/mGDiA3X3Q6EalXWE8V1OXIdTJ5jNlvl
	 h+w8tnejgtQ70YZWvSw0PtLlreqOO6lqA+psQGdITRbzlhLixOMumTIWh/nakg0NOrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402332;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=eygMBzOd4xJnq9Jlz0lJa71ZRJYaAm4OvcQ59rrH5q4=;
	b=ogXsSYcga19UDi5lLTHpvgpQcfppzPoNdarmPUipAcbDyS6xTB+peHd9kQ+Wuztg93DU
	 xMdBdvG08pMv8uM2sV3aKDlGV46QUFORteiuzq5T4n7SKTTEeoKsAhmJcwQOq5HGR9Sy4
	 DVmMe6RnMIO3NukIh2NQirRxMRg5Ig91KriNI/4kGqACNR+mAdDimJY6BqS/gliyMjkcY
	 DvwF5rNzcf6m2qAaoTCMSPMt16caHtaLVvd9pye2xDknTXyMGXgT2KeKAdqE4JJ/oln/N
	 CUJPA89XDQHeWu67S2h9rdW37BzAx5owqloZaOFraPl5Fq2cDvpi8vm57uZ4eQnawjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j+ZXbSDf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.32
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012032.outbound.protection.outlook.com [40.107.209.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571E8606A31D;
	Wed, 16 Dec 2026 06:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j+ZXbSDf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q+Nmv0rdGIvWs6wioJHJmTysTmZhrkKtWvcmtQ/O/Vs5r3xcQREhM7hYUG0VPQqX1YWBlcR8qZx1p0dPhw87xssC4cseuzxoIkeriNIwHCzLFCAHwo0P6FPkkMBm5XXiatdKujmDaKYney9uZsiRS8Oj9B+GFDyw9L5iQVDY5LYNxXhDjXaIqPsAKgYpDJjVeGithHVjTBVgYwnVUe0kBvhPE61ZzJjpbGfCOPJRrSFnLkceC5KZNixtqlOpsLO2A6JJ8DCJiVESCFoYmaCRIpCqj+DyySOWQfb7TnEpB5oTHH4UcYW5H4GHwQ8rqEKkENcWVqOa3NhAP7fNWHn7jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eygMBzOd4xJnq9Jlz0lJa71ZRJYaAm4OvcQ59rrH5q4=;
 b=FtiY0fxNZCeji673YXQDaM2lQB46ZDEvSWkDNc4V5cJCYZNdmHsJbstnNTz3QW/hgYQeA+BtjVMvmOpZqTTgz3oziz/ZzYzQfX0swgJrtVqhUf/FUoqfJmqrDVmMlT2V9ktOhArFJt50uFfrq3zO44oAiHy2W/0AP8L0IGAX8jLRVbkjzWfd3KuCEvw6ZjnI9oA6lLGfJAVZXAJkdyFo9OHfr0G+v6IQu5UwuIscnUaWOjGroUp63JpfT0SPqjYNX9X2LlE9KB05shfmT2ls4ytqQI1xKBCFrzRVQaEbZ7wUuUHHGUvWsNP4eYYOKXBjG0wRllX/wQWwSWHKSHc1KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eygMBzOd4xJnq9Jlz0lJa71ZRJYaAm4OvcQ59rrH5q4=;
 b=j+ZXbSDfgd1Tqr6DFRr6u13wwrbj4XZrWtrg5DzSJAs1uOv9U/bI9PkKvaCgl7Z2q6F67lDBjAVOu7uCOHkaB0KJD3SDWxhzY4OLeOBJ9i4m3W4jq5Xu7x1lo6DWXE/KoE64/W3L1gn7JPKwK4fjNAyp4uqt74eAP6uCUlQifWM=
Received: from CY5PR20CA0004.namprd20.prod.outlook.com (2603:10b6:930:3::17)
 by PH8PR12MB7351.namprd12.prod.outlook.com (2603:10b6:510:215::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 06:25:26 +0000
Received: from MWH0EPF000D894E.namprd05.prod.outlook.com
 (2603:10b6:930:3:cafe::7c) by CY5PR20CA0004.outlook.office365.com
 (2603:10b6:930:3::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 06:25:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000D894E.mail.protection.outlook.com (10.167.249.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 06:25:26 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 00:25:11 -0600
Received: from [10.85.42.255] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 00:25:03 -0600
Message-ID: <ab3812be-91f4-4ae1-8087-fe199630d829@amd.com>
Date: Wed, 16 Dec 2026 11:55:02 +0530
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
Subject: Re: [PATCH v2 2/2] x86/sev: Add per-node RMPOPT windows for >2TB
 systems
To: Ashish Kalra <Ashish.Kalra@amd.com>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <seanjc@google.com>,
	<peterz@infradead.org>, <thomas.lendacky@amd.com>,
	<herbert@gondor.apana.org.au>, <davem@davemloft.net>, <ardb@kernel.org>
CC: <pbonzini@redhat.com>, <aik@amd.com>, <Michael.Roth@amd.com>,
	<Tycho.Andersen@amd.com>, <Nathan.Fontenot@amd.com>,
	<ackerleytng@google.com>, <jackyli@google.com>, <pgonda@google.com>,
	<rientjes@google.com>, <jacobhxu@google.com>, <nikunj@amd.com>,
	<linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
	<linux-coco@lists.linux.dev>
References: <cover.1796076281.git.ashish.kalra@amd.com>
 <f519de76c09b2ebcb8dbe8ec584abc5b07571431.1796076281.git.ashish.kalra@amd.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <f519de76c09b2ebcb8dbe8ec584abc5b07571431.1796076281.git.ashish.kalra@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894E:EE_|PH8PR12MB7351:EE_
X-MS-Office365-Filtering-Correlation-Id: 36970b3f-e2e5-4b22-ea34-08df5b3d5f63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|7416014|1800799024|4143699003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|11063799006|921020|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	bkNstWTgWmBBFO4LDJRhDV4sfVLPwatdIhRcIPyayn8wMgUZnZ7Yshx2mlh2+yhdqFGHL1eys2fuWfEqr1RuSOhLuUxl/WeKjm40H4i/CdqHwYfu+AEVgibtszuoT5y7wA+gBynbqe3eAQ4OLO/njKakc06VxL1S9vZKARjAunCSHPNSy93zNFN3ZzPBH+TkScSzXcQ4ep4CnTiqpLHBnKrxzcXZO1PYmfMfCcniObu4Jd1IIqbzzDaMcoUO0EwJn9eIuqhdo9JsxKJwoPruO9KfO/r0u2oHNcGxIOvAqWU+lJ5GCO4j0cviyhPtN6abH7lXfYhXmKBLzUFsosOvKgIfBXpVMfYkPxJ0k/MuTWnMbEIRQ6n8UMvoMDes6u1v4ZGG8zEuMp5L1+/B2eZG81Yh6AaXaLtiKJAdf0yDjDFJg+l0BjvSOysDlrLRcIVx+XJATwIlg/weNXe54Czt9F4x7dwDyXbrd/WR4BS3+WomCnku9xTuLsr8cmrnFb5NVrGDqQ5r/bUNF/peK0/rMeOfWPOXrjvTh3iR1hUANBRCB5T6nuY3SDs7X1dPaOhcWQxzux3SsZUYbywm9IGl8Dn1dTVjgtWEeJSJcFsXJIwgN8Ida3D5p/vyvcR2tACmC2AyJWiBIaFrfeIcBwy08Se69/1janYS1eYzb3NrE5NUns6xi1EN/TN90MvqcazlVN6DrMtYkymBpNFcAZEFifm8yzpk1QT4Eu2nvg6fRsA=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(7416014)(1800799024)(4143699003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LucfCB+yL+etEgGaLKUZYU39CNnXxENguF33FKvtFrTbbk5pGcc1O/1LM2NSAKsyJLrL1cqIhnxk8Rh5KmMIqUE8CK+oOPXTLwEg6OuSkYOSLRuHT25pB4u3xY9f4hvf5/P8v/U6OZoU516vUipKNmxeZ8oL2KQ5ImljzfRY7w9eVbv9cNEDxVOMq9fBQxI9F+z51i/KxkEm4iQsp4gFnlEcmrACCcNhiO8enzZLZ0kfarXbv0kKftO90Sygb+yMTej+C5Fpu/2BdhI1CorZNm0BWHaFoiPSWmxcZbtJvvuv36vIiwel5xgQWNAqf2zJgzB5zLgzX/rqc/kCcxmwNnzF3N7ik9r6Bxa3vbUwisRoaDSSVT6xmA2PGr1nyGlK8xSSuiciJv9WhKHsVBr8UeUCvTXEE6b6W4ednDk4A+55wLEQqnNAugFvyrIvwIDV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:25:26.0355
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36970b3f-e2e5-4b22-ea34-08df5b3d5f63
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7351

Hello Ashish,

On 12/1/2026 4:21 AM, Ashish Kalra wrote:
> +/*
> + * Return the 1 GB-aligned RMPOPT_BASE for @node: slide a window across physical
> + * memory and keep the base whose window covers the most of @node's own memory.
> + * When all of RAM fits in one window, use the start of RAM.
> + */
> +static u64 rmpopt_find_best_window(int node)
> +{
> +	u64 first_gb = ALIGN_DOWN(PFN_PHYS(min_low_pfn), SZ_1G) / SZ_1G;
> +	unsigned long own = 0, dist = 0, best_own, best_dist;
> +	u64 base_gb, best_base_gb, gb, last_gb;
> +
> +	if (rmpopt_single_window())
> +		return first_gb * SZ_1G;
> +
> +	last_gb = ALIGN(PFN_PHYS(max_pfn), SZ_1G) / SZ_1G;
> +
> +	/* Prime the first window. */
> +	for (gb = first_gb; gb < first_gb + RMPOPT_GB_WINDOW_SIZE; gb++) {
> +		if (rmpopt_gb_to_node(gb) == node)
> +			own++;
> +		dist += rmpopt_gb_distance(node, gb);
> +	}
> +	best_own = own;
> +	best_dist = dist;
> +	best_base_gb = first_gb;
> +
> +	for (base_gb = first_gb + 1; base_gb < last_gb; base_gb++) {
> +		/*
> +		 * Sliding-window optimization: the window advanced by 1 GB, so
> +		 * rather than rescan it, drop the region at @leave that fell off
> +		 * the bottom and add the region at @enter that came in at the top.
> +		 */
> +		u64 leave = base_gb - 1;
> +		u64 enter = base_gb + RMPOPT_GB_WINDOW_SIZE - 1;
> +
> +		if (rmpopt_gb_to_node(leave) == node)
> +			own--;
> +		if (rmpopt_gb_to_node(enter) == node)
> +			own++;
> +		dist -= rmpopt_gb_distance(node, leave);
> +		dist += rmpopt_gb_distance(node, enter);
> +
> +		if (own > best_own || (own == best_own && dist < best_dist)) {
> +			best_own = own;
> +			best_dist = dist;
> +			best_base_gb = base_gb;
> +		}
> +	}
> +
> +	return best_base_gb * SZ_1G;

RMPOPT can optimize any 1GB range right? Is there a reason why we would
like to always want to RMPOPT a contiguous 2TB range from a base_pfn?

What I'm getting to is, can't we just start from local node, RMPOPT the
range given by get_pfn_range_for_nid(), find the next closest node,
RMPOPT that, and continue until we reach the 2TB limit? Is it an
overkill?

Also shouldn't we first RMPOPT the range where kernel is mapped? I'm
assuming that speeds up syscalls from remote node / kthreads running
on the CPUs of remote node.

> +}

[..snip..]

> @@ -674,15 +796,19 @@ void snp_enable_rmpopt(void)
>  		return;
>  
>  	/*
> -	 * A core's RMPOPT_BASE covers at most 2 TB.  Program every core with
> -	 * the start of RAM to optimize up to 2 TB.
> +	 * A core's RMPOPT_BASE covers at most 2 TB.  Give each NUMA node the
> +	 * window that best covers its own memory and program it on that node's
> +	 * cores; for <=2TB systems every node resolves to the start of RAM.
>  	 */
> -	pa_start = ALIGN_DOWN(PFN_PHYS(min_low_pfn), SZ_1G);
>  	base = rdmsrq(MSR_AMD64_RMPOPT_BASE);
> -	if (!(base & MSR_AMD64_RMPOPT_ENABLE))
> -		for_each_cpu(cpu, cpu_primary_thread_mask)
> -			wrmsrq_on_cpu(cpu, MSR_AMD64_RMPOPT_BASE,
> -				      pa_start | MSR_AMD64_RMPOPT_ENABLE);
> +	if (!(base & MSR_AMD64_RMPOPT_ENABLE)) {
> +		for_each_online_node(nid) {
> +			u64 nbase = rmpopt_find_best_window(nid) | MSR_AMD64_RMPOPT_ENABLE;
> +
> +			for_each_cpu_and(cpu, cpu_primary_thread_mask, cpumask_of_node(nid))
> +				wrmsrq_on_cpu(cpu, MSR_AMD64_RMPOPT_BASE, nbase);

Shouldn't this preserve the MSR_AMD64_RMPOPT_TABLE_SIZE bits? I
thought those bits were read-only and this write is clearing
them no?

Doing a FIELD_MODIFY() for just the MSR_AMD64_RMPOPT_BASE_ADDR bits
from the original read might be safer here considering potential
future extensibility of that MSR.

> +		}
> +	}
>  
>  	mod_delayed_work(rmpopt_wq, &rmpopt_delayed_work,
>  			 msecs_to_jiffies(RMPOPT_WORK_TIMEOUT));

-- 
Thanks and Regards,
Prateek

