Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032843;
	b=rsU5pzUhANMTHSQVPGXo2oyGxufAcPfNNIWLLyCHR+3eo6zFliKHKJB8SzXhEuzkFgpY
	 15Q48WyLrzHJ2bsS2KXNIfxUArn7OjE2HI3G3MvNBiwi46iXZah6ngRkmCL8GIPuAsod4
	 efp40SPAfXIczzDnvPjvKn7OOCwX84ysAe7xocO9eiA7klvL4eQOK9GnsXRveJKsQChAq
	 5xAexjZS2EgMZE2aL8Mt71jJCYkVFqKn0mial0qEWjwzpORND/OnA2NAi+bZhqqEGeyTd
	 LO6dkxeTPYK2vo2hsVXJpvhffRfFcCXyx6bM8wlSfAUczzVozwOYRSvAY1JFti+mBdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
	b=niWbwrf6+WSLomq3qfJ8eOcGZBWQy7yLJ1Gs0VO0JgVPek0x0fYPnnL/nn68us4GbYue
	 gZfflG86YdbIeCtJFC71cWUG9+dS3dfvCpNbFE1rsw3rQlvDpKX4I5OLqD2CNOD4jgqw7
	 xGjbxViq/MLrFaDWUUa19B0ScqHaaZOeBtb4KGkH/WYApfYpJWmBVmBXTugDctyc0SPbY
	 jwFE+GHqAGmdpxcgxvLzj3LfBBHyBIsc8F1xbTzhhG+l4mnAVGN14L9nBq/xiP2AjIUR/
	 9LhH9evCld9afsvcyjsveOsgC9W79ipSQeTdilAK6H48CMZFAKrkB5hcR4b/xOCdVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClUpMkwr;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC490606A31F
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 13:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC490606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClUpMkwr
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so838406a12.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 05:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032842; x=1798637642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
        b=ClUpMkwrZKYgsbeSB0exwqcY3Kyu+Nrejuc8sbq8YC2KODlUqsxKUvtguRc3d5tS9Z
         FLqNaWo13MqQjwqCZX1WcD9daQAF+zMp5syXhwddqI5HwZGCkOhZQtcrildX6CH6oqOb
         VOYLx3A4ymDDwY2chDQ6cAv/P8e6jOVHQjtcx+QQlP0afD4GL6zstufjXwR8gtY9Axy0
         K4+nDxAgCAtpPPiHVBTI8TlyVpVxwCrKJsZNcRUv/G/Acm9YGRrYQGH8k3NcxG/h+aKg
         BT3RNLQbTaPAol43Bu3ymup9iVLPcC5+OIogJM0u7QZLigudAfdkiW4/AeeV0zxtbXlP
         GCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032842; x=1798637642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfuSIgbSQduJPjtKuCUCUoH5eMFZWmL0SsuYwnl9Apw=;
        b=inPs8eG2TQAmIgvtueRbnra16tJ46CeNK4mnQNN+vUGk8Sc4Ga3jWb7EpR3LhB5bf0
         4PfaYvDYmEjfzzTUkD9g2yvIp802WIRaT9lDwqtO1lMMiByp/tjrXEossp6YnMBoEwYQ
         cD3rvi/Ufa2iq1lo/A9iqK65QgKi2SlX+9WbbbG8E6QUnWltb/WD0Ah3Z/mYRfc2qWh9
         lH+uFT4G1Xg1okmj6N6ZAZJUHWrWqoNFW+bs1+cCDr8kO61+AOQ/KV9hqC6vhETuUUHz
         Ah+qFR7NetBDNuTI2YpLW3NUOrRSyjyU0ZKp0+MhRC39eaqWKY3559Ze7W0vIBdApvOo
         APnQ==
X-Forwarded-Encrypted: i=1; AL+hErGfoqJcGtc9bQn1lleNbb+rs5IaGadD4pfn+LilVgKkpiT4vBINS7MdZATTyMmhdhWzQvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfAxj+k671N3VGXPKY/ZT+Xy1gNSJsYMzKvq46vgn4ZWyYw4wN
	kYMY8P7R18sq5FNOIFVhTUWZw94/0YtwNYD6JMvKlhxsn22dmBmoEgR3
