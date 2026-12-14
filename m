Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246418;
	b=1MAqiCmZ3PtJF+8ncMmGn5LJE0Td3gszYNf0lFwI3k6q5LxMySvmJRi1l6vuhbIRaDem
	 C2HFNe26+uEvWF9xv6z7jJLlphBvMky+OiuTzkVXlNPbj3NUmSH1q6hzQidWsgITqrIsM
	 PtZS1mpexozgtVUCdyM0T2qEla8l2U/EoEwApoWhwhxDjNBOYBHLwVp7gobGqBh6tCX0H
	 lsE7WrRgy+/+Rs5Q3+WIIaFqkRDHkXGWZ9bJviPIA/jKWQQgJvbxgkAmI3uq5GFccdxiQ
	 X0gNeIBg4Y1v/zCCnKZqELy+jWEAh6/CyQDiWmT2Gz8LbtYKQ2NkX7MXXyPSisSFEqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246418;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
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
	bh=VL96elgiYXQXP9JWWm2bfaCUqD73AClCkzdtzwJZRUg=;
	b=wnIzRiTpHMEJMvnsZC87bZSjn2jmMyzITOU2EXkJOBFedUUEof+luCi1Mu8vCNb0KE/P
	 VraevgGW3RSNRdbkImWkKQH7Gi8Tv/X+3OP7Rht+brsywy2PeRGzcubHJJpaOJN0JaaH5
	 eTbB/Rcr6U5j0cahFgVViks1r5ULDAsbHOZHdAxche7B7g192z9iIdMK3zl+TFcEm/Ewy
	 5rK9aKno+JjrlzUOebRpMO0tlFPa2JJy4rIC9mSPk+V26V0MayCWz57bwPNyIkgcNEKAb
	 07PX7qLVsGEdNF7Es7NBP3678a+/brfuPhEQo+igV3m+IHzvFaQapR2LonWhptp48uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=BzP4UVTR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.49
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012049.outbound.protection.outlook.com [52.103.66.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2BC606A31D;
	Mon, 14 Dec 2026 11:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=BzP4UVTR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hxolhpyiyiOJEGemWMmmtZ/vDhcSWTV3NwnZbpEUL84d4KI8Zf9F05muC1RUt03uU23Wuu6/LFVXbjjzj1KWTNwsuoaRldf18iC3pWODeEM9fQRfxbHAO7lyO657FEV6kOd44KAbJ6TaJy8+7NXPKdELZQB+1nTG5yaWHlePxXHzgqkaOv0b3LLwbOAtlPj1BPU5vIDdgH9Q1/i4GcOapxGHte0RhiI9mzNnuWikBSOASGQnaBv3dCfqcxvknggnNZdKa7wFlg2L2E0ut+YUjsKKBtL0b4bL52mEtOzP9mPq2n0fODmdwbF1UmjuLoyFVL9vpVgf55OG6hwpZvxh2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VL96elgiYXQXP9JWWm2bfaCUqD73AClCkzdtzwJZRUg=;
 b=J6S2/BQTjLwHo7czrm5csqvyqmtQVd+ULikMe1aHWrPrhAH9/6x27VSHphjtwhd+tL0+AisEVEAlE1pO9VIU/x7M5ijQbNIgaOx8DIK4jIxLCb2ylDQy0r2+H6BS2ResSOsu1fyA2hGVG/X/i833Jj9Gep+pC3qw8G4QxvYLmGgANNd+o6LBksb1YX4RSvTiPWH5H1LC0V4WGVy8fMTjnHkSs3KoxdklVG/4iXQfCVbYvwk99D6/wsdCzey/1g88D3Z0vEWJ9HDoU71Eng+tja6ck55WXTTX6r5AJqfGu/fFXR/3GGNxXLKDunLuL0SkiYiRRJ0H25H7LsqaQZxbTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VL96elgiYXQXP9JWWm2bfaCUqD73AClCkzdtzwJZRUg=;
 b=BzP4UVTRsv5qmptb6+iFWxnxezRrpWrIlXxv9ZA78y76WYSM50hlejEcECm18KBp0fqivKUVrWULh+8SlAKqrrDP9a+CV9JyJeUox79f0zC3jZLaUQHBxy2QMxUEpJ8gwVMwvhj8VkTuaV4QxvCZYNLOD8bP3YhuIOWghONTO1In0/XCNVtt426GmMfuZTMLeWXL2uEXADeWwvo/CO2cGclRVFVHvNI/xiPjiHwo3a9nTjwpdTNJk25DsVr37nYUqLqZqZHyfgfH1NOkXUPE70gcBqSJXbNR+hsMid5dposDKTyrcB1CkTtPNC98dn2AvJ/nBuxiAu+5L+p5zAgbrA==
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 (2603:1096:990:49::9) by TY0PR0101MB4564.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Mon, 14 Dec 2026 11:06:53 +0000
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45]) by JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:06:52 +0000
Message-ID:
 <JH0PR01MB57796A36C04BC1F73AF19B50DC502@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Date: Mon, 14 Dec 2026 19:06:45 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: x86: Refresh PML state before a vCPU's first guest
 entry
