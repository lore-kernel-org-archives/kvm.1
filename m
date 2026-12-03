Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276759;
	b=WRYbZsz8KSJd6nVLTv9EGk6F13SlcJ/Gw6HbYEzUtx7V/nNKHolXkrbaxX6HXDvt8wXy
	 Q+0SLQAt427lhAojsSJ5EiI3kUuRiKf3BpAFO9F7j8oa1LtWY8QdgLEv/QUhz3bPt5H2+
	 j2Z5kIRULu9ubO1vTJqa6JrpHifmn+vGyW5MUFXqcYLJRK4D7RHgdMxDhhZJvkMO4ZVEV
	 SWh/8NjLth9l9n/8qWdwAt+7kGw24SdOlEc8Lx+OCp72Nu78+sXdREoLEsvdXRrFRHa0h
	 lHBJoX+B5NUgsgu5f76cJxus6HrTOEyzx7CBvdpyDhLzqq8f3qcSaEt/bNb+1RLCeBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276759;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mX8kW07zxgKzYMgCgtC07kuOg8jneCXnRelh9sGxwz8=;
	b=tXasM9VaUhmoiIqO16qs99FNskJ8VO6utdnQvMvDX8bWDaP8Sd3m+X0WY8t0Q4z2phCn
	 n02CzWyeg62s7lpkcsrVFYZ1TBTBO7Nxfb6zwwvjU3z6Ooju61ePmtPmn77RZVcWxnXjq
	 cR6uRnNbipb8FHTu0FHzlaHZPi1fxFFZlLfgUZbB4aWWEtjRPs3qiDYjUfAtKOmR+CXqE
	 tMA3b6og5juWNzIdpaolrlR/zqt4n7+8NprePf1Ukur07mQNBdayIFg3B/WMTa2Llba/M
	 c2vm2yqYl+7lRF0m1WQ6y5hA5Uo6qj4+A0IHUngrgkcUyi/MYbupiZ3gmP8D19M5q1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w5RCBCsp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.3
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012003.outbound.protection.outlook.com [40.107.200.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D359606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 05:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D359606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w5RCBCsp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ni1ENpnno3fdq76e67dO4k4btwvlAj3gcK/sO0Nu/C7Gj9lIpfGAfTp0yGu7fpau0rdP4xu5ex5kYZelcoG89FYpD/3sVSb7V++4YrU3aD8eYcv8vEXR3wxtfZGVXO8h+ETFC0LzOeZ3RBkqo4lnWfBHgPh2kyK/0ZWnM+V7Bwz6In21rQWdwrMTgPYhz+oWQJI6KldvCTNDKD2F+w+MNzf4gSW5Qd1IsEKaHX359Ujz2D4Me71Yq6uiX1dLj87lMVMuYwJNYOnBcKAzd2NkjsCFLNyRP+UpdrR44GoA44Y360pvR9kLURNq9nc6Enj7EpbRfUQGdBj6jQsgXAJx9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mX8kW07zxgKzYMgCgtC07kuOg8jneCXnRelh9sGxwz8=;
 b=Vn/LtvcXqrcYNchV6k2V/XCIfZekgicpd49zw8uyzHD2UuHsmkY3HtUQVnfPgffKsqw5Hqk87PerQs+U2Je4NDxwusuW0rngY8U7LsebDRGYGAY48vC4vEDm0/UKlGKeBxdneD8y4yaNK8OZSwIjbBRPl+zOzsOIV3PWtMbArJAKUKPKfP0xFRsssaJljrROvTerxkLWNjAvUdTZzUZ+U9haAa6U4m00Az9qE0Ee2nllWQEfr8UImcm8bdfspr+F7yvnpf/1CRUkS89ygbYcQ6q2PzNfcn9WUW+DPARH5MTQmRzZe7kEZuILgnCF2DuFA/+lAg4c+aJGLxfAKoCe2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mX8kW07zxgKzYMgCgtC07kuOg8jneCXnRelh9sGxwz8=;
 b=w5RCBCsp03YqOD0lK44Ke7sLo11Oew8nol+ro/QLyMfByHl6muuuJJx6IYdMFxGcmQCiymVODm65iXPsvRvvzFUE61LQ76UA0M1wk4OURzwS6gD9C5+pt0LALimmwT5tO0tKGdmN9Gzs9wD2xmtIsW3yTj2RnZt3nNMv2UVYN5w=
Received: from CH0PR03CA0244.namprd03.prod.outlook.com (2603:10b6:610:e5::9)
 by DS0PR12MB7926.namprd12.prod.outlook.com (2603:10b6:8:14a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Thu, 3 Dec
 2026 05:45:48 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:e5:cafe::4) by CH0PR03CA0244.outlook.office365.com
 (2603:10b6:610:e5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 05:45:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 05:45:47 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 23:45:47 -0600
Received: from [192.168.0.102] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 23:45:44 -0600
Message-ID: <f08c1296-a52d-4291-9b49-4c4bc8c6702a@amd.com>
Date: Thu, 3 Dec 2026 11:15:43 +0530
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/5] KVM: nSVM: Emulate Page Modification Logging
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <thomas.lendacky@amd.com>, <mlevitsk@redhat.com>,
	<joao.m.martins@oracle.com>, <kai.huang@intel.com>, <yosry@kernel.org>,
	<kvm@vger.kernel.org>
References: <20261015103933.2088307-1-nikunj@amd.com>
Content-Language: en-US
From: "Nikunj A. Dadhania" <nikunj@amd.com>
In-Reply-To: <20261015103933.2088307-1-nikunj@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|DS0PR12MB7926:EE_
X-MS-Office365-Filtering-Correlation-Id: a01107bd-e368-4374-7259-08df5100ae88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|18002099003|261009223027099003|22082099003|13003099007|56012099006|10067099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	x1a/oMrpoAVjdzuIi4/KtLSbtk4fT3IWNRAya39UEPnHakx8aO9Ulcyc2cYiMrIYOvGl47dbv49+QUkNCY6WGfTPEGIFTQwkMH2SBp9/D69jp0YlK5belTof+XuszpfElOXAawgv/PHvdroel/JS1JTP5GuhrJzslR029a/YvFmY+fztO1rgfdkaTkyFWUWDm4HE7X93qxBE7Umb2ETi3zlJuFR05GMHydq1x6Dayqk5DEw9Y2PqWUtSykaBqrtApJOpCJ8NygqJ0VZEO1bW5IifE8vYtEx2G0Zt45dqElOJEbnxpxG0LYuhbq/4HMcHD0K0hcHyUX9QPK4yCEz2FxfEEcMtFNs015M1M4B8Gjg3rBViERAUWrwQVcL7+qmgW+9FxWDPuIhWMLKe7CwYjFYWDR80f/yNkKZ3WBP27T9agOfrM9ZembcszoYqQ58vg/ADtji5XPT6aFqKyiz/8eLrQMDZnj7tQCwpGhn2AR4JXpzK5TRTDsTp9Z0CLD4ka+yYYzOS3HmUIGk6B40B1iTq58u95uNJOZCUsW1j89nK/Ubkkbkdl4LT1hdPEJlRTPYJM578UsN3UBeqI11GNGWCrU0pSK5px+PE+J60yZ8XRhAt4MHuj6TQ3IG0wIfmYaIPGeuSw7IvjjMJBMRL1g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(18002099003)(261009223027099003)(22082099003)(13003099007)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VPO3C37wFoBkd2L3lyvMFnOI4v1QvknkdP1JIE60lyx+LvaxFCJSMoo0O7DuGzfaBEAN3JlquDVf4smKdlpkU8ODAZL+Aqkt2SvnSiTPFWUNlkptS8Yhpb1icX2Ja1Bvshw4uSlHqXxx96MSaVlClGpeKQ6Vn1TKrMDBFaOisL+XE53ITsCs1scuVkQwenfX54BFpCgnetKr7A/ZdpXKPRkbOKxrH+AMizKvF46z1XNXOF9yoP8aJyLTf3m/7r6rWf2xsm/yZ4pgO872XbAMgnfdI7YcTY+dTzAK9w0zVJ/rMizKmvn4fYWiudTgBn6FNSlVIj+21I8HMfNr8Qu0/ZTEtOyYlenWhhGOW/hqjtHeaCukAxYvhMQoxcdTazSv6GHN61mzv2NfbGQ0DQTumHdEKBYVvbQ5FUYSy5ZirWLCHrnwHVHx52yBsAF1noX3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:45:47.9275
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a01107bd-e368-4374-7259-08df5100ae88
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7926

Hi Sean, Paolo,

On 10/15/2026 4:09 PM, Nikunj A Dadhania wrote:
> Emulate Page Modification Logging for nested SVM guests, allowing an L1
> hypervisor to use PML to track dirty pages in its L2 guests, e.g. for
> nested live migration.  Hardware PML is never enabled for L2; KVM instead
> logs L2 GPAs into L1's buffer during the nested NPT walk and synthesizes
> PML Full exits when it fills, following the existing nVMX emulation.
> 
> Based on kvm-x86/next (dea4f6380f4e).
> 
> Tested on AMD hardware with PML:
> 
>  - A 16G 2-vCPU L2 guest running stress-ng was ping-pong migrated 100
>    times within L1, with liveness and memory writes checked after each
>    iteration.
> 
>  - nested_dirty_log_test and dirty_log_test pass with npt=1 pml=1,
>    npt=1 pml=0 and npt=0, with no kernel warnings.
> 
> Nikunj A Dadhania (5):
>   KVM: x86/mmu: Log dirty GPAs only for the nested GPA walk
>   KVM: nSVM: Add nested PML emulation
>   KVM: nSVM: Advertise PML to L1
>   KVM: selftests: nVMX: Add nested PML coverage to nested_dirty_log_test
>   KVM: selftests: nSVM: Add nested PML coverage to nested_dirty_log_test

Two questions before I prepare and send v2. I need your input to move
forward, but there's no rush.

1. The #if gate in patch 1 [1] limits the write_log_dirty call to
   PTTYPE == PTTYPE_EPT || PTTYPE == 64.  Yosry asked whether it is still
   needed. Dropping it also covers PTTYPE 32, which KVM as L1 can't reach
   because a non-PAE build clears npt_enabled. Would you prefer to keep
   the gate, since that path is untested, or drop it?

2. Yosry suggested sharing the nested PML write path between nSVM and
   nVMX, i.e. nested_svm_write_pml_buffer() and
   nested_vmx_write_pml_buffer() [2]. Would you want that common code,
   or should the SVM version stay self-contained for now?

Thanks,
Nikunj

[1] https://lore.kernel.org/kvm/20261015103933.2088307-2-nikunj@amd.com/
[2] https://lore.kernel.org/kvm/20261015103933.2088307-3-nikunj@amd.com/

