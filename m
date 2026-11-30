Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076752;
	b=ozbr7jgIaiFSG+8phodXBIEvK8+OQd293n3wNG9clBGiA+8iqLyc1WUUk41Ox97IAzkC
	 o3joU5YsMA2mC2YWn6bA+M3WIEicLNewfCOkvy2LZYPoPiiFK3Mw6/YpMjtKjnduYnSnq
	 1ES6vK9OS1LZhTMUN6sROp/W5X3zrFcwjX7q8Z+UmU1OB8srg7DxFsDC7BIluBnIp5EZo
	 qI3xOH510bLfbeYy8HL55oBNpn3pYxWfBpUpnW6K1UFu6O+H7gBN+mFVFVHqTxiuzLJcS
	 laGW6BwrDXDwsT9vf9xDhS70WKIyNahcIH/JCLbXUFz1lEgXtUBv4vSNP8ECr/Ja0cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076752;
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
	bh=clOqkFHUDl8NE+q9WvSrH3jQvB8oWOL6lnk0ckoNLbQ=;
	b=zw62ELXVWzVf6f/o79uw7IxW0xsiwuonIARyhjdSvw+NGo1f0vli4sYanH3wd5HXINnE
	 YbwLp8+7/Tn5jEpvWPODXnnz+eRu3Mv8fOuNVWhJjcf++loixkOzJa0xl7mnR/Mt4VmzY
	 QBiEkp4S1YjlmqxCB94M9zsmFsCSZtplQDsUHlTgiN0LsIp6X4GcI85hVcuFRh5DP9cpG
	 ScN1Ccb5LeeTrCULSfME0kx+Kyp0guBgJUsfcA0Cbg2D5MgxFCynRW/JYD/DgD4pcYHj1
	 5Ffx7PxE+LDqjIW1c0Q4jmteGMrLjwnGUpQQMSpKmjO5+lrPfHUgJ44ZkakzlGqdE1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sJHIYT20;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.39
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011039.outbound.protection.outlook.com [52.101.52.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6E6606A31A;
	Mon, 30 Nov 2026 22:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sJHIYT20
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m9R1Zaw3pyaatx79IjKqkaBqyye9TZ/mA+MtBz6rviuTYrAqvC7RMLIvxLBp2CyBx377tAnF1z9ALCX4z8l5JBouozrq95TYSaaaU8/JJMYhBuUFPD35ClA7PD4ELNPcLGHZgTB7kRSJXw4d8565V+CATCxVlmtKKPXzdMfLaFPx1J2zCfWLUh5IGdI1PvuF3Ak4lTYHgAAkEUu+I4cimPqilhLePG1umetSximCO7mWvL4wsfSMBkUrAr6mpLtPTz+/LQXcNGV+Ff7TdaWdDQpNGjXDTUdVtSgY8TGcQBB7wgjhk4JxEwmtYXlDRy0/XJ8mjK6FM0ZElmCwBthiJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=clOqkFHUDl8NE+q9WvSrH3jQvB8oWOL6lnk0ckoNLbQ=;
 b=az8uRN2aPmwkSPN68QvSYlVHAvhEjGrO3KPDeE95QTMJW4z4mpzPd9ThuujpjPFld+8CqtyZ/D4unJNe4yF/7sVBSUc/Eg1g0/pjUvR/XB2zFADAv+CnMmRgnEUAygv+5PmcczITaPgjYAsxsapSBW00eIBnT3xcoWdD//fWSrmg5aTNG4EKAVSesG9vkvKIKG6DahSKNQX94DIrvrhHQkZgSqjXsszm0zHPf7Jd98/L4h3AuSOy5iCJf5bH3nU5DhHjZoGfazULsFublLWfQ8Rzr/80J13WmbwrZg/OMVKIkwjxcMRkHZ7Ag2k003HbOCQavNgp0n4v2LvhfdUB3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=clOqkFHUDl8NE+q9WvSrH3jQvB8oWOL6lnk0ckoNLbQ=;
 b=sJHIYT20Yh+JFkQM2DvEFFUjRqmoac8nulQC94o/vXH7TrVaq2ayGItFeYK5Qtn+cjQMV7Y5Usu0dCeMkeh6jrGctpFlCmw9ZVl8vUfi+U5PJUw22qwe3peDNAX6brikyZAMG4kzDDATD4c40TzjUEw68aSHb7MoStwo6T2WkWk=
Received: from MN0P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:52e::33)
 by DS7PR12MB6117.namprd12.prod.outlook.com (2603:10b6:8:9b::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 22:12:26 +0000
Received: from BN2PEPF0000A98F.namprd04.prod.outlook.com
 (2603:10b6:208:52e:cafe::99) by MN0P220CA0025.outlook.office365.com
 (2603:10b6:208:52e::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:12:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A98F.mail.protection.outlook.com (10.167.248.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:12:25 +0000
Received: from nigeria-2635-os.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 16:12:24 -0600
From: Ashish Kalra <Ashish.Kalra@amd.com>
To: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, <hpa@zytor.com>,
	<thomas.lendacky@amd.com>, <nikunj@amd.com>, <Srikanth.Aithal@amd.com>
CC: <kvm@vger.kernel.org>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3] x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown
Date: Mon, 30 Nov 2026 22:12:06 +0000
Message-ID: <55e961099c4169dc8b3853d4b05a330c572e8b21.1796075019.git.ashish.kalra@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98F:EE_|DS7PR12MB6117:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fac1d0e-d1ed-4ac6-23f8-08df4f2f03ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	kyENMmNSa2cXNlapD5880HL9BbBAHoISw746R+CDutzCPiU51aaijwf24u4QjfKm76C3IShisbr0F4OSgHSL2I/EINl4og6qF/E442g5CAdEqVP0amWXVwQfEqd4IF31VqFONvD1Qbj3Q+SDceE4LYpxP13XXisp6GmhfzUQp6bW11uCYtZ5ktmyAAHuXggJug7AE5bvbLNdUpxulrzUDE0uzsNnoUe81gha/TY6phGogEJulbG8XWrrn+0IRcava1GJM6S3/z9NTJ7XRdYEHv4S9RBx9uuRPAj51hi2XwclRrt82VLUU7jcRGY6okO3jECLOjL+36PC3nuOCnGWtjkGOQRK+8mpWgm9JKiGHa2OFpsUcFt9jj1+3tseBkgdPEvNXdYVXMgyjPBbFYfOHasT8rX4lK2jOycNU/p8kNi2JMX0IEWPDQtWe5ZhBIhJLAfEtAQZ5I4uFLh6lGDVFhuXca47j7/Bo29blzg5xlKOMW/ZscLB2u8+v1Kct2u3unK4LD8TBeJCvrHVptVTBCrMci1Ou+SihaOHGcdG1blJRq/y9KOHoKvi6WolQcSH+QXnFTROTGF1H6FXmTBwGvWih6tsGHdiy5q+8lEtTV4Kbo3RSpK5cu/n01l2/5Kr2kZbs11gVkwlMPXTJMdc1eCaqPGlexoxjgpYYmkgMm1/j8q7+OY2w6hfyU6J9/l6f4oKto7C9j4VF3xmJsNHnA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lRmmUMjRg/jspMhO+ObE8zj2N7h7Xl7234eaiD/CpoKRh252s3KJI98hGXZyp00gp4d9dy0ct1svUqdBJe8XfFe6X/5Ra7gSeSMeWAICzEPeyGU5obQ8CAx/MKjHxduD+qRY9JlmcjCiEA5aMIoS0Bfdw9+2JSqSjH+z64lum+/9+oDqbE+qMEvZ94hZHiemvb15qDf8cKVC90C5+/+s/UUcI1fF+c45NC7lNdScBUtvjbHj2UahyP1HPCv6nLAts3sfLFneNOSzmXmIQiOCPiJ4fQKFV0Ra+ZYfB8uGSbaNPIaQ3aZCkpTzhVPAhjSBWlB+TN97Le9iP1N3Th50CxlD4C8W7i/7bm6oTLqadCBxsEQ0jUpMhicdmDTVikZMh4sNDxGIyeLB0LoDEUJ2Lc53SD/UFMQBb8O8Ldz2JtGF32Xs/8aE+C+h8A8GB910
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:12:25.7195
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fac1d0e-d1ed-4ac6-23f8-08df4f2f03ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A98F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6117

From: Ashish Kalra <ashish.kalra@amd.com>

machine_kexec() calls hw_breakpoint_disable(), which writes DR7. On
SEV-ES/SNP guests that do not have DebugSwap enabled, DR7 accesses are
intercepted and delivered to the guest as a #VC exception, which is
normally serviced through the GHCB.

By the time machine_kexec() runs, snp_kexec_finish() (called from
native_machine_shutdown()) has already converted the per-CPU GHCBs and
the boot GHCB back to private, set boot_ghcb to NULL and cleared
sev_cfg.ghcbs_initialized. The DR7 write therefore raises a #VC that
dereferences a NULL GHCB pointer and the kexec fails.

Before commit 3645eb7e3915 ("x86/fred: Fix early boot failures on
SEV-ES/SNP guests"), __sev_get_ghcb() returned the per-CPU GHCB in this
window. That page had already been converted back to private, so the
hypervisor could not read the request nor write a response, and the
guest treated its own stale GHCB contents as a successful reply. The DR7
write was silently dropped and the kexec only worked by accident. Since
that commit, __sev_get_ghcb() returns the now NULL boot_ghcb instead.

The GHCB MSR protocol cannot help here: apart from CPUID, it has no
request that corresponds to an intercepted instruction, so a DR7 access
cannot be forwarded to the hypervisor without a GHCB.

Instead, once the GHCBs have been torn down, handle the #VC without a
GHCB: decode the DR7 access and complete it locally, returning the reset
value for reads and dropping writes. This is safe because, without
DebugSwap, the hypervisor only tracks the DR7 value and cannot load it
into the encrypted VMSA, and the kexec'ed kernel writes DR7 again in
cpu_init(). Only DR7 accesses are currently handled this way; any
other #VC in that window terminates the guest with a new, specific
reason code instead of dereferencing a NULL GHCB.

Fixes: 3074152e56c9 ("x86/sev: Convert shared memory back to private on kexec")
Cc: stable@vger.kernel.org
Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
---
v3:
 - Handle the DR7 access in the #VC handler once the GHCBs have been
   torn down (decode it and complete it locally) instead of skipping
   the DR7 write at the hw_breakpoint_disable() call site. Any other
   #VC in that window terminates the guest with a new reason code,
   GHCB_TERM_NO_GHCB. (Boris, Nikunj)
 - Drop the Suggested-by/Reported-by/Tested-by tags since the fix was
   reworked.

v2:
 - Move the check into hw_breakpoint_disable() through a new
   snp_hw_breakpoint_disable() helper.
 - Drop CC_ATTR_GUEST_DEBUG_VIRT and read DebugSwap from sev_status.

 arch/x86/coco/sev/vc-handle.c     | 35 +++++++++++++++++++++++++++++++
 arch/x86/include/asm/sev-common.h |  1 +
 2 files changed, 36 insertions(+)

diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
index 954df836ac65..f13c6c6769ab 100644
--- a/arch/x86/coco/sev/vc-handle.c
+++ b/arch/x86/coco/sev/vc-handle.c
@@ -873,6 +873,32 @@ static __always_inline bool vc_from_invalid_context(struct pt_regs *regs)
 	return is_vc2_stack(sp) && !is_vc2_stack(prev_sp);
 }
 
+/* Without a GHCB, only DR7 accesses are currently handled */
+static void vc_handle_exception_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
+{
+	struct es_em_ctxt ctxt;
+	long *reg;
+
+	if (exit_code != SVM_EXIT_READ_DR7 && exit_code != SVM_EXIT_WRITE_DR7)
+		goto fail;
+
+	if (vc_init_em_ctxt(&ctxt, regs, exit_code) != ES_OK)
+		goto fail;
+
+	reg = vc_insn_get_rm(&ctxt);
+	if (!reg)
+		goto fail;
+
+	if (exit_code == SVM_EXIT_READ_DR7)
+		*reg = DR7_RESET_VALUE;
+
+	vc_finish_insn(&ctxt);
+	return;
+
+fail:
+	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_NO_GHCB);
+}
+
 static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_code)
 {
 	struct ghcb_state state;
@@ -881,6 +907,15 @@ static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long error_co
 	struct ghcb *ghcb;
 	bool ret = true;
 
+	/*
+	 * The GHCBs have been torn down (kexec). Check here rather than in
+	 * __sev_get_ghcb(), whose callers may fall back to the MSR protocol.
+	 */
+	if (unlikely(!sev_cfg.ghcbs_initialized && !boot_ghcb)) {
+		vc_handle_exception_no_ghcb(regs, error_code);
+		return true;
+	}
+
 	ghcb = __sev_get_ghcb(&state);
 
 	vc_ghcb_invalidate(ghcb);
diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
index 01a6e4dbe423..197f31cd0b98 100644
--- a/arch/x86/include/asm/sev-common.h
+++ b/arch/x86/include/asm/sev-common.h
@@ -209,6 +209,7 @@ struct snp_psc_desc {
 #define GHCB_TERM_SECURE_TSC		10	/* Secure TSC initialization failed */
 #define GHCB_TERM_SVSM_CA_REMAP_FAIL	11	/* SVSM is present but CA could not be remapped */
 #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
+#define GHCB_TERM_NO_GHCB		13	/* #VC that can't be handled without a GHCB */
 
 #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
 
-- 
2.43.0

