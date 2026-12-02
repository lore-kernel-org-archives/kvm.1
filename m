Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234192;
	b=hJOmJZo9jqvvJe9DZcLy6ehBoAj0rsLnx1oNVyGossQ6q5UCQ6GTpTS9a++GWNXWaGr+
	 uqfnMvLsEu301aNvhvsH1Ioegq+EMXHl+NEsxhjtzMau6jN0EdUuWXvDKRtqIyvJiF8Cf
	 +hPVBYvjKQUwgsd7LaDyZtHieF2gMSIfq3k3YDu/gdOyvtDmBGq3fF1MfpMaahFGFFCtL
	 XKjvGPYe0cOj88b74x+YquB9EwQikLu2aa6WEa2tNur7rPW6g8VKzyoPE+vjd6xIPXgp1
	 fv5GhWE3xiEvLxnfVgOsQ9O2ivScDMXs70Rk/oIo5VLJf4yDPm1sZzexOU8S/W1faiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234192;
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
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=ec/4Fyd2xYudPubzD4tI6GsOqKys3DSIs9/+QS7fpsw=;
	b=Y+bT7JNlitTyrFfzaVSxuOmbfm2GpjqP/0blrXdUqy2PyZ3Et5zuMfxOj+1OJKWCo144
	 DPTPwjbqRD/BX6b2XZDEseOOFtC++j6Bcws6meCqxrxQo2/ts6XKoq64DYTOxtSDLy4y2
	 93jQlFl0bMe4/xbZMm2eC7lCoAUBmr5jAq45cxvOi5VWXgqUWXoCoiAuFYy5H8yPyR3Z6
	 Rt9SAN5HnVs/yFgnpQr/MzajF3SfjDnZ8Y9lrz5wv/yXruTDrQg+MUFBJ/vrONqJXkhcs
	 c8pPRRCL7TKEL7ieksBqGcSl3z7wPWUfYLBugYjJS+5f8OLxsb7eSFLrrsvBLieGyZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=vlXxcPNF;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CIZwJQpA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4602B606A322;
	Wed,  2 Dec 2026 17:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4602B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=vlXxcPNF;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CIZwJQpA
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EtfL74174371;
	Wed, 2 Dec 2026 17:56:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=ec/4Fyd2xYudPubzD4tI6GsOqKys3DSIs9/+QS7fpsw=; b=
	vlXxcPNFhXO4Xa8v8daU1h9xGBV42nPPur1rxE2nchTGYa9q1by+yfmIqsQE3l4O
	pDGidXWPg9/Jx38s1T8xtrnQTPfpgSqAXQIQYlekrf+jKrGzqX5yu/1sLUcPpecU
	aybLpk3+Yq64EbVwmKlEaBOPDsYmTq3l1GeeFdZM9ATrGk7smFFP6fijDwSaE1hJ
	KTVU46K3PLBjiSCDbvagTfap9nxX3tgFbmsbbf/VRpPVY6/5bldAnw3qxLIAJJ2U
	nS+M5a9mdytFQj5k7sS50Kucq7ePEGJeprW3u0gGIogO46waL+eOp4z0m5/S3/zM
	PWVeAFNhVChiIdSO0AHnqw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4ja82n9cse-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 02 Dec 2026 17:56:08 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2HY0sr1222723;
	Wed, 2 Dec 2026 17:56:07 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011010.outbound.protection.outlook.com [40.93.194.10])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4japt9bsjt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 02 Dec 2026 17:56:07 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MwQ0HOuYScgoPPNYCLVcj7vLpR17ytKVmIlWoaw4MavufJpR5ZJ7V6IMksc+N/A0/CnGqBKcG5f5ltwbhgJJ8iiFfGBuLt5NkI/DZnYw0GqDh4Oj1uARgMzLKBwjeXYYt6x19XyFs6VW5WS2MpQmEllCol0ZNI+WGoC7kfynZn8HreM8+slYWf/lvyZnPfqPHw5y8i2a+ozcCx2dkIrlMnCQojEshEDp7pX/a7FVOCx1MZysY4H1DftCFhEinFJCQp3AGIR3AtYbw3Jfzra0cvu/LIO7/KJK9wdGWYN3SniyXcQ0Pz1r/ukoHThOUSeHbv/8YrhawoOuUaJNYqJzSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ec/4Fyd2xYudPubzD4tI6GsOqKys3DSIs9/+QS7fpsw=;
 b=wJAfnvhem3K6Q9+TuJ2GMZBtvAjRPMUXKEqS1elnYHn3NwgOYSN5aA+tiiHWyclyvt/8THuTtvEf0YkqgDjLDZtaoZTyXqtPkvJgWfIThFB2vkh1p1LxNhakRGS0K3c4lb/oopIlc5iPf3lUlMP5gVTc8/k9nTtbeKa1MPZv6Ecsi0f+yx2jhRQCJVpOsdtnw5syotyP+C6V3RLwrjt1ViPqknAUxfL1vHH3bMB6DkD3o7c0+U9Wzm8LQxlziVUJuaBnhibzKg/v5vac/AO6akQKNMBZInPixYM4gu0DnyXi+17vzty+Ikq6HbzhL7ZkLaXeZvAskjKnZn0sTx2FmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ec/4Fyd2xYudPubzD4tI6GsOqKys3DSIs9/+QS7fpsw=;
 b=CIZwJQpA92w1mfLKQ1P66CnTJM+8mctQMRqcf2yTU0jJovg6jfqqK59xrBzYhTR9AMW17C0UKhoIxlabrEvB3m0miXv6gIuMCpwkWVlps+aanpPT+vMad5pUXlESckgzjYXQz1i4pv4XHDGnsBMPZZpUtrNVvzeuqu1rMOXFfjk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5380.namprd10.prod.outlook.com (2603:10b6:208:333::14)
 by PH3PPF860E415BA.namprd10.prod.outlook.com (2603:10b6:518:1::7b3) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 17:55:54 +0000
