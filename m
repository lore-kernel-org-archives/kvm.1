Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822504;
	b=LLDd3VFcD2PMYiqCrScn0h2++bQGfBanY9qwUEw3SKZb0v4qEcoDFJShcW+GftqlE9s5
	 iGMW8anUR2qtZbK479yAIH4TQPJulGshpVL4hujPVKjgzWELS/1LfTPq0uaDQYp9FiVMC
	 6dy3dZpAelCZ29r8irfvIv2dVwqFxhEdOwQUqfVPzb/8W7r/LISM8mFCXReW3b7YOPy/E
	 cknRyoyxyVnfzafreeiPZJnZpB4UAJYRSW+NBhzrZZSaMGPlTCfFF7WtXT8Fqytt3jcTN
	 mO6Sj26OqJNvXqWZxGxArS1tsIaFEJtsYzfF96i6I8J8ntssNhTCo/mAUzIaB3LEBxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EyHAls9i9l20D1gv5DreTbt3CIEu0fvur1muhekFHS0=;
	b=wCEP0b/gStjYZcl4I9jxWDlirqaCX8cwgENJmGNta5aa8M8Eg33OiTDq+nShI7nFsWIt
	 FVmHFfzTg5a56+vJHcEJyLgh4kveKRlqEiY2YKPkoB9pPrYbu+Ee8Cyv5hkWj9+FinBWV
	 Z9l+WGqEiDgbrmJLSeBfEX4Fqqp4/VvNOK//R8+SoQLitDDSAZa0Uj1tnFu/JEfPGiyeD
	 7qivEOC793z6sv7yr+XuU50How9xSHZ9QeY9gTCkEik0nptT7u11HM1DZ5SGsii8UBKot
	 zcCA7Ypv0rXKxo0lrVLfDy6K4gxittgX5GJH3nGXwiszZzZGGrOS1LBO5NBRhYLKKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuBG7jCp;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF56606A69A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF56606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuBG7jCp
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8fd3018cbso4020687b3.3
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822503; x=1798427303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyHAls9i9l20D1gv5DreTbt3CIEu0fvur1muhekFHS0=;
        b=xuBG7jCpIC3ti8kWmQ65tis82vj5ZxiYlGgucx519BFnczoNNGzeWxbnB0MbpILSbk
         uXIsiws3SrCX5tNxYeW2pphv/AVZtdDF2Gd/oF/kStGFy3cVmlt9cmUcZG+E3HQy2IQm
         /8rorgNMM8t+3r+BkGXoO8rqpn6807frDdPfs4Ud4IqdypPDLmr4zuztuyflZVhSt+Cl
         BXDYB17f8w84KrM2sizVULknMCUxFAJDSsMKLz+iTtJDMrEkcM6XUWKh4DezbIguLuaJ
         8H6fWep2RqmNJrUKcZfvx2AkH+vnoYYuk06UbdoVB/IX0h5/59JhaSbpNTj5EQjJlCXD
         wckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822503; x=1798427303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyHAls9i9l20D1gv5DreTbt3CIEu0fvur1muhekFHS0=;
        b=Iza6d4wPZooIOvyTJxCPIuMLw1NI4UGJBV7WQBE8bzNp9X0tretJw7vPaBGA295B3y
         0acL5+kIBmlZyiFgYO9OzSfBH2HifKP/KEypYEjwhop/J7Fu7gY1/VlFwn9k3X2+tKPv
         IubY3id1fW/4tYXNOfWfUAVNVHMvU0/TtEOlSXnATRW3ABD77kc85gbQHJrZmuRPAWT5
         QnLWYngu7RV2V92iMJd5RpuqIy5pLv13jclmllIg/kxnq8zeP67dnEgqTf6e+iwzCaCp
         M4lYZKvmPDa9uKxk36P8XBH8ZoAxyImeGtgNHVNFS+aQvlf3rzqBrilrfi46ijTjjYfR
         Fjbg==
