Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822488;
	b=zRly5Wt4ZJlR9pUJJIbR37y5GpkVEe/0AEJT7Yz7fl/56v61HJwT5UdO0OdwOMfHzJGb
	 2DDqk126cVkWZCD9hwE5KD4djIRY9Yf8doIv7jXDnvUYz+2/x5XKcuTbsidUQx7yaJbKR
	 600h+fUmbK9wUIi0owQHGsNsAWVVRJpe1JhrGHcVWh/6qoLNFWg1rHWgai6AH0wpfkV7u
	 GLJ9Uyd9N88OtOe5ePCSqlxb8S6DRMR6UEMjJCdr82KhzApu3UaYZvJeP36McX2LsoRdd
	 ajy7UyPWNLkApzjxyW0QJ/zRqz/12gu5mNSUwuBHG2dti8dUDOX6xEHWeYuqzv1H6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
	b=xn4uFr0xW48eIuczGSbCPbIIqVHSa9tqE3JWb1x/wilugLJVoQKqXICykqhoGLsVgneU
	 DZtsSotNX26JRoiMHKF/dbFJcdR9ZxOvq3uelTUSOPTp6KhZNEJ4tBm5xSToYnO6v7I4J
	 1lEY02Ei7ybelPKBjexhiQZfyfORTyA/wzSjk2J/HIURNcADevRqD3VO5mSp/N7wafekO
	 SwA7uCcGKFHtREmTkehurS/2jdF+tB2Cb3dNWbr+N3LC1oV4v7+ULtyLdYQPNf5iNhar3
	 0SuLYiwJXJLDf0N7C/77l8wRyoLYNNa8Zj+WvJd6ynjxp9Od8y4tiZBClMMge4Oayig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9rxvham;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92296606A332
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92296606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9rxvham
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7e7436bbeso26836757b3.2
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822486; x=1798427286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
        b=o9rxvhamVBmFNwa54yl29+TfKwlnPDTCXdg0UUrPtihf2ytWT3ysa4CRltOooPXqee
         ff0iT/3hROfMCEyXcFoG9hOvajxrc/hIVqWqFFHnRI1CqKr3hNuK5QPnRcNPxUBPaXSs
         3txzfQhOwa7KhfpuOKUn7LKeBEEBgsAs2ta8kBunDitTLeOgPWGlBwee/iLHl/yO0X6o
         K8WHpRE2miJ6TWC5lPxyOijMjOVB/xny8flLwcA3HHsQTg17h/OQFuhaE9tmeCBl5jV4
         ErOOPLhqiD5cuiVJ6HyQ0z+nmBO8gsZ6bLSkT1y/2fwK2FNPsebOXfh9kqqL68sd7JHM
         fHUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822486; x=1798427286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
        b=PNwpfVYCzlxdCWynDPDykbpSSF5YID6oiUZWHknZywmqiEOMrkyR6hPiBG3b0yvReO
         UEZqhkCIRZPZjYbW3Gtacl48fN23AT68DIA8CLA83BIcj/vVwMWP97XNJSK9rEaEB+jG
         Bc0nYSoecEEKCCQTlYUPE8rY8Mg7qU444khgqtQn7xXUAIfle2UqcZI0gDn0SJE/nJ3Y
         KKU1ToGyK65M0Pup4dXeYcDaPqhaUvSSh6dXhQUwXerVDhpz6Ldb5UmEDP2xAnDtwH1y
         2OLTXA/o2k1YcYhHQ1x6Cop4t6BVsD+bdbzmk533Zd0FWMhK2CiVu6mDGMCOVrVDFyMq
         HLEw==
X-Forwarded-Encrypted: i=1; AL+hErEm+/P2dwYiMu8zrmomKvDcxPdOhZTw8uythphVk3lO/tj6NkAm1y5i0V7+rVTx5H8q8aw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm6UATi+TAiMwsMbtrvhAkAeIPsSkneoo+taLIW5ToOfuAoTLK
	7MCbqEJ5LYF9wo7w97JAryLfNxmQrZnmJy2umvjSVm0w1ICUJiNVY6Kd
X-Gm-Gg: AZFdTZfpt1rrlqMrnYdOrcSOj0FMqhGk0ITJzjKvN5HEkWSVdhmYr/kauu9g1k45/yz
	1s3JeSWzPbqVklwWf6YhIQ2jHot7CBvryl7TVlHULk368FQZBKul20xpbrKI3/6D2GKmuY7PT3E
	qb5G5SYK3NHsvfs5jM2oqFPGfG62uv6eu+HEMghkEqMGwKBirIYnCcGcqNS8YUfmt4u3/sEjE5n
	dnA5H/b4A96Fmg8nkAXUgrOAP6llJ86BSN1zDY5OhWxJ4eimkUH3Ylvst9L2smL4ryQNxoAZmiL
	pP4yUKz7zFbNnP7EtVSxdCXnp7KqSoancgkAlYtPJvfa63fLItA72azwuGX6evk35C0oR18xwMz
	QBfjcZmXYZ+3C2qsN6RDc2DueN55fRrmeRH+Te69QU+9UUPqT0G/NoSmSTfz5fYp4hOweq4hUtd
	IsK9KzkJ1OxlyTGvQZcyo1PboHHzctc3q3xDuVXQO6dExf5jazIG3ygnPQXR6MBBxrBuZUxqRfY
	XfiPa7J10F4hVU12xnyTD5dNLAvQeYCtAXbiEVFCukEl2IpwVwioqnRzDbncL3x/TDNBAVNw0Tr
	FAo4QGLtcGaVrfDsN0pvZyho3XmYj17ikwSVQEgVvitHnhXzx06u+u3i1m/zpo6j/Flg1bHyGWj
	Umj7R2g==
