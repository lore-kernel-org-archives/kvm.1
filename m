Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942978;
	b=tyGRC+sZMVTQLOX1tB/g9VlMAfmrDYcyILfqYzW4dofWYDIC/xuRK2TwKejBEL/QFH6N
	 2WZAlVacIBWSoYdpGK+Y4uHOKgdOeCxemB+8syFvxMTYMQZFeSdx5dzCicS8wrWAF9r7w
	 n3kmbJVVXZ3BgNYJX8q47NcYlkZ0c7dcHkLBusGuRI2b0w7kXsms13VjHdQAB11eOQ2or
	 5OGE8llAbt1Wq8Vje/OmMVpiNWWhkMp4tj+XPkvWReOVcgQU9DsqXokbu29DDeFiPTzRT
	 drlMKDK1p27GgYncV30p4Q5eKE0iB/RVij6dImbvSihcK2Euu50b/QruAz3eLQFHIOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942978;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=J5J1TobB2RLRJo8/RmdUZSIhz0Q5rV0Lwvvmq+1krA4=;
	b=MITJEuL2tEhoziMhZ8tszgCXzl0b7CZvXsOByIua8F5dFC5oK+eALBGsMKA3jGtUzBRq
	 +mocOaaIuexv8X1HZm0IZv9/LGbeHMvqbYiOo2wr0Xia4OZrykATCiBEj7vbvTKM9Fbaq
	 ImJunoQNpquB5z+CdtuS4C3yOlbS0u8Y/HRfuwj/bgcQJNM4z9c9169vqExYUI2eMBoAW
	 cDxh4DkciveG3AAMBacVbBCxpcxumwVoFG9jzoeG7lDZx9cVAJtHlJMGzwHGkx4tBMudk
	 iCahERKpp27EPl5wYsasckES7uzoIOE5ufhVFmHToJOHn3YWSgTMCUQzxvqTceEquWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WoT0G4KX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 920DA606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 22:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WoT0G4KX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E4EC41476;
	Thu, 10 Dec 2026 14:49:32 -0800 (PST)
Received: from [10.57.33.139] (unknown [10.57.33.139])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B80F13F86F;
	Thu, 10 Dec 2026 14:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796942975; bh=Ng49FiZqLNHO4ixl+OWNvPjq73SxLikytSQjjwNiSkk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WoT0G4KXQt9D/VsWPjlisLSlhz/60y9/RJgaY4sURcOwfkyyD2/LcIASTxdiqizlf
	 BaH6q8IJ6Gi9XvrAyzJlHph/8RJrsnvan6CXjhP1VODP5evcjq019ojGPnE617IJfX
	 aN5FmieQnwKNC9HIWaz3cxnpy0Qa5u81TzLcLs5c=
Message-ID: <71304401-8597-4fbf-9617-88a693eb695c@arm.com>
Date: Thu, 10 Dec 2026 22:49:33 +0000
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
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
 <sashiko-outbox-260938@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-260938@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 11:45, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] KVM: arm64: realm_map_protected() concurrent fault race leaks
>    page ref
> - [Medium] KVM: arm64: realm_unmap_private_range() skips get_page() on
>    undelegate error
> --
> 
> commit 6497ff20a6340b9e03e2d4cc381d914be28d90be
> Author: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> KVM: arm64: CCA: Add Realm stage-2 MMU operations
> 
> This commit wires up the Realm stage-2 MMU callbacks in realm_vm_s2_ops
> and registers them for VM_REALM, routing stage-2 faults, unmaps, and
> destruction through the Realm helpers.
> 
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 14ffbbaecad4c..2659dfaaf1393 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
> 
> [ ... ]
> 
>> @@ -353,6 +366,15 @@ static void no_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>>   {
>>   }
>>   
>> +static void realm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>> +				     phys_addr_t start, u64 size, bool may_block,
>> +				     enum kvm_gfn_range_filter filter)
>> +{
>> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>> +
>> +	kvm_realm_unmap_range_filter(kvm, start, size, may_block, filter);
>> +}
> 
> [Severity: Medium]
> Can realm_stage2_unmap_range() return still-delegated pages to the host
> allocator when undelegation fails?
> 
> arch/arm64/kvm/rmi.c:realm_unmap_private_range() {
> 	...
> 	switch (RMI_RESULT_STATUS(ret)) {
> 	case RMI_SUCCESS:
> 		ret = undelegate_range_desc(out_range);
> 		WARN_ON(ret);
> 		break;
> 	...
> }
> 
> Unlike realm_map_protected(), this only warns on a failed undelegation
> instead of pinning the affected range with get_page().  Because
> realm_stage2_unmap_range() returns void, callers such as
> kvm_gmem_punch_hole() immediately proceed to
> truncate_inode_pages_range() and free pages that remain owned by the
> RMM, risking a host crash when normal-world code later accesses them.
> 
> [ ... ]
> 
>> @@ -3359,6 +3396,16 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
>>   	.vm_mem_abort			= kvm_vm_mem_abort,
>>   };
>>   
>> +static const struct kvm_vm_s2_ops realm_vm_s2_ops = {
>> +	.vm_stage2_destroy		= realm_stage2_destroy,
>> +	.vm_flush_remote_tlbs		= realm_flush_remote_tlbs,
>> +	.vm_flush_remote_tlbs_range	= realm_flush_remote_tlbs_range,
>> +	.vm_age_gfn			= no_age_gfn,
>> +	.vm_test_age_gfn		= no_age_gfn,
>> +	.vm_stage2_unmap_range		= realm_stage2_unmap_range,
>> +	.vm_mem_abort			= realm_mem_abort,
>> +};
> 
> [Severity: High]
> Can a concurrent private stage-2 fault across two vCPUs leak a
> guest_memfd page reference and abort KVM_RUN with -ENXIO?
> 
> vCPU0                             vCPU1
> realm_gmem_abort()                realm_gmem_abort()
>    kvm_gmem_get_pfn() -> phys        kvm_gmem_get_pfn() -> phys
>    kvm_fault_lock(kvm)
>    realm_map_protected()
>      rmi_delegate_range(phys)
>      rmi_rtt_data_map(ipa, phys)
>    kvm_fault_unlock(kvm)
>                                      kvm_fault_lock(kvm)
>                                      realm_map_protected()
>                                        rmi_delegate_range(phys) -> fails
>                                        rmi_rtt_data_map() -> -ENXIO
>                                        err_undelegate:
>                                          rmi_undelegate_range(phys)
>                                            <-- fails, WARN_ON + get_page()
> 
> Mapping a page does not increment mmu_invalidate_seq, so vCPU1 passes
> mmu_invalidate_retry() and calls arch/arm64/kvm/rmi.c:realm_map_protected()
> for the same ipa and phys.  When rmi_delegate_range() fails with
> delegated_phys == phys, realm_map_protected() sets map_size = PAGE_SIZE
> without recording that it delegated nothing.  rmi_rtt_data_map() then
> fails on the already-mapped entry and jumps to err_undelegate, where

This is not true. rmi_rtt_data_map() must not fail if the "OAddr"
matches what is already mapped.

Suzuki

> rmi_undelegate_range() fails on vCPU0's live granule, triggering a
> guest-drivable WARN_ON(), permanently pinning the page with get_page(),
> and returning -ENXIO.
> 
> Separately, discarding the return value of rmi_delegate_range() means
> that an RMI_BLOCKED failure with delegated_phys == phys proceeds to
> rmi_rtt_data_map() with RMI_OP_MEM_DELEGATED on an undelegated page
> instead of returning -EAGAIN.
> 

