Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383201;
	b=AhanBnOgksMWB5DBPQouCoHU0q9qtRNrX9bHbZYuvKapJh6fNy/5MrUgJTpX5jNyWk1Z
	 WC5FZrOst0JPN5nVhtoLaEeETcHAx8j0RZBR8+q/Df3XkX2YEMJbD6hrLUK6IChOo0/fG
	 EjimCa30945rtERcY9cqnHtbKYfLecj+8eF/vUDYWPHzSN326AuqLweJ5HqCDul/xn6/Y
	 o0BPv70r6szDFiIMJVUT64T5lQYjNzaLUFKZ/KKOfrpHtKGdpEaxQvBNjo/cMPgmdRe6f
	 6/kmuymRjTieEkeO5ZjMsOzWhKS4Dpmn52AqbzaEw+LCHqA9zqaZneQinqelFeAb+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383201;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=5NtCpcRa4klxB3mQGO+r5hOluFBGpS5EotPZDQnu0zs=;
	b=hJ3TDGOk/O17XuOLze8hkeXbZ3f4OgYBmEGcrs+4Gi/OmsC0A84iGX6ioNXAh7BrZ4AK
	 bJO4Nw//epCZuSU+SmRlxiYs8DgW5tJI5InkYVhxYFi+jUYmJoPspd6FmaV1hXVahu58q
	 h56B1nfoSJSgwojEpY/7i8WjMzLWzwDL3ut9Ltjrdk5E+T4MKvQb4ijeIfOSTuiOs90XX
	 EGp6356zkwFwOMNUBJePYZ8rHmHsbgzjweyZ/psa8R+vFDIkjRBqGNxXhTqFYEu2rh74k
	 z5nqQncYezQENPPR207ay9kX8EWaDkLzULjhrDmW+7a4aGcVOGg4Khb9WQN5Uh3h5dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pmqr0COz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DU7y75Wm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E902606A32C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 11:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E902606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pmqr0COz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DU7y75Wm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=5NtCpcRa4klxB3mQGO+r5hOluFBGpS5EotPZDQnu0zs=;
	b=Pmqr0COzssjZ0nix2/qswOOmRarnjcPTEc0yt48CLAbu0Dzo/nkJFFY8awcCGt9LNAq3WV
	Bw30TFZ+Ai4LaG5bFnywJRdJo9N0kKPsYzWfdJcn7GdGzjdazsIO5VmlWchgWnzorbPEk0
	kYHNkFv2sz2AYqIxlIt+gaa3vAeXKyo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-482-C6Krp6MAOU2iiVmrs9snww-1; Fri, 4 Dec 2026 11:19:58 +0000
X-MC-Unique: C6Krp6MAOU2iiVmrs9snww-1
X-Mimecast-MFC-AGG-ID: C6Krp6MAOU2iiVmrs9snww_1796383197
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e00f3929bso1226892f8f.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 03:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383197; x=1796987997; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NtCpcRa4klxB3mQGO+r5hOluFBGpS5EotPZDQnu0zs=;
        b=DU7y75WmPywX0E9fjvHWk1LGaINafJGpO7sNLbdUiZpQskxKAy9upe1svtOzGz5rkm
         4atqncVeHlLwvp15aQbSbqzvg+hfCp+DA/a5Yh+6QhR8P4wodkoyLnC1uXhAnBqtN/NF
         k4JS+sfGYXTXCuu9CCtKA1qZYmB8KcpdraQIgbOtHt4td1lRRT0cv43QjRtPVMC839pE
         P7cG5a9XtKSraTJOSc0kAkxKfBSyKaCL4Zm1ag6fbHm4jy+SliFdJ+tQH7VUnzJbl8cV
         9B10IlgULHGMOPDltm73XfB4CXGbU5mXJqfy1NIssqaV6spZPz3nn7I7qFzl6IdkmW+3
         tJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383197; x=1796987997;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NtCpcRa4klxB3mQGO+r5hOluFBGpS5EotPZDQnu0zs=;
        b=UzsrCSfHW9wMLSzndZmSoo7ijZUPPOD9bwAmDd4ozjRenTsK8sxd3q+1cEK60qjYQW
         7DxRa6G3nkcwTqtRXeNL7bc3jQysM9rrusLd2qVV/0tCVmC0SldPcZmXnoFclQPznVS1
         rbDEBd5JcaCEjNCqYHarm0bTn8fBHW+IYhShSJuLEY3g/s8FHml1pnBjB5NoUW1055mU
         KTxGR5eNfIgGy0s7fxPuOM15qPm7FtS2GAQcd4kJuj0FDJw6gkuCM0riYga3fJXhakZX
         I4C0ihglupNkswrhQ1MOD2scPENQsuEAy4ddr5Vxol2FNwcOe5SpNQy98o8pk4f8snZW
         A35Q==
