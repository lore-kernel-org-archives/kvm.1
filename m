Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974262;
	b=uNtW17rP/NI116BiBQ7zMY4g074bHoJ39xcNTD+TAKcEvWUDVTOskNupAOer+hERtkpj
	 I1CONQ4ORpvKXN91KVxQLPWbeeYUvsdbLcG+abFnl1ATnYhrE+Av2CXYxfl1Nf6I46Ne0
	 AFsq5nyo4ttYDQQUwLygoxyP38mQKilvcm3AJkjXUqvi8bMaOHiJwG7aMYH78nueVaIKn
	 XtSqgc3MDcaxOaoXLj5b75wb0BsM4AmOW8vqQqU2mtE/JVLEo2iuO0F+A+AttGiN9kdop
	 q23Y5TwRf07bszPFYAMjI7LAaltZicLstyeDqG6G8AVPXSsxkiUQeKA9jqXnDgifb0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974262;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=unSKOHvkxEpY8GcAbGB3ft7TMDDFsexlwYXIe4JtpCc=;
	b=GC1+M6Jyy0YTFrSSz4iCciqvuXmh272G8lmh/C7bdkDCXLeuKY6UkGhuzGi8EwCseaWg
	 tEi94ZRTm7DUga8DZoOp7OjkISmhDAjXtIhtD3UuCCmPvPSBkvMqtPd9ifaLAszWf35gs
	 d1irvzzjQlJGiPW/sGU8mk5etAwYULGjqatc7pl796CH6RT01ara4ABqM5vEk0+ikye3D
	 OGx4EeiIX86QR/THjJ20OJXkgQObu2i+QWULp9D4ngpBEOxgjyL7Rren1VXsXZIJKa7Lr
	 Ry7wwzKLXQMC98umNiw8lGHjas1UCAzQqhhsFDRbtQhTbjlRkLrgXlgBe5Vz8HGD6Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="chPjV9/0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.59
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012059.outbound.protection.outlook.com [52.103.66.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4B5606A31D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 07:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=chPjV9/0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H0pJ/Y3EfMOdMjjBe04gCMk8og24QUbuK20z3uLYdzQ5RCy+vBDyrIgprt8D5FtPO35QTOZgFFXfcttF68Wwla1rZqvQ9W0Ds3a9kMFTB0PCW6yqNqR7gCNGDbVQOODtoCnjEYPgPtHf0OY6XrPz8HlzQrOpqJDNJ94E8g+QAVmU0L48M7re+gssJanm8zya6hnZrW3pcxOOB2VacaflmTa8NrD67KJRQh/6H7VXKSKzJahnBFD2xfF0y745Y6yxulIlgY3bcT5n/hhA2ipGQ0KDSw1YDIC3vz6BbKtbsdRGVYpHaf8A+PULMAs0E5WaUloMjcSgySZPKLdkJ0oJfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=unSKOHvkxEpY8GcAbGB3ft7TMDDFsexlwYXIe4JtpCc=;
 b=mCAAU23GHufoWQQn/vasbijcIYBc/THU+SY2tc+UiG7w7qV/AZO8qHY42X/4hTvrX3hhXpDAu2YNbmYRe5rixw9qjSFbwfnlMv9oQmWaEOwddKnOBd/2fZuRFG0lMcSaUJZagl1x5Ng/Tz5I+yjPg3HP4ogP/tXKOxwNbP13mIAnOEI5OD22wyfe5WJWbykwMWqZhf2eZQlhX7jeLEm1vA/T3D5cxWOl/c8AK9X4k5qxeZZGp1qrY9UzdYmEq8f6Q/6JdV2VsQYdmc/2OSCOniKN0FYbAKAW2uE2OuJ/+N93wWuqrJZZv9uhJb27NFexLqcvSH6PeGOcQACY+Uidtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=unSKOHvkxEpY8GcAbGB3ft7TMDDFsexlwYXIe4JtpCc=;
 b=chPjV9/0lim87i2UwcKBUn5w3P9f2CNXK0UX2ZE1vwMlN0cB0TB6ldMz/DofDhlCIDnQc+GpBwyL7q9M+gquzn/n/tQvQrsMWTVsrfXXiRIyn698yToT5MtsAW4ZQVPc/IwOmE9ARZ53/YQKj3eX2SgplZ9iQnTRxJNOta6HK5fSGbT0TULfWaB8q43spXzGAO+t4W9DNHwtjm2za6p00RmGAlAB2r3CGW4N39cjG3RBCOLQ0yRaEPmoJ3H2FkafkTU2VtHyWq7S/B63sDvb4SoAR8rss5vJo8FqRMDIjgbgOqgOMEu3gNo52t54Lonx00nUZ/s+vUFD6bWBX88O2w==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by SEZPR04MB9577.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 07:30:55 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:30:55 +0000
Message-ID:
 <TYZPR04MB7491A66F071C6F66CB034F72F3532@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Fri, 11 Dec 2026 15:30:44 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] RISC-V: KVM: Fix CSR restore after vCPU migration
