Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167415;
	b=KrWwdqhBq+09iOL2jOvjZg+NbKdmEHu3Y+PCPm4qIYKsfz0LVB8NSHTtnlkvi1o2OobH
	 TquebHNwab3q3dnD6pnd484abcYUmZxZWjViUir0E/oFcUWDceKSJDWQrBCdlx633zLFJ
	 23+dUT1KImG9BAKnYqjyEc0TmWmiy2DvtYhgwDdwXaFlN04/ncutkq3ezV3UHqIMcP50i
	 fUMrrVEzUJOC3OZQJGvINZOmxvxuHLYTY1FpUfjj13IK5BybbhV2mC/UiAAyhQ5cAtORV
	 sfV1YAYCXsJ/kuf38iMlumU7Ljeq+CiHVLWqPZfX1neCGsfLtYH6OThITEALnvPVTRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167415;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=axBIUmxfurG10DuwgzjqHFjX7xMk2NKEjRHc0t1OOW8=;
	b=KT87nw2fJ90iHzYMo0toU2Rju00awYFJ7ise23WkTfM2BJbieRBQgFzkOjJLFYF1ZkJX
	 iIGxq+L1oC+fCjVHJ2W5LaMhm0g45dlo5elh0MwKSSjtpmFbVAK90ELW7H42N05m4yljT
	 DhSW6k0Bd63MV4Diy30gEVw3q/wZBKYrK8MjMsFdsW6Istbt4+mJ0oipIfVSYJFDFudWC
	 r4x2p77r0TO0QdEU9I8BBffubIy2ri5klrQjRPGL8Yl8tPyzyC7sk6jmYROHzb62OH8fe
	 8f6ZIMpSX505VdJ7FPS+2AqS8LAzloAzeZ00ZzNOhqvd8KtgfjIqv2SZ/b21smIUoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jqqsgpXM;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C10D606A320;
	Tue,  1 Dec 2026 23:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C10D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jqqsgpXM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7216D1570;
	Tue,  1 Dec 2026 15:23:30 -0800 (PST)
Received: from [10.57.33.131] (unknown [10.57.33.131])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9CC923F632;
	Tue,  1 Dec 2026 15:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796167413; bh=cw/SV8p5usdG7vZLNZ/k6gQRF6Vk/d+QkkmO5gue1yM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jqqsgpXMnYErcNmA96i1ZxW220VHmEYDVQ9Kd064sPfdwlnPV2/2v2o5DvzcpTFVV
	 wfRBTYU+3/djLSZB8TR6QLbdVwRWutlChwfi/vt9919sT/DDWmr8lMJrVBG51CdT3q
	 UJCRwy9VsIM74EkcE7HTQ4yNQEVMdDxKotVnkoa8=
Message-ID: <75159452-686e-426d-8527-e96fbd7c92db@arm.com>
Date: Tue, 1 Dec 2026 23:23:27 +0000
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
Subject: Re: [PATCH v5 09/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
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
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-10-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261130142534.219108-10-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:25, Steven Price wrote:
> Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
> supporting private memory. This also enables gmem_in_place_conversion
> for arm64. Guest_memfd slots are therefore marked gmem-only even for
> non-Realm VMs, but non-Realm private-memory requests fail the VM check.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


> 
> ---
> Changes since v4:
> - Split private-memory capability advertisement from Realm memslot checks.
> ---
>   arch/arm64/include/asm/kvm_host.h | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 3ddeddfacd06..55673d08e3eb 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -1607,6 +1607,8 @@ struct kvm *kvm_arch_alloc_vm(void);
>   
>   #define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor == VM_REALM)
>   
> +#define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
> +
>   #define kvm_has_mte(kvm)					\
>   	(system_supports_mte() &&				\
>   	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))

