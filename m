Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256338;
	b=kMO6frRL/QoD3m8x70LSkOM9DrH2L/9cczZQLtsxabO7bcdbSj7tzghlCpukk0WjIZAn
	 CmDwuNE4/OwQ/CKK8PDiZtY/lLCxzN99b+0GtpvzduHcCvnpIVrYzE9/EZpUyqYocUkMs
	 mgXq4UNghhCNk7VMNqcY+Cf8GtM+95NqCKiYsVjrIX6stMnuqUVsOx7XSA255yNdQC8iJ
	 UBNmgxK03kUgS7f3ktd2csnvHPCsQsZ9FaOWKFczrDuNU7OfdUrPThcWJytArKkAf8daB
	 n6Ir01y1Aa9N4Bpf52LCGl7mEi2dEt2UcUUXJnuFONUAuC4JGpWrGyBFF/JohxAd3bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256338;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QX72XCMlz3KIUvdaiCAy3PUsTAc64Ze3lOtEA9XNxfk=;
	b=oDfJSK4DNVzte9UjY4x+jVSLBz9yCHdQdpxt++1Wm24aMYOoJEUtRvZ31BUYNo1cXJjk
	 cyINYKyfpVfdnROTScwK55ntKg/GsxDLHGmNk0NuEALL6LoUpghBNq/kEppnxjOIVXxu5
	 actDlhNLb2od+mQwPDwckMivRcjr/+h1s9Mwse1UeMeSLWWuXRwbY8/s8wcpudkj91QHv
	 jsc3CJR2XkRveq2BdO1C4+5T3ZmECP+Lfkoqc9XX+B3rWjBA3isrBCGAHa6Wk+0hfUjb3
	 s8STSOTFKkvPwJQnoUmcRc0d47CQHXRVIiBdib4ZHEnIwo6SL1JvIkqaUlC0FbdgB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PqhyHvD3;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15233606A329;
	Mon, 14 Dec 2026 13:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15233606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PqhyHvD3
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E3A441476;
	Mon, 14 Dec 2026 05:52:14 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5D7183F632;
	Mon, 14 Dec 2026 05:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256337; bh=mJZvhNr15kNj17cBYCTw0UL1SS08Pa7Ac321lZ2Ht/E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=PqhyHvD3vcmiJ8DaXdCjtj+yJd8oPmCyBw1Fyqw84PVHoRoYP1uD6dj0pBEOY27fZ
	 CXNwY9v6t9MGyldzfdkZgvch9d2DmwKHcq7XhG1kApTS7VaFSqeF0cLh+KfepiOji0
	 WZt+A5ceAy06sYZRP09NybYL9Fb0wJn2tLwUrNFI=
Message-ID: <021eb1ea-12cd-4f55-8706-dad231bd58a0@arm.com>
Date: Mon, 14 Dec 2026 13:52:07 +0000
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
To: Fuad Tabba <fuad.tabba@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>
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
 <20261210110722.31693-12-steven.price@arm.com>
 <20261214085807.3421539-1-fuad.tabba@linux.dev>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261214085807.3421539-1-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 08:58, Fuad Tabba wrote:
> Hi Steven, Suzuki,
> 
> On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
> [...]
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> [...]
>> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>>
>>  	if (esr_fsc_is_access_flag_fault(esr)) {
>> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
>> +			ret = -EINVAL;
>> +			goto out_unlock;
>> +		}
>>  		handle_access_fault(vcpu, fault_ipa);
>>  		ret = 1;
>>  		goto out_unlock;
> 
> Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
> in pKVM don't take stage-2 access-flag faults either, and
> pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
> still returns 1.

Ack. I wasn't entirely sure whether pKVM could in theory handle
access-flag faults. But I'm happy to change it.

Thanks,
Steve

