Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966911;
	b=tsPMEUFLi+r/lWue0Em4QaZ0U8mD9vxSYQqHXYc3VxhkNZHWsgyHYp40YpSLJ1rEMtvs
	 qc/vPn9udzfmIV/ukNtrEYVE9zjxqAR83UwMP7jg5546aSNW0Je/TtoVxu7A/cAjQXu/f
	 de9CjbtCa8xSciJeXkk9sSW+TEYG/4DDoQsySRxvcrRdFvo8HgxZGz1wUUuKQmr8PYSQH
	 jZMQ6QGZN1Bg2Wt+ZPcwNOcDx1fMOyNU0u+fofEApFLMGMZ60rn08H5mH/+33v1o2r5Bw
	 LuVJwnyDDVC3hBIcPcnw92kOaSLSsXqQvNEFsyMw0NDxwthwer725BRyOq8ooN9mftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LfTeuQIrWftOIdK2KCqHpmwQ9+kirfZ6rp2Tz1UPBU4=;
	b=YLENEyLjeQpJMtYVID1l/04TM1JMZmYkTO/8DCqx+ekdHeyYp7+sO4CEUNzmE+BOC9LE
	 pSBuOx5PVAYFd3rTN4ipylECneuXwiPwvplrZVJfh2qHZFwn6qdSYo+xUFoKUg3267I14
	 pOoOfytal56b07eyjpDxpJFV6tjxOePSR3stpDMJXWu7J5X06tjlN4dMVLNuxufMVXZCv
	 z25O8jNJq4b35DKjiWR+XgbG5tEKFftu5oEnLvOAgyk9LxlEAXT+XHqhoMTWH1Rub0ydO
	 ax7wJGWe2ulpSn21Y5fBxHpduRdCJ514EGpWOsBcrj13II/XFphTkqL2W26DiyMUVuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKIVyqg6;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB74606A33F
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 19:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB74606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKIVyqg6
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7a47e4595so11617227b3.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966910; x=1798571710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfTeuQIrWftOIdK2KCqHpmwQ9+kirfZ6rp2Tz1UPBU4=;
        b=FKIVyqg6kqtkG5no1TNGw/2fuggaXlxuOFOS8hobbcILT8vJigGBuQ/OMHumEGCvuG
         lqqSHwbZ4qyhOSCZA70J5EZtQDMOZGaEI6EDTQR7ZIjCYPLKc7cMEeC2PzcWVJ9aRLAw
         ky2jvnmo6QjeKVpXcoffiSi0zmunyvZz0IuOnLfmOzU0LGCnyol8tlxu0RsRtzjYce65
         McXlOoZIR956owYswNGDsDS5Qpdo87hhXZeAnNMEf6FISiRLnoJpoP7KJ4inb98mboMd
         YrU4YAVlrewn+rfxws6MAXThiKajX1+f+ARfbBppVoJRMP9BRlabMj4vld4lui1CFCRz
         4xYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966910; x=1798571710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LfTeuQIrWftOIdK2KCqHpmwQ9+kirfZ6rp2Tz1UPBU4=;
        b=PLOO7bvtxpA3Gd8PGIPV0MwGYE9LAc1z4W+eb4pi9foZmKm/Je9nefuLT1o4QXLqkX
         5qkl5p6baFPm8GHLi9Um/Lo75URHs7v+7WaCc145ScRc9LCzqQKJFDhnBM08ShguKPUv
         H9ah5gP+W/rDECKEOIj+Q5jWIquVGBUKMQJVotGGiD6OFaeU++//5c5BhcuaCgYtA0Rq
         xSdILmL+NXfk3c1o4fTxSkEI7rS59blGW7/AJElm6GGBkQzVLf5P0rZhYY0rPvq/8//V
         i9u3PXDQC5Vi4DS9EADBoXK2/u/z7x534mvPRBy8+mSznc7fMykp7qDzDp9PNrqrVgS/
         DWQA==
X-Forwarded-Encrypted: i=1; AL+hErHjXT1bSKygapc/dFpxrh+ExJZwFSUnkcAcjMquyWxIt+Ab2rjcIt2OA0BxC7CKjNJwXyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQN8HTqwsPfMk2FskXEzVHiOaDhqvgOPxXqOPh+PicVy+Ropi6
	iKoTG1Kn5Tz9wS6znUVdkxXRmSc+q20v/NV5OACye6YhXgHjI/JF6nVp
