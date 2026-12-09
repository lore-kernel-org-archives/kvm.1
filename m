Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829492;
	b=4X0dbDIsNB8aERvLeEmt0dpspByoQkLukBCZ9kFoWJrMFc5FlJY4tRpZRuBpM9Y1AFPI
	 trkdO/Yk6XJ0LSMfF804i5M6+gIoUtdX6iv8SLEtJD8aNjd8El4v71QQQ9d9mjJsffmq4
	 cO0ZkLCD0wnVkpBRTDbvQ53I2xtfNurSxac903gn97a73OIZz+vvvdpLMQhwbOBzTTP61
	 DKCfCig69lhiSBFRpLZmU8tAJjsoM907+EzpytSYDhEbXfd38+1aAX071dX6IGJ2rOwwt
	 ijETeZwoiiMXAgaEY81NaZNkwk45DUfPnt4sgQVCDbp7j8tMdd7EPRm2wtDnmz8rk4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829492;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=vQtwwiouYa9ihkG2dS+OYP3x2blGcrieLalZI4eQfdk=;
	b=OHbtQ3DwCQjKAvGEb/HF4edX8RGTvxKaB4aOo7WomSTs3eEQ5vv5tlYbLEe0XkvVIjCn
	 DMgGrw7lu6ONvT5HqcRNdRoS2k/TkG3qyQNX2oANt0Ye0mbtqJc0ISg5gHpaM4vCYnPIU
	 pcAsToWpCGicsTIq4lizTZ3tUT3uiswwObZ3m0mckDuJGAFZX9PAm4jQ07WxkjZsDYB21
	 7PHSeKHEUm0AVejAMHl7ViK/i/zHco8BoKGbxFCBVX62h2eDYehUfzKULA7D1/KBOAxu5
	 Sqs8w7YznzTm8a+vxkRSo8j1O2cHV7ThpDvH3+5ITF9vnd5p2T80DRm5rGFUedzfCrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HTSulm96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.61
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012061.outbound.protection.outlook.com [52.103.66.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEAB606A32F;
	Wed,  9 Dec 2026 15:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEAB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HTSulm96
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VZBrJCyAOlqN1t/qS5D8a4rg2VhqvdZnJ7jdLShStB9pfyyKQdjT5Y2v+z4nqHNZtGkmSzsxa44N0nUziBVAu/cVGG/1zR4tO6Q67gtfR/oCL4lguTbeDi59g6KyTTAV3zS8mCUBLSgajqraLSG7gRzgGdmNT6R3vTmWQIyUui/IqE5SoCfzSzfM2py87NWMGsiz5d0antbibdJwD+fKFNJUBMmHX9RzHGiBI5LUBjHkbwVucYxlR/XqNEp+Kbnpfs1x4QlCabDHAtL12DxfKpLAheI7y+uBL+e2bu43uHmFMA2iw5Mnt2uc93f7Id/J/YtVmWoG93ngit4sObIHXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vQtwwiouYa9ihkG2dS+OYP3x2blGcrieLalZI4eQfdk=;
 b=S57Fn32AiyGHmqUj/vCQGjrV8yIeTUDEQUHyD8YingoYSd+8RJKCKxYfG0opdFeV9cNZMK1FvCGfAGb+iBvAlVg7kuDnVYJ5LHUH7+3N7W/LFB5g59o4gXKnUkAq4GTsk3s7tPNlQsg7XToC7epAySZImYfHUKQ6OZ9lh2MkvR5LVa0+GxDdD5T7Sfrp0IsH7eg0LNke7p1rG07C76bKwbpTyaJ1T/KpkHvdJ4A/lgfUKyW1zbg3aiocrPWohh9YxasQMl4Ch8h5sq9DJHhjv/gU4bU4Z4lDnAiHIB4BoRLL9y7ua8HiBV0wIo9XIiGmD2QF7nIJ3Ov4zDJzgAgj8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vQtwwiouYa9ihkG2dS+OYP3x2blGcrieLalZI4eQfdk=;
 b=HTSulm96RM8mlxaynfaEyfK/+hhkZCLTaS59eG854foDJEoklw2XdocyFTlzRROfJxHxnGJsLMrzdIvQn0pJKHncUvfg69tg8a9EsR/3YnjHdGwSTZJt/KomYwgt9lZdBRUtuAwjE67xYWei6/FXoUYsxNth2XJOVHbBAYI48TuEKKeKLBgd0pAJdUbZS9MzIE8zIFPjRELbsNossxgvREsXEwP61GQfBqBNI4I25px/E+A1HnKAqqk4j0lCtBh1wYritdIuiqKwMCUxPOpMk/KBfzWmoGI74ZGC3bEEHgPKNCkhlpmeBZlETfUitIKLBLWVkNhy84dwPFmLaOf9QQ==
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 (2603:1096:990:49::9) by KUXPR01MB8354.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 9 Dec 2026 15:18:08 +0000
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45]) by JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 15:18:08 +0000
From: Wei Wang <wei.w.wang@hotmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: nikunj@amd.com,
	kai.huang@intel.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wei Wang <wei.w.wang@hotmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: x86: Refresh PML state before a vCPU's first guest entry
