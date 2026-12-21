Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868313;
	b=IRcAZ4kL8ydjwxjVoqDU85gJ43vcRKetLlT1AY9zfOmnJafi73GpTBL+llXZ6Yf4pPmK
	 Ov5Su/EYQ+f++wv8DpOxZB4KhIzSOg/hVj04iKSVGCFAJ2ooVZUvQTfS2kxBQgboMdVAB
	 K/38exxCe/q3tBeFVTrr7BOTsBRMP2eIIvuwtGJnG394O/OTl4l7nLZq1/xg+WWVYl6B6
	 FQASW9vQPsOnyDodBE2waPeKk32FN4oCFw6u7QJ3loLquvsXfaqewFvHluPGqISXwtOgX
	 0PVnUYwvPEpMS38t9yAr8yrrOXiP+AV4OQTC0xJt31Hifu7DeO3LBb+6efbs54tn9Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
	b=k2RNPvSQ5ngFtw6UVE9mpSgQcmc57tQ6ctxNSWnwZ+/+JRl8eCZe8k6TsBABmJuHHF7N
	 OlgJaikdbNKUGNwBF0eRd8mfG3bsbm2JyDsDs8Kh/b7Ug32acuwRZ4gdYy9NFJfgqLTrv
	 BOheWqE9h/u8UrK7PGfpNIgyNB9riEvkWfO2aK28fuvWFIIS1K1EyJM8XBG0YoiH4UQKy
	 P8IZbZo7n81WkPb/468Wtk8QghH5Qi5+Nf9dKpkYGObbqHkOG/9IgBq/tckiKQSkB60Wn
	 QzLKYAZaRKMHrJ+BpN13OG4+6YvamesmU8nwSmvJYjo0/2GCXUa8WpDxCtv3RHgF1Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulT8vj1H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D8F606A337
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 15:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D8F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulT8vj1H
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so46227151fa.0
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:51:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868311; cv=none;
        d=google.com; s=arc-20260327;
        b=W8DadvuCVfyTNQrRhHBgaD3cqgOcN5DmMDm15yrI/HU+8K9by8ieI0PrwY6IZ2fqAb
         vhQHJ/yEfk+JTfysHmoURb2WiGJ/NUqHNJpYoScf46joc8tiyue/rLpDVwrZTSgfbuP+
         REjviUVLxkwDiXa12lU1VALgm/2g7aDJkBV6/mIIoel5OXrzbGMh+qjFjuNHpmbYWyj8
         RHuUbSHvrL5/iCG12PZIJNQfIcLXESueoe9SNKN333JDAdaWwLVY7DLvsV5t3WGa8r/V
         of9NEsL+m6+CuB8k+HwKpmjNekipbsWQxz6imMO099Lgbn5Qtu8kMRpSQW3GyJktz5bP
         BCZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        fh=u2cke6oI1fSvwjfoRzdrKotOzEG4RZmKbW/GjQiQZdQ=;
        b=dJEEEdSVlWCiMgBgSYzEzbv7Cgu4DfHs3pljjXgCeLWsExqplpydW6dMkf8V41EM30
         u3bS0a3DRNsGWqtxUxWmllibgbK4pxYne7CVROM723SNDutbsiwqCqD/AR9kxDM9RPvC
         OxnickCgtihkCtn/LbX9lbrwgm75kKNx8IZ773DA0+ytfYqGNozX5sSLkXPZoxGa4XTu
         x+bGJ4QRdsUuciPTvbpTFxtYjeXKX8QhmjqakH6ojZW7cWhOcYjJBRFVQmVkicwZ0roV
         v/mg82MAtrTV0a2on3Opt0JGSu0S+8C+jChpDo2osPe5eeUNepCJYS0F1iviswu9Iyw0
         qBaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868311; x=1798473111; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=ulT8vj1HqCd4l5f1+NwERTXQA2pTkVxC3h7DRrQFpH18XK/7K0SZcndME7s4YdHWrw
         r3HkQZIfy3YM2Rth3zpczPJjsNUT+9Ip3r/CafNa9L5Pxyg6yQEeL7XSEseSuhtfMNXF
         dlrN07RgtVRlzbeEto6jQgogUOEAkB7JytOrzMKSJ5hkRngnWOivn+jrqD4UPnuYL+/+
         czycvsyOZVDyEgc0QSVw+25atdU42UMoKEZFZHQ3+bRrdy5O+G75WjVXUJPfKwHDKgfT
         LJ/yqfVEt9rEwBE3sep5tk/tHO/U0ZHrDlgdFFTTqshBYhUBETGFyxG9/pakY/QDsuqq
         Br0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868311; x=1798473111;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=HJEXG/A9lYlvoiSmzBiniiUtNDQlxbrMYsVodaao6N6/kujSsILDfwTftRa2KoGtsG
         Zc860s9II017gUK2BCOIlBEolh5qw8YDkp708n15i256LnfDDIh0FGqKuYu0aFpVjo9J
         wYpp4j5+5WCjNejuqMxpmA/Nk3ExTSLQnq7NSXrBjlD/pC9x20L8q9I9EoiCoCDPH7UC
         79149IbEdmah55UthhJvo5AmI9hXeFtJY1/dJlPbPgX/SzoDjDgG5SycLIc6cOZcmD7N
         sxc68rIAerWSeyA8zB0mgxndk/yrTXBIR+ucvoHscS2MqoP/YRu6nwHUefrOIhrUEiJX
         Ec9g==
