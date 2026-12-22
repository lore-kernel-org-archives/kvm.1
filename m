Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958385;
	b=IUGZLlG7KUQfptph/fcmjUBbrX/qRBZB+aPLy4Pu/Ba8FKSTWv7hb8XzDIXTgN0MIbVQ
	 1rbFJ5FfmhqJHLlRSOV5Am/6fNtVY5d1vFQrg9tcmNhHyyeQf4LkQCq3TmdJ7p4DveQGt
	 T4aIQhIJHkFEvWjiiAFPnbtMKKQQJM1oerBAtMv6anejFgqA18XeqI7Ib6pPMvCCBUndw
	 weuUlY18PpMVmcTajua/2tVweAHQ2+cnqqPQnUHk9FfSeRNKDqeD+in/nKUtUa+6Ynono
	 weqG3oZiY5nmcr0loWJEuwpyiP2ogRFW2EtWtam5nVb7CIsVWzEM4zcJmE+b+hoCYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958385;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
	b=TOEvIsnxwsrg1wi3+7U21Cwm05EkBEm/icox3tGBz2Bn8r+riE7RRPs5EvB5L8S/LFUL
	 4W3917JmKTs/GNn42Zp99VmdAftwjmMA/Y8auq9oTDguM9ez3horW2DkPr0M7liQ/c5/X
	 yirqWF/M/PUm2De8mAYh3F0ydquBeIuiBTk8fxSDo5LL5NWK+K0aY4ETFls09VIV68NxG
	 6qPS2FEhLxb2xLtk0vUm2wYWbgdwt9B9xFQDU6LLZsuS76DC+MEy/dL0QqjCiPEhIz1ed
	 Rg/rrK0RmaFY5NbrVBeowszAzHBYje+2uSVX9/+OLApFjNMKj56xRbId3rGn8yAIRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WXrcwiSR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YtpWaLL+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A5F606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 16:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WXrcwiSR;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YtpWaLL+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797958383;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
	b=WXrcwiSRvPUsXNWbMjTNCavQv4Gbt/3mbQ5mXbNOo+ye6R0ZeS9OSSB1JBa8COe25dtodX
	BhLsVfjIfI4kal7Qv6XN2iG8xw4Me4Kxtwk2kGuDP9Xt0V4j7h1CeHyEocjwu1sdrvwzjP
	gbsMDs62DIbE0lY6rGPYtOu0j8ociM8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-gP5iMOeMMI2vtrssMg7M4g-1; Tue, 22 Dec 2026 16:53:00 +0000
X-MC-Unique: gP5iMOeMMI2vtrssMg7M4g-1
X-Mimecast-MFC-AGG-ID: gP5iMOeMMI2vtrssMg7M4g_1797958379
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f05c6fb711so756170f8f.2
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 08:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797958379; x=1798563179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
        b=YtpWaLL+34DCvfGlvW3zoQuekOmA3saD0iCwyVbeX1Bo8S+y5ccI4DXlHQWMXSyfyi
         1ROfd5z9RPwtdJm2WApcCLjI5NWSzfP9mWqsTkkVk/uGpADIUL/X0hg3bLM3iGCnQquC
         ebzCULsO24BKZc8zz5JFG0MdUYcCNlLq60onUBt0Q4zjL7BT4nFybgBwBpRXRtU/lP56
         MDTEOrJAvBJUio5+3zz+hfBjABBeDUHui+QuUulBTGiIUbDGUeNlF0Vsg5UZHQ0s251g
         FLCz7Nl4lenTkqVT2us2OnqEqNNGjLqYWtaed430I680lalhIsE/X3DWwlhpUpKzH594
         ddQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958379; x=1798563179;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
        b=Dpq0A5sCSsQiDvNWtMp3ZyEcF9yP8rQmYfUcTHGe1BbuFOCBwPvDSIopgp0j37nVR+
         W6wYJsdKu6TYztrDSPqKmYqqbic54A7oi4euhg0UZQXhdLrflrgB6kKUo7pfc/4jU+kj
         +cUJOEHJrWUm3GlQWNA912Pig8jvjCDrxpWgb3vG3/25SE9dWhnb693Ml1aDUnpTTtVx
         pi4eaaBEy7Iw218ZmuGyzZT4IIVcQXKhlx9reZNIm+648KwTEOwVPl+30PEdpo8a/Mnm
         DIEYfSzxCjGrbZ8lRwAkPSjIq+Jf7/g8s99lFLmTyRs9BCaJp2BdNqjl4XjX8lo9hXCe
         aMxQ==
