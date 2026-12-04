Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378139;
	b=KG2dQkVQx39fP3Pmy380RFTn29vQVKsUID2BQRpVJyCLBuF0rQW1D4bDKegzVuxc4u2B
	 SmZFmtNrm1S/lEZ++Jhc/6NycNSNMMH9ZGUL+7laVxibJ0afJ/Ds3IgVXIdnY4O4JVR+v
	 QsKpgSTDNDFM1gu8Kv8PcGwFtyAYyh6vLYTuO1Ma8E4ipcZJEh+in45ThkN/kLcGUHXSA
	 sb/Qxfo28AE4a8a8cFmoX1gjesg7R3VDNgzxTqdB0zZu1RS18Jw8dtjuN8KTB0FnJuOM0
	 a4Z9i/QlO4X6fGVAqdmBXGEcRaZC9+0bQ00Cv3Q/D3Lzw56tF42a0BCY+2Y/3ha3rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378139;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=24PcBuKL6ATPDVw+t9jrj79/i2BQnuh/8U/u6OZtilw=;
	b=EY5PZuXbz8QwF2z72qUV8Gwgn5BuewvaJOkjRP+iKnt0pDlSY5ty3ECeboZ/+rxX0X1a
	 DHALL1KoeGAgBX6naWcd7VaK2gmeV9nbn+ZpRnNhJA2s/YCGpQ7riEGNfDMV39CC4R2N6
	 TRGrQTEgh1o8fnDN0acXAwOIevvCkPTCGb9H74OBigd/8B8cLqrs0Y9Z0iMJWDd3xuPb+
	 ndPhuGRuiIhnXTmcNUqOiyUpgqy6qi8kpi40BEMyAAz96T8dUI8hPNdGYVC6I4J2BzH0n
	 q8z8rRPfuT099YSk3e1PhfS6ZUhzYuHc85+sf3uYR/lOra8Khww6XlGwg5ttOjFFbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B2sY6RFF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ILJnQm+f;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C7C606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 09:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C7C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B2sY6RFF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ILJnQm+f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796378137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=24PcBuKL6ATPDVw+t9jrj79/i2BQnuh/8U/u6OZtilw=;
	b=B2sY6RFFwevQLMI04BUmNUGzr64mlI2I4rYmcghI/jrjDDNtjO1aPtws4e6xrs/qE1OrcK
	YEetMU/yMwYstNhjrCA2EI4kPHDkfMc0KChTagiUvhnu3Fofqc8+iLL3sC4FuSzm8V0oE0
	gydrvqHyGfwPongs2qnQGuOl4e+ok64=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-280-DpXj_5ODO2GI-iHPUaauQA-1; Fri, 4 Dec 2026 09:55:35 +0000
X-MC-Unique: DpXj_5ODO2GI-iHPUaauQA-1
X-Mimecast-MFC-AGG-ID: DpXj_5ODO2GI-iHPUaauQA_1796378134
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a68703d177so399130f8f.2
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 01:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796378134; x=1796982934; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24PcBuKL6ATPDVw+t9jrj79/i2BQnuh/8U/u6OZtilw=;
        b=ILJnQm+fY0trmaRPkyud5FV50hHWx5Yved2/RkmYOJUw60X2r1WKyf8iVIUpLj9IY7
         bGlSS24wiTa6MybyiYhLwxOW3P9HzGoI4qpl89qx8a/YuQxl8CcO2W4g/6TyjAw9TFpk
         R/M7K96BAy9eu9dk6yEh8CkHs+HtHoaVw8+uFBr3mfJgHWTOtA4EzBriikTkmlz9j5D/
         +xNf41DkeWvXsop33V5FWx9TyBOV9GEarSeV4YvSmX8MkuDxVzQOhFShZouC5eXHsNMG
         plVSupTPviWekrL0B8NZ26bAojCWRrJtHS13+1Kdyv0njBQ6xiz4O5LO+ttP+XjFkjII
         a1LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378134; x=1796982934;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24PcBuKL6ATPDVw+t9jrj79/i2BQnuh/8U/u6OZtilw=;
        b=oAy39Eq4hZWqMLbT0j8JtHvI4iaF8cDFE7LzcCLdG5M9uLD1LExTC1GZh90aelf08m
         IslWLHHE+w5kqjdxZxcLgNHD2585U3n6aor7kly5pA+42fMsgap0B3iYXIPNSSFcITVm
         EGx3wHSteFW6kk0kIVstBclVCfpXGm2O7NreKTQ++x75KSzNH+/pqRp3fYuqWpKq9cq1
         GsNxCii4rzjZp+n1QMARK9dxb4RSA8X36fWhw4vIVo1OpQP31Qqi0vtkoXwmDI6cLkjo
         yQMnUabNSE9PnecamYILH6Sb7y07Eq1QsPSLwkSpaxYIMAALlUkuu4iIx61gqaaVWXi0
         qnYg==
