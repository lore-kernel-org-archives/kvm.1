Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619699;
	b=BoKVTBt1f/pntaWNIjD+pVFQ4ymI9ZaORkhE+xNJMWr+TexJwJAqF3ebpCgpJWRnrSJQ
	 PDckR+rQoxQDjbq+41c0C8jZD4InIvBmPAmeU3nekteYET60LkoddFiXPWn2rhp10bcxk
	 /bMZA7qN5QwkE+dgJlY5z455+u448FX2u3tnHf5EfywKNXXnGXHKonXjkjJdeA/nmZKbc
	 7G/NdwhvWPU9jFTQ4gMj25cgPuRzotIvc44KRr+oh4OqyqtaESD1yHY+HsxeaE4bdMVbU
	 vBSibq/EpYeuQryZ106SC1MKUvJJp5F2V1ziubzOVRv8gmfTbvNSEDobxEN5p5slMWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619699;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=WMP7bl4nqbNRbY0adMAUAk4CyeD4e0DeAIf2EQvBDrM=;
	b=dj3bDv9XPmb9NMZ0oEsu3PYDYVxt2lkvF2zKxsV8HlaCrB3O4OOW97HpQkdR/hjyxfh5
	 It01Pbm1YlWRUVBl4bEwcPSDl/x3Gnoj5jQmkP5ZhtdoV0wfcPY57jLIxyPVEk2KTDV91
	 OUaDpPl0UBLhFW8Z/pabo3fp5ZTubWu4kQe1q7LdedZQtyHjB3lnqG2QgvwF7KU6LQ8Gg
	 o+KIALwzgX6UTxTf0O32/Sq7St1VPyPQjuu6T3GIoICTE/ET6VUQ3IpAwnSpWXPkQKYmt
	 YfJ7PSabiaqb2y+exSx65jZSv7O8e1P8e1l0tvZTt8IgzPF72emEdLdge4XJJVZh6CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="fR/FldDn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.55
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012055.outbound.protection.outlook.com [40.93.195.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77022606A330;
	Mon,  7 Dec 2026 05:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77022606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fR/FldDn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bcGn4LlCbdFW0ZAJybgb4Nu6ImPfKMWTRzf4zS0qpmnBDHA/RFchMGd3FQ+rkNV6Tl0tRxy5rdD3NqfAgkTkGO/UU0i+5UOB4CptNQztyCjmiXLSi/FQECcOK9An63wTXOKxmISYMEytl6MzUFU7uUFhft2zjCghR1Izn8k7Lu053Dhl4Lk2vwLFN0HIYKgOThKmH1EX6hVHHB7BN78cGk9DPvd5vIYCspVHphBPBjOrOpXAc8F2GQm/G3acqlv2xcak5n9Mtl3se+8G8x/ZTivgn76CNwIYBaTPMbnKFoKEQyFNHLcmeF0xYvGdoGdzRYui/G1FLkHo5ISWq9Hs7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WMP7bl4nqbNRbY0adMAUAk4CyeD4e0DeAIf2EQvBDrM=;
 b=ByqT4elhCIOkqmq3tamxkI8XLCuael/zXiEUYMvOV09PZmD6bH+qfc5sKoYvKJHhB75Zu8VstZadUFpm/TSLn2GVHd9m4w4wbXpV7F7Zc0ZfdK7BrZ29KXx/Ih5AHMTvQ4493Ep4Gr2bWeTb9smFeDq6JsW2+Y8yJzqoGtxDevntyj3duYIqFTQJ+K/Soo7RZZlBC195FJstFRlCLlkLiETL7xhsVYt9Fiz0j9Z5QSpX71LgUxUuLn1Fp4ExEc5cD55itQcTRPWTiWgegJRKlqWGpyrXyZw3BVNd/9E/VsDVwQrvlD1YT3eogG+ElNxx5/ge/m7diOGOzEho2iEpBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WMP7bl4nqbNRbY0adMAUAk4CyeD4e0DeAIf2EQvBDrM=;
 b=fR/FldDnI1gdWMsc7Ym5EYeZ7XcCSmi87HLrtcCVVWRNOoORjkD9kew6tgvcK40OhrRlO9Je4Qy2/Kjw8bZnGmQ4ltvxxFttEP4Drlb858D5goukPBdGzFrtHIB/gwk9EVli9sLl48gTfjUqZYfVe6VVuQdPLINYaiBDIaY2GmQ=
Received: from CY8P220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:46::28)
 by PH7PR12MB6468.namprd12.prod.outlook.com (2603:10b6:510:1f4::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:01:34 +0000
Received: from CY5PEPF00000E88.namprd05.prod.outlook.com
 (2603:10b6:930:46:cafe::1a) by CY8P220CA0011.outlook.office365.com
 (2603:10b6:930:46::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:01:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E88.mail.protection.outlook.com (10.167.247.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:01:33 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:01:33 -0600
From: Melody Wang <huibo.wang@amd.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini
	<bonzini@redhat.com>
CC: LKML <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>, Joerg Roedel
	<joro@8bytes.org>, <x86@kernel.org>, Melody Wang <huibo.wang@amd.com>
Subject: [RFC PATCH v5 6/8] KVM: SVM: Handle HLT intercept when Restricted Injection is enabled.
Date: Mon, 7 Dec 2026 05:01:13 +0000
Message-ID: <20261207050113.623364-1-huibo.wang@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1794171754.git.huibo.wang@amd.com>
References: <cover.1794171754.git.huibo.wang@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E88:EE_|PH7PR12MB6468:EE_
X-MS-Office365-Filtering-Correlation-Id: ea4256f4-c9cb-4bff-ed38-08df541f2a4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|10067099003|56012099006|261021135927099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	gAeokRP//BHYB+26a87ldF/H48wKNszZM7MMN2/YO3LVV823I94T4by2F9+4ca8mdYO+XIBamFK5Ny964wZa1Qz+oYd5CeIbQflQIwrwTWzGLiKPUrPLdlFYTwAFfiWzMz2Rr965aulEDhJ5S4HkicWOPyASKDapIrvw8iJPKTk1dseLfSxcTkNjZiiUvyEJ0OH5o5nHc2W/jWkLVj6vmUGK2H/lyMa6nA24am8/o5CrpWamx2bd6ynb6O68Ok89TJBue0kPvdHEbjWrEFPeBi4BSH9VtYrx7aPUUlTHuoew/qqP3u/1PWfSWnAYXAxREWlUvyHFfctvsAGUxsFjqn+z5YWs4mKkdi8mP+48QW54jdte6lUMNYr92kZdxWi+p5BN/X4sKL7B3C2/vxil/SvRUO9oKg8M5drzBds/yxYRUbQG2aF0jffzb8GVaOfFUHQntNVG6HId+6CbRqt14kMNevOqKnFJTKqpsESo73NYrNOIg9XzQJM8ltSVPP7v8YLbweUgACsOiNg+HVCG+6AQX5JD0cjk8yelSZg7KWNQQMsstpVX1n9PBsEddmt1m5s7i4NM7IjkXNHj9sI8cxsO1snmMxZITk0wOxtzFQiVkekxuvkTBfwqEzeqpaRX3+EQsrrreYfxeHDsYn6P7HzDQXtL9e0mEZ5MOdzeOAXkswK+cdKkLvMoXVUL2TsMwk1336kCUrlU6u4iruIVlw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(10067099003)(56012099006)(261021135927099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PYn7iDW4qc4vyo8499sFvNAHCWPRQajs1umSSvpaO0hd9iqhEkuNiDE0H9vXv0cPrgjJ84xXJ9lehTROPZ4whucigE+evlGuqmU9i7h4ykJzm/pPm1PT6t7z8PB9Ri32+yhBRGW8jfF3GJF50IKLRPblPbGjmSfRqvswFIM6A1GXBZ4MSQD6cZr+HwfXu/YN0mdev8UVJQgbN//aJwQhwyuLwI0B3h+l8BJ1jG0qg3BoEtNRM10qZyFTouo+GnNTJWmKFpupJC59gSTM+MtHSmnRdvTPNv5Wuszm80Yvki4uQEJmYWwVq3L8Pcq6K+Ru+uC3+F1Lz++HJvsnvLOYCQWobhdIz3cEJsd850gMhtPf5MX/sEvPKeD6DbwSUVOsAYLCjZzX1Fr6vi+DqxrWAHAfgiclw+DpL+f1TdRfXWKIkZon1cLN8Y+Ck0n1PrT1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:01:33.9602
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea4256f4-c9cb-4bff-ed38-08df541f2a4f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E88.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6468

With SEV-SNP Restricted Injection enabled, #HV events are delivered
without regard to interrupt shadows, causing guests to lose control over
the interaction between HLT and interrupts. Under this convention,
a guest entering a halt state executes HLT with interrupts disabled
rather than checking pending interrupt state or enabling interrupts
first. If the host intercepts HLT while the guest has any interrupts or
non-maskable events pending, KVM must immediately re-enter the guest.

Intercept HLT when Restricted Injection is enabled, immediately re-enter
the guest if any pending events including the pending events in the HV
doorbell page exist.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/include/asm/kvm-x86-ops.h |  1 +
 arch/x86/include/asm/kvm_host.h    |  1 +
 arch/x86/kvm/svm/sev.c             | 19 +++++++++++++
 arch/x86/kvm/svm/svm.c             | 44 ++++++++++++++++++++++++++++++
 arch/x86/kvm/svm/svm.h             |  2 ++
 arch/x86/kvm/x86.c                 |  3 ++
 6 files changed, 70 insertions(+)

diff --git a/arch/x86/include/asm/kvm-x86-ops.h b/arch/x86/include/asm/kvm-x86-ops.h
index e3da9fb0b2b6..9396e2c661ab 100644
--- a/arch/x86/include/asm/kvm-x86-ops.h
+++ b/arch/x86/include/asm/kvm-x86-ops.h
@@ -98,6 +98,7 @@ KVM_X86_OP_OPTIONAL_RET0(set_identity_map_addr)
 KVM_X86_OP_OPTIONAL_RET0(get_mt_mask)
 KVM_X86_OP_OPTIONAL_RET0(tdp_has_smep)
 KVM_X86_OP_OPTIONAL_RET0(is_noack_required)
+KVM_X86_OP_OPTIONAL_RET0(hv_doorbell_has_events)
 KVM_X86_OP(load_mmu_pgd)
 KVM_X86_OP_OPTIONAL_RET0(set_external_spte)
 KVM_X86_OP_OPTIONAL(free_external_spt)
diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index fa83477ebcab..f3690a5dc953 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -1620,6 +1620,7 @@ struct kvm_x86_ops {
 	void (*enable_irq_window)(struct kvm_vcpu *vcpu);
 	void (*update_cr8_intercept)(struct kvm_vcpu *vcpu, int tpr, int irr);
 	bool (*is_noack_required)(struct kvm_vcpu *vcpu);
+	bool (*hv_doorbell_has_events)(struct kvm_vcpu *vcpu);
 	const bool x2apic_icr_is_split;
 	const unsigned long required_apicv_inhibits;
 	bool allow_apicv_in_x2apic_without_x2apic_virtualization;
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index 6a1262c274ff..9aafa6167ae6 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -5748,3 +5748,22 @@ void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)
 
 	unmap_hvdb(vcpu, &hvdb_map);
 }
+
+bool sev_snp_hvdb_has_events(struct kvm_vcpu *vcpu)
+{
+	struct kvm_host_map hvdb_map;
+	struct hvdb *hvdb;
+	bool has_events;
+
+	hvdb = map_hvdb(vcpu, &hvdb_map);
+	if (!hvdb) {
+		WARN_ONCE(1, "Restricted Injection enabled, hvdb page mapping failed\n");
+		return false;
+	}
+
+	has_events = hvdb->events.vector || hvdb->events.nmi || hvdb->events.mce;
+
+	unmap_hvdb(vcpu, &hvdb_map);
+
+	return has_events;
+}
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index ad99b2b1b07b..ff22a79e0ddd 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -4130,6 +4130,49 @@ static int svm_mce_allowed(struct kvm_vcpu *vcpu)
 	return 1;
 }
 
+static bool svm_hv_doorbell_has_events(struct kvm_vcpu *vcpu)
+{
+	unsigned int state;
+	int irq;
+	unsigned int num_pending = 0;
+
+	if (!sev_snp_is_rinj_active(vcpu))
+		return false;
+
+	/*
+	 * Evaluate vCPU events before the #HV doorbell page, as
+	 * kvm_vcpu_has_events() bypasses them under Restricted Injection.
+	 */
+	irq = kvm_cpu_get_interrupt_noack(vcpu, &num_pending);
+	if ((vcpu->arch.exception.pending && vcpu->arch.exception.vector == MC_VECTOR) ||
+	     vcpu->arch.nmi_pending || irq >= 0)
+		return true;
+
+	/*
+	 * Mapping the #HV doorbell page via kvm_vcpu_map() can sleep (e.g.,
+	 * on page faults). In the HLT fast-path, local IRQs are disabled, so
+	 * invoking kvm_vcpu_map() there can trigger a panic. To avoid sleeping
+	 * in atomic context, assume an event is pending during the fast-path
+	 * and defer the actual check until re-entering outside the fast-path.
+	 *
+	 * A related issue occurs during normal vCPU block polling:
+	 * kvm_vcpu_block() sets the task state to TASK_INTERRUPTIBLE before
+	 * calling kvm_vcpu_check_block(). If kvm_vcpu_map() sleeps during that
+	 * check, waking up resets the task state to TASK_RUNNING, causing the
+	 * subsequent schedule() to return immediately instead of blocking.
+	 *
+	 * Therefore, avoid calling kvm_vcpu_map() from
+	 * svm_hv_doorbell_has_events() unless the task state is TASK_RUNNING,
+	 * preventing both sleeping with IRQs disabled and livelocks during
+	 * vCPU blocking.
+	 */
+	state = get_current_state();
+	if (irqs_disabled() || state != TASK_RUNNING)
+		return true;
+
+	return sev_snp_hvdb_has_events(vcpu);
+}
+
 static void svm_enable_irq_window(struct kvm_vcpu *vcpu)
 {
 	struct vcpu_svm *svm = to_svm(vcpu);
@@ -5452,6 +5495,7 @@ struct kvm_x86_ops svm_x86_ops __initdata = {
 	.enable_irq_window = svm_enable_irq_window,
 	.update_cr8_intercept = svm_update_cr8_intercept,
 	.is_noack_required = svm_is_noack_required,
+	.hv_doorbell_has_events = svm_hv_doorbell_has_events,
 
 	.x2apic_icr_is_split = true,
 	.set_virtual_apic_mode = avic_refresh_virtual_apic_mode,
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index e19b398a3df5..2d4996445b78 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -1035,6 +1035,7 @@ void sev_snp_cancel_injection(struct kvm_vcpu *vcpu);
 bool sev_snp_blocked(enum inject_type type, struct kvm_vcpu *vcpu);
 void sev_snp_update_ri_status(struct kvm_vcpu *vcpu);
 void sev_snp_handle_ri_ack(struct kvm_vcpu *vcpu, struct hvdb *hvdb, int num_pending);
+bool sev_snp_hvdb_has_events(struct kvm_vcpu *vcpu);
 static inline bool sev_snp_is_rinj_active(struct kvm_vcpu *vcpu)
 {
 	struct kvm_sev_info *sev = to_kvm_sev_info(vcpu->kvm);
@@ -1076,6 +1077,7 @@ static inline void sev_snp_cancel_injection(struct kvm_vcpu *vcpu) {}
 static inline bool sev_snp_blocked(enum inject_type type, struct kvm_vcpu *vcpu) { return false; }
 static inline void sev_snp_update_ri_status(struct kvm_vcpu *vcpu)i {};
 static inline void sev_snp_handle_ri_ack(struct kvm_vcpu *vcpu, struct hvdb *hvdb, int num_pending) {};
+static inline bool sev_snp_hvdb_has_events(struct kvm_vcpu *vcpu) { return false; }
 static inline bool sev_snp_is_rinj_active(struct kvm_vcpu *vcpu) { return false; }
 #endif
 
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 1492a06a6935..f8295c5ffb50 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -8515,6 +8515,9 @@ static bool kvm_vcpu_running(struct kvm_vcpu *vcpu)
 
 bool kvm_vcpu_has_events(struct kvm_vcpu *vcpu)
 {
+	if (kvm_x86_call(hv_doorbell_has_events)(vcpu))
+		return true;
+
 	if (!list_empty_careful(&vcpu->async_pf.done))
 		return true;
 
-- 
2.43.0

