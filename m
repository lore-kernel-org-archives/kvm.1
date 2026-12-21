Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868991;
	b=LvDy91ssx+SIF/LWQWvZK7nW47erRSVu7qgyoTth1n1JEZSr/mbrLL9l+332YXjGzHno
	 zgT1I2NVUv+T1P8UQa5PM/qetnlxG+snsuj8Gobg9jK7MYF1YVOdyFJ/Y/mk/Gs0TMZuD
	 +HvlZSk6vTnu+XLiyW3Lenxu0NU2h9UG/pku+GWkbdGpNJzcEEI70Gu1Vy2wlFhZBmrQE
	 qnrTWFHnViBEkpSfFTcTdEIdzq3ERY2qQ/8m5N4xqFPtJf8jKUZy/kXGXWdbf8XZ2s7Q+
	 D7IVRfLPIJG9Uktx//QE7gVtl9+uY/nIwh2wnqW9EPsvxmg/zEJ/0Kt0BZY1JBmvMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868991;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=RbmWHy+RiH0tr2eHj/qaCFSW32RKloau3Mm0O1V3nQ1BlnE25Q6t7JbzsKyN8EOWcdLh
	 7I8USseufxvVFoPK2z8rAJUOhaSvDnmU5pi1/Aoc0GCFn4w5IA6k87mwwJNS++S2nKCIh
	 InGj2uHPhhLThvI+gE6uiPvohNBbq+RqJraYpYKKJDXix9K0DA/E7Py3YG8cm8Z6EukLF
	 YbJTW0PsED2wvtWX2tPRIiMQH07XZjW3wzqXkU5mln63jBaqyssHuJKPq4baUSQuXybsK
	 KEhBdQZzsrhOf36FsqtO53/x+M4lh/6r/b1YH027vQ91wohKufh4xcTqYESEaD40lXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OsxttRrs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sBbcmS6n;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78263606A336
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 16:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78263606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OsxttRrs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sBbcmS6n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797868989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=OsxttRrsf1z8I3sd3tD7TdUmp64bv++T6aFcmK7KGoYr9zngmKMG8r22hcvVWIsFipNTtj
	aDYinbVNb99DzIRkrJMcqFALvCw44/c3fyNDKOFWAvHfhuyVWGoUoUUwc4fPpKfzg6tij+
	9G29ZOBrmXGMoRgp0s0wnCsLabCbCec=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-vL6NT-x8M-uEIm6TmbE1TQ-1; Mon, 21 Dec 2026 16:03:07 +0000
X-MC-Unique: vL6NT-x8M-uEIm6TmbE1TQ-1
X-Mimecast-MFC-AGG-ID: vL6NT-x8M-uEIm6TmbE1TQ_1797868986
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso33410315e9.0
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797868986; x=1798473786; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
        b=sBbcmS6n7vPnuv8+F1E/2fxMgWCyQwR19wqT8//U8tzgC3jKJYl75xYHRfBXcA7V1t
         7UQCDiWUnezGbzwQ9xjv4UOkGAbUb+JL2j8Kus0DvblxSlq8hSawxOcd1xg2ho209vdl
         YJdNYVjBw0Fxli3lFXt6oDCSsr2y8Muqe+Kmey6ZcZb5MN67F8aNZBKFZ8hddJXkTq/i
         EZDEju0pPIDdSWGWr5Kv0vySAoYFuAQxEzHz8inL7HiZ1ScDzKloO95/iiS14J+1JJhy
         pMxtz5Wdu+gUD2V4VAuzW2AcocOrKFGW6pnYgV+2Z3/2x096/SaRxRQfUzc2P8KrXUYN
         AcGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868986; x=1798473786;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
        b=BEUtyuEQyrQ6n/idr8Ix5p7bAFdLAg7qVnCopg+fqxuCNUTTHw4chyE06JnucgNRYR
         j8DuaDS3VbyovLSK1+IPajQ7ga+2I2nYUhaI4QQHMvfh44JA0eGoVpa0Q0FGubO+Prqu
         rFhF32lWs/xcbbNbE0pE4tjH3fsN+mHxPLJouoQbXvzf9sAk2N5ELkwxbYOe2gjJpXRH
         IbOTtZ+ogfmmsYBiUDduBuRYoAhpKUJoD6rSHZQbSJwrPoO3nosgb9IvVcGmbyClMlhE
         1sx6Us9r+k+C1vwkrt46YwYCcM/Wwz3L4WPZ17trFIZ5FwdPxWsFmp37B9xOQBwu01Sx
         IkkQ==