X-Forwarded-Encrypted: i=1; AL+hErFtjaCajWt+0fETa3Gejv6Jd7iy9/d7xdTaFDYGNfOcmFAijHgfCzcPht1D0wiLhssP22k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwyoc33o91JCuxu30jvjnEU7ipqXdkN1YuectNHgL/mJAISnE2
	Ydsf2hbrvlrjvEjFKe2amjDBCf0iMddmjDYdmjc8VSLVmAMHygMRwvP3Qce+Nvp9fevbbbqTr8U
	6XF3lJeEk29LuiPnCLVxvxUYulIe47u8rh0c+SR/FLhqKn9Cz65WVxw==
X-Gm-Gg: AZFdTZe2z/6rEQshBH/OWxuDcNOoce2QuZB76doJi6me9lAJ6ZlsdgThvJ8lKUPUoGg
	nu2Yd+mgOzhiqJKJe0QE2u98BHu5SflHlpHoVn/UiyzsGgzwn/AG6DmUS4CfUjx4MMT69vaHdOR
	Nd1XIf8Yo65VUY/lQ1f1kgjymCnrhQXWDFMxyjHRSTaS01XWSDerLhZ0zNfwUMWBSgeSNn3OrgY
	cw1yqG9/PPYawqK89xrLpD0SJfJIj1qQWgpU6WDytQn9YAcLibeweZyMrQtBTvlzYaQ1Kt0knCz
	GPawCmHRQFnGURpzNrSj1mL4nAJtWFHrDRbqEyXy26id1Dqx1cX+ny+WW2EQMMXTm1iaVL2ZPYM
	o2JHQlp4K8TxIo+nm1DSqH1QQeu7vAVE5De2N4OR7cHbzj6H/NmnlJGYIvc5nIprADqxsq7/7/r
	XGtpHOj4wwe2sUfLQvJ8bTiJWhpA==
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id ffacd0b85a97d-4f00dc01f9bmr5799338f8f.33.1797958379384;
        Tue, 22 Dec 2026 08:52:59 -0800 (PST)
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id ffacd0b85a97d-4f00dc01f9bmr5799297f8f.33.1797958378862;
        Tue, 22 Dec 2026 08:52:58 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm25841533f8f.40.2026.12.22.08.52.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:52:58 -0800 (PST)
Message-ID: <3b303f8b-3dec-43de-a733-19890b9ae99e@redhat.com>
Date: Tue, 22 Dec 2026 17:52:56 +0100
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
Subject: Re: [RFC PATCH v5 09/21] target/arm: fix SVE finalize for named CPU
 models
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-10-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-10-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit, 

On 12/8/26 4:39 PM, Khushit Shah wrote:
> As named CPU models define their feature set explicitly, their SVE
> vector lengths must not be derived from the host.
> 
> When SVE is enabled without an sve<N> setting, require the named model
> to specify its supported vector lengths rather than inheriting them from
> the host.
> 
> Also, when SVE is disabled, sync any ZFR0 SYSREG_ props to the cpu->isar
s/sync/make sure ID_AA64ZFR0_EL1 is RAZ

> stats, for better user experience.
for correctness> 
> In hindsight, if user provides -cpu SYSREG_SVE=0,SYSREG_..ZFRO..=x then
SYSREG_SVE? don't you use the legacy composite option?

if user/named model provides ?