Date: Wed,  9 Dec 2026 23:17:51 +0800
Message-ID:
 <JH0PR01MB57796475E45B52C2D05F4314DC552@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
X-Mailer: git-send-email 2.51.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEYPR04CA0007.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::20) To JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 (2603:1096:990:49::9)
X-Microsoft-Original-Message-ID:
 <20261209151751.2519660-1-wei.w.wang@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: JH0PR01MB5779:EE_|KUXPR01MB8354:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d049823-b3c9-4c0f-b7f4-01cfff5185ff
request-id: d80e20c4-2429-4704-2669-08df5607a093
X-MS-Office365-Filtering-Correlation-Id: d80e20c4-2429-4704-2669-08df5607a093
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|8060799015|55001999006|19101099003|5062599005|15080799012|37011999003|12121999013|5072599009|41001999006|25010399006|4140399003|51005399006|19110799012|260925184616899003|3412199025|440099028|12091999003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?Kr93bx/rn/Ntne77l9eu9sDPXozj6+55L/V8wHWvsrzOh/2ye/Z7Q1fnyC7S?=
 =?us-ascii?Q?9fuaGV3oX3K+wFakUlVoPyaGjflWKeEa/8SGa5g5mq6UswTQFtmC7cQobx25?=
 =?us-ascii?Q?1JaSNLoiXKzNIxOQgzZMe3GMVdJkp5T4K6GLbW6hAHoklkVvlg8Ox5VNVszq?=
 =?us-ascii?Q?7MiE6Nhkhui7tngBp+BsL61ioQ/XfD4Nd/OMVoV4OGmMqXS+XHMjJXYj9ukW?=
 =?us-ascii?Q?kaTGPbyLITqCdN4sN6VnC12qRYVKxW42Y3CbsSQAFGoWCuTllVF4zScL3KuR?=
 =?us-ascii?Q?j1KXFskxagG5hiCTK/Jl65K/FtW0v4l/AhhzDtif4+F9+i6LQJa6L+If4PK9?=
 =?us-ascii?Q?+WhaL55Z23geUzBV3pv6SwcwO6oua9ba06MPNHKVJHXsdHbqIx2UaoWTMS8i?=
 =?us-ascii?Q?uHzOqhfkvUp1c9UsImoePeZnxQdyzI3u0qLjmdJ6SnOukzFrGGUBLGiwXaG5?=
 =?us-ascii?Q?iAvd622WCUSbMj7zMaxnykQkydLFhLBwvv9qz7SUrM4zlgT3T3W8YAQ27+L/?=
 =?us-ascii?Q?/Hq0V0A4rg/e1/XP1kPk4bBtzZzgNbtiHLNTnOcTIBmdkDQtvQgIwowluMas?=
 =?us-ascii?Q?ALhElK+M+OsoraGon+U/zMPRql07GcwD3sUt8U3CGPj8JygHjPkADjRFqY4b?=
 =?us-ascii?Q?oUlLRI4yi3zyT0nCa4LqRb8tw9DcP4j3SssPD74WdPpYdAD4Px6hjJtgIUKj?=
 =?us-ascii?Q?tHxPZGpRrmBOqb+e8AwDLx4yneSYTtU2ba5TdhtcBGilmiMuUlkK4kjweVO9?=
 =?us-ascii?Q?bRrdQdhFlRFKj5+B2hP2jcYOamHPhlu7yjhg7rpprWic6DyfjAusVOore2Hj?=
 =?us-ascii?Q?8Q8A2hq4SAqTM7ot4vlOJMrwm47dvzAWIDcFoYCUROyezyuIStp+djbwikj0?=
 =?us-ascii?Q?sBYtVlEtOL23IpU/yJzLVvHf9yAyeSJrl9YDcEqL8XB8JEoPXXA7DIVyWKC4?=
 =?us-ascii?Q?ExWp6uKs1ufn94MWwZWXiP9KO5Zv0nlAyU1qaNwL4lX8HZY0XazVPBWuP6Ei?=
 =?us-ascii?Q?bGX1cJ3B3VYWfNE0MfKzqEo6mJFGOrAstG7Tj+FePYGCqVlb4H7CVLv/E0Uq?=
 =?us-ascii?Q?Yvq2xVSKFIDEAtK+B2/U4HpeRNPfs6UuMkgOmEWiInC//DAo4O9QDBFwJQMT?=
 =?us-ascii?Q?7MrxFIdb4CpmxrVzCbQ1Ad7D0/uyoo5paA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?E/XfdaWQ0kMR5xepKgb0ATNVnRm17jEFL2VWGhc/ngWcp17WrjjYpeJ9BEeO?=
 =?us-ascii?Q?HrcWgADF0fIppMiiiw6g7tpd1uttGERYfpJVDzv+I21F9iXa6SQ+Ggu76PeT?=
 =?us-ascii?Q?FEVrKnUaMGGF/xIp2mgXOzRPJVZAIdNHy1soi2eQKJWJ1P2XBQlthGq1u4dG?=
 =?us-ascii?Q?jK1FZvSYxMCV+s2D+ULyAEtAA9dEidKS3l8HLyZvfYel/vqKgYvpHC26pcU/?=
 =?us-ascii?Q?8tCy6Y5OhK7LkFafoPqsqOoHh1ZLj/PELMExzZk/gCcrKtnsQ6o3s4jSzUQw?=
 =?us-ascii?Q?apVn4O4MQHSMX/8e1CR/44kajSQqDTfyvTwqxZSuFzVKIgpXDjnRTK9oOarg?=
 =?us-ascii?Q?ZpMp2uM6fYa4B4A0gy3mWQBB6UGekJQdq2taQVZzpJLUC9+lisNLB4VUSc0J?=
 =?us-ascii?Q?+iIfVM9/rPzav3d4/ON2vSzoKhlspErXstvBxDqIfFMg30B2vRTFaNiubM9s?=
 =?us-ascii?Q?YDDZ5x6EN6PQRY/aMDY8ANnNf7TIfjuzUopU4vgfc59BlEbrTQIoF4uMBAXP?=
 =?us-ascii?Q?bmeZ9VjdFRcsekG98UUy1b1s+OxatA2GEO6M9ZTLzuJtyBtj+FWOYNawS4FM?=
 =?us-ascii?Q?q48RDth6RT+Jl4fxiv7n0N47R8BWIWYTRC67WXkCHwebAauv6ZoCSa2ezj/t?=
 =?us-ascii?Q?q9Z3bplq0yg2Tl/FNlR4fSj40GTH4zn/4Sf0vW7KYcA5QoMfPhhN/pU56Rzo?=
 =?us-ascii?Q?t7zKiPMHi8NTlPqI968qJC0pnxu+kjlQGuhjnsK96b1pSjqtDpgyjWsPocKK?=
 =?us-ascii?Q?KDht+Mlkj5QbQKtO+7TZJLek9i6Oa6+nPLx1iLQILjB8QnyOzDPSHr3PtNgn?=
 =?us-ascii?Q?trY5orUW/ypiYP8TXvM6ZHe6tX11VeIaAmPYXMVc47RizA5wZb52QMOkxIbq?=
 =?us-ascii?Q?1tZeoL+e07Rb02oB6AC8cM4XWm74Q7+hP1nFtNtmoKqPzd2Wr4CdAsI3gFsg?=
 =?us-ascii?Q?UTrfFpsum/CD8VpvQkRQtpnqf/ykN+3Ld3If7iAgsSjRYTTPKVytMIinDh3g?=
 =?us-ascii?Q?NeNzo7htb9Redqw/lLxRLB3Ggp7D9bT74eNjkJQWqFRRPk/c4iPol98LRMKl?=
 =?us-ascii?Q?HBzDvcffGWYYn1TuD0JbNcR3HSNYbPaGvkRbECi40IjBtzLFZi4ZMm16e8cV?=
 =?us-ascii?Q?a9QxkLyXJAtaVj6JHtJeTRfAcV1XXkhQT1b9Czs2eUOg3Bp3vAQmS23UeoqJ?=
 =?us-ascii?Q?VHKylwSzWDQ+yXYxFxTGKh1RSC4FpahXsDNJ51uXytlZfcLIRxwFZiL6n3bU?=
 =?us-ascii?Q?r0j4ebsZz6RSo56OU3HPg8BW/1WQXRcnZKc3adhayCKkKJyzu4/33+qvRD22?=
 =?us-ascii?Q?80G20vduJ5+RSmPzerpqUFl5K5drJxNSzJ+yjBsEWQJSuo9tFdZTQ7gy9UqX?=
 =?us-ascii?Q?VDF7ucktmNAPK058g0HQV0y9B2Jh?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d80e20c4-2429-4704-2669-08df5607a093