X-Forwarded-Encrypted: i=1; AL+hErFSTlCjwcYUvcxMpR2f7vvbYWJkmeW2D5kFW9bRn6vLdyWYUNN/Yc68PhnftTLbLtsDDSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVsiS2mm2c+vRG7y/ixa04ShU1MZO00hWtH5GcFWrch7U4cl/c
	oYlA84CYTrDmQKLs7409YLSAwSV2p9LQzC2mOPrWDqSe2+opWmoGAQwmRBCouvoC/J34sxmLscE
	OEHXbwB+pGxPqMOGyqvFpFXZTt+kZSSY=
X-Gm-Gg: AZFdTZcWBqxd/qvRo8m725BsMiKeMOa1ZsQ1rDeOQoV5gMenTZeuUprqnLYosHukWRm
	WKpQMcA/0BjjF+UtzJAiVTWIktQw99Q5HSlHeLvKIQWrENmYzVnlm5BnYBloy+ZmqmIKL63tNUo
	JfozHWI1bZKf8+YBWUCOpCMo9k2IUHSBDKFskJZWTb4C6Q0afMX6FSZTQIq4BeWpRa3Sr3ObiQI
	ROp1lGBkEu1Txiox74EJOaBMG3pWIiQ0JzMOQIDLVamOPDpODWYh9AzJBShEoATU8G4PazUI60u
	hxiVwZIhLMR/9vx70MG+M4NJcdzs8e0xZ9tPXcIXVq7psbpbHQ8gA9XbwH6L8aEPNy7onoMz9aH
	rQUoyfg6OLX+yirJjaCkZHVP67PdzrE64d+MlA9HFuW6NptNzgxFKAE7y5sFlcnk3udCHy7JNvo
	U87dPENQ/sg1k7Bg==
X-Received: by 2002:a05:651c:2128:b0:3b0:3707:1035 with SMTP id
 38308e7fff4ca-3be735d383cmr17085881fa.19.1797868310675; Mon, 21 Dec 2026
 07:51:50 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:51:39 -0500
X-Gm-Features: Aa3M54pyuPELdKFtSBSKB7mjlKxSMFnXQfn1haE0RhXE-HykFMttE_A8RwLyGOk
Message-ID: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
Subject: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The device reports the length of a DEV_PARTS_GET result. It can report
bytes that it did not write. The VFIO migration save file can then
return old page data or data from an earlier PRE_COPY result.

