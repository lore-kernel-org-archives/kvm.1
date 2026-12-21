Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859521;
	b=fS2iEapZeaMAmBiBUITxuE+NiHF5hNf08wL+KPEGnt6edto3pMKwHvTJ/bkIQgtP0oZQ
	 UYSM8XwH8vsP+f9YceAebtlva9NyukqtICzAIDaR1IZ53LKLzsp0jqvyTWLQ5aAMFu05n
	 RdHjEXmPpRm3g0EhK4RxS+8NQzDbSwsIfkACD+vmmyJSs9WSXNJZAm2D91H5Ub9QAOvAt
	 dLOrjCBlTzBaNbCNYlU3ghSBIi844mYn3HTanjCco/58zk6/IjKJOVD1VM2HbB57p4NIu
	 W+KFxmgOmLVfTcbuaLdXtQ2TXNe/jkxDjP+3dvc5ZDLWa77MfN1k1NPJViuXBbMEkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859521;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+0vuU1qy9oXOAWAe92dJnJ1OatVDYW2hPa5Uv+nXVFc=;
	b=jGZk5zOpYdXpF75eUsr75nlCGQlvxgLKyr0vCVsU2KKsKaYStPjTk8haXLvmlnpLbMiv
	 TMr8mHMWuMNTUN6sAWQA/Ymm7MlyOClne1FrH9wwMXCq7xZoXGoEhQBqxWdv+c78fbJ/T
	 lxnUsVIQk7fW88C6TpRdPjYJCX7JXi906nrhcmizEGU4Y9gzHBcVlex3Mtk/VTwDQmQtY
	 WvvYPUbi9OSP8QpA0Dv8iv+bbJEi92lGnFD42g0oabQQhIu35fshmo7mlXyaAge8xLRI/
	 3fTyynnnfk225YYOsg+aKr55K1i5aHg0hsfp/jzblng7DrskjoNAb4AkBgfWy9/bRhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CzfRqqpk;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40803606A31A;
	Mon, 21 Dec 2026 13:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40803606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CzfRqqpk
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+0vuU1qy9oXOAWAe92dJnJ1OatVDYW2hPa5Uv+nXVFc=;
	b=CzfRqqpkf/94smnj/DYiIi6U2i4YiLJgKf7NGfTcPi9jccWgz6e1Dis/kN22gFMjaz3EUMLNu
	4YNrSvBPxLIT8xbqrs00Fqw7DIHEHXnYn5Fb6X844UPoSTncjha1cRVWWvmlYYkL3mLtvKU5tKz
	VQFTLIMo6zA4quzHZsCk56s=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jtJqF00gHzpStY;
	Mon, 21 Dec 2026 21:23:20 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id EEB124057F;
	Mon, 21 Dec 2026 21:25:09 +0800 (CST)
Received: from huawei.com (10.50.163.32) by whupemk100014.china.huawei.com
 (7.152.184.20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 21:25:09 +0800
From: Longfang Liu <liulongfang@huawei.com>
To: <alex.williamson@redhat.com>, <jgg@nvidia.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<liulongfang@huawei.com>
Subject: [PATCH] hisi_acc_vfio_pci: fix guest crash when BAR2 MMIO emulation is used
Date: Mon, 21 Dec 2026 21:22:40 +0800
Message-ID: <20261221132240.173280-1-liulongfang@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100014.china.huawei.com (7.152.184.20)

On an ARM64 host with 64KB pages, the HW_ACC_MIG_VF_CTRL (QM_HW_V3)
device reports only the 32KB functional half of BAR2 to userspace.
Since the reported size cannot be mapped on such a host, the VFIO
core no longer offers the BAR for mmap and a VMM falls back to
trapped MMIO.  However the guest accesses BAR2 with 16-byte
load/store instructions, which KVM cannot emulate through an MMIO
exit, so the guest takes a synchronous external abort as soon as
its driver touches the BAR.  Before the reported BAR size was
honored, the VMM failed the mmap at startup and refused to run
the VM with the unusable device.

Fail probe with -EINVAL for this combination instead, so that the
unsupported device is rejected at bind time rather than crashing
the guest at runtime.  This supersedes the previous approach of
printing a warning and exposing the device through the generic
passthrough ops, which leaked the migration control registers of
BAR2 to the guest.

Fixes: 5ca95322c80c ("hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()")
Signed-off-by: Longfang Liu <liulongfang@huawei.com>
---
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index 863d2bae4640..ae5f305aa2d9 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -1594,12 +1594,25 @@ static int hisi_acc_vfio_pci_probe(struct pci_dev *pdev, const struct pci_device
 
 	pf_qm = hisi_acc_get_pf_qm(pdev);
 	if (pf_qm && pf_qm->ver >= QM_HW_V3) {
-		func_len = pci_resource_len(pdev, VFIO_PCI_BAR2_REGION_INDEX) >> 1;
 		drv_mode = hisi_acc_vf_get_drv_mode(pf_qm);
-		if (drv_mode == HW_ACC_MIG_VF_CTRL && func_len < PAGE_SIZE)
-			pci_warn(pdev, "migration not supported on 64KB pages with QM_HW_V3\n");
-		else
-			ops = &hisi_acc_vfio_pci_migrn_ops;
+		if (drv_mode == HW_ACC_MIG_VF_CTRL) {
+			func_len = pci_resource_len(pdev, VFIO_PCI_BAR2_REGION_INDEX) >> 1;
+			/*
+			 * The guest accesses the functional part of BAR2
+			 * with 16-byte load/store instructions, which KVM
+			 * cannot emulate through an MMIO exit and which
+			 * require an mmap of the BAR.  The VFIO core only
+			 * maps the functional part if it is aligned to the
+			 * host page size.  Refuse the device instead of
+			 * exposing a mapping the guest cannot use.
+			 */
+			if (!IS_ALIGNED(func_len, PAGE_SIZE)) {
+				pci_err(pdev, "BAR2 does not support MMIO emulation, refusing device\n");
+				return -EINVAL;
+			}
+		}
+
+		ops = &hisi_acc_vfio_pci_migrn_ops;
 	}
 
 	hisi_acc_vdev = vfio_alloc_device(hisi_acc_vf_core_device,
-- 
2.43.0