To: "Nikunj A. Dadhania" <nikunj@amd.com>, seanjc@google.com,
 pbonzini@redhat.com
Cc: kai.huang@intel.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <JH0PR01MB57796475E45B52C2D05F4314DC552@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
 <16c64429-d13b-4a0f-8a1e-3c2238d6862e@amd.com>
Content-Language: en-US
From: Wei Wang <wei.w.wang@hotmail.com>
In-Reply-To: <16c64429-d13b-4a0f-8a1e-3c2238d6862e@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0064.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::19) To JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 (2603:1096:990:49::9)
X-Microsoft-Original-Message-ID:
 <4525fc28-1ee2-4097-bfa6-f51942a02308@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: JH0PR01MB5779:EE_|TY0PR0101MB4564:EE_
X-MS-PublicTrafficType: Email
client-request-id: 58c86bc9-b564-47ef-893c-5215ce38ac43
request-id: d5955b1e-43f5-4674-9812-08df59d25aa9
X-MS-Office365-Filtering-Correlation-Id: d5955b1e-43f5-4674-9812-08df59d25aa9
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|55001999006|19101099003|25010399006|8060799015|19110799012|37011999003|15080799012|23021999003|6090799003|41001999006|12121999013|5072599009|12091999003|40105399003|10035399007|1602099012|3412199025|440099028|4302099013;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?d216ak51K2lMRFhNaEtkSmxPaHJTdjVzWE1rY3pxUVpiMldSZGZ0YkVpRGVD?=
 =?utf-8?B?c3JZWUE4dGh2N0dnb1dmWXlNQlVjUWFWMVpXZTdveFp1cTFWclR1N1pHOERs?=
 =?utf-8?B?azFFR0hUaE1QRU1uVzlDeUsxMmEvRklqKzhRdUd2Y1piUnYvSDFZM3VHYmRY?=
 =?utf-8?B?aHpOOG9iSFhnckJzRktXV3BQSThxSGxSNnBWNHFGbFBSYTBBNFFZbHRNbXZC?=
 =?utf-8?B?MitGNVpiejZ0K2hqZ1hZampNMytMVWRObHo5M2o5TkJKVUs0TUxHeFIwNlla?=
 =?utf-8?B?WitJYk5LUWxERnZ1OWd2a2Vzb3I4dFdRTGRDU25XMnhiQjhjT1EvWE9EK3ps?=
 =?utf-8?B?NXJmYkNMdVJMa2NzMVFBZjlVK200M1VkemJmZkNhWXBCMzQ0TkRUNVJaaUdk?=
 =?utf-8?B?ajZsNkVLTldjZnREUitzY00yNHl1UGJQaW5BMXJac0llV24rZ21IMWlSZzFh?=
 =?utf-8?B?QnEvUGRFWTdMVC9oZzdvajRvZGczbkJhejZaMVROQ2l4OCtPa3pORTMwQ3Vy?=
 =?utf-8?B?RTJTRm1tTHQzV3JQekRENkVhNXpJTHZlMzhwc0dvMGVQNktBRkhjdTlqUkJI?=
 =?utf-8?B?eUJabXY4TlNKb0FWbXg5enl5bTh6bEVWK0ZwVW0rdmkrNG5mWGZlcGU3d0Nu?=
 =?utf-8?B?NXhhSkZKRHlTY0tJb3RLQ2x6di9BUnVTOFlDQjV1Z0syakFRYjNNYWhNSWQ4?=
 =?utf-8?B?SDhHUnFQLzAvMnhIVWlFWmxkU083R3dhcjJvdUs2TU5BMko3SUJIc2V2NlVm?=
 =?utf-8?B?NDdkMllYeitQSHd5WlBjTFduOWlKVU1HMzVaNkt4b1FIWjRHM0VsenhWVTJ5?=
 =?utf-8?B?RE5DWldoSlY3K3g2WDArM0pVcWllVlZXTjdkY2VzNWo2dEw1aHp1LyszSTY1?=
 =?utf-8?B?d1lJYlhTQ0FPejF6eWFwWnFGSHhINGpTeHphajRUL1ROSndLNjhFMk55V0lJ?=
 =?utf-8?B?WWZ5R3VCYVRpMnJpTjFQV1I0SWNWNm9DL2pkV05idEliUjcvNHhvSm1zeko5?=
 =?utf-8?B?MkVHbi8rN21YbXh3Q3BRTlpQaU9tcWUveTNTQ0MvUHhVV1M3THlQLzFyMG1K?=
 =?utf-8?B?eHorbjdiVW1nMFVSMG4wcldjSWQ5dkhKaFhxZmJtdUI2RjFLdGl1TUJ4VkNl?=
 =?utf-8?B?dG1XUi9OU1UxUEVMMmNRZzFTUE56Vk5BcHpVSjZTZDlWeFovd1psK0pYNWZu?=
 =?utf-8?B?UkdvbmNIOWtqMVhLbUlFeEdUS1QyekNRTXNpb0hPVGk5Y21kenBvUTZ3OXZi?=
 =?utf-8?B?QWRpQnRveUJBaUJOMWNHZitpS1pHVWwwbCtTcTh1ZEhhVUNVNTUzY2h4cnJU?=
 =?utf-8?B?NjhMd1JtMWpvL3N1eHcxZU96aC8zS3JvenhJK0NCL1lZOFppbmJzRno5cDBz?=
 =?utf-8?B?Z0orckRnSC93c09CM3ROVTROeERWT0Y1OHRYcmNDQUpjSk5pSzBpek9GOVpu?=
 =?utf-8?B?Z0NaNkVxSGRaSVI1b3JKNFZPQVhkODFZd0lZWEF5UURRVmcwMHVEMFdkTEhk?=
 =?utf-8?B?cGdHTTZOTzN1ZENwd1AxNUV3VStCUTlEVmgvL1IwRkx6dVkxSW9VSDJKVUxo?=
 =?utf-8?Q?QiSPUiDW3eF3lePBb3vG8emFc=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aTh4czUzVkZoK3h4d1FqZ3lHTUJTWGh2SjhLS2hlL2lrZzBTNkdybDYvSFZ0?=
 =?utf-8?B?ZHNsVTZEUUlCVi96bERzSDFvWkFZYnNKRmNhSWx4amtpUGZFYVhVYUZHNlpx?=
 =?utf-8?B?VXV5eExqeDcxNjJWUzhBdVI4UTJuekRLRkc1T3BsbG9PUDNMR3JNV0hpck9q?=
 =?utf-8?B?ZS9qV2NyUHBlcktUNHMrZHNVRHBXK3pRYVA3Z0NpL0NxQ1IzRnFkeWNYNlkx?=
 =?utf-8?B?VzhKSk5lM05YTkFQTGxCME43UUJ0emhzV2MwWUY3WGo4R05oOWhjYUN6dmQz?=
 =?utf-8?B?TmpUbU0xT1RnUkoyWGdpbHZqenF0OVFUSVVrT0dzdTRHdXgvd29HMEFyT0Vk?=
 =?utf-8?B?dmNJMlZHd2FRTnRSMG4xcEhpYStVTTBZcTdxVG9xNEhoQjlxaTFPa1JLOFRh?=
 =?utf-8?B?bm5mTjVLa0kwUFh6cUovKytwL0VDQ3JPMmlaTTJERU9VazNvM2g2V2w4ckEz?=
 =?utf-8?B?NlFhbTJEbkVWVjVtR3dxank4d010b3UyNGRHZ3lIaWZqMDE0dzVUWWlJREFj?=
 =?utf-8?B?azRwakZVR0lic05ORENBTXBBU2xGSk90SUszSmdFeEdlNnMyNlFhcEhSd1JM?=
 =?utf-8?B?TUIxcElxWWxEUktNeDRrUTh5VEMwOCtNSzYvK1RpVkxCT1lUNVVZeHc3cmpq?=
 =?utf-8?B?N0NYZnNsRmhubXdKcjNPWnR5L0hSTWROSmVzYVBaRCt3THF3Z1FEVjd1ZEpO?=
 =?utf-8?B?Y0VhQVBnVXNvak93K2lFakRXMS9jcG81UnJUckRXWmVQdllWeE5xVFUrLzV6?=
 =?utf-8?B?RS81Vko5WUJmWndLWlE2SUxka2lFc2lOaWl4cnNCMm9QbXZwdEh6emtzK25Y?=
 =?utf-8?B?Q3kwMGNhaDMxbnFrdDYrYllBQWVEUG12TkxPVzNzYmFWR29SbmFFZEhJNEwv?=
 =?utf-8?B?M3BxWTdmdzEyeGdsUVZJVTdubTV1NUUxWHRGNzZLRUczRC9lZ3VPc3hwSG1l?=
 =?utf-8?B?WlI4QVUzQUgxR1ZDMk5NUzVrWUxkWFJqRElVN1pmbmhYNFRCa3VaK1liMmlk?=
 =?utf-8?B?TnBSVWswWkx4VkErNjFicjBJVVVVV0g5dkFZMjc0TldNS1ZXWCtHZUFZbUd5?=
 =?utf-8?B?TGZiblJSWG1HSEdFWWR6ZWZkTmQ2a1prdkpFQjhYM2FNdUx0ZkUwblh4Rks4?=
 =?utf-8?B?V2Z2RVp2YStDaDh0TmplYTFndFp0djZ4dEp5MFJkK2NDTEt0MlF6S1lVOVV5?=
 =?utf-8?B?clFRakNwMmJRS2JvcXVVQUwzUDZqN0h2WXVsUUpPTy9vZ1hvSTFkTEdSZzBM?=
 =?utf-8?B?STlJRjh4aGJRdkQvVllwZmQvaWdJZnFHN212RzVxTlJHci9tOSs4M2FjY054?=
 =?utf-8?B?aitWTWhmVG9SZ2VqdWhudHl3a1V0elNhQjE0UWx3VkR1QUJSMW5IQksraXMx?=
 =?utf-8?B?ZXFpWWt6TGUwYWJ3RFlGRjRQSTc1clBoMkthOENGNXMydEJkU0p1ay95ODZy?=
 =?utf-8?B?Um1Vb2p0NFlUdU45ZFZjTGF1SlZpV1ZkaXNJQ0RWNURhRGlmRXdnYXZHT0ox?=
 =?utf-8?B?WTRXL2t6Z2VHa0NOdDVXcHVwTTNZYndtVHNCcWVCQlNZdVZiTWFFTHhIYkpa?=
 =?utf-8?B?a3N0dXNNaVV0N3BJTFpOajFibFg4ck1qL0tvZDhCRitvSHFWa2FzbVJZampy?=
 =?utf-8?B?WE5QWTNUYUNCa1ZiYnlWZFIwUERwTTVUaTB1Z2NHWm9LUmVtMTZjWXRaL3ZN?=
 =?utf-8?B?a1kwc3FHQ1pPRm9mS1k1WkEyK1lEdkhHNmNuTDMwNmxSeUI1U2ltek5SOTZl?=
 =?utf-8?B?OURSMFZkZmhtajBDS0tacm4xbkxmcm5laHZyVlh5Yk95dnRkMmdzY1B4WTd5?=
 =?utf-8?B?TFg4T1lreTFBZWRJeDJnS2FoNkhxdHlYNCtramQrVWg0OFl4QU84blZmMzBX?=
 =?utf-8?B?WVhCc1pHNC93dDlKdW9YM0lzTy84ajY4SnFEWjlUVzVwU09wdEV2N1Y5UEJF?=
 =?utf-8?Q?4W5WPtB0OvhmDM6/8GB8gsx5dettZLac?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d5955b1e-43f5-4674-9812-08df59d25aa9
