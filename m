Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822495;
	b=Nq9lGjEn5k9xOu5jVe0MMHNSptTHD71un61WaDHDzCD/8RWs6b8O4aRjrFYvUbOnoCef
	 ugRiVOzllWfdCBFiNdqwM6BViPZuI7O2OzKLlgJZL/YGT3sOmmybX7FEjM4FV5Mb09WGO
	 lhRp57o10YnfNqt7/NKCdw/9vFrQ+sN5ovXen40ybX8O+ZTpdneCjP6Ni6wpZKigNG3Vc
	 GgJ+tgmHOqfsMOvtE2iFH037FdvXVAIFVlbhrpUwsZzRmuQs1GgKwctmuN+KZMurFokF8
	 3ub1Z1+hyqx544N3e7KqV0NxXnmPcTY4lpoGParW9cBCWqwehx8vLV7LR5qN3qIpBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
	b=EZrVpONrbCARZqBPNCbZSXyz8m8sieIL9t3FbBbUeMZQcgBxqLNbN4P3f/qbP7gZKort
	 eHWO6J4+v/4+m4rXOdBlLurxfGKeBWJbGVh4fzJgTOmhCbhTE0mQFOxN9BYpts09xMJ5g
	 bKg8r4X4gF2zhBUO/g6hVt4DN/v3L8iQ5mdxaaY8F24s3729Oi2y1LO4v3IEPUYeFWb/Y
	 fYzSb0xWAwwqlywY2dEAHW9dW9jz5iQz2jEysL/1TqOfXiO9u7NPjII2E8jCT8mZa+Cg5
	 AqJpytF83G+p8LWYSkpTiOfIvfW11S9f1fi7FFvtxQ2UvrEtcVUV68w9NObEvD2+jmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2YUDrE5;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0255D606A68D
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0255D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2YUDrE5
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8dd5bc35aso15698287b3.0
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822494; x=1798427294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
        b=a2YUDrE5dOwblOoP41ZqN7OpdlCYDdMFfs0yOGIv1fXlj4UG3JBKJrgG+y8xMsiXin
         +MsAJiLQ3fcMokYq9kga4m4zVEsRslMwBw8ve6Wn1VApNNh7dyZcq7nzguIOgrXGGLYN
         m/n3xYxDgbTz/dkEJ+RTwS5ItDs2VmjIKppQPuj1+WKxHqDBAXerlKVN6NzQyikl1FAT
         wau8y4zeG7DHVkeZM+vEePqFC7l6CkZHHvwbAnFECjV/7qJK2M7cR3ZiKTf/mNOM4B9s
         zbqeMPuPGytw/zztP4d2t7L/936GBsNnRH+mmfMVb1yInLxkJ2m+IJkOhVdf2/T7Slfg
         neaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822494; x=1798427294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
        b=2ErcFgOmbUoFbqQX5u3j/rsx3wyMGz36wXbfGkL6RbSJcbImlwdeK+Pst6FRte8AiE
         DAvD6CFW4G+kmDvzb7JynRlZtnAYh4MCRvlpXnw2Ir5XfQUtO1Ly8IXwjHa7nPVh0Ysh
         KZq6PMqVp/c/A9dLo86fi84KCDHvJkmsVuZlKvkUV/ckzRpTMSXk+5e0BrwqC6uHhNMK
         vh8n5Tgj9qL6atwl9Da/cVxSA4MOd4XERmon8PJcKvFU9paBO/cIcMo0g7HoTeMnRqQT
         6klKE+x40rqYogqcA9cuzTGzcfVtHf/61eoLYi7TT5IAyR28nCPaMRR16YfKW0Pqm0+K
         Yycg==
X-Forwarded-Encrypted: i=1; AL+hErHVZjIHVoSuAgjklz7gzrIsm5jw9E5Gd9RXODb4cxKAvex08TyoRz1txclvPdC8Tt775DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEsAhmzelnr9poGD78sueEafHHDDs8JY2HZKXBpPC0Lb8P3mQA
	/YBYPgZfSZkL41eE2VF+WfNIG/ofsLQ2iNtFtQ4xjcHAsoftsnLH+1hrDLsfZxe5