X-MS-Exchange-CrossTenant-AuthSource: JH0PR01MB5779.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:18:08.1119
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR01MB8354

Queue KVM_REQ_UPDATE_CPU_DIRTY_LOGGING in kvm_arch_vcpu_create() when the
VM supports hardware dirty logging. Before the first guest entry, the new
vCPU reads the dirty-logged memslot count and configures Page Modification
Logging (PML) accordingly.

A newly created vCPU can run with PML disabled while KVM relies on PML to
track guest writes. When KVM re-arms a writable SPTE by clearing its Dirty
bit, the next write through that SPTE sets the bit again. If PML is
disabled on the vCPU that performs the write, the CPU records no PML entry
and userspace can miss the page in the next dirty log.

KVM sends KVM_REQ_UPDATE_CPU_DIRTY_LOGGING to online vCPUs when the first
memslot becomes dirty-logged or the last one stops being dirty-logged. A
vCPU that comes online after that walk misses the request.

 - SVM creates vCPUs with PML disabled. If userspace registers a
   dirty-logged memslot before creating its vCPUs, they start with PML
   disabled even though dirty logging is already active, and stay that
   way until dirty logging is turned off. Firecracker uses this ordering
   when dirty page tracking is enabled.

 - VMX enables PML when creating a vCPU if a memslot is dirty-logged,
   see vmx_secondary_exec_control(). PML can still be left disabled if
   the first memslot becomes dirty-logged after that check, and the walk
   finishes before the vCPU comes online.

