Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406069;
	b=GqNDICTgWB0wXX5dfQIaHjb9gU8d/GjUpw9Rk4MDcV7k8zPYYKkq0yAR+cufrkjMUyRS
	 Yk7Fn8wNYl2f77AnLxLzR1OnmKf0iZyIxVnyebFV4dBZ8/DjZeXnd4HUz+x+co1qi6JjE
	 cmerT3flXY0Rpn6B+Dc14+4bizEIoW29bza5m2X1nOBjeJK8c9pDotDBoflt5iuG/b+JW
	 XrNPPZy1QeEd0QnvUsCwbvLd/l03Be1+R8zQRVqKHowfYflPSO3I91m1VFJp1piRFRYxy
	 yEM2YtQyNMhfV1KR86LChK5dsCF+bdsnp1dmcM3lVeFYEWnJmLEnS8VX2XpnXa1H4Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406069;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=3zG0z1RUTt2QXEVR0fbRgkxgIQHYOH9Ubjx8tQ+vL5E=;
	b=bj/rZSyaYrXuKoHMibT6RLRmVSF2+BchIaO47jV9HcrlNEX9SPEOX1dxkSeEMoRgG9ac
	 52LVRT9gmj0vDZUfqOfUYYw7WU9Im9woiUA735hndYISL9g5UIVV2Ih+BXQLooIsA2NXj
	 XU3N12XGvOxEgzzfbPacGHCne3BiQWTIGsSBVym2DJT7kOyM2cfvyoBAl7N9jHHgHiWvK
	 uoF176E6dwxIntmwNpsftwHXmtoQsRxT9Ryw6UH2hmp5PInhIMAm8Ng08BOd1XjBMq7/3
	 MINLW7g/j4NEyUIZmUbB5a/Bsr9m4rSpH0QUMnS7P2T6M0CmFPRqi6ev9iMlFHD4qow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HmRGRik9;
	arc=none smtp.remote-ip=91.218.175.6
