Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234256;
	b=RVQTj4QGBooNwH0Yt8xwx9wTzQUCGFQMQYxp5QthoGaENI7m9Ti6MabFxVI3XOhEg/j4
	 YAMonkVjzQqIMYkc2BipPkyb0E6VPusMHozSaANZP2+8ZqtWgPa+SMEQWkWXii3vDmXOb
	 4EQTTsDFLXDGAB+5PgVjubVdhcTS3rrPJkdoPylqM4Mbyl3i/Ljr8R5ABgBTNfPL34+et
	 5lv2SGLsid/KJZ0NnRu6c32QqAG2SvDUngDpWNmVZgKYlFpb1q6VDBhKwZb7rVViuR2Wr
	 tpIpYk8mVwL2r9VGqVeXsQ4stVoC+azdtTLpKUUfAA0YxtvCiX1PNL7RtOLGNGohqhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis;
	bh=rlN4Vw0F2VxV30v8J+3R0t06ZWMLxAwye/pI/4MLlRg=;
	b=jMdJxOkro1Z9XYJpbdFgGhAfAnNBvoiAS5JD2u/vXrQtJKvOPLIsiaTrpGdOtUWroVjG
	 tWWLSdA1Y7fiR0B+VW5R6tJc+zTpRZpJmBkHRA3dinL2PQQkErXMfiMPXSNt5T7m11ZI4
	 7WnueTzoooKwxJGZVQ10ocdE1S8YZDv0OuuCprjEt8qh0FCkB/dVVJLPwNmqvtRxtGjeq
	 xvrlJcmvxwZ69FBax7G8PWT8rTxak+jtet8fcmYmiJ+i4+OtuhuzQBvMFLoOZJCj1dx2t
	 krOVhG7OF1lPXru5po/F4DIsQOf9yxho+VYpsXSZTLokAcVBwqjgHiUv+iBgadusKbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2cWUwnH2;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Bqo8XJrR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB56A606A322;
	Wed,  2 Dec 2026 17:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB56A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2cWUwnH2;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Bqo8XJrR
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EtdsW3602923;
	Wed, 2 Dec 2026 17:57:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=rlN4Vw0F2VxV30v8J+3R0t06ZWMLxAwye/pI/4MLlRg=; b=
	2cWUwnH2fZ0v76R5gr43PmmQaDxcfCwUfBtPqhh5sM/cwS4u3FcF5LrekJ9ee4LQ
	/0oBWbLd4FWklu+YGuUHjHAv0Jo1UtVaZ1eRETD5QJDgYb8zxZbo9/Tf6VzqmEGR
	dVephzDzI75f12+v6aBFilssvNoFXc7/RBl4nGGOP0yAQjtbqWwBE4CFxk8kuyPt
	aojk3fCnJvtb6riy5O+2NKhr2dezzpl4JUdopGcPkFi7odEwaUoXx07CvPDYLKCa
	vqR5QPaajLQz14lDDvinvVMZgVcl4EpBgf+TSW8/G7o60oy2EZBvaWGWktIdkcPG
	uESbXTYKqzRRirvgjqB64w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4ja82ehbhs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 02 Dec 2026 17:57:19 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2HXsMH1971527;
	Wed, 2 Dec 2026 17:57:18 GMT
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011011.outbound.protection.outlook.com [52.101.52.11])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jaqckt673-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 02 Dec 2026 17:57:18 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LIa41fSZd5ZR7ga0LK6hPYj6Ql59lbV+Pw4/7LF10xlk6iIEyDTc7XCVUY4SjdWQpjOkOONTsJjmSIQrOYAsDH3fVVDTSOOi8EpBvVACnGIb4AQvnU8YjyuuN5iH5zHLvtrOTFsUw8SaaXKz3Yyl6h14IFyOxSUbflmVoUbpmVCazuebNnVatrrh1GZWj6YnjVQcgqn7943YjPmiHNS+/vqZI9c2tFU+Zo0LfjJKAE/5UE3ciSHf56svjQuZHS+LkKjrbuFPl+MauoA+fS7dNWQcuVzDx6RCJXCJ5GfGxslc9izdY+ww8xBol/0pB7l3g+K6F1QSqvSkh8pnA8EPug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rlN4Vw0F2VxV30v8J+3R0t06ZWMLxAwye/pI/4MLlRg=;
 b=PNxi+XCdEGwDdmY9AnHq6QQ1fggv7Kd2vBVXF/JIsaLbyItFfiTULYpnJ9B4GafE4P9FrUjWdB1DotbdXvpPt75scmMWK4gOznut3s3mYeBMtXIXd555K6B3+Chs3+wj7louDyL8E7DHGCZ6Cc4gwSCEBKC8gkpsd2QyeDzpSyN+0oaLm5eiPENFQai6dSmB/hhRo+ZfDEnjF0FMuTfZCo+bQJbp4NplAZ/0eN55o0F5B0Q5jLoaieypYnpJMpDxqfxz5Br7XykScN4t5tZjrl8AzLkD7kSLgNi4YBC76rVKQ0LchY2L0n8pDGQ8je6TYLNoxKGR9jM0YAuSHBH9iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rlN4Vw0F2VxV30v8J+3R0t06ZWMLxAwye/pI/4MLlRg=;
 b=Bqo8XJrRxaebeq8MbFNQuV4SiDnx4qMnNQ0AnB1x2mDVifqejDCAIpZJ0ij0hwRZf2dgY7sFjp7Y2jtQwCdTNuUNNhkycmSJGRAfONzFDB3FI6SNgeESORYvMaOvAOfpZlykaHslBGtYtguAP1zPMksDCaKDyCyBkB0VqB/+j2w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5380.namprd10.prod.outlook.com (2603:10b6:208:333::14)
 by DS0PR10MB6752.namprd10.prod.outlook.com (2603:10b6:8:13a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:57:16 +0000
Received: from BLAPR10MB5380.namprd10.prod.outlook.com
 ([fe80::a93f:a5f1:22ab:bd68]) by BLAPR10MB5380.namprd10.prod.outlook.com
 ([fe80::a93f:a5f1:22ab:bd68%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 17:57:15 +0000
Message-ID: <10bdd527-10b0-47c8-be72-fdf8ec78d99d@oracle.com>
Date: Wed, 2 Dec 2026 17:57:12 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/7] KVM: selftests: Test the SNP APIC-ID-list GHCB
 request
To: =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
        Paolo Bonzini <pbonzini@redhat.com>,
        Sean Christopherson <seanjc@google.com>
Cc: Michael Roth <michael.roth@amd.com>,
        Vishal Annapurve <vannapurve@google.com>,
        Ninad Naik
 <ninadnaik07@gmail.com>,
        Joerg Roedel <joerg.roedel@amd.com>,
        Tom Lendacky <thomas.lendacky@amd.com>,
        James Bottomley <James.Bottomley@HansenPartnership.com>,
        kvm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        coconut-svsm@lists.linux.dev, liam.merwick@oracle.com
References: <20261201094525.1240736-1-joro@8bytes.org>
 <20261201094525.1240736-8-joro@8bytes.org>
From: Liam Merwick <liam.merwick@oracle.com>
Content-Language: en-GB
In-Reply-To: <20261201094525.1240736-8-joro@8bytes.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0300.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:391::10) To BLAPR10MB5380.namprd10.prod.outlook.com
 (2603:10b6:208:333::14)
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
X-MS-TrafficTypeDiagnostic: BLAPR10MB5380:EE_|DS0PR10MB6752:EE_
X-MS-Office365-Filtering-Correlation-Id: 1baee4f1-ea22-42a7-272f-08df509db338
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|10067099003|261021121427099003|4143699003|261021123027099003|56012099006|261009223027099003|5023799004|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	0+DQ0rTIeWpvKnR+1V1JJT8FjhoPN6n1tdyLiX8f0LzcbNRVzveEquHWqcVQpUuiuQaz6CrtBCe4iMjOYfPfrQQe1v9Xo60cXq4GWuFYC5RS3RfeAnLSzPZk1PM+hBsEKziIeoFI3qQDpxLB4jrYSf4t/oNlJ/mvQkTdGIQTb+o/gR/0b9y/aMKDph8mJs63RUMsj7kVTksXOJI3rULgYVY6Y7ujuqZj8ggmdaxX2IFoGcy/UT19zPSohQkFhRYBlrGC69XJXJEK4mIcTEfgWM9Oib2isiMKozgU9dyPO+nes4hGvl1aPaeL872x21VTxTqLs0wCpQlQ75FcRUQUX/2nmQvyknKAiQ72I3Y99u+FDndSkllfE3UPA2jqtZDSNhM8cHAQwQldisTJeC0CeCdfk0uqZ6G05Utyb+/4+S7mvqYsKmpT0WgSyVYIqlmOb2C023I5SvtOmnMhs5ExSdZ9bceRzb5xOMY6FEz6TyCCQCMg6wcnw8roC4/2kN01u/7akVsiwpQqN8AbqS9+NMZ6hq0lLYpRH/9UA36SPmfzZkcFo47NItgHxyjxpsT2jzuOs8HXF8HokzCFVSSSApwRMNR96lh4318hU7Y9EDOp3hehOr756eLSosrpzgGM6VDFlJyJYnm1JOU2jdWzrATeR6DvzdwXgUUjUfg7Z0U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BLAPR10MB5380.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(10067099003)(261021121427099003)(4143699003)(261021123027099003)(56012099006)(261009223027099003)(5023799004)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Wk1sMXArZDFQaC9UU0krTStEdlM3TzhhVW5MNFArRVBCK2k4NlhNTjIvM3NY?=
 =?utf-8?B?dGhCTDlSMUh1REg1OVhNNDl5YmtOc1V0TkNGOFI0WThXOVp1Nlo5MDA2d055?=
 =?utf-8?B?STY1Y3FRcW5ab09Ic3RkcSs4ZW15dlNWb2FrQVFwTVdaNVM4c3FvaCtMOGx1?=
 =?utf-8?B?MGdsalZWbWZKaUF0bDFha3U0NnFaTEg5VnEvOFA4anMxVHZEMy81RmRVNU01?=
 =?utf-8?B?QW5ZV25yTklVRXJ2WFBaSlVrQjU3eEFuZTNiay8xM2ErYlV2UFZXbWdNS2to?=
 =?utf-8?B?b3JISTg4M0lOQUk3WkdKaVZ1R3JsOGk1cjI4eGVEVFpLL2hOVEJLOWtXQlJq?=
 =?utf-8?B?Ky9mUUViT3FBMDZnTmx6Q0doV1RoTXVWMU1IMkpkRHVlVnJic0pDQkY2NmMz?=
 =?utf-8?B?MzFTREdaTjIzMHBpS285aWRnZW11SWRvdnNxVEcvUUdpQXlqUzlTZWlISUVN?=
 =?utf-8?B?VUhiZHBiSGhlMU55Tzdnb2dHNXBNQ3VyOG90cjg4RmFXL0VSWmtTWnA5RDJn?=
 =?utf-8?B?RTJQUUdzZTU4UEJadDcvTFNtZk03VDhXTDZiQS9uZDRjTGlaSFdONHN6M3V2?=
 =?utf-8?B?ejQyb2FnaU1LUGIyRFE1YmQ1TTFOQ2lRZ0xuVk5RYnQvdGJPQjJhRFJ0UnV5?=
 =?utf-8?B?ekxnWWwrandtaTdlVWkzbnZuREFsL2E3SS9GdTdvL0h0TjAyQ3BTbXVQc3ZW?=
 =?utf-8?B?QzlKYUF1bEFIMlQrUlJQaURibVZES29Vcms2cUxwZGYwWDVPTkV6ZVY3cmdz?=
 =?utf-8?B?Qk1sTDVGeWlkS3RqTjFudFZwbUsvKzJYQlBzNEkrQTVJUjc0bTRjakM0bnNK?=
 =?utf-8?B?bVJ2Rk9qaTZNc2k3RDBqWENRcENvSVJmN2NJWHR2ajZEZ2JlblFSRUdzaVdW?=
 =?utf-8?B?dkdCa2ZVb3hyV0F2SS83Vk85Yzk5YUtDUUVTVHAzUUxyYll3RU1GYllsWmVY?=
 =?utf-8?B?NWVNNlZDenRkczFxaDQ0UkF1NXhJbWF3NUlhREM1MTExRVQzWHNIdHFubHZh?=
 =?utf-8?B?Yk42dVVzOFhkTXdOYWRkM2txdWQyN280Tjh1eHpKZEZDM2srU3RRSGVWM0Np?=
 =?utf-8?B?eW9MdTFkVnRrTEZGYkpOTUx1V0tXb2IxWWVDbmlOZ0NsVjF6VTI5SzEzWG5l?=
 =?utf-8?B?VUw0UGdqTE5USGE1MUNDampXOGlnTlpuTFRESE45aXZ5TWhaSENFcERQY3Vi?=
 =?utf-8?B?RE5JRnVZUFR3cnE5N1hYUkhERW80ZkNuZFFwSGlLd1A3VE9tSk91bVJ6RC9I?=
 =?utf-8?B?ci9yY09wWSsrNEcvQ0VCMHJzTnFsd1ZRNnhwcS9Pc2k1VWdqY3c4ZThTZ2FC?=
 =?utf-8?B?cnprVThiQi83RVNUbXJtNndPTlNFd3oxbkd6WG02bXZiU3dZcjFjRThhN1B1?=
 =?utf-8?B?ZHF0eEwyTHhuRVFnNXNPZmZiUFdaQzRScFo5M1R4RW42Vk5qR3dBQ2kxRXZE?=
 =?utf-8?B?V0dyNmxNYWQ2MVU4VHhKQmlkWnNEUUhDelZyWkZGQjROOGF6NzB4RVpCSzEz?=
 =?utf-8?B?czhnWjMvNlRCQ2ZLVlo4OXRPQ0VlVzZpaW0yaEpZeXVtakdhUkQ5UG5RYU9j?=
 =?utf-8?B?UjR3MVZ3S2pxTXlXUGxjTUh5LzdXTHlnTEt4UFVBMjFLZzhxM1ArV08xaVNS?=
 =?utf-8?B?Z2dqQzJhamlwMmZQWlN3eVlsVHhMNkNkZzR2SXRQZWFtdndLZ2hyN1luKzcv?=
 =?utf-8?B?K1VaWkRoZGlydlZLL3RHUitxUlBKeHRvbm9RWE5WQnlRdm9PV1JIbXlJdXBu?=
 =?utf-8?B?NXFqWGdpRHoyVVZJRFlsbTdQV05Va0szbzdrc1M2V0w0MHVaZVFhWUlJY1pI?=
 =?utf-8?B?OXAvOW43Znl5QUEyd29TRTBZbDRPSFpWUUlDQnYrTVE3ck1RQStYdThNaS9D?=
 =?utf-8?B?NU45NFdjTnRWYkJlSnJOT0RNZEx0c2pjbk1senJEWnZFcUNIUDBrbUdLU2NR?=
 =?utf-8?B?UVBabDMzekxiTzBNVmxqVUdZL21qQ3BhbWNQWHQ5Z3pXOWNDeGRTbEhOZ2w5?=
 =?utf-8?B?WE9MS05obkx2cE05cFlwSnVjbmZZVyt2VE02U2M3bnppOU9ON0JPZVMwaGIy?=
 =?utf-8?B?OXoxM3BEdjlpSnBrbDRhK1FNcjkzdVgwWTNtYmRXQUN6WU5mREtvQWxseGZm?=
 =?utf-8?B?ZE5XWmdraGlmL2tlOFhIU1VmTkhJZksyazFEMndoN3lyeUFXZDRsek9IK3Fr?=
 =?utf-8?B?MkIwMEtlTkVNVFZlQXdVay9pcmNmdUlFWjYybFZNTnl4dWJnUDZkL1BJZy9B?=
 =?utf-8?B?bzNueWp4WGpmN3NyeXRadFhkd1lEOVpMdnV2L0RjUXUzS2dDc2JIcjVWWEpx?=
 =?utf-8?B?a2NMZFp5VzMraTAwdjgwWEdtcFliNkFFSzkwRStHTjRHbFh2allpUT09?=
X-Exchange-RoutingPolicyChecked:
	NtVLDfKAAcQiSGapiRuDxI8kTrp/QK6zkrmk8AxkOprkFI0KOOOjMqjrjnJwRzGXwJs0AS92Tj8bV8nn1ZoKdgt+VD/fcBhtd3skYTrOPwPOQCsh10+MUSCZQkAu7biKD3sNQksrqSIOgFHqsgmlsI/xwOhqcGmh8JbrnVEwPYcK88JOH6qgDWixhIunrGXiPsG4Wih2e0D5qlnRrI0a61DnAKywGQkot0393UOEKqbc4IB+GMy175UPdsD2qK+alM4Y00wj5c54EBdG53w1yD4igPL4S8H38OVAID8ccznA2h1BAQv7Z2iaKi4bs4vaPbq4doX/B0bojVc5xqpO/Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	cixVGGgBPvXGhqDrBdPgUIzVqcIxJAaL27qpPOkEQ/LTlvZDjpxjz/abZWya3SaURVbgU9z57zyt2ik1FMwd2KSD9QHDzvS68qCgJvjzLw7bmGQXKBr6qN9w95FcZ6QQjw+KMRAmhLAK5EFp6AmjBl+/rMdgNl5gKos7mlQk1721QGRio1nLT+UkSPixxgXlBO4p0HTm8eFyCB+v7cn69lnpgTG+LZUgDSBGPrqbqdGiwolDojBp90p9dt/auqoEGXqd2O5WCTUM3WosNWQH30j6MZQ3W1K63VbS6yH0GnInzOn1wJj7vYBJppt+5ORqqg89qGWjLKGm7FOcsgGG7dmTFHfKQkNDfqZzDYTLtVLm9UMHgx2xPgrY3AdbuvpFSG2cEzNu5Wi94t3CEpQDDnuf1kbze3uMTnCkZ3kQrAt0EJUssr18Pfdq6sKpsH0GPdJ3UnJ790AqfgMiwCdcBbBMfUg5blsDvdHa7Qf6uujKcjS+hHPIcRqfWdY1Swqhq/hkP14N04OBRCGcxNci3+vVEtZVQUGYpBoCVYq5JnfkGImmW5DiuCzlpote28u5KhtEh9SQeQp19rgMlnHk7d5K3P1R9p5bRtg5JVmvJUc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1baee4f1-ea22-42a7-272f-08df509db338
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5380.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:57:15.8805
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nvQPBYXHuYeSuhfmtyE9G1yfhy3xqlByzL8UspDW7zlpQhLiUliSpnOLTjvqeO1e0Vm7NuXQePI1SmO/tIG2ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6752
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 malwarescore=0 phishscore=0 bulkscore=0 mlxscore=0
 mlxlogscore=999 lowpriorityscore=0 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020071
X-Proofpoint-GUID: 8jQPBixe2IlD2ievBsuXoEwARCWuhs-5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MSBTYWx0ZWRfX/TE+OUfPvjAk
 nV78VC3duKJaHsfcRW/O3H6emu505cLVtcdzK68eokWjH+RBIzDkBdBI6/oUvhNXJH8L/3SddzQ
 mYX8ovP+NVgBBsq+iFSPITUdfKrDhIj38wBB57kYD4+NxjvJxq9O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MSBTYWx0ZWRfX985K09QVO2Q5
 RZ5BuEcJ0N0vdvfpORmS9pvSDkYGZ/EjKDJ1O316jB6/DwgUBcam6YKDkTTY7Akms2DF/pYpreS
 e2p+eFJwwSg73oG9f6fFrIvjVDxfg7GPBJtr6/8ahz7g2ulp6+61c678ilu868ZqFKFf8uCmlKx
 yC+U3Ais4U6WHnGNenW5T+Q1JW0pqXmHU+Whu7PiC8K6mdwqcL1FpuiaJF8GjUVXjoyCBVdrz7S
 P8fIjQ5s/xgVFtiuRK4BuaAo7KU6KSnKoUsCKkWZjia2/5MuhPDej0Vem1OgAI8cQDnUHzNDmIL
 jxpuiXYY0iYTdhVnuQVD6OGba2FJ3A8ophcfGyEXT5V1jgcj/Pt21bK4evQVFrOZK7FA6RSlYG6
 O74WpWP38yAP7R36avL2s30Q7XeoOS/coXabGWaXVb30move3Qm2V7zHk8GYZbA+YgeMs4MxN74
 j/c4/wcq7IfcjHy1SJ6JvkrHPCVwdSKVI/2MR4TA=
X-Proofpoint-ORIG-GUID: 8jQPBixe2IlD2ievBsuXoEwARCWuhs-5
X-Authority-Analysis: v=2.4 cv=W5KtxhWk c=1 sm=1 tr=0 ts=6b105bff b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=o5oIOnhZENCTenyL_yNV:22 a=zd2uoN0lAAAA:8
 a=yPCof4ZbAAAA:8 a=UMU8H2XOv5Xzmtmof-AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532


On 01/12/2026 09:45, Jörg Rödel wrote:
> From: Joerg Roedel <joerg.roedel@amd.com>
> 
> Check feature discovery through both GHCB interfaces and verify that
> legacy SNP guests cannot invoke the event. Measure the BSP VMSA and
> associate it after launch finish succeeds, as required by the SNP
> vCPU state ABI.
> 
> Create vCPUs with sparse APIC IDs and check every descriptor entry and
> the bytes beyond the descriptor. Verify that zero-page queries and
> one-page requests at the 1024-vCPU boundary report the required size
> without writing. Cover missing RAX, invalid buffers, and a request
> whose first page is writable but whose second page is unmapped.
> 
> Use GHCB protocol version 2 and a VMGEXIT memory clobber so the
> compiler preserves access to the shared request and response. Use the
> standard test-data allocator to keep GFN 0 out of the private launch
> ranges, and pass the vCPU count as u64 to match vcpu_args_set().
> 
> Sashiko flagged the variadic type mismatch. Codex assisted with the
> ABI review, test coverage and build verification. The test built with
> GCC and Clang. Runtime testing requires an SNP host with /dev/kvm.
> 
> Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>

Tested-by: Liam Merwick <liam.merwick@oracle.com>
Reviewed-by: Liam Merwick <liam.merwick@oracle.com>


> ---
>   tools/testing/selftests/kvm/Makefile.kvm      |   1 +
>   tools/testing/selftests/kvm/include/x86/sev.h |   2 +-
>   .../selftests/kvm/x86/sev_snp_apic_id_test.c  | 340 ++++++++++++++++++
>   3 files changed, 342 insertions(+), 1 deletion(-)
>   create mode 100644 tools/testing/selftests/kvm/x86/sev_snp_apic_id_test.c
> 
> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
> index 2086b6e1ee25..3b8867f67b04 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -154,6 +154,7 @@ TEST_GEN_PROGS_x86 += x86/xen_vmcall_test
>   TEST_GEN_PROGS_x86 += x86/sev_dbg_test
>   TEST_GEN_PROGS_x86 += x86/sev_init2_tests
>   TEST_GEN_PROGS_x86 += x86/sev_migrate_tests
> +TEST_GEN_PROGS_x86 += x86/sev_snp_apic_id_test
>   TEST_GEN_PROGS_x86 += x86/sev_snp_direct_vmsa_test
>   TEST_GEN_PROGS_x86 += x86/sev_smoke_test
>   TEST_GEN_PROGS_x86 += x86/amx_test
> diff --git a/tools/testing/selftests/kvm/include/x86/sev.h b/tools/testing/selftests/kvm/include/x86/sev.h
> index 1def4f9b246b..0c67625d7ce1 100644
> --- a/tools/testing/selftests/kvm/include/x86/sev.h
> +++ b/tools/testing/selftests/kvm/include/x86/sev.h
> @@ -183,7 +183,7 @@ void snp_vm_init(struct kvm_vm *vm);
>   
>   static inline void vmgexit(void)
>   {
> -	__asm__ __volatile__("rep; vmmcall");
> +	__asm__ __volatile__("rep; vmmcall" ::: "memory");
>   }
>   
>   static inline void sev_register_encrypted_memory(struct kvm_vm *vm,
> diff --git a/tools/testing/selftests/kvm/x86/sev_snp_apic_id_test.c b/tools/testing/selftests/kvm/x86/sev_snp_apic_id_test.c
> new file mode 100644
> index 000000000000..8f69fb1c45c7
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/sev_snp_apic_id_test.c
> @@ -0,0 +1,340 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#include <stddef.h>
> +#include <stdint.h>
> +#include <stdlib.h>
> +
> +#include "kvm_util.h"
> +#include "processor.h"
> +#include "sev.h"
> +#include "svm_util.h"
> +
> +#define GHCB_SAVE_RAX_OFFSET		0x1f8
> +#define GHCB_SAVE_SW_EXIT_CODE_OFFSET	0x390
> +#define GHCB_SAVE_SW_EXIT_INFO_1_OFFSET	0x398
> +#define GHCB_SAVE_SW_EXIT_INFO_2_OFFSET	0x3a0
> +#define GHCB_SAVE_VALID_BITMAP_OFFSET	0x3f0
> +#define GHCB_PROTOCOL_VERSION_OFFSET	0xffa
> +#define GHCB_PROTOCOL_VERSION		2
> +
> +#define GHCB_MSR_REG_GPA_REQ		0x012
> +#define GHCB_MSR_REG_GPA_RESP		0x013
> +#define GHCB_MSR_HV_FT_REQ		0x080
> +#define GHCB_MSR_HV_FT_RESP		0x081
> +#define GHCB_MSR_HV_FT_POS		12
> +#define GHCB_MSR_INFO_MASK		GENMASK_ULL(11, 0)
> +#define GHCB_HV_FT_APIC_ID_LIST		BIT_ULL(4)
> +
> +#define GHCB_HV_RESP_MALFORMED_INPUT	2
> +#define GHCB_ERR_MISSING_INPUT		4
> +#define GHCB_ERR_INVALID_INPUT		5
> +#define GHCB_ERR_INVALID_EVENT		6
> +
> +#define APIC_ID_BOUNDARY		(PAGE_SIZE / sizeof(u32))
> +#define APIC_ID_STRIDE		2
> +#define BUFFER_PATTERN		0xa5
> +
> +struct apic_id_desc {
> +	u32 nr_entries;
> +	u32 apic_ids[];
> +};
> +
> +struct apic_id_response {
> +	u64 info1;
> +	u64 info2;
> +	u64 pages;
> +};
> +
> +struct apic_id_results {
> +	gpa_t private_gpa;
> +	gpa_t one_page_gpa;
> +	u64 features_msr;
> +	u64 features_nae;
> +	u64 features_nae_status;
> +	struct apic_id_response missing;
> +	struct apic_id_response zero;
> +	struct apic_id_response undersized;
> +	struct apic_id_response misaligned;
> +	struct apic_id_response out_of_range;
> +	struct apic_id_response private;
> +	struct apic_id_response unmapped;
> +	struct apic_id_response partial;
> +	struct apic_id_response valid;
> +	bool list_unchanged;
> +};
> +
> +static bool buffer_has_pattern(const void *buffer, size_t size)
> +{
> +	const u8 *bytes = buffer;
> +	size_t i;
> +
> +	for (i = 0; i < size; i++) {
> +		if (bytes[i] != BUFFER_PATTERN)
> +			return false;
> +	}
> +	return true;
> +}
> +
> +static void ghcb_init(void *ghcb)
> +{
> +	memset(ghcb, 0, PAGE_SIZE);
> +	*(u16 *)(ghcb + GHCB_PROTOCOL_VERSION_OFFSET) = GHCB_PROTOCOL_VERSION;
> +}
> +
> +static void ghcb_set_field(void *ghcb, size_t offset, u64 value, bool valid)
> +{
> +	u8 *valid_bitmap = ghcb + GHCB_SAVE_VALID_BITMAP_OFFSET;
> +
> +	*(u64 *)(ghcb + offset) = value;
> +	if (valid)
> +		valid_bitmap[(offset / sizeof(u64)) / 8] |=
> +			BIT((offset / sizeof(u64)) % 8);
> +}
> +
> +static u64 ghcb_get_field(void *ghcb, size_t offset)
> +{
> +	return *(u64 *)(ghcb + offset);
> +}
> +
> +static struct apic_id_response get_apic_ids(void *ghcb, gpa_t buffer_gpa,
> +					   u64 pages, bool rax_valid)
> +{
> +	ghcb_init(ghcb);
> +	ghcb_set_field(ghcb, GHCB_SAVE_SW_EXIT_CODE_OFFSET,
> +		       SVM_VMGEXIT_GET_APIC_IDS, true);
> +	ghcb_set_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_1_OFFSET, buffer_gpa, true);
> +	ghcb_set_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_2_OFFSET, 0, true);
> +	ghcb_set_field(ghcb, GHCB_SAVE_RAX_OFFSET, pages, rax_valid);
> +	vmgexit();
> +
> +	return (struct apic_id_response) {
> +		.info1 = ghcb_get_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_1_OFFSET),
> +		.info2 = ghcb_get_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_2_OFFSET),
> +		.pages = ghcb_get_field(ghcb, GHCB_SAVE_RAX_OFFSET),
> +	};
> +}
> +
> +static void guest_code(void *ghcb, gpa_t ghcb_gpa, void *list,
> +		       gpa_t list_gpa, struct apic_id_results *results,
> +		       u64 expected_vcpus)
> +{
> +	u64 msr;
> +
> +	wrmsr(MSR_AMD64_SEV_ES_GHCB, GHCB_MSR_HV_FT_REQ);
> +	vmgexit();
> +	msr = rdmsr(MSR_AMD64_SEV_ES_GHCB);
> +	if ((msr & GHCB_MSR_INFO_MASK) != GHCB_MSR_HV_FT_RESP)
> +		goto terminate;
> +	results->features_msr = msr >> GHCB_MSR_HV_FT_POS;
> +
> +	wrmsr(MSR_AMD64_SEV_ES_GHCB, ghcb_gpa | GHCB_MSR_REG_GPA_REQ);
> +	vmgexit();
> +	msr = rdmsr(MSR_AMD64_SEV_ES_GHCB);
> +	if (msr != (ghcb_gpa | GHCB_MSR_REG_GPA_RESP))
> +		goto terminate;
> +
> +	wrmsr(MSR_AMD64_SEV_ES_GHCB, ghcb_gpa);
> +
> +	ghcb_init(ghcb);
> +	ghcb_set_field(ghcb, GHCB_SAVE_SW_EXIT_CODE_OFFSET, SVM_VMGEXIT_HV_FEATURES, true);
> +	ghcb_set_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_1_OFFSET, 0, true);
> +	ghcb_set_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_2_OFFSET, 0, true);
> +	vmgexit();
> +	results->features_nae_status = ghcb_get_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_1_OFFSET);
> +	results->features_nae = ghcb_get_field(ghcb, GHCB_SAVE_SW_EXIT_INFO_2_OFFSET);
> +
> +	if (!expected_vcpus) {
> +		results->valid = get_apic_ids(ghcb, list_gpa, 2, true);
> +		goto terminate;
> +	}
> +
> +	results->missing = get_apic_ids(ghcb, list_gpa, 1, false);
> +	results->zero = get_apic_ids(ghcb, list_gpa, 0, true);
> +	if (expected_vcpus == APIC_ID_BOUNDARY)
> +		results->undersized = get_apic_ids(ghcb, list_gpa, 1, true);
> +	results->misaligned = get_apic_ids(ghcb, list_gpa + 1, 2, true);
> +	results->out_of_range = get_apic_ids(ghcb, BIT_ULL(63), 2, true);
> +	results->private = get_apic_ids(ghcb, results->private_gpa, 2, true);
> +	results->unmapped = get_apic_ids(ghcb, results->one_page_gpa + PAGE_SIZE, 2, true);
> +	results->partial = get_apic_ids(ghcb, results->one_page_gpa, 2, true);
> +	results->list_unchanged = buffer_has_pattern(list, 2 * PAGE_SIZE);
> +	results->valid = get_apic_ids(ghcb, list_gpa, 2, true);
> +
> +terminate:
> +	wrmsr(MSR_AMD64_SEV_ES_GHCB, GHCB_MSR_TERM_REQ);
> +	vmgexit();
> +}
> +
> +static void launch_direct_bsp(struct kvm_vcpu *vcpu)
> +{
> +	struct kvm_vm *vm = vcpu->vm;
> +	u32 slot = vm->memslots[MEM_REGION_TEST_DATA];
> +	struct userspace_mem_region *region;
> +	struct snp_test_vmsa *vmsa;
> +	gpa_t gpa;
> +
> +	gpa = ____vm_phy_pages_alloc(vm, 1, VMSA_MIN_GPA, slot, true, false);
> +	TEST_ASSERT(gpa & (VMSA_PMD_SIZE - 1), "unsafe VMSA GPA");
> +	vmsa = aligned_alloc(PAGE_SIZE, PAGE_SIZE);
> +	TEST_ASSERT(vmsa, "Failed to allocate a VMSA source page");
> +	snp_prepare_vmsa(vcpu, vmsa, guest_code);
> +
> +	snp_vm_launch_start(vm, snp_default_policy());
> +	snp_launch_update_vmsa(vm, gpa, vmsa);
> +	region = memslot2region(vm, slot);
> +	sparsebit_clear(region->protected_phy_pages, gpa >> PAGE_SHIFT);
> +	snp_vm_launch_update(vm);
> +	snp_vm_launch_finish(vm);
> +	snp_set_vcpu_state(vcpu, gpa);
> +	free(vmsa);
> +}
> +
> +static void assert_invalid_input(const struct apic_id_response *response)
> +{
> +	TEST_ASSERT_EQ(response->info1, GHCB_HV_RESP_MALFORMED_INPUT);
> +	TEST_ASSERT_EQ(response->info2, GHCB_ERR_INVALID_INPUT);
> +}
> +
> +static void assert_apic_id_list(const struct apic_id_desc *desc,
> +				unsigned int nr_vcpus)
> +{
> +	bool seen[APIC_ID_BOUNDARY] = {};
> +	size_t size = sizeof(*desc) + nr_vcpus * sizeof(desc->apic_ids[0]);
> +	unsigned int i;
> +
> +	TEST_ASSERT_EQ(desc->nr_entries, nr_vcpus);
> +	for (i = 0; i < nr_vcpus; i++) {
> +		u32 id = desc->apic_ids[i];
> +		u32 index = id / APIC_ID_STRIDE;
> +
> +		TEST_ASSERT(id % APIC_ID_STRIDE == 0 && index < nr_vcpus,
> +			    "Unexpected APIC ID %u at entry %u", id, i);
> +		TEST_ASSERT(!seen[index], "Duplicate APIC ID %u", id);
> +		seen[index] = true;
> +	}
> +
> +	TEST_ASSERT(buffer_has_pattern((const u8 *)desc + size, 2 * PAGE_SIZE - size),
> +		    "GET_APIC_IDS wrote past the end of the descriptor");
> +}
> +
> +static void run_apic_id_test(unsigned int nr_vcpus, bool direct)
> +{
> +	const gpa_t one_page_gpa = BIT_ULL(32);
> +	struct vm_shape shape = {
> +		.mode = VM_MODE_DEFAULT,
> +		.type = KVM_X86_SNP_VM,
> +	};
> +	struct apic_id_results *results;
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +	void *list;
> +	gva_t ghcb_gva, list_gva, results_gva;
> +	gpa_t ghcb_gpa, list_gpa;
> +	unsigned int i;
> +	int ret;
> +
> +	kvm_set_files_rlimit(nr_vcpus);
> +	vm = __vm_create(shape, 1, 0);
> +	if (direct)
> +		vm_enable_cap(vm, KVM_CAP_SNP_DIRECT_VMSA, 0);
> +	vcpu = vm_vcpu_add(vm, 0, guest_code);
> +	for (i = 1; i < nr_vcpus; i++)
> +		__vm_vcpu_add(vm, i * APIC_ID_STRIDE);
> +	kvm_arch_vm_finalize_vcpus(vm);
> +
> +	ghcb_gva = vm_alloc_shared(vm, PAGE_SIZE, KVM_UTIL_MIN_VADDR,
> +				   MEM_REGION_TEST_DATA);
> +	list_gva = vm_alloc_shared(vm, 2 * PAGE_SIZE, KVM_UTIL_MIN_VADDR,
> +				   MEM_REGION_TEST_DATA);
> +	results_gva = vm_alloc_shared(vm, PAGE_SIZE, KVM_UTIL_MIN_VADDR,
> +				      MEM_REGION_TEST_DATA);
> +	ghcb_gpa = addr_gva2gpa(vm, ghcb_gva);
> +	list_gpa = addr_gva2gpa(vm, list_gva);
> +	list = addr_gva2hva(vm, list_gva);
> +	results = addr_gva2hva(vm, results_gva);
> +
> +	vcpu_args_set(vcpu, 6, ghcb_gva, ghcb_gpa, list_gva, list_gpa,
> +		      results_gva, direct ? (u64)nr_vcpus : 0);
> +	memset(list, BUFFER_PATTERN, 2 * PAGE_SIZE);
> +	memset(results, 0, PAGE_SIZE);
> +	if (direct) {
> +		/* The launch range iterator uses GFN 0 as its end sentinel. */
> +		results->private_gpa = vm_phy_pages_alloc(vm, 2, MEM_REGION_TEST_DATA);
> +		/* A writable first page followed by an unmapped page. */
> +		vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, one_page_gpa, 10, 1, 0);
> +		memset(addr_gpa2hva(vm, one_page_gpa), BUFFER_PATTERN, PAGE_SIZE);
> +		results->one_page_gpa = one_page_gpa;
> +		launch_direct_bsp(vcpu);
> +	} else {
> +		vm_sev_launch(vm, snp_default_policy(), NULL);
> +	}
> +
> +	ret = _vcpu_run(vcpu);
> +	if (ret && vcpu->run->exit_reason == KVM_EXIT_MEMORY_FAULT)
> +		TEST_FAIL("KVM_RUN %s/%u vCPUs: errno=%d GPA=%#llx size=%#llx flags=%#llx",
> +			  direct ? "direct" : "legacy", nr_vcpus, errno,
> +			  vcpu->run->memory_fault.gpa, vcpu->run->memory_fault.size,
> +			  vcpu->run->memory_fault.flags);
> +	TEST_ASSERT(!ret, KVM_IOCTL_ERROR(KVM_RUN, ret));
> +	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_SYSTEM_EVENT);
> +	TEST_ASSERT_EQ(vcpu->run->system_event.type, KVM_SYSTEM_EVENT_SEV_TERM);
> +
> +	TEST_ASSERT_EQ(results->features_nae_status, 0);
> +	TEST_ASSERT_EQ(results->features_msr, results->features_nae);
> +	TEST_ASSERT_EQ(!!(results->features_msr & GHCB_HV_FT_APIC_ID_LIST), direct);
> +	if (!direct) {
> +		TEST_ASSERT_EQ(results->valid.info1, GHCB_HV_RESP_MALFORMED_INPUT);
> +		TEST_ASSERT_EQ(results->valid.info2, GHCB_ERR_INVALID_EVENT);
> +		TEST_ASSERT(buffer_has_pattern(list, 2 * PAGE_SIZE),
> +			    "GET_APIC_IDS modified the legacy guest's buffer");
> +		kvm_vm_free(vm);
> +		return;
> +	}
> +
> +	TEST_ASSERT_EQ(results->missing.info1, GHCB_HV_RESP_MALFORMED_INPUT);
> +	TEST_ASSERT_EQ(results->missing.info2, GHCB_ERR_MISSING_INPUT);
> +	TEST_ASSERT_EQ(results->zero.info1, 0);
> +	TEST_ASSERT_EQ(results->zero.info2, 0);
> +	TEST_ASSERT_EQ(results->zero.pages,
> +		       DIV_ROUND_UP(sizeof(struct apic_id_desc) + nr_vcpus * sizeof(u32),
> +				    PAGE_SIZE));
> +	if (nr_vcpus == APIC_ID_BOUNDARY) {
> +		TEST_ASSERT_EQ(results->undersized.info1, 0);
> +		TEST_ASSERT_EQ(results->undersized.info2, 0);
> +		TEST_ASSERT_EQ(results->undersized.pages, 2);
> +	}
> +	assert_invalid_input(&results->misaligned);
> +	assert_invalid_input(&results->out_of_range);
> +	assert_invalid_input(&results->private);
> +	assert_invalid_input(&results->unmapped);
> +	assert_invalid_input(&results->partial);
> +	TEST_ASSERT(results->list_unchanged,
> +		    "GET_APIC_IDS modified an invalid or undersized buffer");
> +	TEST_ASSERT(buffer_has_pattern(addr_gpa2hva(vm, one_page_gpa), PAGE_SIZE),
> +		    "GET_APIC_IDS modified the mapped part of an invalid buffer");
> +	TEST_ASSERT_EQ(results->valid.info1, 0);
> +	TEST_ASSERT_EQ(results->valid.info2, 0);
> +	TEST_ASSERT_EQ(results->valid.pages, 2);
> +	assert_apic_id_list(list, nr_vcpus);
> +
> +	kvm_vm_free(vm);
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	unsigned int max_vcpus;
> +
> +	TEST_REQUIRE(kvm_check_cap(KVM_CAP_VM_TYPES) & BIT(KVM_X86_SNP_VM));
> +	TEST_REQUIRE(kvm_check_cap(KVM_CAP_SNP_DIRECT_VMSA));
> +	TEST_REQUIRE(kvm_check_cap(KVM_CAP_SNP_VCPU_STATE));
> +	run_apic_id_test(2, false);
> +	run_apic_id_test(2, true);
> +
> +	/* 1024 IDs cross the one-page descriptor boundary. */
> +	max_vcpus = kvm_check_cap(KVM_CAP_MAX_VCPUS);
> +	if (max_vcpus >= APIC_ID_BOUNDARY)
> +		run_apic_id_test(APIC_ID_BOUNDARY, true);
> +	else
> +		pr_info("Skipping vCPU-count boundary test (max vCPUs: %u)\n", max_vcpus);
> +
> +	return 0;
> +}
> -- 
> 2.53.0
> 