X-MS-Exchange-CrossTenant-AuthSource: JH0PR01MB5779.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:06:52.0553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR0101MB4564

On 2026/12/14 15:31, Nikunj A. Dadhania wrote:
> Hi Wei,
> 
> On 12/9/2026 8:47 PM, Wei Wang wrote:
>>
>> Queue KVM_REQ_UPDATE_CPU_DIRTY_LOGGING in kvm_arch_vcpu_create() when the
>> VM supports hardware dirty logging. Before the first guest entry, the new
>> vCPU reads the dirty-logged memslot count and configures Page Modification
>> Logging (PML) accordingly.
> 
> How about leading with the failure paragraph? That way the patch's purpose
> is clear before the fix is described.

I considered that, but the KVM x86 maintainer guide asks for the change
first, then the background [1]:
"
lead with a short blurb on the actual changes, and then follow up with the
context and background. Note! This order directly conflicts with the tip
tree’s preferred approach! Please follow the tip tree’s preferred style when
sending patches that primarily target arch/x86 code that is _NOT_ KVM code.
"

I agree the purpose should be clear up front, though. How about adding
the reason to the opening paragraph instead:

Queue KVM_REQ_UPDATE_CPU_DIRTY_LOGGING when creating a vCPU in a VM that
supports hardware dirty logging, so the vCPU configures PML from the
current dirty-logged memslot count before its first guest entry.
Otherwise, a vCPU created after dirty logging is enabled can run with PML
disabled, and userspace can miss dirty pages.