To: Tan Chi <tanchi25@mails.ucas.ac.cn>, anup@brainfault.org
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, andrew.jones@linux.dev,
 radim.krcmar@oss.qualcomm.com, tjytimi@163.com, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org
References: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0040.apcprd02.prod.outlook.com
 (2603:1096:4:196::6) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID:
 <e3b623bc-b18f-4368-a61f-b63211d90aa1@hotmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|SEZPR04MB9577:EE_
X-MS-PublicTrafficType: Email
client-request-id: f286ff26-7f43-498e-988a-d6b471ca5b35
request-id: 722cc348-c46e-4e8a-0ee3-08df5758afa7
X-MS-Office365-Filtering-Correlation-Id: 722cc348-c46e-4e8a-0ee3-08df5758afa7
X-MS-Exchange-SLBlob-MailProps:
	iS5pQZgsAQDZd5pLvsexcGXRgbvG27NWtkDZdHuz01dsyLxCcZQk73F7U1Af3XUHSPoddm3mYz0dAkYDv+Ef+8qODc4iUZkTkXPYy49jt4Wfh5fdQToI/rAdymrbkS8rcZAgr463BAlARSz8VUW+NC1zra/yTeafLaSSYfR/dTfmrZB8jTeMsiF4vhbVm//eYaZgbZrLdkJod1R+yzFVW8yut9XmokdD7/GSs2aG1BIWUHXI46eub1YTlN4sjEKgAgPyOfQ9NxmBe4wHU+pjAqo0Cz7TuC6arHDphJkiqr5vd6/GfdwQL3gGDSW9etErig0Hfep23XbNNaBAtsNdvi3RrZQwl8svUZyJbNs5rVTYiN/Uq7DydmdVze2H0PvdMIqM/gAckmTahdhrEZ/0jHSOpS0dtjhVI9aPUiBjE5IBMg2mFHn9QsPiq9QmwQz9oCYY28IkYNMSuPH4WqMOS3xwmsPzj531+IQfOFp+KzaSCfcdp1hZoqL8bUKFgN3Luder8ZCbTMxNosp+usqi4zgx1SdF4bb8/8RrbLzNX+lWpA1SeljJqzQP1GiWkfZ6UmoT/88BswPW7Qo+RI2EHD1gXL1G+BBcnJWrSx6sgSp0PnYL5mjZOb0BPDmBBeiE2h7xCaJh3C3MPOJGQfgU5UMaYPrm7SnXIVLOq14doL0TBa0UxK0N+1v1o+HEjgSD17SNgbrFM51nGZobs8hh6y0k9UWhP4rXocc6hj8V3fHv1m2wAHVZcBVhRDipXBfTkBZyjSJhzvAnnq17n0ma7yWDY3R+ROAheIsEK3scTShHDPYlMcxQzSYGo3qhypOb
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|22091999003|24121999003|15080799012|55001999006|25010399006|19101099003|8060799015|19110799012|4140399003|6090799003|5072599009|52005399003|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TGlQN2tKc283M0F6SytYQ2VxV3FwYmxGMW04eFZOak0waWIxN3RyeE1EWWc5?=
 =?utf-8?B?RHhxbkN5SmRrUEdpQmhDdm42T2VBL2MwY2prbGUzc2RHNHBMN3JXeDdwQVpp?=
 =?utf-8?B?Lzk3SG4vVWo4Y2ZTVFoxbmJqQXdDNGx0RVpEQjVjeGJCR0xDbksrLzNvakVk?=
 =?utf-8?B?LzVFWEQ4TmFldzBJc1JHUHBUZnlPQUx5UzZFSkYzL2d0WlpMS3hvdXVvM2hB?=
 =?utf-8?B?MlYwZWNaaVgxQ3hIWHhYb25BUk55TXdpdzhuYUVVRDgvT3pTODRySFNZVUdo?=
 =?utf-8?B?OS92blVlZjZwU0Vpc3V1WWhNbFpzNExCNGlqUDFnWFl4SnhXdE5sZlBUdnV2?=
 =?utf-8?B?WFIxQ1BqZm9qNEVNUFlvaHJFVE1ENmRnNTNYeGo2eTNGK25zNkFjVDc0S3Rq?=
 =?utf-8?B?anhrTER2cFFjb2lxRFR0cUxLYUhrV0VxTXdacDZzbHNwU0FZRDhIZ1paWDRJ?=
 =?utf-8?B?Ylk1ZU1ESFFBTUZqWmNSSndkR0tlSWxHOWNQb1E2TnV3M2dsOVRPU2F2ZGdM?=
 =?utf-8?B?Vml4SS9HeGtNaGFGSmpjazRBQmRSNU5ibmowdk1ZdzFKckZYM0xQdTNQK1Nv?=
 =?utf-8?B?RWxwdWlCb3BHRHRVV3hoUTVWZ2N2QWVKSGFLcXluK0pDODhSeDZyWVEvV1pv?=
 =?utf-8?B?aHNkS2xEaHBZT2M4VWdjekt6S0dndzN2R0dZZ3N1UEg3bDkrQ292WXI0WVlG?=
 =?utf-8?B?WFV4VUp1UXQ1dXl3ZVlGeVZ4cVJpZk1ybkZnUGlxN1lXamN2cHJ2NVBvNmM4?=
 =?utf-8?B?UmlYSUlNd2FWUi9iS0Z0UStiQXZTcWU1OGsxYmV1RlNKdnFmYTFRRkdUNlFS?=
 =?utf-8?B?Mnk0SEgzdGRNNjNZVEFqQUNTSWZvb21TYTNGeU9DdXRzV29wYUJIRnp6cUIz?=
 =?utf-8?B?Y3kwbCsrR0drTXhIZWZSdVp2ckVySzk0Tk1sWXlXdDNZQnBlOXEyakhKRVF3?=
 =?utf-8?B?ZEl6R1dOTVFPeWJ4NGhzY0E0UTc2L3RzZm11NTJ3YTlIYUJpNGh2aGtJL0No?=
 =?utf-8?B?UGRBOGNKbmc5SUlvaHUzOGVBZDFhZk5RcmwxZ2hUdkN2bWs1UG1QNTVLblpD?=
 =?utf-8?B?NGswd0pKenZ2bEFkNllIYU40TWIxejdJZ0QwT1NnUEpuNThpbVlPZWlnV1B0?=
 =?utf-8?B?alcyeUMrL2ZaK3NHZmFSelRtK1ZyNVY5dEhmL3h4RmhjakNDUTFpdWhBcmNx?=
 =?utf-8?B?V0VDWnMxbTJLUWQ4SXhYT3U0QzBueG8ralV4TDRkK2ZodnR3MzlqRCs3OUFl?=
 =?utf-8?B?KzVVRjNTK3ZoYXlMMW85dTN6ZkhGQ0xaejFCWVhaVE5POTBpSnZkTjQrdHEy?=
 =?utf-8?B?ZEcxdXFPVWZqRVUrY0w4cGJLT25jT0VZOUcxU3Z0VWxWcXZxdnprWEhOVEpJ?=
 =?utf-8?B?aGgzbFpGTGprNkc5ZWtaa3FHRkQ3bXFBTG15TExBSmtMUDMyQ0dFNENINk9q?=
 =?utf-8?Q?4NU8Zaq7?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFJvVngrVkxneG1HS05uMjNEb0JiRzlRWHVQNnRUV1FqYmd1cTRNWTMyd0Nv?=
 =?utf-8?B?U05DRFVQRXMreTlGK1JMVGVybW5ldXMzVGtRVktSdmRJb2VuNE9VYjZ4UHIw?=
 =?utf-8?B?Z3JqR1ZOakUveHhRWjRtSExrZG1YUUptMU5iWWJuV0llKzVpT3Vac08yeXBH?=
 =?utf-8?B?SjdaSllncWNGeXl1c24xSmo0ekFrcEVaVHJoL3lvUnI1VGlJUWFpUFoyRlc5?=
 =?utf-8?B?NTNxbkRBOE9wcHJCZktsaFBkekdJeEduT3BZNytoMzNBZ3JGbnhNMGJ0d0tz?=
 =?utf-8?B?bFJUWjlTWW1qNVYxYlkwVk9BNXVyUTRieWllT0x1WGp2VXhLY2dwWExxUDhS?=
 =?utf-8?B?ZEhlZ0tTT0ZNYjR4b1lPbDQ3czZGR1p2TWN2NWtMcWpiZ1JSSDdxTWdDbDJl?=
 =?utf-8?B?ODhvQUdQa3JlSVdwK0lmcFluM1M1bWI0Z21zZGFRaHJsZ1hjU2wybExPVTFp?=
 =?utf-8?B?cmRsTVVsOG1XZ3ZtV3pHZC9sTTZ3UDMxQjNzL24xWGlqK3FlQnVMVmZVOGJE?=
 =?utf-8?B?MEdwT1RIUDl5YUpuc1BWTEhQZmxnK3JieVJSckQwSUtRelovM2JFVGhyczhI?=
 =?utf-8?B?TmM3REU2UnFQUjlxN1FmVFpIK3ZTQ2RVem0xeHQza1U3MWV6dDV6ZGRrejBa?=
 =?utf-8?B?eXMyYTR5ZFFtZEY3NUtFenU2Wm9lelZ1ODdRR2FpS1liZm1wZ2xJSzNqOW5F?=
 =?utf-8?B?YlJDY1FyQmQwZnlUWmhFeFpucWhoOXJOZ2FsQzhkcllNbXNxaGNBS0d1NXU0?=
 =?utf-8?B?SDJ2djVIdTNFbW03ejJOVDV5VnFZVlRZTGlpYXB0SHk2R05hQmlITVBjTlNM?=
 =?utf-8?B?WWhHODkrKzVrWEZ2ZnhJb2pPbFhZL3V0dmxaSmw1L2o0Wmpuc0hGb0l2a2pY?=
 =?utf-8?B?MU9rbDNZYkFnaTdYWVVEOTFEM0kyOWhzb1JNSEM3VXNKN2tVajU4QXVpbWhV?=
 =?utf-8?B?WUV0blBjM3JnZXFWL0kxTElpSVZyYWU0TmpaMTBUY3JnZjZIeDl4Mjd3Slhy?=
 =?utf-8?B?YmJjRlZydnVTdi9uQTRLN3dQNUxwWGVNWmRKRWcydHZmMXhISFE1RWNGUTdF?=
 =?utf-8?B?ellmTEZPNEZpS1FLYytndGd4RGtCNWRQZkRhemJ3VkEvNmt1VjdOQ2dpV2NV?=
 =?utf-8?B?MzQ3WDRVVEh1dGNvSTViRnhmU2M0NXhYaXVqN21IWFoxT3pPSGlNcWlUb0tQ?=
 =?utf-8?B?VllXdFFwS290U0N0VUpIeEVrQU5oOHZJc2FOK05oVFJhNXFjcks2SGVXblRS?=
 =?utf-8?B?emdnbjZETDNJSkQ4Z21ZbzdKTk5Dc1hJVVoreEJCM2E3TEVIQXZzKzZsMi9q?=
 =?utf-8?B?a09uSWJkdGpZbTM2eHRXdExNVm80NWh6SW1lUlpWTkErVDhjWjJPMGdUUkxM?=
 =?utf-8?B?c1AzRmFEdFVrZlhwT2U3Y3lobkZIcHRBSEtaRW1zakxGNGU3L0kzT0o2KzJ5?=
 =?utf-8?B?a3NoVk1DS3U1MnJkc041MlR5dUgrNVNqOVBKNXAyWi91V1VCY3NEN3V2L3Fm?=
 =?utf-8?B?Mm01VCs2Mzg3dUZVNzY3TlRKRzBzUzE0cjJqdjBFVm9peXVwRXF5eUE2dExN?=
 =?utf-8?B?S1g4ZWo1c0dybWEzWGVCcW1rTWpJdUV0UnoxQVhERXo2YVkyc0RjZGNadkpY?=
 =?utf-8?B?bWhycFVpRVhOMEM2aUVZV0VOWUI1bWZvTU1wa1pDOTNnTERBNjVxUThneDZo?=
 =?utf-8?B?bXFYM0w2RnR5eTBaOWh3ZHZ2Sms3U203aXNndnY1ZW9KV01rYXdDMy9JSVlv?=
 =?utf-8?B?NURpU0RTSDFvU1Q1azJicC9ZVE5vcHB2UGtrdnhEN21QTXY1c3lEa2ZFUEtW?=
 =?utf-8?B?NEVweXNpVlpFRXlpRm1nV3QxTktpTHhQU3F5VGxCV2I3MnBndHV3TStTWnhm?=
 =?utf-8?Q?XYyQnzTm7MbOd?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 722cc348-c46e-4e8a-0ee3-08df5758afa7
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:30:55.1043
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR04MB9577


