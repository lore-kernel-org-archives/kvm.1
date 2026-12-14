Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240385;
	b=uETr22yfOY6OwF0Bq6k8x9AuXwLbblAQ3uMb94e4okHO7Set+B1UYvag4njnRWXeR1t5
	 rBA4enZYO8FklG81HSD+JKU2+8E6+DqI6PylOdlnx91m2GBWL5gXXxyKFasiALdscUEXU
	 W4HH0MU97slBTPy+d3q+AV8nlGQ2j2IHK5UesA8ThzvoFfxPu+zmt2XfoV/E4j9k2apca
	 xo3Fp8rW+86thHbYmyxs2mHEiGFO4b4dGRovt7TpNAG4rTUeuTIOaRNKBHDQgKE0FtAJ3
	 6vVOeox65Ea5FVCmvx0N8dDNhjm4jVu4sDCQBN+8c7WDh3i/W0jy02LqKwtWfyCkKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240385;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OjCZxh45g5YI5XV+R86+nQ7lNkSKUw0KSStAs0maVxA=;
	b=jSpmwcCxhx4WdS/Wv8R4ei4x4W+5iIGP8Pf2UnRZEYNETg6N6GDZoNuzS78zVeWw7veF
	 /U/GdZxOMw4X4Syv6RXKoXSqdU+R9Zlb1hYP/AoVoAj9n/vvus0Ae5cLvw3PbT2zkoX5e
	 jYXze8NjDA0BCBS0BFbx+c9m0hdVp0Mc74z8/RknEgkVN4MfvHLCq/RKySnDMveALW0Cp
	 Y6Yi5Dq0b24yzZf4c3F9Ksiaao+mS3qU7jdmh8rxTrYWxGdqwSS+Xu75hYSLrKUKj/DTx
	 jIM10ZbQJjmji5I2QUbu77KnIdKqCLPxA/rZ5mmuWUtgYgVFNLecr8F8+V0Zum0CmNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YkwspOFy;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9E5C606A31D;
	Mon, 14 Dec 2026 09:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YkwspOFy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F2003143D;
	Mon, 14 Dec 2026 01:26:19 -0800 (PST)
Received: from [10.57.35.112] (unknown [10.57.35.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0857C3F632;
	Mon, 14 Dec 2026 01:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797240382; bh=zEfc9RlrcOSTNhJT97ltZWa8/4q7gUx5+Th9VH4xYSE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=YkwspOFyXHokKhWtKhU2J8qauNWXpOk6FfV34RO8e4U02mWVTrSZdPebq1jAaqlJF
	 03NV+Ud2G9PuSpfg3aQborB8rFOsxGVBLtfz+eqrDGjqB2ML5F35EHH7SM09TDW5Cn
	 kRTS9RnrXwLVMSWGt9wrNrJQxf9vrmkA6D/4rJ9Y=
Message-ID: <cb07883e-3c8e-440c-b27d-3223b730bb01@arm.com>
Date: Mon, 14 Dec 2026 09:26:17 +0000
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
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Content-Language: en-GB
To: Kohei Enju <enju.kohei@fujitsu.com>, Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 Lorenzo Pieralisi <lpieralisi@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-7-steven.price@arm.com>
 <ax9J7bMhlX_y8Mn8@FCCLS0092175.localdomain>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <ax9J7bMhlX_y8Mn8@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 14/12/2026 03:19, Kohei Enju wrote:
> Hi Steve,
> 
> I have some questions on realm_destroy_rtt_level(). I'm still getting
> familiar with this series, so apologies if I've misunderstood anything.
> 
> On 12/10 11:07, Steven Price wrote:
>> [...]
>> +static int realm_destroy_rtt_level(struct realm *realm, int level,
>> +				   unsigned long start, unsigned long end)
>> +{
>> +	ssize_t map_size;
>> +	unsigned long next_addr;
>> +
>> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
>> +		return -EINVAL;
>> +
>> +	map_size = kvm_granule_size(level - 1);
>> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
>> +		return -EINVAL;
>> +
>> +	for (unsigned long addr = start; addr < end; addr = next_addr) {
>> +		phys_addr_t rtt_granule;
>> +		long ret;
>> +		unsigned long align_addr = ALIGN(addr, map_size);
>> +
>> +		next_addr = ALIGN(addr + 1, map_size);
>> +
>> +		if (next_addr > end || align_addr != addr) {
> 
> Can either of these conditions ever be true?
> 
> The initial call covers the entire IPA space, and both start and end are
> aligned to kvm_granule_size(realm->start_level). Recursive calls also
> cover an entire parent entry, and the top address returned by
> RMI_RTT_DESTROY should preserve the required alignment.
> 
> Could we check that end is aligned as well as start on entry and drop
> this partial-range handling?

That is a good suggestion. I believe this was originally written
for "unmapping" the shared mappings by destroying the RTTs ;-) and
thus the checks.

> 
>> +			/*
>> +			 * The target range is smaller than what this level
>> +			 * covers, recurse deeper.
>> +			 */
>> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
>> +						      min(next_addr, end));
>> +			if (ret)
>> +				return ret;
>> +			if (next_addr >= end)
>> +				break;
>> +			continue;
>> +		}
>> +
>> +		ret = realm_rtt_destroy(realm, addr, level,
>> +					&rtt_granule, &next_addr);
>> +		if (ret < 0)
>> +			return ret;
>> +
>> +		switch (RMI_RESULT_STATUS(ret)) {
>> +		case RMI_SUCCESS:
>> +			free_rtt(rtt_granule);
>> +			break;
>> +		case RMI_ERROR_RTT:
>> +			if (next_addr > addr) {
>> +				/* Missing RTT, skip */
>> +				break;
>> +			}
>> +			/*
>> +			 * We destroy the RTT range for the full IPA space,
>> +			 * after everything is unmapped. Also we descend down
>> +			 * only if we cannot destroy a top level RTT. Thus RMM
>> +			 * must be able to walk to the requested level. e.g., a
>> +			 * block mapping exists at L1 or L2.
>> +			 */
>> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
>> +				return -EBUSY;
> 
> Can a shared block mapping still be present here?
> kvm_realm_unmap_stage2_all() only unmaps private mappings.
> 
> Consider an L2 RTT with an RTTE_MAPPED_NS block entry followed by an
> RTTE_TABLE pointing to an L3 RTT. The table entry keeps the L2 RTT live,
> so we recurse to level 3. When we call RMI_RTT_DESTROY at the IPA of the
> block, the walk finds a block rather than a table at L2.
> 
> As I read A5.6.8, RTTE_MAPPED_NS is a live RTTE even though it does
> not keep the containing RTT live. I would therefore expect RMI_ERROR_RTT
> with level 2 and top == addr, causing the WARN_ON() above.
> 
> Does it make sense to skip such shared block mappings here and continue
> looking for child RTTs?

Good point. That is a valid scenario. But I think, ideally we should
relax this in the RMM spec for RMI_RTT_DESTROY for "unprotected IPA"
space, as there is no RTT to be destroyed *and* a MAPPED_NS RTTE doesn't
contribute to the parent RTT liveness.

YPSLW in RMM-v2.0-beta4:

"An RTT is live if, for any of its entries, the RTTE state is any of the 
following:
• RTTE_DATA
• RTTE_NARCH_DEV
• RTTE_TABLE
• VSMMU
"

That said, we should skip such entries, only for the "unprotected IPA" 
for now and retain the WARN_ON() for protected entries.

Suzuki


> 
> Thanks,
> Kohei
> 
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
>> +		default:
>> +			WARN_ON(1);
>> +			return -ENXIO;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}