X-Forwarded-Encrypted: i=1; AL+hErFzlmrubOny8lPU6x3ogawamB8czmUhcK+fXGZKRexUyhiwE8jq2DxhdO3wUi8ZMsb/1+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9cSza0v6keFAdSwj7hRPxipYy718QrVcw09g/CV1qA96HaIk0
	qaryGkLtxzUM+qc9QruyGpttNz300nJqx+/nTGpqqs3CZ1M3SLL7rdnA
X-Gm-Gg: AZFdTZclNMJYGCsddaRNvJ8jogEAQYBklqJvYy5W/kCHW3h2DAYajPJP6hLlAwbEQE5
	vwBfsrhnxI0nQGaf5bstsA/2X6qj5nQxWEv9kTzAArb+tnn4PdZWF/Xq50CADDIuNBdWrMmliva
	aH9J9RUqQKsZyvszxF5rgkTe42OleQirw4W2lEq+KHE1NLzEvxsNik8QenTOvM/Cu3mzGVUSv2J
	pRc6a1SP/Uivd62BlooXWoX+upIQhjq0aSC0WLxUjfOKv9AYf8Ut26uYwRhd9zq3963Q68b6n8C
	m6rfH1OqSmWr9rbo+7+saZKPOn5GwTqxv2e+4q0X1MH02yx7O31f0QoiR1bhS3//3zrDv3e+OlS
	O8WXqcgmr2NCOb0xM9sSawYDxI2uFC6S4fwDHxKGR6TonKl1d2wsOO7FRY9rXbB/woFVpCtlIWK
	lIJUsHXAmWP7ioe1fGAIMd86KW1dy8QR4T6eXrYAQaP9IYFfhCEtqykul7MdhweenM8I/JesRcI
	P2DnoH3rJ76ol14WyZ7LTRj/MASWwL6a7gt0QGWIGJ8uGBIRcgy3PsJxckPC/t2adcm8wq3vh9j
	bJamSGw60hm4z2vN0GQhnNs+l4+BcKku8aX7Yb3hP9AexYiVqjuZBVc9xcDvrG2UG5x+CH7YVBv
	72WdeiHQGB9jqmo1pRsMULQxdgLw=
X-Received: by 2002:a05:690c:c513:b0:8b4:dd9a:91ea with SMTP id 00721157ae682-8b8e4ac0766mr20299177b3.4.1797822503351;
        Sun, 20 Dec 2026 19:08:23 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm28530817b3.19.2026.12.20.19.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:22 -0800 (PST)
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
Subject: [PATCH 1/2] hisi_acc_vfio_pci: Only restore migration data that passed the match check
Date: Mon, 21 Dec 2026 03:08:19 +0000
Message-ID: <20261221030820.2624632-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030820.2624632-1-jameswidner2@gmail.com>
References: <20261221030820.2624632-1-jameswidner2@gmail.com>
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
hisi_acc_vf_load_state().

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 190125adcad4 ("hisi_acc_vfio_pci: Move the dev compatibility tests for early check")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Base: vfio next f920bde87fe6.

Not tested: no HiSilicon hardware, no real VF, no arm64 runtime; the
test mirrored the migration statements of open_device and close_device
instead of calling them. What the device does with doorbells for queues
the VF does not own, and how long the loop takes on real MMIO, are not
known. Stable: applies with offsets to 7.3.y and 6.18.y; 6.12.y and
6.6.y have the bug but need a backport, which is not written; 6.1.y
does not have the bug.

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 38 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c b/drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c
index 863d2bae4..1c1344009 100644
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
 
@@ -724,14 +725,21 @@ static int hisi_acc_vf_load_state(struct hisi_acc_vf_core_device *hisi_acc_vdev)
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
@@ -775,13 +783,18 @@ static ssize_t hisi_acc_vf_resume_write(struct file *filp, const char __user *bu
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
@@ -1438,7 +1451,6 @@ static int hisi_acc_vfio_pci_open_device(struct vfio_device *core_vdev)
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

