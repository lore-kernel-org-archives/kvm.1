Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669846;
	b=N3J7a9qFPeTmoEw8nkxGvETj6bI1wLxm8/NXmsmEwr9bLM6QBU39+EmXBM/vn8wioGWk
	 1pl0YCids066CgYVxbx/m7myh283C+sN0gZgI1BkEr6512TG0pPX/2nRPuogTc14VqMtK
	 g+E0u7hrC52WbcmVRhIvzt1EZsZlEzG5v8UtljRpRKQZLzF04FrDj0o8XgfaiGgtLVRdl
	 oNumie3SJbT3UyI1Bd/EZbKWF93nZUYTIpUkSv/71ZLl+NPwexEllhMYQOQD3QzIEROSV
	 4rM2eMCkMEB95nDlCYcSpFrpAaYJTSMcydqLvIAelGRjqBx3/ECu31/w2M+jQsuGQ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
	b=Ghui0eticge5rTM3SXeUHIw3G9+J3cVf9GJff9xFB4RGzk4TZ+boSZurUUXTmFDuIYRq
	 oelCVDNaf5qksOeSMN1qqCfPdMMEJBWMn6nAMVAbssoTOZweAc18Kj9bP499McMgLmUR1
	 yIh6zcJlHADycibLJDrdYDsa6t2KcAUFvP5CSpe78vReTXwaPibpjh+637F68FC+tlIQ4
	 xnoZxCUUa0s72RJs3Tpb4xq+dbSjIW9QyGRbNcMIzQoIOe6WMm6UXxec484Wt734mqNT8
	 o4IA/hZHK4bvEiLYVtjrujhBL9R2hHRTUWuAmPQjjgbli9t+FQPKts88xKj4cTwbuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=Azpgxtpp;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E91606A684
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 22:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E91606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=Azpgxtpp
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5623b93f4bdso38441001cf.1
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 14:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798669845; x=1799274645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=Azpgxtppk7vgsKbzGjd5aAqbZblbh2MtoRZyoYCYMV3XgRCPKA/14B+eOXmlL4v16h
         H/Q3GgbeEMgl9F1zl+WSwrUzZltvLHfJhmZVLk/yYlyUxz3fTvSZTKTl+U0bySkHRZh4
         tqPvgdchKnYsiXvwCdit3XhEaZp+5OcwR9q/sb/6Hl9+8L/r7wpxk7GmDRnpW/XhqQPn
         U3/5A8QGvjoqqoYF9gLg6EorW5yWzNrSCfxA96gBD+7fzVIpJsV14e5QrR7SxV9YYAlU
         8penym3uT0lviU8tBCxMKdwmY1/bow/1Fw4GWBRMq05ncVLQ0uAYVSOcaTrIFK2NsMOT
         /feg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669845; x=1799274645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=nq7FOSsAQH9NDl3dqv4IAydxPZHKflcCXaCdJFwR8+H+qwM+U3E+SxfUmq6wYmnxn4
         eFlpUpyoEWQE3UoiLgY9ulO7cKiKXkIp0AXJ0EnmODdW6m3/+T0876dnO0p5xQv1Qm2b
         HCv1H41fohJozIMLMixakjuK2EelIiXQbD0Qm8SUtfgDx5EhSnB5GyUWyrEeAanJay94
         nSM48ZL6dBaXavs7HHCnqj8vK0/lnwXLIlGjjNuDR3Ii7tAASeBPiR46FA3OuC03i3qq
         wwZc2KWrHvbyzPfV8bYS2vxpWv88vCwvxIw39NcCx0wIUhybPJqQHRio27x6mgZlVH5+
         CSdg==
X-Forwarded-Encrypted: i=1; AL+hErGIgHisScbUjQR9Yz2dQ2Bsmo9myExhos548e5G8IEATnUeghcHpB+WyTa0XUUClMiMO8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoFKVgCV4zzQdpIMsp62KvVC2EO3BCjGJYXugHNjLvpFkKyAj9
	4+z9kufxKo7U40s+TxmT2zn1Q25L1EBKqwW/+529mgI3uaIeiHh1CfuH7Hlw3rBddS0=