[1] https://docs.kernel.org/process/maintainer-kvm-x86.html#changelog

>> A newly created vCPU can run with PML disabled while KVM relies on PML to
>> track guest writes. When KVM re-arms a writable SPTE by clearing its Dirty
>> bit, the next write through that SPTE sets the bit again. If PML is
>> disabled on the vCPU that performs the write, the CPU records no PML entry
>> and userspace can miss the page in the next dirty log.
>>
>> KVM sends KVM_REQ_UPDATE_CPU_DIRTY_LOGGING to online vCPUs when the first
>> memslot becomes dirty-logged or the last one stops being dirty-logged. A
>> vCPU that comes online after that walk misses the request.
>>
>>   - SVM creates vCPUs with PML disabled. If userspace registers a
>>     dirty-logged memslot before creating its vCPUs, they start with PML
>>     disabled even though dirty logging is already active, and stay that
>>     way until dirty logging is turned off. Firecracker uses this ordering
>>     when dirty page tracking is enabled.
>>
>>   - VMX enables PML when creating a vCPU if a memslot is dirty-logged,
>>     see vmx_secondary_exec_control(). PML can still be left disabled if
>>     the first memslot becomes dirty-logged after that check, and the walk
>>     finishes before the vCPU comes online.
>>
>> Use smp_mb() to order the update of nr_memslots_dirty_logging before the
>> walk reads online_vcpus. On the vCPU side, kvm_check_request() clears the
>> initial request bit and executes smp_mb__after_atomic(). This orders the
>> increment of online_vcpus before the handler reads
>> nr_memslots_dirty_logging. Either the walk finds the new vCPU and queues
>> an update, or the initial request handler sees the updated memslot count.
> 
> Shorten this:
> 
>   Add an smp_mb() in kvm_mmu_update_cpu_dirty_logging() to order the update
>   of nr_memslots_dirty_logging before the walk of online_vcpus.  This pairs
>   with the full barrier in kvm_check_request(), so either the walk finds the
>   vCPU or the vCPU reads the updated count.