X-Gm-Gg: AZFdTZcWHhZ79b7swmZ+12SEz3hVRG5okqKLuzN8u/hBp42FB7HPSb2Q1MJ81yyIkTx
	aRgcYVpp9nBzRhlWtVmZagOkznPpuut1I/8B9wruhE69kFSgl8qCkEbIKaceTf9pRhDk+ZrzWfe
	4/dl3lOxpyRfF48v08dluBsir+SAyKKlULYRKzvfY5NfIxszyqWAQgQS9/oQYwAvMOtRDzKRJyj
	wZ+lOTjTZinCLqF2Swgali4mHL/91bWQGBnSfLRA0D7rSfcrmvVHXnjzK9fL3z+Xq1F5iliVUnO
	9zykABKa1NkOHvm7ewE09v54MHG/5ZFH/mYlU3IvFfu6zLi8eMGERQ+aRqdkkl0uoZvbIg/uw4l
	1R0OL6pLAouL3k2FNNbEDTYnU2jzDUbinpDo3awqOmYRNFKu2UeHkNxY94czxuM0QzWETGUH009
	KPZ4syN50lDiS+81WTZjR8bZXMZCHcM6ikX5OHQuVlvrE2Cf9Mz4hrOWfYhW6iweuICanB0c6xE
	1z94NTWRDC3UQ88k4eiMJrWTrS5pM/P4hOy3kMFIBWAXqG5d/HMk30gT/+9KCwR3ZAWPCwZbRUb
	+GMz2u6BzAA34vknMP/6hpIHezdMrvFlR74vI43zBzFKs4uqoVd627PnsTD4+apGVXm3Y8MGhS0
	7KTNLyw==
X-Received: by 2002:a17:90b:3c83:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3bbbb8df971mr4158486a91.53.1798032841883;
        Wed, 23 Dec 2026 05:34:01 -0800 (PST)
Received: from [192.168.255.10] ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm9256204a91.3.2026.12.23.05.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:34:01 -0800 (PST)
Message-ID: <61f10312-1d0e-47e8-bb50-816185659642@gmail.com>
Date: Wed, 23 Dec 2026 21:33:58 +0800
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
Subject: Re: [PATCH] KVM: arm64: selftests: Don't test invalid values for NV's
 view of ID_AA64DFR0_EL1.DoubleLock
To: Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>, Joey Gouly <joey.gouly@arm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Oliver Upton <oupton@kernel.org>,
 Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>,
 kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261211131212.2774048-1-maz@kernel.org>
