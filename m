Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033890;
	b=sIafipiUqzP3iX6Me1r1YLiLfFLW5oM/EkfAWR4dbAIi1RmuQCrc4QP2q1doQ0b+QyJi
	 f4qR9dZABSSutLGh5SiMsf+LGLiCdz4BIWUzTR6I61iASAz8mYDknc7aRuP602EnIOUz6
	 ZtQKD5k6NkdgObjRrnsdgeJQ2oIpweXfBPUuqMRjP5NAJlqwbev+Gq8dIN2H8iWMPQut8
	 3ToXU/schyfIsqA4Zo/dZWzSEEvQZOjUcLCGI7yHjciMo5jzIj9N8YPORaBF+C42C47L3
	 7prhQ/nZ9xcu708CZB9GWL+XK5N4ak+TmytGnAPzz5hO381iLR2MSS73XLRoHtmAoFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033890;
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
	bh=noisuYUgb3VP+4h3nMxsoYxrfbo2w4YtIr0J8rg+3so=;
	b=S5uPf+XgLIySHySzX3fBAZwTzpQ/oHrYomVnPl3CuExXjHDZyYMRUVOBWaBpq6Mi3Qkm
	 dCq44G0M0N6EsSSB94NN7Iq2SH9XLak4bk5xWLD6/P6aav23kiZps3qb9KZIRm1hcfJnB
	 etkfNvSDhObSFkAgFq6ZyDU02nnmSDjmV0Oq+zwvEEsGrGNtfIC2Y9aBG1hjW09MwnxSl
	 1INFR1ZlQNkc9LvK78XyTQVCCy7Yz3rHhylUfgbiT8rdFEJ0fLvI2FJQeVg50+nyGLFxA
	 TNnh75jnggqDQrt8JXcwQuoBs7uw1MFzJdkv7HYWffHsfCXnT3sILzJPiI0jKFeKIpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bsl4ThuZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012068.outbound.protection.outlook.com [40.107.209.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F4D606A691
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 10:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F4D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bsl4ThuZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dk16lAHQF7xK730117aZn7r4hQNFCDgP9lpz7tSAS8hAXUD8vjFQl3Ue1eqkrx9WPOwDFLv7sggXj4hP3/WJD+wC16KlYfBzMvCOMtwv3xT9339xNBgWtuFcxS+dwOKqEFsbPIIql7CjWUihUe/Dxq9l0H0hs7d4QX3E1dUkIy1N8HHG+Bmp2aG5XLmoeCvezLZWvueQshBS0mf/fPENT8qycjf7l49HX9M54xMOmEYTLH4QTWXVVwBOTRcZqxNNKhZ1w9pP2nVoOSY8iosNFQXYbXGnvUHuBqDtEVrBiPQABexY59IVdDd1JFEziVVCk8+OvEbNorI4K73xWxkwUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=noisuYUgb3VP+4h3nMxsoYxrfbo2w4YtIr0J8rg+3so=;
 b=ZFU71iXS8PiOIZrkx+5K+RvS0hVPKkVUMKgHrcS2ojdnGWNNDgHMcuECP7GqxnGyFpgbXh46t921X+htxmwoEZukkFrGPoeCk5RIpyBMaKE5iPLTpwzb5NYLp5MplpIB9jjL9ugo+KnXFaNN3rUz9chJ0PS8iMmQc2NYCSmtAnN0/t0mDGJlSZieG50GaGYmm9Ozpk0rzS2iHnqzbt3CwIDwtnMErsE+3L+4WuQOPDlT6LUmPgDROpNE1fFTd8vWWGrpHsMkdOIIuh1+m3Mkm+QOWaie1IsQHz7CXIdmAjiijiFPcfB1GlfHHrnDbaZbJ+iCsP3LO3BqT3rDQApBZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bull.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=noisuYUgb3VP+4h3nMxsoYxrfbo2w4YtIr0J8rg+3so=;
 b=Bsl4ThuZwzSgGAGfCgMEJuptVFgDVAlu7ecI+SkK7W9s+FisFcF0jz54Gk2cv2qQ+ApKlSYCCnXzjE/mBcE/vtpobgc8z6TiScJQ5son25DmEES4CutcH7BANgSYdYkrXf2omoyI470mSgHJKK2nNbnlY2Knt5d9Ov2h6eSxLdE=
Received: from SJ0PR03CA0270.namprd03.prod.outlook.com (2603:10b6:a03:3a0::35)
 by PH7PR12MB9075.namprd12.prod.outlook.com (2603:10b6:510:2f0::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:18:05 +0000
Received: from SJ1PEPF00002320.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::7c) by SJ0PR03CA0270.outlook.office365.com
 (2603:10b6:a03:3a0::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:18:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF00002320.mail.protection.outlook.com (10.167.242.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:18:04 +0000
Received: from BLR-L1-SARUNKOD.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:18:00 -0600
From: Sairaj Kodilkar <sarunkod@amd.com>
To: =?UTF-8?q?Cl=C3=A9ment=20Mathieu--Drif?= <clement.mathieu--drif@bull.com>,
	"Michael S. Tsirkin" <mst@redhat.com>, Alejandro Jimenez
	<alejandro.j.jimenez@oracle.com>, Ani Sinha <anisinha@redhat.com>, "Igor
 Mammedov" <imammedo@redhat.com>, Jason Wang <jasowangio@gmail.com>, "Marcelo
 Tosatti" <mtosatti@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, "Richard
 Henderson" <richard.henderson@linaro.org>, Sairaj Kodilkar
	<sarunkod@amd.com>, Yi Liu <yi.l.liu@intel.com>, <kvm@vger.kernel.org>,
	<qemu-devel@nongnu.org>
CC: <Vasant.Hegde@amd.com>, <Suravee.Suthikulpanit@amd.com>
Subject: [PATCH 6/6] x86-iommu: Allow multiple AMD vIOMMU devices
Date: Mon, 30 Nov 2026 15:42:37 +0530
Message-ID: <20261130101237.1416-7-sarunkod@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101237.1416-1-sarunkod@amd.com>
References: <20261130101237.1416-1-sarunkod@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002320:EE_|PH7PR12MB9075:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f3be912-e85e-4884-f66c-08df4ecb38f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|7416014|23010399003|18002099003|22082099003|921020|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	uTSCM5lJdFb33NTBmDi9wosEOVmkn8HmjG3muLNC1AMxGeGmo84K0bS1rnXgjXvH1TUWB+n1tYyhHUqB+717FQasqYcfOHnOhHrwuEVCU73c5alytMmE1wtShTE9LIwONGM01xn55NCcPKop4YjClfZtVn3XDZHMEP2gr+yqkmzB+ft5T93KuKZWAmzjTJCKuCnD5XX3RFdiHz9xtyHGnFsaM98Fc2hf11aAc3iE1MRbTDczdPG9BIzrF7E2QS8//hvp9EG5h+8OFbZfo4MoS4viSnyBdTMzWPAMjEqbTaJxGnARccgLcLr9Xt4lxnbpRFsqmjx4F+f4s0lXYfacgolCQwleFIBa+R0BD0u4gOcmSV1RR2ZeNm6v9kxDcbPpPu+fWk25rI1C0M30Rh/W+kCFAPRLIhNtSCp6smM7iOHgoVH8FuZ8HQhS1DwkF7WKYGAbJf4MyQ1N3Tq2RgpIvoTCZ/m4hh2wozI6AS/5TylUfjYBvW7fd+GNckjpPYSiijJXKswqyvbbdX3xVj/pb8eCULTg8uAyjNBW2IQxpoPtt8hcS7jduoCKhivvw8G4a3nuXYpVvbvAewsZ4Iqa8lVKgK+kU7+m/L109Bal+ToNsIK7Zmbro9t9sdDw1BMCDDNAulEKBGaBFGLTSX8oV3Ep3xlicW6PfgjLYsREYTq6+xUTxX/i2vUPzDIKLn7JAf1UQ27r4kPnPiDqZJ0izi9gMR3ayzuszWEqoqvCYQ0jGcDMjn/zQjL8fnYpi3wk
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(921020)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Fcy3RE8woMuvs7FmKw5RzyaFx8/ZV5+99GjAoEYUqiTiu1lAONh/yXjgX6h+eyM33WcGkDuBeLcUFf6MGteW61+1x7E111P4BkFNCef41aWsDU56DmQoTuEV6J1mtDj1IKcmpjvLtbCFZYqpSXDhZ48SEImo0bf4NjfuiAxr3wXy1s90aLK9gDuvJA5eiFASYGkv4Y1V2EvDwYGr39Bo9LWAvP/bVD2Q3EJI1Ii/OAdt6puqqg3KvhKsIA9psAm3VexJpUVNQr2qNOAQ5p/PS4EcXqYhjtu8Sstfj970D8VntzJ13OXvT4YNkj1J9njIIzqaK2AaKik8/G7Um187xpLxJftzd7BKbvRSWecqUlMh2aWaGzUNZ2vN+Ox/hl/3Ngc0IE50sP4m4q3sTteA3xr7bJoVZghEA7DVMnsaOV0GjdMss8JPSRGgiV2efx5W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:18:04.9406
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f3be912-e85e-4884-f66c-08df4ecb38f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002320.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9075

pc_iommu_pre_plug() used to reject any second vIOMMU unconditionally.
Relax that for TYPE_AMD_IOMMU_DEVICE so several AMD IOMMU instances can
be plugged into the machine.

The check looks at the first vIOMMU as well as the new one, so an AMD
IOMMU cannot be combined with an Intel or virtio IOMMU in either order.
Intel and virtio vIOMMUs are still limited to a single instance.

Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>
---
 hw/i386/pc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index 1b1101af0c79..21135f984e8c 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -56,6 +56,7 @@
 #include "hw/cxl/cxl_host.h"
 #include "hw/usb/usb.h"
 #include "hw/i386/intel_iommu.h"
+#include "amd_iommu.h"
 #include "hw/net/ne2000-isa.h"
 #include "hw/virtio/virtio-iommu.h"
 #include "hw/virtio/virtio-md-pci.h"
@@ -1321,11 +1322,14 @@ static void pc_sp_mem_plug(const HotplugHandler *hotplug_dev,
 static void pc_iommu_pre_plug(PCMachineState *pcms, DeviceState *dev,
                               Error **errp)
 {
+    PCIOMMUEntry *first = QTAILQ_FIRST(&pcms->iommus);
     PCIOMMUEntry *entry;
 
-    if (!QTAILQ_EMPTY(&pcms->iommus)) {
-        error_setg(errp, "QEMU does not support multiple vIOMMUs "
-                   "for x86 yet.");
+    if (first &&
+        !(object_dynamic_cast(OBJECT(dev), TYPE_AMD_IOMMU_DEVICE) &&
+          object_dynamic_cast(OBJECT(first->dev), TYPE_AMD_IOMMU_DEVICE))) {
+        error_setg(errp, "QEMU supports multiple vIOMMUs for x86 only with "
+                   "AMD IOMMU, and they cannot be mixed with other types");
         return;
     }
 
-- 
2.34.1