X-Gm-Gg: AZFdTZdas4mfxPUstmZx2MVx1gfUgpjGqSTgymjJKcLZfnLdR6H/rEC1NFCIbv5ZrsT
	5TgJaY0eHELNrUWm0YYnKwVUsXrCF02c4QTYFfeciF2dzDpO2k/Dtzdu2fzkqZeq6VGbOCOqDAx
	MiRuTDCKtNraBskbMNneS0Nd0HsZykvReA+Qw4qUD0OHfJIBGosL2XBZTjKy37G3eqX74gWX7JB
	XKEhT5B4CToehpXyw+Dxg2MuFWTPilSEirw2pLmf96YErtj7r/gXlnFrZC+OGeIpD7SBsHYvlM4
	yUnEr+8+HsiHeXpShHvZt7j4e4kYT194Po1n9zXgXJUgaxIczzWKCQEuuVOCnSKACjeQLjC2Y4/
	Re5iCrRepmr8KQOAUA/uvpjadeOeJdRvId8mcQSd4fZ4XNzc6GwSqrtEz/lEWSv13VxORgBCcnP
	wXdVPn0OVnhnau31DcBTKvEN0KQXTLP/fARbDjyNk3cdaQFxShNThRgXmKqsiXIekZ+aAix3eXP
	s68Lq4aPB++1WOqgmOv8YVP03HxtnjEhoH5/RhHv488NKNjdk0NJIWf2579zdP2/Gdf9Pt9YH/3
	0gF5RVA3YFe0eU9wyCPA0LAEiXswLhhiVRDyc5zEgbfJ+dMQfBs7uuMyTSZoGzM1pDymjNHhIWO
	brPafjint/FK2W/B6TUMNmQ3fcMTC1x18+F97D2Od3vf0UyEI9L8UUXujLMQEuZR98nfX16VMIw
	==
X-Received: by 2002:ac8:5fd4:0:b0:55d:31ac:d86f with SMTP id d75a77b69052e-5608c943a13mr412978121cf.13.1798669844770;
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
Received: from MBP-Krishna-Iyer.civet-hops.ts.net (bras-vprn-ssvlon3939w-lp130-32-67-71-96-89.dsl.bell.ca. [67.71.96.89])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm274904391cf.23.2026.12.30.14.30.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
From: Krishna Iyer <kiyer@crusoe.ai>
To: jgg@ziepe.ca
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	Robin Murphy <robin.murphy@arm.com>,
	Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com,
	Mostafa Saleh <smostafa@google.com>,
	sjpark@crusoe.ai,
	yshi@crusoe.ai,
	schakrawar@crusoe.ai
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient contiguous range queries
Date: Wed, 30 Dec 2026 14:30:40 -0800
Message-ID: <20261230223040.13932-1-kiyer@crusoe.ai>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>
References: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com> <20261208194411.GZ1074888@ziepe.ca>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> Guanghui, I forget your motivation, does Fred's approach help you too?

Not Guanghui, but we hit this in production, so here is our data.

We run GPU VMs (8x H200) under cloud-hypervisor with a legacy VFIO
type1 container. Guest RAM is ~1.9 TiB of 1G hugetlb, and each GPU's
256 GiB BAR2 is DMA mapped too. On VM teardown vfio_unmap_unpin()
walks all of it in PAGE_SIZE steps with iommu_iova_to_phys(), i.e.
262144 translations per 1G IOPTE.

I backported patches 01 and 24 to our 6.17-based kernel and timed each
vfio_unmap_unpin() call with function_graph, 4 teardown tests on each
kernel, same host and VM, Intel VT-d:

  mapping                    size        before    after
  guest RAM, node 0          977 GiB     35.4s     18.7s
  guest RAM, node 1          980 GiB     35.3s     18.7s
  GPU BAR2 (x8, each)        256 GiB     4.74s     0.34s
  total, all 95 calls                    108.9s    40.2s

With patches 01 and 24 applied, the time spent in vfio_unmap_unpin()
drops by 63% (108.9s -> 40.2s) per VM teardown.

The BARs have nothing to unpin, so they show the translation cost on
its own. What's left on the RAM side is 6.17 still unpinning one page
at a time in vfio_unpin_pages_remote(); Li Zhe's v6.18 series fixes
that part.

6.17 doesn't have generic_pt for VT-d, so for testing I added an
iova_to_phys_length op to intel-iommu that returns the size of the PTE
it finds. Patch 05 is not tested here.

On Fred's series: as posted it only covers iommufd, and we (like other
VMMs on the legacy container) go through type1. Whichever API you pick,
type1's vfio_unmap_unpin() needs converting too, and I'm happy to write
and test that.

For patches 01 and 24, backported to 6.17 and tested on VT-d:

Tested-by: Krishna Iyer <kiyer@crusoe.ai>

Thanks,
Krishna
