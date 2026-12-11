Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167403;
	b=4wGDBew7mb2m5LTWF9PdrnRdRigdQ/lrptWMQAnw7oeNuHZsqLg4j86R+USdDADulIYs
	 wWaVjdga8u8jpqjIjyWlg8mL8+0zdlajHjD7Oygvr3rCJZR/arERea4hWgCSqwVxAc2MM
	 HWIY8QERumHX7XXEIP9BOcMywF2qBQ2h4WYIeTEa2MVI2oi6gSYdAFQ4igQduzsqmmJNT
	 97g6w0daiIqlRRogH36ywylJYOHbF9yTvR/rgbrahDEA4+GHS7OKK8XhezqWE3kwMAr+g
	 zmWInSJk0PRPinK34m/vFR0XDwSxwsaupm/SFd3K35SwaZU5fyhs+CPshkYTJGc1x7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167403;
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
	bh=/YJJntWuZQOm9w6JPNw/D8rKhhx4Yypc2jLoB0GSnjo=;
	b=M17ybXNqvusn5Sjaku4ZEPsLLBiz8MT26nKH81pmIkey09dMSQgdab9Y1XhHtJNKa47o
	 82sHCIPtF83KDOCxcL0UbUUm37BKMLTDJ22VtGfdNzf1JfUmLJZp7oOAeaXHOvjeZKepL
	 qSHgMDUdOKI4u2f8t+nqDuvDiklAUGiFKhhiVssQhdVqAwdHmO7FjrYriDyXbc6g+ZNgK
	 dLZTwp/6z9EpUwv36J/F14gCcBH90T46GgEvgFnHhtAlBDRjHI17K/YPcNcLS/sIpXFXj
	 TbIch2vCuSlsDpgjbNm2deJIjs+1dI8Q1/Ro+SW1qJU6923pL9em3HQ/cdPnz8lAd7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uU21FwkD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC56606A334;
	Sun, 13 Dec 2026 13:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC56606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uU21FwkD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MlgPiwA/5s4bAIaWqri1/w2vbnT1+i/BQT1ds70J+HSjDe2FZncHKEhA4MgI2lBC4KbSlBBLhWpPoXVoygfoajJEc/dPd+JoLk7a9A619tZgJAxdDbjw588G0PohzpiKH5tgxHNWL8KtdmQFog5HLCuZVueImF4bFOJYm/B75KrPZVqNaQm3t1D8uL7BKTBRzMDERuJkSxByCo+LI7VK+ZM5+ABUJSycmd0KI/vsJXap1yzj8kq8mr5WKmpY0YChm2JVEYzcbaVj7KNHUoQ0IS6nyV4SPoNDZdvR47p3LPvgEwlXoXD1YBA9VPxA3uJPs3EPS3/1UUgBHfJn3HpmHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/YJJntWuZQOm9w6JPNw/D8rKhhx4Yypc2jLoB0GSnjo=;
 b=Sl9n1zQBS+a/KnDb/a+MR9GMKF6IZGNt80FNNtsI0K9u7mUFWtRxlqHptbiIQOThnYSxV9izoTbi3cV99tvX1uej/6vo1gj9NSFHP1cw4D3bCxJZyEASx7sppsX0yKuLwm76tsuSuvTfTyQjLhffZNkWp/qv308r06KY59BeQR3PijGE/WXaUZIIURL3GiQj8m16Qwm0skHxiz95SA6NGAS/3tAgFo4qqGKudtwtbfHfkhl2ruO3iWwgQMVb66jHBpouMWcBNJHCfwhDzvn/v+eqs5ISv6WUvRWfuUteX1R9lnK6o/Oj1qa+AIvximq6JZg4fwMJRMatlqVGLkKbKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/YJJntWuZQOm9w6JPNw/D8rKhhx4Yypc2jLoB0GSnjo=;
 b=uU21FwkD7egzzbYh1hS6R16UV0vUml2TXWo/gQI/KmN0c3gAtlz+QIUy91ONoVb7y9OM0GB3u15o/0+4fu1Gxcxgq4yoAR60JQfG1ViHw+nWHXgpGuMFKDxaztZdqNVi25D3gG6VfvkdnS5d05aE4wAA9D1sFiboW3tg6fAIWwM=
Received: from CH5PR02CA0009.namprd02.prod.outlook.com (2603:10b6:610:1ed::10)
 by PH7PR12MB9101.namprd12.prod.outlook.com (2603:10b6:510:2f9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 13:09:58 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:1ed:cafe::2e) by CH5PR02CA0009.outlook.office365.com
 (2603:10b6:610:1ed::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:09:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:57 +0000
Received: from purico-e9db-os.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 13:18:17 -0600
From: Pavan Kumar Paluri <pavankumar.paluri@amd.com>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <nikunj@amd.com>, Pavan Kumar Paluri
	<papaluri@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH] KVM: SVM: Enable PML on vCPU creation while dirty logging is already active
