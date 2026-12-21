Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869183;
	b=Yl3RbRBTYyf99VLZ18TqgA/ram7nhg+DSKmorXPm2fJJlcpzbwmnO5i2O7SV285n5IVO
	 iK/cDpW9X30phGHxK5R7D+nYJcc2NSAv7jFnlXlUCYKO+DjEMoEclTRNAgm+r7yz2bDmK
	 FSOMI3n/YiLjD1lnvSM07tvLR+gl8hO6Sg7fw12KeTrCLlDbGvUQz8IrJc+bJbAEfgWMe
	 xFQuKywliEENX5YZMwjpHvcxHr0KwcGbJKyYDq7hfXvMJdkBFi4uctN5nySzM3t5Jh0An
	 CUYm5RjQVQSSuUG754pj/F9q8yBFSYqokhZF5OlWqx9a7AKj5qpC9BZMwccCqDdVUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869183;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
	b=c5eGAYDxWmsgwWTvOzL1RM7gf/y5peVtYl/aH+0FQwBYIcnP9UtjHvqqihoF9EBR+phA
	 Ik99570rdMDLKdGtOrtTkhA90YezWn497CNFrj8DH8vfjeuLKmXoeQjyvzkhcwt4shoGl
	 cfV70tY41ZvtL3E8FhjuNSufcXyhI5jZNPjIMZXkOBlXY6WdEhwaWcr/cc+jkx4aD5Mgq
	 3N2hArpELG5XpB1TzH6EH2eg8fV/UgYapW3E+lA4A6y6vQZdXy0FbQOHJIuW/HMCKcH5J
	 EUqXJrSfso4wbSsqnIGfOmeaU9cR6qJm+z7FzqXVgzzOA0rGxsokBo6oLr+g61HpewA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KdSNw6vx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbhLjyXM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B328F606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 16:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B328F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KdSNw6vx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbhLjyXM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797869181;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
	b=KdSNw6vx3j9MOmPrSwoK3JZ81TBnCgEs1P4DDb3CzM8f+2joa8GaiZk7qbw7OKzhRDkjJM
	8sKVZFMeJn/FALMudgJ6bPlH9tM9i3+RCLF1FuvOfUzMHZgEuvs0Bf84Gq7aydyde5YObi
	4oDBz14SoCVtpD4tpGLdACEy6uNPOT0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-2WFeVNlONBuvR2PWr_nWvg-1; Mon, 21 Dec 2026 16:06:19 +0000
X-MC-Unique: 2WFeVNlONBuvR2PWr_nWvg-1
X-Mimecast-MFC-AGG-ID: 2WFeVNlONBuvR2PWr_nWvg_1797869178
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so34638795e9.1
        for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 08:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797869177; x=1798473977; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
        b=LbhLjyXM3faHkRkT8+nLhcG6gjS3b7WMYKBrtr7v7Ov8hXVDZgH1jpjs3tQrRiOS/n
         zvGZM1FMSK3fwAQyGsL2uaB36p54TXGhdq1QwkVoI8g8lFms3IKhr0ql2Y/9fJM2seb3
         chq5WSVsWCSJwhIU9n5fxJoiOsmT0zqQOPZnvoevaozW9wKZzMCYfxKGhwmKxY6hT32N
         4WUenKTK2alEaKRp72DIQC2RDxg0q+lvpS4qLOtZgEB9gc24LXBpOKpfHAXAaVVLz6V+
         7QZyI7xaFCJ7Y3IcocJ6sz/QHnNd3Uq479O2Z6N/lu6br76AoKu6/yCqQzKxVUX2FtWZ
         oQwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869177; x=1798473977;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZM9qC2qIUTAQXFE1IttiS4MLB8J+b7YyUyTKez+leI=;
        b=xkEKEwfsePRJxt8xq4trT6VWZ165k9/5hSzLdl6dInw6oc8n9TdqKu7NDGTWie4gn6
         xTK3G4XG+ip/mCxi9d2pWdGN1fbvi/YWBfljYlUnNXw+2bMiISANSCCHKauA+rX+44Lu
         CV1aUQ4up7YAkM8bddG8uQGqYUNUd7B72xnlm0MHQzwT+IZ4sH7Y6NXYUT7Yrf53gqCB
         1EEXiEKJxbh9EUu5coA4Hth0BWFIY/IVJ62mXa4PYXLFsDscFhTRKk/EAuWGRIAciWX1
         7dd/yNYPWKu0IndyHNdbBDZ6HY5y+Ajg13hNxH5hj8B1Y6k6UbFpAk1qXc3AP4H5+UAc
         cdsg==
