Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213672;
	b=tJTjmMM0xPjjiSXmaBc2xf5Gab6KeJnkZ5cJZ/pHrVrbHrvghxFQ84LTJLDUyZ6OLBMA
	 goUiLwsRf4g5H7sT+g9zel9wdqUNNv5bO1LigUZk1XwflTjwNBI+l1yXCHo4fe5BkT+OR
	 JvL+zBYm0K3q6wRRlOoCLS3SM5qjJZrwEDXoJiB2EkBxX6oL9B+UmplhtSoXtntiljbmg
	 YbIyOwCC3NUDUYhyBYGtJrrxzuh4ndmcuc3/z84OdTsQBe8QeF4pq8r7bQeMLJpUTwkZJ
	 MOxeJ899Xrz2pxlwg+2+QRDtf0cQfcsBNmPGznRbHibkeCYzZgAu4y8FGylUPJagbAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213672;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=Bl5RAkun2ycDdT/XkPxl+ETS2CdkXu39Ebj8Ek9csPQ=;
	b=qstls5WB04ptwPOUMrkSbH4ov02uNeYrS97HAYS/RTXB8rbJognNmwm1cT/UqLW2vi+O
	 AhXWS+UQdUF1SeVpVcXGZZGfkqtw0wiFQiFbGoKwPhnesm9iX+ahnVkowXZvSai3CvDTo
	 gku4o7gq5ip0HIya51fOsk9UxA21LV/mMcNZboMuwx7/tqivUBn1psghs6U//IN6jtciS
	 nlXR+zMoo1pMoFLeCJ3TLHIhRbj1gHyxDsUWOXGGGnmt1M+CMmkEQ4VCmvYKcxU+Ste2p
	 OT9v/38D0X5hXfjwxP5WGfJLiKjjTMhdK1fI8I/iRAFxK3vX21Dm8nBEqoEa6mNumkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE712606A327;
	Mon, 14 Dec 2026 02:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE712606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8CxvtLeTR9reUQoAA--.5137S3;
	Mon, 14 Dec 2026 10:01:02 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxFs3bTR9reoo8AA--.60830S2;
	Mon, 14 Dec 2026 10:01:02 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Delete the `kvm_is_ifetch_fault` function
To: Xianglai Li <lixianglai@loongson.cn>, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org
Cc: Tianrui Zhao <zhaotianrui@loongson.cn>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <66f730d6-ed2d-4e8b-e87d-1f0142f50a6b@loongson.cn>
Date: Mon, 14 Dec 2026 10:02:05 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210090206.3696467-1-lixianglai@loongson.cn>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxFs3bTR9reoo8AA--.60830S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7tw15uw1fXF4fWry5Xr45twc_yoW8KFy8pa
	43Ca1kGr48Kr95tr9rtw4DurWYvr4kKr1Iga4UK395ZrsIv3s5tr4rK3s2vFZ8tay0qF4I
	gF4rKFnYva1jy3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
	AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8j-e5UU
	UUU==



On 2026/12/10 下午5:02, Xianglai Li wrote:
> The exit occurs during the second MMU, at which point badv is a GPA while
> pc is a GVA. In the host model, it is difficult to obtain whether page
> table mappings exist for the GVA and GPA, and thus we cannot determine
> whether the current problem is caused by instruction prefetch. Therefore,
> the original invalid flow needs to be removed.
> 
> Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
> ---
> Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
> Cc: Bibo Mao <maobibo@loongson.cn>
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: WANG Xuerui <kernel@xen0n.name>
> 
>   arch/loongarch/include/asm/kvm_host.h | 12 ------------
>   arch/loongarch/kvm/exit.c             |  6 ------
>   2 files changed, 18 deletions(-)
> 
> diff --git a/arch/loongarch/include/asm/kvm_host.h b/arch/loongarch/include/asm/kvm_host.h
> index b0692f89b243..957f50a6f186 100644
> --- a/arch/loongarch/include/asm/kvm_host.h
> +++ b/arch/loongarch/include/asm/kvm_host.h
> @@ -339,18 +339,6 @@ static inline void update_pc(struct kvm_vcpu_arch *arch)
>   	arch->pc += 4;
>   }
>   
> -/*
> - * kvm_is_ifetch_fault() - Find whether a TLBL exception is due to ifetch fault.
> - * @vcpu:	Virtual CPU.
> - *
> - * Returns:	Whether the TLBL exception was likely due to an instruction
> - *		fetch fault rather than a data load fault.
> - */
> -static inline bool kvm_is_ifetch_fault(struct kvm_vcpu_arch *arch)
> -{
> -	return arch->pc == arch->badv;
> -}
> -
>   /* Misc */
>   static inline void kvm_arch_hardware_unsetup(void) {}
>   static inline void kvm_arch_memslots_updated(struct kvm *kvm, u64 gen) {}
> diff --git a/arch/loongarch/kvm/exit.c b/arch/loongarch/kvm/exit.c
> index 3b6daa946c76..d661593abefe 100644
> --- a/arch/loongarch/kvm/exit.c
> +++ b/arch/loongarch/kvm/exit.c
> @@ -684,12 +684,6 @@ static int kvm_handle_rdwr_fault(struct kvm_vcpu *vcpu, bool write, int ecode)
>   		if (write) {
>   			er = kvm_emu_mmio_write(vcpu, inst);
>   		} else {
> -			/* A code fetch fault doesn't count as an MMIO */
> -			if (kvm_is_ifetch_fault(&vcpu->arch)) {
> -				kvm_queue_exception(vcpu, EXCCODE_ADE, EXSUBCODE_ADEF);
> -				return RESUME_GUEST;
> -			}
> -
>   			er = kvm_emu_mmio_read(vcpu, inst);
>   		}
>   	}
> 
> base-commit: 2076c0591c1f232f3c1e6ce047f189bcf59610b4
> 
Reviewed-by: Bibo Mao <maobibo@loongson.cn>

