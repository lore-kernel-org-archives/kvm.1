Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516021;
	b=NztxDqu2Vh3eSq2F5WlYI172G2TEtffdVm2Xm7wo/k5qo24/OsbClkjaxT2WxE2Xq3wz
	 h8QHUYECnsNqZjQQQExS2DHgvlu1DfAl2ZQnyKyO3EusPdiZiHsdt/b2n7QCS4bCe4unS
	 IwMEiOfWMeDVx2c16RbJ0CeL3pl9zDNV3YK2AZTF4rXhiRL1hTTe4FIK+5fRhegjwCyhV
	 i7zVI2ek2s/aw1/2WLwJ2C8yoa+2N3jc78TrIGUNuqLZF3HVsIZEpnM+kUtdyz4i/uBo5
	 s5QwLyoFUWZpbWGLzULZ9l5DwAAt0lcV7zOoUQmp2TtIrl38ACM+GPk0hZpoAgCuxOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516021;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a1SY4IXpTBezp9Fsh79Omq3P10l62Y038tXFOpZ2rJQ=;
	b=Ie8biqkgRv5R7fJ2mgAumpK4+S3VKvGgrjdUyYUFkdb4rKv/+QmT8JBya1J5YSiDKIUC
	 rD3mI+236mWQjQqP126X3slIHs0q+1L6E6U335/vNM45TEkGdofwnrZmitPlkVH4df/nV
	 iBK+3o1ga6PkbhOjPzxYoI+VIlMz7uVumbIUDKiTEE8wG9uO952/qyMTj4koKtW8Olg2h
	 8OWdnWx7deYxd8Hk4rD27DLymR3fVWL1ym9+fYSbcjfIPwYvcmH/sJO+YLBmMDqe9OOiK
	 Ofl1tXzlEx4EZ5sexl+Vf1GPT34MyIRXLVBRaLMUenez/UFTvRSPFUEf7cdYpQUdMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W5JoHN2I;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C4AB606A323;
	Thu, 17 Dec 2026 14:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4AB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W5JoHN2I
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EE71A143D;
	Thu, 17 Dec 2026 06:00:16 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DCB393F632;
	Thu, 17 Dec 2026 06:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797516019; bh=Q2sBU2w0RLkZPqU+hocAWyNJj0PmCSjIES+dWDrlKkU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=W5JoHN2IcpUCACJW9QdRDRqAeu6OYjGuUFMjCSc4sNuglFP9TbICBE5/cnEIuxXq/
	 ZjOZyUPDBydnniJWVbdHEWFUtXJbDw0kFFSCqyg1/CYC8KQfx5/VB94JtsoWprxy8u
	 AdkrSMd6en6TZIFPNAjXzSZma2YIG86+d8xynddw=
Message-ID: <a621e01b-829b-4f29-b2cf-6b213dfdf1f9@arm.com>
Date: Thu, 17 Dec 2026 14:00:14 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 06/12] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei
 <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>,
 Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-7-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261216161749.161009-7-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 16:17, Steven Price wrote:
> Add the RMI RTT creation and unmap helpers needed by CCA Realm stage-2
> memory operations. REC exit handling and guest requested RIPAS changes
> follow in the vCPU series.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 

...

> +void kvm_realm_unmap_range_filter(struct kvm *kvm, unsigned long start,
> +				  unsigned long size, bool may_block,
> +				  enum kvm_gfn_range_filter attr_filter)
> +{
> +	/*
> +	 * MMU notifier callbacks only invalidate shared mappings, which can
> +	 * fall back to unmapping a larger block if an atomic split fails.

super minor nit: With this patch from Alexandru[0] (queued for v7.5),
guest_memfd doesn't invoke MMU notifier callbacks. We still will get the 
invalidate callbacks for conversions.

[0] 
https://lore.kernel.org/all/20260903160623.315525-1-alexandru.elisei@arm.com/


Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
