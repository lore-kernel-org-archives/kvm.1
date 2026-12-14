Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241290;
	b=AKoG7bnKx0IfSM2RZQU24tiR/6OhpvzKVvqS8tsmNDUxzh3+RpVrhW1OIJWv9sJGSL1I
	 6WY5ciBIuT31fkIXXc8bpJEVG16f+R+m/5WS/B1YStVNWExl/j9u2eTqAxWiKNRWP0Pst
	 rgk0iGJyA6xIIeaRKFueUML0vhJo55RfEqgorjg2Mr0mmiidbXdT3Q3piFJ53BbHY/I6w
	 UO3Jv/EmZh0ynAq/TBPxQH87PkONYp+EvhKiNSS1zqtf2eXfJOnh/LFPcZgdF+bcx5lL5
	 VbThQq8g0irM7edXzFFLQZIqpGRPkGnZVH30WBiU/TfN0xl9GmDyPtlLMUkpeCJiBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241290;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=z8hnaG9oguuacFaZmnGE0h3bOBUIg6HaIRVtIgx7lGg=;
	b=l90Idea0UoshxguCcj8DwQHpSrq6rd/NWVamyVvdCiVXJKVReSZtcHBendzdh6M164Dj
	 UEVYsj1iHPwI8IPrIG2G3utRGc/6MHWxmutCq+xUit9dG0vezgGk3u/dv+IUbyBkIG+Mw
	 tF3OqME4Vvo2j9cyR/vxfJLeCJ26b8k+uyfOoQS6dns99V6GFdzIojAXzk+R/6D3qbu4k
	 PYS+lKmGtAKOQrZoGrVusFXfW4sZylstpViH/pnZurrH+44d76zgT1hJlPMvIjHqpfJGx
	 2Z+ZeDwrrjcfFfPSBs8x8kzaQZYS1IlbbSfZnFCTsCrXh1306+R0Y2+PKxwxSds8JPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GsE8DJw3;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5EC9606A327;
	Mon, 14 Dec 2026 09:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EC9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GsE8DJw3
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 40EB1143D;
	Mon, 14 Dec 2026 01:41:26 -0800 (PST)
Received: from [10.57.35.112] (unknown [10.57.35.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3A9433F632;
	Mon, 14 Dec 2026 01:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797241288; bh=JHW/qelRhMLQV0UI2HKl9lYFexmhqg7bulaxH2XsN/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GsE8DJw39tjbEZolPjJUBzlTpZZzw+Q28Cg/uB7ucer0eMYq/Bh3te36DPuEkwB/m
	 DaodedM/k5I0Yd/K1PQUsloKskNXqSFi0FIlfHS0Yl6EOeMsMmNH4poSl9C7eVTByo
	 YIcWmj+DE2lD5wQEdbZhfQ3CmLch3Lkl7G47LWbk=
Message-ID: <e3d3b053-9136-43e6-b89b-eb6b4a27af2d@arm.com>
Date: Mon, 14 Dec 2026 09:41:23 +0000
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
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Content-Language: en-GB
To: Fuad Tabba <fuad.tabba@linux.dev>, Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>,
 Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
 Oliver Upton <oliver.upton@linux.dev>, James Morse <james.morse@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <20261214083757.3352502-1-fuad.tabba@linux.dev>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261214083757.3352502-1-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Fuad

On 14/12/2026 08:37, Fuad Tabba wrote:
> Hi Steven,
> 
> On Thu, 10 Dec 2026 11:07:20 +0000, Steven Price <steven.price@arm.com> wrote:
> [...]
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> [...]
>> +static int realm_map_unprotected(struct kvm *kvm,
>> +				 unsigned long ipa,
>> +				 kvm_pfn_t pfn,
>> +				 unsigned long size,
>> +				 enum kvm_pgtable_prot prot,
>> +				 struct kvm_mmu_memory_cache *memcache,
>> +				 phys_addr_t *mapped_top)
> [...]
>> +	if (prot & KVM_PGTABLE_PROT_R)
>> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
>> +	if (prot & KVM_PGTABLE_PROT_W)
>> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);
> 
> RMI_S2AP_DIRECT_READ is BIT(1) and RMI_S2AP_DIRECT_WRITE is BIT(0) in
> include/linux/arm-smccc-rmi.h, while in S2AP direct encoding 0b01 is
> read-only and 0b10 is write-only. When prot has KVM_PGTABLE_PROT_R
> without KVM_PGTABLE_PROT_W (for example on empty_zero_page or a
> PROT_READ VMA in a writable memslot), realm_map_unprotected() would map
> that memory write-only. Swap those definitions in arm-smccc-rmi.h.

The flags is an input parameter for the RMM. The RMM builds the 
attributes for the S2 PTE from the flags KVM passes. i.e., flags
is not directly embedded in the PTE.

FWIW: This is how tf-RMM deals with it in build_unprot_map_attrs() in
runtime/rmi/rtt_map.c:


                 /* Upper s2ap bits in the flags field are SBZ. */
                 if ((s2ap & ~defined) != 0UL) {
                         return RMI_ERROR_INPUT;
                 }
                 if ((s2ap & MASK(RMI_S2AP_DIRECT_READ)) != 0UL) {
                         attrs |= INPLACE(S2TTE_PERM_R, 1UL);
                 }
                 if ((s2ap & MASK(RMI_S2AP_DIRECT_WRITE)) != 0UL) {
                         attrs |= INPLACE(S2TTE_PERM_W, 1UL);
                 }

Cheers
Suzuki


> 
> Cheers,
> /fuad
> 

