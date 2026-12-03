Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313266;
	b=IRVC7pA/y9psASVVHIDKjgj894ugX6DerMCaNjDcgrOIVvW8LbxDgyMp27pMTCjgQQ8f
	 jEkNaTNg9zP3lAOu/7KVgUgHDpwl2DVtlmKEmTtHUMGYPsfliD4TBoQQc+CMNffcISNNE
	 D46i6nCooMndftiyXMzVQmFER/jgs5s+1ysDPC5Z3fUqH81JuROMng+bvVvrD2xCIXJ8r
	 B8Yb2Wsi6WcsQy1Kwq2y4/RxyXiP5S87S+1RVgbqrNqt3O7+/T7Ai0Mr3FSIqpZM3Pqqn
	 vtY7yI6JJ4xXmLwS5JSCvvsMbdbV27jubUi/2ht4b/B0mt35LnulKYLnIxODfEQxWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
	b=38l8Kjqc0NhyZG8MO5/nPLLjy/ztVuFdwr2Q3Av6OagmM3x9nZGwkbkCem4hKOBnoPX8
	 yxy060kbCd9z/cnBtDUAFeCQfEeVA11eAkxA48OCW3UqShX9hiqodTA2HW4ZhcfY38TRa
	 spWlMEAU0mn7tPK33Sy50D2f03MKGaa+18hwxTCYLoxNNG87ZTOO57bETAgYqB/p1pD8r
	 hhDpTnaQv+Xdm/TzUG7BZQZjMixkgU0R7K6pwXNycudyVHuY7uphjqJ7fDNs/b9mq2XXX
	 dd774AMfqKoZ4Z7y8HLv5LUaWz2udpqOyS3auqDpj2UyxZAgMGJUjeuFitsyDg/yVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AGM6g5DZ;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B09606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B09606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AGM6g5DZ
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-70b875f6f13so11218329eaf.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 07:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796313265; x=1796918065; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=AGM6g5DZUxVyXwFAz1YF25HBq+tnwXzyeg2w869ZMeGfDye+jvCnu5h43+iOy9H0z/
         nRLfNHUB5VcVIbULijiHrscGBG1EuiM0CRl/fv+JqE2bQCuTr1DpXd932+MavHJXMDZh
         Zs6ejR94ElEGVUtFEF79MwQGJ5KzP3HnIKp39IgniHLlwf2A7kNy6bF6OMXEXM9i5nIU
         cvdmSLuKIu5AW5ttXTRL0Ik0nvOhrxKXfsrxZvStcQ3wSjhaYzPT7wmvn28owGUjoY3o
         kdSPWygyeqAYFkgtDKC0XjSe3Y6bcuy0wT/dEzG9Dck5D+r9B99eGVzrvHUt9ys3dATF
         wbEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313265; x=1796918065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=Oy8hyZJUjBviboEA0B9L96mmCwuhz44dvDABjr6BkIEsPfWGkO5S0A1qyOgypPw5Gb
         hCA452B/pHtRlo/Wy8fVgeT/p9YdrxF/ayW9VXufGZC9cVNKWUF2Dr8B1w07bAPeOr5Q
         5IvAEgHj9ayR64C66dCMIMbNV/dtXzp6bH+ISsGPZFzkm2DmS/6izdZqH9X/3bA3V2D6
         59pDwkvTfiz2QQS2f2a87bfuPRWD+wFjXS+3mepCKCShHWKvjvFwkvQSJFd0JOa1u/W9
         T/jrn3/D3GyKrTmEe6e/EDCUxaCAYzi0qE/YD0VqIij5LCUrbVcXkBN+Ag4mLhDAxB7l
         wqCw==
X-Forwarded-Encrypted: i=1; AL+hErGad7GHXbBH5kzrORiFBXUupgBMfw1X0dTBKiL8gBCcw707+36ZGj/icewODL8O82o9hok=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vkRVUqowrnpIM0JpAUZBuPUFARMAHxB1WvKx0smotMFnrJ7kw
	+vjgydmqeR1AzIR3DYRAQhs5CdKB0fzB4eCfEibjr7lVDVxL6YD1ExeAB1TL1jYWI4g=
X-Gm-Gg: AZFdTZdfeAo/q5VzpxSoyh4HhuQIDukhcMXxUykE5xRn576FMciIzfH27O7gAEoKSrl
	gXVNeJtSe1GYfA9g8HrRXkaJxqz7Jj9MykiLeelAbujlOLVguc+YS69PMoteCaxrRxZ+od9zoU9
	YXwqvRHBe62cVABQ9j6Wtt23aER7lQ7eiUornjR+l9/6zFpPXe/nWGo0PR13InBonN1A/byKSrO
	oUlHq3SRK6YxgHSciktAqEu2OxEykFz1BNNTTZJh8ZCfE6cczq9XMbKjGLQh93wynRj5FRvsiUs
	NyEn8HOdIoT6COJkjEQE9tMLjYWrgcdlkUWdZaHkHkTqLHeZH0h+iq+OrgFs8y78lQzyYdlu+XB
	8fGxZPJ4Qo52WSJvUxQM1yo83DBa00+W3K3HDBM6pIebqcAaIZEb3kEW3afdONacb4m8FrGZL8c
	E1je2acZW4DlALUwWKeESdYNT5/SKpVNh3cObaGuZwoRSeYNSaCmlu2pWx7vd5xRDYFVJQcBkPy
	jRL0wDCBNyJs27gcdUuNFpx9pBVmEKVAoy9BJs09oYtpswp++9EetTi3AzLxMPcDburbm6WtWKe
	HSg=
X-Received: by 2002:a05:6820:f02b:b0:71b:8238:4e2a with SMTP id 006d021491bc7-71b82385497mr25678773eaf.6.1796313264674;
        Thu, 03 Dec 2026 07:54:24 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806fc45sm30723607eaf.8.2026.12.03.07.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:54:23 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ98Y-00000006nM8-2ptm;
	Thu, 03 Dec 2026 11:54:22 -0400
Date: Thu, 3 Dec 2026 11:54:22 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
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
Message-ID: <20261203155422.GE1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Thu, Dec 03, 2026 at 06:42:51AM +0000, Tian, Kevin wrote:

> this patch and next intend to put that constraint only on the legacy usage,
> probably based on the observation that there is only one tsm in a platform
> so one tsm viommu can support all kinds of devices behind different physical
> IOMMUs.

That won't be true for ARM or AMD. Any viommu that has a direct
bypass command queue to the guest must have viommu 1:1 with piommu.

For these tsm cases the viommu driver should be selecting if it is
compatible

And maybe that is the proper generalization, make all the drivers work
that way and the physical drivers simple always require 1:1

> We have two options here. One is to inherit the current uapi definition
> for tsm then abandon this patch. otherwise to not break the existing uapi
> we'd better introduce a new viommu_alloc flag to explicitly mark the
> viommu as CC type which then can be defined with a different semantics
> from legacy.

Not sure I see the uAPI issue? The VMM basically needs to know the
rules for the viommu it selected when it selects it. If it is a 1:1
with physical or not is baked into the selection, I Think, or should
be returned by one of the driver's GET_INFOs ?

Jason