X-Forwarded-Encrypted: i=1; AL+hErGeaulw3e0nKbDKFygrtaJFZNuSZ6v6cTt3/3+4Or0zK0rLcGICt35Qfm/Dt1sKPMiRaQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzRGVs9Z2FTAThFcPhXIz5cXUhg3842WKXr8kE8zbQo4xEbWLU
	BQqFhUwNuJP77U12lHShMTakw2RguGN2tn5zGCqGRzPEeEWJ0Ertt/CmkYuOUGmaiI8RPZrwdoq
	Itpv0T/CZRZIc49/Pf+EPmisa+TF24MrbRmMVE+w2djwM+OaJlrcKqg==
X-Gm-Gg: AZFdTZfRoysC28Un3xjxsZ7jUdDuNqrdVQvrKqZ8QOj6p3HeJ9FbCkoCdk3QILv5IdZ
	lYeFG3a1zV6fKf7OxcceE0wdQQzDUWcXS7uEeswgid66QWaYd+FoPbqUx21T1xCb4UU3JzrbCbG
	HX3sR0euHskaz6H3gXZy1tFMwTBAl00s4FmfeW01PoV+uRQKO+AQA8spLLdy8KQzPym3PpzKmJb
	uagEaACCv0xrvLyLAswj+ZSo4X+QT0yK5bb6a686yvBXCHgtsrGzD7Qdbt153z65aEuVki8z4Ft
	ZPXEEAqf/rcD5LpKfP0DVRrF9wA87BoDWYfaEEXXiV3qUON20DxjQ4fLbptXg4rlkilHwWLaVsd
	FFIM2ubvyoyYu06bldcFVYDNnXV2aHEuA0LSlJXlzcwrPGietLqg0Fg==
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125111285e9.30.1797868985940;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125110465e9.30.1797868985237;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e033bsm17839468f8f.36.2026.12.21.08.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:03:04 -0800 (PST)
Date: Mon, 21 Dec 2026 11:03:01 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: James Widner <jameswidner2@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>, virtualization@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
Message-ID: <20261221105824-mutt-send-email-mst@kernel.org>
References: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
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
In-Reply-To: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>

On Mon, Dec 21, 2026 at 10:51:39AM -0500, James Widner wrote:
> The device reports the length of a DEV_PARTS_GET result. It can report
> bytes that it did not write. The VFIO migration save file can then
> return old page data or data from an earlier PRE_COPY result.

So what? Sashiko seems to say uninited data leaks to userspace?
But I simply do not get it. If the device is lying to you about
how much it wrote then what are you going to do about it?

> Clear each new buffer before the command. Clear a reused buffer after
> a complete read. After each clear, map and unmap the buffer for
> DMA_TO_DEVICE. This step puts the zeros in memory before a
> DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
> pages. Free final buffers after the read because they cannot be reused.
> 
> The submitted scatterlist can be larger than the size in the metadata.
> Accept a result if it fits the submitted scatterlist. This lets a VF
> grow its state during PRE_COPY. Keep the pointer to the marked last
> entry while the driver counts the scatterlist capacity.



Can we get a summary with motivation in cover lettter and commit
logs and not blind repetition of what the code does?


> The Sashiko review identified the old page data.

Battle of the bots.

> I built an x86_64
> kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
> passed. A device result that exceeded the submitted buffer returned
> EIO. When the device wrote 16 bytes and reported 6000 bytes, the
> remaining 5984 bytes were zero. I did not test physical virtio hardware
> or a noncoherent system.

