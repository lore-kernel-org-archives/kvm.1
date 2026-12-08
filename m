Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.155.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744421;
	b=QWrbnPejS39ph5OxkxqtTZfZ8WkQp7Oilxofyi6qnK1b5tsDw4U/L2RxIRZiYar7gLv2
	 SfNjy2xRAQu7Zc45ZePqILCGPzcrRj9oTkazGI6x1dZMJ7yuaiwNAoOisn6BrXlk3IBNB
	 nlWvXUF5Y3XWlBbd1wKnz0U0Mw5gXee/f82NWI/DPT0POcOsKbDnQutWnoL7A40GFo7PF
	 AUgpCsqPrLxkBKlfbIrqKTZFQWp6CB9fYlmddBDGh5mFW3wh/IDGV1OGZVVwt7KcBue/5
	 00Sd53TQ6QcliZ5tf84BYwZmGwocBDWJZR7TsTKNB4MHi0kcK0lRjtQfK2i+eZ7N17w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 x-proofpoint-crosstenant:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=GXnA1poYPDY/Lvqb6jww+s+CQvmIS3HMcAvQx0Qi/3I=;
	b=M3awChYtTguuKyBO2RthrWCM514a6bMrE8kaWxTIzuf4Eyv4Q6UKkl2+91LdutpGnxgL
	 ink+BZRIKROeroOSK1RKAe4VH4V6BIkqnDO9Vd76E27USY+GGlW6vp1Eoydy5ke5p5RrZ
	 6HMu7ja205RhKX0SOQFiuG+ShKzZMfietZ0n1SRNZuhRa4FLn6vOP91Z+FYA4g8m66aK4
	 sKm1BSF2y3Ow/oNyk2qiO61PkmNSBstI9EnwfjB0SrX62IHsbSYcdP7SDO7eDGKZngvwf
	 TRnND2jjyEnQuIKY4HEJj4DDFkuYLWUHhQ16MfjWEF8t70c2nQj1P3cK8cxzc1mYcCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nutanix.com;
	spf=pass smtp.mailfrom=nutanix.com;
	dkim=pass header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=VhGCv5O8;
	dkim=pass header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=YtxqAGlo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.155.12
