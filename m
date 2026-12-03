Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323416;
	b=cXE6N/4vsyMa129kLblK0LSwCXPKj5cGnzzxoW94Xu00JneJaS7MeWqlR0bFnDHIdgBW
	 ytny2TFp9EKWFrTNoZzF4Hmuz8ATR4XDxLADdSukrlL3diWuxsgeNrLaE+vAIxo0LZcMM
	 dHXaMHZDOIyirXupO7Nj2xJ7qMsphV+3zM7Z4ZRv82+duv18NO775mQKu0mLvPmjTXDwa
	 DUBYvC4wDx+Qii5Mrq/4L4fEK8FtF+llWADjEPhVJzsAAkt8W6L0avq7j3cUcWuJhSBZR
	 rBJk+WiiU7MSJn/5QrjHfM9YvSIlNZ5p3OdazThablY4Bvadj+4lV+V2pzJhUkJedmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323416;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=qDBUSUzTC66dKaM6xus0VhLeMUqjazBu4/Tau+coXGs=;
	b=vT0McNVSqfOG+8o2Xy/vH1C7oPiIYQbxJ9VUmMZsUEXXOnpZjFan6wveVy6ivV4QxD1s
	 XTL25LWURrFGOJBcxH9NY7UDhMK87O7DQe/akYEOgmA7tbYdYi7B9nuNhaQ9+P8gWUF1V
	 wnvl3AFOJFWXn9lYiZ916jq21zhUIA/X4v3qPC8N/DiDp6wg0uwdIVNZZh/e5KcSt89eb
	 JytVb0VA2v3XuI8/XFtwtsAUkHH8DPrkxmmB9N66Cps7hkQ46eTBhz65LLNHhoCJ9Ow67
	 5tH5PU/3qjvPBHXHQxMmc0Gq0D53rHLxuxYAAZvbYQy0VcVD5lQjD0rxQao9yb3vLeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=l7FnL1pY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.8
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011008.outbound.protection.outlook.com [52.103.66.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB01606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 18:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=l7FnL1pY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wCrYXgwtC7DlkG+kdNOOy5gsT/MhrdjQNtr3ouXnH6otgeRSjaQJCTIZBlbbaskh8L55Q5++Wdb2wQXYB+pJ007L9nEVYq9FwB7oMDXcvuj/x3Jj/kWq+anu5pyq8eA53aBQKIJ/zPXbYmhkCPCHWF3JcAaeXzZ+4XnE/9gjZpgnH4UPXZ5v4IPCbNYQ+czIopwhVRjAGoAGLBpQMmaUpjDexwT2RzJIuu7YnnV3Y/1UZUuERoCBqmriC0lzTVfRLIRk+jHEaULMo+GtKo1IhMxlDXQ65awiepd2ysNFpTpxciOAMl/UQznw2XXdalRbovwVds3AgG0gjoPBP6B0IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qDBUSUzTC66dKaM6xus0VhLeMUqjazBu4/Tau+coXGs=;
 b=d8clEttKO6K2F0GLpn2cT2lwKb1IY9nwf0phcGgTdv1N6nVoluJGVSrQiVTgSxBOZhpyMB5/1E2+MclNu1mfvGj8JeAqDRgAqXZhayR7PpJ+fzsfxQpnWSh1GAQIkTwhdbmLI2u6jcMwySIptMFexC+S1oTsh8aJf/E20ojl92sdFB//ACjAnfgUMK4D0v2Y7ZMAkAJBbHZ93y/nn0EJQ+Q2Yvy/twmRMGDkQMJtzwkT6PmekatPYK8JdwkMxnuij9m8KDNWxbUJwY1nJoUPCQ835ZrDv049lgM3sJgAah+eKHqkK2GmNe5gIs13F33+BL8Ony0V8JNqk/IuofJ7Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qDBUSUzTC66dKaM6xus0VhLeMUqjazBu4/Tau+coXGs=;
 b=l7FnL1pYPSntMNrCVecLl7DxtHxOOnL/IPB75ruUjdeFb5WpIuI5lSPjj45S46kG08cOHr8XGsMG7CX4rPrk39xUDkMiODeXm8dBOMbAzQuRzeGAc4HqUbG9LEGjOmGhAvIxX9KDx2UTfm2yP4cntMVmVArnds01kbaagTLIQF0fifvUlMxlc55LTypXLsFsLLKa0wV3yuXe2qm+DCN+OHDCSF065acp5EnAgTogM7CAibvowPwaAClNT+WaiC+4Tm87Yd+Hxu5Tfi1gNyS743p+zX1czHpW/8byVgIXeftIAPbbJZ8DlAXDc9KRJuR472Yh/qBqE/a3TghVrmmDbg==
Received: from TYWPR01MB10258.jpnprd01.prod.outlook.com (2603:1096:400:1d5::9)
 by OS9PR01MB18160.jpnprd01.prod.outlook.com (2603:1096:604:4a9::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 18:43:31 +0000
Received: from TYWPR01MB10258.jpnprd01.prod.outlook.com
 ([fe80::c9dd:461:aed9:cdc7]) by TYWPR01MB10258.jpnprd01.prod.outlook.com
 ([fe80::c9dd:461:aed9:cdc7%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:43:31 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH]_KVM:_x86/mmu:_Prevent_hugepage_recover?=
	=?us-ascii?Q?y_on_non-guest=5Fmemfd_private_GFNs?=
Message-ID:
 <TYWPR01MB10258A02819EEA22FFCBA1DE9E74B2@TYWPR01MB10258.jpnprd01.prod.outlook.com>
To: "Sean Christopherson" <seanjc@google.com>
Cc: "Ackerley Tng" <ackerleytng@google.com>, 
	"Paolo Bonzini" <pbonzini@redhat.com>, "Fuad Tabba" <fuad.tabba@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, <kvm@vger.kernel.org>
In-Reply-To: <axGtcHcmMbT1EXdD@seanjc-mac.roam.internal>
References: <axGtcHcmMbT1EXdD@seanjc-mac.roam.internal>
Date: Thu, 3 Dec 2026 18:43:25 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0012.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::17) To TYWPR01MB10258.jpnprd01.prod.outlook.com
 (2603:1096:400:1d5::9)
X-Microsoft-Original-Message-ID:
 <cc47d97b-d73a-492a-a015-8e8234bf7a7c@milk.local>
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYWPR01MB10258:EE_|OS9PR01MB18160:EE_
X-MS-Office365-Filtering-Correlation-Id: edd93976-6650-4de7-8d52-08df516d53aa
X-MS-Exchange-SLBlob-MailProps:
	zZTkHIKWWP9ynys4vMVANsqrUe+CJJVrgZYD4gjpMzUtMd2JQDJJxgDWDz4gE8q12Nf32TKd6XYRy9mI9eF5HAndwGdId3z2POC1Ifuyd7tmPcMthY6HJMh9t7wzzCaRaCQxk7vYh5ZKzTKDKOzpBn1u7J8H1F6ZyLmQ6Y3cNTr6dlUFGPqpkepZi8cJjAhxi16sPytEtd8BCsQC/FlSBB9YVYgSxKzXw7noOPe+/hnGtej8CCn2Rf0MBVGJIH+i4Y2VK0jdblwYy/jqG1UJi/jMDXKFZ83/qZ6Pl7Hib2jSgymtogRTM3cNBotcD3sn766N+gcJAYKjCbG1ALWHkF+4Lvz8yBRQbQxL393ZbMxHJYbHeWW4xh9amVD5c/Howm2ODynN3oHnx8pmddYbL6BtgoVm4F3qT1wyo/OI8pqpBSWWAOIjiQ5lqMCGUdmumDrgIwDD/cq7KdEKWYtsr++fKX+r10kV6TMZhaB42tmKeopnhW2bUrT4wRkXCC9W6G3Xm5KfIQs4s0Z3nYQ/5DoT/guE0W1TaNm4RAvN3/ppT30jTqw11U4iDjllvVxtTb0vpJuLp2Cj0nQJrhml06I0tDPzUVQJuNzMmfkAR1C+/ZRBH+MLULHddh4HnZ7iHEkSTHdqoXyylbYyxsUnNcWqSU/hGFTWe9Tb3zRsToGRuSoDrlUdGw==
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|8060799015|25010399006|24021099003|55001999006|19110799012|23021999003|6090799003|15080799012|22091999003|25031999004|24121999003|5072599009|40105399003|56899033|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?UHYwa0dFV1c4dTNWYTJxbzRTWWtjVzMzZ0lHYUl5OXNzWnFwaFR0US83ZHRL?=
 =?utf-8?B?bWhCcC8wL0pGRGJxRDZJQnZOd2QwYUtmUU5kZSsvbklDcEc4TmM0SkZjcnpB?=
 =?utf-8?B?aXpaZWdXVTM1N1dJYmc2clh0UWRJWmszYkREN2VUR3dBa0lMV2F5RzhLWXFG?=
 =?utf-8?B?MWQreWV5aUZzNG0rbjBHN0lXVm5RNWRod3A1MTBUUzI4Y1JZcVVHa2h0OWVZ?=
 =?utf-8?B?bkQ2NDAwL0RkdGNkQW9YblZ0cnFnMkF4OUNhaXJpcldyL0tnK2Z3ZVl4aEFk?=
 =?utf-8?B?MkFjWFRzR2k0dUVnellJelMyY0F5QTduN3A4M2RBOVhtemprZGpHSnVIM3BJ?=
 =?utf-8?B?SWZwOWNKdXcyRjl5REZmZlF1R2wyb3NoYnlXZW1UaE9XTG50TlZGaytyczJZ?=
 =?utf-8?B?M3dTWE9wYTJ6QVJKcEM1Q0hWd2QvMU1lKzMyeGtTc094ZU05WWt3OW1xNjBh?=
 =?utf-8?B?elY2cDZSa1JXRGMvQk5PTUcwRkNxMVVFenNjRGp5Y3d6eUd4Y2ZHSjRFeEJn?=
 =?utf-8?B?ZGZseVZhTTFqTWZBR2hWdCtHbHlCREtianRtVWVhUVFjbSt1OFkxRkI3SUFa?=
 =?utf-8?B?a1RYbCt1Qld1MFZmQUJNVjZkUGZONVJ1Nm42aFBkMnNoL0hCbStQWVR3QzV4?=
 =?utf-8?B?eXZqcUNYMThvRHlzNXRYUTJEMTV6WnlNc0h0OHlGU1RTRkJqMCtMK2JBekRw?=
 =?utf-8?B?UDZUSjlrSjJFcWplNGtWWUJIZXVGTngwb0dBMzcvdmtNN3AyK2kxUFlyMkVG?=
 =?utf-8?B?cENkNEViMzFibHZCZjFtb0xmd3RHS1lNUGFEYzAyMnh6UmdtWEZXL0RBMDJl?=
 =?utf-8?B?bFJuMkNiNzdSNitXL0djY3h3V214SjBhOHd5eUdqZVkrV2JYS2pqQ0ZFWFZJ?=
 =?utf-8?B?ZVBoc2dFNmszbDVUOEllYVhINDBWZUZOdWhKM3VUWnBmMWZvNU5oNlFOcGRF?=
 =?utf-8?B?ZEdlMHk0N0xUOXdZME9GZkc2R0I2bTdkTkdqbDR0WEJzYUJWSEMrQlM4SVo0?=
 =?utf-8?B?bGl4ZUI4NVJVblRhdEZOUGYrblB0OWdZajltb2xrWEtUQ3NKUlZpUVErNFh2?=
 =?utf-8?B?aDViZnYydGFYWnF4b1kxSWd1aGRtVFdFdjFNOG5TcGQ4azN2YUFTdlFSdEZw?=
 =?utf-8?B?enVsbXFWK1R0WWQ4SStET2JtQk40R0R6bTh0UEtJSWlkZ1A2TVNHVWt1Y0V5?=
 =?utf-8?B?R0Y2NTRjNSs3UHdzQUlUaC9ON3h1UHF4R0RUWVczUE1nQ05JS2J2Y2hYeVAz?=
 =?utf-8?B?UFdwZUowelJOSkx3L05DMTF4QWwvVkErTlFYZEM0Tzd4d0ZTT2wyVnZkQk5x?=
 =?utf-8?B?U1FLUDhCUndNTTRjODFPRXlWM1Y2SHFlRnB0aWhIbGRlb3UvTTBtRkY0QzdU?=
 =?utf-8?B?TzFGRHhTc25TTi9uSTBFMGFqVktUYkhicUZGVDhZS3UweVBvVEthYktFb3Mx?=
 =?utf-8?B?U1F4M3JGcDdmckpKWXdFamdiUWZSdzBKazF6SndRPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cE9iL05aVUVTU3JQSGRZUldQQ1lmNFR5S2Nrc3doQ3FNYUt4bkswMEI4VVQ0?=
 =?utf-8?B?aWpFdUpyQlU3bDkxalVLbFpwb3ZtZldJS0VtWTZPVlVEck9rQVZJM3ZvUm1J?=
 =?utf-8?B?U2FwMVpWQ2gxL01sOEQyVlExUlU5VG8zaVRKMkpObU56dkUrT1o0eGNBMHA3?=
 =?utf-8?B?RUQ4NklJemhPanZGT1hadnFVcm1qRlpGWUE5T2NtZjdhaEQ2T3lmMVE1UWcw?=
 =?utf-8?B?cWNYTmhmYlVXVUVlejhhb1lMQTMwZGZFN0pFLzEva3V0S2VEcUNmTEs5TEZw?=
 =?utf-8?B?TU5sSTlaekc1VnFwY2NwdDZ0WDMvb2ZDZDJMOEZyT00xYy9yRGRNVG9YQzcw?=
 =?utf-8?B?Q0RtMUtyODdlWXFkTkdLcEN2djRhR1NTajJWMUl4TU1jNjU0Ymc0dTRKN2lv?=
 =?utf-8?B?ZlBWbG9ZcEg1OEFLZzI4em5WWVlpVmYvWGVjL0FGSC84a2JsZWpLTzJ6RWN0?=
 =?utf-8?B?RG1DQ3JMalNNUTJXUlM5eWhQY0pxMFcvTGhiUkpXdDRwV21GMGt2T1VBbVFN?=
 =?utf-8?B?bXJjWXpUakhZZEc3R0RhYXhLTzMzZjR6aUtlSjdETXJUQkxkbFkxcHNNOU40?=
 =?utf-8?B?TFBQbFM2Zytub0Z1KzNvbVBIcEN3em91TGU2a0gzSWFyc043cTJrUktlaGw2?=
 =?utf-8?B?STNOUmxaZDkySXVzWEJGY1ZPY0FLdWxRckM1WXRYcHN1b2dnVi9WZGdqYzF3?=
 =?utf-8?B?YVErQUFUV29rbGdTM2dCRlY3S2VmL2lPRmo1Qi8ySHQvdXVYWk5DY2JvREF0?=
 =?utf-8?B?RjBoVDFvbEQ4UTBrcmJLTzV6aXJWbUMyK3lNNUZwRkFvK0c4dHVyVGJjYzdV?=
 =?utf-8?B?b1lPYzNwdzlKSFE4WUZyWGVuU3ZxZ2JuSGxuTHFQeEVFdFFqZ3F0dXdQdFc5?=
 =?utf-8?B?aFNoWXg1ckZaTHdMOUw5NlI3TFZRbDNVVWFlSDRlTkdFNHdqMlFBd09IZis3?=
 =?utf-8?B?czdjVExwZ0lWbWVkSFBrSFRzMnFnNkd5dU0vZm1heG5USnJ0dk1scERVdXJC?=
 =?utf-8?B?Y2luc002dlJXOFVvQ09WRjl3UFN6aStuT1VCNVV0NTdPTy82dlNzRmluOXVL?=
 =?utf-8?B?YktMdzhDQlAzR3FIc09sajBMSHk3TnZsVi9nNzlWTzh6VWJIUkdNTmxhV2gv?=
 =?utf-8?B?ekVmZVNsU1l0djlZRUFwTmJoS1JQTlliczJPTUJlY3JPbG9lbklJR1lzS2ly?=
 =?utf-8?B?MlpPSTVSeW1hL2tUcm1pcVJBeVhIaDZITlYvdnZBR2sxZTZWZnozMDFYakpm?=
 =?utf-8?B?QWdYVHB6TGRTYjB3cmxoa2ZZYWN5SzhiVFVIaWtEblQzN004bEoweVdaK3V4?=
 =?utf-8?B?cWhFZ1RFR0F6ZkZ5N2Z3NlJrU3djRHFFa0hRbGFUaEJwdnNleUMySmFoVVJ5?=
 =?utf-8?B?N29rZFdhZU4wQS9sRGh5T3RpeEx0dGVwMXArZ0tnL2xQMFU4WDVvTCtwaThY?=
 =?utf-8?B?OUtNZVdod1JMT21WYk42ZDJ4amlKVUZOMjVHRHRxeDBmY1cwQ3F0WmRGaGFo?=
 =?utf-8?B?c3E3Qkh5TG9kUXl6eXRQb283WFpMZFZ5OHhORWdkdTdYTVdsakRXR1NNL1h1?=
 =?utf-8?B?S3ptR3JsTmRhZHJCL2Q1T0g2ZDBtK05WZWhUaG9QMXNIMThMcFlQV1pRZ0ph?=
 =?utf-8?B?YU9CYlRLM1R0aGR4RjZ3NmRiRnNqa2J6M0VTTkF0ZkRhWjRsSzB1ZFdqdWM3?=
 =?utf-8?B?TmlLMlJwTXJNL29pbjA2WnpGRWhSRWF3KzhVenpwUW9nODF0RW5sRTBiM1Fk?=
 =?utf-8?B?ck9VYkVjZlM3YUJNTGRzakc3eWpGUEFTL3d5bWNDaktkWHJqN1J2eUhLcHJL?=
 =?utf-8?B?eDhHMm54U1E2ZUp1UVpIaHR4bHNOYUg3b01wQ1RaeVE1TDBDRjZqck11VEdm?=
 =?utf-8?Q?5wAJH3I+pC+DE?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: edd93976-6650-4de7-8d52-08df516d53aa
X-MS-Exchange-CrossTenant-AuthSource: TYWPR01MB10258.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:43:31.1211
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18160

> I don't love the code

I don't love it either.

I've noticed quite a few places where we rely on scattered if/else checks t=
o implicitly figure out which memory backing we're dealing with. I keep get=
ting lost in that spaghetti myself. :(

Sometimes I wonder if we're missing an explicit memory backing abstraction,=
 and all these one-off checks are just a symptom of that.