Received: from BLAPR10MB5380.namprd10.prod.outlook.com
 ([fe80::a93f:a5f1:22ab:bd68]) by BLAPR10MB5380.namprd10.prod.outlook.com
 ([fe80::a93f:a5f1:22ab:bd68%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 17:55:52 +0000
Message-ID: <d3c06156-2eee-4151-b73b-08aa3f3940e4@oracle.com>
Date: Wed, 2 Dec 2026 17:55:49 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] KVM: selftests: Test SNP vCPU state and direct
 VMSA launch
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
 <20261201094525.1240736-7-joro@8bytes.org>
From: Liam Merwick <liam.merwick@oracle.com>
Content-Language: en-GB
In-Reply-To: <20261201094525.1240736-7-joro@8bytes.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0301.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:391::19) To BLAPR10MB5380.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BLAPR10MB5380:EE_|PH3PPF860E415BA:EE_
X-MS-Office365-Filtering-Correlation-Id: 1fa56971-4de4-4094-17f4-08df509d81a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|23010399003|376014|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261022075727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	mcYkyfPrgLD5ISCCnvKPKLbjvCySZ74xxeMMY4uH19wE4YHEs/BM7/QOzWNYWLo73Frtyl3gzetyxNhoGvxUuy8EcRaMTZURdadMd5Ajkcl44McshTO6cyN1uPtofmqnpT/Fq3B06n3WLpOeq9vat3g54cfwLXtNvivRXc1ahvRoee0Pcp6eODAnhYn3umQFUaVgsnIRivnTj4cBVcYCy1tDClXAkwxPVf674SoNuTABciVk1otJe8yeJKwaCk6BEi1z0ZH7/qgpEA87++9oqLMRuLAAREMrFcqHpLEcayvLpmIKy3fQk/n2aZgHr1oM1HPyNx5Ejl5YhRXGvTNUp2BZbjOA57Y+RA0+b6A6XsDrFaYcyx+YSR/Ruv0KQT/2OM8tU9tvpnGLJkNhNkUYKdOiLELUn1gVhMYPa1bsVWKmOf7sRe2whYGSLv3ONqa/cEM5gvXUN3NPZ9Oc6JQE1XjTMB1UJxc6ZReqO3421QWtmoVGT9Cn9kcd5oGgw3EJ9OHcOmQUr00pRS54pGO04loTsScTRpW+ikgRMU4iEUpBcYgy7tXGj8Cjzqw9tZtcvu0fkLjkgYt+mr6TgVUF77DiuEOx+uXQkzAuhWww3K+UG2Q735b+aeu79g01Wcb0ZTMtD9Wk/a+1CLSjmo7zbRHF93aHxVOTgDg0DgRyqdE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BLAPR10MB5380.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(23010399003)(376014)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RklrU1RTclVZeTBoR09jK3JxdkEyK3Nta1k0c3ZUeng1ZGNIY0J6VXlHSW5G?=
 =?utf-8?B?YVFYemdUNjBnZkhQeXBweUtoWVVmS2ViU2k3QWRTdUFhL3k0K3MrZE1xb1Zm?=
 =?utf-8?B?bUpDQkYwdm11cXF2ZFRwOUVuMjhTVVZ0S2RBa3JSWThNOWp1U2RGdTRQcGFW?=
 =?utf-8?B?R240b0FXcnNNYnRGNzdrZFF3S0NsKzE0QTdwUnVQZGQrR1VLMFJqWUZrek9M?=
 =?utf-8?B?U3dpWTJXNkNSTkZaT0pzbkZQTHNpVklUMFg5YnNoNmYrekVaaDlmMmo1SlVu?=
 =?utf-8?B?UXJrV1RHakJNa0FLWGtvaTZHR0sxcFFiZVp3WnMzb0o4c0lRK0VVT29vM3pI?=
 =?utf-8?B?eWREUnM2cGJRak1XZ3NlTkVTT28wRk1BSnpKWmhOZ3ZEUHQvK01INWtwMTdu?=
 =?utf-8?B?U1M3bVZyMGk2R0RJUnNGWFp4b0Q3bCs2VklDcjBoa3I4NXlGdlg0ZGlWWnc3?=
 =?utf-8?B?NERQNEtSRWhHQUNRUWlDQ1VIbVZiZ3Q3TysvRWMvU1JKNGh4ZkhvY2d5eHlR?=
 =?utf-8?B?ZzRsSFVyNVJKaE9JNXg3a0hIcDhMM0ZEbjMwT1JhTnUwcnBiYk4zc0paMGd1?=
 =?utf-8?B?aTIvWHgrakQzQ3hORFRsK0RKcENQVE1wZVFmWmM0Zkd5eDlIQ0hsNzZwaDBz?=
 =?utf-8?B?dkhONDFvNEJxUkVKTTZNNS9tQmJUZkVIMnlZT0tjam9mZVh6R0dZWm9GdmxH?=
 =?utf-8?B?QXM4QjZYY2twNjBxcituRDNZVkZmeE50OFpnSjJNL3pycFYyMVF0WjQxZHo2?=
 =?utf-8?B?K2dHRUcxTTlkNmlaV3VQVnZkUklBZzlkWVh6R1l0UDJJNHRmRG1ySjEydWNE?=
 =?utf-8?B?SXNmODVBNklpTjVDVnd5MDRWZ2dkRWZyUm85RysrQ1ZhL3FvR0VKUUFnUEEx?=
 =?utf-8?B?WFlIL1dDeU90OTdKcW94Tm8wZk5wbzVpcU93dVhrTG0ySjVFYmdROW93elJo?=
 =?utf-8?B?MENNczNpOUJUN0ZEU0tzZmhHM3dwTnI5Q0ZJMTNjMnhHd2p4V0tjb2dRT2Fr?=
 =?utf-8?B?cTV3Z3R1Qi82Wm03OGRYbThXVDVMbHNZRUpyeGRVZ21Gd1pMbEJPbWhJNmly?=
 =?utf-8?B?bGtnYitSdU82N1VxYm9DWFZsczZ5Z0FCc1huRE1aQjF4OU1pZEwyUjJyNFR4?=
 =?utf-8?B?YzFPSnJwVnRrOTFrVEZaQldaNmZ6dklQd0duY1F2N0g0anpyejZIaDhMMnNK?=
 =?utf-8?B?TkFOY1NnNE00NVErUEc0WEpKV081SHp4ckh3UUZIQ3pPYjBCNHpkWGJKWU9J?=
 =?utf-8?B?RnBOMENPK1J2S253eU1DMmpmUTV0bVBzUis4QkRrd3NjOTN0MlNtbFBvdkFs?=
 =?utf-8?B?YW9uSTVONmcrWTNzNHNla3FoSVRCVk9scnhhL084UXl0MlN5RFJMbXkxalMv?=
 =?utf-8?B?aDdnYlVsRDVOdVlUQzBYVGJBbkw1RXFZTnlxbFRhdzRJZDArTXRhZGQ5ZDVa?=
 =?utf-8?B?N1g1L2ZoK0Z4NGpIUTFweVZERHd6Y3l4SDBlcGdHM2ZFUk5uYjJnTFFSMXJT?=
 =?utf-8?B?cXRQS25ORzYzUGZiRFhuTlQxVStSMHJRL2NuNTdLSCtnUmJhRzRBNUNYbko3?=
 =?utf-8?B?MmFTRzJLbmFNMnpuR2VoYUtQVWJlUE1iUVVmVFNOWHNzbEVJSmRvbEMxa1p5?=
 =?utf-8?B?U2lIZTljdGVYZ3JBUll0ZTE5eVZtWkx4K3JuM0IxODVHbnZXQnIzOFBISm14?=
 =?utf-8?B?YVdpVDR2Y0NFN25UTktyUWJUM0ZTWnRTV3ZzYk9ZaU4ydG9GWVgrWEZUc1E5?=
 =?utf-8?B?NjJkK3R6VEtKdm95UkdiSW5MV2pwblFyYXV5WjBIdWpCSTlUQ1N4bVg4aXV5?=
 =?utf-8?B?Y0JUeEZyZ2ZFcUtOQU9wYk9tYmljblBVQVUrVllKMFpLS2thVmlPdEdnWnAw?=
 =?utf-8?B?WVZhVjl4YUErZ0ZrekRpbmowSkxWMnRIeHhla0RaZ1NrZncxRi9KLzRsU2VR?=
 =?utf-8?B?ajJPcmxiK2hEK2VvSTN6Z281RE9tRzZCejJ0TmVvQTVXSGFYV2l2QkVCSUs4?=
 =?utf-8?B?SXB6clRGeHNxNCt5ckxuWklJcEdhejduTFNFT3FrVzd2dllSci8reFRic2dD?=
 =?utf-8?B?Yi9ndE95QjdhbnVMdGtkb0VxMTAxcjFNck5FMWVtS0p1SUtJaUg2amxqcjNX?=
 =?utf-8?B?bXArVUVJYjUyN3hWMm9hRFdUak1SOFV4Nnd0UkRSMGYycmlKOVlkeGx3V0pi?=
 =?utf-8?B?N2t4TVc5a2plRFlPOTBCMVNUVFJTS0hqTFZvSTdRVmhNTVFpaWIyNmRPVVdz?=
 =?utf-8?B?bFJ6aFJvb09CRjBaRGhGWFRQTEp6ODIrSDFzTzloeDludjZXMTJWclNjU2c4?=
 =?utf-8?B?b200S21LbElPSmZ2b1BzK1NrNTl0a2VJRWg0K0ZDaEpVcTRKWGxCZz09?=
