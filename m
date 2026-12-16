Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394357;
	b=vXI0UAwy1P9+qa3Q6lui2x0lhYeIhXSJ1xKeW47wv27s9W3pDZxV5+nMhRVgOqlmXfr3
	 4BRWelpLR1LENeBSyNFi/M9gZKPIwkGiIhCYyPo8wxEWsV4z9f++jNMKCa4q8+TEE0sIi
	 I2yDHlSrzVTTuV5XjY+zrUMPFnaI58lHDWN1CSceJHTTOWVrovVR7qGh1QBuc6sEkrbJc
	 jGmkUSfQ4oTIWxl+eApUnwEHAmWx0y0/Wn2Jhl7lszDn+/TsrZKB6M1/c2kJihDxc4k+W
	 ZU+dhIMWiVbw7yRC4KRv+RuJS7Warn48TGvaDQOAQSTwHYmhUIbON0+DeBx1LGjIOzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394357;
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
	bh=wu2ILefG3VoSKrCs8JAtUTgcWJnePWNU/RJ/5/gINpY=;
	b=iDhj4Kx499HQZNApjpRr6tCpqakPQEL9dh8oZ7Z7/o8AFNo0rkoffOYydtj9r4Pxjqij
	 iMhYB0yiNALeHqFk9yyqsO1dyzzzqQ1RlwzaHy4yXAA89XrMW2gNyORGIf+1medbRRSIr
	 sxANP/Wn4esXDDRTuqgI14LSF6MDAQEk+E+QVY02ZuD6zMeaO2dhlRQADIukyTu+fLgSL
	 xZ0MaOa3s/glkn5ZS0YKucfywHUQOWdKcbUKSINQ5aMqGEZgb8HwcattcLr/B+bTJlPrS
	 UaHDAVdSUoIWE9tpEMXItOqxrWO8O3UXPQ2p1m7QcfKFUtMnKdubDS+cM4WzAH8SRxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LmMn2Us1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010018.outbound.protection.outlook.com [52.101.56.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7E3606A31D;
	Wed, 16 Dec 2026 04:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LmMn2Us1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wG7zgBfWNdWnOv1hQrbDNkN9Sv60YROgx6gf9oyLffbcmfEE/bET9rb7VnBoKHQwkseuCxJsmOEb0suvzdkpiiosOB07J5rfYr+FHpc5UVN/UsEqZzKRjyGWuNWNV5otVywKz8wp9y+bAGJQxd6Jd/6kKtSjLSjoShXQ/+H+O/Wsvp4Z1crzh+GcV/bu3FjVu3lcxx7ErQbThJbgr3myhnCuoAUv9VnkgJh6j0QoGetJJahYESWD+WduVw8mKO55Xvy89iAZPc+3ScBLWpfo8jUVKDBO4HuzcK/1VhzLgYpRErSzFlIBsL3c+S0jgSxE2SuoYmSgIig5fR95p8tWeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wu2ILefG3VoSKrCs8JAtUTgcWJnePWNU/RJ/5/gINpY=;
 b=U09x9PO6+kRNtuV1LWsOxfDf2f4fqrRvBpsRRx9il9+tmmD2S2CR+yqHzQHc3SB6GJToSAEJDzRuG+BGfRpmn2h5QZsLaD1QPJ9vt/ZNPShbwTQUYmhpby7EjladrEoOwNa8Nxov6W7AAUyQ7OgxULm75f+uZe4dWaRcR2kmH4PgfJQyu/y1JpIPQC2Lg7GCF5OXDFsS/s4YuDPnBqJ2R7+C9PE4Jp+ROFloCav8iM26apiKUwsdH3PYTsd4FVXKAZPtMba9Pftlcpyr/ZCZt7anN4Jqt/2RiNWbByGjqQi6stvgfef4NHOGbwW+VgaHWAeyL4tiG7HBJ52b/G34VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wu2ILefG3VoSKrCs8JAtUTgcWJnePWNU/RJ/5/gINpY=;
 b=LmMn2Us1v8ZidiahdrOUwhShCG3ntM7/qQmwssmbTlAAd+VLAuaHP5Fk9ubSabRfPWEtDkyFHhnY8wveUuRKB77+0J+JaXH2uyQx5d90jkHY4gaRBvHIANFDogZKmnNK9lVMbkTcM/av6g2b2dBpnWTwyPY70BhjfAxi9UIlx1w=
Received: from DM6PR11CA0070.namprd11.prod.outlook.com (2603:10b6:5:14c::18)
 by BL1PR12MB5972.namprd12.prod.outlook.com (2603:10b6:208:39b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 04:12:27 +0000
Received: from CY8PEPF00000056.namprd05.prod.outlook.com
 (2603:10b6:5:14c:cafe::8c) by DM6PR11CA0070.outlook.office365.com
 (2603:10b6:5:14c::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 04:12:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY8PEPF00000056.mail.protection.outlook.com (10.167.247.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 04:12:26 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 22:12:26 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Tue, 15 Dec
 2026 20:12:26 -0800
Received: from [10.85.42.255] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 22:12:19 -0600
Message-ID: <6952a004-a188-4ca5-85e8-f6d636047644@amd.com>
Date: Wed, 16 Dec 2026 09:42:18 +0530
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
 <8e63328cd188132425770c0626a33c5946e438ec.1796076281.git.ashish.kalra@amd.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <8e63328cd188132425770c0626a33c5946e438ec.1796076281.git.ashish.kalra@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000056:EE_|BL1PR12MB5972:EE_
X-MS-Office365-Filtering-Correlation-Id: fd63c218-3dea-402d-074d-08df5b2acb63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|36860700016|82310400026|22082099003|18002099003|921020|10067099003|56012099006|261009223027099003|261026121527099003|261021135927099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	t571JfgTkDk77U5FEVEd8cYH5ctjnlBG9fWEJij5DDRGizZ18TN0dl/OCqfyQzKR88tMTsJTItehgNT9Pb1cYxHC4xjHLt+J/1Uc2xsxIDDdhF3HXDofo5ft64rCc+xu2zlOhZodcX3Ez50L6H5w60wJIyiezJd+jKMjPT4qTkMctMouwctRMYiZks+5QtzrVStaMG0PM7n6frfl4neDY/RWfV6eufxyeYb4e+fz/AZEJnYSIZ0zrcDKy2JJPOpstw3G5q0kJ0o8M4LFgU0Tt1HSt6ypXXWmbxH+r9P5x7fZ+6w+ruK+k+chA0ruXUN7ruZQvPYMl9Ny6qSifPzyvZgn/B9kkbKrRcUujy93V98UsBW02Qz4JKOqyK7uIGiLLpUiibz61JJHhfJRRBYhrH3aYzouFwMokQjq/xQppNSqnNUWaL6cM5gbKoXjyZMMMHbZ+LdC3VH651jz8xPz8MRkf0TApUFWBTVCgo58RHK4o86wtIFZ9GME3+LLzhkNEZXE3Yg1nJ97rOTEphFybZmyHVwoftktjJHV7n6/XtTrT8swjfqFwGb/j0LQk/Uzaw2fmomqBu+645KUeSAc6MG7pSJ2eZneHHsDERxPaJM/U3PU6VNJ9Z3yQZ7jqXQS9d2b4EKY7x8V0m46M/5wDZM2bRVLQJS7BTHbpH9fFHsY408CZON73w/avPxX/3r1Wq+vrCiyqCsXa7IPlSMY2jG7/22i0iOJHxQt37gd8UZmpDoOd9FGIgAV2AcuYCWf
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(36860700016)(82310400026)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261009223027099003)(261026121527099003)(261021135927099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S+oMXfTzW6X4yr+rosWz59xM7kCFbnRdD7Z6a5m8WsS/VlPrLV4KhXGsDqASIqJrA/QzPDUVkCUMW63F3mFlqurhbcApjnkamoxSc2q0T9379NeVqHIEahRMgKL3kL1qGpsxmRmpAq6EnO8c/sF6ajj4VF6BQ7RpX7gkdeIjBh0gOKH02WeUPeaapngM9miaBI/QkgI6RHAlRNkcstpi8HrX0uoHPP36bXhj4imRHB98Nya+gF5RlTFpipwoTTQpWVJUhZNv55oVQEII6yaH3FcEZ6tYEQZ7inEHyhSidPzDPYPDHJ9LkSTtZfiDlfTvvqeNylzq2/FFbFykjFbYP+6yfC3NfbZ0AdEY3b3YT2zUBDuQ2L5yR6fgqgA47AO9cFhUvaFW3B7sa6E3w3DNguNCpsFY/wxmOtFcxuaJr7oDB0JVooD/nkT8dV3FjAsU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:12:26.8041
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fd63c218-3dea-402d-074d-08df5b2acb63
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000056.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5972

Hello Ashish,

On 12/1/2026 4:20 AM, Ashish Kalra wrote:
> +/* A core can only RMPOPT within its own window, [base, base + size). */
>  static void rmpopt_scan_range(void *arg)
>  {
> -	u64 pa;
> +	u64 msr, base, end, pa;
> +	unsigned int size_gb;
> +
> +	msr = rdmsrq(MSR_AMD64_RMPOPT_BASE);
> +	base = msr & MSR_AMD64_RMPOPT_BASE_ADDR;

Nice touch that base naturally aligns itself to SZ_1G after masking.

> +	size_gb = FIELD_GET(MSR_AMD64_RMPOPT_TABLE_SIZE, msr);
> +	end = min_t(u64, base + (u64)size_gb * SZ_1G, ALIGN(PFN_PHYS(max_pfn), SZ_1G));

                                 ^^^
nit. Can't the size_gb be directly defined as u64 to skip the cast here?
Either ways, feel free to include:

Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>

>  
> -	for (pa = rmpopt_pa_start; pa < rmpopt_pa_end; pa += SZ_1G)
> +	for (pa = base; pa < end; pa += SZ_1G)
>  		rmpopt(pa);
>  }

-- 
Thanks and Regards,
Prateek

