Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829899;
	b=ijj1EhLKBNZDxIxYvKvjvbtTY+kl7byY7UU1pBlhS/id8yu8k9YH+4bfle2XpSD+jGk3
	 tZAs7aoptoWQvJJqad9g1HoQpNJkJWL+RX2j8X56HxXKGkhUKiFzq0mJ/G/e/3l2uN/Bu
	 /0QgCEHvb7CfvrpR9Pdr3ugc7YDgoY2p661g31UXw3QOMUvYIf5RxXIgv+GBHpyAX2Msr
	 +Ffj1vGB0ClheN+u+4RjO/9EfeSGPTDFu/N31NRo2VIpxM5rdE+kf/lt5TkB21eoYtsb1
	 AzvyDDTeOXbQpEJ+S+TgLLilbIcdllriS6zLvSmRNpkTdO5f81d0sBCXqK6878vNfXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
	b=UtfOSDiNTpP6WQIYtT3iOTuAj9lw3Liczrl4NRWMynbtEaYIbA6VK/WyK8GJYpL0fZGF
	 j54nwt+ojR20BlJ3EAcbBntyFDvv8m1WBqblm59ZSsS14suAEgf56gS5iXBWLtoB+pbDE
	 C8iAqYq/P3C0Zg/U1HYO04Vsg4vW5szDLDRI9DdWXt8XOEb3iWVOcwMvtXEBd/Tm7T2Rw
	 z8ufXdh3YM6cckNHPOERbJfSwmmd2v5XxgNBsUK3pWiyWhrRlIHzax8zzVQMktFr1UFTy
	 DafcoOQcYP3jR3PlBTLVXHy0vbLmV0J7d7JKBQmE36Vb31Oj+rpP2PTKyGJuCm4Rimw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d36FMA4C;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFA6606A692
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFA6606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d36FMA4C
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9495f083657so121747285a.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796829898; x=1797434698; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=d36FMA4CYx6vPiFHgtjYPXZgYtb8C2UMPvJnS2l1zI15A8JqHb1OJvRKaebEKP8mm/
         A2+psixNaetvxiHd0a5PIqNA64LZNH0cwjr2Avep3Q+M9XW+5oi6T+Rfw+ZaRJlh+CXK
         L/cmj6UwjvjdYcDl0oCJvuUqUtfxeIAXutCEX6VxVFgESPE1EbXKh7nRPVQJnSlV+ezR
         V9eljM7Q1pjQ3U4G3nW0W8GNkxj/FZbFk+E6b6UuwV76siApRjFZk6a9qhnpAhnnAFat
         fvbh+uxhte2ZwGlBK4layEzvFJjJ24UW5+JYnFYzGF5vjddJ7tjFdf2rAEm0BhXrlp31
         QHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829898; x=1797434698;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=q2JKDi59Sgg9NDYNlpzPFffYbE+44bL75evxTKZ99qBkaAIL9VOAYUJPFAgLVjOaZn
         tukbD5Xw5bgNd3BzDUBk0DAKvAZgKXU4CUG2i9IKwjlkf7VAhtwaDO/LwkZWEvobjWs6
         GrPp7zxjPrmclq38WVeJYMjVspj1MCrp4IT6vQtWsno1dA4rnGphhC/IWyTvzHkHTBss
         FdHt/YE/FRQhZ8tDslvhakWnhYrIf5qh8wkTymcZdVPAWddYkK4Up1js3+hFVPbA4JYR
         P2GRWDUeZzDVRflAPMck9Q++CGbC1ZZf/BbQIQ5X4Qac0dh1TjTrr1b6+o1EDzSqPCbH
         Jjig==
X-Forwarded-Encrypted: i=1; AL+hErEaNAfuQJI1A+pPN1Uh9teQid2jod0ozjoL/y/WewStcOHFtm129h3X5gqNkOws144cjw8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OtwWulvnWM6ZYQ7Cj8lYW245w3Zy1xSfb6EIlN6C5nkNKYi1O
	8J2vgHiKeFgMucXRUuMxvHePYLyKt/9mXriINNMaU4y+RoSt1aM4Whd9rzExvAJGog0=
X-Gm-Gg: AZFdTZcAtsJQXnkd7ISOPntJnIJIP5HsxXd5PbrImPJNy8yzoHfBmBz97AURHreHwJ2
	tCMGHZcxNCbnH5e49a9istgrW+cHZ6+0Lw/n9yVWxQLKkA1x3Q1ju4eBvEJKWJHsqunih2Sk/Dj
	O5y7LcTmouXWwlS0ls7O8rw4TywpTfnahzvi8YNTKTPdrHMHn2DgwKjyVB1Ivk/hlM/GAjclhdz
	b27v1wYNPKxeHntc3boM2sWFKArob5hhNDOU+7NZzyz3yfh0mUHo9OFNzybtiUMvp2YfDE7Gtpb
	AJFDLEQ3zrSJaZPuMI9RcdRsKn/Wvkteh5H3AsOA0tHUsjmTJ4V5hp9SioizMl/8+KOs/IM/31M
	amLHGVEdQiDV/s22sDuphol90ZAHmOfk7Fi1QLZwkZwGp3rC4cwUQQAJk5+UoB5xPNpF9K1uL5g
	44+32JfKojmrG7fgTvYCObY0xs4rFX/AKiuiM5lqQUaDiiSfjcE1XTN7w+C5Mv+z/dzTBO9j+kr
	51oo/QohrOqqG4O3cewf4BK3qvHJUECwrhMZbJwpB8cvAhUBIZVJs7Au9MDVZ7vtUGRS+ytfZ8R
	MViVCdGjTHPs00mKl86qYnKJsCKHAJHAbUuSx8XzZdWM/fWLH4XXZxFq4lc6Lwk3x+R43A55/Bj
	siz5XwkTD
X-Received: by 2002:a05:620a:29cf:b0:94a:889:5a33 with SMTP id af79cd13be357-94ac2d3e5a0mr563016385a.30.1796829898111;
        Wed, 09 Dec 2026 07:24:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm200873285a.40.2026.12.09.07.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJXN-00000007B3C-02dA;
	Wed, 09 Dec 2026 11:24:57 -0400
Date: Wed, 9 Dec 2026 11:24:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jacob Pan <jacob.pan@linux.microsoft.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152456.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
 <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
 <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 05:49:14AM +0000, Tian, Kevin wrote:
> > I think mshv/pkvm use case of viommu may present a subtle exception
> > here.
> > 
> > In case of attaching device to a VM with hypervisor owned S2, it is mshv
> > or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> > mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> > viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> > the iommu_dev is synthetic, does not represent a physical slice of the
> > hw iommu.
> > 
> > I think this restriction "device->iommu_dev == viommu->iommu_dev" still
> > works for mshv but just wanted to see if there are things I missed.
> 
> yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
> a valid iommu_dev pointer may be helpful in other cases, but no concrete
> example now...

There is HW where mshv cannot hide the per-iommu differences. Unless
you fully give up on guest command queue.

So you need *some* way to create viommu objects linked to specific HW
resources that encompass specific sets of struct devices.

And userspace has to discover this so it can create the right
groupings.

You are probably right that a fake iommu driver per grouping is the
right way forward for a future mshv.

TSM has the same general issue, but it should be able to use the
physical iommu as guidance for the grouping, and userspace already has
visibility into this.

Jason
