Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319667;
	b=S6q60UHcSvjXL7SrDSOS48gbEM+N0RTtZgVR+ZjkHABRbPObTYiksNrv4mMysRhuJxUW
	 FdtfBrC/MnmRc+ggyDgB2WNzwmhLc83ZNFeNT+6JBGrtEC2nif626OpVjyFL1xGsRwEEN
	 J8uDb1DofEcQYmZGigNi4LS2eFJ8jEpCtAjk3qRcZ7ap6cAvWiGlwfeap5BubwuSsRsWX
	 TVZ6SaecTro8a5HTxyOI81ZeMXTTXV4SPyrawK4jxVktxTVkQp4gvmemc+ZRhxEf8JCGx
	 oaUC8PHgFd5H7cYUzBle3hhjnNs/4yJta5Jed9FEe+B2sI7hXW92Pfqx/VrRq40sSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319667;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=SI0nVsuf2uKS5YE4CNQ0ecpaD6DlI6hmfcF/Qd2ZkI8=;
	b=WgY/3m1b1UhiNbDqK/HUxTydiHusssU3X2ekx0D5pkcdOpqMIsclsx19zmDY5vfKkbOU
	 8dVvoLaqLfkB1xSdQpqJs/UnvOsVV8xO5b7ZiLWG695cgyJFs4p4VJ+VeQFwQ0DtEnDot
	 q5lxuD3ML2SSqfxh1Y9moCSaH9ZFzwBHNpJILaWX5+6aqu5W6rLQU0Bocu2zAtJil1G6y
	 YiIoV0fP1vSR2xZMrWztgF5sR2JCA5t1jZ/hkTUJr4quylswPfRe5ic08Zyh9yakVqjgJ
	 4SiJ/72WVnCNrBjeqDU6HziwWUjZdJMOvBeRt0/30IuOdTOBp7ws4nxu9hkNOOQP6xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iUSplLUu;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA1D606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 07:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iUSplLUu
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O2TtE2mjWLhWxJ26oMZtxhLhUVU7U8xBoh37MsR63UQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797319663; v=1; x=1797924463;
 b=iUSplLUuzSJeKgRYNRcxjHCyual3HRlXZtpNn20BKkOP352v8I2wNqeIG/oAjAA0xgKWhjeH
 CVnevdAtHD5pL/zV/VbR6Y1uQ9u8v7ofEN+cbrFZibrAsIaiiATN0oc/fPwRv3kDvwsbFkMXjIk
 TYkVImpcNCUyq+WjzIQ4INQA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 246d2284d313dd8b;
	Tue, 15 Dec 2026 07:27:43 +0000
X-Mizu-Trace-ID: 246d2284d313dd8b
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 02:27:37 -0500
Subject: [PATCH] vfio/pci: Skip the reset on open after a reset on release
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
Message-Id: <20261215-feat-vfio-pci-open-reset-v1-1-8de5a1d7ce61@linux.dev>
X-B4-Tracking: v=1; b=H4sIAOjrIGsC/x3MMQqEMBBG4avI1A44Yd1iryIWQ/xnnSYJiYgg3
 n3Dll/x3k0N1dHoM9xUcXrznDpkHCjumr5g37opTOEtQWY26MGneeYSnXNB4oqGgzdRU40vmyR
 Sz0uF+fVfL+vz/ADOmOwsagAAAA==
To: Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

vfio_pci_core_enable() resets the function when a user opens the
device, and vfio_pci_core_disable() resets it again and restores the
state saved at open when the user releases it. A bus reset of the
device set covers devices that cannot be reset on their own.

When the reset on release succeeds, the device stays bound to vfio-pci
with no user until the next open, which resets it once more. A function
level reset alone waits 100 ms, so restarting a VM or a userspace driver
pays for a second reset of every assigned device, although nothing has
used the device since the first one.

Remember that the device was reset after its last user and skip the
reset on the next open. Clear the mark on open and when an error is
reported, so the reset still runs if the device could not be reset on
release or may have changed since.

Opening an emulated 82576 PF with vfio-pci through iommufd on a 32 vCPU
VM, median of the per-round medians of 10 iterations over 3 rounds of
each module, range of the per-round medians in parentheses:

  step                 before (ms)          after (ms)           change
  bind to iommufd      153.2 (153.1-160.5)   35.8 (35.2-35.9)    -76.6%
  open, reset, close   401.8 (400.1-409.0)  280.1 (280.0-280.2)  -30.3%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/vfio/pci/vfio_pci_core.c | 27 ++++++++++++++++++++-------
 include/linux/vfio_pci_core.h    |  1 +
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index fcbb2da860e2a..ded345b616435 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -595,12 +595,19 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 	if (ret)
 		goto out_power;
 
-	/* If reset fails because of the device lock, fail this path entirely */
-	ret = pci_try_reset_function(pdev);
-	if (ret == -EAGAIN)
-		goto out_disable_device;
+	/*
+	 * Skip the reset if the device was reset after its previous user
+	 * released it. If reset fails because of the device lock, fail this
+	 * path entirely.
+	 */
+	if (!vdev->reset_done) {
+		ret = pci_try_reset_function(pdev);
+		if (ret == -EAGAIN)
+			goto out_disable_device;
 
-	vdev->reset_works = !ret;
+		vdev->reset_works = !ret;
+	}
+	vdev->reset_done = false;
 	pci_save_state(pdev);
 	vdev->pci_saved_state = pci_store_saved_state(pdev);
 	if (!vdev->pci_saved_state)
@@ -781,8 +788,10 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev)
 		if (bridge && !pci_dev_trylock(bridge))
 			goto out_restore_state;
 		if (pci_dev_trylock(pdev)) {
-			if (!__pci_reset_function_locked(pdev))
+			if (!__pci_reset_function_locked(pdev)) {
 				vdev->needs_reset = false;
+				vdev->reset_done = true;
+			}
 			pci_dev_unlock(pdev);
 		}
 		if (bridge)
@@ -2319,6 +2328,8 @@ pci_ers_result_t vfio_pci_core_aer_err_detected(struct vfio_pci_core_device *vde
 {
 	struct vfio_pci_eventfd *eventfd;
 
+	vdev->reset_done = false;
+
 	rcu_read_lock();
 	eventfd = rcu_dereference(vdev->err_trigger);
 	if (eventfd)
@@ -2640,8 +2651,10 @@ static void vfio_pci_dev_set_try_reset(struct vfio_device_set *dev_set)
 		reset_done = true;
 
 	list_for_each_entry(cur, &dev_set->device_list, vdev.dev_set_list) {
-		if (reset_done)
+		if (reset_done) {
 			cur->needs_reset = false;
+			cur->reset_done = true;
+		}
 
 		pm_runtime_put(&cur->pdev->dev);
 	}
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737a..d5347d92169d8 100644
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

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-feat-vfio-pci-open-reset-d1afaac4f01c

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