Received: from mx0b-002c1b01.pphosted.com (mx0b-002c1b01.pphosted.com [148.163.155.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40862606A32F
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40862606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nutanix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nutanix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=VhGCv5O8;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=YtxqAGlo
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
	by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjogC168056;
	Tue, 8 Dec 2026 07:39:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint20171006; bh=GXnA1poYPDY/Lvqb6jww+s+CQvmIS3HMcAvQx0Qi/
	3I=; b=VhGCv5O8Z816+yPRocJw2yx8bfVdGD2yLfh638FXFZsDFMDwSyPNG/nVi
	70EtvtxM/sORW0l8d+4No0rJWSnzKa1cRgcZpTkBH2fPfxKVammEWtRefDo5KyIk
	T1V4oljB5tBG4mXlmhmQg3eni+YxeGRMUYUkezvscoredisbr8fqNtpObuwwtmj3
	CB3a6xSJWRDQdg0vPEGEu8PGBmD5qHz19yFDKKiWxZPU/qtJMNpWuAfRiaMYR99/
	AnR/ZRBn/ZhVNrbLS+vT/bqWkbBTrZ7EqeIJTORN9MJ8/m17q55SuwFDUDtkaONt
	wZpXa0doQrQn3DQvFM9GjFGP1/geg==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023088.outbound.protection.outlook.com [40.93.201.88])
	by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-6
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:39:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k63cfBo9mlZ7K8ryficrAai92L1GasBQw9Xkq10dx2YlYO5+o1irqiQ9heWLKNbwbrfJNUchE7+v2bgtfxiTcivqtDHzIWWn5vwzycGnS3VYaKl9U+8zEa0nBhewQRNgDccA0Z2xmfzTcPrlX/T2p2ciQxmjIH61haKFZUuBouriIFUTWhuBM+6TKx7gklAPVtLY5LLmftiJW46JMvP8vnMqOdKvBuciSvsVwaq/8/MRH6lb9j+J1kG6CVZ07/AFyjNuth9EGb8gYKnwKJdUT3qEd3eos5qTaUCxeOYw8/0pYRHNETWyV8hH+G1//u1M+bCABrfoaFESa9gv0FyVdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GXnA1poYPDY/Lvqb6jww+s+CQvmIS3HMcAvQx0Qi/3I=;
 b=RzxumOXJc0dUPMkoJ5iMVxyVw4DG3fuj1Hn0Y/JRF4nSglQ2MFeb1sltxYWy6VLWyfULUOlW2hTUn2HgMsZ3ga6LgcNVCZD2M2uyMmqdVOqpjXCcXjVxRspWJmbnwZvVOiMNxZ6aI0CyWmYt03xICJeSxQHkF3ehBp8pFdruQ+1mPIrASbioyzfcyhvJgv++yNP2RDnfw7LpXQNqqhxTPkukzDea6FSb2Pr7P/SRQhddZPgS9e98Vrh/iSHj171hFvi5g5q5pPkf8Hs4hrIbFm3t9YQ4A6ikrDXhxdJtckdrIcY8RaU6uyhSMrnf2nE+cOSzK9AF4QQeIibGO2q2Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GXnA1poYPDY/Lvqb6jww+s+CQvmIS3HMcAvQx0Qi/3I=;
 b=YtxqAGloCXlHaF2T8klWfi3c7tGYGHJZ101htkFSxLL3v1KdT1GUuyzIgd+jQg6p9KyB1hNdLwAhhiGugd5jVQED86Lu3QALqO5BYAe1rN4VknhpwX0lGr4CtGZIwU/DDDFgEABZgU+NeFFeKkwj81KLV9nm1rkeTECKU7e7wsInZaM51X23aAAmAaYgXvujBhd9jx/h5o9elq0tcJqhMwtcUmBH1KP9tCCQKBMkWSYIDTApABfC0fQM5QbFIsYEf/cFbNsXdioLoikYjOBdhx/aKD+MbKt3Vb04+LdwlApxAWNcvwkQBqLFthIGwJmShs33PDrY6qzEZDbG/chpjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:56 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:56 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
        eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
        pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
        eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
        skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
        jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
        Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 05/21] target/arm: let SYSREG_ props drive KVM vCPU init features
