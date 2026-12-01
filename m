Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160345;
	b=BKYzv7vCDEmAoR4Zt3QuzJTkkiqymNDUzjAXbid3E/nhcqiQSw0YJlAblszzQB5tsux8
	 WdV2P+mLsla2rL/lAjVoJV5heqChNFN6bDB9XLXK5rYX1PnYZ+ejUE8HgxGZuLP6ibrjO
	 ZSL/YEDCse70ZYhAsMNv7ePr8byo/FO+P/7EiOi9I1FsC1hkWM/ALYAY+CnrxxsbqG9Ui
	 HWVK1t/FeT/1f90j6hQUn2LCRJTNeEe70Wttnv+mqOKYNoDgrWoJdajHKiVFoTXWL9EnX
	 bDhyJM+ykfAO/RPs/ctBjxHzUU2VHIpKdSwvdT/XhPvQ69jidxvcgt0f+YM12qXIt2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160345;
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
	bh=tdVbNKtjA/NI4zNoT7NTJFlKt8ewkG0QtLkuwXNrm7k=;
	b=VpwJIRXiygZVSzWo2cF4YXbofCCFQ/gZtrCTJeDi6rdmYNmhW8U77TnQ7HREe8c4Gie8
	 5kLcY5RgQ4l0xHTrd/KlMoM+EPDF6RU6a+QjUC3jKnNp8YIBNI+kZpe1PzqQZXssHIqsp
	 Eg5kUBPpRVBAHNFYLisKVfSQC7LbghIJh1SVx6SbEblrBz06Uxj4++6oSZhVKtOzmFOhU
	 9lCNXubroMuNhjqq/azkXwI4qMnEmrcm626+df59fYZ6P+e/fYkmtXkQ3p77DMuHmpumW
	 7bdC0iNXeh1nZLPAY/W2rYgvk6771tcp1Q+c42bkSKynJZwKGbCfcNa6F+lX+DnK6vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t3DTm+bT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.30
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011030.outbound.protection.outlook.com [40.107.208.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB34606A329;
	Tue,  1 Dec 2026 21:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB34606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t3DTm+bT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cXbqTv6zf7qAg/wSdn4rdfpGQ2H2KnOogP6w22D/9WrxcLx9JGEAmmZgL3pERXb4f35+KN3rn+MuVINWwAZg8DF5VDT+OerRID5BtGMQrKHk1yWBzclE+mxxZRlDXvFXjY0Jyiad3cQ5BY9hAQ6rsOuXsQsrB5x+Q2stzqvlDjC8XdMztQ0SXOUw2ekyRjk4cjejjT2eX90xTZxYvLYhj48DejoPVZ3U1QHD+wuC1ooCUlskS2CXSvQN7kNqUAGHKRQ8PufPGdJl0+t3lJVnLIvP0PvPGNjugeulJb+De96Dp9A9MLDBoZxAgGhxlnWH27XXrFJ/FMTokPXhVyyWrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tdVbNKtjA/NI4zNoT7NTJFlKt8ewkG0QtLkuwXNrm7k=;
 b=tiQ0KmjjSiTNkppQcMRNIOww96BRNmrd1b0MUG3lrW53ytPUUsz9o3dNPcieB8YoQbfc2Q3uKoREylf8MA/hNhzbisLmx68ynPRwidHsLn6Gtu5GKOB/ZTizclYOvR3JLo/zuTqXxo/GOlxJKiXk+S42wFdoCTkGJ0vjzqekt8NFQ+hHdmYcEmm10fvW2+CrsJhAruZ0vrXE8B2gtGipJC5/32NTOhx0pzsFw2dPEpNwnvlsut7Ye+IBwFm9N+MdbxnZKJtiq1dlw5RMk/35CwELZD/nseDZ75WBkFPnjndCbtFieoTLNs2cgHEmU+57IABf6QRmgHgSd258oDF+cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tdVbNKtjA/NI4zNoT7NTJFlKt8ewkG0QtLkuwXNrm7k=;
 b=t3DTm+bT31HcU2JTHgWFftQwtiVYOd+vwna2v1JL8+DNtQ8T4NDxIsqlfuglSF2ehk1yrHaefqe6Zop9MSm9QSHXO2nghDRIUNfK8m1xs88wbYBiCFYk+XYSuC162z105RoAWAkIXET4okGD7eA16gGUKoW3zEsdKyfCj7IFd2M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5389.namprd12.prod.outlook.com (2603:10b6:5:39e::8) by
 IA6PR12MB841838.namprd12.prod.outlook.com (2603:10b6:208:600::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:25:43 +0000
Received: from DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e]) by DM4PR12MB5389.namprd12.prod.outlook.com
 ([fe80::1f4e:98f9:2c94:8e4e%7]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 21:25:42 +0000
Message-ID: <b0aedc0d-cc50-4b6f-b9f3-5e4b2f050cd2@amd.com>
Date: Tue, 1 Dec 2026 13:25:40 -0800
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
X-ClientProxiedBy: SJ2PR07CA0014.namprd07.prod.outlook.com
 (2603:10b6:a03:505::7) To DM4PR12MB5389.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5389:EE_|IA6PR12MB841838:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f848133-00a7-4863-daf8-08df4ff1a78b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	t63AaDLcU7/geCZHvpXsnhRggQ3d1UsY9Sb+A/JnYCbAnlGkFQsr0kAjl0oRLubQV+froPue7CtSfVxATlkW5Jv+jOAePkNpeTYR7UInQI3EajhTU5R88WS2TRgXOAd28MAjUR3LnwI/Z+lHlx91Dc0YKWI9a5uF/8UxOWZ+hkGOl4Se5qfxosJo+8vaGeXa0zN6U3qMaYDsMDEU4QwEPR6+s4JsKy/6rioAzs19calYPwXImSqT5sAba63RBsD7oR5MZDoz06KW8BEgJExC03UYHlj7AgWVKoqrJCQjlO57IDrw4rmlRluVfsKOoraablrqNKlPh25MVoEkzJffdam+fPje6veW3NbCYRa/Klu94iuvxipjPY8FH8NxMCQu7bQ9z/RaOiJHVYJXokoYLjjtZGzX/MqXEhasoJKwsYDg2bVnBmO0mQw1uXRz7GtljwVwh0NAVCJscBJrHfZ4DVxMUjEK1aLpP6MNggMy3r+alIsycmp3hJHqGURhYsBEKjmmZIho7tgfs6yfhSlC1BPmMLS6uDzhFSDRmXAVbqaKQgp2hUy1hCfcdyAnhPKh4MbnKHkEzaVhxyDUtxFMOxVhX77FRxc90Chtdzx4XORCt5FpMip6pzuq+RqY7I2CbkKO6nkL8n9+j5kRr0326hUaoih2Cyj5Ql3PAGuRKCA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5389.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUZEc2hpd29jSDBscWY4OTlmR3pLQURlRUE3UEFHN01NTmtlaDVidks2RnZq?=
 =?utf-8?B?aUhuOEc5UWpOaDVONjNUZmE3R3lJRklkZTJVbFl2L1poZjdYUFh3MlEwc0N4?=
 =?utf-8?B?Q2ZHamx2WXA4ZGM4aTNuS1JHaEkrUHkxd3dmaUNOUTFnWUxaUXBpOVFURzA4?=
 =?utf-8?B?aEtnOGFad2hHNjNodVBybTg3ZGNXWS80Q0hSeHJDK0Z0RW9wQk1xWXFsYnlm?=
 =?utf-8?B?dTZQbUFVWDlSVkswUVNzNWZNL2hyS3pxcDg0Y0hzeEpEenlSc2gxY0dxMnVi?=
 =?utf-8?B?UlhtY0hpN1dvaDdzUHk3QmZiKzNiWGFCRzU5bHZRcDBkVmFlRTBKQTB6ODhx?=
 =?utf-8?B?aHZqSHB3Vi96ODVkUWlrT3FGTXJrUzFoZWg4MENxeURGTG9OdGVob0xNeUNB?=
 =?utf-8?B?WFRZWjFwMTRIUGdsdFRxaFgwYldwQTFITU9tQkVPSXR3azlrNUxJZjZ1QjJV?=
 =?utf-8?B?a3MyVlJRclYxdlZQUktsU0dxU0l1KzRoLzA4ejJ1VFNrdUUybERrL3V4QTRa?=
 =?utf-8?B?S3lBSmJIcGdFbDR5OGE3WWFsSmVVSTBNOWN2TUtCZ2RUbEhDcjh2TUpxQm1i?=
 =?utf-8?B?bFBJN3MxL3cxdHZYZ3d6bHk3M1ppYVhGMkY2cEx4b21LRzF3UTRDOTVaTVFz?=
 =?utf-8?B?QkhSb0RkajZ3MDBTTmNuM1V4RSt1Y0VnaXNHL2FKZDcwczZlVXZUSVV4NnMw?=
 =?utf-8?B?dUtFd09wRXZkNzd1N1ZsbEhPbmJwZ05SUHkyNGw2cVplVDJYN2t6aHlEVFpQ?=
 =?utf-8?B?Z0R0blgzaU90K1YrOW9IOEJHcUxvV0k3TFE3b1Z0RUdqa25NMHdjek8zdnJi?=
 =?utf-8?B?ZHZpZE5MeXpIT3dNbkJpN2dOSDg1M0YxR1hrSjcyZnk0U014MUdNMSt3Rk1U?=
 =?utf-8?B?MWpTdytEVHlZT1EwdlBha3NTNWdFNENTNU9EUVp2MjlGaG5rUFpnRjVoQzBt?=
 =?utf-8?B?azVpejRDaW4vaHRLSGV4a1JuUExUemU4V1kxREk5WUQ2ZndYK2tBVjB1bG90?=
 =?utf-8?B?SFlyZnU5RkI1VjVrcFlUaXY1TmhFbUM0MUg0QlFhbWFpdG1vZ3RlYTY2amtj?=
 =?utf-8?B?ZE01Z2VRN3BBRk1CRFhzN1VyK0VwSmx4ZW9hTlluOUF3ZzUzWjA1dTBFMW1l?=
 =?utf-8?B?N3kwMXB5RGNpV3JtcDlKNGlPdnVtaUlPcjNNRHNBcXFEdXRkRG9TckdNQUgz?=
 =?utf-8?B?VHF5MzZ0M0laRE1iNFpQTTZ2NHB4Mk8ydkpwVFpwMHJjUFNXTUEyK2IyU1NV?=
 =?utf-8?B?SGJNSkFBcTEyYnJMRHhmaXl0N2JFdVRwQ3Vpb3VmbFpUTUJydVlLWlozQklz?=
 =?utf-8?B?dkhPeHJNc2o3WGR5dVMxWTROa1RBZGpybFFKa0IwaTRaSWJJZ091cHZOcWUv?=
 =?utf-8?B?RTZucVQ3NmFNUTdHRjRzRlBoWVJvajhGblNYOEVJR1NFamZ4Wi9mUm53WWpQ?=
 =?utf-8?B?QTR3TGZCUDNkWjF6MzlmWkpNSGhiTnN2SnRiN2JVejQ2clBNcW9hczljTkRw?=
 =?utf-8?B?c2sxbDR1RXBPSmNCZDlrVDZPcGJCU1NDOFRYcWJXczIrZ2JLdHlkOWl6K0tS?=
 =?utf-8?B?QzRvV0Y1ZEVESUNGaTR4QjAyZUsyODh6cExzYkZ4eXpFVXhUWVQ2d2lMdTBa?=
 =?utf-8?B?ck9lcjh4dnM2bUtYazF2SE9NenBHaDZ2NVdHMytGVmErd2NSVG9sRXM0eEdR?=
 =?utf-8?B?MGdwakFJeXl1M3dMRW5Ka1NheDlNSld0ZmpFU3hzVDJMcEREYmJVZU5XdEdE?=
 =?utf-8?B?WnBvNlFzNmZib0c0QnpTUnhQakVPNlpYcXpaemZaYUVUWkF3TXdXTFA4NWUr?=
 =?utf-8?B?YzZweGNIQ2F1QklFc0hxZHYzRzBEQysxUjMyTmVWNU5oaGZNVUpBZzY2bEQ5?=
 =?utf-8?B?bTVDcTVqMzVXMUtZMjlZamgwemdvQUo3SkViSXg5Y0ZqWXBhYVlZbGJhekpO?=
 =?utf-8?B?Ynk0U0JDWVBLbmFLMi9iMFRMc3pLbWhaZkJhUFdBQTlrdWt1dHhFWnVhdVNL?=
 =?utf-8?B?NmlPeXRlYmtLZTFyeFA2K0dwRG1SZUZKbU9NUU9wVm5lb0VGS0plRm5TWTlF?=
 =?utf-8?B?SkFDQ21zLzhlWHk4RU5EZkVOMUk2R0FlQXg0MDdBWkwwRkd1R1ZuRWEvMytQ?=
 =?utf-8?B?RVludmF5MEpEdUVXSk1WeS9xcW1IRml1ZHVvcUFrSEFWczdFRG02T09KYm5q?=
 =?utf-8?B?QVRsZ3VQUGRJd0FJeVhYQllKcmJlVk44cnB1Q29BODZGY0IyVlVBOU42czBK?=
 =?utf-8?B?QzBudzlkZ0VzYTJsOHdNVVFyTFh3bVg5K0M2bGRiL3R6SEJFSk1JOUh6VURi?=
 =?utf-8?Q?9fiJXx055bFgiRt2Hu?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f848133-00a7-4863-daf8-08df4ff1a78b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5389.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:25:42.8915
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eAxWCygNmsbjseO2Fb+zXcFA7snhiikYTcfABTqXR3YWbdkvRwWz9P8cWlxpUObUK55C2k/UHr9hcZCafsc9bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR12MB841838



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

I meant to get back to this, thanks for the reminder. I had some changes 
I was working on and our local Sashiko complained about this. Let me 
look what I ended up doing there and get back to you on this.

Thanks,

Brett

>
> Alex