X-Gm-Gg: AZFdTZfdgzIb12iUfjnnbn5rgkzOOglpT3msy1865RptDCbOJzW6SzSU4DSabcSfffS
	aEacuceo0qPnGp/quWNuejwULIfASqICDRD1Xhmjm15U8ZAGcbT357Sb4AyhW3I5ubzhfoAiaYk
	G6Ep+T5uBDDEy4yel+iP/iUeTFnjcy0MZ6vPWZa0rV9RYi0ytFiDRBIWk8rWdr0cOO1rtA3QVbX
	56WqGQ6KNV2eNevb9SzJBVO6EcFpQInK+LMfMhn1DXLv2Hv8NV0/ylNPO03EdV3hSc2shFOD+RF
	WRRTTFtrh0E3iF90tdk01hpASxWKdtzVGzaq+J3rmB7ldzqzmQrRgZCZ3/95jQmEWoJ72omvvPh
	QulyFjU9cqYfGeXGcisrz7Q1+y/o+lbr3xV57aXRZaWDEQiOct416gsFLI+m/rUtmUQP8HRbevY
	oC0Ti9f6fGAZAClH6yXtCdA+L/+qKN2ohkRgipXepo7hcF/PUgZe8TqZtRQb5IgKBLzxwOOjmUD
	IRwKAQmgndgDy72U9gJz8iONwaAN73/S2ZRqBb0lZL5Y0uOuw4VVCOGz5+nb1MO1mIoHmvIk4C+
	EpQbfIwR4hmSgBToL3niPQvUL77NRjd2TE2W5y8nYGgsDUcDMohDzix8nWzMgfrVJ7rYPYTD36u
	R94woEQ==
X-Received: by 2002:a05:690c:4d87:b0:8b8:eae5:d3ba with SMTP id 00721157ae682-8b9114bbe55mr17854797b3.4.1797966909757;
        Tue, 22 Dec 2026 11:15:09 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm50252537b3.2.2026.12.22.11.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:15:09 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Longfang Liu <liulongfang@huawei.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH v2 1/2] hisi_acc_vfio_pci: Only restore migration data that passed the match check
Date: Tue, 22 Dec 2026 19:15:06 +0000
Message-ID: <20261222191507.298582-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222191507.298582-1-jameswidner2@gmail.com>
References: <20261222191507.298582-1-jameswidner2@gmail.com>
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

hisi_acc_vf_resume_write() adds a write to the stream before it runs the
device compatibility check, vf_qm_check_match(). A failed check only
makes the write return -EFAULT: the rejected bytes stay in the stream,
and hisi_acc_vf_load_state() programs them into the VF when the device
leaves RESUMING. match_done is kept in the device and is cleared only
when the device is opened, so after one successful check every later
resuming session of the same open device skips the check, even after a
device reset.

Without the check, qp_num from the stream, any 32-bit value instead of
the VF's own count of at most 1024, bounds the doorbell loop in
vf_qm_fun_reset() when the device is started, in the caller's ioctl
with the state mutex held.

Keep the result of the check in the migration file and run the check
before the write is added to the stream. Refuse to load the state
unless the check has passed for that file, and take the file lock in
hisi_acc_vf_load_state(). Clear the result when the file is disabled,
together with the stream it belonged to.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 190125adcad4 ("hisi_acc_vfio_pci: Move the dev compatibility tests for early check")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Changes in v2:
- Clear match_done in hisi_acc_vf_disable_fd() (Longfang Liu).

Base: vfio next f920bde87fe6.

Not tested: no HiSilicon hardware, no real VF, no arm64 runtime; the
test mirrored the migration statements of open_device and close_device
instead of calling them. What the device does with doorbells for queues
the VF does not own, and how long the loop takes on real MMIO, are not
known. Stable: applies with offsets to 7.3.y and 6.18.y; 6.12.y and
6.6.y have the bug but need a backport, which is not written; 6.1.y
does not have the bug.

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 39 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index 863d2bae4..2e477965c 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
@@ -369,7 +369,8 @@ static int vf_qm_version_check(struct acc_vf_data *vf_data, struct device *dev)
 }
 
 static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
