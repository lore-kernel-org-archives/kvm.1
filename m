Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290106;
	b=IRlrQcC+1fJq2uGzsc2B+FwWskDqbD5kIiM034/i1bkl7Ob53QoU7O0dkFe6ApJPFGPV
	 BvbJZOf+0ZY5hW4h87kePXRBWCLgGwkaNjK5u9Bquhw9bcIpzgI+tuYvqjWIQ6xulvhQS
	 cgbdXk3kNoyvQPJqEmMe744pIP3gp9w8gwY2rnWdoQStdtKE+r69X1peOicinHE2wz64k
	 9uPXZsl/PfDTjaKq/L/NIcPXdNsHcyFjnnAsIuzFItBZS7lBzL2WWfpiuR5klGlW033zW
	 LDfndQEdKXjl3p4rQ9wqF3QH+tN/GnhgTPOdoCypwSaJAt7jV8kWkpERuBC6Nu6GPJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290106;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GWaUAIKTsi7MEcm+BrO6ySI7PFNDH0BZnC33BoBf01E=;
	b=l84wveYtXglsm+BGcvu/TyElDCy2GoOk7u5t3UdguZMAeJIplqW6T0AfJ7kgwJ/TA8e7
	 Sl8TJaNurB2Nhlbo0UFhXLaRUWDszPIzLoH0z8E1T3EBEXIGYvPLQqVNc+ErhPGQXeobA
	 bpeEofTAlEd8iUHv6DQCSE1h7wiYa+XYkK49q7eoLX4+0zzIUvxY55QkrFHWsYfiuwVGd
	 uAyxZ/LeKc0ahKAPMACH9IJXhikxSWXVkCXXXQRNhnElwDoY/2zqY0wgmhqfCgyvndRJL
	 FjBGIEjnNNMHapbjDnEdJH+p6UbJlustIY89vX0TtOMhzYk1yWAjwCODughwvbeNfuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gv3FLnI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011038.outbound.protection.outlook.com [40.93.194.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9CC606A321;
	Mon, 14 Dec 2026 23:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gv3FLnI1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=on0z6fe76lV63MCd1jCNpAymnkkfu1FwGWxqLuXFawcivFaGD1YJ10mzwkDwONFDZgtHyU9fZjgO18xz/QdgeUic7rAK08DY9S+VVZc0yjSxqM2/jJCN6ds5AuCNBg0amUi/n92k+ugL/akwraORAcSUyhuF+AhWOIR4Qg9dwlCZmfcJUvdj/eagT+YzpAPSIrncy7R2+sYnDP0EwsGGgcg/ccCI54W7qozlKcJ4mxu97D88I5XCFoFFmbjI+dhtvGhqG07YPydddlqH2UlZdVBDs6e3HeF5ptZ1QECjdqR6jzs6bQ1tHvo6qhuxPTOjYq0G+MHzg34mg8YJasvhlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GWaUAIKTsi7MEcm+BrO6ySI7PFNDH0BZnC33BoBf01E=;
 b=Tx5bLhQdJfe6FGItBgOv7IIVgtJq4GarcNPzJ5jevuAu60c6rdSac4kUS8LwPByJtd47jrrZ64AfQmjyjW5AjTmQ7EHv/dnftJtxJIe3KG5Eqwc7pK7zCKyrqKqGAmSJrtaV9cByr9DXvm/9J/AvScqmRQuC2qw0nktVRdHuLZQCPOUe7UJ6abrypVDhcuR4Bb7oJfskDdkoW7BlVlFO2A1GclGzVQ46MOErhKBTgkHE/RiLUm3qnclierV2gBIxf6aJ0JvDsWjHRHOT/lHwWu8xCcIwdq5mPHmkMF/8WrkVMbxpWXh4E5+f8iZKzFoX2rZsiXRxexPQSrDmcl3sww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GWaUAIKTsi7MEcm+BrO6ySI7PFNDH0BZnC33BoBf01E=;
 b=Gv3FLnI13Lcs72Xqjtu17id2XPJ124kWPH9E0uzqLuBCp1VD/6zGfKgkv3vUcfHsuKn5tblc648wzaQR23YMxQX0D9EyZeyq6xtLroemMUbBF/43TT7GncL3GKBIFNa8fYVnwYZZwTpKrtkMAe8jcr6Mgplu2dMzAi4cJpxj4dw=
Received: from CH0P220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::13)
 by IA1PR12MB8517.namprd12.prod.outlook.com (2603:10b6:208:449::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 23:15:00 +0000
Received: from BL2PEPF000352D1.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::d) by CH0P220CA0011.outlook.office365.com
 (2603:10b6:610:ef::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 14
 Dec 2026 23:15:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352D1.mail.protection.outlook.com (10.167.249.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 23:15:00 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 17:14:59 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <x86@kernel.org>, <kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <haiyangz@microsoft.com>,
	<wei.liu@kernel.org>, <seanjc@google.com>, <pbonzini@redhat.com>,
	<thomas.lendacky@amd.com>, <kim.phillips@amd.com>, <nikunj@amd.com>,
	<michael.roth@amd.com>, <ashish.kalra@amd.com>, <prsampat@amd.com>
Subject: [Patch v7 0/3] Host support for SMT and Enhanced SMT Protection
Date: Mon, 14 Dec 2026 23:14:38 +0000
Message-ID: <cover.1797289143.git.prsampat@amd.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D1:EE_|IA1PR12MB8517:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f594978-7c1f-483e-d83c-08df5a381379
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|7416014|11063799006|6133799003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|261022105027099003|3023799007|13003099007|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oNVFEH6KcGyC6jn+vkz/7z9kvlhPYM/aj0fbrOjL8Hh2ZDihl4JVEtNgn2evga4+bWmUosM8qVtUi5cuFDgbzeuyqUgYbBgflrsod/jz/xXmqv92Q2Yv8D/qcyOwI4gnNype04cHfvSjlSq97fkx2s3tqdV7nTBz5KmFMqWcYT1sIlOV114xyWcjrRvml5q44PgFX7QcsPsY1UjONuIra8byu5lf4LRYbx5caStxNqa1DfEdExtAxSEmIMIJpCPePEImK3IjxIlikkIjJjVw0Jn1ZP5JTHR81kiIqF4mBFJYtHkQKmfeaxKT2yyMGISukoD5iGRmRYlFcFTVbsnsKO5CYteHXMvhMEYhgvpT58Jsy4GtmImTO8QlRKK0wsM7gBiT/PFR3U2VRIOW6fVlsNq6jdFVE2e+pj6On3/LKVfDICzLdvvQFJkQ6wfu76vYndIDkzRLe4ws8MJCHSrei5LPrsU8FmMTGuDzjRmhh8x1SR21vbhJF3UGU9GqhsT4Zo2xbxYsIZvZLyccXFXu9VlM9pP8/zRXqb5UGt+dZJVKVzwksoUCaJdchbpQccjCcPUMGA09s0bsOWtV1qIeEMcg6Q87PT5XE2rFYhogVAT+QN1Q4S5gDoj7QjO3wve7Ahr1NCgv+7fkGFbvLdFphQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(261022105027099003)(3023799007)(13003099007)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OnZacd/et5fZ/kBN7t+a2jGF19L050EiFJjFiwuXZ7qwVwUCmEDAmdcpXaWav/zNl3s8fVMwuVRLE/kvBGwkdHfto/I5d7wzhXFZZK4fm35v2a06C5adDOPVBS4o8/2YRhicRLgYN092uz8dkDnUo9cXFn2EyoVXBR2sAkhS/aPre1O1T4PcqwRnX0ablZJ14QLVIoDpgy3VNE1mOMisFirDJb6UaBywlyTGdIcNd0mbptV9if9sVVF45dIrPEsDUBKR9wLSPH8wR10c2KJUT2LqLfQjI9bm1EXaFIt/uqLossBHch2w7PyuyhnZz9Ke50fIPKsvuvtdpulwGTznyUw24ZdonC5J5aa99Jn0s2pHn83KehSWIHLr0x1hullvDGo26ciXJ74rlq1QxRsd8j9EDKJn2KZOeRBcWq2RoH1Ln2f7S9TZ68zyHKLwrIvj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:15:00.0887
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f594978-7c1f-483e-d83c-08df5a381379
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8517

SMT Protection (SMTP) and Enhanced SMT Protection (ESMTP) let an
SEV-SNP VM control what may run on the SMT sibling of a thread that is
executing one of its vCPUs.  This mitigates the side-channel risk of
sharing core resources with untrusted host threads or with another
guest.

SMTP (Zen 4 and later) requires every sibling thread on the physical
core to be idle in host mode while the vCPU is in guest mode, which
gives up half of every core the VM runs on.

ESMTP (Zen 5 and later) relaxes that: a sibling may also run a vCPU
the guest has declared a legal sibling.  A legal sibling is another
ESMTP vCPU of the same guest (matching ASID) with the same
VCPU_SIBLING_MASK and the same VCPU_ID outside that mask.

Unlike core scheduling, where co-residency is a host kernel policy
expressed with cookies, both features are enforced by hardware.  For
ESMTP the policy lives in the VMSA.  The host is not trusted to keep
its own kernel, userspace, or interrupt-handling work off a sibling
thread while a protected vCPU is in guest mode.

Merging
-------
Following the discussion on v4, guest and host support are now split
into separate series to untangle x86 and KVM. Since the guest series
from v5 is now pushed to tip, this series adds the KVM host side.

  8509996df261 ("x86/sev: Add Enhanced SMT Protection fields to the VMSA")
  0d4aa2a4f846 ("x86/sev: Add guest support for Enhanced SMT Protection")

SMTP needs no guest changes.

Testing
-------
It is tested with the v5 guest patches and patched OVMF [1] and
QEMU [2] builds. Launch an SEV-SNP guest with ESMTP enabled on the
sev-snp-guest object:

For SMTP:
  -object sev-snp-guest,id=sev0,cbitpos=51,reduced-phys-bits=1,smtp=on

Or,

For ESMTP:
  -object sev-snp-guest,id=sev0,cbitpos=51,reduced-phys-bits=1,esmtp=on

SMTP and ESMTP are mutually exclusive.

The guest reports the feature in dmesg among the SNP feature names:

  # dmesg | grep -i SEV
  ... SEV-SNP ... SMTProt ...
Or,
  ... SEV-SNP ... ESMTProt ...

To check the sibling behaviour on an SMT=2 host:

* Identify a sibling pair X and Y on the host:
    cat /sys/devices/system/cpu/cpuX/topology/thread_siblings_list
* Pin two of the guest's vCPUs to X and Y.
* Load both vCPUs in the guest, e.g. stress-ng --cpu 2.
  * With SMTP: host CPUs should show 50% guest utilization each, since
    the two vCPUs cannot run together at once and one sibling thread
    must idle when the other runs.
  * With ESMTP: Both host CPUs should show 100% guest utilization, since
    the two vCPUs are legal siblings.
* Start a host task on one of the pair, e.g. taskset -c X stress-ng
  --cpu 1.  CPU X's time should now be split between host and guest.
  * With SMTP: guest utilization on CPU Y should remain relatively
    unchanged since it already must remain idle regardless of what runs
    on CPU X.
  * With ESMTP: guest utilization on CPU Y should drop, since the vCPU
    on Y cannot enter guest mode while the host task runs on X.

Based on x86 tip/master.

v7: 
Based on comments from Sashiko:
* Massage comment clarifying behavior of re-queuing events
* Gate SMTP and ESMTP support on x2apic being enabled 
* Use POSTED_INTR_VECTOR instead of LOCAL_TIMER_VECTOR
* Handle pending TLB flushes, ERAPS clears and dirty VMCB state similar
  to SVM_EXIT_ERR
* Use READ_ONCE() for the writable esmtp_timeout_ns module parameter
* Dropped Tom's Reviewed-by and Boris' Acked-by since Patch 3 changed
  meaningfully.
* Responded to other Sashiko concerns

v6: https://lore.kernel.org/kvm/cover.1796503783.git.prsampat@amd.com/
* Host support only.  Guest support was split out in v5 and is in tip.
* New patch 2: host support for regular SMT Protection. SMTP is less
  flexible than ESMTP, since it keeps the sibling idle instead of
  allowing a legal sibling vCPU, but ESMTP needs Zen 5 or later while
  SMTP is available from Zen 4.
* Move IDLE_WAKEUP_ICR programming which is used by both SMTP and ESMTP
  to the former patch. Since functionally the patch remains the,
  retaining reviewed-by's.
* Patch 1: update the commit message and comment to cover SMTP as well
  as ESMTP.
* Patch 3: reject KVM_SEV_INIT2 requests that set both SMTP and ESMTP,
  now that KVM can advertise both.

v5 (Now merged): https://lore.kernel.org/kvm/cover.1794935627.git.prsampat@amd.com/
* Split guest and host support into separate series, per Sean and
  Boris [4]. This series carries guest support only.
* New patch 1: move the VCPU_ID/VCPU_SIBLING_MASK VMSA definitions out
  of the KVM host patch so that the guest side builds on its own.
  Retaining Tom's reviewed-by since it is functionally unchanged.
* Drop the sibling-mask comments from patches 2 and 3 - Boris
* Rebase onto tip/master.

v4: https://lore.kernel.org/all/cover.1794244450.git.prsampat@amd.com/
* Fix conflict of reserved bits introduced by PML support in
  vmcb_control_area

v3: https://lore.kernel.org/kvm/cover.1792184487.git.prsampat@amd.com
* Collected Reviewed-by tags - Tom
* Use sev_status to determine SNP support for guest as well - Tom
* Not syncing the tools/ copy of msr-index.h, since several bits apart
  from ESMTP differ and the perf tooling maintainers usually sync it.
  Happy to add a sync patch if needed.

v2: https://lore.kernel.org/kvm/cover.1791302373.git.prsampat@amd.com/
* Populate the ESMTP VMSA fields for Hyper-V AP bring-up - Sashiko
* Add ESMTP to SNP_FEATURES_IMPL and SNP_FEATURES_IMPL_REQ - local
  Sashiko instance

v1: https://lore.kernel.org/kvm/cover.1789399214.git.prsampat@amd.com

[1]: https://github.com/tianocore/edk2/pull/13128
[2]: https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg01488.html
[3]: https://lore.kernel.org/all/avc-5lkQhoR6US9o@google.com/

Pratik R. Sampat (3):
  KVM: SVM: Re-queue events that were never injected
  KVM: SVM: Add host support for SMT Protection
  KVM: SVM: Add host support for Enhanced SMT Protection

 .../admin-guide/kernel-parameters.txt         | 19 +++++
 arch/x86/include/asm/cpufeatures.h            |  2 +
 arch/x86/include/asm/msr-index.h              |  1 +
 arch/x86/include/asm/svm.h                    |  5 +-
 arch/x86/include/uapi/asm/svm.h               | 11 ++-
 arch/x86/kernel/cpu/scattered.c               |  1 +
 arch/x86/kvm/svm/sev.c                        | 69 ++++++++++++++++++-
 arch/x86/kvm/svm/svm.c                        | 46 +++++++++++--
 arch/x86/kvm/svm/svm.h                        | 10 +++
 9 files changed, 156 insertions(+), 8 deletions(-)

-- 
2.43.0

