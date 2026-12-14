Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233519;
	b=h8IM/IcFS8cAWDrgE1UwKseSoFeD3igFNNc3QCH2hbVeBpASfKsF0d7qc9D26SUqAWhK
	 rV+qLqkTJwnn1ksV3huwiXOt9ioL17Fgr2tVPmvg0TYXbs2Km1K+TGKxHWc3uL48Xd/xM
	 X4KknycshPJI/rlS30Dvc17nff0Vx4QEx2rT8W2oWPZDz+LsSiEm3HealE0iTpzO77iUb
	 58UGlzBEWnjslwrkeJvUnUsiwOs0fU/u845ylIN7IafZ1Maeh5oIksCTsuA6MaEZBNwls
	 RlVb/0GuqZh8iHRma3JipCdPz5W11Jq7xpAtCmbVM1I8j0hJ/V/4Fag96QTuulj1CuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233519;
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
	bh=EEyUvvqplOn5Gi7mI+eohKeAz6E8kXDtDb2T07WyYjw=;
	b=2j0LOUedOhdhCkDhGO8naBNMVKamGzTMzv6rcKGo6nGTZpKEyU6uwpoUasZ6VTyNmF8I
	 OJ3zE5lUxGgDvHbaDJdEY1A20LIIOZPRDJtDeFHdQlBMxBqJmc+ZLzdS/KNlc7wjZGE+k
	 DfMn6FIPINUwP5M8cC1rXZSWs6UR2Omd9tPvtLTgkYoJplk3ET20axlx8WSxpw4FmNAt3
	 sBRWSwipjc6nLKu3N1cKPu0Y3RLE8PznVgsbztUewzjqAmi/0hUAgb21z4lzlj7nHMRwZ
	 4676DUESNdbIkpjF7qUusbdQLatehujDShveu6xY+x3JuOtzvtiBOzO1ju1SQxvTbZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0u7ZgamM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.71
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011071.outbound.protection.outlook.com [40.107.208.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF71606A31D;
	Mon, 14 Dec 2026 07:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0u7ZgamM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lXtwRKQin82Ree1/bosHUh3Hp2YVvy77tu5+1UnFGkmstvC/tU16WcPenzuQTHu3xg53nri7yADyww5Kbm1m6fak0MSEf7m/GhxZOGX4jSYG7TQpmeP15bDJ6JFoNpw4PFwhPXif4VCvTEJPp7iuoddd4pP4GM6kEcN3Bgaapper6kMTBIRLyinF5IoRI3gIjY7hqlhYzc8/8ACbiOK0NTR1UlMdiX8iEIPhG5f44iGTvevBHVCodc0UlKbQ8LuUVoAHJWyJrR2B3jFI8/fm1uC2Vz4T7GQkyB1gIfVOECDI2taeJmHjtKrgOLZ5rFA3wSNQ6lEimRMzS8Jg+wv8XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EEyUvvqplOn5Gi7mI+eohKeAz6E8kXDtDb2T07WyYjw=;
 b=umc4WPpx7mqaNhvAX/KduzZd9IXFS9wRN4PFJbktslHWUpgVhm/4qO1LHvz6AURE34YP+rQGb0zgFqaOlYY0792r+QhnSFOnrDlyAl/Zi2XjNxD0lvUTnWmbBn5JAgulgjQSwII+z2Fok3DjL9AdAPVlwYqgpyBzTF8T7tW13Yam/q29ELiJznYOWFoFATPR769ExAXpFAuxwzS6CfSsclrXH8x6oRNEGc1qwd8jIxPNSgAXGSx76uuyup0S4+ptAxHMUmhsEma+XNO8O/1SOYGFEnbxHHEIEQbCRlO81YD1yaUgl8lRM7oINA6iBwrOLiwKrqfQ7wwbHJv2Swh30A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=hotmail.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EEyUvvqplOn5Gi7mI+eohKeAz6E8kXDtDb2T07WyYjw=;
 b=0u7ZgamMrU2BqB6RtHYEUPGIVA35S415R/JPL3hEgTJMaBvuX4Gh7aG6Ou+8kMQEsHPBNTqCjl8vUwcsNJaWW2W+9d+jXn/PEL9NIqx5E0rpBcKPFgk/7WrbqiFpThVI4M5SqflhhbzCzFNxYEl/wPXAcKFKk+JFFc3u/ZkKNbI=
Received: from BY1P220CA0020.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:5c3::7)
 by CY5PR12MB6060.namprd12.prod.outlook.com (2603:10b6:930:2f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 07:31:55 +0000
Received: from MW1PEPF00018894.namprd03.prod.outlook.com
 (2603:10b6:a03:5c3:cafe::93) by BY1P220CA0020.outlook.office365.com
 (2603:10b6:a03:5c3::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 07:31:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW1PEPF00018894.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 07:31:55 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 01:31:54 -0600
Received: from [10.85.41.118] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 01:31:51 -0600
Message-ID: <16c64429-d13b-4a0f-8a1e-3c2238d6862e@amd.com>
Date: Mon, 14 Dec 2026 13:01:45 +0530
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
Subject: Re: [PATCH] KVM: x86: Refresh PML state before a vCPU's first guest
 entry
To: Wei Wang <wei.w.wang@hotmail.com>, <seanjc@google.com>,
	<pbonzini@redhat.com>
CC: <kai.huang@intel.com>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <JH0PR01MB57796475E45B52C2D05F4314DC552@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Content-Language: en-US
From: "Nikunj A. Dadhania" <nikunj@amd.com>
In-Reply-To: <JH0PR01MB57796475E45B52C2D05F4314DC552@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018894:EE_|CY5PR12MB6060:EE_
X-MS-Office365-Filtering-Correlation-Id: d3e0391f-cfff-4393-cbbe-08df59b45432
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|32650700020|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	uWrnNilCEXrXsXO5s46n/pnXlMqyBJ+gJDceyYOP4GE00Vt3uUL7zZhEEelB5POyU3iJlfr4hFop/5SgWj7hmX6h2VqnVeodfUHRtqt6tV+ZVt1yrwl0nOmqFPMK1ceHwoWXq9MQM4mYxb8U7dqSjFdqohY/RkF5NFkeGxpsodnrn8AytVFLDCMUSvNveNuKAiSNWmxAjdyGAY/RToPcHkFzWYqQuQTrAO8z9gEmyywuVV8y1v0WqTLwdi0tlgIRLd/f23NnCu5cINsxbjtQMul9GaYLnzzR3IH+ClB/TokVTJG7G9s9svz95aJlMc7Ahe8esYvPFWCpI3c2WDUtBAyCflw8xziB6DOlmanuuBjp5mavcXdDXcQkneiJu8SxPAJtgLGOH5xsQ+d/hCKzqfEQWyoIKvXPfuDWjbxZikcw3i/eeMBR6t9s8gVzz1JEXgNcnY+q4z3VTAgjDq3WX783m8t84e4wC/4umwsVvuwTSJ1zukUFIfCY3ZQEZ4qwZniapSTzKnh74PVEobUlky66rwbuoTbUhDUkcJJnaVolVfxBHkxOlBQ6M19GzI1xCe5Z01AexjPQQu+DGfcGQ3BgIM7K93OjkC5jco2nyYS6DJ6AwdYqrWEbFjLTGBfFSvJ1rJR6olRPkZqSb0njwoGt+F/WKfQUOfKJxgmhSgpCNdfGYMOIOv792Xpzr8bdphKLh//2+uPB8T3MN/Q6ew==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(32650700020)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rxaZWrD7aqprMNqyq28ayt3hKm5umcS61wEvG7cSeuozSGDodA65AJn4CBfafNAq7NpRL5t2KXZAHL3vS8BMYPou69F5gCgX4yTTQ9OzumJC4JRLEaxJc7OL8DmMOcqoVX30FCD2aI6vesVTj4QP3xF1W4r+G3cGn6qybooEi/1w+MiUsrhyvKC5VxxGZwNJt5nCtlbqHHWNPjpt3dk5h3vGUyEXRPGAo6/brSmMuKInb6maSwsqM70364ygX/FKm0OJs4ruGyDbqbw1bEv7b/INmqRvekrwZg9uRQKMoJ9Fp7Cv8ujuCjccuw36OLgQSlsDdFao3mlkEjQeFauazlWpV+Kyg2B1b0C6XFGuIS7KtblAq4GDRrNr1pPvHrMYf2B9LlATgXeUsphPx826WSW4A+f6NZgSqEY85WDtfmzEE8e3QCs+s+ogUuwa1wWa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:31:55.0145
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d3e0391f-cfff-4393-cbbe-08df59b45432
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018894.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6060

Hi Wei,

On 12/9/2026 8:47 PM, Wei Wang wrote:
> 
> Queue KVM_REQ_UPDATE_CPU_DIRTY_LOGGING in kvm_arch_vcpu_create() when the
> VM supports hardware dirty logging. Before the first guest entry, the new
> vCPU reads the dirty-logged memslot count and configures Page Modification
> Logging (PML) accordingly.

How about leading with the failure paragraph? That way the patch's purpose
is clear before the fix is described.
> A newly created vCPU can run with PML disabled while KVM relies on PML to
> track guest writes. When KVM re-arms a writable SPTE by clearing its Dirty
> bit, the next write through that SPTE sets the bit again. If PML is
> disabled on the vCPU that performs the write, the CPU records no PML entry
> and userspace can miss the page in the next dirty log.
> 
> KVM sends KVM_REQ_UPDATE_CPU_DIRTY_LOGGING to online vCPUs when the first
> memslot becomes dirty-logged or the last one stops being dirty-logged. A
> vCPU that comes online after that walk misses the request.
> 
>  - SVM creates vCPUs with PML disabled. If userspace registers a
>    dirty-logged memslot before creating its vCPUs, they start with PML
>    disabled even though dirty logging is already active, and stay that
>    way until dirty logging is turned off. Firecracker uses this ordering
>    when dirty page tracking is enabled.
> 
>  - VMX enables PML when creating a vCPU if a memslot is dirty-logged,
>    see vmx_secondary_exec_control(). PML can still be left disabled if
>    the first memslot becomes dirty-logged after that check, and the walk
>    finishes before the vCPU comes online.
> 
> Use smp_mb() to order the update of nr_memslots_dirty_logging before the
> walk reads online_vcpus. On the vCPU side, kvm_check_request() clears the
> initial request bit and executes smp_mb__after_atomic(). This orders the
> increment of online_vcpus before the handler reads
> nr_memslots_dirty_logging. Either the walk finds the new vCPU and queues
> an update, or the initial request handler sees the updated memslot count.

Shorten this:

 Add an smp_mb() in kvm_mmu_update_cpu_dirty_logging() to order the update
 of nr_memslots_dirty_logging before the walk of online_vcpus.  This pairs
 with the full barrier in kvm_check_request(), so either the walk finds the
 vCPU or the vCPU reads the updated count.

> 
> Fixes: a85863c2ec55 ("KVM: VMX: Dynamically enable/disable PML based on memslot dirty logging")
> Fixes: 0d7fbc059f33 ("KVM: SVM: Add Page modification logging support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Wang <wei.w.wang@hotmail.com>
> ---
>  arch/x86/kvm/x86.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
> index 81caa3b32fb4..5a4c1ae29107 100644
> --- a/arch/x86/kvm/x86.c
> +++ b/arch/x86/kvm/x86.c
> @@ -9504,6 +9504,16 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
>         kvm_vcpu_reset(vcpu, false);
>         kvm_init_mmu(vcpu);
>         vcpu_put(vcpu);
> +
> +       /*
> +        * kvm_mmu_update_cpu_dirty_logging() only updates hardware dirty
> +        * logging, e.g. PML, in online vCPUs, and this vCPU isn't online yet.
> +        * Have it pick up the current state when it handles the request, i.e.
> +        * before it first enters the guest, which is after it comes online.
> +        */

Would this read more easily?

    /*
     * kvm_mmu_update_cpu_dirty_logging() updates PML only in online vCPUs,
     * and this vCPU is not online yet.  Handle the request before the first
     * guest entry, which reads the current memslot count.
     */

> +       if (vcpu->kvm->arch.cpu_dirty_log_size)
> +               kvm_make_request(KVM_REQ_UPDATE_CPU_DIRTY_LOGGING, vcpu);
> +
>         return 0;
> 
>  free_guest_fpu:
> @@ -10318,8 +10328,19 @@ static void kvm_mmu_update_cpu_dirty_logging(struct kvm *kvm, bool enable)
>                 return;
> 
>         nr_slots = atomic_read(&kvm->nr_memslots_dirty_logging);
> -       if ((enable && nr_slots == 1) || !nr_slots)
> +       if ((enable && nr_slots == 1) || !nr_slots) {
> +               /*
> +                * Only online vCPUs are sent the request, a vCPU that isn't
> +                * online yet handles the one it was created with, see
> +                * kvm_arch_vcpu_create(). Order the update of
> +                * nr_memslots_dirty_logging before the walk of the online
> +                * vCPUs, paired with the full barrier in kvm_check_request():
> +                * either the walk finds the vCPU, or the vCPU sees the new
> +                * count when it handles its request.
> +                */


I think this could be shorter. How about:

	/*
	 * Order the update of nr_memslots_dirty_logging before the
	 * walk of online_vcpus.  This pairs with the full barrier in
	 * kvm_check_request().  Either the walk finds the new vCPU, or
	 * the new vCPU reads the updated count when it handles
	 * KVM_REQ_UPDATE_CPU_DIRTY_LOGGING.
	 */

Regards,
Nikunj

> +               smp_mb();
>                 kvm_make_all_cpus_request(kvm, KVM_REQ_UPDATE_CPU_DIRTY_LOGGING);
> +       }
>  }
> 
>  static void kvm_mmu_slot_apply_flags(struct kvm *kvm,
> 
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> --
> 2.51.0
> 