So what?

> Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
> Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
> migration functionality")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: James Widner <jameswidner2@gmail.com>
> 
> ---
> Changes in v2:
> - Clear new and reused buffers before the device writes a result.
> - Sync zeros for DMA and yield between cleared pages.
> - Free final buffers after the read.
> - Accept results that fit the submitted scatterlist.
> - Keep the marked last entry for the end-mark restore.
> ---
>  drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
>  1 file changed, 53 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/vfio/pci/virtio/migrate.c
> b/drivers/vfio/pci/virtio/migrate.c
> index 5e47f3495..cbe44df73 100644
> --- a/drivers/vfio/pci/virtio/migrate.c
> +++ b/drivers/vfio/pci/virtio/migrate.c
> @@ -4,6 +4,8 @@
>   */
> 
>  #include <linux/device.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/highmem.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/pci.h>
> @@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         return ERR_PTR(ret);
>  }
> 
> +/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
> invalidates caches. */
> +static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
> +{
> +       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
> +       struct sg_page_iter sg_iter;
> +       int ret;
> +
> +       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
> +               clear_highpage(sg_page_iter_page(&sg_iter));
> +               cond_resched();
> +       }
> +
> +       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
> +       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       if (ret)
> +               return ret;
> +       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       return 0;
> +}
> +
>  static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
>  {
> +       if (virtiovf_clear_data_buffer(buf)) {
> +               virtiovf_free_data_buffer(buf);
> +               return;
> +       }
> +
>         guard(mutex)(&buf->migf->list_lock);
>         list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
>  }
> @@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         }
>         mutex_unlock(&migf->list_lock);
>         buf = virtiovf_alloc_data_buffer(migf, length);
> +       if (!IS_ERR(buf)) {
> +               int ret = virtiovf_clear_data_buffer(buf);
> +
> +               if (ret) {
> +                       virtiovf_free_data_buffer(buf);
> +                       buf = ERR_PTR(ret);
> +               }
> +       }
> 
>  found:
>         while ((temp_buf = list_first_entry_or_null(&free_list,
> @@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
> virtiovf_data_buffer *vhca_buf,
>         }
> 
>         if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
> -               guard(mutex)(&vhca_buf->migf->list_lock);
> -               list_del_init(&vhca_buf->buf_elm);
> -               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
> +               scoped_guard(mutex, &vhca_buf->migf->list_lock)
> +                       list_del_init(&vhca_buf->buf_elm);
> +               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
> +                       virtiovf_free_data_buffer(vhca_buf);
> +               else
> +                       virtiovf_put_data_buffer(vhca_buf);
>         }
> 
>         return done;
> @@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>         struct virtiovf_data_buffer *header_buf;
>         struct virtiovf_data_buffer *buf;
>         bool unmark_end = false;
> +       struct scatterlist *last_sg;
>         struct scatterlist *sg;
> +       u64 capacity = 0;
>         unsigned int i;
>         u32 res_size;
>         int nent;
> @@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>          */
>         for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
>                 ;
> +       last_sg = sg;
> 
>         if (!sg_is_last(sg)) {
>                 unmark_end = true;
>                 sg_mark_end(sg);
>         }
> 
> +       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
> +               capacity += sg->length;
> +
>         ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
>                                              VIRTIO_RESOURCE_OBJ_DEV_PARTS,
>                                              migf->obj_id,
> 
> VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
>                                              buf->table.sgt.sgl, &res_size);
> +
>         /* Restore the original SG mark end */
>         if (unmark_end)
> -               sg_unmark_end(sg);
> +               sg_unmark_end(last_sg);
>         if (ret)
>                 goto out;
> +       if (res_size > capacity) {
> +               ret = -EIO;
> +               goto out;
> +       }
> 
>         buf->length = res_size;
>         header_buf = virtiovf_get_data_buffer(migf,
> --
> 2.43.0