Date: Tue,  8 Dec 2026 15:39:20 +0000
Message-ID: <20261208153936.1773531-6-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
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
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: e15991f1-55a2-4464-eea1-08df55418257
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261026135527099003|261026140227099003|261026121527099003|261022105027099003|261026130827099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261021130227099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	zidgJRWsElkIkL/7Njva/1/nNnCbLKG8L9+amcs9hL5rFuzSkEja2hY5NYLAAkQ030Dy366LLX0uaQPEGQQnat60B2CzwE/A/zg/ANB433UsCV3nqXq58tlHV6mANIkTw89XPryQt1PwJ+6XfcAAZMPvZVjDpI0js2ihMjLMCvzAalsY4T0GO/TMZvaVmByv9Q7+hnhHFQrBvHk4DzogqX1+e1XlG6un+PjgbhGoVhOZoO8rTGGGLMeEtL1EYh39/Tzxdd+kw3+MOd2RGqg2CKcqQFI+TJqr/IlSaJSTvgPO64kFNM2ZC1CB/mzdIXsUCe2yAG54uheORmEKJ3rbt0LRPihcmB94WNiqt0WBBO33UaMfvT1s8fhZuRsHNU3XlwL4NZjbTUyolGKxEvZzcCh8mhPdX8+jD1lYqDlt0lFLCSFLGoitNB/gZigZC0Vl1jGPNcN3gMLUzt2VovpKIn05jxbWQHqPzIFva0G8EeA+D6HlE14HwygKkR8RdjlRyfZkyxv9mtGgeUvLJU25DFTZl85crhga4hgxBXZBLCk7yWQaghiRwxUT0oaSzvl+CavTfaTF8iCG89Sw7k+Ee1YqViwiTHsd4wUjfPVjosq4go8HwWAv9DfnN6rK5QKoSV4QShSYIKDDXQ+0PsCrITdAzYn+kZLqih1Pobf3kOg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR02MB7564.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026135527099003)(261026140227099003)(261026121527099003)(261022105027099003)(261026130827099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021130227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?V4HJ90RpXCjVxOJ4VC1CF5QS22Uir/FAE8WlVpraiTugmW9qnHeRSDYnQ5a4?=
 =?us-ascii?Q?UO9jKFi7/J6nC8dGWHXpwZCfI+3CXlyCH58lagwWiF39YvHVNvdzE7SbVx0d?=
 =?us-ascii?Q?yBjBQgua3SRQXTN9XnxJBhsjP2DicpzVp3aDQuQWQ2T09jacNMa8+pbHZtmT?=
 =?us-ascii?Q?NZYsbmHeZUL2b75JO9SJD+NJY3egMHUJ2HYFvAnt4sP1J0WiFLQnc0/owhQj?=
 =?us-ascii?Q?Mg9z4qOjpAyjaFZ7AbnxxOAihi3/syJ14KGG0BK3lyat6csyXkHLo4SKbZDn?=
 =?us-ascii?Q?BCBfHpVVzyrLhCTLz7+cZhtcPVuNgz2Ho6DwXSJ1nBe/IAhgKlWB9MMF1Bqx?=
 =?us-ascii?Q?kKYjehXmLRs4nfRWSnrYh7hJsOqlP6exxVRRkT1QAeqisEGC7Y6r1X3x4aLE?=
 =?us-ascii?Q?RwZevrM6Nqvh9Z2IaI8s9BDcMTXEj0zNhYmeItig7KoAAvNXS0jVEmd+Ac+O?=
 =?us-ascii?Q?F+o6RVgEvL6NNQvewUyIeQsbgt+qIoRkoEkmIpZMmtQMIh+Zikh7V3mGIsHi?=
 =?us-ascii?Q?3iBnU41PNG9sV42x8mfBo07IhyR8Qnw++1Nw7OUQkjUt1Lgh6b+tny0DKaKf?=
 =?us-ascii?Q?n2jXzKHwsfYNmDUoBpvxrtakjR1gaQuY6R2w7xksm5raDjrgM1LBYQLn/RKK?=
 =?us-ascii?Q?GaGAfrFi+y6dyXjGB/RAj9I3u5NMfXrQuAsgPI0y9YvJ544AebcKAI0rS8Pm?=
 =?us-ascii?Q?qc7dSpYsy2jyCpfltNWQJp8pdj7nb7j1e2EDn11JcviwlzpgMpzSG68ow43f?=
 =?us-ascii?Q?aSbnuvuJt3IfqVg7Zi8n3vqydbr20Vg1+GeL7QAX2Y7uLGb8esjpmoVK6zHW?=
 =?us-ascii?Q?XCBJyorPqmSH9e7MYCaZJ3RqxLtw6f4sUeKVIi+R+xlSjewwMYO9Brz0iPJq?=
 =?us-ascii?Q?RLiUkOHAbLTHpNBSvjwJcK3YkqRCdBmrQFSOIHMzlvop3y1aGPkkG2agoztG?=
 =?us-ascii?Q?gA5x8+AsvhDDnjOEb/OYmm9L1CAhvUsCS4GMODO+PjcQmp7wJo9mjkuc3cQF?=
 =?us-ascii?Q?1H/H2z/PZ75hXJ7SiyvsaQZ3bcf2IzlfHH2T98f4D/tjD/bJ8ZAQC6qz9jka?=
 =?us-ascii?Q?sCrc/64+kUARZY4iD2ak3cOAnXZUUqKhLX1jQCMS65Z+aX3ggLOz6682OJzO?=
 =?us-ascii?Q?HK4p1VFVcUIFAbARiVEHocvOMGhvamC3dIpz15gtE4HLozSr53ucGgeAg7yi?=
 =?us-ascii?Q?evOrxvIP91UEH4jfmXaOVjdH0hClNtjqBj8OsLB7q+fHaDjRQc5Pwrx9xgZu?=
 =?us-ascii?Q?SR9XqcKvyTv7u3RR3A22w+kz/LjWYRjpnKLh7KYM5ThHmUdIOEb1tU5P/CQO?=
 =?us-ascii?Q?SE9TcAj1FXV3MWcYkly7HUMocaWPjxMMhqzt9ZGykYVo9FwomoXepvZ1xU/E?=
 =?us-ascii?Q?P4GAo1Xv9/Q5ZoIyiUVNPndlaoqFEuVn1FCYdaxUln54oyIJRH8uMxmy5772?=
 =?us-ascii?Q?N7Yg230L/aXiCRZ5bdPCqpCYKQ+dbpq3VySgvVxmTotvjLL7uCGPiTcuAoBT?=
 =?us-ascii?Q?khOOwJBKWDrDyF7K8plZy0OidTVMlQmlbIiqmdLp/WfAA/9jB7t0gBzEF2Vd?=
 =?us-ascii?Q?JaMbZtREkmnwU4Xlq8RlUkDZVumdreLKhEfwFDBxSRkCZgcuELl8FBua29hU?=
 =?us-ascii?Q?q9TL5Mct8eMU8Wa5+T8r1mG0P+uG83SdB5Lb5uft1pNIjJg4StNC6FfoGqK+?=
 =?us-ascii?Q?nV1P8vy8jTJZnEp7ygr9uXp9du+lPbS9R0bslLdQlY2vm6G6R92QlWcM8bJN?=
 =?us-ascii?Q?FENJpKMbFQO3VEYJjN72XTh3cmBQY2Y=3D?=
X-Exchange-RoutingPolicyChecked:
	QI/r8CofzCw+XohEcfTKiOdXZ77fwM8COyYFslSAqp78b+rBTOyp90/TkihGsrl+vtA8ScsovlZkhdY2wdT4i8pVbYbtwFcndsm83uUIbaJjlcG0YNUpmDVtT5vr0ajxuS/vO44QgWBwz+YFicK4+/LTjllrO7xcO7VcjgKQombCRJ8oCee3+1374N3tTWGaPRwoQ3b+TnKQl79oJs2PKgtWgDceCtPU0EVKM0DWaIAr4VCsndn3R9oTNu+44wSIKFZZAx7nzPLVX9NHYHVbs2YL1OiPTqkb9FxpLCgo9iqtCi43fsgS4aOZs0y0JhQUC48RsaAAOHQuuZ5qCZoauQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e15991f1-55a2-4464-eea1-08df55418257
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:55.9227
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TnQq7csl03Sqoa/1O4jM4DMOYSENjjzB6sjjghM1Nme8CZ1PI/2vjjokLzJhaBin8y0Hd9YlDJfnWgIJLPdwo3+l8+KZUUFYh9myAB2k0iE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXzyAnD6QG3QTy
 h4G1VJscVFAuH2uRZ/c0j1UuutnEyIrhrcYtc9PhauKv/Q38h7tukAWODjc0DUiWpJg+dzCb0/Y
 gZxvThCbZ9dEvnizHLprolemooSuNck=
X-Proofpoint-ORIG-GUID: z1M4DNOJ_7dioy1eXcykef9M_6h40x7C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX6x35XarK/WjT
 s/ma6z0lLwtdHNvSgJXwADXtbGtVmpEOpvi+hO73lx0lcZ6nXDmBulGb4d7b5/w6d0R441kCut/
 UTiu4au6qxfAccIRvl0mr2o2SrijT2hE37BJXhqBLnQTV+xRsnFqe+Nc21lAsvilv7yTxvYh1a3
 KIMxXRqBkXbVxQ26lPsZOJFkA6KqGw8ZRo1jb6Vu1ttLi+2JR9e5ELrOKGBQAXJNssDI0maWCN9
 ToWtFBtlP8O6uY+GihNWMd4XTF6EY91uswYzonpiw+Shw2k9l64uD4THzE3imqvOSzRdCxGrs6B
 nf3bDR2dM3FsVV9vQxvEr3i27uPyu9dTtbls9MQ97ZPOgjLAki3TOcsmfIRDlFofQfD2KBDp2Cw
 Z+6r3gXJAcV/2aNeTKWzMMmKlVRipNd1dNWwa6h/TRY62aVTnwFfZW5c3ejuYa4IOc0/LcINc1n
 T99NhkaiLWL4zT0o5yw==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824cf cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=cfF3nIVP-ECS7UMmBGQA:9
X-Proofpoint-GUID: z1M4DNOJ_7dioy1eXcykef9M_6h40x7C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe

Legacy CPU properties such as pmu, pauth and sve determine which
feature flags QEMU passes to KVM_ARM_VCPU_INIT. These features are
enabled in KVM through those init flags, and currently SYSREG_ props
are only applied to KVM after the vCPU has been created, so they cannot
affect these flags.

This is an effort in generalizing SYSREG_ infra as that seems to be the
future while also helping named CPU models as they struggle with these
kinds of fields as they really do need to provide a field value and not
coarse-grained legacy property state.

To achieve this, before the aarch64 CPU features are finalized, peek
into the set SYSREG_ props and sync legacy property state to them.
Hence, if set, SYSREG_ props will take precedence over the legacy props.

Note, that this is only for -cpu properties and not -machine properties
(mte, virtualization). Legacy machine properties are still
authoritative and conflicting SYSREG_ values are rejected in that case.

Examples with KVM and -cpu host:
  pmu=on/off,pauth=on/off,sve=on/off
    -> works same as before

  pmu=off,SYSREG_ID_AA64DFR0_EL1_PMUVer=1
    -> PMU is enabled

  SYSREG_ID_AA64ISAR1_EL1_APA=0,SYSREG_ID_AA64ISAR1_EL1_GPA=0
    -> pauth is disabled, on a host implementing QARMA5

  SYSREG_ID_AA64PFR0_EL1_SVE=0
    -> SVE is disabled

query-cpu-model-expansion now also sets SYSREG_ props before finalize
for these SYSREG_ props to take effect.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 target/arm/arm-qmp-cmds.c |  14 ++++
 target/arm/cpu.c          |   8 +++
 target/arm/cpu32-stubs.c  |   5 ++
 target/arm/cpu64.c        | 139 ++++++++++++++++++++++++++++----------
 target/arm/internals.h    |   1 +
 5 files changed, 130 insertions(+), 37 deletions(-)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index 313167d7a4..d5b7e9b9f2 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -198,6 +198,20 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
             }
         }
 
