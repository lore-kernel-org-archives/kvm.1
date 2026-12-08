Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759054;
	b=wWqvXd06nhd/piwdGmTACzzGfdkugrAhQwbfMnhwc2+BW3vDZnYD/DPdlf6DycoKqQtb
	 l7Si7zH7uj2eFQNjFqkslrj6etndPdEYK3Q84PZK+SDlh6cr5wdwSI51bKaaRFggDDQ+r
	 OGgrKnWeWF6lm5jqt4IMawEPau8dQsTKbJO/TsYt92PjstlGynK0TXbIAGDR60fxuhepT
	 s18Te7W7K7Pt09I+NHlH6kXlvfWcEVR+W69zG80RHuXoGU1D4+R3GjeeZ6b43DRnEXstX
	 +8SoKDkImYdvic907M7RDwH9nIz78jqr+Y4tjfycPEUvo3/rTdnp357uf3pQN3lz3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
	b=FX3qlNbDpNDu6ldw2NIpOSQ0RWsJfQGf3vz9rUiceKtvQPv3/ox3AYHaGihmbQGp/Qp8
	 pe0M22CTb1aqb7fn7ukk5fCSxy/h4CgMzRxjj9DJbXk+vuDZxBZjEE2VwXsruKnHTjs/F
	 fkaKJEoorZP6RRTHUiFg1x7b+nGB0lZW4bPXfFJgYyWsDX1qR6M6gPLpBAhKE87vKuFym
	 TwI87Tx5/XXFPCXeuOJs8UHXOHdKmfhULwxnmfZohxKj1B7pGUhVW/PXeKwG82MmoL4Xh
	 ifeFeQlqXwFcE3lUJ5TamCVjzod02wMVoo+HcKX0MoURPSnOMqUixm7JUufSuPXtaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="itNFbdK/";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F49606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=itNFbdK/
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91e7fc8265aso2238156d6.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 11:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796759052; x=1797363852; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=itNFbdK/GGMW/v4uYJMXSa6yGF2VBcQFI63dI5BcsOl24nAaSbMdqZyQlyoH7ew1MP
         cNVV2wAm1WyCtpJJgC+0M4KSvgOAamuGQRESOg1o9EnJjD2ll7uLFX/m7E6Sv7DPdpC9
         1/p2yhzKFiZztGH12Rc0wKBFTxrE2Gf5mhug5O6qSkyCCV3xCCX/lCsukg6FNMLjWfWb
         zcYSThvAJN5wR9XNxYzNYO1a8XBAzNvyr5dk6jsQu4etbfk5ZZgPKJXGVlLrLM5C7e8M
         VfZq8KwSQVguqnhpK04u1da28ky4ekhu869XaBh/VDeD1ShqvqYoDybOlUB2kJEIS3Zk
         g+GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759052; x=1797363852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=zdd3eG8JdKbXxJYh3ztpFh5Gm7gh3XTsHQHlBYfgZUZQgWJ0n4hgH+lDQ5qX2YVV3j
         uYBo+5umgEmEOWFACkFlAAxHFSByqRjIfOtXWvHFHscN0WaKF9/+B89cLnDcsS2VQFF0
         iU1MC3RUJ8/s+FjuvRBXt5Qc53/kW2361ZsD5kXgd87wNRb38uA/DVJcTffzEKnh16J5
         U7rIWPn0dwzt3WwE+IBlDYeBQojs59NORtwUJL/wT3ette5cy5T5q8AcN+Xl/1MJ9q0x
         UHdjG/5G0B3inP3nAdCOGbxUQY53EegJKh8YiErkaXKFg7mDxX/wI8yikHqk3jHo2kbB
         bgsw==
X-Forwarded-Encrypted: i=1; AL+hErEp7S0BkgsYGMqagMcfz7riTbyhY0jtPwb+UVDn95IvGDPe/SVpEzPSvQ8YVY07PaRCGm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9UO0P4Hw4Y4iP8HUOqcv7XC8vpOB8SRnFHcYotD68HSLS4C+5
	a5ELx5Fdpklbs+6b+iuMCedNwfe34HPvS8qvIvVRKNTTMVZf+i2btGdUNLu2FrQTTvE=
X-Gm-Gg: AZFdTZc+5Cgg8d+o0RMc7vIARPzmtpLzSos+ix81q9uUous160oWft62fiLAF2VAx42
	0tItN1OpgvGIyRpkOiz7d6A5Kj4SzN8ibpcIcMjTX3Kp4YS5B+HdBRuZ7aTlIF+OfTbqUxISdP/
	4PGlKVoHnEeq9Lv8SpKXapfw13yFHuSBApHj4CAsXrsyx4rsmZMWuJdFbyl2Uk4H2H3G61t1drW
	wiK6/JHxeoD7k0ASMzNIaKH+7eXJbxVzLAna/Q9AeKLFs7oVmxKRLwNRsfSuG2TEeoD3DJfOa3v
	dRDBfctLmgbnNlgnYDdqw5x8krDgbgYystyM6L97nqu8C8UM9w0p6+g+pIz2SVX/Ewv3Sz8MHW/
	9qUeJ788HuD3PtKlkadI7zdEsR+g1wMipa42DeZiPhdcOpXeyAbf/Zn3dCmUuu0QA3maEj4sqDX
	CL21hU758anQWh9CDMLtFa89HPoIjc/uwgH723CU31quSGNErnxAadXocjQLZq2wseO83kOG19S
	ij3NY55r5vCts15b7Sv/q92mJ5R3LIl6arzzqoWKvTuEvB49BngZl11OH/YrxVkET3XjQQ1eG35
	QCVMFuV4CC0XuDU2iba0nAzVgutDdSYNiMHqUDE+w5YtOPl2NVjs2MDymXSJAM7h6dEz0LyZT9G
	8MdIz3aQX
X-Received: by 2002:a05:6214:3186:b0:921:d4c4:9e6b with SMTP id 6a1803df08f44-923c36e16d5mr2594936d6.58.1796759052561;
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm2269136d6.40.2026.12.08.11.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xb16h-00000004fJ2-1Kag;
	Tue, 08 Dec 2026 15:44:11 -0400
Date: Tue, 8 Dec 2026 15:44:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>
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
	xlpang@linux.alibaba.com, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208194411.GZ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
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
In-Reply-To: <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>

On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:

> There's a further idea I had in mind but didn't mention, but chatting with
> Mostafa earlier apparently he's been thinking about too, is that for
> iommu_dma_unmap() and probably various other "do the thing for every PA we
> want to unmap" cases we'd rather not have an extra walk at all, if only we
> could give this same "walk" callback to iommu_unmap() itself, to call for
> each PTE as it's removed. Plus that starts to look quite attractive for all
> those partial-unmap-failure handling cases to be able to inherently know
> that they have definitely done the thing for whatever was unmapped, and not
> done it for what wasn't...

So Fred was working on this:

https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    

Should we try and focus on that instead?

Guanghui, I forget your motivation, does Fred's approach help you too?

I think the API design here is a useful one to offer from the core

+extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
+					     dma_addr_t iova,
+					     dma_addr_t last_iova,
+					     size_t *mapped_length);

But with Fred's version you wouldn't need this.

The upside here compared to Fred's series is that it is much easier to
retrofit iommu_iova_to_phys_length() into older drivers and to provide a
helper that uses existing drivers.

Jason