X-Gm-Message-State: APuU4Z942nxSmkvBJi8eb2T0WMLGjagNbQ2Mf5laNSGG6QUv0xn+fV2r
	EKIcFYAQNbVva5Zvr9gAUygz0uzJFkN0R0n7Egrs+3hFRXVP3tXcNcfXuijaAkPJOjdZ+oh8zmJ
	GmJLuuxUEvgnhJgYcnI+VKmilafJSd35/groglGcq+lueAQOoKjfX8hHXjvn9TQ==
X-Gm-Gg: AZFdTZeBGh0sOPyzscW9gj4ivZsM4yUQE3uI1uD2OukXMMCE2WL9JjMHWBDFTNheg0q
	zVzG3jcGT9qH/96FiQTZWqvgrAolu/GW7jwhswhFjeLlqzDqZlrcIp+h0zowL55AxAb4KOptN42
	TvbA00OSDQs9OZ0QEngWtdVitAf+mBFKT/7eRu7E6qxEI20zNg3TnrWHuhrs9H8t3qmATi9AM2o
	eE76VxW0MsaY+l3rVUNh/Pxb4rzIDLagQLOmklZyWRhBPxuWfgs3YgOViFAwvox4iSKxREh5SaG
	yiorixrdmTrSH4vHlKpVl2t2twhHLWCPpWhNTf6Q1IKlCsHsr0hNQnz8ia2t+lsMoOvHBK2WdCQ
	1htj1sJQHlcAMb0wMZoPna0/+w599BVwzMqJsfNfnCQ==
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr36415655e9.2.1796383196795;
        Fri, 04 Dec 2026 03:19:56 -0800 (PST)
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr36415145e9.2.1796383196293;
        Fri, 04 Dec 2026 03:19:56 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0a642asm28139165e9.0.2026.12.04.03.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:19:55 -0800 (PST)
Date: Fri, 4 Dec 2026 06:19:54 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org
Subject: [PATCH v7] vfio/pci: expose ACPI _ROM through a device region
Message-ID: <e0ca997750e9064ac6e17e2a7cbe957afed27ab1.1796383014.git.mst@redhat.com>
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

Apologies for spamming, v6 was just completely broken.

Changes from v6:
	Declare params after args.
	Handle offsets >=4GB.

Changes from v3:
	Drop rom cache and size heuristics, userspace can handle them.
	Document source of 4k alignment information.
Changes from v2:
        Leave ROM BAR alone to avoid a risk of regressions.


 drivers/vfio/pci/vfio_pci_core.c |  1 +
 drivers/vfio/pci/vfio_pci_priv.h |  9 ++++
 drivers/vfio/pci/vfio_pci_rdwr.c | 89 ++++++++++++++++++++++++++++++++
 include/uapi/linux/vfio.h        |  9 ++++
 4 files changed, 108 insertions(+)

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
index df8848087681..35be5a8bc39a 100644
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
@@ -198,6 +201,92 @@ ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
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
+	struct acpi_object_list params = { ARRAY_SIZE(args), args };
+
+	if (iswrite)
+		return -EINVAL;
+
+	if (!count)
+		return 0;
+
+	/*
+	 * A 32-bit AML interpreter cannot handle larger offsets, and ROMs
+	 * larger than 4G are unlikely. Truncate at the 4G boundary.
+	 */
+	if (pos > U32_MAX)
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