Date: Fri, 11 Dec 2026 19:18:09 +0000
Message-ID: <20261211191810.713379-1-pavankumar.paluri@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|PH7PR12MB9101:EE_
X-MS-Office365-Filtering-Correlation-Id: c623df26-19c2-438f-e57c-08df591a633d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|56012099006|11063799006|261009223027099003|18002099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	aW1l8TLJ+tjIZNeNG7OlQEfBk7QHmXgtPQ7FquG3+IkdqnQrqnZ34K30zHlhLuBIrs4nsiepNkRT8asPkFnwb69J7mfj3WSmVkJn4zSkI6ZxC4sZr5hJvNaQtTfB3jbWTFDij3eyPo+dtBfaLZGIRU7pnyaxllNbH8BLySH4sq6ozn7Lua5LGlpRAdpZVvKXUL+aafIt1rqogaycmY7XtLPNIxhAl4AW2gt47Rz/fY+hLBH/CS8IvibwlIEovzUtMZGfHzx1xkALQF1WYSM7iD5LJM0loT0hPlOnyQ3E1PPZ1N9pBJaVOe6q1Tmj7xnBx18LZF15rCv6aFUbFaksFYljM14xhu3Xk2Tuv1FUdDIogU0VeliYnJ5KVTVAtzAKagp6r44zSm0q9Kv1erb37aBRC2XeXXFkDW5/38HBqrrBaNvwT7IkV5o/pJ1Z/TXqs3atscvg0iU3K4oKfvqKWMKbCrOu00mdnak9q3TgLG+c5+dIkF2IM37J81bmP0aSmwgMFZ7PXrKaE92/WC+rR8cJFSErz4rFULxKlC6Dfuzkkx/qQihiFpGJ8DhLLm+b2o1Oo6wP7tvqM9RHNsY/jfD1Gbr1kXD9GzowEhFAH/44MATKUZLWMbmIcA7aQGK8ujzPVJNwDH/NulQXL91Ep/YfzzP9W2iNcMQQGRu+1ulfprRP1lrfLGf+fqGK8PsOhjircYHyU6vzxFbXEa7kww==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ENhbHo4aHLDNsRSnSkG8XjDBeEQhgMF91C3vAgR+0SLlJ6b89t6aJWm2WdWzJtfEpndxY8HIuGkpqB2ZUh0KpySvruLzE71+wd5uJ5FOqi6jG5vH4PB1wyC44l6t9ugFlEWKXyjKuW0c0iPut0NpbQj47jJAFrMQgyJXn+9Cxyu+XOWtNaYUVk9DLBpYePKrlaq5aKcT9JkXXZloipll1yXH4gQ94IbJCsJJM7cB99q/roBI2ryuVbcojyZsWo2TZQcWD810YBbbVNnhoW7rgRyrYQJQUw1t5TmnKLQerwBSgI2B5KNvsS6sOtX70YDlPAD0hTS2JaBtJUP03rpzDwul0gOKGHj7FBnJhXQ1El055H1ENM5O4FR2i0OuRF/gx5hQzvU3s2RuFybU/GTKOPL1I6eWLCMqVPf2LpWEiJl8jTwSBuwyuCxwIc0CssFL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:57.8366
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c623df26-19c2-438f-e57c-08df591a633d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9101

From: Pavan Kumar Paluri <papaluri@amd.com>

PML is enabled only by a request issued when dirty logging starts, and a
vCPU created later never receives this request. Such a vCPU runs with PML
off, and as a result, its writes can be missing from the log. Dirty logging
relies on PML to record writes to pages whose dirty bits are already
cleared.

Set SVM_MISC_ENABLE_PML in init_vmcb() when dirty logging is already
active. This is safe because INIT and SHUTDOWN leave the VMCB control area
intact.

Fixes: 0d7fbc059f33 ("KVM: SVM: Add Page modification logging support")
Cc: stable@vger.kernel.org
Cc: Nikunj A Dadhania <nikunj@amd.com>
Signed-off-by: Pavan Kumar Paluri <papaluri@amd.com>
---
 arch/x86/kvm/svm/svm.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..da8c1b00db2b 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -1287,6 +1287,15 @@ static void init_vmcb(struct kvm_vcpu *vcpu, bool init_event)
 		 */
 		control->pml_addr = (u64)__sme_set(page_to_phys(vcpu->arch.pml_page));
 
+		/*
+		 * PML is enabled/disabled when dirty logging of memslots
+		 * change, but it needs to be set here when dirty logging
+		 * is already active, e.g. if this vCPU was created after
+		 * dirty logging has been enabled.
+		 */
+		if (atomic_read(&vcpu->kvm->nr_memslots_dirty_logging))
+			control->misc_ctl |= SVM_MISC_ENABLE_PML;
+
 		/*
 		 * The VMCB control area remains valid after an intercepted SHUTDOWN
 		 * (AMD APM Rev 3.45+), so only initialize PML index on reset to avoid
-- 
2.43.0

