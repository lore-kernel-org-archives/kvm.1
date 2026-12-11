Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006110;
	b=X0zlXDJ/0cIhBeqvtcUUhnF1herbD4LrNnWJdF5ReBqJIvrx4yBMHC61bv3vTXfCKSXI
	 YA0pMG7rjER9WB7ZeKJhEGzS2TV5/ScFNdhOXxInDD6gby6HxvkMNfYET36gNwVXKK2hD
	 EyZ4mT0N73+2WghVsrntcnYHKctLL7lIILwRjWHuwXfjPnqICaJR3GvRSeUFr5wLZXW4j
	 4WigHF5yYy5rXA/90r0lHCvhYcPs6akgplY/M4ZFT8nrRm/1p0Fxgh2uaxstmrTBcBVaE
	 szbuQYde+Hgr/xdp8jKmsyeZyytgJUjJwMcfWpqLF6OdWcjFqVRWbjeTKxuFcANiCxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
	b=2qhXPLW+dkwCZ53gZMVnR6MMdOpM/DdRc4nkuhygTCrGcUe5lhv7/cNrvbB4GhIXrjBb
	 5y01DcB6b4g5NY4lpGAKApnRMifybgvjlfS7Wt28QQDjgawrZPQKyqfBU541Xe1uGT7d5
	 sGe3t0w4ZXJ0F6IdFgLvRZOOVmXuA2gJW4yug8HjZuHt3nhpALKCF3hoBgC+ZlayvI2V8
	 3f1h9aRvowbhD4XU6PZYyfyP2DlmqO74uEb/SeRVffD/B9zexjkI9YW/hmhVoBxBW5Wjf
	 x3jJIUsIPRXA1EgoyPbGKHGl9wh5VcC9mZ+E2Zxidv3RGJp/a6iMFWL0ttT29THOr9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7UFRbCe;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9D1606A327
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g7UFRbCe
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso3025e9.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797006108; x=1797610908; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=g7UFRbCev/8OYCLkYYD7eiPEWR+lEkeRx6329CTWtmmnznMkisVqDiJm+ZNTl1cJF9
         xnBpWLdRSjDTFRLELlKGYecW/3B9JxLa+P431vAj+kKN/jmAoHanYqzI897Z9/LDKeuc
         Vk/h+uXOrogcHdIEEEW+9pxLm/7HjX3lN9+3toVrpPkje9xNa4QBZVLyu5Xcq91C78ZD
         nD1TypIXItSRsgMo+nWBoSfXc6CEfQDyX0dHzdPJkT2HZGfvgsMHEQ1Eqsu1sM+K4xAA
         Hs1M6WuIU2Hdj3pes3XUlxmuHjY6qPpfgTT9X1LIHREOu5EMEuz3+FttIw3lMfNmPxxv
         laVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006108; x=1797610908;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=Q5QfFAL97Htn3bqR0UUCrZSqZdDrG/EGkl9IAnEGYpPy3pNMt+djCxam+HAOrbNyqP
         5oZX8mkpJsjTnK0+46FqdYOJcXIhtZgrGh35LJ2ogqI39QsMw3wF/jKgv4e5Ga58wnWC
         3mJU9PUtq+mfNJW6/lKC2eLDfThqUpnOh1t3Z6ccPLsXVBK0nUWQU1mZubodFfz1YzA+
         lReqJK6HzfV5PbB2Vm5cT/QEa4EoALLNyRq5zgintmx//FdNZPJEvbwPIkenznSDNsze
         LqT9nSFBrdAR10MPgMKOpwCENZIeboST7WbeD5GLtglwiKhPu111ahqi1WGlfF4LkBLJ
         il8g==
