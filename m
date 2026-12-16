Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462152;
	b=C9K6nbI8LiCkRbGvEBTX9nqF8zV3axq8a8Zh9VQU7aEQf9UJp/21Wld55bs6Ihibn2hy
	 1i07iqm98D4UaGRlWJ+Uj03CLV6B5+2wshIjqJQGHkaGMx7iU0rsYpe2u3hc6dE8PwU4p
	 EDfkprlnNWwSo73OcOVmiLfj4fXCpcnLzeuv9YeE5frWkgZDaypL4MNXhcImaxL3D/lgV
	 vTC3mvRk6NZgUaFhOG7D/3F+IxA4ed1rDfvVqHSz8Ol5OcpTSAaNuNQLxSiVQbX3XEZwm
	 znpDm47fAa94kzOSN44sIKXcZBeaiOsFDjc8zSRwbA7jVvbZvJy2KOOATXvB7EZkVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462152;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ThJBaOyNUosvT1MdcTZtEU70rXK6t+PX2Vb2JuiH3po=;
	b=Vdu/MLHR/cjKKNYsWH2Ynd8U/3kjMcGgHHOari2VKH4wb4rNiy/oSJNyZiu87cXx+GfM
	 TLZw/rmPdRw8DVITcgdDC3p/JtYTaC0WNZiPhvu+J9rk1cFwkoGTFkqFzi/KfK9QD36uW
	 CVmIDzU6Mf4s/qT3V89MO0v5tvC9TpEjr5GKg+r7DM4Z+GRZOEI43ykikA4YrSxGt4dJ3
	 1xrtmFEufZXXt98RU642H3/JRcgNAfjLI3KD5y2slP+ulSGL+JMT4hDvLjteOpkKkZWPT
	 1pEy8OlmXqODV+MkCrbea5KZNSftrThVsVQfH5mu26NFz1XTLc4XLdmqPnF9YKIoU/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SIAL9VQN;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 068E9606A324
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 23:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068E9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SIAL9VQN
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 908A81476;
	Wed, 16 Dec 2026 15:02:28 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4A1E93F628;
	Wed, 16 Dec 2026 15:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797462151; bh=/4X5njS3Z8B48uPaQ6netgSwlotc4G486+eaaZPlvfM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SIAL9VQNNlih7CgiUEa7dhifsxML4hJSKq0JKyXDaVohZqY0noVA27LxxAFLelgI+
	 7fvmh3d4zG66Zdd+2VsU8FHZMFLOf4aYY0mwzIPGNkLt5QV3PRTpIoYA4wKBei9VeA
	 C73zaVrQ/rv5BpNW9wpIXSrXxH2dxnYwrusc5X8k=
Message-ID: <3257b71c-c435-46f7-9c9c-0362b57400aa@arm.com>
Date: Wed, 16 Dec 2026 23:02:28 +0000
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
Subject: Re: [PATCH v8 07/12] KVM: arm64: CCA: Destroy RTTs
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-8-steven.price@arm.com>
 <sashiko-outbox-273494@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-273494@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 16/12/2026 16:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: realm_destroy_rtt_level() assumes shared RTT entries
>    are non-live
> --
> 
> commit 364f6a46ccdfa11c9d53bfa856e79c4295d42234
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Destroy RTTs
> 
> This patch unmaps a Realm's protected stage-2 IPA range during teardown and
> walks the Realm Translation Tables to destroy non-root RTTs before destroying
> the Realm Descriptor.
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index f9daec04ab1e5..dd518aed5cd06 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
> 
> [ ... ]
> 
>> @@ -147,6 +171,115 @@ static int realm_create_rtt_levels(struct realm *realm, unsigned long ipa,
>>   	return ret;
>>   }
>>   
>> +static int realm_destroy_rtt_level(struct realm *realm, int level,
>> +				   unsigned long start, unsigned long end)
> 
> [ ... ]
> 
>> +		case RMI_ERROR_RTT: {
>> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
>> +
>> +			if (next_addr > addr) {
>> +				/* Missing RTT, skip */
>> +				break;
>> +			}
>> +			if (err_level < level &&
>> +			    !kvm_realm_is_private_address(realm, addr)) {
>> +				/* A shared block has no child RTT to destroy. */
>> +				next_addr = ALIGN(addr + 1,
>> +						  kvm_granule_size(err_level));
>> +				break;
>> +			}
>> +			/*
>> +			 * We destroy the RTT range for the full IPA space,
>> +			 * after protected mappings are unmapped. A block mapping
>> +			 * in the protected IPA space is unexpected here.
>> +			 */
>> +			if (WARN_ON(err_level != level))
>> +				return -EBUSY;
>> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
>> +				return -EBUSY;
>> +
>> +			/*
>> +			 * The table has active entries in it, recurse deeper
>> +			 * and destroy the RTTs.
>> +			 */
>> +			next_addr = ALIGN(addr + 1, map_size);
>> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
>> +						      next_addr);
>> +			if (ret)
>> +				return ret;
>> +			/*
>> +			 * Now that the child RTTs are destroyed, retry at this
>> +			 * level.
>> +			 */
>> +			next_addr = addr;
>> +			break;
>> +		}
> 
> [Severity: Low]
> Does the RMI specification consider unprotected (shared) RTT entries to be
> live for SMC_RMI_RTT_DESTROY?  This rests on an RMI architecture detail that
> could not be confirmed from the kernel source.

No. This is caleld out in the RMM spec clearly: (RMM-v2.0-beta4)

D-YPSLW :

An RTT is live if, for any of its entries, the RTTE state is any of the 
following:
• RTTE_DATA
• RTTE_NARCH_DEV
• RTTE_TABLE
• VSMMU

Further it calls out the case you are looking for :

MXJNY  Note that an RTT can be non-live, even if one of its entries is 
live. This would be the case for example if the RTT
corresponds to an Unprotected IPA range and the state of one of its 
entries is RTTE_MAPPED_NS.


> 
> The kernel-doc for rmi_rtt_destroy() in include/linux/arm-rmi-cmds.h states
> that no entry may be in ASSIGNED or TABLE state without distinguishing
> protected from unprotected entries, while kvm_realm_unmap_stage2_all() only

ASSIGNED stands for protected entries, unprotected entries are 
ASSIGNED_NS state.


> unmaps KVM_FILTER_PRIVATE.
> 


Suzuki

> If the RMM does treat shared entries as live, closing a Realm VM with a
> shared block mapping below KVM_PGTABLE_LAST_LEVEL causes the level + 1 call
> to skip the block and return 0, after which the parent sets next_addr = addr
> and spins forever while holding kvm->arch.config_lock.
> 
> For a shared page mapping at KVM_PGTABLE_LAST_LEVEL, realm_destroy_rtt_level()
> would instead hit WARN_ON(level == KVM_PGTABLE_LAST_LEVEL) and return -EBUSY,
> aborting teardown and leaking the remaining RTTs and root RTT pages.
> 

