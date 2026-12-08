Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688091;
	b=AE8X/KTxFecc3sMuZ89BODqOp2HgTlo7Aa2QXzd6K8gEybw5js0GUwQEjFkQ92dYBd/a
	 58M1ozU5wWxHEQ8WgQrHDBYf+3LuRCwoUPIeikGvL/SDJvSIwOrpIPOflQ1yxR3HFLBZ0
	 u6dz1wAwy5sAT5CsBp61BsE6lumV2FiOgS2o3+WWFHaWdpsha7GdGUQiAm35NO0JT9u3R
	 9o2JXQU3UZDd/IiZdLPLZAsxiL/OhNx2npJq75H5fAfgmEzwiinlTBPu1o0Pzv69kQE4R
	 I/f+Bv9cTW6isjMkycFF6dx9ItgOEVvTSIGE/K9g0yF+JO9j4j5pbE/G0usBL8ogteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
	b=FvxnSe4aCcGLW5KDXFdwoX+50D1su9fgxRIbfI4lqeEg3o1K3JVhxZIBrD5UgrvGThoQ
	 oIdb23xkgMuq3gofD6rX0wLRGaA0kLknv4ekLfJb2OR7qQ30ZUUikks74Hlz/LsqMzo+v
	 I73a/jMnD7rEh+SXxtJ4+y54BUwrrfLQGCzCFVazdSuIjtUjf9rrhrdUwKlj8TclnaqIv
	 FkVWVcGitkxWPpCL9ro2BPe1CXLhc7dRcLrIS2vNpOrp6mMSR3J18tfcqDgrc64L2Trr3
	 t3B/EoSmErpOWNmdIn3aN+iNq3SY1K+P8er4czX9KAdRRqZrm3uBhnkGjoVabLPiUwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hbfNRZHy;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E680606A330
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 00:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E680606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hbfNRZHy
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53664b4860bso42257631cf.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 16:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796688090; x=1797292890; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=hbfNRZHynBR6oeCmUA3QGeH6xC0n4MpBQaFsKVxNvdaulkoYZaYqTYdI4txWpQfdmP
         3zhVOAiD3EFGrYzx5RMTbc3OHbNtypRQZth85w/CpaLK18MY+XC5zdv/F4mIlsrs19EG
         bMIJolRN0zIX/aH6ov3XkR/o705R4tFwz+R1/3el8ZkZURhsgupakl4jLg6lEDGpxhOi
         X07a/Af/OHqQ6fGp8lNy5XorF8Yf10Q4X/IYkeABVQ6ZPQSxo2Esd2bB/MSJcz6jvrjc
         BJdJJlrcSs2FNQrVctUFScyBG/5wCEk7LFR1caZYqjjRNq0Sf6utBWKTjqbFsUZRMrsB
         E7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688090; x=1797292890;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=PNADeaJ8Z7T9cd+kZfDzT4MblG3YiKrPJMe3CnnEla1yPRK2ZmeB9wVsYwr28hpgBg
         dzLkUn6nYVlkYfW032VQ4a2hgX3gLT53VIWw8I/6VqUA3bAhkrOIwHve9J5uiVBl6nUj
         V/U8kVLf5HTgb6/mzO8bgK+pzLMnMZqWz/0nWFdrna/LzfniVyIY4oVeyPQ46yyQAdkK
         ZoB9PwrIqkMthEaRRQ/Rd8+nH52X9QjiW4oGz+Fh75Sgr/gShRnXqsv1ow3SjNZ/eHNU
         q51m+/8y+DguH+ZWsLqxd8xzU5k/YcB+yIbixRh7HL+B9UMm8qLrYzWyCF8jqBXrFvhy
         8vRw==
X-Forwarded-Encrypted: i=1; AL+hErE1oLo3ZK9I05YlUcdFwLrE2a10cicGPzWaKuciHTZffmYWotBD+XN2s4Dx/aq5B63DDKM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gb9GEBpLPX6uhMzigV/8clPjXUniim8lQqzXDmwhL4oIH8fdB
	Z+yT9EsaWmr7ZwCIaTF3hCE1E+yyOc337GeSjfmVyan10xsV0HRaamDNJ+bHAUD+36o=
