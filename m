Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211705;
	b=eNvlw+QvSsom7pJ1y3i+pNJt44YqPX3RwWNVIBzeM09IGNbzgoEamk29ztshpmcl/d5W
	 8wg13i13vmuhZAy2oBlv68p2LWe786OaS17Z08cxj8zWCwTMI5uX4jym7lpLyr84YWOzJ
	 BgEDgDibLQCmZONVflmeyq44C/yB/SryEL/pbnJ1m0eN9I2n8nZ2AhXu5gs3qrIZmyRpg
	 ui+RN53fD9UjTTbMEOeAsCDIQBAU+eBzouYUWEtVxExcCGb7GkiNAm8TdHYXdktvVNaFm
	 +DOaoTUG+j3R+8qv+2hLmP1oBRnlaq5wrMNS+Nq0BuNvC0yqRjat+ID0gLr+J6bexzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oEfME/IBSy7nm/px86BxKyBb4QcbsDdHNL9we+MWZ1k=;
	b=ltImBor0t0Ucu//7ZxPt0Xn/ByYBrORVpyRunX9/IsC1tfgC+Wxfv7mLXjbqZULq1t7w
	 Rfiju1LKYY7R0rUqCW/PZJvOPeNic1bn7xikF0TTRjmTdA3wlaFLoYmqjQhHbWKMHxU/e
	 YO8k/tT3zpQ+HVun1CIXf/umvY7SigwN/442m9vWtyy4RIdFa5xGJo97zJpWxFd4Sxacv
	 yM5+vtmCDV0pU/yNjNqr8xHsjl5O0ifyDmIsqbVdu5wLE6iVNvDXKwuWeeIe+802bSUzb
	 YHAKtraoJ17rZSTDK2Bimqti/1QZOw8j6AmYsMjcgfV85dnD0Jr6inFTZwg4IIA2fHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ2u4tOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0221F606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ2u4tOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76D81F00936;
	Mon, 14 Dec 2026 01:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211704;
	bh=oEfME/IBSy7nm/px86BxKyBb4QcbsDdHNL9we+MWZ1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cZ2u4tOn8OTfIQy6V6jTN6TdrnzM6bjLLLkbnrnYIUJ1iw5caMwQC66Do7SArsKSO
	 +z4Azu9yp9dTrVAop3teAKxWkAdVINVq0Am7VrHBQeiWSbfXqAsNblr+q9JoBFL5TF
	 GjgpsiJjAgFpPI3zuK9hn58TH0cTLgFxra76WcAO6G3LZaOKRo+zjfDf7upyPLeNYa
	 zYN7y5omSzuOOKBtygMF4lu7bMoxURkyoAn5XKtoorCme+I/9MsPS/CvGJEPtQL5xR
	 ZPRiPJnI6sXu3Mtih+eOnuOfNkM9J6dRlQy40+LDpQYn27zdmy+kOeyVevVwgMQGAb
	 FNv9cG4ZMTKbw==
Message-ID: <sashiko-outbox-267565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/18] iommu: Implement IOMMU domain preservation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samiullah Khawaja" <skhawaja@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261214011648.1324877-6-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-6-skhawaja@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 01:28:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iommu: missing locking and lifetime docs for domain
  preserve/unpreserve APIs
- [Low] iommu: unnecessary linux/kho/abi/iommu.h include in
  include/linux/iommu.h
--

commit a3c4243cb162eb2ec744c0e549fd5644e1db2274
Author: Samiullah Khawaja <skhawaja@google.com>

iommu: Implement IOMMU domain preservation

This commit adds iommu_preserve_domain() and iommu_unpreserve_domain() to
preserve and unpreserve IOMMU domains across live update using the domain's
iommupt preserve and unpreserve ops.

> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> index e98b92e41a960..255b8d6da1a3a 100644
> --- a/drivers/iommu/liveupdate.c
> +++ b/drivers/iommu/liveupdate.c

[ ... ]

> @@ -251,3 +281,93 @@ void iommu_liveupdate_unregister_flb(struct liveupda=
te_file_handler *handler)
>  	liveupdate_unregister_flb(handler, &iommu_flb);
>  }
>  EXPORT_SYMBOL_GPL(iommu_liveupdate_unregister_flb);
> +
> +/**
> + * iommu_preserve_domain() - Preserve an IOMMU domain across live update
> + * @domain: Domain to preserve
> + * @ser: Pointer to receive the virtual serialized domain state handle
> + *
> + * Return: 0 on success, or negative error code.
> + */
> +int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_doma=
in_ser **ser)

[ ... ]

> +/**
> + * iommu_unpreserve_domain() - Unpreserve a preserved IOMMU domain
> + * @domain: Domain to unpreserve
> + */
> +void iommu_unpreserve_domain(struct iommu_domain *domain)

[Severity: Low]
Should the kernel-doc for these new exported APIs document their caller
contracts?

Both functions may sleep (taking flb_obj->lock and, in
iommu_preserve_domain(), allocating KHO blocks) and require an active
outgoing IOMMU FLB registered via iommu_liveupdate_register_flb().

Because pt->ops->preserve() requires the page table not to be updated during
or after preservation, callers must synchronize against concurrent map/unmap
and unpreserve the domain before iommu_domain_free().

The *ser handle returned by iommu_preserve_domain() also points into KHO
block-set memory owned by the outgoing FLB, so callers must not free it and
may only use it until unpreserve or FLB teardown.

[ ... ]

> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a365..77f78c88c627f 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -14,6 +14,7 @@
>  #include <linux/err.h>
>  #include <linux/of.h>
>  #include <linux/iova_bitmap.h>
> +#include <linux/kho/abi/iommu.h>
>  #include <uapi/linux/iommufd.h>

[Severity: Low]
Can this unconditional include be replaced with a forward declaration of
struct iommu_domain_ser?

struct iommu_domain only adds a pointer under CONFIG_IOMMU_LIVEUPDATE, so
including linux/kho/abi/iommu.h pulls KHO ABI headers into every user of
linux/iommu.h even when live update is disabled.  Callers needing the full
definition already get it via include/linux/iommu-liveupdate.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011648.1324=
877-1-skhawaja@google.com?part=3D5