Yeah, this seems easier to read, thanks.

> 
>>
>> Fixes: a85863c2ec55 ("KVM: VMX: Dynamically enable/disable PML based on memslot dirty logging")
>> Fixes: 0d7fbc059f33 ("KVM: SVM: Add Page modification logging support")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Wei Wang <wei.w.wang@hotmail.com>
>> ---
>>   arch/x86/kvm/x86.c | 23 ++++++++++++++++++++++-
>>   1 file changed, 22 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
>> index 81caa3b32fb4..5a4c1ae29107 100644
>> --- a/arch/x86/kvm/x86.c
>> +++ b/arch/x86/kvm/x86.c
>> @@ -9504,6 +9504,16 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
>>          kvm_vcpu_reset(vcpu, false);
>>          kvm_init_mmu(vcpu);
>>          vcpu_put(vcpu);
>> +
>> +       /*
>> +        * kvm_mmu_update_cpu_dirty_logging() only updates hardware dirty
>> +        * logging, e.g. PML, in online vCPUs, and this vCPU isn't online yet.
>> +        * Have it pick up the current state when it handles the request, i.e.
>> +        * before it first enters the guest, which is after it comes online.
>> +        */
> 
> Would this read more easily?
> 
>      /*
>       * kvm_mmu_update_cpu_dirty_logging() updates PML only in online vCPUs,
>       * and this vCPU is not online yet.  Handle the request before the first
>       * guest entry, which reads the current memslot count.
>       */