X-Gm-Message-State: APuU4Z+dXuCIrHdQ1k6xAXna2w/PkV1VLMCPNJAnOGpW4xFW4RuiusLK
	5mRYoPfZUuV0d7a/yjnBgtRgKLJgL5f/vzgoAZnmljsBzNspLx6DoaUVysADHVgrHYyagyW3UzO
	0uvKXVvYxPnRap9mDpkFur6SqgN+/cgTSVpNFEVToLpYGEYh6WKCMLavsYZ9WWg==
X-Gm-Gg: AZFdTZcZWWcddAf4iLyI9du8qSIupou7EyKwbpMu5IfbtBt/tXNCKUtQlPQgcUQJgOn
	OLxtM2CXTK6RSVF17r9vxER/PIgutJXPxcTlhQSkdZZpCSn0nfFCsM+MsaEcjY5hQ5FZm5B4h3q
	sUX0JBOjN3GFmUyhYMhRxsQPo1u07TrSlfGd/INZKTMKRwDy1qjEjLZM9aCszOZCIv1P25Y7fJc
	lciNN9nVFXrGQGBNqrQXr6YUWpqkg6TEQPyGGfF45nMExOZx59phcyEcwvBl1/6ym9ncGeJw82J
	cGiS8N3z57OF2iZoJSGvQNaKAp3hf/Imf6dfMEcXf+0XYI6tPQy+H8saBK3YXhF5DE5fZ5zR1BD
	Eqaa5zTiJ9RBAEsirV5HWjiTOc3lXjZSFMtC1XZ1TzQ==
X-Received: by 2002:a05:6000:2903:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4d1e236050bmr3057307f8f.7.1796378134042;
        Fri, 04 Dec 2026 01:55:34 -0800 (PST)
X-Received: by 2002:a05:6000:2903:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4d1e236050bmr3057250f8f.7.1796378133439;
        Fri, 04 Dec 2026 01:55:33 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm4666372f8f.27.2026.12.04.01.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:55:32 -0800 (PST)
Date: Fri, 4 Dec 2026 04:55:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org
Subject: [PATCH v6] vfio/pci: expose ACPI _ROM through a device region
Message-ID: <fc3a67c19998f3fbfcfa3511a87a56f07697c9a1.1796376699.git.mst@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Some GPUs provide their option ROM through the ACPI _ROM method.
According to the spec, _ROM, if present, must supercede the
PCI ROM BAR, but VFIO currently provides no means to access its
contents.

Let's report it through a new VFIO_REGION_TYPE_ACPI subtype:
VFIO_REGION_SUBTYPE_ACPI_ROM.

Note that _ROM size is not provided by the firmware and has to be parsed
from the image. Let's leave this to userspace.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---

Changes from v3:
	Drop rom cache and size heuristics, userspace can handle them.
	Document source of 4k alignment information.
Changes from v2:
        Leave ROM BAR alone to avoid a risk of regressions.


 drivers/vfio/pci/vfio_pci_core.c |  1 +
 drivers/vfio/pci/vfio_pci_priv.h |  9 ++++
 drivers/vfio/pci/vfio_pci_rdwr.c | 81 ++++++++++++++++++++++++++++++++
 include/uapi/linux/vfio.h        |  9 ++++
 4 files changed, 100 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 511dcb49d2f6..8b43b5148f18 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -831,6 +831,7 @@ EXPORT_SYMBOL_GPL(vfio_pci_core_close_device);
 
 void vfio_pci_core_finish_enable(struct vfio_pci_core_device *vdev)
 {
+	vfio_pci_register_acpi_rom(vdev);
 	vfio_pci_probe_mmaps(vdev);
 #if IS_ENABLED(CONFIG_EEH)
 	eeh_dev_open(vdev->pdev);
diff --git a/drivers/vfio/pci/vfio_pci_priv.h b/drivers/vfio/pci/vfio_pci_priv.h
index 4e7162234a2e..1af780d7f1f3 100644
--- a/drivers/vfio/pci/vfio_pci_priv.h
+++ b/drivers/vfio/pci/vfio_pci_priv.h
@@ -44,6 +44,15 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
 ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite);
 
+#ifdef CONFIG_ACPI
+void vfio_pci_register_acpi_rom(struct vfio_pci_core_device *vdev);
+#else
+static inline void
+vfio_pci_register_acpi_rom(struct vfio_pci_core_device *vdev)
+{
+}
+#endif
+
 #ifdef CONFIG_VFIO_PCI_VGA
 ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite);
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index df8848087681..b1489c5178c4 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -10,8 +10,11 @@
  * Author: Tom Lyon, pugs@cisco.com
  */
 
+#include <linux/acpi.h>
 #include <linux/fs.h>
 #include <linux/pci.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/io.h>
 #include <linux/vfio.h>
@@ -198,6 +201,85 @@ ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 }
 EXPORT_SYMBOL_GPL(vfio_pci_core_do_io_rw);
 