X-Gm-Gg: AZFdTZeFZSMv8W00LkbkJkrQiQTWFyEC7iAZLRUkEvQ8c1BO3E4nMTVEzh87tWEMcs7
	57p8luXdHVA/DCN5mo5hK1apMd0/NvQhN6kSEFdZt5kPh+l7xCRcQEVj4yZt1sW3eLCmisjcT9n
	xY4dorMhX6H+K3akNaZmNlj/CZI3PBg9m0GtEWs4tblf5ka023f+ilhdZPz7n07tj2hwRIG0S5r
	yz0o1ffz4dugzCSR2sQS+uW9qMus1pZ9IAzIr09KbDZTcVVsb3eOksOJD8FUw6QRZINqveR58mp
	j6QAe4mmdHAVwhzFHuRr6Hziwrq4s7V6crnUPr8o+C6JvcnbvDZq5Qq6ofQ/1iImCxbuSKOJpAq
	OTF3MTAQXqMcjocJzzK8e1LGfCtvOL1ZyvnwoL71KOtsT1BvdMcBQaOG0O8eLRBmKGT+DCxMcCO
	BDYI4scVTlpXkKkoywIH69QSDacS9S2ZVwxbhEFr4LchbxmmD5pDwH2aBuus7GYnr9Er40Rnlzt
	+dIS+Za6ck/K6/47U/FMQWydB5L49ZN/CCXXu5Zh5GvEfcTrjBI7TRqamgvBqmRXNcHzkRosYTn
	uO0YMMN897bdLgS+OnkDCY1YdonBSWl5wVZ/jYf2rc5rkEVGIUQek3vO4vXYkt/p/xq67nFZMdl
	u8SLKzrji
X-Received: by 2002:a05:622a:a19:b0:55d:846f:ca79 with SMTP id d75a77b69052e-55e38d73324mr190205291cf.55.1796688089859;
        Mon, 07 Dec 2026 16:01:29 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b6264sm101372636d6.43.2026.12.07.16.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:01:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaie7-00000001Zcv-3Q8H;
	Mon, 07 Dec 2026 20:01:27 -0400
Date: Mon, 7 Dec 2026 20:01:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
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
Message-ID: <20261208000127.GQ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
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
In-Reply-To: <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>

On Mon, Dec 07, 2026 at 06:27:52PM +0000, Robin Murphy wrote:
> On 07/12/2026 11:56 am, Guanghui Feng wrote:
> > This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
> > that returns both the physical address and the length of the maximal
> > physically contiguous mapping starting at a given IOVA, bounded by a
> > caller-supplied endpoint. This allows VFIO and iommufd to efficiently
> > traverse large IOVA ranges by actual mapping granularity instead of
> > fixed PAGE_SIZE steps.
> > 
> > The core IOMMU layer accumulates across entries for drivers that only
> > report single-entry lengths, so callers always get the maximal
> > contiguous range from a single call.
> 
> I can't say I'm much of a fan of churning all the drivers with a fiddly
> interface which only helps one very specific usage, which most of those
> drivers will never do anyway...

IIRC the DMA API had one of these loops too, so I think is it more
broad that just vfio.

> We already have the pgtable_walk interface in io-pgtable, so why not just
> generalise that up to the IOMMU API level, and have VFIO accumulate physical
> ranges with its own callback?

I wanted to do this additionally.

> reducing the number of IOMMU API calls, then surely having the ability to
> accumulate multiple physical ranges within a single walk call, without
> having to restart walking each time, and then make just one combined unmap
> at the end, is the ultimate?

It is, but it is more tricky since you have to journal the ranges and
then be able to restart your walk. Or maybe unmap can be done inside
the walk without disturbing it, or something.

Not sure how much benefit it brings, many vfio cases are large page
and just being able to read the large page alone is already a huge
optimization.

Even if we had a walker I'd still want to offer a better interface for
getting back the iova with a size since that seems to be a common ask
and is easy to use.

> obviously be trivial), so initially you'd only need to bother with the
> VFIO-relevant drivers, but I could see a complete conversion of all the
> other "embedded" drivers being of some potential benefit to iommu-dma too.

You see a use case there for walking?

That said, I'm also not keen on seeing all the drivers converted like
this. It is interesting to look at, and maybe fine, but we should
start out smaller by adding the new API and then implementing in on
top of the existing ops, and then optimizing it, possibly only in
iommupt..

Then if we add the walk op the call just becomes implemented that way.

Jason