Clear each new buffer before the command. Clear a reused buffer after
a complete read. After each clear, map and unmap the buffer for
DMA_TO_DEVICE. This step puts the zeros in memory before a
DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
pages. Free final buffers after the read because they cannot be reused.

The submitted scatterlist can be larger than the size in the metadata.
Accept a result if it fits the submitted scatterlist. This lets a VF
grow its state during PRE_COPY. Keep the pointer to the marked last
entry while the driver counts the scatterlist capacity.

The Sashiko review identified the old page data. I built an x86_64
kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
passed. A device result that exceeded the submitted buffer returned
EIO. When the device wrote 16 bytes and reported 6000 bytes, the
remaining 5984 bytes were zero. I did not test physical virtio hardware
or a noncoherent system.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
migration functionality")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Clear new and reused buffers before the device writes a result.
- Sync zeros for DMA and yield between cleared pages.
- Free final buffers after the read.
- Accept results that fit the submitted scatterlist.
- Keep the marked last entry for the end-mark restore.
---
 drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/pci/virtio/migrate.c
b/drivers/vfio/pci/virtio/migrate.c
index 5e47f3495..cbe44df73 100644
--- a/drivers/vfio/pci/virtio/migrate.c
+++ b/drivers/vfio/pci/virtio/migrate.c
@@ -4,6 +4,8 @@
  */

 #include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/highmem.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
@@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        return ERR_PTR(ret);
 }

+/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
invalidates caches. */
+static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
+{
+       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
+       struct sg_page_iter sg_iter;
+       int ret;
+
+       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
+               clear_highpage(sg_page_iter_page(&sg_iter));
+               cond_resched();
+       }
+
+       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
+       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       if (ret)
+               return ret;
+       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       return 0;
+}
+
 static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
 {
+       if (virtiovf_clear_data_buffer(buf)) {
+               virtiovf_free_data_buffer(buf);
+               return;
+       }
+
        guard(mutex)(&buf->migf->list_lock);
        list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
 }
@@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        }
        mutex_unlock(&migf->list_lock);
        buf = virtiovf_alloc_data_buffer(migf, length);
+       if (!IS_ERR(buf)) {
+               int ret = virtiovf_clear_data_buffer(buf);
+
+               if (ret) {
+                       virtiovf_free_data_buffer(buf);
+                       buf = ERR_PTR(ret);
+               }
+       }

 found:
        while ((temp_buf = list_first_entry_or_null(&free_list,
@@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
virtiovf_data_buffer *vhca_buf,
        }

        if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
-               guard(mutex)(&vhca_buf->migf->list_lock);
-               list_del_init(&vhca_buf->buf_elm);
-               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
+               scoped_guard(mutex, &vhca_buf->migf->list_lock)
+                       list_del_init(&vhca_buf->buf_elm);
+               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
+                       virtiovf_free_data_buffer(vhca_buf);
+               else
+                       virtiovf_put_data_buffer(vhca_buf);
        }

        return done;
@@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
        struct virtiovf_data_buffer *header_buf;
        struct virtiovf_data_buffer *buf;
        bool unmark_end = false;
+       struct scatterlist *last_sg;
        struct scatterlist *sg;
+       u64 capacity = 0;
        unsigned int i;
        u32 res_size;
        int nent;
@@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
         */
        for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
                ;
+       last_sg = sg;

        if (!sg_is_last(sg)) {
                unmark_end = true;
                sg_mark_end(sg);
        }

+       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
+               capacity += sg->length;
+
        ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
                                             VIRTIO_RESOURCE_OBJ_DEV_PARTS,
                                             migf->obj_id,

VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
                                             buf->table.sgt.sgl, &res_size);
+
        /* Restore the original SG mark end */
        if (unmark_end)
-               sg_unmark_end(sg);
+               sg_unmark_end(last_sg);
        if (ret)
                goto out;
+       if (res_size > capacity) {
+               ret = -EIO;
+               goto out;
+       }

        buf->length = res_size;
        header_buf = virtiovf_get_data_buffer(migf,
--
2.43.0