X-Forwarded-Encrypted: i=1; AL+hErHykj8ovP5C5Y1D8yswMl7Cp1QEirXGrr/8u4Gh+q/RsIymS0mrwH7B0hCkOfEUWGg/zjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGrLbnUYcuxb+H9enxelx4THPSs4xXFXMN9V9oJHW4++GR/Cg1
	2mujr2is2XTbgcQuZLAqOMm8PY3/d/CxufnqVFUjENAlVl7cuzbJfctuIzG70I6LU/h6a0JvvKN
	XsV5d7cHkrn1K2XCoahL2Tia9V1X7J4uQ6xdicVtNHbKJveaWNtPudg==
X-Gm-Gg: AZFdTZcB/tnKeI7HEaVr18nXOCo9/y3PDoDoOIAQguQ7x8Usly6SCeGnlVV1SU+6SFX
	gpBQTyHbSTj+V4d80ihpqfYgXQZ97dG0r0+3YS6nMY4W4KCPfCARdoszKI4/n2dcMl1XnqGDgJ+
	jAU0eRbHjmMv185gd6JqvitApe2Ycmps5blvCOlf/MIk32dMt0JOwFy1YjBp8bQkRt/Nu0kPgDV
	AHzB9Dh55eYc0sWkc9Y9odC3rxGI1X656+NCEDidsozo5fzwQR7tCrMOJXFc0A8C13RKZei+i5R
	ro6g1l7tjJQvaquD6eiNgDKZmaq5N5gZS4a2TJvcbxB48ONPidBlPv9RIJ/YmU8KsYlBKMi3Gbp
	WpEfKl+FOvcwkQSVSmrPsOHhcVEwBoR+bjgbnpOSNpmT8RWb4IHwhlw==
X-Received: by 2002:a05:600c:1989:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcbbff219mr26465525e9.25.1797869177436;
        Mon, 21 Dec 2026 08:06:17 -0800 (PST)
X-Received: by 2002:a05:600c:1989:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcbbff219mr26464785e9.25.1797869176924;
        Mon, 21 Dec 2026 08:06:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm191445125e9.4.2026.12.21.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:06:16 -0800 (PST)
Date: Mon, 21 Dec 2026 11:06:13 -0500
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
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] virtio: validate admin results and clear
 migration buffers
Message-ID: <20261221110418-mutt-send-email-mst@kernel.org>
References: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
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
In-Reply-To: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>

On Mon, Dec 21, 2026 at 10:52:39AM -0500, James Widner wrote:
> Patch 1 checks the length of an admin result. It returns an error if
> the device reports more bytes than the driver submitted. Patch 2
> clears new and reused VFIO migration buffers. This prevents old data
> from appearing in bytes that the device did not write.
> 
> In v2, patch 2 also syncs the zeros for DMA and yields between pages.
> It accepts a result that fits the submitted buffers if device state
> grows after the metadata query. The code in patch 1 is unchanged.
> 
> I built an x86_64 kernel and tested the VFIO save path in a QEMU/KVM
> guest. Five cases passed. The test checked an honest result, an
> oversized result, a new buffer, and a reused PRE_COPY buffer. It also
> checked that 5984 unwritten bytes were zero after the device reported
> a 6000-byte result. I did not test physical virtio hardware or a
> noncoherent system.


This is not how a cover letter should look like.

What is being achieved here? Why? What was the situation before,
what is it after?


And I have an allergy to the word "honest" at this point.



> James Widner (2):
>   virtio-pci: Reject admin results longer than the submitted buffers
>   vfio/virtio: Clear device state buffers before DMA
> 
>  drivers/vfio/pci/virtio/migrate.c  | 57 +++++++++++++++++++++++++++---
>  drivers/virtio/virtio_pci_modern.c | 22 ++++++++++--
>  include/linux/virtio.h             |  1 +
>  3 files changed, 74 insertions(+), 6 deletions(-)
> 
> --
> 2.43.0
