Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822498;
	b=3HcF5cvbxwgZVNo9fnIrwTjnugR1SuMFSPY53S+QxigXf8Mdc3WBYkEf8KP+2iW17j+A
	 Z102wFHR21NWbB6eTIBubIocd++752wub/t+nx4QGYbk8fdN5qbruMvo89zfcqTeVcC5F
	 FJeueIR8Y7igptW3FjGfNbzTm06T/ycdUGq658CPCwW5eGP8ShfzWkvvcBtyLQzhFazHQ
	 o8fqiX6iINqxIU1rS7Stujet0+wOo2wTQi2lULkfFwvc7R0bAVRh4pAy9+VXfXnf1alME
	 jyV9GmVNph7swIhOkJ1pAfFmufkoGEBfn5NmRpoq5GnRb6FcCslTCKd/SrgcXZOcu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+8p3DaE3Daf/16qIUmGpZz82ctW+FYfxEKI/XLfHXX4=;
	b=znud+oqtTmh3Dw2gzweKk24DdUpVPDfTV/XzNAA1Or+4so4g/2pSsVDMJITR+1UHfGji
	 gxz/j6lqe/jHp11L27VyFd8w2fA35vEKjXl4ovhToHilrZL5t6gSekN0wUi+QJbEgBV8K
	 MMegqnQS231tDZYDHcYugNOvOKnFYW0MdikOU99lIBnQpZZEHBx04AjzIOwE7NYTHX0/y
	 NCK1FjxnxBVfret6bWDayTZC4dY1n6kDiQ/m8JcsC1jOe8IH+30zzGPeFqLFL5lhZiZLi
	 mnFv8CJIlnr6KHGT9l9IEwYL9tVWbC89kZw1JhGYk/ZQkUWlQ6apVx3PZbHC3Mf4dgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSyjr0d+;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A59606A68C
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A59606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSyjr0d+
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f73b7093so6579557b3.1
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822497; x=1798427297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8p3DaE3Daf/16qIUmGpZz82ctW+FYfxEKI/XLfHXX4=;
        b=aSyjr0d+9G0aYcooaxgLcl8deEKpm44jK9YNI0OM19E4l98AXp1pHkxvN0WneQXyi7
         Tq/209iZfPlFVnOBmFjVofrV0LvuY1M3la/Fdbtb2fXZ2YkdWLpxG+XSR5LMeGNfjuHA
         /mbl6EJd9r3gEO5dc7Ihiv6pa+gXa2k4PvPwzG9kZxGOjYiGptzOYTiVxyHVpeJHtta7
         6RLoc+HqOHisdTM7d+2xiGrfKjRrRA7RJVUFDDxfQcMuuqeBrePB3OV/S0vqAvRRrfTT
         lOG31JRebs+3JkH5A0cX1kx6jX+5p3fSZqcfbcy2XcJEwUS74ekqQQU1dwXommkjhObs
         0ZWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822497; x=1798427297;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8p3DaE3Daf/16qIUmGpZz82ctW+FYfxEKI/XLfHXX4=;
        b=yP/6qplWA+Y/rxlmphmmteEa/JUQBe45j6bk2cq/eQ/FNresRKAkHYFjyyrAAJscGc
         KRu82kZ8Ic0GPHfcpULJH1UWcfIdhQIGc9sZ1Q5aO7oGFcnnuEBO3/gvp1t//gcj8XZp
         GNn6xRlwpsczxJrOUn4Rj0UpcCUUnwZxcWOzRYkCijdwrFGoJT6w+npxK35SQx9kTv56
         FOsJCGaOTUhETE8E4oMhMeycc5asxOiwjtwbpIxtaVjJscxfd/7eKZAKnCHKMnHO8R2P
         KmaO6GHyS1R+9X1fcXEsdYJGTInF9Dj+Avxth20w6USi5dBmUQwuRKdFmwqJkt6iZ37f
         /HAw==
X-Forwarded-Encrypted: i=1; AL+hErHs9rKZna5YZ2aJq1efTMXOLxBhMLwFraW5Qna1Dz607PJFax2UKzRzg3YZC/szONoPX10=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNwT+qZJ+POB3nEToZgK6U19Ls8x6uCIMVWT6imijPHzMqwb+Y
	o3PXJrVF1dHv42sO4pgO/TkLxnE198xz5OwaCRhLun+qiJJ2ugofJsWRhd5PN+/D
X-Gm-Gg: AZFdTZdSQmYSZfU0Z18eLVzh7aY6XyPFIm0JoQfA5UVPVviRMEnseVXqeRZICQ5O0Xj
	REDBL77Zl0Rsv5rNPAeGKPWRIWti/cUFw3UYowpAC/WtZz2Q70uixEnk8Wkw2/Jyc4Zl7uzvPZ2
	pRHdZgXv9xjfzJrbOzuLr0AZGmQv4YiML4/OBnHTW1EB5r8+c74/1z1g3dOrrNthyFPqF8dy9eu
	30sWKXR9i/O/xK50qiwh9i4agHygdRk8N2NPgRzJElUIaECwwUgF+7JwJmfPdtHiyEwdDIUdAy4
	/Ldo0yqOXgQUVituONTtMG/745I7YU24WnLIolPBf1vgzKnhjY/z1clZPn7/afX3ATMVSGrZy3B
	Lomyc6mmg9EPVun4mQgsrfgII1OycD0Ll3f9vfxJOIIcio81VX4AwefWvPpoykt+Gx+9iOPH6t/
	Z0CPbDkr6BAlD0Aqh9nta71Ur/yDffdnUFSjwcRDu4KX9JgGLOur5CUtzBdTyoanZlBFxXxqSX0
	SBDJU8BpAeGdPJEzJ6GEqMl+dC5YOuKXYybRBFpf3ZZOGtNyVZNDIZrre50a/f+3A/RLQ+9Z7AT
	MtNtVBLq+xW7gHeS2k0tbS4Va3T5GhNlfiMACIhIGj659gFiqGSX0wSSbP6dQjbdHsQ916intty
	RxlcCbg==
