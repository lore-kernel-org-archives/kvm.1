Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458871;
	b=ciqQzCAeleQGAlPUy6oZM57XtAzrXnt+NjHW73lIarbsKx1L2Bsw3OLYMzMSnq1fiQWl
	 ImMky9J6Y4uo9UTsD3dadDLsJYoLejcuu50+b555ux1x1ddIB4QVvKrVtDhd+1X7Ny01B
	 zV0mpV191KJxc8nVmI69ym2LjiJP1s6swzqEH8jGQKOPprvDqMH8Aojg2fAGzNgYVeS6e
	 kzLIEAuBG9//XPxXPgz+I1s2Lf6lXzjptAa9V4YLoa+hucuX69dqdXKpFNYSoicmGETJ/
	 v8DJS7OSvYKtBalEZJJdYPGqdr+zpWpWtT3pUmniXN1k22XgzOfcUw8mh/YmFN9kIZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458871;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UNbgyYFNdj5jgPTrgEv5iHldVPxHCTbQVR2DdNiyOiw=;
	b=gASLmigZmkMkzYR6fU1p5oDwPxzBchAjDJPZW+LJoJ5R0T1xS1xP2TxciDL3non7xeQb
	 I/wuPS/6Y7Mmw850Inho9zf0xOXaU75ggHxRB0UKvuis+7VxBTQLk2jqmAZwnQUeyMtze
	 4+tbMiGEiLT81lQzh5ddOp2PZF/14aEF7/En4rb3YrUsxl7snRfop2cavAV9Lu43qVQTJ
	 /nU45tLw/zhdRM0rooCqqV+qEnu4zBebHEgBHhkW8tyb8MJg+GWYawwRGug8XcQr4Rl/u
	 VlfA8moq2IXyzruA6wIwUa/7Fle6fFoDgkI3GZ7520wZrwCG/IE8cfdEpSzv/5naKSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QBX5Bd+b;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85C02606A33E;
	Wed, 16 Dec 2026 22:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C02606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QBX5Bd+b
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 029301476;
	Wed, 16 Dec 2026 14:07:47 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 482943F628;
	Wed, 16 Dec 2026 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797458869; bh=YXb5dN8JU6aBKPt2CBCwJWX2esJ7IRPUYkmPGlLI/ZQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QBX5Bd+bvJFCmhlqH88v4+yjoWorFw03zNZoxSVikKOkZmjl14pYbyc8KxNxFEPXj
	 EAEUS5lwpy1DJxAYu4xGB7h0qxZCMQYXxwHER+rETUC9PpqlE/IcNvyW15sUhmGSwq
	 Rr7j43n6296N6R9mSJ4iNrgnNLoQio9Fr0Awry6c=
Message-ID: <8a8db10c-38e5-4b0b-9f73-7546b7d08fd7@arm.com>
Date: Wed, 16 Dec 2026 22:07:44 +0000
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
Subject: Re: [PATCH v8 01/12] KVM: arm64: Reject stage-2 access flag faults
 for protected VMs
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
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-2-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261216161749.161009-2-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 16:17, Steven Price wrote:
> Protected VMs do not use stage-2 access flags. Reject an unexpected
> access flag fault before calling handle_access_fault(), which cannot
> make the mapping young for pKVM and would otherwise report the fault as
> handled.
> 
> This applies to both pKVM and CCA realms, so establish the common
> behavior before introducing realm stage-2 MMU operations.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


> ---
> New patch for v8
> ---
>   arch/arm64/kvm/mmu.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..0607ee9dc5d2 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2562,6 +2562,11 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>   	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>   
>   	if (esr_fsc_is_access_flag_fault(esr)) {
> +		/* Protected VMs have no stage-2 access flags. */
> +		if (WARN_ON_ONCE(kvm_vm_is_protected(kvm))) {
> +			ret = -EFAULT;
> +			goto out_unlock;
> +		}
>   		handle_access_fault(vcpu, fault_ipa);
>   		ret = 1;
>   		goto out_unlock;

