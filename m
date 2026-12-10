Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796940854;
	b=mhaHeeqxROjW5LSynfBYvDUR3h5amV6A3M2LV7AsrqMmJlSfrD9Gk6VL+trkhLcKttoa
	 8ImgnuAyd4WoWJ4mav3SGDGGkIh9vhGAE7K2ts+FHZnI0F0nvGKJvVBEAU4NWckaMHQwK
	 WhaFV2KID8L94YYM/HsPAi5/hY3NDBCQDqumIytcIuB3iZz6gNbKDR9hlzvTwd8R9ZttV
	 KSRUVNJ3E24K3ZLMbVh+4989vypEf5P3xMWh7HQd3HsUy5DRXpEwX79D7uhjkw5YkPLPT
	 4epOMeC69G4aUVrzIDhHvkorl9bJ/ksWm7iItkMC6NH5Ng02UenwkNqT2oATEcmQFyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940854;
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
	bh=ze7Br0tqr4uLXCbS2iIQA1rIVsFuq2ELjuCMbexw+qc=;
	b=RZJ2f0m9pOsKhgAEglY47urjcmjzJxQnLYwraeaBIPA1drLqbUsu7q00o1TEtcCQAlX4
	 SRpQfd6rNh3tnUdKjvDUoJ/xx1ABPyrxeZ63L4tcHFQPVK74z+TUeJ8ShOi8RVY7YYxE7
	 QI0Sp4kS0mv028Qd9eeSfhTKu9NxfjGXPOLNnM6M5YCcLqnl4voIsvmySIdhtJCd0PC8j
	 ZJG4I9CW6UeNGpGlMLAvd5cINvn0bhfBAeI4L+hpapVUem4xwboH4rqNwDPnRrJDzAkZk
	 noiVwepDrYKPwE5zo1OIOd4i+H+CF7P43kJ31AnXDUVILLuCQYqzKZSN6ALbQ7ouo5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EHfKNWtl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.67
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012067.outbound.protection.outlook.com [40.93.195.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87543606A31A;
	Thu, 10 Dec 2026 22:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87543606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EHfKNWtl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oOzqbMxkMhVsr7yg1Kc6cwL9jiqrpUS05ifKZFO4EXMikW3USAugfysMA0b5TSU1K1TB71AyZ0Yik+qAFycdhQpPUetI8PKqXMT1vo+49Rwa5h4PisgF77aeUTm8uSJDrXOWXbXQU8TvkJYgd65rQvWeZqQp1OuCg+PUOVxXVez+QLp20hpJ9FD9KizxR5t9oACQInwfzWKdd72hqWA6IvzuW0EFmvskNrpTMa9MQuJbLbj29rGOprjVBi2fL/4KRAKLvHDd5ZwF5RGamuXrw4Z9eMNwCEoi/2T784bVGz1xiLmrJZuYTKDCabU7jQ205faWL4+W86IFJ2HxkTMu/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ze7Br0tqr4uLXCbS2iIQA1rIVsFuq2ELjuCMbexw+qc=;
 b=PJNwsETJ0MPR94Gjx2c3NrGHY0IPomXd2Igx0B7xGU+fQwA5VFNZvp+Rs52Nr1EwowxS/HNq2Jt3Fne2VGLufTeGd0tqGamlUPL/ZHsUwT/64PSuY2T5eZLi0SzU2pV2RlPnmbZUAAFbXbir+IAaOk1/AqJPVlfYbBVoRQgZkwODNVoyCapncEsgQdJrA5uXdMQqTw+K+bwHifwbukQ1gXHXDqkmCVyp1P1vy/8uzz5sfhdAasbR4G5T5hoi8LNDacvUBQG2iwzb9mOLtcKzK8L2aYlX/ulmoITJQIsJl0+Sv22XtLw3h+bx+IF+T55W77ufEDmubE/hFVoqOCFX1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ze7Br0tqr4uLXCbS2iIQA1rIVsFuq2ELjuCMbexw+qc=;
 b=EHfKNWtl30LT8hPVE+FF/TvGPuAwa4kxRvd20KA6qbThUIZfbO3ZalOeDSsxGXEro4vAyRdnXBLSi2XJEohg4yPEgb6Dg9GT3lZ4qa2kgMRnMTaVrxpL9rwercE/KyTsQm3iCEkJcyNy/UGGImp2qRxJ7iVD+BMk2VDcnxnpXqRxYsx8S+83dCHdmqy6PdTipgAx/BcZGE7pW1pk1jftVoBX8exyZjdjmId0KARjAoYunvBqWGXM9s1kYbKaIJ23VfaOOJGbxHdv3aCGtSksZGk5+/Rn6u1ozoxfjgByyjUr+BcawjB1hbF75F/fs8aFIjBzZun3bxzobbpuhf77XA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by MN0PR12MB5785.namprd12.prod.outlook.com (2603:10b6:208:374::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 22:14:09 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:14:09 +0000
Message-ID: <5c656dfe-4cf9-4ae0-9fb0-8bd25f5fa012@nvidia.com>
Date: Thu, 10 Dec 2026 17:14:05 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] vfio/pci: let a variant driver report the size of a
 BAR
To: Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Longfang Liu <liulongfang@huawei.com>,
 Shameer Kolothum <skolothumtho@nvidia.com>, Yishai Hadas
 <yishaih@nvidia.com>, Danilo Krummrich <dakr@kernel.org>,
 Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>,
 Manish Honap <mhonap@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
 Aniket Agashe <aniketa@nvidia.com>, Neo Jia <cjia@nvidia.com>,
 Kirti Wankhede <kwankhede@nvidia.com>, Surath Mitra <smitra@nvidia.com>,
 Krishnakant Jaju <kjaju@nvidia.com>, Alexandre Courbot
 <acourbot@nvidia.com>, John Hubbard <jhubbard@nvidia.com>
References: <20261209025018.1786193-1-xinmengs@nvidia.com>
 <20261209025018.1786193-2-xinmengs@nvidia.com>
 <20261209141731.680b958f@shazbot.org>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <20261209141731.680b958f@shazbot.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0112.namprd03.prod.outlook.com
 (2603:10b6:a03:333::27) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|MN0PR12MB5785:EE_
X-MS-Office365-Filtering-Correlation-Id: c744ec2d-1f19-4792-1bff-08df570ae9dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|261022075727099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261022115727099003|10067099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	Ctxqra4J3JiMFjgwwo3Yk/8j2RkdTMd6kCxZlU2tavY+eJI4spqUW+ZEGKg8FB/2eTnQP9ja/PeKgbws35Fm5G6mW9p8FprpkBuJiCKrfQ+aZ7k7PrIEZrhndEgP9Yuj+FMDBGgyaRPp20eKbMOteOvC5jBKuLZTLjqzH7ofsjNyIw6xO4Qx66ZYQpMEy7vJ5LFj5RqadXRMSbOw2U1BRpk3nuqzy4uWRvkHUCFv5TQ90cuDoljdjvMFM8GhRiPuU3J9ET7Td8jJj4FlIbJhurmHZ5ciwSaUnUclMto1Y4FbBmtlIn+3fcVgxCRtGm2fuc/unmGWKIms9ymBTGDFUuRpV8JIcuwvrubmFBhMivAQdU2bApiEizr0T1ZvxcHRnSuLPXc+5TEoz6fCOf/4uESXUb7qY2A17IE7oP/t8W3qcadQbynFTC0Dc333um6wdInVMSAcMYZxgE+89dPD8/tZaTAcPBrBJuN1fTu3Il0NALqgYeZMDW3kGfyfoAKEjYcWptKWKpvpXCJ3Y04F0kSZBxhBUeDuMsKK5AQuY31luvHJpyhEtCJW/9sh2B++SvbTDp1Dssw3Vknmo/Qe0kuR7bed5zjkQN0Nqdb74sOkPV8haf/FgJmwVQs/oe7pkb+wO6AS3yXMqwgiKRNvL201k2yfWRdvzbC9vj7M9rE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6549.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(261022075727099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022115727099003)(10067099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZkJFVGJHdEJXdS95emJEZkZnRmxhU3UwNWN2by9pWnVRODd6UGxoeWRLN0l1?=
 =?utf-8?B?NWRvaDBjN2N2Y2U4UHRwZGU1dU5YWFFRQ1pIM1FIN2Y5Sittd2FqNnlOWnZW?=
 =?utf-8?B?RjhsYm50RU54UDV1SFhMMWlPUnJoYmJFNzQ5UjkyaXhCVDR0WkY4Y05lN2xB?=
 =?utf-8?B?OUVxeTE2Y3ExcVAyUm9LQm5OTWJUTGkzb1B6bHFWUDhORDNkd3dFMkNnVS9w?=
 =?utf-8?B?WU9HUEN6MElJMXRtOVI5M2M3bFRUS29kOVJDMDR4cmRHVGpVV3VuUi9XQWMx?=
 =?utf-8?B?eGpRUUQzTWNERmVaK3VHSTJ6dW5aSXZXdjJLcTBPbEN3RUo0bG8xSnVOdXA0?=
 =?utf-8?B?Qk9teStmdTcrSUd5K0tRRHFhajVxR096Q0RyZ25PdjlzeVFtVGJXL3JjR1hY?=
 =?utf-8?B?UzFyZm5YVzk3VFh5SndycnJmekZpa0tKazlxdFVxbVlRanZGZHZVZDVFdmZQ?=
 =?utf-8?B?QTlseXdlcDd3eG5HTC91LzNMN0ZQT2o0NmdaWXRSNUFmUWdaaSswMHEvRkoz?=
 =?utf-8?B?cXd0d1VSM2tkZHFNNmFRaTEzZk5KZ240MXkvK2tUNTB6ZWxzYW5WT1Y1aThB?=
 =?utf-8?B?SitKeDVMT0dhc1VZZ1V3WUZ5TlkvWURMZW5yamtUY2cwd2RZZlgrcGVhSFRF?=
 =?utf-8?B?cFpVVHc2b0hnd0RNcjN1KzR6clZEYi9nb3VCek1YY3pESjJZQnJjMHltbWtN?=
 =?utf-8?B?aE1ZSE9paG4raHVYMmNCZUFjekZhcEJoR25GUDlRZXUvUEVpeDB5Smk1ODl2?=
 =?utf-8?B?bVVLK1NSNzZDMVpyQS9kdjR4ZXRPQXp6b2QvaU15ckVwUTB2c0xGVG90Ykw1?=
 =?utf-8?B?UWQ3VnZ6akVkVDFoUkNPWkgyM21VMjEzK1FYZ0Q2WDg4YUxvUVhjMFNKYnVK?=
 =?utf-8?B?Q1RvQU1vUVpqck0xcUtkN2hFb0w5TVJFNllHblRrTlUraWw5Y0YrTmdseTdS?=
 =?utf-8?B?aktEQWptQlk2LzI2aC80eDRaWWZjM2RDOG9BM214YTRxODVoQ2NUZzNYb25p?=
 =?utf-8?B?VGtwdlpORmRMZXRsQjlkYy96V0RsclNYamZqQ0p2VkU0VTBubkFFYmoyNnlY?=
 =?utf-8?B?aDE0YVREUFlEUC9GaEFsUHVNaFFIR0lZY0g4VEpGTGt5VG1GRmpub2M0clZF?=
 =?utf-8?B?dzBJeUxBeTBWbzRBaUQ1bERZQ3lyQzUzeU1UelhBZURkaXZEUXVvTlVtNWtZ?=
 =?utf-8?B?OUhpdGE1VVV6VWhxdU5ma2hESGduRU9iNWxGU2xRQ01ZSDRvVnUyQ0VTZFkz?=
 =?utf-8?B?NjlHYy9Sai84MlJPcmtSMU92ZnYwdmhidzhQNksxZDliYnVJcGdyTTZjdGY1?=
 =?utf-8?B?SjJ4QzJic29FSXl5UXVUQUNWczhzbHVhM3NmaVVSbWVjUGhHRm1iZC96Q3BP?=
 =?utf-8?B?enEzMGVOaU96cWtuYzRzNTE2VHYwaFI0aldUYWY0UEpFVWVld3BaZDN2OVV6?=
 =?utf-8?B?eXpCbHJnajR3Z2tJLzBiNTRlelBIVWhUdUdyWlMwYy9FNE82eHZxL3RISTJq?=
 =?utf-8?B?RG54OTJLVVFpLzUzQ3YzWjRocjB6TGduUUFEZzlrK0VwSUVFaFNtQWg3QWs3?=
 =?utf-8?B?S1RYczY3elAvQkpGWDJwTXZkb3Fob3V0MENrSVFWWTZQS0VuQzV5UzQ4NGUw?=
 =?utf-8?B?RDJQcUdxczY0UlNUZ1ErUkhvUzRrY0ZRSkUveDRodWVtWC9Jc2pqMWRIUmlq?=
 =?utf-8?B?Y3VjZVRxbGFtVW5VWndIa1NRS29USEI2OWV4U0RXbGYwK1lhRDhSMkp1eU03?=
 =?utf-8?B?VUVFQTg3QVFPL2NIQ2VXbEt0b3RNWlFtMlJtTWp1ZVQzUWtxZEt6ejhycG1v?=
 =?utf-8?B?bEduSVRjV1ZyaktOeDJ0RFR5UVFJZGtyTXNYT3VOeVRwSWt5cHRFSkl2a0VQ?=
 =?utf-8?B?QlA1T3V4L2tOQzhYSFVyVEpnY1RabkJqTnRkc2JtOTN1ZlZ4R3NBMjlSUStz?=
 =?utf-8?B?R2xHcHorQ2cyNittYVNaWU5Lc0M4em9IbEtCVUhPUlR3aE9QUStpUDRCZVhl?=
 =?utf-8?B?Mm44M2E0SHBla2g1QjlBK2ljeFZ1SThPcEdkNHVhTVZ5b3dmMG9PRmNyeTNT?=
 =?utf-8?B?aDlCRUM5Y0RSNzRFZkVpcy9XaDYxU0d2eFZsSE5CbDNqcHZiZWh1UkhGcUtN?=
 =?utf-8?B?M3N3dDVtaTJqNDZGYjVjbXpJcmNmY0FBbmlkc1lxUkZjdVVsSTFBb29iWGZU?=
 =?utf-8?B?dGx6YzFoN2swdTVRR3VtaWNqVTN1R1RyQzNFbjdRaHhuMGN0YkxVdStqRXpB?=
 =?utf-8?B?Z0dnaGpCNDlMUFVaM2E4Wmd4dHZzM3BTeFd4MGRnVmRKQzZRUmt2Zk9TN2o3?=
 =?utf-8?B?VVRFR0JQOE5NNjdSbERvVmlTbWJPdUE4dXNTUm1wemFWZ0ZCNkNSQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c744ec2d-1f19-4792-1bff-08df570ae9dd
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:14:09.6977
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q6f1bYJdQ1ob0DE/Vgs/lXXUnylVhN78YrXuxJ4BPstzet40jGxdyPbSalhyPiTlPZj4qMyRcLpq9KD4pHLbgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5785

On 12/9/2026 4:17 PM, Alex Williamson wrote:
> On Tue, 8 Dec 2026 18:50:12 -0800
> Simon Song <xinmengs@nvidia.com> wrote:
> 
>> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
>> index 511dcb49d2f6..03e12b1e4363 100644
>> --- a/drivers/vfio/pci/vfio_pci_core.c
>> +++ b/drivers/vfio/pci/vfio_pci_core.c
>> @@ -219,6 +219,10 @@ static void vfio_pci_probe_mmaps(struct vfio_pci_core_device *vdev)
>>  		if (!resource_size(res))
>>  			goto no_mmap;
>>  
>> +		/* The variant driver presents this BAR as not implemented */
>> +		if (!vfio_pci_bar_len(vdev, bar))
>> +			goto no_mmap;
>> +
>>  		if (resource_size(res) >= PAGE_SIZE) {
>>  			vdev->bar_mmap_supported[bar] = true;
>>  			continue;
> 
> This looks incomplete.  Imagine the scenario where the physical BAR
> passes this >= PAGE_SIZE test, but .get_bar_len has shrunk the bar to a
> sub-page.  We allow the presented sub-page BAR to be mmap'd based on
> the size of the physical BAR.  We could also have a scenario where the
> physical BAR is already sub-page.  We'd attempt to reserve a dummy
> resource filling the gap between the physical BAR and page extent,
> allowing the user to mmap the presented BAR length, the hidden part of
> the BAR, and that dummy reservation.
> 
> If we allow such an mmap in either case, we can DMA map that mmap,
> allowing DMA access to the portion of the physical BAR between the
> presented size and the page boundary.
> 
> I think the fix is to expand the test further:
> 
> 		resource_size_t presented_size;
> 		...
> 
> 		presented_size = vfio_pci_bar_len(vdev, bar);
> 
> 		/*
> 		 * Skip BARs presented as unimplemented and any cases where
> 		 * a BAR without a page-aligned size (sub-page or broken, non-
> 		 * power-of-2) is presented and smaller than the physical
> 		 * resource, risking DMA exposure of the physical BAR beyond
> 		 * the presented extent.
> 		 */
> 		if (!presented_size ||
> 		    ((presented_size & ~PAGE_MASK) &&
> 		     presented_size < resource_size(res)))
> 			goto no_mmap;
> 
> Tested using a mask here rather than comparison to PAGE_SIZE per AI
> suggestion.  We don't enforce a power-of-two beyond kdoc, which for
> the most part is safe (though a broken representation to the user), but
> here presents an access risk if a large presented BAR is not at least
> page aligned.
> 
Thanks, will do this in v2.

>> @@ -1134,7 +1138,7 @@ int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
>>  		break;
>>  	case VFIO_PCI_BAR0_REGION_INDEX ... VFIO_PCI_BAR5_REGION_INDEX:
>>  		info->offset = VFIO_PCI_INDEX_TO_OFFSET(info->index);
>> -		info->size = pci_resource_len(pdev, info->index);
>> +		info->size = vfio_pci_bar_len(vdev, info->index);
>>  		if (!info->size) {
>>  			info->flags = 0;
>>  			break;
>> @@ -1806,7 +1810,6 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
>>  {
>>  	struct vfio_pci_core_device *vdev =
>>  		container_of(core_vdev, struct vfio_pci_core_device, vdev);
>> -	struct pci_dev *pdev = vdev->pdev;
>>  	unsigned int index;
>>  	u64 phys_len, req_len, pgoff, req_start;
>>  	void __iomem *bar_io;
>> @@ -1833,7 +1836,7 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
>>  	if (!vdev->bar_mmap_supported[index])
>>  		return -EINVAL;
>>  
>> -	phys_len = PAGE_ALIGN(pci_resource_len(pdev, index));
>> +	phys_len = PAGE_ALIGN(vfio_pci_bar_len(vdev, index));
>>  	req_len = vma->vm_end - vma->vm_start;
>>  	pgoff = vma->vm_pgoff &
>>  		((1U << (VFIO_PCI_OFFSET_SHIFT - PAGE_SHIFT)) - 1);
> ...
>> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
>> index 2f3fa2787737..c20151aee94c 100644
>> --- a/include/linux/vfio_pci_core.h
>> +++ b/include/linux/vfio_pci_core.h
>> @@ -66,6 +66,12 @@ struct vfio_pci_device_ops {
>>  			       struct phys_vec *phys_vec,
>>  			       struct vfio_region_dma_range *dma_ranges,
>>  			       size_t nr_ranges);
>> +	/*
>> +	 * Optional, BAR length presented to userspace. Not checked: resource
>> +	 * size, zero or a smaller power of two >= PAGE_SIZE; fixed while open.
>> +	 */
> 
> The typical idiom is to comment the callbacks in a kerneldoc above the
> structure definition, see struct vfio_device_ops for example.
> 
> With the above sub-page issue resolved, what else requires PAGE_SIZE as
> the minimum length?  
Nothing else needs it with the fix above at mmap

> Power-of-two should be identified as a
> requirement, as well as the interpretation of zero, otherwise aren't we
> bound to just PCI imposed minimums (16 bytes for IO, 128 for MMIO)?
> 
i will update the kdoc above vfio_pci_device_ops in v2, and list power-of-2/zero 
scenario

>> +	resource_size_t (*get_bar_len)(struct vfio_pci_core_device *vdev,
>> +				       int bar);
>>  };
>>  
>>  #if IS_ENABLED(CONFIG_VFIO_PCI_DMABUF)
>> @@ -256,6 +262,20 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *vdev, unsigned int bar)
>>  	return vdev->barmap[bar];
>>  }
>>  
>> +/*
>> + * Length of a standard BAR as presented to userspace: the variant driver's
>> + * get_bar_len() if it has one, otherwise the length of the PCI resource.
>> + */
>> +static inline resource_size_t
>> +vfio_pci_bar_len(struct vfio_pci_core_device *vdev, int bar)
>> +{
>> +	if (bar < PCI_STD_NUM_BARS && vdev->pci_ops &&
>> +	    vdev->pci_ops->get_bar_len)
>> +		return vdev->pci_ops->get_bar_len(vdev, bar);
>> +
>> +	return pci_resource_len(vdev->pdev, bar);
>> +}
> 
> We can actually get into trouble if the driver expands, rather than
> shrinks the BAR, so it's probably best to go with something more
> similar to the algorithm you originally proposed off-list:
> 
> 	resource_size_t len = pci_resource_len(vdev->pdev, bar);
> 
> 	if (bar < PCI_STD_NUM_BARS && vdev->pci_ops &&
> 	    vdev->pci_ops->get_bar_len)
> 		len = min(vdev->pci_ops->get_bar_len(vdev, bar), len);
> 
> 	return len;
> 
> Thanks,
> Alex
good catch, will add this in v2