X-Received: by 2002:a05:690c:8003:10b0:8b0:f1c0:60b1 with SMTP id 00721157ae682-8b8e33f2f5bmr10397997b3.60.1797822496948;
        Sun, 20 Dec 2026 19:08:16 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed28cesm28085067b3.30.2026.12.20.19.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:15 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Brett Creeley <brett.creeley@amd.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vfio/pds: Fix SG element array overflow on oversized device state
Date: Mon, 21 Dec 2026 03:08:15 +0000
Message-ID: <20261221030815.2623867-1-jameswidner2@gmail.com>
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

pds_vfio_dma_map_lm_file() stores sg_table.nents in lm_file->num_sge,
which is a u16, allocates the pds_lm_sg_elem array from that truncated
count, and then fills one element for every mapped entry. The size of
the save buffer comes from the STATE_SIZE completion written by the
device, and pds_vfio_get_save_file() rejects only zero.

A device that reports a state far above the driver's 64 KiB limit,
PDS_LM_DEVICE_STATE_LENGTH, can then make the driver write past the
array. That also needs the buffer to map to more than 65535 DMA
segments: the PF's DMA mapped directly (no IOMMU, or passthrough) and
host memory fragmented enough.

Reject a state size above sizeof(union pds_lm_dev_state) before anything
is allocated, as is already done for zero; a larger state could not be
restored by this driver anyway. Also make num_sge as wide as
sg_table.nents and size the array with array_size().

The driver's cmds.c, dirty.c, lm.c and vfio_dev.c, built unchanged
against a mock of pds_core on a KASAN kernel from vfio next, were run
before and after this change with free memory broken into single pages
by the test. Before, at a reported size of 512 MiB, KASAN reported a
write past the array; at 256 MiB + 4 KiB there was none, the buffer
staying below 65536 pieces. After, both sizes get -EIO and a 64 KiB
state is saved as before. Not run on PDS hardware or firmware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: bb500dbe2ac6 ("vfio/pds: Add VFIO live migration support")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
I do not know what STATE_SIZE values real firmware returns. If any
firmware reports more than PDS_LM_DEVICE_STATE_LENGTH, STOP_COPY now
fails with -EIO where it went ahead before. Please check the limit
against the firmware.

The test code and the logs are available on request.

Base: vfio next f920bde87fe6 ("vfio/pci: pass FAULT_FLAG_WRITE to
vmf_insert_pfn_pmd/pud()").

 drivers/vfio/pci/pds/cmds.c | 3 ++-
 drivers/vfio/pci/pds/lm.c   | 4 ++--
 drivers/vfio/pci/pds/lm.h   | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/pci/pds/cmds.c b/drivers/vfio/pci/pds/cmds.c
index 36463ccc3..2074e93aa 100644
--- a/drivers/vfio/pci/pds/cmds.c
+++ b/drivers/vfio/pci/pds/cmds.c
@@ -4,6 +4,7 @@
 #include <linux/io.h>
 #include <linux/types.h>
 #include <linux/delay.h>
+#include <linux/overflow.h>
 
 #include <linux/pds/pds_common.h>
 #include <linux/pds/pds_core_if.h>
@@ -221,7 +222,7 @@ static int pds_vfio_dma_map_lm_file(struct device *dev,
 	lm_file->num_sge = lm_file->sg_table.nents;
 
 	/* alloc sgl */
-	sgl_size = lm_file->num_sge * sizeof(struct pds_lm_sg_elem);
+	sgl_size = array_size(lm_file->num_sge, sizeof(*sgl));
 	sgl = kzalloc(sgl_size, GFP_KERNEL);
 	if (!sgl) {
 		err = -ENOMEM;
diff --git a/drivers/vfio/pci/pds/lm.c b/drivers/vfio/pci/pds/lm.c
index 08487eab1..d0074c425 100644
--- a/drivers/vfio/pci/pds/lm.c
+++ b/drivers/vfio/pci/pds/lm.c
@@ -252,8 +252,8 @@ static int pds_vfio_get_save_file(struct pds_vfio_pci_device *pds_vfio)
 
 	dev_dbg(dev, "save status, size = %lld\n", size);
 
-	if (!size) {
-		dev_err(dev, "invalid state size\n");
+	if (!size || size > sizeof(union pds_lm_dev_state)) {
+		dev_err(dev, "invalid state size %llu\n", size);
 		return -EIO;
 	}
 
diff --git a/drivers/vfio/pci/pds/lm.h b/drivers/vfio/pci/pds/lm.h
index 9511b1afc..a64f905bf 100644
--- a/drivers/vfio/pci/pds/lm.h
+++ b/drivers/vfio/pci/pds/lm.h
@@ -23,7 +23,7 @@ struct pds_vfio_lm_file {
 	struct sg_table sg_table;	/* SG table for backing pages */
 	struct pds_lm_sg_elem *sgl;	/* DMA mapping */
 	dma_addr_t sgl_addr;
-	u16 num_sge;
+	u32 num_sge;		/* Same width as sg_table.nents */
 	struct scatterlist *last_offset_sg;	/* Iterator */
 	unsigned int sg_last_entry;
 	unsigned long last_offset;

base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