On 12/8/2026 1:27 PM, Tan Chi wrote:
> The CSR restore fast path uses last_exit_cpu, which tracks the
> last guest exit rather than the last CSR restore.
>
> Consider the following sequence:
>
> 1. A VCPU exits the guest on CPU0.
> 2. Userspace modifies a CSR via KVM_SET_ONE_REG.
> 3. The VCPU is loaded on CPU1, restoring CSRs and clearing
>     csr_dirty, but returns before guest entry due to a pending signal.
> 4. The VCPU is reloaded on CPU0 with no other VCPU loaded on CPU0
>     in between.
>
> Since last_exit_cpu still points to CPU0 and csr_dirty is clear,
> CSR restoration is incorrectly skipped. The stale CSR values
> are then saved back to the VCPU context, losing the userspace
> update.
>
> Track the last CSR restore CPU separately using last_csr_cpu
> and invalidate it on VCPU reset. Mark CSRs dirty when initializing
> the VCPU configuration, since KVM_PRE_FAULT_MEMORY may load
> the VCPU before its first KVM_RUN.
>
> Tested on QEMU TCG with two harts. Without this fix, both the
> guest and KVM_GET_ONE_REG observe the stale VSSCRATCH value
> (0x100) instead of the value set by userspace (0x200).
> With this fix, both observe the expected value (0x200).
>
> Fixes: 1323a5cfe52c ("KVM: riscv: Skip CSR restore if VCPU is reloaded on the same core")
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
> Changes in v2:
> - Mark CSRs dirty in kvm_riscv_vcpu_config_ran_once() to ensure
>    config CSRs are restored when userspace calls KVM_PRE_FAULT_MEMORY
>    before the first KVM_RUN (Sashiko).
>
>   arch/riscv/include/asm/kvm_host.h | 3 +++
>   arch/riscv/kvm/vcpu.c             | 6 +++++-
>   arch/riscv/kvm/vcpu_config.c      | 2 ++
>   3 files changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
> index bdce08ca4b1..521157a8eb5 100644
> --- a/arch/riscv/include/asm/kvm_host.h
> +++ b/arch/riscv/include/asm/kvm_host.h
> @@ -184,6 +184,9 @@ struct kvm_vcpu_arch {
>   	/* Last Host CPU on which Guest VCPU exited */
>   	int last_exit_cpu;
>   
> +	/* Last Host CPU on which Guest CSRs were restored */
> +	int last_csr_cpu;
> +
>   	/* ISA feature bits (similar to MISA) */
>   	DECLARE_BITMAP(isa, RISCV_ISA_EXT_MAX);
>   
> diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
> index 1fe48918f52..def627cfdf2 100644
> --- a/arch/riscv/kvm/vcpu.c
> +++ b/arch/riscv/kvm/vcpu.c
> @@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
>   
>   	vcpu->arch.last_exit_cpu = -1;
>   
> +	vcpu->arch.last_csr_cpu = -1;
> +
>   	cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
>   
>   	kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
> @@ -601,7 +603,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
>   	 */
>   	if (vcpu != __this_cpu_read(kvm_former_vcpu))
>   		__this_cpu_write(kvm_former_vcpu, vcpu);
> -	else if (vcpu->arch.last_exit_cpu == cpu && !vcpu->arch.csr_dirty)
> +	else if (vcpu->arch.last_csr_cpu == cpu && !vcpu->arch.csr_dirty)
>   		goto csr_restore_done;
>   
>   	vcpu->arch.csr_dirty = false;
> @@ -640,6 +642,8 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
>   
>   	kvm_riscv_vcpu_aia_load(vcpu, cpu);
>   
> +	vcpu->arch.last_csr_cpu = cpu;
> +
>   csr_restore_done:
>   	kvm_riscv_vcpu_timer_restore(vcpu);
>   
> diff --git a/arch/riscv/kvm/vcpu_config.c b/arch/riscv/kvm/vcpu_config.c
> index 9b8e4f1f12f..cad430da0de 100644
> --- a/arch/riscv/kvm/vcpu_config.c
> +++ b/arch/riscv/kvm/vcpu_config.c
> @@ -71,6 +71,8 @@ void kvm_riscv_vcpu_config_ran_once(struct kvm_vcpu *vcpu)
>   		cfg->hedeleg &= ~BIT(EXC_BREAKPOINT);
>   
>   	kvm_riscv_vcpu_sbi_validate(vcpu);
> +
> +	vcpu->arch.csr_dirty = true;
>   }
>   
>   void kvm_riscv_vcpu_config_load(struct kvm_vcpu *vcpu)
>
> base-commit: ffdc855900a894034a63a46d699e0326dea3c991