Received: from mta0.migadu.com (out-6.mta0.migadu.com [91.218.175.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F485606A32D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 07:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F485606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HmRGRik9
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pVoOfHwWDsl9qPLzsnVrT40yuvexgn4402Ktd/9HapU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797406066; v=1; x=1798010866;
 b=HmRGRik9O9gS3MkoBIYlQPHCIHYdVlVg5OA2S5DMBPiUYO5JoxCUKjhA8yyT2jBpKmUHyCfG
 BvmgrQnEMwogwwB4Dx5yAzFTQmVixFKS96TDIy25vhq4+P+Vo6wP7tTAiqT/B1HoUQEEz6vorY9
 5SEcuIbhrgIAVtSevnNta2+c=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8c5e848e9edb9941;
	Wed, 16 Dec 2026 07:27:45 +0000
X-Mizu-Trace-ID: 8c5e848e9edb9941
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 16 Dec 2026 02:27:42 -0500
Subject: [PATCH v2] vfio/pci: Skip the reset on open after a reset on
 release
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-feat-vfio-pci-open-reset-v2-1-5941e306ddb5@linux.dev>
X-B4-Tracking: v=1; b=H4sIAG09ImsC/42NQQrCMBBFr1Jm7Ugn2CquvId0EZKJHZCkJGmol
 Nzd2BO4fA/++zskjsIJ7t0OkYskCb6BOnVgZu1fjGIbg+rVSIoGdKwzFicBFyMYFvYYOXFGS9p
 pbS6uJwNtvkR2sh3p59R4lpRD/BxPhX72j2ghJLxZHjTZq+GRHm/x63a2XGCqtX4BNM/j4cAAA
 AA=
To: Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

vfio_pci_core_enable() resets the function when a user opens the
device, and vfio_pci_core_disable() resets it again and restores the
state saved at open when the user releases it.

When the reset on release succeeds, the device stays bound to vfio-pci
with no user until the next open, which resets it once more. A function
level reset alone waits 100 ms, so restarting a VM or a userspace driver
pays for a second reset of every assigned device, although nothing has
used the device since the first one.

Remember a successful reset on release and skip the reset on the next
open. The reset on release bypasses the driver's reset_prepare() and
reset_done() callbacks, so only remember it for drivers without them,
and only when the device is alone in its IOMMU group, has no VFs
enabled and no other device in its dev_set is open. Set the mark under
the device lock that AER error reporting holds, and clear it when an
error is reported, VFs are configured, another device in the dev_set is
opened or the system prepares to sleep.

Opening an emulated 82576 PF with vfio-pci through iommufd on a 32 vCPU
VM, median of the per-round medians of 10 iterations over 3 rounds of
each module, range of the per-round medians in parentheses:

  step                 before (ms)          after (ms)           change
  bind to iommufd      160.1 (159.2-160.7)   36.4 (36.2-36.8)    -77.3%
  open, reset, close   408.0 (407.8-408.3)  285.2 (279.0-287.8)  -30.1%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Don't skip the reset for drivers with reset_prepare() or reset_done()
  callbacks, which the reset on release bypasses (Sashiko review)
- Don't mark devices after a bus reset, so a device that was never
  opened still sets reset_works on its first open (Sashiko review)
- Only mark a device that is alone in its IOMMU group, has no VFs
  enabled and no other open device in its dev_set, and clear the mark
  when another device in the dev_set is opened (Sashiko review)
- Clear the mark on SR-IOV configuration and before system sleep
  (Sashiko review)
- Set the mark under the device lock to serialize against AER error
  reporting (Sashiko review)

v1: https://lore.kernel.org/r/20261215-feat-vfio-pci-open-reset-v1-1-8de5a1d7ce61@linux.dev
---
 drivers/vfio/pci/vfio_pci.c      |  8 +++++
 drivers/vfio/pci/vfio_pci_core.c | 77 ++++++++++++++++++++++++++++++++++++----
 include/linux/vfio_pci_core.h    |  9 +++++
 3 files changed, 88 insertions(+), 6 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci.c b/drivers/vfio/pci/vfio_pci.c
index e7c012febe912..6fd49a4a29a89 100644
--- a/drivers/vfio/pci/vfio_pci.c
+++ b/drivers/vfio/pci/vfio_pci.c
@@ -237,7 +237,15 @@ static int __maybe_unused vfio_pci_pm_resume(struct device *dev)
 	return vfio_pci_core_runtime_resume(vdev);
 }
 
+static int __maybe_unused vfio_pci_pm_prepare(struct device *dev)
+{
+	struct vfio_pci_core_device *vdev = dev_get_drvdata(dev);
+
+	return vfio_pci_core_pm_prepare(vdev);
+}
+
 static const struct dev_pm_ops vfio_pci_pm_ops = {
+	.prepare = pm_sleep_ptr(vfio_pci_pm_prepare),
 	SET_RUNTIME_PM_OPS(vfio_pci_pm_suspend, vfio_pci_pm_resume, NULL)
 };
 
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index fcbb2da860e2a..f8184c83071d0 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -538,6 +538,51 @@ int vfio_pci_core_runtime_resume(struct vfio_pci_core_device *vdev)
 EXPORT_SYMBOL_GPL(vfio_pci_core_runtime_resume);
 #endif /* CONFIG_PM */
 
+/* Firmware or a resume path may change the device state during sleep. */
+int vfio_pci_core_pm_prepare(struct vfio_pci_core_device *vdev)
+{
+	WRITE_ONCE(vdev->reset_done, false);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(vfio_pci_core_pm_prepare);
+
+static int vfio_pci_count_dev(struct device *dev, void *data)
+{
+	(*(unsigned int *)data)++;
+	return 0;
+}
+
+/*
+ * A reset on release can stand in for the reset on the next open only if
+ * nothing touches the device in between.  It bypasses the driver's
+ * reset_prepare() and reset_done() callbacks, so it can't be used for
+ * drivers that have them.  It also can't be used with VFs enabled or
+ * while another device in the dev_set or the IOMMU group may be open.
+ */
+static bool vfio_pci_reset_reusable(struct vfio_pci_core_device *vdev)
+{
+	struct pci_dev *pdev = vdev->pdev;
+	const struct pci_error_handlers *err_handler = pdev->driver->err_handler;
+	struct iommu_group *group;
+	unsigned int count = 0;
+
+	if (err_handler &&
+	    (err_handler->reset_prepare || err_handler->reset_done))
+		return false;
+
+	if (pci_num_vf(pdev) ||
+	    vfio_device_set_open_count(vdev->vdev.dev_set) > 1)
+		return false;
+
+	group = iommu_group_get(&pdev->dev);
+	if (!group)
+		return false;
+	iommu_group_for_each_dev(group, &count, vfio_pci_count_dev);
+	iommu_group_put(group);
+
+	return count == 1;
+}
+
 /*
  * Eager-request BAR resources, and iomap them.  Soft failures are
  * allowed, and consumers must check the barmap before use in order to
@@ -577,6 +622,7 @@ static void vfio_pci_core_map_bars(struct vfio_pci_core_device *vdev)
 
 int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 {
+	struct vfio_pci_core_device *cur;
 	struct pci_dev *pdev = vdev->pdev;
 	int ret;
 	u16 cmd;
@@ -595,12 +641,23 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 	if (ret)
 		goto out_power;
 
-	/* If reset fails because of the device lock, fail this path entirely */
-	ret = pci_try_reset_function(pdev);
-	if (ret == -EAGAIN)
-		goto out_disable_device;
+	/*
+	 * Skip the reset if the device was reset when its previous user
+	 * released it. If reset fails because of the device lock, fail this
+	 * path entirely.
+	 */
+	if (!READ_ONCE(vdev->reset_done)) {
+		ret = pci_try_reset_function(pdev);
+		if (ret == -EAGAIN)
+			goto out_disable_device;
+
+		vdev->reset_works = !ret;
+	}
 
-	vdev->reset_works = !ret;
+	/* This device may now touch the others in its dev_set. */
+	list_for_each_entry(cur, &vdev->vdev.dev_set->device_list,
+			    vdev.dev_set_list)
+		WRITE_ONCE(cur->reset_done, false);
 	pci_save_state(pdev);
 	vdev->pci_saved_state = pci_store_saved_state(pdev);
 	if (!vdev->pci_saved_state)
@@ -781,8 +838,12 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev)
 		if (bridge && !pci_dev_trylock(bridge))
 			goto out_restore_state;
 		if (pci_dev_trylock(pdev)) {
-			if (!__pci_reset_function_locked(pdev))
+			/* The device lock serializes this against AER. */
+			if (!__pci_reset_function_locked(pdev)) {
 				vdev->needs_reset = false;
+				WRITE_ONCE(vdev->reset_done,
+					   vfio_pci_reset_reusable(vdev));
+			}
 			pci_dev_unlock(pdev);
 		}
 		if (bridge)
@@ -2319,6 +2380,8 @@ pci_ers_result_t vfio_pci_core_aer_err_detected(struct vfio_pci_core_device *vde
 {
 	struct vfio_pci_eventfd *eventfd;
 
+	WRITE_ONCE(vdev->reset_done, false);
+
 	rcu_read_lock();
 	eventfd = rcu_dereference(vdev->err_trigger);
 	if (eventfd)
@@ -2337,6 +2400,8 @@ int vfio_pci_core_sriov_configure(struct vfio_pci_core_device *vdev,
 
 	device_lock_assert(&pdev->dev);
 
+	WRITE_ONCE(vdev->reset_done, false);
+
 	if (nr_virtfn) {
 		mutex_lock(&vfio_pci_sriov_pfs_mutex);
 		/*
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737a..258021e69f22a 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -133,6 +133,7 @@ struct vfio_pci_core_device {
 	bool			disable_vga:1;
 	/* Flags modified at runtime - dedicated storage unit */
 	bool			needs_reset;
+	bool			reset_done;
 	bool			pm_intx_masked;
 	bool			pm_runtime_engaged;
 	bool			sriov_active;
@@ -261,6 +262,7 @@ int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
 
 int vfio_pci_core_runtime_suspend(struct vfio_pci_core_device *vdev);
 int vfio_pci_core_runtime_resume(struct vfio_pci_core_device *vdev);
+int vfio_pci_core_pm_prepare(struct vfio_pci_core_device *vdev);
 pci_ers_result_t vfio_pci_core_aer_err_detected(struct vfio_pci_core_device *vdev);
 
 /*
@@ -284,7 +286,14 @@ static int __maybe_unused name##_pm_resume(struct device *dev)                \
 									      \
 	return vfio_pci_core_runtime_resume(&drvdata->member);                \
 }                                                                             \
+static int __maybe_unused name##_pm_prepare(struct device *dev)               \
+{                                                                             \
+	drv_type *drvdata = dev_get_drvdata(dev);                             \
+									      \
+	return vfio_pci_core_pm_prepare(&drvdata->member);                    \
+}                                                                             \
 static const struct dev_pm_ops name##_pm_ops = {                              \
+	.prepare = pm_sleep_ptr(name##_pm_prepare),                           \
 	SET_RUNTIME_PM_OPS(name##_pm_suspend, name##_pm_resume, NULL)         \
 };                                                                            \
 static pci_ers_result_t name##_aer_err_detected(struct pci_dev *pdev,         \

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-feat-vfio-pci-open-reset-d1afaac4f01c

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