X-Gm-Gg: AZFdTZd/LKXlYd5hDOU3G5OE5Wufps0t1UI8a8YsqpxHA5+j8sHutZ7XlmwARzcRudy
	s/cW4t53ZHZt6Y6x0F0uJ/Sf3vLTgj4vwUSIewXbygkjOsxIsVI1J3LxSygGtiPt5AYMFeWtZ3r
	aDryapZFfH16ZHOfMbuUci/B5w4Ek98rTOgWtmDMozeVwvXBEMFLUodJ8ukf10xH38k3gYsLcuc
	XnlMIu1qXC9E7/FNLZCqVFjJPVACjcsXaLb+VRijVQh3YS1AYX8DZQ+8elVnrm+QuwGlSuwtbqL
	i75CmjxzQjUwh/1ztGkgH7dQ1AJaeUeEK6UleQkWYyAXMX3EhMJnq/UaRHP2o22zw/xEa+DgZUL
	5gV+VKxr8FphW11kUYBqGh5RdjxO+DbCIk8/y12Azkk1uLR9WO0STEgVgJBoze4hFo22MZw8/YE
	NsdXLhr4PqPiFr+8a894devJ9KScH0YBn6SsNHxxiZf4+suCquJsqDvN5pQyfohogerYUR+M/fO
	kjVuPJzBBdYoOnnM10xWWScg+5sIlC3VP5JCI7TvjgxoqMm80QZOARb+xJQ58ElzAfq47GtBjuG
	3LzCeG26yZ2TcjsgnpVFI9RxP6OnN0AnX2dCyBqe7u542kb+2VtZql6D2e3dHz4rW+GV5u5eWeS
	apC4vHYggk7EFrL4HRU9LXBgwGJc=
X-Received: by 2002:a05:690c:7108:b0:8b7:e433:180 with SMTP id 00721157ae682-8b8e4e3a5bbmr16701407b3.48.1797822494071;
        Sun, 20 Dec 2026 19:08:14 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm8437147b3.17.2026.12.20.19.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:13 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] vfio/virtio: Clear the device state buffer before each DEV_PARTS_GET
Date: Mon, 21 Dec 2026 03:08:09 +0000
Message-ID: <20261221030809.2623255-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030809.2623255-1-jameswidner2@gmail.com>
References: <20261221030809.2623255-1-jameswidner2@gmail.com>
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

virtiovf_read_device_context_chunk() reads the device state with
DEV_PARTS_GET into a buffer that is not cleared and takes the state's
length from the used length the device reports. The pages come from
alloc_pages_bulk() without __GFP_ZERO, and in PRE_COPY a buffer read to
its end goes back to migf->avail_list and is reused as it is. A device
that writes only the start of its result but reports a longer length,
which the specification forbids, therefore makes the driver return to
the reader of the migration data fd the previous contents of newly
allocated pages, or the previous device state when the buffer is
reused. The length is chosen by the PF of the VF being migrated.

Before every DEV_PARTS_GET, clear the first ctx_size bytes, the state
size the device gave, and fail the read with -EIO if the device reports
more. Clearing only at allocation misses the reuse. This is enough on
its own: the previous patch bounds the result only by the submitted
buffers, which can be larger than ctx_size.

The stale page contents were pointed out by the Sashiko automated
review bot (link below).

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live migration functionality")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: the cost of clearing ctx_size bytes before every
DEV_PARTS_GET. The runs check that old contents are absent, not that
the unwritten bytes are zero. No physical device.

A device that reports more than the size it gave in the metadata now
fails the read with -EIO even if it wrote those bytes. I do not know
whether a correct device can grow its state between
DEV_PARTS_METADATA_GET and DEV_PARTS_GET during PRE_COPY. If it can, I
can clear the whole submitted buffer instead and drop this check.

Stable: this patch does not need the previous one. It applies to 7.3.y
as it is and to 6.18.y with offsets.

The test code and the logs are available on request.

 drivers/vfio/pci/virtio/migrate.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/vfio/pci/virtio/migrate.c b/drivers/vfio/pci/virtio/migrate.c
index 5e47f3495..9a359c8f7 100644
--- a/drivers/vfio/pci/virtio/migrate.c
+++ b/drivers/vfio/pci/virtio/migrate.c
@@ -574,16 +574,32 @@ virtiovf_read_device_context_chunk(struct virtiovf_migration_file *migf,
 		sg_mark_end(sg);
 	}
 
+	/*
+	 * A device may write only a prefix while reporting a longer used length.
+	 * Clear every result range before submitting it, including recycled
+	 * buffers, so the unwritten suffix cannot expose prior contents.
+	 */
+	if (sg_zero_buffer(buf->table.sgt.sgl, nent, ctx_size, 0) != ctx_size) {
+		ret = -EIO;
+		goto restore_end;
+	}
+
 	ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
 					     VIRTIO_RESOURCE_OBJ_DEV_PARTS,
 					     migf->obj_id,
 					     VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
 					     buf->table.sgt.sgl, &res_size);
+
+restore_end:
 	/* Restore the original SG mark end */
 	if (unmark_end)
 		sg_unmark_end(sg);
 	if (ret)
 		goto out;
+	if (res_size > ctx_size) {
+		ret = -EIO;
+		goto out;
+	}
 
 	buf->length = res_size;
 	header_buf = virtiovf_get_data_buffer(migf,
-- 
2.43.0