-			     struct hisi_acc_vf_migration_file *migf)
+			     struct hisi_acc_vf_migration_file *migf,
+			     size_t length)
 {
 	struct acc_vf_data *vf_data = &migf->vf_data;
 	struct hisi_qm *vf_qm = &hisi_acc_vdev->vf_qm;
@@ -378,7 +379,7 @@ static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
 	u32 que_iso_state;
 	int ret;
 
-	if (migf->total_length < QM_MATCH_SIZE || hisi_acc_vdev->match_done)
+	if (length < QM_MATCH_SIZE || migf->match_done)
 		return 0;
 
 	ret = vf_qm_version_check(vf_data, dev);
@@ -418,7 +419,7 @@ static int vf_qm_check_match(struct hisi_acc_vf_core_device *hisi_acc_vdev,
 		return -EINVAL;
 	}
 
-	hisi_acc_vdev->match_done = true;
+	migf->match_done = true;
 	return 0;
 }
 
@@ -656,6 +657,7 @@ static void hisi_acc_vf_disable_fd(struct hisi_acc_vf_migration_file *migf)
 {
 	mutex_lock(&migf->lock);
 	migf->disabled = true;
+	migf->match_done = false;
 	migf->total_length = 0;
 	migf->filp->f_pos = 0;
 	mutex_unlock(&migf->lock);
@@ -724,14 +726,21 @@ static int hisi_acc_vf_load_state(struct hisi_acc_vf_core_device *hisi_acc_vdev)
 	struct hisi_acc_vf_migration_file *migf = hisi_acc_vdev->resuming_migf;
 	int ret;
 
+	mutex_lock(&migf->lock);
+	/* Never restore data that did not pass the compatibility check */
+	if (!migf->match_done) {
+		dev_err(dev, "failed to match the VF!\n");
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+
 	/* Recover data to VF */
 	ret = vf_qm_load_data(hisi_acc_vdev, migf);
-	if (ret) {
+	if (ret)
 		dev_err(dev, "failed to recover the VF!\n");
-		return ret;
-	}
-
-	return 0;
+out_unlock:
+	mutex_unlock(&migf->lock);
+	return ret;
 }
 
 static int hisi_acc_vf_release_file(struct inode *inode, struct file *filp)
@@ -775,13 +784,18 @@ static ssize_t hisi_acc_vf_resume_write(struct file *filp, const char __user *bu
 		done = -EFAULT;
 		goto out_unlock;
 	}
+
+	/* Only data that passes the compatibility check is committed */
+	ret = vf_qm_check_match(migf->hisi_acc_vdev, migf,
+				migf->total_length + len);
+	if (ret) {
+		done = -EFAULT;
+		goto out_unlock;
+	}
+
 	*pos += len;
 	done = len;
 	migf->total_length += len;
-
-	ret = vf_qm_check_match(migf->hisi_acc_vdev, migf);
-	if (ret)
-		done = -EFAULT;
 out_unlock:
 	mutex_unlock(&migf->lock);
 	return done;
@@ -1438,7 +1452,6 @@ static int hisi_acc_vfio_pci_open_device(struct vfio_device *core_vdev)
 		}
 		hisi_acc_vdev->mig_state = VFIO_DEVICE_STATE_RUNNING;
 		hisi_acc_vdev->dev_opened = true;
-		hisi_acc_vdev->match_done = 0;
 		mutex_unlock(&hisi_acc_vdev->open_mutex);
 	}
 
diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
index a3d91a31e..99f8dc4f1 100644
--- a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
+++ b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.h
@@ -120,6 +120,8 @@ struct hisi_acc_vf_migration_file {
 	struct file *filp;
 	struct mutex lock;
 	bool disabled;
+	/* The match data written to this file passed vf_qm_check_match() */
+	bool match_done;
 
 	struct hisi_acc_vf_core_device *hisi_acc_vdev;
 	struct acc_vf_data vf_data;
@@ -128,7 +130,6 @@ struct hisi_acc_vf_migration_file {
 
 struct hisi_acc_vf_core_device {
 	struct vfio_pci_core_device core_device;
-	u8 match_done;
 	bool set_reset_flag;
 	/*
 	 * io_base is only valid when dev_opened is true,
-- 
2.43.0