Use smp_mb() to order the update of nr_memslots_dirty_logging before the
walk reads online_vcpus. On the vCPU side, kvm_check_request() clears the
initial request bit and executes smp_mb__after_atomic(). This orders the
increment of online_vcpus before the handler reads
nr_memslots_dirty_logging. Either the walk finds the new vCPU and queues
an update, or the initial request handler sees the updated memslot count.

Fixes: a85863c2ec55 ("KVM: VMX: Dynamically enable/disable PML based on memslot dirty logging")
Fixes: 0d7fbc059f33 ("KVM: SVM: Add Page modification logging support")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Wang <wei.w.wang@hotmail.com>
---
 arch/x86/kvm/x86.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 81caa3b32fb4..5a4c1ae29107 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -9504,6 +9504,16 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	kvm_vcpu_reset(vcpu, false);
 	kvm_init_mmu(vcpu);
 	vcpu_put(vcpu);
+
+	/*
+	 * kvm_mmu_update_cpu_dirty_logging() only updates hardware dirty
+	 * logging, e.g. PML, in online vCPUs, and this vCPU isn't online yet.
+	 * Have it pick up the current state when it handles the request, i.e.
+	 * before it first enters the guest, which is after it comes online.
+	 */
+	if (vcpu->kvm->arch.cpu_dirty_log_size)
+		kvm_make_request(KVM_REQ_UPDATE_CPU_DIRTY_LOGGING, vcpu);
+
 	return 0;
 
 free_guest_fpu:
@@ -10318,8 +10328,19 @@ static void kvm_mmu_update_cpu_dirty_logging(struct kvm *kvm, bool enable)
 		return;
 
 	nr_slots = atomic_read(&kvm->nr_memslots_dirty_logging);
-	if ((enable && nr_slots == 1) || !nr_slots)
+	if ((enable && nr_slots == 1) || !nr_slots) {
+		/*
+		 * Only online vCPUs are sent the request, a vCPU that isn't
+		 * online yet handles the one it was created with, see
+		 * kvm_arch_vcpu_create(). Order the update of
+		 * nr_memslots_dirty_logging before the walk of the online
+		 * vCPUs, paired with the full barrier in kvm_check_request():
+		 * either the walk finds the vCPU, or the vCPU sees the new
+		 * count when it handles its request.
+		 */
+		smp_mb();
 		kvm_make_all_cpus_request(kvm, KVM_REQ_UPDATE_CPU_DIRTY_LOGGING);
+	}
 }
 
 static void kvm_mmu_slot_apply_flags(struct kvm *kvm,

base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.51.0

