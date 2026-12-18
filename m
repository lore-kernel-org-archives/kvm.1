Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606404;
	b=b8PEbAy5Kz075xgFy+Xu16Vr6X7vpxCx23QZMO2OtK4opMq7lX6eKsRRk67X2Gp+MIKC
	 3v5otyexwSwho9E3JjslWdrfL/8AD3dkBpri3bu0k76OBTkI4mKwmz/6fny9ThPcxlcuY
	 MmoTD6TPXYm9hsl8+ySeu68tI6XcjFar0/xBsejcZE9Cp+zEZNPy6sw6gDZKIL6xnuvQY
	 1YXBWyopgKPjQCr609IeBuKP4xW/UDT/8WuY9Gtvc5YqzAmAAOlSIUUzNeZyHiS/AsKku
	 +djF7/a0mIa/KlJEC7tutXJXHzHi95v1CIQWxdgCIG64isd/OJ+FszYrAcc0zPFU0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606404;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JsxjYd6y95ox8fZ9E1NgJvtBipSMHoHtPAsOPIJE4Fs=;
	b=YH/x6kdGOMpQ11ot+9dBF9ksXpTOXF0LeNU1J/R4mW0qX9xB24o4BQcamKZ7TxZvgcJX
	 eotSDntkLilo+T9+CrhdgO94ExL5zHWYvODeP1/ZOoKLsC1qFy4owny4LPdkHxDlaIJKe
	 earaR44bzAGAp0PytcHCznFYTL5H9x0brgbe2xOiZSunct7FvKNWxjcpDR/sNBt9WSkxk
	 bqUe+uVR+Ccg9bNeP+BKAXqB8P8oYozofuWQ+brjQYbrqVsbjSXmOkn/cf+26NHn9tgg1
	 91x2X0DWuuQFXd8rVb7rCF7meI84nFknPx3vm2my2sKkiN9KrPtNJRYEO/qtdRppowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uX2wWBng;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3B0A606A331;
	Fri, 18 Dec 2026 15:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B0A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uX2wWBng
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A0541476;
	Fri, 18 Dec 2026 07:06:40 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id EDC793F86F;
	Fri, 18 Dec 2026 07:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797606403; bh=YnbPXicoGurZzyZOlC07YqR14rri+5BKU3mPuB8z5tM=;
	h=From:To:Cc:Subject:Date:From;
	b=uX2wWBngBZFvH+MGmSpoK78mSNl7ySQ/l+3f2wN9HxAmlVzR2aXyZheKkzqdNz3MZ
	 ADpF0fzT3oX8JcjV+W4fdYfAtAObdhQUdbG2rctwdq89NcHHiCateYnww6jDFQRhnH
	 23wazTrC56slOy0z7ng1Vz9pOy1Piy/X24ugUvLI=
From: Jia He <justin.he@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Alex Williamson <alex@shazbot.org>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommu: Allow hardware MSI regions on unmanaged domains without an MSI cookie
Date: Fri, 18 Dec 2026 15:06:24 +0000
Message-Id: <20261218150624.2231800-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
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

When VFIO type1 creates an unmanaged domain for a group with an
IOMMU_RESV_MSI region, it skips iommu_get_msi_cookie(). Writes to
that region bypass the IOMMU. On arm64, virtio-iommu can report the
ITS doorbell as IOMMU_RESV_MSI.

Before commit 06d54f00f3f5 ("iommu: Drop sw_msi from iommu_domain"),
iommu_dma_prepare_msi() returned success if the domain had no sw_msi
callback. It now returns -EOPNOTSUPP for this domain because it has
no cookie. This causes its_irq_domain_alloc() to fail. For the first
MSI-X vector, msi_handle_pci_fail() turns the error into -ENOSPC,
which VFIO_DEVICE_SET_IRQS returns to userspace.

Installing a fault handler changes the cookie type from
IOMMU_COOKIE_NONE to IOMMU_COOKIE_FAULT_HANDLER without setting up
an MSI mapping. For either cookie type, allow the device to use the
doorbell address directly only if the domain is unmanaged and the
address falls within one of the device's IOMMU_RESV_MSI regions.

Fixes: 06d54f00f3f5 ("iommu: Drop sw_msi from iommu_domain")
Cc: stable@vger.kernel.org
Signed-off-by: Jia He <justin.he@arm.com>
---
I tested VFIO_TYPE1_IOMMU with one MSI-X vector on virtio-net-pci
in an arm64 KVM guest running v7.4-rc7. With virtio-iommu,
VFIO_DEVICE_SET_IRQS returned -ENOSPC before the fix and 0 after it.

I also checked the software MSI mapping path (IOMMU_RESV_SW_MSI)
with SMMUv3. VFIO_DEVICE_SET_IRQS returned 0 with the fix applied.

 drivers/iommu/iommu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b486b8bbd1fc..767e8fbd3c77 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -4223,6 +4223,25 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_done);
 
 #if IS_ENABLED(CONFIG_IRQ_MSI_IOMMU)
+static bool iommu_is_hw_msi_addr(struct device *dev, phys_addr_t msi_addr)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	bool found = false;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	list_for_each_entry(region, &resv_regions, list) {
+		if (region->type == IOMMU_RESV_MSI &&
+		    msi_addr >= region->start &&
+		    msi_addr - region->start < region->length) {
+			found = true;
+			break;
+		}
+	}
+	iommu_put_resv_regions(dev, &resv_regions);
+	return found;
+}
+
 /**
  * iommu_dma_prepare_msi() - Map the MSI page in the IOMMU domain
  * @desc: MSI descriptor, will store the MSI page
@@ -4258,6 +4277,12 @@ int iommu_dma_prepare_msi(struct msi_desc *desc, phys_addr_t msi_addr)
 		case IOMMU_COOKIE_IOMMUFD:
 			ret = iommufd_sw_msi(group->domain, desc, msi_addr);
 			break;
+		case IOMMU_COOKIE_NONE:
+		case IOMMU_COOKIE_FAULT_HANDLER:
+			if (group->domain->type != IOMMU_DOMAIN_UNMANAGED ||
+			    !iommu_is_hw_msi_addr(dev, msi_addr))
+				ret = -EOPNOTSUPP;
+			break;
 		default:
 			ret = -EOPNOTSUPP;
 			break;

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.34.1

