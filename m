Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162600;
	b=GzZQvmaTtmRRRF5ihxz6OBiN1e0fKQU5AuTx/Kx4l0rkmv9FeZwQKK1KFyJGAAsw9Y3b
	 mm2m/6xxvwG30wwWDJcIIqwiJAftg1fkpTgtEn+SuiJ11IwZZmVwPUTkEtEl74OMXotpH
	 zBs9pGWh/cr8IQucGB5H91lykYX5ii3Vw0mn3ZfTbmi3Q0ARuA+6US7GVRZi9Tb0BQrOE
	 5OKsM2QdPhV1DaibP20si/UcT27w587lLTYnDOumqZfkexmAYCpGGtumv+K3/Zpl3NFNG
	 LEUbxa/6Ig4/Y+U9PpLBCX1X+8Q1e048E8OZxDYDoF20kgJJ3Ow2EUk6uO0ktNgvwqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162600;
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
	bh=Io88TzVN9H4dsossMw0fVJIniv90yDCCDkxrfrT/hvY=;
	b=jcl7EJZRHethOq/4qQe5p/VjzhvRpkfxg/Rs+Lcqqa5Qw6EGE6/mRO46r6i5TxU9WQdT
	 RUjnnkdpjmu7HHlsA4bRu/NjXS/hq3WItW+M1rLJSqhs7Gyro1EuY8aiviV3Crv3hseVm
	 90DVVf5tlN3lh/uEK5rgPgwl7XJws/qzRG22Ieiozr5bhAIr/rFg868OxfdoHiKd2BsYx
	 esJ1y1x4RqeRieTJwi7PVb1NOomiLmeh7xaRj2prAXv2yZmDU20hhAQe30w9YCztfWBZ3
	 awWOEbN4of2BPPqLNadGsVqeJj/jiEmOPEa/Hrjy0uPLSe896C6Mx7Vf/g/rgdesuXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NXB9SCXM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.43
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012043.outbound.protection.outlook.com [52.101.43.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0236E606A31A;
	Tue,  1 Dec 2026 22:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0236E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NXB9SCXM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FMF0azDzRRp39DtN8x8liiQbnCKDaH1095WfnjK7etq3umrugzspxOZ9L8D/kxjuq2e7kjiI88zKX5uAMQ2QCYsserhhol7G6L+0xkUocV4BQ9RhVZTrazZcyvMcenh7zda46nBFQXlaYi0XNih94Q+BLYZNVq2ZCOjNc+BwzspEUyxnwW7kuPZol0dNW2TBHUIplJ1mvemCXMpata8HwGk3j0t53zvehqa3Bq4adaxkjaiGmQtxeI0gWNa+KbxdtNFQn0JseoqO/IvMumvfgSRqaP1mN/GnfDcmWjVP0hBstmkN+0/BHqIE4tzBCsYsc4FrCZgMn5x/1OiFxxBRRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Io88TzVN9H4dsossMw0fVJIniv90yDCCDkxrfrT/hvY=;
 b=yL9xV3Wq4l8RC6ITIKl15ywA7HGjNVlUMhe8Vhuu1aJFr8JfUjMgZHP3amkVZzTsV/2bT3UozHbrM3rCtbksoLLIyOeybCoyBDm7/f3v3WB7gE/07q5sEuuJ7xK9ktqgHNsobiAkEAK+2A+4cG49tLNw68hWpNErAzNIj8VEZqRZ/l2S/WxR6sSrJMGCuY7yXMg/6pyMdWPM/iMBc2NzNG6x1oE4QzlLE6QiYX0Vi+OyII7OB49HgpF8n4ZWYIUvke7HatK7reFE6dbpGG0AEqUDIfXi+qLbsYa7n2C2CDMXz4No0A4jWLFkJ90/rEjI5f6OOt/rVGy/2BpBACv8zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Io88TzVN9H4dsossMw0fVJIniv90yDCCDkxrfrT/hvY=;
 b=NXB9SCXMq8CH/UHNq+1hTVe6BF0+IugXySwSr6wYaOHn14UXsV+YIMrHl0jb9F4/uq+0gGlFxYZbMf0J9WMKT7KQtUabAS+qA4Bcvn0M5Imek32XC48l4sjh2bH8PW/nfya7Xs2ZprynxS1B9RJ3pE9bFsjjjx1J9q8EpNCyGAw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5389.namprd12.prod.outlook.com (2603:10b6:5:39e::8) by
 DM6PR12MB4329.namprd12.prod.outlook.com (2603:10b6:5:211::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 22:03:17 +0000
Received: from DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e]) by DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e%7]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 22:03:17 +0000
Message-ID: <9f534fa9-f1c0-4111-b8ca-082e7f62c4fa@amd.com>
Date: Tue, 1 Dec 2026 14:03:14 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio/pds: Release migration files on allocation failure
To: Alex Williamson <alex@shazbot.org>, Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: brett.creeley@amd.com, jgg@ziepe.ca, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261112023101.118174-1-zhujun2@cmss.chinamobile.com>
 <20261201141919.0ea34e1b@shazbot.org>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <20261201141919.0ea34e1b@shazbot.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0338.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::13) To DM4PR12MB5389.namprd12.prod.outlook.com
 (2603:10b6:5:39e::8)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5389:EE_|DM6PR12MB4329:EE_