X-Forwarded-Encrypted: i=1; AL+hErE+wfR+WFdhjeJZNX2x4FmkK6PmU4vb183wgSZ0aIxdhu8u4WRqa3kbVVqk0OEhGJIngVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WirJj84035g+HX2kLKtyooXFHAYr95frq8zxF4X/bth5Opif0
	atX2Ar9oDzeBSjWQLec/UtQgOtYJbubCbzvC7cL6yqVhbQSDRcKgCCJjGm97BOC+xA==
X-Gm-Gg: AZFdTZc1w5Rp8Ye7kfF//teMEuEQJQhPx6oN/ME+uGO5NIyKiB8TcFORZWdsn2L2aFm
	Yy33SQAqciB0+Ai08wRfzx9CZY0VD9X/LxgPO9k8hiihChJElYQb12hT5QRJLjr0fz0ME3cXi7N
	UmN7R1W9QFijqjKoL9eBbu+Pwjg+bQeNrpylq/bzJ1s1VznnURYb+wjDe0Gb4y7i0IeuU4NyE8M
	wutlMMzCXtNBjXMaRe5u/23vmJ2bnCpcFBzw7+7phkmub6BMNdGygyUmlw/9gldqweFdhQbfPHp
	xx6H4WVJH+zodnRbfrNty7ldKW4MxyCHzgWz0oDqcYA1mo4BeG2pOlki9MQ3/joTIOcitFKuTxn
	pGf14AfJFIx18bKopK7V/QtrO7n1b1hL5kpfKjRBdkcJ0SMCKORnLQ+FQQFp8skhIefE6UrJR0D
	PMCSaz0hzJeXrN6Q8Xkpt6BVwKoTvLufgeHCTKr3XGV11cLXxD7LkGgXv4C+jjhcWPPrYaXNsLd
	37NRVDeBboqhuYnnY4E1vLIV/9wIDjYHTK1h2UxIWgAbMFL+mMx9H69ioKl7kf3MBRD9ERzGPvS
	cQGryEBpfEncMmpbgIy2zz6/Y6mmXrGu2dE7A6BkN9qY1bbjDFlSoaU2AOdg6TXZLBl/IVavEUw
	12VyVF9mahOS4Srgv
X-Received: by 2002:a05:600c:4012:b0:4bb:eafe:2c7b with SMTP id 5b1f17b1804b1-4bc2e1d32ccmr175725e9.33.1797006107750;
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bd69c2sm31178475e9.1.2026.12.11.08.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Date: Fri, 11 Dec 2026 16:21:42 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <axwjFu_nRV1CAh5K@google.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
 <20261208194411.GZ1074888@ziepe.ca>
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
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:
> 
> > There's a further idea I had in mind but didn't mention, but chatting with
> > Mostafa earlier apparently he's been thinking about too, is that for
> > iommu_dma_unmap() and probably various other "do the thing for every PA we
> > want to unmap" cases we'd rather not have an extra walk at all, if only we
> > could give this same "walk" callback to iommu_unmap() itself, to call for
> > each PTE as it's removed. Plus that starts to look quite attractive for all
> > those partial-unmap-failure handling cases to be able to inherently know
> > that they have definitely done the thing for whatever was unmapped, and not
> > done it for what wasn't...
> 
> So Fred was working on this:
> 
> https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    
> 
> Should we try and focus on that instead?

Yes, that is very similar to what I was thinking of as I replied to
thread.
I think that would be the more suitable direction here also, the main
benefit of iommu_iova_to_phys_length() is that it can distinguish
phys 0 from a failure, but not sure if worth it.


Thanks,
Mostafa

> 
> Guanghui, I forget your motivation, does Fred's approach help you too?
> 
> I think the API design here is a useful one to offer from the core
> 
> +extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
> +					     dma_addr_t iova,
> +					     dma_addr_t last_iova,
> +					     size_t *mapped_length);
> 
> But with Fred's version you wouldn't need this.
> 
> The upside here compared to Fred's series is that it is much easier to
> retrofit iommu_iova_to_phys_length() into older drivers and to provide a
> helper that uses existing drivers.
> 
> Jason
