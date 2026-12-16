Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397195;
	b=SpndyrVejoaPff5k3xG2XTTBNCnDProeYrn8BHE+HegV02lG7jb4ziqTONrn1VzXbF+x
	 6iDv2k2H8Eb9ChWJVpfI/iy7MzvTOiWryCUmD15vEKE5ftzSM2RFp9Xx7L+/47LEt31kS
	 p8qm7V4sSjBr/xgFJJJyHElIhWnsMMmAHm1XMwXSHB4Md7u3xxysgqo+RkxBYcVuAMcDq
	 sYjZ2urq+1uB7m2id3wHl1pESGT35pFktJ023/VBFw5LzhRPL/jLCdMOx5Lw/Vv7TEWm4
	 L9xlzdtF1neYxrw7Rj+G2dMK1+UlotSq2SlrW9aRyN70lLzPAidrUc3bvq5NrXFNWow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397195;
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
	bh=uXzjj0IJYDcwuC8jjwEiK+nZgSaZWD2a2YvSkq3ZkCU=;
	b=r5BQKHNuIckKqGKEsOCAmymJ5SE5bQk7NLPwmL+OE0qI8eSsJv1M9GH8pRVfJSojUKJU
	 eHadxsr6oTDolJrPtCnwE//L7y59HKed9IoOkvtIY3iknL1KZWxNxXvUa8GY/x8bCXTys
	 CL8OwQP+92QTX04LLF/7ALZrqlNiqQVwHPNRGceFYKEA+iA3wCSelF5+kgnqRJPmDbPmD
	 f1+WMOBlaMGn4jvN6VQbTA76Kp+d7CkkGudPBGtBCPSp9R5kJc/P/ONLfc5ljR/opsXQu
	 15i2+peS3fzFJlqtsTUmHd8hxiCc4F2FlgyklU2NeC+ZqI5MNnZhrBtDujPEbC0be0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hngGGT02;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.38
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010038.outbound.protection.outlook.com [52.101.201.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE566606A321;
	Wed, 16 Dec 2026 04:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE566606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hngGGT02
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cQl/9EFTLTxU1Xj3UVJHQ7uLEI5kh4QOnDKHmpjhLUiRBAf0ciAlaNXG7pnpbQmPh9KlCCtTteUU0MOqYo/wiw4/xT++U7I0eEnybn5PH+ohQg2NXNnRjbLgG79OKRLyXZNpjQb4WDYjax4KlXEAqqgtXk17zIiOA2WcnFZlWKKZASsK+K0irUWFX7pA4VKqJoHAzHzoeuud6MVbxCXjZC+irWhJ4af7Of3RF0Wd6WLkse+dDK4/1DweBwI9x+GOlTjJFBLy9o5GMolDTdLqTxFQkl28UeXNyRkud570nmbD3gIO0K9k9nYXNrf6J+Snl/Pfno6R61ui9IpEoeLGaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uXzjj0IJYDcwuC8jjwEiK+nZgSaZWD2a2YvSkq3ZkCU=;
 b=tI9al0UDvuQExCoIJOLvWIe+9oDUzg6Q4T/ADpAEpCWK4OKGk9cBpl+PCUeEHXXGIKzu63MCShMxcnraa2ghlthNccCMJUqGK/Mg5xxrhmDGUZGUK15sKbXISFETLEYc46GbDbYzIbthEs2aN16N5Fky2nPeEVDzAgavUq39WYNjvYBZ1FOp990anfz+/2Tb0i/0XOAH3jm7xcfx2iRWNY+eCf+jr3/IqQnFIzJ0RjY2dZiFc7R1zyjbGwHV08trtERANKiZUmcDQwD148eZqZ9oA0asXbuV/SMx9HRr5MC/BWYRLhzb88YdahTP4M0Cay4qweBXcofW1iOsiNaqpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uXzjj0IJYDcwuC8jjwEiK+nZgSaZWD2a2YvSkq3ZkCU=;
 b=hngGGT020ucYh/QlreDdBwxxuQ9aEzdGdmOE1Pmm6dnPDek+KPfQWyhAZd3bRRJU5mS5hkQzE/F86F3lxxLlYRpKpeMo01LtuJxjDFg+/t2DYDpXqBeNCZ5asxXlpT6V8TPKuJuJL3uvxunhBJ+LiCHyoRI9B2/RoXvVS2jeQt0=
Received: from CY5PR17CA0002.namprd17.prod.outlook.com (2603:10b6:930:17::22)
 by CH4PR12MB780039.namprd12.prod.outlook.com (2603:10b6:610:516::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 04:59:51 +0000
Received: from CY5PEPF00000E79.namprd02.prod.outlook.com
 (2603:10b6:930:17:cafe::2f) by CY5PR17CA0002.outlook.office365.com
 (2603:10b6:930:17::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 04:59:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E79.mail.protection.outlook.com (10.167.247.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 04:59:51 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 22:59:49 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Tue, 15 Dec
 2026 20:59:37 -0800
Received: from [192.168.88.3] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 22:59:30 -0600
Message-ID: <2159576d-fd59-40e8-a51c-0ae203a1a98e@amd.com>
Date: Wed, 16 Dec 2026 10:29:24 +0530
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
Subject: Re: [PATCH v2 1/2] x86/sev: Scan each core's own RMPOPT window
To: K Prateek Nayak <kprateek.nayak@amd.com>, Ashish Kalra
	<Ashish.Kalra@amd.com>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <x86@kernel.org>,
	<hpa@zytor.com>, <seanjc@google.com>, <peterz@infradead.org>,
	<thomas.lendacky@amd.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <ardb@kernel.org>
CC: <pbonzini@redhat.com>, <aik@amd.com>, <Michael.Roth@amd.com>,
	<Tycho.Andersen@amd.com>, <Nathan.Fontenot@amd.com>,
	<ackerleytng@google.com>, <jackyli@google.com>, <pgonda@google.com>,
	<rientjes@google.com>, <jacobhxu@google.com>, <linux-kernel@vger.kernel.org>,
	<kvm@vger.kernel.org>, <linux-coco@lists.linux.dev>
References: <cover.1796076281.git.ashish.kalra@amd.com>
 <8e63328cd188132425770c0626a33c5946e438ec.1796076281.git.ashish.kalra@amd.com>
 <6952a004-a188-4ca5-85e8-f6d636047644@amd.com>
Content-Language: en-US
From: "Nikunj A. Dadhania" <nikunj@amd.com>
In-Reply-To: <6952a004-a188-4ca5-85e8-f6d636047644@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E79:EE_|CH4PR12MB780039:EE_
X-MS-Office365-Filtering-Correlation-Id: e197ca94-5575-4a74-fe33-08df5b316ac3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|376014|7416014|1800799024|22082099003|18002099003|921020|10067099003|261021135927099003|261026121527099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	1Lajx/WxRYPhS709LbJKKSoutaxeov+MCZqGouDr9tJyQ3qFi5aB0ytqjZcRXpYcquaSDlEG14vmxb3i1kTPYhyMbJ5D7J+EEzw/vjzzy05x1BDPA5hM10SsJzNdIZmvzL04fe++Y8rSQFw+waSUA0HwUmGfW0pbpgrQrMaiAxkPmuuXFxkkyS01H6LRAjRP5bLzfBEpbs2G5uPOBLEaix4FTm3GRy9nu6ChQ1AvfkCs308gFYaiPok1XqVDPQgStxae61lokS/4L5dhsWwXvc5xvKDjKg+AYVeUAFjNl/cHsmEaPzMHjFdc8P8YyQ+MJ300nnnpqw3NqMjxzV3NEII+SiZdmxZvzIeShkO97fYAF9wLoh1xGzT0EG3vTZ3FhjaUfUq68DrEZ8D5zK9lj0Vu1x1asD0eWRKvxjitCpOU+Xyj7hkt75O8Us+lXEgqWYjEndsg6HvEHwinp6UskhZqItEppUtEU6SwbXesP88K3mUzFbontotwtmqJ/DXPwjXc3E8yotMCoh9hkutn/5K4YJY6P+vfdRHKNsBgJO9Thga5Ngb9ElrmQRrCb0wSOGL8xz48aYBfzMdhq6iQiWGv4c46rB3JbC8MI3Phjhos8Apfasu4RZRj/QIrCLKldkocIa+lNodIXnYh0t1k7Q8V/NVR8BSvlFjCP+EOoBcxF3YILQvXh5+WOWVY86cMXJatOijbfw6S3BgTI04hxH5XQoLfuf1ldxfieVCmGCfEmNTc2s71wsW+DpxhMJJv
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(10067099003)(261021135927099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B9ASgvuR1DlpsnXlxMDLYp+GJdd0zVwRzSvbZlKlfK4SxwBoI6nlb6K4FHK+6vYRFYBA/bYrgtS8FrIhg5yIRemGxVTfWy3kXoqxH9Yvnl/AJVwKyRZ/esfmKYE8fNJRdjy2jZPsILWl49N7o2caeShy0B0j7r4HDlBxeAQsLSkMgCAzl6LXULMQ9xol0C85pZNJdEXxeJTURdEe26jRzufyKq/DsS2BsiU+tHpecj6q6hAY9RdstF2R66/F9zLj3yRfM9VHEOK4jTDIcYTgdX7Emp5oFbONwy6H8Csnyok8qy7TySr8L749ZL2AegrLI6aYOI4wIGqMIIPZ7D/XR5J+WIBA+9DQg3sW6aEg6sXaTAcGovBFWOmiKn4SKm71DdT/Pk10Mhby1mAPxrsT/JaT+EBvhabx07zaSVAlpNeKaQQZ22wI8IlAAjNgfNmO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:59:51.2023
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e197ca94-5575-4a74-fe33-08df5b316ac3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E79.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB780039



On 12/16/2026 9:42 AM, K Prateek Nayak wrote:
> Hello Ashish,
> 
> On 12/1/2026 4:20 AM, Ashish Kalra wrote:
>> +/* A core can only RMPOPT within its own window, [base, base + size). */
>>  static void rmpopt_scan_range(void *arg)
>>  {
>> -	u64 pa;
>> +	u64 msr, base, end, pa;
>> +	unsigned int size_gb;
>> +
>> +	msr = rdmsrq(MSR_AMD64_RMPOPT_BASE);
>> +	base = msr & MSR_AMD64_RMPOPT_BASE_ADDR;
> 
> Nice touch that base naturally aligns itself to SZ_1G after masking.
> 
>> +	size_gb = FIELD_GET(MSR_AMD64_RMPOPT_TABLE_SIZE, msr);
>> +	end = min_t(u64, base + (u64)size_gb * SZ_1G, ALIGN(PFN_PHYS(max_pfn), SZ_1G));
> 
>                                  ^^^
> nit. Can't the size_gb be directly defined as u64 to skip the cast here?

And size_gb isn't used anywhere below, so we can derive the size in
bytes directly. Something like below, roughly:

        u64 size;

        size = FIELD_GET(MSR_AMD64_RMPOPT_TABLE_SIZE, msr) * SZ_1G;
        end = min_t(u64, base + size, ALIGN(PFN_PHYS(max_pfn), SZ_1G));

Regards,
Nikunj

> Either ways, feel free to include:
> 
> Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
> 
>>  
>> -	for (pa = rmpopt_pa_start; pa < rmpopt_pa_end; pa += SZ_1G)
>> +	for (pa = base; pa < end; pa += SZ_1G)
>>  		rmpopt(pa);
>>  }
> 