> we ignore the ZFR0 overrides as that is not a valid configuration.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -----------
> Note: TODO: document the behavior
> ---
>  target/arm/cpu-models-stubs.c | 13 ++++++++++
>  target/arm/cpu.c              |  8 ++++++
>  target/arm/cpu32-stubs.c      |  5 ++++
>  target/arm/cpu64.c            | 47 +++++++++++++++++++++++++++++++++++
>  target/arm/internals.h        |  1 +
>  target/arm/meson.build        |  1 +
>  6 files changed, 75 insertions(+)
>  create mode 100644 target/arm/cpu-models-stubs.c
> 
> diff --git a/target/arm/cpu-models-stubs.c b/target/arm/cpu-models-stubs.c
> new file mode 100644
> index 0000000000..72425fcc15
> --- /dev/null
> +++ b/target/arm/cpu-models-stubs.c
> @@ -0,0 +1,13 @@
> +/*
> + * ARM named CPU models stubs.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "cpu-models.h"
> +#include "kvm_arm.h"
> +
> +const ArmNamedCpuModel *arm_find_model(const char *name)
> +{
> +    return NULL;
> +}
> diff --git a/target/arm/cpu.c b/target/arm/cpu.c
> index c5bb8cdb4f..b136ecf9d7 100644
> --- a/target/arm/cpu.c
> +++ b/target/arm/cpu.c
> @@ -1818,6 +1818,14 @@ void arm_cpu_finalize_features(ARMCPU *cpu, Error **errp)
>              error_propagate(errp, local_err);
>              return;
>          }
> +
> +        if (kvm_enabled()) {
> +            aarch64_sync_sve_sysregs(cpu, &local_err);
> +            if (local_err != NULL) {
> +                error_propagate(errp, local_err);
> +                return;
> +            }
> +        }
>      }
>  
>      if (kvm_enabled()) {
> diff --git a/target/arm/cpu32-stubs.c b/target/arm/cpu32-stubs.c
> index ee5abd34f9..97abe1eb60 100644
> --- a/target/arm/cpu32-stubs.c
> +++ b/target/arm/cpu32-stubs.c
> @@ -49,3 +49,8 @@ void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
>  {
>      g_assert_not_reached();
>  }
> +
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
> +{
> +    g_assert_not_reached();
> +}
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index ee29d94dba..56f2ba3c45 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -39,6 +39,7 @@
>  #include "internals.h"
>  #include "cpu-features.h"
>  #include "cpu-idregs.h"
> +#include "cpu-models.h"
>  #include "trace.h"
>  
>  /* convert between <register>_IDX and SYS_<register> */
> @@ -143,6 +144,19 @@ void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp)
>              return;
>          }
>  
> +        /*
> +         * If SVE is enabled but no vector lengths are specified, we must not
> +         * default to the host's supported lengths for named CPU models.
> +         */
> +        {
> +            ARMCPUClass *acc = ARM_CPU_GET_CLASS(cpu);
> +            if (acc->info && arm_find_model(acc->info->name)) {
> +                error_setg(errp,
> +                           "Named CPU models with SVE must set vector lengths");
> +                return;
> +            }
> +        }
> +
>          if (kvm_enabled()) {
>              /* Disabling a supported length disables all larger lengths. */
>              tmp = vq_init & vq_supported;
> @@ -822,6 +836,39 @@ void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
>  #define IDREG_FIELD_KEY_TO_SHIFT(key) \
>      ((uint8_t)(((uint64_t)(key)) & 0xFF))
>  
> +/**
> + * When SVE is disabled, associated bits in ZFR0 fields are also cleared,
s/are/must

> + * but named CPU models might have set values for the corresponding ZFR0
> + * fields while enabling SVE. It is pretty inconvenient for users to disable
it is not clear to me how you define SVE support in named vcpu model. Do you set the legacy composite option or do you set sve and sveX or both? This needs to be clarified.
Especially do we allow a mix of settings. While reading this I understand models set ID_AA64ZFR0 fields and you allow sve setting too.

> + * each of those fields manually.
> + * Instead, sync any ZFR0 props values we have with cpu->isar state
> + * here if SVE is disabled.
> + */
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
"sync" does not really explain what the function does. It basically overwrites the ZFR0 fields with 0, correct?

> +{
> +    ARM64SysReg *reg = &arm64_id_regs[ID_AA64ZFR0_EL1_IDX];
> +    uint64_t zfr0;
> +
> +    if (cpu_isar_feature(aa64_sve, cpu)) {
> +        return;
> +    }
> +
> +    zfr0 = GET_IDREG(&cpu->isar, ID_AA64ZFR0);
what is the init value here? if sve was off it is 0, correct? Then why don't you simply explicitly set fields to RES0?> +
> +    for (uint32_t i = 0; i < reg->fields_count; i++) {
> +        ARM64SysRegField *field = &reg->fields[i];
> +        uint64_t key = IDREG_FIELD_KEY(field->index, field->shift);
> +
> +        if (!g_hash_table_contains(cpu->sysreg_props, GUINT_TO_POINTER(key))) {
> +            continue;
> +        }
> +
> +        g_hash_table_insert(cpu->sysreg_props, GUINT_TO_POINTER(key),
> +                            GUINT_TO_POINTER(extract64(zfr0, field->shift,
> +                                                       field->length)));
> +    }
> +}
> +
>  static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
>  {
>      for (int f = 0; f < reg->fields_count; f++) {
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 6bc2e5c35b..ba16ad056f 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1813,6 +1813,7 @@ int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
>  void aarch64_add_idreg_properties(Object *obj);
>  void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
> diff --git a/target/arm/meson.build b/target/arm/meson.build
> index dd28146c52..2a307e925f 100644
> --- a/target/arm/meson.build
> +++ b/target/arm/meson.build
> @@ -38,6 +38,7 @@ arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
>  
>  arm_user_ss.add(files('cpu.c'))
>  arm_stubs_ss.add(files(
> +  'cpu-models-stubs.c',
>    'cpu32-stubs.c',
>    'gicv5-stubs.c',
>    'kvm-stub.c',
Eric
