Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830096;
	b=UlCTwuWQWE01GOzIOrSC+XjEynD425dK2m9NtMwvwJrHH7oji+ZWBgzHXqgnrOf/JNXD
	 LICF+AJpMm44vvelQGjlDPnDNkcYzUqd2impjD7czK53yiw7Id+kDbwjrlmvDtpUf/fnl
	 AWuY+G5BBN0fcvOPpVH3V+CprtOZ1Izj0QYfsqczowDxLX6xpimz1ycDn65irPBOjJZgb
	 TuQinqzok5LsVNyaFbXCdYEYUAbRA58WV+d3Yw0AQzfOn/PuCsg3gMNdmLKjrz+MwUhsa
	 63/6gzvaPJqcuwUHzpse66ULkO3ZpclJUPQ7mdAIHfljkLOvDL5qKuuPICypfelEuCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
	b=sgwJysloW2SaO8L0TGd4GQ1RFTCJm3hIFjyWlVkiLkVZzzoD/SEwP7jKVkJkflG4jYIO
	 R4RmcFxk3OcrOtDoPjnlg+xL2UWPGAQf3UfKe7KOaeNyLNtsm4dwxFKrb3dWlpvm965/u
	 tOI+jkXvCToq0ObqgRaFZLngVV3WkAufTZJFtjuJJtzbfykdAzMMNHc6zoyLnzFgUgAFX
	 E9NnqVpkwE/xeEzaGguMY+aQDKkXONY2Kc+l5gB8TgS8+6gsydrFkCHnH3PVZPcU11ItL
	 VRTTxYGYKpbHMQmzQYdeAKfWhcNyx4eUVj0pKWpLIcpJi5K7ZEUslYa70ScdtbYYVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=odlTYRLU;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B525606A688
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B525606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=odlTYRLU
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949680e6d82so81482885a.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796830095; x=1797434895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=odlTYRLUT+OyYZHdt3BpwTIz5qFExB23sDa6JrB4wTs7hYBKj01PI5TwsyRQ8dP4/y
         OL6pkcsvhyNhKcurZO5Y/GfJr4Kg+rU4hHA13aqc+hKdEGA3aqEI7iDCHbRtaG9otZhA
         u4jsZAMCl99VmmIfvhbeCui+OOTNCBqyJoJQnWA38HfwhtHaBWq6zH9Q6Y+6CAWr7n2B
         in3UNPKbRFQg7XChQbBqwwwxfGLFm3F2yQZb24S8vJtie4Kg51ZwHiwKTQXqPPoBceTz
         i2wWW2newHoXYUyp6HhmPygCFVTqT6CI1rGCmJXdpElQy5Ujcq4Taqr4sSLa9kENNUap
         Hh4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830095; x=1797434895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=OtLndB4SlYvqVs8cDmzyCI2tplxeaQ2+ASQtRBOcyy8RGTGf08xpcafKrl41lzOKdr
         smGt3rzADqQ/zEpi74K9HIwJkQDXBtmceI+DGsDDdoMRl4U5RqLP0lZtDEWtCDu/vCu8
         kjQpMCnJg/+a396ZLRu0dKd3FMmhAE+Fy22T1onwofKjSoubGD/4Sc5dDKSDaCqzLCb6
         7pbmrYc0rOInz1Wp51aiJxN0iDT77DQ1og3t8J7Zq3GeSGSBOXeUEOkTkxywp+iV2Kyg
         6Ys7u2o1oYaCpqDYnVXl9k6KNTlAlyO2rV8R2aZUPNxATD7IWGGP8YBAYjubrQUjq+iC
         ffSg==
X-Forwarded-Encrypted: i=1; AL+hErHlApbJms5ADdjVJf6twnTXhTs2GD5FsKpqMN1mtrGF0Gyu9HeazH+wqLanYIaUg4YbzEc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jJEQ3uy7a8XAQVAuLMnVwgGJ6Z+/hcswG9EN5s6RuMATTwd/x
	Q4HR2pFwAi1mIg2LLemcwwgOPfFprVzWd/xaYtVsjyTdB2MHq4YlKEZLBhk1cHHLR5Q=
X-Gm-Gg: AZFdTZf4Ram+B7S4gxAqJE1ZE26iPjPFtfMgwShVBy1XgV3lQf4t/RFps3R5FdxiINP
	J5l/ryvo/UVeWldAS9M5C0+QDLPwh+pCdZwN84jMPT3N1EHGvwZVgqipyWwMQNJ64PH1A8KVCXu
	Q6sdgUs+SYrjoSRcNvNNPWpsfrTRfLQBKGbnNcTbyW8irwYtzLGlvhosx0hSK2JU5lhqpe84CSs
	5rbIX2NUIFTZsXzpABVi3ADctGYTEUOY7eKqmsdUn8m0iSRMfk8NbcPXnqN3B6jD9sAV3l1esrf
	/8yLpx5T2zAXMsh8eixr1v6Y5c169Tb9783DbtE+LIiUrpzpQpge9SyanwjW9BzzqZdXdDBEAie
	wtCImfifr0yQ7Lig4RkK591x14sX37fm7pdGA0Nu+3CHvPEXG3dhGUv+V238C3zOwXm4xyjEuoY
	YKahGoLYXjSVwSMygM/QFrcLkEC18dUqoL1M3z6hZaIQYN1OkBH4vq8Pk3Rn8p3sfnmGW1BKrih
	m4osgCoe4ES/TYh06nrnpIZlDSOaxw1Yz+/o1giM6djBnDZDKh2URQTzl1lR2cDgI/m5405XxPx
	1bfPqnKXg4wfo0wE7Y4tl9mcMuuLNOX26YtHbApYkzRTabpmduIa4NRSFbx6rRhRl8WKbbzfHYB
	PB9tc+q0p
X-Received: by 2002:a05:620a:488f:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-94ac2ea58dbmr572409485a.71.1796830095242;
        Wed, 09 Dec 2026 07:28:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm202370485a.12.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:28:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJaY-00000007BMD-0Z85;
	Wed, 09 Dec 2026 11:28:14 -0400
Date: Wed, 9 Dec 2026 11:28:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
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
Message-ID: <20261209152814.GG1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
 <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 08:05:13AM +0000, Tian, Kevin wrote:

> IMHO the iommu_dev association is fixed in hardware, no matter which
> software component manages the vIOMMU. It's simple to follow the
> current uAPI definition to keep the 1:1 restriction in the core. Then the tsm
> driver may add more restrictions on their own.

I think we can start here because it keeps things simple

But I forsee an expansion where some TSMs will be able to support a
single vIOMMU per-TVM and that single VIOMMU can handle devices from
all the pIOMMUs.

Intel might implement this because they don't have iommu command queue
offload and it will give them huge performance gains for certain
system configurations vs a 1:1 approach.

But it is easy enough to add on top an all:1 mode later.

Jason
