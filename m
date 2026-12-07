Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619876;
	b=YLtjeQOguRvEJzJh054GEKJbQiYg7uktDIYa5izMOyyOPXg1QrflSQguv5hTNE3LIklW
	 sjCodFFw6gw3eZiv6mictMO3RVTSaX7HW52fYV+1brEXkZMM5S7p7K+fhKA+q2mfz4hJt
	 GeTiHJq+IZwFwWVJ3PpPdRccWmx8EgRi3IsdrtOSa12VnKjaxzFxlO8iJY/gONnlp4TwV
	 z7wQTKTXwMVpPHgvK4vatVPThx5RC97IME4FDWYmapzYTiiVmB5h18k+TID8RYJXN6rGP
	 chNHKC8bKBB/5CFiYI6BOHTrkYnLSGsv5DKzEgKW2zgmh5oo+pMRiASKmX1NDZEfiDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619876;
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
	bh=IghRM1JjsibtAJqCudFhpPZ50J3NdeAwAhSYnH0Clc0=;
	b=ILb4Basm/sGuj9KUPqsowHKWK6KDMDqNBunaiYZk0kPVuhsCseB9/1vn6bG+kOoGK488
	 LEvr+qkuAb6CScypn57Hf5qdnki3o/B41sV8yHgxsTssfc9NEqbkjTHX6A4MsCy8Bba4h
	 97AGV1owLfy0ZzAsXJnRqk68Nz1I+BY0UrAH91JTWybZEcnFKcP9dibLiy4c+u4vM5Lp4
	 Eo3JpqKmSRjzUprfLctUnEwaN89551M8+g5O6mqhf19Vfox6PAF0HcBXvCWuXG68og6L7
	 l4R2BaAEnhZj97HivMSOsMK+KNJYfqWn6/ifQBkvbuGfoUeNderRJxJ601NwVQ7STiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="khbM1k/a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.30
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013030.outbound.protection.outlook.com [40.107.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF27606A31D;
	Mon,  7 Dec 2026 05:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=khbM1k/a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IjZBe8XK9d9CJ5u+voQUXKGRQJq5BA+L3XkmcakNm4uIUNKp0obouL0KBeQ0EhcB2G7sGn2u2mnXPPX6GEBMsyAfMx8Owgxil5UVmhNQALZZ1ZFUiRHlQBD2gpkZ88NfRcISdsjT9DNe8ERv8Nsbkv3Cx+KkjNmKPNGgP6QBUtYVjA74h2aIsgHt4hk9GNmPzQnhs3ZgxLvhXZK6l3L0r1KlDpPYefcBji5+c7NjVkf5SbhklrostiI44EPfj3kaFMMUZA4giPLUnRJm3lqPNneosfJelNQuuxAnPpa+2lQIKU8QfzfBuCS0rLraMjNSPT2XeML17pg8XSzRkWksHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IghRM1JjsibtAJqCudFhpPZ50J3NdeAwAhSYnH0Clc0=;
 b=AdG17KNOIpJW5ompDxzIKI35+73cpmbDS1eziPakrd6Mu9Qj0AkyXi7wF9CwY6sUEcWa6hUT7VarxdoH82Ebd6lfT4sjO0huPiQghTvL7pgowsZy9iruh8k4TvqRRqAt1P/m5GhXo/GixIJHfM30w2QZqDvgg6uhuItocpij0FZZIjKLEIKQYRSLGMgvTmsaCr68F4+FA5mCV/IZnuBHjPKWL/t7bnnCOtZJkGzr9TZ/Lr3COMQbI3BN9Du+QDPl14YIbyAizAtLVpqVvWYX4EbOlUpOlEQtEFgHbTRYyH/1YnYaJoty8Qic+FB9Z4tsRQLkh1IAO5FO0Fn4wp+Eww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IghRM1JjsibtAJqCudFhpPZ50J3NdeAwAhSYnH0Clc0=;
 b=khbM1k/ah2tBzGd8j6c55ngCZk8mMKdz609CKMrMi1tow2q2tH7Zds88JWIucdd7UC8c48pyxAD+yWU+KZ9x4q1w5zMA/6y3ChRzjZJ+ZGQVAmcR2N/EhxSvlts5RB/LdQBmr8bViO4iYMfwbcvvzmgC+Z2H1yOk+0K2yL36J0Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from FT1PR12MB155092.namprd12.prod.outlook.com
 (2603:10b6:170:3d::20) by IA0PR12MB8302.namprd12.prod.outlook.com
 (2603:10b6:208:40f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:04:32 +0000
Received: from FT1PR12MB155092.namprd12.prod.outlook.com
 ([fe80::22f5:3f1a:b201:15a4]) by FT1PR12MB155092.namprd12.prod.outlook.com
 ([fe80::22f5:3f1a:b201:15a4%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:04:32 +0000
Message-ID: <c304b2e4-8024-4816-9342-72e6fa86445f@amd.com>
Date: Sun, 6 Dec 2026 21:04:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 0/8] Add SEV-SNP restricted injection hypervisor
 support
To: Joerg Roedel <joro@8bytes.org>
Cc: Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <bonzini@redhat.com>, LKML <linux-kernel@vger.kernel.org>,
 kvm@vger.kernel.org, x86@kernel.org
References: <cover.1794171754.git.huibo.wang@amd.com>
 <axKr4j3oXNnEpi4Y@8bytes.org>
Content-Language: en-US
From: Melody Wang <huibo.wang@amd.com>
In-Reply-To: <axKr4j3oXNnEpi4Y@8bytes.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH8P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::7) To FT1PR12MB155092.namprd12.prod.outlook.com
 (2603:10b6:170:3d::20)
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
X-MS-TrafficTypeDiagnostic: FT1PR12MB155092:EE_|IA0PR12MB8302:EE_
X-MS-Office365-Filtering-Correlation-Id: e93a5fd6-619e-452e-3308-08df541f94b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|56012099006|261021123027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	2I1SdWUtGvOdFFberFs2YTQXXjHuOmMo6MY9zj/5ELuWMoiNDLsdKE4nhc23yhFED+zCLOf6bh8Fqs+gSzd8Mkv3mSOjwQiMWGdYmTJZEpGTjfhFhTrMMNodSv6WOSZzlKs/21Q967LxjuLtN88tewmwyJ6ujlQlC4j4VxH3xtsPl1uV9KchT1UhX7FPW9zAbxQBcfQgaFXN0UXgZMuft/POvUBSW29/Tg7//Lx5lLa+c/tnWBXKgr2UQopDN9mJYgVWyUwvE15uL89EywGVz0JlGWqMgGzLsNadwFNEjgNYTNVMrv8LAtC3i4ZfoE5DQ1t3mukehx0htB6rz7NZy2jJUIc3Uj/8+GCmH/M5sBtt6+jCSwwB/CantT+idJYQwH2HGP4VBo7xJBIABeXAgYK/LszmCR+ruUEisKN5etuijPn1L8+DTsRRV/IbHjswN0OBtNCMvsyn4Waui3AYsjfXPdAJ394K4aRFveMnXc0+QA18uQQbJPol6pHHLYNrx1Xy7BDOySjG6sUDgg91NdRCtyo+YZYoYoi8+m7YUvT2oo9JRz5zuC2IrD/WU7B0a5OrRM1YWfWiQJvDoOk0Y3wMBdFoPGvSvkaJFvrHQ9WzY32YxJcPXUlDnTGmMhF5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR12MB155092.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(261021123027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YjJPVjFmN25xYUIwb3ZhY0EybGtvMmFldVYwK3J5aHRzejFNTnh0cWRqNk92?=
 =?utf-8?B?eThNOUJ4MnhMdXRHaExkNDN0VkF6NGgzUGtka08vb2dGU3FBbmRlWkhJRVZs?=
 =?utf-8?B?UmlJRWptZjBia0pHMWwwRkZPbk0wRDNoWlZ5ZlMxM1JtbGVYZUFHbko5YkhL?=
 =?utf-8?B?ak9HaVBLWDNKOEZ1UlF1WlNMcFdEZllLQktFZ245VUUrNXlVTXc1Q0s1dDFH?=
 =?utf-8?B?T0FsamFIejl6L1JRN0Y2M3IrSkxOMit6TDdaRXpib3VBRXNNUTlCbUJXc1hO?=
 =?utf-8?B?dXNJbnN0d0V2Qm15RjNxRzZLY0V2OTNCVjdrNFJSMmMrWmRRNkJFaTZOczFQ?=
 =?utf-8?B?NEROWWFBTnJlY0M4NGNqRGhSVXFnU0x1LzZVMGxUZ1NWNzc4Y3V5dExENy9Y?=
 =?utf-8?B?cTlha2k5d1FLZnVaZ2FwZHBmMnBFSDNsZGdHaEpuS2NVZnRuYndaOTZReU1m?=
 =?utf-8?B?NDNtZ2VQR1o2YythZlNiSG9pZmI2djdHZVJpcDBHV21lNGRkcURHUFVvZXgw?=
 =?utf-8?B?QWtnekRFbDRPTTdSMUNjbHc4Nm1lUmt5aFZFSkJsQnVGeVNrQ2xDZS9CU2RZ?=
 =?utf-8?B?Mng1VUo1Z28vVzZVUmpRQ3p2LzhPZUhiZzh0ZHk2RmVpMGo1ZUljcFdlbGZS?=
 =?utf-8?B?TDJ3cEtHWEJ1MW82aEVNUUNPMnVtWmxuakgwQ3JJWHFZRmtmUHdUTndNbTN2?=
 =?utf-8?B?N1QvUEhmT1liYm51UXArWVJOWFRVN09ieXNyTXhic0R3RVZGbEM0U3VBbWI4?=
 =?utf-8?B?bWI3WmNjdmhNZDFBWjhnU1pVTEF6cGJLQUQ2RDhEVWxvSlFqTnNnbGVvSG9Z?=
 =?utf-8?B?ajh0TUJuWVFKRWdlSTFYVSthUGpPbnNXYmJiY25kYXorNHAzWFVmNFNYbXlP?=
 =?utf-8?B?TWJVZk9LemQ1dGlGVWxidk93cmNvMUdTL2lXOHVFUjM1cklQeG5sSlpzMUp0?=
 =?utf-8?B?SGlwVDBOVk9JbkJneUpscDJzOTF2c0dWVzd3dFNTcGo0UldKQy91WGE3dnhP?=
 =?utf-8?B?dldzUFVSbll6Q3RERU9INTN3VnlaSFhSNjhsR1JicnVDMTRQVWhUSldkemZk?=
 =?utf-8?B?N25kczJpckl4MERibUtGaVhZMkVsN1NCK2hOQTVRSXowVGFwV2dWSXd0UXdx?=
 =?utf-8?B?OGI1UE1xMHNUSGZwbWxrZXdtcnBGMmJlNW05MHczejhJQUFmU0E0NzZldnlw?=
 =?utf-8?B?QXVRVTQzeThCVzhsTUFrRVFtNkRINkN3OHpxS0xhNzJiTExtQXV0OGhvbjJO?=
 =?utf-8?B?Tng0R25EL0VXMHZ4bnQwWDFFaktpNXM3aEpIYWoyaEFIcmNpTU5MSEtydWhr?=
 =?utf-8?B?c2N5NEVhN0JOSmY1L3FLZ01RR1JHS3E3T08ySGNQYXgvMW5kdXlpWnZ3UkR1?=
 =?utf-8?B?TTdmN0dGMEtBTFNpU2lmOUd2anQybHhDdTZQMEZ5emZWZWdySGJDbG5ET1Q4?=
 =?utf-8?B?cjVlbmdEM2dlUzRzY0krOFZDQ1ZjMDFKeE5oTko3Zm0yendjUjJkMUg1cXU5?=
 =?utf-8?B?VUdlOHBjV213a05RZTdKbFZpY1VkSUthaEs1QmlaM24zVUU0dU84RDBWdEto?=
 =?utf-8?B?VHFsT3pyZjdyc1ljbis4SEJMNlBNVTVZQ0xMSG5uYmVUWmNESERxcjVYamVQ?=
 =?utf-8?B?YS94K0JDRnBiVkxpU3V6UEUzc0hIc1RiZEttRkN0WWxIYXRPcWt3cHZ6SFhK?=
 =?utf-8?B?LzhvaTRQT0YyV3hPNkVEQXR3WnBLRGlsenJIcmF2ZFZzTVJTdzNEUHRqVnNQ?=
 =?utf-8?B?UnhJWmhqSmJXKzhSSTRsM29lREo5eVJacHVhRXhPRW8zMnZZTlRVbitTank1?=
 =?utf-8?B?bDEzc2I5WHR1M0VMQjJLT0xaZS9MM2ZWY01lRHU2WWxxS1BacmU5RnJDZlVS?=
 =?utf-8?B?QVJJZVlvSmtUVnBWS3cxRlZYbmxQcUJMNVMyVUJxTEYxWE9ZL1VVUWNCYjBk?=
 =?utf-8?B?WDBEMFlENEhMSkZDV2NkQWJHL1QvZDJsUWIxVjRna1EzbHZCaktJMHNKSnEy?=
 =?utf-8?B?dEF0VXJjMzFZbXdPUVlETFYvU2F4KzR1a1dhZ0Y1b0NRWlVCb1FSRGl2S3Mw?=
 =?utf-8?B?di9RL0pEcGVicldJQ242ektSZG90ZHlubUZzNm1pM0dla0MvUGlhc0FXc1RW?=
 =?utf-8?B?VzQ2WkNNeVJ4dE9OdDM1ZXdYNXlJUUpoMXNUN0ZaMk5JTStVWXFSZ0dBOWJM?=
 =?utf-8?B?SUNvVm1RblJCWFMyUnQwdlBjUVVra3VKdTRqRDRjMmxVVzc2eHRVTjQ1cTVY?=
 =?utf-8?B?V002Vmhab3lnaGg4MmFkb0ZXZmtXa2tUUVZmcVpacno4UytrSXE2c29rTEdo?=
 =?utf-8?Q?s/P69U5D2jBI+Zpqo7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e93a5fd6-619e-452e-3308-08df541f94b9
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB155092.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:04:32.6519
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UrEtXLBYmxWtJEB7HNiS/J7q7RU9pXIOwVM/+I0OBmw/n/z/hV1SM5RMiwENqLoUq9DesSD9DSX5d/P02hXEPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8302

On 12/4/26 4:03 AM, Joerg Roedel wrote:
> For whatever reason patch 6/8 did not make it to my inbox or lore, can you
> please check?

Whoops, sorry, here it is, just sent it:

https://lore.kernel.org/all/20261207050113.623364-1-huibo.wang@amd.com/

-- 
Thanks,
Melody

