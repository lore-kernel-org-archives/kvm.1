Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586064;
	b=3YgywB7aFOgn3SHo1tusoSbljUA9B7U33/c7nYOvyw4OXy+KyeZN1dWKZkcM2Xq12jTi
	 FVpyXbWhhCZMGw4XHiyRqjlhNw8k7++JlvqEFT3DE2GVLCfv+OR2aniVOA17E8S3H+Q3X
	 RjWFHljYxllC4sHzzQp30G1HMqzMfxaEijWqxS/a9q0DIcPtMCxNy67YPqfc3WMt8hFXd
	 vik9TTdph0FREpBNktpunum4ACoBCVpDQCq16ePgRYjqlwl75Fki84LoNXgvxPf5Hnkqs
	 iltK/dBpn/6PiCKo4AjhZnCeYAV/YN03vyDKfBfaid4JZ91/eDEkgwra4pdZwDKDvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586064;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VYxhqYugsmgDE68XViUA70I6CdmrkcT7PO84Y8oXmWc=;
	b=Fe28Hid3aqICOd9ob7jRCaai7VV1No4QKvoRD63Zsu8IpfUJc8AsrXpSRm4CE/6GcDYd
	 vrd78r6Pi6al11hdtelMAsSOESKLJE+JVyP9HPqnSt3Z00a8hn+jY0VxHnP+F622HrCkl
	 KGUJxlcVojn67VinQndCdZNvkddKOAiBsiiCLBxzrrG/SuQ/R3cF+E/OnqJzrKE+O4yjW
	 BAL3rxaWe7vzphK1ViVf+kOWIZVOTFsYrAGqoOvdSDEaXk+15kmi92PU8C+KcyvMXCooh
	 LCkV3ioH6wnY1yWxFcg6Jqesa9qVLeM8QcQ43impFE3NyRyS5TkR9ejczNT8IcH6qtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TEOOm8KY;
	arc=none smtp.remote-ip=95.215.58.133
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BE1606A31F
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 19:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TEOOm8KY
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4c32oRo9iZQZQIeF/z0DimaCf49CBSQmWPQu0c0PUEs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796586060; v=1; x=1797190860;
 b=TEOOm8KYgEcWobHkcYq42wnHRc5s4CfKQMuBUznu0xp4CK5L2pSiwMBspiTB6SLp0h3zlwfQ
 TK+aZ9aLGavRWxgGTCzln72WT33IIsFiLulRFvD0xuMIJi+W4iBnc9BWn2AYa3eRDRrD9ofo/XS
 VrOKZ+xaXDcJ7UyV2eels5q8=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89913b8bf3d4066c;
	Sun, 06 Dec 2026 19:41:00 +0000
X-Mizu-Trace-ID: 89913b8bf3d4066c
X-Migadu-Flow: FLOW_OUT
Message-ID: <02d2d545-7acd-447d-bd2d-3182d43bc77b@linux.dev>
Date: Sun, 6 Dec 2026 20:40:55 +0100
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
Subject: Re: [PATCH 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock when
 yielding
To: Anup Patel <anup.patel@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org,
 Sean Christopherson <seanjc@google.com>
References: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/6/26 14:26, Anup Patel wrote:
> From: Kyle Zeng <kylebot@openai.com>
> 
> When unmapping a GPA range, flush TLBs for the processed GPA range *before*
> dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure other
> MMU operations will either see the present stage-2 PTEs, or can rely on any
> references to the old PTEs being fully zapped.
> 
> E.g. if a MMU notifier invalidation event runs while the zapping task
> has dropped mmu_lock and yielded, then the MMU notifier task observe
> the missing PTE and return without issuing its own TLB flush, resulting
> in a use-after-free (if the to-be-invalidated page was freed or moved).
> 
> Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kyle Zeng <kylebot@openai.com>
> [sean: rewrite changelog and drop the comment]
> Signed-off-by: Sean Christopherson <seanjc@google.com>
> [anup: updated kvm_riscv_mmu_iounmap()]
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> ---
>   arch/riscv/kvm/gstage.c | 9 ++++++++-
>   arch/riscv/kvm/mmu.c    | 5 ++---
>   2 files changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c19ca18..8e011fe74977 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -480,8 +480,15 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
>   		 * If the range is too large, release the kvm->mmu_lock
>   		 * to prevent starvation and lockup detector warnings.
>   		 */
> -		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
> +		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end &&
> +		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
> +			if (flush) {
> +				kvm_flush_remote_tlbs_range(gstage->kvm, start >> PAGE_SHIFT,
> +							    (addr - start) >> PAGE_SHIFT);
> +				flush = false;
> +			}
>   			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
> +		}
>   	}
>   
>   	return flush;
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index e92d564f9c77..aa42876ce487 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -94,11 +94,10 @@ void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
>   
>   	write_lock(&kvm->mmu_lock);
>   	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> -	write_unlock(&kvm->mmu_lock);
> -
>   	if (flush)
>   		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
>   					    size >> PAGE_SHIFT);
> +	write_unlock(&kvm->mmu_lock);
>   }
>   
>   static bool need_topup_split_caches_or_resched(struct kvm *kvm, int count)
> @@ -211,10 +210,10 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>   
>   	write_lock(&kvm->mmu_lock);
>   	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> -	write_unlock(&kvm->mmu_lock);
>   	if (flush)
>   		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
>   					    size >> PAGE_SHIFT);
> +	write_unlock(&kvm->mmu_lock);
>   }
>   
>   static void mmu_split_memory_region(struct kvm *kvm, int slot)

Hi Anup,

LGTM,

Reviewed-by: Clément Léger <clement.leger@linux.dev>

Thanks,

Clément