X-Exchange-RoutingPolicyChecked:
	cR9zie+kmXT7UHdhHAE3TlazyJ9XIC0c71zv/+MRB9J6Xwb4+jzWJvTh0x7j7dVIcz9MICNr21RBqJ0OClZ3TrnmJAnVl8pyyl0/niA6g3Djhcbq0Zx2AvdxI1L0bjojvrCBoQ6Xh/QYH3ACl+p6NkzBaoy1Mkkt9SyiMdFtOP7fINBOQUpWJ6E3ePvsUuMwqBg5B7QpLVkTXIvjH8Uv0naGq+fYzw7V55pBWWObOEXWEtyaWDYR03vH9IgdvLFxCl1LkPKFZi/WwQiRVgqjNs4P0w0TlmCX8F1875QSZC4X39sa1CpEwgv2gha65f3KP+hZKswMvy0LTwg7/IZDvA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nqys1bfjH+oaYLszLDAHgtqmyz2CUb95osqQjRL7sg5XiBb7iPqsSaSudOOdkw+PybF7u1cqcFOdriBDNSUJvgU1olnWGNXGPP1Hj8yISq+R/+LkHHkEktP6+pNXEYmqhp+aKugUbf2DnGC50PHvSbg4LnJynM5XDjFg5d2N2bonlglsZvVi0AWF+tGGG8tMdw0YEIU5SnErvENS/TuowSuZuqatu/jcIgvkRRKy48dalUftmX6ftAoNQplXRar0Dy8X/nSgKrLlrpa6luB1/BH0fJBHVrd4jBWco0UNnTC+gXMxPXDPVaIRpEGLesF0flDwhR7lqGzwqkqDhunZEX6wb1qR71v7kMxFJcd0p/1CNyDOSYUmmYl2/a9T5UIzvoTcuTnwH5y9Bb0JsXrNhUq7+XaTMA42d6EFU03bNwX8q8aMPWDOZHSk37+Aq+tjVUL+DHZUZcFLiSTlq8XrUd+lwCP08W9CLLVY3f3PkJY80Img/ATQyudvGDPs0uK536YcjWpqo2zV67jExu6CwRsLJ+snecfdQDFZN40GlVPodUzYTn80dC/iB2qSyVvuVwE0HCfI8YK13RzevXMNAvnZMTX9EgTKHiwIH5EOn8E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fa56971-4de4-4094-17f4-08df509d81a5
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5380.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:55:52.7179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZM6GaZuBWirHRIJkGySzWVF2VVWbaZKXHABvnkgChxit8YICERnYm6YUQ2w4Dj/0lQmJviwW3R01i5Zl3xBqVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF860E415BA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999 adultscore=0 spamscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020071
X-Proofpoint-GUID: R6q7VjENQC-JKCnLChc8RAH6C0Im8xNh
X-Proofpoint-ORIG-GUID: R6q7VjENQC-JKCnLChc8RAH6C0Im8xNh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MSBTYWx0ZWRfXyv4H1kY+iD35
 33zB34l+2aRcZKYryDZtPQD7Q51yWSyBQFDohzVhNwY6RRoXjQSlWu5xB/0DDUUDU1q4LJ6wCuj
 GRNdFYYfhVryADwN10oXoLM79K7qXQj7X4mh4HniA7kvHmTmLBs3/oNBoV89GmGM/lKyY0pEQl4
 ad2TboXQ1BhobCej5+lyAjhLdiJXenGH1X2biNpQ5qbLTChFRfWErFsK3QEvIN6VxFJIOhfRx7n
 15AISiGOBnL0iUYI1vowcIxbO7e/ZLmFY4pHqFp2em8kujPPrCNlWEK2SeIfW+qTazzuw2tFdMh
 GyC7quB+nn64ZUhu504vN/95YzBG3h2iu81uAcbAiR5S4r2RW/1hNwuAMk3Ylqb/SMk1GdzLZJd
 OCl5tljqkqZI+VqoPIp/x52eHNEyPtph/+/2wGcKAnsx30s55sA6dW+329RtKyMKN3YHWVZcWFZ
 A2NGmo30HuuxOSEpQkqPAD+WULrIUs9o9rqGovbw=
X-Authority-Analysis: v=2.4 cv=F/fC5ahN c=1 sm=1 tr=0 ts=6b105bb8 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=zd2uoN0lAAAA:8
 a=yPCof4ZbAAAA:8 a=wdPEb6rVa4LqVvJmp3oA:9 a=QEXdDO2ut3YA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12100
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MSBTYWx0ZWRfX3/+qJuc3/nGp
 QZwJCAvu2UmJcgqJ4Eu3/YYyhQAwwnRwrHOigqacJbrYNwRKOtzL9Ecgy1Ysl4VApKGhZf8ZdxR
 5stJCjCrybxJpYYLm+AWyMBU6hXwpgLXmjz0dGBNBlEvKa6usztQ

> From: Joerg Roedel <joerg.roedel@amd.com>
> 
> Test direct and legacy SNP launch. Validate VMSA launch updates and
> measure the initial VMSAs before launch finish. Check that GET and SET
> reject requests before successful finish, that a debug-enabled AP
> prevents partial protection, and that the BSP boots from the second
> VMSA after reassociation.
> 
> Round-trip and clear GHCB registration without changing the reset GHCB
> MSR. Reject invalid state requests and verify that SET accepts ordinary
> data backing while VMRUN rejects it. Exercise guest_memfd hole punching,
> memslot replacement and removal, and VMSA reload. Check that SVM reports
> a missing or invalid VMSA through KVM_EXIT_FAIL_ENTRY.
> 
> Codex assisted with test development, comparison with the documented
> ABI, compilation, and checkpatch. Runtime testing requires an SNP host
> with /dev/kvm.
> 
> Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>

Tested-by: Liam Merwick <liam.merwick@oracle.com>
Reviewed-by: Liam Merwick <liam.merwick@oracle.com>