+#ifdef CONFIG_ACPI
+static ssize_t vfio_pci_acpi_rom_rw(struct vfio_pci_core_device *vdev,
+				    char __user *buf, size_t count,
+				    loff_t *ppos, bool iswrite)
+{
+	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
+	struct vfio_pci_region *region = &vdev->region[index - VFIO_PCI_NUM_REGIONS];
+	u64 pos = *ppos & VFIO_PCI_OFFSET_MASK;
+	struct acpi_object_list params = { ARRAY_SIZE(args), args };
+	struct acpi_buffer result = { ACPI_ALLOCATE_BUFFER, NULL };
+	union acpi_object *obj;
+	size_t available;
+	/*
+	 * ACPI limits requests to 4K, and some FW seems to only handle
+	 * full 4K aligned blocks. See
+	 * ad4a36263535 ("drm/nouveau/bios: split out shadow methods").
+	 * and
+	 * d1626a965141 ("drm/nouveau/bios: fetch full 4KiB block to determine ACPI ROM image size").
+	 */
+	size_t skip = pos % SZ_4K;
+	union acpi_object args[] = {
+		{ .integer = { .type = ACPI_TYPE_INTEGER, .value = pos - skip } },
+		{ .integer = { .type = ACPI_TYPE_INTEGER, .value = SZ_4K } },
+	};
+
+	if (iswrite)
+		return -EINVAL;
+
+	if (!count)
+		return 0;
+
+	if (ACPI_FAILURE(acpi_evaluate_object_typed(region->data, NULL, &params,
+						    &result, ACPI_TYPE_BUFFER)))
+		return -EIO;
+
+	obj = result.pointer;
+	available = min_t(size_t, obj->buffer.length, SZ_4K);
+	if (skip >= available) {
+		kfree(obj);
+		return 0;
+	}
+
+	count = min(count, available - skip);
+	count -= copy_to_user(buf, obj->buffer.pointer + skip, count);
+	kfree(obj);
+	if (!count)
+		return -EFAULT;
+
+	*ppos += count;
+	return count;
+}
+
+static void vfio_pci_acpi_rom_release(struct vfio_pci_core_device *vdev,
+				      struct vfio_pci_region *region)
+{
+}
+
+static const struct vfio_pci_regops vfio_pci_acpi_rom_ops = {
+	.rw = vfio_pci_acpi_rom_rw,
+	.release = vfio_pci_acpi_rom_release,
+};
+
+void vfio_pci_register_acpi_rom(struct vfio_pci_core_device *vdev)
+{
+	acpi_handle handle = ACPI_HANDLE(&vdev->pdev->dev), method;
+	int ret;
+
+	if (!handle || ACPI_FAILURE(acpi_get_handle(handle, "_ROM", &method)))
+		return;
+
+	ret = vfio_pci_core_register_dev_region(vdev, VFIO_REGION_TYPE_ACPI,
+						VFIO_REGION_SUBTYPE_ACPI_ROM,
+						&vfio_pci_acpi_rom_ops, 0,
+						VFIO_REGION_INFO_FLAG_READ, method);
+	if (ret)
+		pci_info(vdev->pdev, "ACPI _ROM region unavailable (%d)\n", ret);
+}
+#endif /* CONFIG_ACPI */
+
 ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite)
 {
diff --git a/include/uapi/linux/vfio.h b/include/uapi/linux/vfio.h
index e41437fa17ad..6e81844d47ad 100644
--- a/include/uapi/linux/vfio.h
+++ b/include/uapi/linux/vfio.h
@@ -345,6 +345,7 @@ struct vfio_region_info_cap_type {
 #define VFIO_REGION_TYPE_GFX                    (1)
 #define VFIO_REGION_TYPE_CCW			(2)
 #define VFIO_REGION_TYPE_MIGRATION_DEPRECATED   (3)
+#define VFIO_REGION_TYPE_ACPI			(4)
 
 /* sub-types for VFIO_REGION_TYPE_PCI_* */
 
@@ -428,6 +429,14 @@ struct vfio_region_gfx_edid {
 /* sub-types for VFIO_REGION_TYPE_MIGRATION */
 #define VFIO_REGION_SUBTYPE_MIGRATION_DEPRECATED (1)
 
+/* sub-types for VFIO_REGION_TYPE_ACPI */
+/*
+ * Read-only PCI expansion ROM from the device firmware's ACPI _ROM method.
+ * Size is always zero for this subtype. Userspace can parse the ROM image
+ * to determine its size.
+ */
+#define VFIO_REGION_SUBTYPE_ACPI_ROM		(1)
+
 struct vfio_device_migration_info {
 	__u32 device_state;         /* VFIO device state */
 #define VFIO_DEVICE_STATE_V1_STOP      (0)

base-commit: 0b75cdfe60c4db031d8a6dcdf5c7ceafcfe5fa02
-- 
MST