"which" here seems to refer to the guest entry, as if the guest entry reads the
count. Also, "Handle the request" reads as if this code handles it, but it only
queues it.

How about:
	/*
	 * kvm_mmu_update_cpu_dirty_logging() updates PML only in online
	 * vCPUs, and this vCPU isn't online yet. Queue a request so the
	 * vCPU reads nr_memslots_dirty_logging after coming online and
	 * before the first guest entry.
	 */

>> +       if (vcpu->kvm->arch.cpu_dirty_log_size)
>> +               kvm_make_request(KVM_REQ_UPDATE_CPU_DIRTY_LOGGING, vcpu);
>> +
>>          return 0;
>>
>>   free_guest_fpu:
>> @@ -10318,8 +10328,19 @@ static void kvm_mmu_update_cpu_dirty_logging(struct kvm *kvm, bool enable)
>>                  return;
>>
>>          nr_slots = atomic_read(&kvm->nr_memslots_dirty_logging);
>> -       if ((enable && nr_slots == 1) || !nr_slots)
>> +       if ((enable && nr_slots == 1) || !nr_slots) {
>> +               /*
>> +                * Only online vCPUs are sent the request, a vCPU that isn't
>> +                * online yet handles the one it was created with, see
>> +                * kvm_arch_vcpu_create(). Order the update of
>> +                * nr_memslots_dirty_logging before the walk of the online
>> +                * vCPUs, paired with the full barrier in kvm_check_request():
>> +                * either the walk finds the vCPU, or the vCPU sees the new
>> +                * count when it handles its request.
>> +                */
> 
> 
> I think this could be shorter. How about:
> 
> 	/*
> 	 * Order the update of nr_memslots_dirty_logging before the
> 	 * walk of online_vcpus.  This pairs with the full barrier in
> 	 * kvm_check_request().  Either the walk finds the new vCPU, or
> 	 * the new vCPU reads the updated count when it handles
> 	 * KVM_REQ_UPDATE_CPU_DIRTY_LOGGING.


Yeah, this seems clearer. I'd still add a pointer to kvm_arch_vcpu_create(),
since that's where the new vCPU's request comes from.


> 	 */
> 
> Regards,
> Nikunj
> 
>> +               smp_mb();
>>                  kvm_make_all_cpus_request(kvm, KVM_REQ_UPDATE_CPU_DIRTY_LOGGING);
>> +       }
>>   }
>>
>>   static void kvm_mmu_slot_apply_flags(struct kvm *kvm,
>>
>> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
>> --
>> 2.51.0
>>