+        /* some SYSREG_ props might also afffect vCPU init flags */
+        for (const QDictEntry *entry = qdict_first(qdict_in);
+             entry != NULL; entry = qdict_next(qdict_in, entry)) {
+            const char *key = qdict_entry_key(entry);
+
+            if (!g_str_has_prefix(key, "SYSREG_")) {
+                continue;
+            }
+            if (!object_property_set_qobject(obj, key,
+                                            qdict_entry_value(entry), &err)) {
+                break;
+            }
+        }
+
         if (err) {
             goto bail_out;
         }
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index cc1891f945..c5bb8cdb4f 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -1787,6 +1787,14 @@ void arm_cpu_finalize_features(ARMCPU *cpu, Error **errp)
     Error *local_err = NULL;
 
     if (arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
+        if (kvm_enabled()) {
+            aarch64_preapply_vcpu_init_sysreg_props(cpu, &local_err);
+            if (local_err != NULL) {
+                error_propagate(errp, local_err);
+                return;
+            }
+        }
+
         aarch64_cpu_sve_finalize(cpu, &local_err);
         if (local_err != NULL) {
             error_propagate(errp, local_err);
diff --git a/target/arm/cpu32-stubs.c b/target/arm/cpu32-stubs.c
index d42b1a5d6a..ee5abd34f9 100644
--- a/target/arm/cpu32-stubs.c
+++ b/target/arm/cpu32-stubs.c
@@ -44,3 +44,8 @@ void aarch64_cpu_register_gdb_regs_for_features(ARMCPU *cpu)
 {
     g_assert_not_reached();
 }
+
+void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
+{
+    g_assert_not_reached();
+}
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index 245a313e18..f09ad6308c 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -836,13 +836,10 @@ static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
 }
 
 /*
- * SYSREG properties that are not exposed yet because the fields
- * are not yet writable and which are known to conflict with legacy
- * composite options (EL3, MTE, SVE, pauth, ...). In case they get
- * exposed by the kernel we will mention qemu is not ready to support
- * them
+ * SYSREG properties that are known to map to vCPU init flags and should be
+ * pre-applied or checked for consistency before vCPU is created.
  */
-static const char * const aarch64_sysreg_prop_not_fully_handled[] = {
+static const char * const aarch64_vcpu_init_sysreg_props[] = {
     "SYSREG_ID_AA64PFR1_EL1_MTE",
     "SYSREG_ID_AA64PFR0_EL1_SVE",
     "SYSREG_ID_AA64ISAR1_EL1_APA",
@@ -851,19 +848,114 @@ static const char * const aarch64_sysreg_prop_not_fully_handled[] = {
     "SYSREG_ID_AA64ISAR1_EL1_GPI",
     "SYSREG_ID_AA64ISAR2_EL1_APA3",
     "SYSREG_ID_AA64ISAR2_EL1_GPA3",
+    "SYSREG_ID_AA64DFR0_EL1_PMUVer",
+    "SYSREG_ID_AA64PFR0_EL1_EL2"
 };
 
 static bool
-aarch64_sysreg_prop_is_not_fully_handled(const char *prop_name)
+aarch64_is_vcpu_init_sysreg_prop(const char *prop_name)
 {
-    for (int i = 0; i < ARRAY_SIZE(aarch64_sysreg_prop_not_fully_handled); i++) {
-        if (g_str_equal(prop_name, aarch64_sysreg_prop_not_fully_handled[i])) {
+    for (int i = 0; i < ARRAY_SIZE(aarch64_vcpu_init_sysreg_props); i++) {
+        if (g_str_equal(prop_name, aarch64_vcpu_init_sysreg_props[i])) {
             return true;
         }
     }
     return false;
 }
 
+/**
+ * aarch64_preapply_vcpu_init_sysreg_props:
+ *
+ * Apply and sync SYSREG_* properties which maps to vCPU init flags. With
+ * this, SYSREG_ prop if provided is the authoratative state of cpu
+ * properties (not the machine properties) related to vCPU init flags.
+ * properties that are controlled by the machine are verified for
+ * consistency.
+ *
+ * NOTE: 'aarch64' is not handled here as there is no SYSREG_ prop that
+ * describes the same thing.
+ */
+void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
+{
+    gpointer key_ptr, value_ptr;
+    GHashTableIter iter;
+
+    bool pauth_found = false;
+
+    g_hash_table_iter_init(&iter, cpu->sysreg_props);
+
+    while (g_hash_table_iter_next(&iter, &key_ptr, &value_ptr)) {
+        uint64_t key = (uint64_t)key_ptr;
+        uint64_t newfv = (uint64_t)value_ptr;
+        uint32_t reg_idx = IDREG_FIELD_KEY_TO_REG_IDX(key);
+        uint8_t lower = IDREG_FIELD_KEY_TO_SHIFT(key);
+        ARM64SysReg *reg = &arm64_id_regs[reg_idx];
+        ARM64SysRegField *field = arm_sysreg_get_field(reg, lower);
+
+        if (!field) {
+            error_setg(errp, "SYSREG property key 0x%" PRIx64
+                       " does not match any field of %s", key, reg->name);
+            return;
+        }
+
+        g_autofree char *propname =
+            g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
+
+        if (!aarch64_is_vcpu_init_sysreg_prop(propname)) {
+            continue;
+        }
+
+        /* no handling for SVE is needed as isar is the referenced state */
+
+        if (reg_idx == ID_AA64ISAR1_EL1_IDX || reg_idx == ID_AA64ISAR2_EL1_IDX) {
+            pauth_found = true;
+        }
+
+        if (!strcmp(propname, "SYSREG_ID_AA64DFR0_EL1_PMUVer")) {
+            cpu->has_pmu = newfv > 0;
+            if (cpu->has_pmu) {
+                set_feature(&cpu->env, ARM_FEATURE_PMU);
+            } else {
+                unset_feature(&cpu->env, ARM_FEATURE_PMU);
+            }
+        }
+
+        /* machine controlled, just verify consistency */
+        if (!strcmp(propname, "SYSREG_ID_AA64PFR1_EL1_MTE")) {
+            if (!cpu->kvm_mte && newfv > 0) {
+                error_setg(errp, "%s is non-0 whereas mte is unset", propname);
+                return;
+            } else if (cpu->kvm_mte && newfv == 0) {
+                error_setg(errp, "%s is 0 whereas mte is set", propname);
+                return;
+            }
+        }
+
+        /* machine controlled, just verify consistency */
+        if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL2")) {
+            if (cpu->has_el2 && newfv == 0) {
+                error_setg(errp,
+                           "Inconsistent -machine virtualization=on and %s=0",
+                           propname);
+                return;
+            } else if (!cpu->has_el2 && newfv > 0) {
+                error_setg(errp,
+                           "Inconsistent -machine virtualization=off and %s > 0",
+                           propname);
+                return;
+            }
+        }
+
+        cpu->isar.idregs[field->index] =
+            deposit64(cpu->isar.idregs[field->index],
+                      field->shift, field->length, newfv);
+    }
+
+    if (pauth_found) {
+        cpu->prop_pauth = cpu_isar_feature(aa64_pauth, cpu);
+    }
+}
+
 /**
  * arm_cpu_validate_sysreg_prop:
  *
@@ -877,20 +969,7 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
     g_autofree char *propname =
         g_strdup_printf("SYSREG_%s_%s", sysregdesc->name, field->name);
 
-    /* virtualization */
-    if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL2")) {
-        if (cpu->has_el2 && value == 0) {
-            error_setg(errp,
-                       "Inconsistent -machine virtualization=on and %s=0",
-                       propname);
-            return false;
-        } else if (!cpu->has_el2 && value > 0) {
-            error_setg(errp,
-                       "Inconsistent -machine virtualization=off and %s > 0",
-                       propname);
-            return false;
-        }
-    } else if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL3")) {
+    if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL3")) {
         if (!cpu->has_el3 && value) {
             error_setg(errp,
                        "Inconsistent -machine secure=off and %s > 0",
@@ -903,15 +982,6 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
                        propname);
             return false;
         }
-    /* PMU */
-    } else if (!strcmp(propname, "SYSREG_ID_AA64DFR0_EL1_PMUVer")) {
-        if (cpu->has_pmu && value == 0) {
-            error_setg(errp, "%s is 0 whereas pmu is set", propname);
-            return false;
-        } else if (!cpu->has_pmu && value) {
-            error_setg(errp, "%s is non null whereas pmu is unset", propname);
-            return false;
-        }
     /* aarch64=off */
     } else if (!arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
         if ((!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL0") ||
@@ -922,11 +992,6 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
             return false;
         }
     }
-    if (aarch64_sysreg_prop_is_not_fully_handled(propname)) {
-        error_setg(errp, "%s is now exposed but qemu is not ready to support it",
-                   propname);
-        return false;
-    }
     return true;
 }
 
diff --git a/target/arm/internals.h b/target/arm/internals.h
index 033d6d66da..6551e5b6d7 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1811,6 +1811,7 @@ int aarch64_gdb_get_tag_ctl_reg(CPUState *cs, GByteArray *buf, int reg);
 int aarch64_gdb_set_tag_ctl_reg(CPUState *cs, uint8_t *buf, int reg);
 int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
 int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
+void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
-- 
2.50.1 (Apple Git-155)

