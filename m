Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649280;
	b=2w7E+MtnSs4cJ5pJvIYEBolQFNYOrNqo9oxS2YZuO7UaooFZMLpN+SavQ3Xps5t7hy0d
	 s2HeFi/hifScF7Si+1IWqzKMPtYqFwkJu3PZxc9wBIwzKBdEbpH21TW53y+zmRCud4L7V
	 ClNYqjF1a4UuRTlTwwQ1U5Gg2vk+nqxaUiR4MVnKfRaunfxu5tesVLJYIf3BWe7B4r9nn
	 lYMrtNSPnBuA+EltJxzEfnc5fHDdXPBfMAf4/1S/A+jvDjmXAyZZ/rckAFiXRfR42xRt5
	 e4CFc0awNKAWmVQuS2nYI6WxLX15vJpQLbslz4YBhxJrS0V1exKsi9V2fh2wuJmWpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649280;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kBvlhAqdlUCll0k+LTiP2qfCmPPSqzCjLEUud9+2NDk=;
	b=MaskL4ih+gLKV0dB6KYdk4jk+hzninJWZipwb2lQWWlHG91Axd3d1BtfGEhwu4jCWu+N
	 ULWyJO3UcIT2Ds09wyp+iJtoisXMzJ0VsAF5zrOKPwZmZPqUa36hbrgSxdnHCu+Wh4loD
	 eBfYaAKTfWXrubyFHjJhPdi/xbTeRQhCgYdjxCDwWiRr4BZesVQn+ZJZxtnQ0/gWP5L7A
	 NUUNezi01Js8vHsbJ7Td7kuxKvOkZCHOrkGZBZvKRpEVhjhYpFazkNnTnqchXc4a8NggM
	 MAwadKb9zz6naQW+TFIdzVr8PirqYd2qFV8+CW6MEEHmZbwfW8yKnDRwT1YDSxzMVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HHNMbXtk;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2EF606A335;
	Mon,  7 Dec 2026 13:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2EF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HHNMbXtk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796649272;
	bh=ip7moL2X7SmIFsi3RP20glN6jCt0XqwcmkPgGs9AiU4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=HHNMbXtkOQGM93CNoLAs7IOqiK3ul8oVlDNHZ8xk0cQ4KUTn89/SHWpPvVB9NBKxG
	 cBsMwtRFR7hdO/fb5mJ7n/v/XuqN/X5D8lc6LE1QzeabV7g2x7nAVqY85QSVVSMZfw
	 30/nuNl79/aEQ5boQipCgHkQ3StaK0JpleZElWSDWZ1N3yJCTqxWhw4d1S1247SF0v
	 RCVKYICVt2A6N+rXvYSDjtx14jFmh+2XvqPIhBXON1QCctTfyOxE90zkRDdI/Rd3XK
	 cfw9qTxxztxSY2QxP6ytKcrjwezKoIBEGoT3ylwpxi1B9qiPDnpVxTjBKLlzjv/hQS
	 M8m6wUOC+hqSg==
Received: from fedora-25.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 03AF817E03F1;
	Mon, 07 Dec 2026 14:14:30 +0100 (CET)
Date: Mon, 7 Dec 2026 14:14:23 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 dri-devel@lists.freedesktop.org, dwmw2@infradead.org,
 iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org, kevin.tian@intel.com,
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, liviu.dudau@arm.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, robin.murphy@arm.com,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 27/33] drm/panfrost: switch to iova_to_phys_length
Message-ID: <20261207141423.44f98a0e@fedora-25.home>
In-Reply-To: <20261207115651.989223-28-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
	<20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
	<20261207115651.989223-28-guanghuifeng@linux.alibaba.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 19:56:45 +0800
Guanghui Feng <guanghuifeng@linux.alibaba.com> wrote:

> Migrate panfrost_mmu to use ops->iova_to_phys_length(ops, iova, iova,
> NULL) instead of the deprecated ops->iova_to_phys. Only the translation
> is needed to check whether a heap BO still has a page mapped, so pass
> NULL as mapped_length to skip the length accumulation.
> 
> The failure indication changed from a zero return to PHYS_ADDR_MAX, the
> condition is updated accordingly.
> 
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

One formatting nit below.

> ---
>  drivers/gpu/drm/panfrost/panfrost_mmu.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_mmu.c b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> index faa62643caf1..ce159ee3ef75 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_mmu.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> @@ -519,7 +519,9 @@ void panfrost_mmu_unmap(struct panfrost_gem_mapping *mapping)
>  
>  		if (bo->is_heap)
>  			pgcount = 1;
> -		if (!bo->is_heap || ops->iova_to_phys(ops, iova)) {
> +		if (!bo->is_heap ||
> +		    ops->iova_to_phys_length(ops, iova, iova,
> +					     NULL) != PHYS_ADDR_MAX) {

This fits in the 100-char-per-line limit, so let's not wrap it unnecessarily.

		    ops->iova_to_phys_length(ops, iova, iova, NULL) != PHYS_ADDR_MAX) {

>  			unmapped_page = ops->unmap_pages(ops, iova, pgsize, pgcount, NULL);
>  			WARN_ON(unmapped_page != pgsize * pgcount);
>  		}