X-MS-Office365-Filtering-Correlation-Id: 69a9415b-fbbf-4a1a-1a22-08df4ff6e711
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|4143699003|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	SkIAP3ONVkX9Pz46hwL8+i3GESvdTdIqGMLUNV2doneSnPuwmaY4h/nOxNrqFlhxRk+3UWzHMxCQsPFbGJBqta0EFwvkANQcguflIonFzdq6wuPbVEu3NBRTwJ3O+x6okqhYgb5y/qZiX5B7rkNjZGP01ngx90+46QR+jd36Zd3XShtPvfuUZ7iiIas5ODrdh9gs/7k/MRiJDYbq9lL2bs0QmxPi4EQVVnA1aCrJcK1trbM1UWGDlxzv/hBEFZIUEih+Z6uCu1um+LBScI6aKh552AJ6qV13dWa6AGYnU2CJAm7xeXanc7XjJHQyw/GYnG3gjPIqmlZbBdiF6xXrjTSJm5F/goPRV0FD2mrE6lbPmBSsKl9MnEfIfJupIa86f4pQWD2461ViSEwhLoGzKowEXWJOAnCM88787KF+dAg/GVS7DZo80Nhvm49NRNHEwbWQU7DWQXj5UceLnftEWBx4oBs8mJghalIJz0WGjqcWdj4QVKhyQIGLUH/+YFYXWSulaQhtZd34qmzHxv6tbLGlS1y7Rp+nZlyn/fzCES7EgfHSRQ5x4Zt/iLpUGwCqINp6v4d/6l3kHxVYVAP9NM3r2pk7g3vDXN8xj4nKP2sHfchUe2pa1jybZXjpPrNURTLUz5bocQ1hnyrw4lXhzEPkFr+poBNzcmaXq3/SIzU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5389.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(4143699003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M3ViWkZ1dHc1eGRrU2tHazVyZ2dTNHZmNXM2M0tyK3FWTWo5QUdRMlpZRnJP?=
 =?utf-8?B?RkN2OFFzSG9UdFRPMGNJWUxrc0RjMkwxOHFnQVNkUHpWckQ5ai9WUEhyWGpL?=
 =?utf-8?B?NlBPdVF5bFVhVG0zRUtiNUZuRHA0QWNYQWxjSVlBanQzRkR5RGswUFcrK0V3?=
 =?utf-8?B?WVhrUzVkcGVSdkVEVktoUWpzWEhDVmNxdU1XMy9yaGFweHlUaVc5T0dvUU9t?=
 =?utf-8?B?TERRamsxOFZEY1AwZHBnQkFZYkRKZmljOGpxMDhXYjlJQXprOFhBTDRUQnov?=
 =?utf-8?B?VkY2aVRJWGZtVDVodGFmNW5UeHhMaS9oenVaOEtTLzhmVGhlWUlIQ0pEc0lT?=
 =?utf-8?B?MEVvZlJSb0VGQzlzM3FrY0JKSG9lVTBNeFZrZmcxejNZZFlSUnNUQUJ0N0Y5?=
 =?utf-8?B?WWNaeG56SCsvS3ZlV3V6SEUxcEUzUHlzU1ZIU1BUR0pvbVdvMytoWW4yc2tM?=
 =?utf-8?B?cjhFSnY3bk1hU2syRTdEY1RicDdtNFZXZFdpVXhPRVpPUGRLdzZYVWxrTEFK?=
 =?utf-8?B?UElYLy9WYzErVHNtbmkxUlBGTndFaitOeFdibG9WNktqYlpOZkZxSW9QcWZF?=
 =?utf-8?B?SHpoZmJ1bDBXT0E4UEhSNENZMDZPd3haVEhpNEZlNHRiMXo3cHNlRFVLeGhR?=
 =?utf-8?B?TlZDb3piRi90OFdxZ0c5Q2pmSFNBTXpkVXlRSEZoRzFUMTF3RUlpTFVYMy93?=
 =?utf-8?B?bFZpYjJMbno5VDlwcytaYzRQWW5PUjNDOVRXNE8xNTVMaXpWNzVSYXMrNitv?=
 =?utf-8?B?a3NwY28yL3JiTm1CMmRYSTZRVVFIa3NkWEQrVEJjSk9zOTVBQ2l6cER6M2Nm?=
 =?utf-8?B?VkZ6RkVoWGQ3TVpLays5OFB3U3FWUGpEQmZvQ3p5cHM3VFpiZDA2RWxIMTRv?=
 =?utf-8?B?L3Zac0NJOUZsQUJ6K3JwQWdBU09SOG52WStLbFhrRWE0RGdadTl5TjU2UGxq?=
 =?utf-8?B?VnAzbm8yS0RDaHNPcjF3eHk2c3dXRXdzbkg5S05JaXFCSnBGajZ2b1VXVkIx?=
 =?utf-8?B?Nm9wdzBybXU1aWY1RDFIcHJOSTdiWmZ6b05kdUR1MkdodHU5ck8vS2tDeVNj?=
 =?utf-8?B?TkRES0VhZnRoR2kxaUZXNk14WXV5TE5KQ2EvSHh1b0kyN1owMFl0YTdyZlpj?=
 =?utf-8?B?NithTnZ3OTQ1MkhuN05ic1dBMndMWjNyM0JFTnNEY3JrcW1iblFKcG9jVURk?=
 =?utf-8?B?ZkxPUndoMFVzcTR6bU1iWEtsejZCUmQ2ZW52b3ViMUlkRFk0NkRSS0tOelNj?=
 =?utf-8?B?NWZtT3B5dWRna1JYVmVINXhBZkN5QlRsMysyNWFlR20yQmljc3BtUWVjb0gz?=
 =?utf-8?B?S2tHam42Wko0d1NCQUkwVjBYNnhZcDdpeXdSaG5IRmh0TkNTNS95b3NSSm5P?=
 =?utf-8?B?WFU5YmNEK0RLVENXenlYUmlDMVk4b2M1N3BPYW85WnNlYU9xS3p1YjJiTlVS?=
 =?utf-8?B?SGt5T0gzNTQ3NnMwOW96VG0rN0FqNTVJODh1ZG9SdUNLcG55SW1pNSsvRlJi?=
 =?utf-8?B?Mk5sVVBOeE9tZHV1TktlaUthb3VNaG9ubzNFb0djckttamdVRmhvU0d2dEN0?=
 =?utf-8?B?MW5rRE4xUS9LRjdxZVdyMTFkbm5LSjBtRjFsYXFuRnhKVlRDRG93eW1RbFla?=
 =?utf-8?B?Uzk3UVkvQ1cvZmJtek9qUTI0b0VXODFLSi9zSExVb1hMMm5GSHNnVFB4VG12?=
 =?utf-8?B?QVQvdkxOWjJhS1JtRkFibXl5d2ptSTZia2RnYW1FMVBSN3drYVF4OTR3eU4x?=
 =?utf-8?B?QSs4MFEyM0hJbTA4RGpKWnJBcURmSE1sVE1iZHJJc0U1bXhHRzdFVHdHVHFs?=
 =?utf-8?B?VFh6NE83a3hTRGJhK0lXTDNPemMwWUdNb3MzM2g0bzhGTGxkbm82d1E1R1Rk?=
 =?utf-8?B?MnF1blZKMU1MR0dkTUNUQ3cyb01idGI3L1NtUmpRRStoQkRoc2ZMYlZ0TEVi?=
 =?utf-8?B?enMxR3h2d1VVVElvQXNXK3ZuSStvQ25kMTQ2OVBmeWxnMit1SlVYakh4Z1hl?=
 =?utf-8?B?bFpQUHBqaS90WVNxOGZJeFZXa3RIZlFDRzBTd3hzZGFFRXdLQUJtZUN5cy9k?=
 =?utf-8?B?N0lqSFNaVEs3Nnh0WCtXSE45QklRVGFxczVPK0g0QUJBdzEyRjZEbXdpWklk?=
 =?utf-8?B?YkdFWkdvMXpmU2ZFdjd1TSs0dDRDSVNyK3creUpKSldnMHVFWmxhM0habk15?=
 =?utf-8?B?YWtRSndDSW9PY2U3akc5TUNCRUlvdGJsUVBBdUZ5Y1N3Ulo4VFJSR3A5ak9J?=
 =?utf-8?B?ZWtDSXBZOFk4WlR3M3ZVQlVQVVl6b0IwNHJLS3B6bDVnOTVrdmU2b0lwblg2?=
 =?utf-8?Q?T7BxdagR1+u1HikW8l?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69a9415b-fbbf-4a1a-1a22-08df4ff6e711
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5389.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:03:16.9777
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mSCwgGrhHnNHu5ZXy0OIekYWvh6ZVWTwhNgzmljsBti0EDCFAt1HJk39NFOf6nr4TYmCVmGpd16GV6W5uSa86Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4329



On 12/1/2026 1:19 PM, Alex Williamson wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> On Thu, 12 Nov 2026 10:31:01 +0800
> Zhu Jun <zhujun2@cmss.chinamobile.com> wrote:
>
>> pds_vfio_get_lm_file() takes an extra file reference before allocating its
>> backing storage. If an allocation fails, the error path drops only one
>> reference and frees the private data, leaving the anonymous file leaked.
>>
>> Take the extra reference only after all allocations succeed. On failure,
>> drop the initial reference and let the file's release callback destroy the
>> mutex and free the private data.
>>
>> OpenAI Codex assisted with analysis and patch preparation.
>>
>> Fixes: bb500dbe2ac6 ("vfio/pds: Add VFIO live migration support")
>> Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
>> ---
>>   drivers/vfio/pci/pds/lm.c | 9 +++++----
>>   1 file changed, 5 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/vfio/pci/pds/lm.c b/drivers/vfio/pci/pds/lm.c
>> index 08487eab11b0..d96ec77402c0 100644
>> --- a/drivers/vfio/pci/pds/lm.c
>> +++ b/drivers/vfio/pci/pds/lm.c
>> @@ -37,9 +37,6 @@ pds_vfio_get_lm_file(const struct file_operations *fops, int flags, u64 size)
>>        stream_open(lm_file->filep->f_inode, lm_file->filep);
>>        mutex_init(&lm_file->lock);
>>
>> -     /* prevent file from being released before we are done with it */
>> -     get_file(lm_file->filep);
>> -
>>        /* Allocate memory for file pages */
>>        npages = DIV_ROUND_UP_ULL(size, PAGE_SIZE);
>>        pages = kmalloc_objs(*pages, npages);
>> @@ -73,6 +70,9 @@ pds_vfio_get_lm_file(const struct file_operations *fops, int flags, u64 size)
>>        lm_file->page_mem = page_mem;
>>        lm_file->alloc_size = npages * PAGE_SIZE;
>>
>> +     /* prevent file from being released before we are done with it */
>> +     get_file(lm_file->filep);
>> +
>>        return lm_file;
>>
>>   out_free_page_mem:
>> @@ -81,7 +81,8 @@ pds_vfio_get_lm_file(const struct file_operations *fops, int flags, u64 size)
>>        kfree(pages);
>>   out_put_file:
>>        fput(lm_file->filep);
>> -     mutex_destroy(&lm_file->lock);
>> +     return NULL;
>> +
>>   out_free_file:
>>        kfree(lm_file);
>>
> I might opt to do the lm_file free+return in the anon_inode_getfile()
> error branch, rather than create this split unwind chain.  There's a
> natural inflection after that where we rely on the release callback for
> the final cleanup anyway.  The change itself looks correct as is to me
> otherwise.  Brett?  Thanks,

I agree that you should do the restructure based on Alex's comment. 
Please submit a v2 based on his suggestion and I will be happy to add my 
Reviewed-by on that one.

Thanks for the fix,

Brett
> Alex

