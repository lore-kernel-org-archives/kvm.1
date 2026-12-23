Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992740;
	b=DSnVDUzJkmwYfGNYEdP08b1qrG25BX1C/IfREBNvhOvXdp9gtWQGF23JzrQfdnuz2tEx
	 Hlu3V3/3ay7eGhqLsnOLe6It9JgIlUMI/eoOU4bQFY2JpzOAwGj5n+v1qs6hkpyPfLfBa
	 r7Eg4H1gw1hR/wbRoWyje/g1QVPeMSBitmbpKd8lJm1WbIyfCR/HDirWA6YnJ+BjIS3Q+
	 rvHH5XnRTd5/Ws8BHRA6i+Gad1M5rVqqLKfkvs3MZ9sa94Q0veYlcJyoqa4wejO0cFw1H
	 i1O0hkbUX+ndX2PWI+2W7vxM5J3gTD8L+JC3/fabEF+NbpRRVqn02MT+DGmgNryhYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992740;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=+zpmHJb0NpkgrFB4yaDQal/XNZzKfhoKUBN4qCVkVfI=;
	b=qiGbD9tQNQe4ev8L5TCO7DEWkm71zzyw+P+9Ix3nMQsa2v9W7b5kS2jEGzDlZxlzjBLN
	 W2m7hbMpFPTW/j2YFAlRR8ihmBHisq+8eQ8emkQT9js1gIgqP9ZswKnk4B0rEFn5BIX/b
	 nxm5W5zSR5DS3n4zJDRwHSUZUeyriq+eqrgC9nMRFvEOC00Orff0+V4K6a9LdUK8s7P5h
	 mX4wVsn2fMogkkbfqzVJ4kEszQgPe3L9qm77YpNkVIRqT3nktTneEZ1Y35s8KYZJOvTVU
	 LiauX9dpSfNtUCNePNyLYTV55/jn5C/3agf36tXtWzk8wCbwE0xHkyb2VvYDvh25nUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9227F606A31A;
	Wed, 23 Dec 2026 02:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9227F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8Axj9EgMStrpW4rAA--.12199S3;
	Wed, 23 Dec 2026 10:25:36 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJDxBc0fMStrc5FAAA--.33909S2;
	Wed, 23 Dec 2026 10:25:36 +0800 (CST)
Subject: Re: [PATCH] LoongArch: KVM: Reject ONE_REG access to GSTAT and GINTC
To: Tao Cui <cui.tao@linux.dev>, zhaotianrui@loongson.cn,
 chenhuacai@kernel.org
Cc: kvm@vger.kernel.org, loongarch@lists.linux.dev, kernel@xen0n.name,
 Tao Cui <cuitao@kylinos.cn>, stable@vger.kernel.org
References: <20261222131947.1014513-1-cui.tao@linux.dev>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <6e6ea163-1e19-a5ff-18ef-5e6b9fcaab4d@loongson.cn>
Date: Wed, 23 Dec 2026 10:26:45 +0800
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
In-Reply-To: <20261222131947.1014513-1-cui.tao@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJDxBc0fMStrc5FAAA--.33909S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxWry8GF45Ar1fWr43Cr17Jwc_yoW5tr4kpr
	W7AryfCr4UKr1xW3Zag3WSgF4rXrW8trs5Ar43t3y8Ca15Jrn5AFWxKwnxWFy5JrWfJF4x
	Crsa93s3uF4qyFgCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUB0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4j6r4UJwAaw2AFwI0_Jrv_JF1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_
	Jw1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CYjI0SjxkI62AI1cAE67vIY487MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwV
	AFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv2
	0xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4
	v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AK
	xVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUc0eHDUUUU



On 2026/12/22 下午9:19, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> KVM reuses the guest CSR slots for GSTAT and GINTC to save and
> restore Root.GSTAT and Root.GINTC during vCPU context switches.
> 
> Neither CSR is registered in kvm_init_gcsr_flag(), so their flags
> default to zero.  Since _kvm_getcsr() and _kvm_setcsr() only reject
> CSRs marked with INVALID_GCSR, userspace can read and overwrite
> both slots through KVM_GET_ONE_REG and KVM_SET_ONE_REG.
> 
> On the next vCPU load, KVM writes the userspace-supplied values to
> the corresponding Root CSRs.
> 
> For GSTAT, this can leave the hardware GID inconsistent with the
> VPID assigned by KVM, since __kvm_check_vpid() only updates the
> GID when assigning a new VPID.  For GINTC, direct writes bypass
> the masking applied when setting ESTAT, which only updates the
> virtual interrupt pending bits in GINTC.
> 
> Mark both slots with INVALID_GCSR to reject direct userspace
> access.  KVM's internal accesses to these slots do not consult the
> flag table, and guest CSR emulation only checks SW_GCSR.
> 
> Fixes: 1f4c39b9892e ("LoongArch: KVM: Implement vcpu load and vcpu put operations")
> Fixes: aac656857e9f ("LoongArch: KVM: Move host CSR_GSTAT save and restore in context switch")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---
> 
> Tested on a Loongson 3A6000 running next-20261221.
> 
> Verified that KVM_GET_ONE_REG and KVM_SET_ONE_REG succeed for
> GSTAT and GINTC before the fix and fail with EINVAL afterwards.
> Access to GCFG and CRMD is unchanged.  A KVM guest also booted
> with identical serial output before and after the fix.
> 
>   arch/loongarch/kvm/main.c | 23 ++++++++++++++++++-----
>   1 file changed, 18 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/loongarch/kvm/main.c b/arch/loongarch/kvm/main.c
> index fb3dc8237499..7b7f0fca5bf4 100644
> --- a/arch/loongarch/kvm/main.c
> +++ b/arch/loongarch/kvm/main.c
> @@ -39,15 +39,28 @@ static inline void set_gcsr_hw_flag(int csr)
>   		gcsr_flag[csr] |= HW_GCSR;
>   }
>   
> +static inline void set_gcsr_invalid_flag(int csr)
> +{
> +	if (csr < CSR_MAX_NUMS)
> +		gcsr_flag[csr] |= INVALID_GCSR;
> +}
> +
>   /*
> - * The default value of gcsr_flag[CSR] is 0, and we use this
> - * function to set the flag to 1 (SW_GCSR) or 2 (HW_GCSR) if the
> - * gcsr is software or hardware. It will be used by get/set_gcsr,
> - * if gcsr_flag is HW we should use gcsrrd/gcsrwr to access it,
> - * else use software csr to emulate it.
> + * SW_GCSR and HW_GCSR identify guest CSRs emulated in software
> + * and implemented in hardware, respectively.  Unregistered CSR
> + * slots remain accessible through ONE_REG unless explicitly
> + * marked with INVALID_GCSR.
>    */
Hi Tao,

yes, this is a problem.
can we remove modification with comments to backport to stable kernel 
smoothly? The modification with comments can be added in later patch.

Regards
Bibo Mao
>   static void kvm_init_gcsr_flag(void)
>   {
> +	/*
> +	 * KVM uses these slots to save and restore Root.GSTAT and
> +	 * Root.GINTC during vCPU context switches.  Keep them
> +	 * inaccessible through ONE_REG.
> +	 */
> +	set_gcsr_invalid_flag(LOONGARCH_CSR_GSTAT);
> +	set_gcsr_invalid_flag(LOONGARCH_CSR_GINTC);
> +
>   	set_gcsr_hw_flag(LOONGARCH_CSR_CRMD);
>   	set_gcsr_hw_flag(LOONGARCH_CSR_PRMD);
>   	set_gcsr_hw_flag(LOONGARCH_CSR_EUEN);
> 