Content-Language: en-US
From: Like Xu <like.xu.linux@gmail.com>
In-Reply-To: <20261211131212.2774048-1-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 9:12 PM, Marc Zyngier wrote:
> Since 49da9872a6a6f ("KVM: arm64: nv: Don't erroneously claim
> FEAT_DoubleLock for NV VMs"), we accept userspace claiming that
> FEAT_DoubleLock is implemented even if we don't support it with NV
> (and blindly ignore the invalid value write).
> 
> As a result, set_id_regs fails at the very first hurdle, once more
> proving that *nobody* runs these tests for real.
> 
> Nonetheless, and in anticipation of even more brokenness, let's
> create differenciated check-lists for EL1 and EL2, and exclude
> ID_AA64DFR0_EL1.DoubleLock from the EL2 list.
> 
> Similarly, ID_DFR0_EL1 is dropped from the EL2 testing, as we are
> not in the parallel universe where AArch32 and NV actually coexist.
> 
> Signed-off-by: Marc Zyngier <maz@kernel.org>

Tested-by: Like Xu <likexu@tencent.com>

> ---
>   .../testing/selftests/kvm/arm64/set_id_regs.c | 49 ++++++++++++++++---
>   1 file changed, 43 insertions(+), 6 deletions(-)
> 
> diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
> index 1d2cc25cb3f4c..2d153c8e251ed 100644
> --- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
> +++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
> @@ -84,6 +84,17 @@ static const struct reg_ftr_bits ftr_id_aa64dfr0_el1[] = {
>   	REG_FTR_END,
>   };
>   
> +/*
> + * The NV handling of this register accepts an invalid value for
> + * DoubleLock, as per 49da9872a6a6fa. Don't test this field.
> + */
> +static const struct reg_ftr_bits ftr_id_aa64dfr0_el1_nv[] = {
> +	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, WRPs, 0),
> +	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, PMUVer, 0),
> +	REG_FTR_BITS(FTR_LOWER_SAFE, ID_AA64DFR0_EL1, DebugVer, ID_AA64DFR0_EL1_DebugVer_IMP),
> +	REG_FTR_END,
> +};
> +
>   static const struct reg_ftr_bits ftr_id_dfr0_el1[] = {
>   	S_REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, PerfMon, ID_DFR0_EL1_PerfMon_PMUv3),
>   	REG_FTR_BITS(FTR_LOWER_SAFE, ID_DFR0_EL1, CopDbg, ID_DFR0_EL1_CopDbg_Armv8),
> @@ -232,7 +243,7 @@ static const struct reg_ftr_bits ftr_id_aa64zfr0_el1[] = {
>   		.ftr_bits = &((table)[0]),	\
>   	}
>   
> -static struct test_feature_reg test_regs[] = {
> +static struct test_feature_reg test_regs_el1[] = {
>   	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1),
>   	TEST_REG(SYS_ID_DFR0_EL1, ftr_id_dfr0_el1),
>   	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
> @@ -248,6 +259,24 @@ static struct test_feature_reg test_regs[] = {
>   	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
>   };
>   
> +static struct test_feature_reg test_regs_el2[] = {
> +	TEST_REG(SYS_ID_AA64DFR0_EL1, ftr_id_aa64dfr0_el1_nv),
> +	TEST_REG(SYS_ID_AA64ISAR0_EL1, ftr_id_aa64isar0_el1),
> +	TEST_REG(SYS_ID_AA64ISAR1_EL1, ftr_id_aa64isar1_el1),
> +	TEST_REG(SYS_ID_AA64ISAR2_EL1, ftr_id_aa64isar2_el1),
> +	TEST_REG(SYS_ID_AA64ISAR3_EL1, ftr_id_aa64isar3_el1),
> +	TEST_REG(SYS_ID_AA64PFR0_EL1, ftr_id_aa64pfr0_el1),
> +	TEST_REG(SYS_ID_AA64PFR1_EL1, ftr_id_aa64pfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR0_EL1, ftr_id_aa64mmfr0_el1),
> +	TEST_REG(SYS_ID_AA64MMFR1_EL1, ftr_id_aa64mmfr1_el1),
> +	TEST_REG(SYS_ID_AA64MMFR2_EL1, ftr_id_aa64mmfr2_el1),
> +	TEST_REG(SYS_ID_AA64MMFR3_EL1, ftr_id_aa64mmfr3_el1),
> +	TEST_REG(SYS_ID_AA64ZFR0_EL1, ftr_id_aa64zfr0_el1),
> +};
> +
> +static struct test_feature_reg *test_regs;
> +static int nregs;
> +
>   #define GUEST_REG_SYNC(id) GUEST_SYNC_ARGS(0, id, read_sysreg_s(id), 0, 0);
>   
>   static void guest_code(void)
> @@ -457,7 +486,7 @@ static void test_vm_ftr_id_regs(struct kvm_vcpu *vcpu, bool aarch64_only)
>   	memset(range.reserved, 0, sizeof(range.reserved));
>   	vm_ioctl(vcpu->vm, KVM_ARM_GET_REG_WRITABLE_MASKS, &range);
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
>   		u32 reg_id = test_regs[i].reg;
>   		u64 reg = KVM_ARM64_SYS_REG(reg_id);
> @@ -649,7 +678,7 @@ static u64 reset_mutable_bits(u32 id, u64 val)
>   {
>   	struct test_feature_reg *reg = NULL;
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		if (test_regs[i].reg == id) {
>   			reg = &test_regs[i];
>   			break;
> @@ -791,7 +820,7 @@ static void test_reset_preserves_id_regs(struct kvm_vcpu *vcpu)
>   	 */
>   	aarch64_vcpu_setup(vcpu, NULL);
>   
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++)
> +	for (int i = 0; i < nregs; i++)
>   		test_assert_id_reg_unchanged(vcpu, test_regs[i].reg);
>   
>   	test_assert_id_reg_unchanged(vcpu, SYS_MPIDR_EL1);
> @@ -855,7 +884,7 @@ static void test_idreg_frozen_after_failed_run(void)
>   	 * finalization, so that a rejection means the registers are final
>   	 * rather than the value being invalid.
>   	 */
> -	for (int i = 0; i < ARRAY_SIZE(test_regs); i++) {
> +	for (int i = 0; i < nregs; i++) {
>   		const struct reg_ftr_bits *ftr_bits = test_regs[i].ftr_bits;
>   		u32 reg_id = test_regs[i].reg;
>   		u64 reg = KVM_ARM64_SYS_REG(reg_id);
> @@ -934,6 +963,14 @@ int main(void)
>   	vcpu = vm_vcpu_add(vm, 0, guest_code);
>   	kvm_arch_vm_finalize_vcpus(vm);
>   
> +	if (vm_supports_el2(vm)) {
> +		test_regs = test_regs_el2;
> +		nregs = ARRAY_SIZE(test_regs_el2);
> +	} else {
> +		test_regs = test_regs_el1;
> +		nregs = ARRAY_SIZE(test_regs_el1);
> +	}
> +
>   	/* Check for AARCH64 only system */
>   	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64PFR0_EL1));
>   	el0 = FIELD_GET(ID_AA64PFR0_EL1_EL0, val);
> @@ -942,7 +979,7 @@ int main(void)
>   	ksft_print_header();
>   
>   	test_cnt = 4 + MPAM_IDREG_TEST + MTE_IDREG_TEST;
> -	for (i = 0; i < ARRAY_SIZE(test_regs); i++)
> +	for (i = 0; i < nregs; i++)
>   		for (j = 0; test_regs[i].ftr_bits[j].type != FTR_END; j++)
>   			test_cnt++;
>   