> ---
>   tools/testing/selftests/kvm/Makefile.kvm      |   1 +
>   tools/testing/selftests/kvm/include/x86/sev.h | 101 ++++
>   tools/testing/selftests/kvm/lib/x86/sev.c     |  79 +++
>   .../kvm/x86/sev_snp_direct_vmsa_test.c        | 476 ++++++++++++++++++
>   4 files changed, 657 insertions(+)
>   create mode 100644 tools/testing/selftests/kvm/x86/sev_snp_direct_vmsa_test.c
> 
> diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
> index 283c59d7649c..2086b6e1ee25 100644
> --- a/tools/testing/selftests/kvm/Makefile.kvm
> +++ b/tools/testing/selftests/kvm/Makefile.kvm
> @@ -154,6 +154,7 @@ TEST_GEN_PROGS_x86 += x86/xen_vmcall_test
>   TEST_GEN_PROGS_x86 += x86/sev_dbg_test
>   TEST_GEN_PROGS_x86 += x86/sev_init2_tests
>   TEST_GEN_PROGS_x86 += x86/sev_migrate_tests
> +TEST_GEN_PROGS_x86 += x86/sev_snp_direct_vmsa_test
>   TEST_GEN_PROGS_x86 += x86/sev_smoke_test
>   TEST_GEN_PROGS_x86 += x86/amx_test
>   TEST_GEN_PROGS_x86 += x86/max_vcpuid_cap_test
> diff --git a/tools/testing/selftests/kvm/include/x86/sev.h b/tools/testing/selftests/kvm/include/x86/sev.h
> index dec383e59a47..1def4f9b246b 100644
> --- a/tools/testing/selftests/kvm/include/x86/sev.h
> +++ b/tools/testing/selftests/kvm/include/x86/sev.h
> @@ -31,6 +31,59 @@ enum sev_guest_state {
>   
>   #define GHCB_MSR_TERM_REQ	0x100
>   
> +#define SNP_ACTIVE_SEV_FEATURE	BIT_ULL(0)
> +#define VMSA_PMD_SIZE		BIT_ULL(21)
> +#define VMSA_MIN_GPA		(VMSA_PMD_SIZE + PAGE_SIZE)
> +
> +struct snp_test_vmsa {
> +	struct vmcb_seg es, cs, ss, ds, fs, gs;
> +	struct vmcb_seg gdtr, ldtr, idtr, tr;
> +	u64 pl0_ssp, pl1_ssp, pl2_ssp, pl3_ssp;
> +	u64 u_cet;
> +	u8 reserved_0xc8[2];
> +	u8 vmpl;
> +	u8 cpl;
> +	u8 reserved_0xcc[4];
> +	u64 efer;
> +	u8 reserved_0xd8[104];
> +	u64 xss;
> +	u64 cr4, cr3, cr0, dr7, dr6, rflags, rip;
> +	u64 dr0, dr1, dr2, dr3;
> +	u64 dr0_addr_mask, dr1_addr_mask, dr2_addr_mask, dr3_addr_mask;
> +	u8 reserved_0x1c0[24];
> +	u64 rsp, s_cet, ssp, isst_addr, rax;
> +	u64 star, lstar, cstar, sfmask, kernel_gs_base;
> +	u64 sysenter_cs, sysenter_esp, sysenter_eip, cr2;
> +	u8 reserved_0x248[32];
> +	u64 g_pat, dbgctl, br_from, br_to, last_excp_from, last_excp_to;
> +	u8 reserved_0x298[80];
> +	u32 pkru, tsc_aux;
> +	u64 tsc_scale, tsc_offset;
> +	u8 reserved_0x300[8];
> +	u64 rcx, rdx, rbx, reserved_0x320, rbp, rsi, rdi;
> +	u64 r8, r9, r10, r11, r12, r13, r14, r15;
> +	u8 reserved_0x380[16];
> +	u64 guest_exit_info_1, guest_exit_info_2, guest_exit_int_info, guest_nrip;
> +	u64 sev_features, vintr_ctrl, guest_exit_code, virtual_tom, tlb_id, pcpu_id;
> +	u64 event_inj, xcr0;
> +	u8 reserved_0x3f0[16];
> +	u64 x87_dp;
> +	u32 mxcsr;
> +	u16 x87_ftw, x87_fsw, x87_fcw, x87_fop, x87_ds, x87_cs;
> +	u64 x87_rip;
> +	u8 fpreg_x87[80];
> +	u8 fpreg_xmm[256];
> +	u8 fpreg_ymm[256];
> +} __packed;
> +
> +static_assert(offsetof(struct snp_test_vmsa, vmpl) == 0xca, "VMSA VMPL offset");
> +static_assert(offsetof(struct snp_test_vmsa, rip) == 0x178, "VMSA RIP offset");
> +static_assert(offsetof(struct snp_test_vmsa, sev_features) == 0x3b0, "VMSA SEV features offset");
> +static_assert(offsetof(struct snp_test_vmsa, xcr0) == 0x3e8, "VMSA XCR0 offset");
> +
> +void snp_prepare_vmsa(struct kvm_vcpu *vcpu, struct snp_test_vmsa *vmsa,
> +		      void *entry);
> +
>   static inline bool is_sev_snp_vm(struct kvm_vm *vm)
>   {
>   	return vm->type == KVM_X86_SNP_VM;
> @@ -100,6 +153,30 @@ static inline u64 snp_default_policy(void)
>   	__TEST_ASSERT_VM_VCPU_IOCTL(!ret, #cmd,	ret, vm);		\
>   })
>   
> +static inline int __vcpu_sev_ioctl(struct kvm_vcpu *vcpu, u32 cmd, void *arg)
> +{
> +	union {
> +		struct kvm_sev_cmd c;
> +		unsigned long raw;
> +	} sev_cmd = { .c = {
> +		.id = cmd,
> +		.data = (u64)arg,
> +		.sev_fd = vcpu->vm->arch.sev_fd,
> +	} };
> +	int ret;
> +
> +	ret = __vcpu_ioctl(vcpu, KVM_MEMORY_ENCRYPT_OP, &sev_cmd.raw);
> +	return ret ?: sev_cmd.c.error;
> +}
> +
> +#define vcpu_sev_ioctl(vcpu, cmd, arg)				\
> +({								\
> +	struct kvm_vcpu *__vcpu = (vcpu);				\
> +	int ret = __vcpu_sev_ioctl(__vcpu, cmd, arg);		\
> +								\
> +	__TEST_ASSERT_VM_VCPU_IOCTL(!ret, #cmd, ret, __vcpu->vm);	\
> +})
> +
>   void sev_vm_init(struct kvm_vm *vm);
>   void sev_es_vm_init(struct kvm_vm *vm);
>   void snp_vm_init(struct kvm_vm *vm);
> @@ -144,6 +221,30 @@ static inline void snp_launch_update_data(struct kvm_vm *vm, gpa_t gpa,
>   	vm_sev_ioctl(vm, KVM_SEV_SNP_LAUNCH_UPDATE, &update_data);
>   }
>   
> +static inline void snp_launch_update_vmsa(struct kvm_vm *vm, gpa_t gpa,
> +					  void *vmsa)
> +{
> +	vm_mem_set_private(vm, gpa, PAGE_SIZE);
> +	snp_launch_update_data(vm, gpa, (u64)vmsa, PAGE_SIZE,
> +			       KVM_SEV_SNP_PAGE_TYPE_VMSA);
> +}
> +
> +static inline void snp_get_vcpu_state(struct kvm_vcpu *vcpu,
> +				      struct kvm_sev_snp_vcpu_state *state)
> +{
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_GET_VCPU_STATE, state);
> +}
> +
> +static inline void snp_set_vcpu_state(struct kvm_vcpu *vcpu, gpa_t vmsa_gpa)
> +{
> +	struct kvm_sev_snp_vcpu_state state = {
> +		.vmsa_gpa = vmsa_gpa,
> +		.valid_fields = KVM_SEV_SNP_VCPU_STATE_VMSA_VALID,
> +	};
> +
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_SET_VCPU_STATE, &state);
> +}
> +
>   static inline void sev_dbg_crypt_memory(struct kvm_vm *vm, unsigned int cmd,
>   					void *dst, void *src, unsigned int len)
>   {
> diff --git a/tools/testing/selftests/kvm/lib/x86/sev.c b/tools/testing/selftests/kvm/lib/x86/sev.c
> index 93f916903461..b9fbed4cd7ea 100644
> --- a/tools/testing/selftests/kvm/lib/x86/sev.c
> +++ b/tools/testing/selftests/kvm/lib/x86/sev.c
> @@ -71,6 +71,85 @@ void sev_es_vm_init(struct kvm_vm *vm)
>   	}
>   }
>   
> +static void copy_segment(struct vmcb_seg *dst, const struct kvm_segment *src)
> +{
> +	dst->selector = src->selector;
> +	dst->base = src->base;
> +	dst->limit = src->limit;
> +	dst->attrib = src->type |
> +		(src->s << SVM_SELECTOR_S_SHIFT) |
> +		(src->dpl << SVM_SELECTOR_DPL_SHIFT) |
> +		((src->present && !src->unusable) << SVM_SELECTOR_P_SHIFT) |
> +		(src->avl << SVM_SELECTOR_AVL_SHIFT) |
> +		(src->l << SVM_SELECTOR_L_SHIFT) |
> +		(src->db << SVM_SELECTOR_DB_SHIFT) |
> +		(src->g << SVM_SELECTOR_G_SHIFT);
> +}
> +
> +static void copy_dtable(struct vmcb_seg *dst, const struct kvm_dtable *src)
> +{
> +	dst->base = src->base;
> +	dst->limit = src->limit;
> +}
> +
> +void snp_prepare_vmsa(struct kvm_vcpu *vcpu, struct snp_test_vmsa *vmsa,
> +		      void *entry)
> +{
> +	struct kvm_sregs sregs;
> +	struct kvm_regs regs;
> +
> +	memset(vmsa, 0, PAGE_SIZE);
> +	vcpu_sregs_get(vcpu, &sregs);
> +	vcpu_regs_get(vcpu, &regs);
> +
> +	copy_segment(&vmsa->es, &sregs.es);
> +	copy_segment(&vmsa->cs, &sregs.cs);
> +	copy_segment(&vmsa->ss, &sregs.ss);
> +	copy_segment(&vmsa->ds, &sregs.ds);
> +	copy_segment(&vmsa->fs, &sregs.fs);
> +	copy_segment(&vmsa->gs, &sregs.gs);
> +	copy_dtable(&vmsa->gdtr, &sregs.gdt);
> +	copy_segment(&vmsa->ldtr, &sregs.ldt);
> +	copy_dtable(&vmsa->idtr, &sregs.idt);
> +	copy_segment(&vmsa->tr, &sregs.tr);
> +
> +	vmsa->cpl = sregs.cs.dpl;
> +	/*
> +	 * KVM_GET_SREGS exposes the guest-visible EFER and therefore omits
> +	 * SVME, which KVM normally adds to the hardware VMSA itself.
> +	 */
> +	vmsa->efer = sregs.efer | EFER_SVME;
> +	vmsa->cr4 = sregs.cr4;
> +	vmsa->cr3 = sregs.cr3;
> +	vmsa->cr0 = sregs.cr0;
> +	vmsa->dr7 = 0x400;
> +	vmsa->dr6 = 0xffff0ff0;
> +	vmsa->rflags = regs.rflags;
> +	vmsa->rip = (u64)entry;
> +	vmsa->rsp = regs.rsp;
> +	vmsa->rax = regs.rax;
> +	vmsa->rcx = regs.rcx;
> +	vmsa->rdx = regs.rdx;
> +	vmsa->rbx = regs.rbx;
> +	vmsa->rbp = regs.rbp;
> +	vmsa->rsi = regs.rsi;
> +	vmsa->rdi = regs.rdi;
> +	vmsa->r8 = regs.r8;
> +	vmsa->r9 = regs.r9;
> +	vmsa->r10 = regs.r10;
> +	vmsa->r11 = regs.r11;
> +	vmsa->r12 = regs.r12;
> +	vmsa->r13 = regs.r13;
> +	vmsa->r14 = regs.r14;
> +	vmsa->r15 = regs.r15;
> +	vmsa->g_pat = 0x0007040600070406ULL;
> +	vmsa->sev_features = SNP_ACTIVE_SEV_FEATURE;
> +	/* The selftest compiler and string helpers can use SSE instructions. */
> +	vmsa->xcr0 = XFEATURE_MASK_FP | XFEATURE_MASK_SSE;
> +	vmsa->mxcsr = 0x1f80;
> +	vmsa->x87_fcw = 0x37f;
> +}
> +
>   void snp_vm_init(struct kvm_vm *vm)
>   {
>   	struct kvm_sev_init init = { 0 };
> diff --git a/tools/testing/selftests/kvm/x86/sev_snp_direct_vmsa_test.c b/tools/testing/selftests/kvm/x86/sev_snp_direct_vmsa_test.c
> new file mode 100644
> index 000000000000..be15b43f85cb
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/sev_snp_direct_vmsa_test.c
> @@ -0,0 +1,476 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#include <errno.h>
> +#include <stdlib.h>
> +
> +#include "kvm_util.h"
> +#include "processor.h"
> +#include "sev.h"
> +#include "svm_util.h"
> +
> +#define DIRECT_MARKER	0x444952454354564dULL
> +#define LEGACY_MARKER	0x4c4547414359564dULL
> +#define GHCB_MSR_INFO_MASK	GENMASK_ULL(11, 0)
> +#define GHCB_MSR_SEV_INFO_RESP	0x001
> +
> +struct direct_results {
> +	u64 marker;
> +	u64 initial_ghcb_msr;
> +};
> +
> +static void guest_direct_entry(struct direct_results *results)
> +{
> +	results->initial_ghcb_msr = rdmsr(MSR_AMD64_SEV_ES_GHCB);
> +	results->marker = DIRECT_MARKER;
> +	wrmsr(MSR_AMD64_SEV_ES_GHCB, GHCB_MSR_TERM_REQ);
> +	vmgexit();
> +}
> +
> +static void guest_legacy_entry(u64 *marker)
> +{
> +	*marker = LEGACY_MARKER;
> +	wrmsr(MSR_AMD64_SEV_ES_GHCB, GHCB_MSR_TERM_REQ);
> +	vmgexit();
> +}
> +
> +static void expect_launch_update_vmsa_error(struct kvm_vm *vm, gpa_t gpa,
> +					    void *vmsa, u64 size)
> +{
> +	struct kvm_sev_snp_launch_update update = {
> +		.gfn_start = gpa >> PAGE_SHIFT,
> +		.uaddr = (u64)vmsa,
> +		.len = size,
> +		.type = KVM_SEV_SNP_PAGE_TYPE_VMSA,
> +	};
> +
> +	errno = 0;
> +	TEST_ASSERT_EQ(__vm_sev_ioctl(vm, KVM_SEV_SNP_LAUNCH_UPDATE, &update), -1);
> +	TEST_ASSERT_EQ(errno, EINVAL);
> +}
> +
> +static void exclude_from_normal_launch(struct kvm_vm *vm, gpa_t gpa,
> +				       unsigned int npages)
> +{
> +	struct userspace_mem_region *region;
> +
> +	region = memslot2region(vm, vm->memslots[MEM_REGION_TEST_DATA]);
> +	sparsebit_clear_num(region->protected_phy_pages, gpa >> PAGE_SHIFT, npages);
> +}
> +
> +static void assert_vcpu_terminated(struct kvm_vcpu *vcpu)
> +{
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_SYSTEM_EVENT);
> +	TEST_ASSERT_EQ(vcpu->run->system_event.type, KVM_SYSTEM_EVENT_SEV_TERM);
> +}
> +
> +static void assert_vcpu_entry_failed(struct kvm_vcpu *vcpu)
> +{
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_FAIL_ENTRY);
> +	TEST_ASSERT_EQ(vcpu->run->fail_entry.hardware_entry_failure_reason,
> +		       SVM_EXIT_ERR);
> +}
> +
> +static struct kvm_vm *create_direct_vmsa_vm(unsigned int nr_vcpus,
> +					    void *guest_code,
> +					    struct kvm_vcpu **vcpus)
> +{
> +	struct vm_shape shape = {
> +		.mode = VM_MODE_DEFAULT,
> +		.type = KVM_X86_SNP_VM,
> +	};
> +	struct kvm_vm *vm;
> +	unsigned int i;
> +
> +	vm = __vm_create(shape, nr_vcpus, 0);
> +	vm_enable_cap(vm, KVM_CAP_SNP_DIRECT_VMSA, 0);
> +	for (i = 0; i < nr_vcpus; i++)
> +		vcpus[i] = vm_vcpu_add(vm, i, guest_code);
> +	kvm_arch_vm_finalize_vcpus(vm);
> +
> +	return vm;
> +}
> +
> +static void expect_set_vcpu_state_error(struct kvm_vcpu *vcpu,
> +					struct kvm_sev_snp_vcpu_state *state,
> +					int expected_errno)
> +{
> +	errno = 0;
> +	TEST_ASSERT_EQ(__vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_SET_VCPU_STATE, state), -1);
> +	TEST_ASSERT_EQ(errno, expected_errno);
> +}
> +
> +static void expect_vcpu_state_unavailable(struct kvm_vcpu *vcpu,
> +					  struct kvm_sev_snp_vcpu_state *state,
> +					  int expected_errno)
> +{
> +	errno = 0;
> +	TEST_ASSERT_EQ(__vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_GET_VCPU_STATE, state), -1);
> +	TEST_ASSERT_EQ(errno, expected_errno);
> +	expect_set_vcpu_state_error(vcpu, state, expected_errno);
> +}
> +
> +static void test_direct_vmsa(void)
> +{
> +	struct snp_test_vmsa *vmsas, *selected_vmsa;
> +	struct kvm_sev_snp_vcpu_state state = {};
> +	struct kvm_mp_state mp_state = {
> +		.mp_state = KVM_MP_STATE_UNINITIALIZED,
> +	};
> +	struct kvm_guest_debug debug = {
> +		.control = KVM_GUESTDBG_ENABLE | KVM_GUESTDBG_SINGLESTEP,
> +	};
> +	struct kvm_sev_snp_launch_finish finish = {};
> +	struct kvm_vcpu *vcpus[2];
> +	struct kvm_vcpu *vcpu, *ap;
> +	struct kvm_vm *vm;
> +	struct direct_results *results;
> +	gva_t marker_gva;
> +	gpa_t vmsa_gpa;
> +
> +	vm = create_direct_vmsa_vm(ARRAY_SIZE(vcpus), guest_legacy_entry, vcpus);
> +	vcpu = vcpus[0];
> +	ap = vcpus[1];
> +	/* Restore normal AP state after vm_vcpu_add() makes it runnable. */
> +	vcpu_mp_state_set(ap, &mp_state);
> +	marker_gva = vm_alloc_shared(vm, PAGE_SIZE, KVM_UTIL_MIN_VADDR,
> +				     MEM_REGION_TEST_DATA);
> +	results = addr_gva2hva(vm, marker_gva);
> +	vcpu_args_set(vcpu, 1, marker_gva);
> +
> +	vmsa_gpa = ____vm_phy_pages_alloc(vm, 2, VMSA_MIN_GPA,
> +					vm->memslots[MEM_REGION_TEST_DATA], true, false);
> +	TEST_ASSERT(vmsa_gpa & (VMSA_PMD_SIZE - 1), "unsafe VMSA GPA");
> +	vmsas = aligned_alloc(PAGE_SIZE, 2 * PAGE_SIZE);
> +	TEST_ASSERT(vmsas, "Failed to allocate VMSA source pages");
> +	selected_vmsa = (void *)vmsas + PAGE_SIZE;
> +	snp_prepare_vmsa(vcpu, &vmsas[0], guest_legacy_entry);
> +	snp_prepare_vmsa(vcpu, selected_vmsa, guest_direct_entry);
> +
> +	snp_vm_launch_start(vm, snp_default_policy());
> +	vm_mem_set_private(vm, vmsa_gpa, 2 * PAGE_SIZE);
> +	expect_launch_update_vmsa_error(vm, vmsa_gpa, vmsas, 2 * PAGE_SIZE);
> +
> +	vmsas[0].vmpl = 1;
> +	expect_launch_update_vmsa_error(vm, vmsa_gpa, vmsas, PAGE_SIZE);
> +	vmsas[0].vmpl = 0;
> +	vmsas[0].sev_features = 0;
> +	expect_launch_update_vmsa_error(vm, vmsa_gpa, vmsas, PAGE_SIZE);
> +	vmsas[0].sev_features = SNP_ACTIVE_SEV_FEATURE;
> +
> +	snp_launch_update_vmsa(vm, vmsa_gpa, vmsas);
> +	snp_launch_update_vmsa(vm, vmsa_gpa + PAGE_SIZE, selected_vmsa);
> +	exclude_from_normal_launch(vm, vmsa_gpa, 2);
> +	snp_vm_launch_update(vm);
> +
> +	state.valid_fields = KVM_SEV_SNP_VCPU_STATE_VMSA_VALID;
> +	state.vmsa_gpa = vmsa_gpa;
> +	expect_vcpu_state_unavailable(vcpu, &state, EINVAL);
> +	memset(results, 0, sizeof(*results));
> +	assert_vcpu_entry_failed(vcpu);
> +	TEST_ASSERT_EQ(results->marker, 0);
> +
> +	/* A debug-enabled AP must not cause partial protection of the BSP. */
> +	vcpu_ioctl(ap, KVM_SET_GUEST_DEBUG, &debug);
> +	TEST_ASSERT_EQ(__vm_sev_ioctl(vm, KVM_SEV_SNP_LAUNCH_FINISH, &finish), -1);
> +	TEST_ASSERT_EQ(errno, EINVAL);
> +	debug.control = 0;
> +	vcpu_ioctl(ap, KVM_SET_GUEST_DEBUG, &debug);
> +	snp_vm_launch_finish(vm);
> +
> +	/* Rebind to the second VMSA and register a GHCB in the same request. */
> +	snp_set_vcpu_state(vcpu, vmsa_gpa);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_VMSA_VALID);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, vmsa_gpa);
> +	TEST_ASSERT_EQ(state.ghcb_gpa, 0);
> +
> +	state.valid_fields |= KVM_SEV_SNP_VCPU_STATE_GHCB_VALID;
> +	state.vmsa_gpa = vmsa_gpa + PAGE_SIZE;
> +	state.ghcb_gpa = PAGE_SIZE;
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_SET_VCPU_STATE, &state);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_VMSA_VALID |
> +		       KVM_SEV_SNP_VCPU_STATE_GHCB_VALID);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, vmsa_gpa + PAGE_SIZE);
> +	TEST_ASSERT_EQ(state.ghcb_gpa, PAGE_SIZE);
> +
> +	vcpu_mp_state_get(ap, &mp_state);
> +	TEST_ASSERT_EQ(mp_state.mp_state, KVM_MP_STATE_UNINITIALIZED);
> +	assert_vcpu_terminated(vcpu);
> +	TEST_ASSERT_EQ(results->marker, DIRECT_MARKER);
> +	TEST_ASSERT_EQ(results->initial_ghcb_msr & GHCB_MSR_INFO_MASK,
> +		       GHCB_MSR_SEV_INFO_RESP);
> +
> +	state.valid_fields = KVM_SEV_SNP_VCPU_STATE_GHCB_VALID;
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_SET_VCPU_STATE, &state);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_GHCB_VALID);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, 0);
> +	TEST_ASSERT_EQ(state.ghcb_gpa, PAGE_SIZE);
> +
> +	free(vmsas);
> +	kvm_vm_free(vm);
> +}
> +
> +static void test_ghcb_registration(void)
> +{
> +	struct kvm_sev_snp_vcpu_state state = {};
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +
> +	vm = create_direct_vmsa_vm(1, guest_legacy_entry, &vcpu);
> +	snp_vm_launch_start(vm, snp_default_policy());
> +	snp_vm_launch_update(vm);
> +	snp_vm_launch_finish(vm);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, 0);
> +
> +	state.valid_fields = KVM_SEV_SNP_VCPU_STATE_GHCB_VALID;
> +	state.ghcb_gpa = PAGE_SIZE;
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_SET_VCPU_STATE, &state);
> +	memset(&state, 0, sizeof(state));
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_GHCB_VALID);
> +	TEST_ASSERT_EQ(state.ghcb_gpa, PAGE_SIZE);
> +
> +	state.ghcb_gpa = 0;
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	state.ghcb_gpa = GHCB_MSR_TERM_REQ;
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	state.ghcb_gpa = BIT_ULL(63);
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_GHCB_VALID);
> +	TEST_ASSERT_EQ(state.ghcb_gpa, PAGE_SIZE);
> +
> +	state.valid_fields = 0;
> +	vcpu_sev_ioctl(vcpu, KVM_SEV_SNP_SET_VCPU_STATE, &state);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, 0);
> +	TEST_ASSERT_EQ(state.ghcb_gpa, 0);
> +	kvm_vm_free(vm);
> +}
> +
> +static void test_failed_launch_finish(void)
> +{
> +	struct kvm_sev_snp_vcpu_state state = {
> +		.valid_fields = KVM_SEV_SNP_VCPU_STATE_GHCB_VALID,
> +		.ghcb_gpa = PAGE_SIZE,
> +	};
> +	struct kvm_sev_snp_launch_finish finish = {
> +		.id_block_en = 1,
> +		.id_block_uaddr = -1ULL,
> +	};
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +
> +	vm = create_direct_vmsa_vm(1, guest_legacy_entry, &vcpu);
> +	snp_vm_launch_start(vm, snp_default_policy());
> +	snp_vm_launch_update(vm);
> +
> +	/* Bad ID data fails after the vCPU has already been protected. */
> +	errno = 0;
> +	TEST_ASSERT_EQ(__vm_sev_ioctl(vm, KVM_SEV_SNP_LAUNCH_FINISH, &finish), -1);
> +	TEST_ASSERT_EQ(errno, EFAULT);
> +	expect_vcpu_state_unavailable(vcpu, &state, EINVAL);
> +	assert_vcpu_entry_failed(vcpu);
> +	kvm_vm_free(vm);
> +}
> +
> +static void test_vmsa_memslot_replacement(void)
> +{
> +	const gpa_t gpa = BIT_ULL(32) + PAGE_SIZE;
> +	const u32 slot = 10;
> +	struct kvm_sev_snp_vcpu_state state;
> +	struct snp_test_vmsa *vmsa;
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +
> +	vm = create_direct_vmsa_vm(1, guest_legacy_entry, &vcpu);
> +	vmsa = aligned_alloc(PAGE_SIZE, PAGE_SIZE);
> +	TEST_ASSERT(vmsa, "Failed to allocate a VMSA source page");
> +	snp_prepare_vmsa(vcpu, vmsa, guest_legacy_entry);
> +	snp_vm_launch_start(vm, snp_default_policy());
> +
> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, gpa, slot, 1,
> +				    KVM_MEM_GUEST_MEMFD);
> +	snp_launch_update_vmsa(vm, gpa, vmsa);
> +	snp_vm_launch_update(vm);
> +	snp_vm_launch_finish(vm);
> +	snp_set_vcpu_state(vcpu, gpa);
> +
> +	/* SET can fault in a new page after hole punching. */
> +	vm_guest_mem_punch_hole(vm, gpa, PAGE_SIZE);
> +	snp_set_vcpu_state(vcpu, gpa);
> +	assert_vcpu_entry_failed(vcpu);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_VMSA_VALID);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, gpa);
> +
> +	vm_mem_region_delete(vm, slot);
> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, gpa, slot, 1,
> +				    KVM_MEM_GUEST_MEMFD);
> +	vm_mem_set_private(vm, gpa, PAGE_SIZE);
> +	/* GET still reports the association while reload is pending. */
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_VMSA_VALID);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, gpa);
> +
> +	/* The replacement page is ordinary data and fails guest entry. */
> +	assert_vcpu_entry_failed(vcpu);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_VMSA_VALID);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, gpa);
> +
> +	vm_mem_region_delete(vm, slot);
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	/* With no slot to resolve, reload clears the tracked GPA. */
> +	assert_vcpu_entry_failed(vcpu);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, 0);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, 0);
> +
> +	free(vmsa);
> +	kvm_vm_free(vm);
> +}
> +
> +static void test_invalid_requests(void)
> +{
> +	const gpa_t shared_gpa = BIT_ULL(32) + PAGE_SIZE;
> +	struct kvm_sev_snp_vcpu_state state = {
> +		.valid_fields = KVM_SEV_SNP_VCPU_STATE_VMSA_VALID,
> +	};
> +	struct kvm_sev_snp_launch_update update = {
> +		.len = PAGE_SIZE,
> +		.type = KVM_SEV_SNP_PAGE_TYPE_ZERO,
> +	};
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +	gpa_t private_gpa;
> +
> +	vm = vm_create_with_one_vcpu(&vcpu, guest_legacy_entry);
> +	expect_vcpu_state_unavailable(vcpu, &state, ENOTTY);
> +	kvm_vm_free(vm);
> +
> +	vm = create_direct_vmsa_vm(1, guest_legacy_entry, &vcpu);
> +	snp_vm_launch_start(vm, snp_default_policy());
> +	private_gpa = ____vm_phy_pages_alloc(vm, 1, VMSA_MIN_GPA,
> +					    vm->memslots[MEM_REGION_TEST_DATA], true, false);
> +	TEST_ASSERT(private_gpa & (VMSA_PMD_SIZE - 1), "unsafe VMSA GPA");
> +	vm_mem_set_private(vm, private_gpa, PAGE_SIZE);
> +	update.gfn_start = private_gpa >> PAGE_SHIFT;
> +	vm_sev_ioctl(vm, KVM_SEV_SNP_LAUNCH_UPDATE, &update);
> +	exclude_from_normal_launch(vm, private_gpa, 1);
> +	snp_vm_launch_update(vm);
> +	snp_vm_launch_finish(vm);
> +
> +	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, shared_gpa, 10, 1, 0);
> +
> +	state.vmsa_gpa = private_gpa;
> +	state.pad[4] = 1;
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	state.pad[4] = 0;
> +	state.valid_fields |= BIT_ULL(2);
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	state.valid_fields &= ~BIT_ULL(2);
> +	state.vmsa_gpa = private_gpa + 1;
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	state.vmsa_gpa = VMSA_PMD_SIZE;
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +	state.vmsa_gpa = BIT_ULL(63) + PAGE_SIZE;
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +
> +	/* Failed VMSA lookup must leave the GHCB registration unchanged. */
> +	state.vmsa_gpa = shared_gpa;
> +	state.ghcb_gpa = PAGE_SIZE;
> +	state.valid_fields |= KVM_SEV_SNP_VCPU_STATE_GHCB_VALID;
> +	expect_set_vcpu_state_error(vcpu, &state, EFAULT);
> +
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, 0);
> +	TEST_ASSERT_EQ(state.ghcb_gpa, 0);
> +
> +	/* SET accepts existing data backing.  VMRUN checks the RMP VMSA bit. */
> +	snp_set_vcpu_state(vcpu, private_gpa);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, KVM_SEV_SNP_VCPU_STATE_VMSA_VALID);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, private_gpa);
> +	assert_vcpu_entry_failed(vcpu);
> +
> +	kvm_vm_free(vm);
> +}
> +
> +static void test_direct_vmsa_capability(void)
> +{
> +	struct kvm_enable_cap cap = {
> +		.cap = KVM_CAP_SNP_DIRECT_VMSA,
> +	};
> +	struct vm_shape shape = {
> +		.mode = VM_MODE_DEFAULT,
> +		.type = KVM_X86_SNP_VM,
> +	};
> +	struct kvm_vm *vm;
> +
> +	vm = vm_create_barebones();
> +	TEST_ASSERT_EQ(__vm_enable_cap(vm, KVM_CAP_SNP_DIRECT_VMSA, 0), -1);
> +	TEST_ASSERT_EQ(errno, EINVAL);
> +	kvm_vm_free(vm);
> +
> +	vm = __vm_create(shape, 1, 0);
> +	TEST_ASSERT_EQ(__vm_enable_cap(vm, KVM_CAP_SNP_DIRECT_VMSA, 1), -1);
> +	TEST_ASSERT_EQ(errno, EINVAL);
> +	cap.args[3] = 1;
> +	TEST_ASSERT_EQ(__vm_ioctl(vm, KVM_ENABLE_CAP, &cap), -1);
> +	TEST_ASSERT_EQ(errno, EINVAL);
> +	cap.args[3] = 0;
> +	cap.flags = 1;
> +	TEST_ASSERT_EQ(__vm_ioctl(vm, KVM_ENABLE_CAP, &cap), -1);
> +	TEST_ASSERT_EQ(errno, EINVAL);
> +	vm_enable_cap(vm, KVM_CAP_SNP_DIRECT_VMSA, 0);
> +	vm_vcpu_add(vm, 0, guest_legacy_entry);
> +	TEST_ASSERT_EQ(__vm_enable_cap(vm, KVM_CAP_SNP_DIRECT_VMSA, 0), -1);
> +	TEST_ASSERT_EQ(errno, EINVAL);
> +	kvm_vm_free(vm);
> +}
> +
> +static void test_legacy_launch(void)
> +{
> +	struct kvm_sev_snp_vcpu_state state;
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +	gva_t marker_gva;
> +	u64 *marker;
> +
> +	vm = vm_sev_create_with_one_vcpu(KVM_X86_SNP_VM, guest_legacy_entry, &vcpu);
> +	marker_gva = vm_alloc_shared(vm, PAGE_SIZE, KVM_UTIL_MIN_VADDR,
> +				     MEM_REGION_TEST_DATA);
> +	marker = addr_gva2hva(vm, marker_gva);
> +	vcpu_args_set(vcpu, 1, marker_gva);
> +	vm_sev_launch(vm, snp_default_policy(), NULL);
> +	snp_get_vcpu_state(vcpu, &state);
> +	TEST_ASSERT_EQ(state.valid_fields, 0);
> +	TEST_ASSERT_EQ(state.vmsa_gpa, 0);
> +	expect_set_vcpu_state_error(vcpu, &state, EINVAL);
> +
> +	*marker = 0;
> +	assert_vcpu_terminated(vcpu);
> +	TEST_ASSERT_EQ(*marker, LEGACY_MARKER);
> +	kvm_vm_free(vm);
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	TEST_REQUIRE(kvm_check_cap(KVM_CAP_SNP_VCPU_STATE));
> +	TEST_REQUIRE(kvm_check_cap(KVM_CAP_SNP_DIRECT_VMSA));
> +	TEST_ASSERT(sizeof(struct snp_test_vmsa) <= PAGE_SIZE, "VMSA structure is too large");
> +
> +	test_direct_vmsa_capability();
> +	test_ghcb_registration();
> +	test_failed_launch_finish();
> +	test_vmsa_memslot_replacement();
> +	test_invalid_requests();
> +	test_direct_vmsa();
> +	test_legacy_launch();
> +	return 0;
> +}
> -- 
> 2.53.0
> 