X-Received: by 2002:a05:690c:a401:10b0:8b8:fd84:4e59 with SMTP id 00721157ae682-8b8fd84532bmr3778767b3.51.1797822486490;
        Sun, 20 Dec 2026 19:08:06 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e84891sm28032177b3.16.2026.12.20.19.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:06 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] virtio-pci: Return -EINVAL for a reserved admin command status
Date: Mon, 21 Dec 2026 03:08:05 +0000
Message-ID: <20261221030805.2622669-1-jameswidner2@gmail.com>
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

vp_modern_admin_cmd_exec() returns -status for an admin command that
completes with a status other than VIRTIO_ADMIN_STATUS_OK. The status
is a 16-bit value chosen by the device, here the PF that owns the admin
virtqueue, and above MAX_ERRNO -status is not an error code.

The virtio VFIO migration driver passes it to ERR_PTR(). With status
0x8000 for VIRTIO_ADMIN_CMD_RESOURCE_OBJ_CREATE, IS_ERR() is false and
virtiovf_pci_step_device_state_locked() uses ERR_PTR(-0x8000) as a
pointer in the VFIO_DEVICE_FEATURE ioctl that moves the VF from STOP to
RESUMING:

  BUG: unable to handle page fault for address: ffffffffffff8000

Only reserved values above 4095 fault. By reading, a reserved value
from 1 to 4095 comes back as an error code with the wrong meaning.

Return the matching errno for the six statuses the specification
defines, using new uapi names with the specification's numbers (on
Alpha, EAGAIN is 35), and -EINVAL for every other value, as the
specification requires for a reserved status.

Status 0x8000 faulted the mainline head of 19 December 2026 in a QEMU
guest with an emulated PF/VF and a test device model, and returned
EINVAL with this patch; status 22 returned EINVAL on both. Not run on
hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 92792ac752aa ("virtio-pci: Introduce admin command sending function")
Cc: stable@vger.kernel.org # 6.8+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: status values other than 0x8000 and 22; the save and
mode-set transitions, which by reading pass the value to ERR_PTR() in
the same way; a build for Alpha. The runs were on mainline
a7074f67f842; the two files changed here are the same there as on
f9a8dc781b30.

Stable: the negated status is returned from v6.8 on; the page fault
needs the migration driver, in v6.13 and later.

This patch is independent of the series "virtio: Do not trust the
admin command result length" and applies with or without it.

The test code and the logs are available on request.

 drivers/virtio/virtio_pci_modern.c | 28 +++++++++++++++++++++++++++-
 include/uapi/linux/virtio_pci.h    |  6 ++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 28ccb2130..5b3a4fd77 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -123,6 +123,32 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 	return -EIO;
 }
 
+/*
+ * The device chooses the status. The virtio specification fixes the numbers of
+ * its error statuses; they match the generic errno values, but errno values
+ * differ between architectures, so translate each one. A reserved value must
+ * be handled like VIRTIO_ADMIN_STATUS_EINVAL, and callers turn the result into
+ * an ERR_PTR(), so never return a value outside the errno range.
+ */
+static int vp_admin_status_to_errno(u16 status)
+{
+	switch (status) {
+	case VIRTIO_ADMIN_STATUS_ENXIO:
+		return -ENXIO;
+	case VIRTIO_ADMIN_STATUS_EAGAIN:
+		return -EAGAIN;
+	case VIRTIO_ADMIN_STATUS_ENOMEM:
+		return -ENOMEM;
+	case VIRTIO_ADMIN_STATUS_EBUSY:
+		return -EBUSY;
+	case VIRTIO_ADMIN_STATUS_ENOSPC:
+		return -ENOSPC;
+	case VIRTIO_ADMIN_STATUS_EINVAL:
+	default:
+		return -EINVAL;
+	}
+}
+
 int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 			     struct virtio_admin_cmd *cmd)
 {
@@ -185,7 +211,7 @@ int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 		dev_err(&vdev->dev,
 			"admin command error: status(%#x) qualifier(%#x)\n",
 			status, le16_to_cpu(va_status->status_qualifier));
-		ret = -status;
+		ret = vp_admin_status_to_errno(status);
 	}
 
 err_cmd_exec:
diff --git a/include/uapi/linux/virtio_pci.h b/include/uapi/linux/virtio_pci.h
index e732e3456..88dab3db0 100644
--- a/include/uapi/linux/virtio_pci.h
+++ b/include/uapi/linux/virtio_pci.h
@@ -240,6 +240,12 @@ struct virtio_pci_cfg_cap {
 
 /* Admin command status. */
 #define VIRTIO_ADMIN_STATUS_OK		0
+#define VIRTIO_ADMIN_STATUS_ENXIO	6
+#define VIRTIO_ADMIN_STATUS_EAGAIN	11
+#define VIRTIO_ADMIN_STATUS_ENOMEM	12
+#define VIRTIO_ADMIN_STATUS_EBUSY	16
+#define VIRTIO_ADMIN_STATUS_EINVAL	22
+#define VIRTIO_ADMIN_STATUS_ENOSPC	28
 
 /* Admin command opcode. */
 #define VIRTIO_ADMIN_CMD_LIST_QUERY	0x0

base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b
-- 
2.43.0

