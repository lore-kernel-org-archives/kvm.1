Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828314;
	b=JAKhX1UTYgGDfchUsnpnfG6gVPqzfCmK5eLuKHm5YdM+UPIQZveS3WFat1MM7ZyXn+IV
	 NPpZBmqNtbqlWkmeXi8lVVzrLfPUys6xVB2cjwM+ocoiPWwWwkkzCt6yTy29Ds0CRVTKS
	 jZn2TvKUNbitu2ZsHBOVn+Ek4VfXfRXLeOls/0dY9J2bVMkH9VqI00lR9ACHonrNfQPc+
	 NAcHbnprKpbC2CbfdbPMfT9oooeUFVqIQm0xcuizisPniBKh0c2UY9hYO0TLnYceWuRZ8
	 f0wiBQnbT1T0hpejxi0pRjCUeArOqwY4YIKCHBYW8reXpcm/59unOXzEq6mccVRCYTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
	b=IiCWuFb6AYNfCriyf/Rx6kMGQOQ6Mb9Cs1qE1gZ4iCJypJn6ig9NHK7bKn8EsViG2fnP
	 uyyfDjNuDji1YHkTuRS9vWN4FizFdR+sCl2qEA0utyRYo6xjdQ4FaBAH3e4r7seZ2cTk1
	 a05Rsl50uQkDZeZxe/kX18chFNV3FI1Gvk8bfzibnYKPaNj3NUYfZw/dVa8ZHkajoXYGv
	 uKjR26qkyAPaP2Q56KNjAeOfZqV+UiKn/E1VCZJbPCu9xsTZIjaOVJNB9w+kDQUsEzH64
	 YTb7wZFX4XSTD0f5+7m3UaVPQbviC0i9lFCsUF8COxDIdyzzIP3onECEgqFagkJlePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QnVCEbIO;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130B6606A338
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130B6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QnVCEbIO
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9495c633eb5so68148685a.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796828313; x=1797433113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=QnVCEbIOWbSq5rbPLavOVUh+5j8zWjIYwiHQoXeDcsirmS9rJ1xTEFlctX2ibpUbRd
         KmxAftBiSZXfTvDIQKm4zhV0jX0z4vvq6OfbwTzht1s1eUyAA4OO4vIdKDoUYw5vZNrH
         b+yqqPlPCfQ+vnw2dwFdHTQSiIHtbvB4vXdTiI6mPqksQRFAUZQQeYir1dCtbXWw5PgK
         6v30sChq5skQFaHSFy2pe3258qGeSF7K1MxkNmlTI6dc81IaPOXHpGVYn9mHr5ltRqLn
         1Z0k30ZmqRoDRmLAdl22UzvQML0q1cPh1nOTczAj1sJCOuZaTHujPjbLLpdn8eToNVic
         Kg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828313; x=1797433113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=GPz2PSQdCTYzOn8hh53AP5C7QT9Xpq74rMkVTD0BTabxObaiL5yfRlC2x/6RdMr/O4
         GIz9AJVcpDMAfJqUx/tRFM/8foUL6ks303iNnPzABW3b4F6MWCaRNO2myG/LlJvQ7B1+
         8NHQK3WUz2cRDcoaGtd1VIO9NmthwpeCbm5yHKV3/DyjNsGFSmn31grp9WQU+il64UZZ
         EUmByGTF9BuWiFazvgne9IHFjEb4IxsSXSvMvRk05TgK3xzyKPqw5rqjOVZsqBYvV6d5
         NT75rshZ8gnvPjbcBvHpCjNE9V5S1RM47YoAUkn2gp7YbRzNqBwUS57sJCscGYQCU1BX
         EK7g==
X-Forwarded-Encrypted: i=1; AL+hErGc4bA8tsuDKmK80FtFAjiWztQuwEPpOsiE2f7qkWlGAyCJ6M6TcOBkqsSdgZXIt8Ti818=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K+hpAq7j8IPoBejF4KRVnqSuWDu1X+kLTMhu+dgzoaZ/YieMP
	/50T4v1CWaIB6khpPMdO7kMdLO/qhY9Hpc9YS9bez7KiY3TI4YuKiJ8vzPTKAEHEKb4=
X-Gm-Gg: AZFdTZcm0Yp7ToD9xFyHjYLHg/Hrx5vH3iNo0J+3lCqvaNbWbSP9Aox8qDoVzpZ8Rfe
	QOU0y57gzly1izTP4gQu8r+8zfrx/EP5Eyvk/d0T+VVJ6KAXBB0mJqrKyXw+H/SqKIWI4MoAX3E
	Vg/0REHMLRuwyXTYRqSkL0uJSPg25bYffqKGlPFUS7osi+YzJdFysYP6QrmCMoY5geCkTnXoZ6A
	uXiFEIaeAXnKMAWirMsKh8+VCaJmhYdLAM/RmpP0oNgSsyYE/hIdRr8hmRnRIXjKdF3SpIaF8rL
	GRR6sWdkJsldOPsozCaDsR5tY6DcO8wzSnY1dro3G9XGa5HE5jVNV8LRgN7KtscugvlTtG+F5L1
	Xrevm6wr2tEW0Rrp9E23J6BHMFR9KE+Yf63STZRdw4LMHgJjLwhjinCnAQgy+FG0y6DwaoD/3Fv
	RJJj7oMxJF+0Jvb2Mh4hFebyjidCKQSK1GPhlgGkw45MceM6vNu8G07HQA3TQd/D9ehs/lBfsHA
	h/KM2RvVuxMmCkBofCLH9AE690HWW+BvgxJQafSEZb6jJypUVUNnKY9HJyHdAv+AET/3byv0NM9
	qQbMbvk0+GVRA79077f06rznUj0nXDJguxQm0LjRlvvBID/hYIrygPuWEq4koIQob0TdG928oXu
	vsZKw1WYg6eom6kAPFCvKYbTXBy9bcA==
X-Received: by 2002:a05:620a:2950:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94ac2f0dbc2mr491639185a.34.1796828312805;
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4472c79sm196551385a.35.2026.12.09.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJ7n-000000077Vf-278w;
	Wed, 09 Dec 2026 10:58:31 -0400
Date: Wed, 9 Dec 2026 10:58:31 -0400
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261209145831.GE1074888@ziepe.ca>
References: <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
 <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 05:21:12AM +0000, Tian, Kevin wrote:

> oh this is about the host side. I wonder whether host pci core etc. should
> be aware of the LOCKED state to prevent inadvertent (not buggy) changes
> to any locked state as such attempt will move the device to ERROR. there
> are so many locked PCI config fields which may be touched in various
> places. I'm not sure it's reliable to rely on the admin to remember not
> doing any operation involving those paths. Having the core to reject
> such attempts would be more failsafe.

Yeah, maybe it would be a nice to have.

I'm not entirely sure how the host will track the locked/run/error
state yet either so we have to see

Jason
