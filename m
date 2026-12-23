Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016453;
	b=RI58mj5ZezjPygx6MbPeKuFlsX9YFIHiV6K2hyugc3Mwn+N7y/6ErccWeftvY9+C4ybC
	 67LPi2128arQ5nj3Q1FfaOcZVtQYF8Y/dsJRwu0jyIbekH0dy27Y/KYEdsFKCi/nc9EQ0
	 2l6Aoz8FP9C+lvspSm5PerMkwu89s+6dMReYnqkR7xWr2pd2l0Mb6LO94/RqaLv+LZuhm
	 bWyl3ehjXVByGQts1x1K+F4wYZO3GrhFNt9BTA9Qm/uV187QMjGrP3+ujrTXCFDldJM0j
	 pFDl+acRWO83sgQMZxh6BcNkPsa0Mn3Fr6MEjbE7tpMwAurGVmmXI3BvXhnVSaKoyew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016453;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Language:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=ShDaq4xMkniRiASRx6AIjrSq3fJeQdUr/UeNf/rszsk=;
	b=AkdbjIUuNAcN+WMsZRQUOtE0Xt8v7w82PwzlAmDuqNDnifjrneiKo2BWI7ksn94NxHR6
	 vmwzENaRO9QFYoAJXDBmzgNktFOFEY5vW96IfBD8eVWmYb733M0MZoy7n6YGNF6GaU92E
	 /fGBkBrtSueLP7P7tHwEVtLBBMKCq6sLUv09RJVuT6UFhPjLZzB68srgNIHRq+EkwQ+SC
	 tGLfP2v+e2s5A0PJ/ySVBTUOStlGoTyMSeDTAtK68axGRqSU1l+y6ZJHsidkNNsmuULsV
	 vCTpbLvsKPFtn2/EqZuHS6rckjmIr3hg8HjZlwrlEnT5jmo/c4XPjttespZ7e3UUEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4008D606A333;
	Wed, 23 Dec 2026 09:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4008D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.62])
	by gateway (Coremail) with SMTP id _____8AxYdHAjStr2IUrAA--.12465S3;
	Wed, 23 Dec 2026 17:00:48 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxtMy8jStra7JAAA--.35378S2;
	Wed, 23 Dec 2026 17:00:47 +0800 (CST)
Subject: Re: [PATCH v2] LoongArch: KVM: Reject ONE_REG access to GSTAT and
 GINTC
To: Tao Cui <cui.tao@linux.dev>, zhaotianrui@loongson.cn,
 chenhuacai@kernel.org
Cc: kvm@vger.kernel.org, loongarch@lists.linux.dev, kernel@xen0n.name,
 Tao Cui <cuitao@kylinos.cn>, stable@vger.kernel.org
References: <20261222131947.1014513-1-cui.tao@linux.dev>
 <20261223082126.1083046-1-cui.tao@linux.dev>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <d65e108c-342a-7f58-de49-48990e1697b3@loongson.cn>
Date: Wed, 23 Dec 2026 17:01:54 +0800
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
In-Reply-To: <20261223082126.1083046-1-cui.tao@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxtMy8jStra7JAAA--.35378S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxWry8GF45Ar1fWr43Cr17Jwc_yoW5Cr1xpr
	ZrArW3Ar4UKr18J3ZYg3WSgF4rWrW8GFs5ArsxtFWUC3W5Jrs8CFWxKwnrWFy5J3yfJF4I
	9FsY93s7uF4DAacCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUB2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	XVWUAwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI4
	8JMxk0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4s2-UUUUU



On 2026/12/23 下午4:21, Tao Cui wrote:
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
> Changes in v2:
> - Leave the existing comment above kvm_init_gcsr_flag() unchanged
>    to ease stable backports (Bibo Mao).
> 
> Tested on a Loongson 3A6000 running next-20261221.
> 
> Verified that KVM_GET_ONE_REG and KVM_SET_ONE_REG succeed for
> GSTAT and GINTC before the fix and fail with EINVAL afterwards.
> Access to GCFG and CRMD is unchanged.  A KVM guest also booted
> with identical serial output before and after the fix.
> 
>   arch/loongarch/kvm/main.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/arch/loongarch/kvm/main.c b/arch/loongarch/kvm/main.c
> index fb3dc8237499..ab3710a63939 100644
> --- a/arch/loongarch/kvm/main.c
> +++ b/arch/loongarch/kvm/main.c
> @@ -39,6 +39,12 @@ static inline void set_gcsr_hw_flag(int csr)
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
>    * The default value of gcsr_flag[CSR] is 0, and we use this
>    * function to set the flag to 1 (SW_GCSR) or 2 (HW_GCSR) if the
> @@ -48,6 +54,14 @@ static inline void set_gcsr_hw_flag(int csr)
>    */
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
Reviewed-by: Bibo Mao <maobibo@loongson.cn>

