Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032514;
	b=5NY1EoYv5ttGLPkIVXQnnT6+/Nfmfou9S/uelmNv8CETXRotRBuBpmHJiLWvhoZZDVqb
	 4x8gbj6zEsZzj2Zyf4Tigfus9WyJd+34VLdZSbXtojqkNQ5SuoJPZJIPlBlErtgJcnvgM
	 WG3IHldhKgCA32lfpLmF01x/ZrWA8dxjlhtWl+WHBmA8fibVIdVp2A3KTprYRjGwUoGiz
	 1DxE509LgyObwDAkLW2QhCcuWy4Nbv3CpNLMvJZa/bFltvTXKnDgSd3KPx0ArVzeDXIDG
	 9f7DQrrjBxH/g+GX4okmIMYnguSHsB7gWrRlx8V3im6H4gwzGgO17PZOmsGcidwYI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032514;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E3suChIJBaglyVQ7gVKMBjywyu9VY+D2rRSJtYVifMw=;
	b=ej/72PHcD9/XrdcXP37G7miUUjJnyGHUGwscsIWk/F1pHrezDxFUPaiTpbN9406NfpXE
	 fYFw8Bm2AcoztmMC6pS3RSzpzzZHxgQExNWXOzCOOAIbIfnLD6hxafK3ykvJMZp25Oad6
	 6wAbW73zeod5lKjP/gGisgfYpv7HMJ+R6FcOsCYjeUod90LhQbEhPhI3x7yfJ7xl1TMPZ
	 DjJycNfE1jEfaYT07iObFxvNLcj6gEM6PnAvfYpKLDXDCUXTWuu6xpbECTPhDXJ8UONnd
	 24qQPMVzpONmOF9NU7+Ol0p9Hzcq+Egb1KEL9Q+tcsfqWk/LaeYXvWDHSYbMX2wcplw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RE4+4tlv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AkuOWiML;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF233606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 13:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF233606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RE4+4tlv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AkuOWiML
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798032512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E3suChIJBaglyVQ7gVKMBjywyu9VY+D2rRSJtYVifMw=;
	b=RE4+4tlvb6MAKe8Mz8zzuNIJbr7LhMLgm3WHfYfyYZeWu0DlxfI6Qm/RuRPiHCB5JBPZpL
	h/5XfbFPdtgr8AtOTnjt5SJ54K881zEgt8iKs8ay8Bki0ay2Au73oUpsRq9hN2A2ujNF1K
	wEWlZtvs6E8VfJDOQ0AmykAz35PPqRk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-235-nqvQmErkOeStynEAOSHY8g-1; Wed, 23 Dec 2026 13:28:30 +0000
X-MC-Unique: nqvQmErkOeStynEAOSHY8g-1
X-Mimecast-MFC-AGG-ID: nqvQmErkOeStynEAOSHY8g_1798032509
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so17468065e9.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 05:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798032509; x=1798637309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3suChIJBaglyVQ7gVKMBjywyu9VY+D2rRSJtYVifMw=;
        b=AkuOWiMLFpLvGG1k27SQJOytZMcqY+49FFNEnGsFQs8Lpu33zTycfSwmSU0kODYAPi
         uVZFv/SZobXIJlSdAIuc7PSkjO2ot0SmHETiv4/wciQbiI9F5T8LrwX+M0zVA7+Np6pq
         g4/C2YSm8m1YEv7KY8SNgxTwbZAoO/bFo5wv2tw+OtD57PmDi72vm123ewwPu/c0/SX3
         YretYXNkVthMQqxHy7jgA4JR6gZN7iDxzVs0Wk4Y4j4jcg7qTwnt2i6P07MnTbUb1BQm
         Tzw7LTASF7al6r9xSa9//CrAgoIzYunlxnP56vB8CFhEmpW/kx4AhFFK7k3Qk1y0d2oE
         6l8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032509; x=1798637309;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3suChIJBaglyVQ7gVKMBjywyu9VY+D2rRSJtYVifMw=;
        b=1j/kPzEUlQ56JAnyY/yU4YqINfKd/infn+780QGDq+4hSYocy93FPFia4RNGHZIJlR
         gffiKR4Xhpf64xQhGHYj5p1oE7Ol16PsesoLVYMCUubxslTZAcgtCYbKN2io6lL8n66c
         tOqDEMeZeSil/28V2oLfmDbFDsXCXb34SttNmal/v2DeBSIYc6Yt45VTlQojSItRVfCK
         9yomNdqVg91wkB/+fSAYnU4Iciaj15EiUNO/QXumjgZ8bBKUU91/KbQhRFL0h0+7YSyU
         EZtvjqP0fdfV56cHiWgENLNLrA4Asba4dkIfLAY+CezzLXLxX7ZsXXzj7vKdDTudTIYn
         ogKw==
X-Forwarded-Encrypted: i=1; AL+hErG/yPMUWgAfxLgCcumXedxZ3oZMFqxpMmn2qyLN2yOCkNgZK8WcPUYERLcfBM3cuQQYmak=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkL4v2EWuR0/5ugnzOsCZW1lSvHqkqESJRcVlKTMBexvqPY7PA
	FNmiikAq7dY3NCGIWxKXAGdC8CKbjHf813berEOKZPRT8ZQGLSuIWyGN1ABW9Yq6floJTvTjnNU
	cxsYGsbVhqKE/jdGRSZgM/TEgCjv1oKo3qDzBOHTJiUrKepqNEL9ftA==
X-Gm-Gg: AZFdTZfVG/357NYfnxti/00wPhxTeaNXBQr362kr4O9I2cXn9kREBqrgonv0WSdxgy1
	wh80IIwNgHf4dBc23dcMmTUe5Vb/toFVEcuDejjzZNeiyZcUYgBpTAA+qT4GNMMvsn2ZodIjIPg
	qhaaakgbaWMCv5HhgjRNn6wMnrvLJGGg7LaE0A7OjALggFdBcSlsU7THmIc7s6oSKSnwzPlQUrJ
	yMOozo/64G9UXP4bReM0+me6P0f9qRc5GCIR4O1Ss3MA1ir2nEUU/vVmUcpClMAR5OY0Y21yDFJ
	HnEhp4lXsWm2YRno/Y73/1HkiLSVwZjE38+tuosZxSERapGU1Km8xtq6b4NJvsby92ygwsOmcnA
	Z8RthRUL7Eetfm/gBKoXwV8d6z6bgiWwhLHq5WL3/PpwPR3f3jdc9gbqDjXAOLehHpTAM/B5Mes
	+efFo30CFvV/rN5qgMQncvR9NCGQ==
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id 5b1f17b1804b1-4bdcf8ce812mr109018285e9.24.1798032509492;
        Wed, 23 Dec 2026 05:28:29 -0800 (PST)
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id 5b1f17b1804b1-4bdcf8ce812mr109017795e9.24.1798032509052;
        Wed, 23 Dec 2026 05:28:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm23595846f8f.27.2026.12.23.05.28.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:28:28 -0800 (PST)
Message-ID: <97ad58a5-a32e-4fc1-9443-ad3602fe5b2c@redhat.com>
Date: Wed, 23 Dec 2026 14:28:27 +0100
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
Subject: Re: [RFC PATCH v5 21/21] target/arm/qmp: hook blockers in
 query-cpu-definitions
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-22-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-22-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Report blockers for named CPU models in query-cpu-definitions.
> 
> Efficiently do this by validating the realized ID register values
> against the host values. sveNNNN properties need special handling
> because they are not stored in ID registers. No other legacy CPU
> property needs checking as we do not install them.
> 
> This way, we need not instantiate each model to check if it can be
> realized on the host, and we also get granular information about the ID
> register fields blocking realization.
> 
> Example output of the qmp command on Grace hardware:
> 
>         [{
>             "name": "grace-v1",
>             "typename": "grace-v1-arm-cpu",
>             "unavailable-features": [],
>             "static": false,
>             "deprecated": false
>         },
>         {
>             "name": "graviton4-v1",
>             "typename": "graviton4-v1-arm-cpu",
>             "unavailable-features": [
hum sorry this is part of the legacy and you cannot change the name. At least document that an ID reg incompatibility does not necessarily match with a feature.

Eric

>                 "SYSREG_ID_AA64ISAR0_EL1_RNDR",
>                 "SYSREG_ID_AA64MMFR1_EL1_ECBHB"
>             ],
>             "static": false,
>             "deprecated": false
>         },...]
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -------------
> Changes from v4 -> v5:
>  - Now consider the machine options.
>  - Populate the blockers in cpu-models.c now instead of kvm.c
>  - Rework how sveNNNN blockers are calculated.
>  - TODO: documentation.
> ---
>  target/arm/arm-qmp-cmds.c     | 49 ++++++++++++++++++++++++++-
>  target/arm/cpu-models-stubs.c |  6 ++++
>  target/arm/cpu-models.c       | 64 +++++++++++++++++++++++++++++++++++
>  target/arm/cpu-models.h       |  4 +++
>  target/arm/kvm.c              | 15 ++++++++
>  target/arm/kvm_arm.h          | 13 +++++++
>  6 files changed, 150 insertions(+), 1 deletion(-)
> 
> diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
> index 084c3f50e2..28e3c0e51e 100644
> --- a/target/arm/arm-qmp-cmds.c
> +++ b/target/arm/arm-qmp-cmds.c
> @@ -473,17 +473,64 @@ bail_out:
>  
>  static void arm_cpu_add_definition(gpointer data, gpointer user_data)
>  {
> -    ObjectClass *oc = data;
> +    ObjectClass *oc = data, *oc_host;
>      CpuDefinitionInfoList **cpu_list = user_data;
> +    Error *err = NULL;
>      CpuDefinitionInfo *info;
> +    Object *host_obj = NULL;
>      const char *typename;
> +    int fdarray[3];
> +    int fd = -1;
>  
>      typename = object_class_get_name(oc);
>      info = g_malloc0(sizeof(*info));
>      info->name = cpu_model_from_type(typename);
>      info->q_typename = g_strdup(typename);
>  
> +    /* calculate blockers */
> +    if (kvm_enabled()
> +            && !g_str_equal(info->name, "host")
> +            && !g_str_equal(info->name, "max")
> +            && arm_find_model(info->name) != NULL) {
> +        /*
> +         * Pass a host CPU object with machine defaults applied and
> +         * ID regs synced to the check function so we only need
> +         * to create it once.
> +         */
> +        oc_host = cpu_class_by_name(TYPE_ARM_CPU, "host");
> +        if (!oc_host) {
> +            goto finish;
> +        }
> +
> +        host_obj = object_new_with_class(oc_host);
> +
> +        arm_cpu_apply_machine_defaults(host_obj);
> +
> +        arm_cpu_finalize_features(ARM_CPU(host_obj), &err);
> +        if (err) {
> +            goto finish;
> +        }
> +
> +        fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(host_obj), fdarray, &err);
> +        if (fd < 0) {
> +            goto finish;
> +        }
> +
> +        arm_cpu_class_check_missing_features(ARM_CPU_CLASS(oc), host_obj,
> +                                             &info->unavailable_features);
> +        info->has_unavailable_features = true;
> +    }
> +
> +finish:
>      QAPI_LIST_PREPEND(*cpu_list, info);
> +    if (fd >= 0) {
> +        kvm_arm_destroy_scratch_host_vcpu(fdarray);
> +        CPU(host_obj)->kvm_fd = -1;
> +    }
> +    if (host_obj != NULL) {
> +        object_unref(host_obj);
> +    }
> +    error_free(err);
>  }
>  
>  CpuDefinitionInfoList *qmp_query_arm_cpu_definitions(Error **errp)
> diff --git a/target/arm/cpu-models-stubs.c b/target/arm/cpu-models-stubs.c
> index 72425fcc15..fda96d5b86 100644
> --- a/target/arm/cpu-models-stubs.c
> +++ b/target/arm/cpu-models-stubs.c
> @@ -11,3 +11,9 @@ const ArmNamedCpuModel *arm_find_model(const char *name)
>  {
>      return NULL;
>  }
> +
> +void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
> +                                          Object *host_obj,
> +                                          strList **blockers)
> +{
> +}
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 59b29cb8e1..d501c62990 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -516,6 +516,70 @@ out:
>  
>  }
>  
> +void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
> +                                          Object *host_obj,
> +                                          strList **blockers)
> +{
> +    Object *obj = object_new_with_class(OBJECT_CLASS(acc));
> +    Error *err = NULL;
> +    ARMCPU *host_cpu = ARM_CPU(host_obj);
> +    ObjectPropertyIterator iter;
> +    ObjectProperty *prop;
> +
> +    if (!kvm_enabled() || !arm_find_model(acc->info->name)) {
> +        goto out;
> +    }
> +
> +    object_property_iter_init(&iter, obj);
> +    while ((prop = object_property_iter_next(&iter))) {
> +        const ARM64SysRegField *field;
> +        uint64_t model_val, host_val;
> +
> +        /* check sveNNNN properties */
> +        if (g_str_has_prefix(prop->name, "sve") &&
> +            !g_str_equal(prop->name, "sve") &&
> +            g_ascii_isdigit(prop->name[3])) {
> +            bool model_on = object_property_get_bool(obj, prop->name,
> +                                                     &err);
> +            if (err) {
> +                goto out;
> +            }
> +            bool host_on = object_property_get_bool(OBJECT(host_cpu),
> +                                                     prop->name, &err);
> +            if (err) {
> +                goto out;
> +            }
> +
> +            if (model_on && !host_on) {
> +                QAPI_LIST_PREPEND(*blockers, g_strdup(prop->name));
> +            }
> +            continue;
> +        }
> +
> +        if (!g_str_has_prefix(prop->name, "SYSREG_")) {
> +            continue;
> +        }
> +
> +        field = prop->opaque;
> +        model_val = object_property_get_uint(obj, prop->name, &err);
> +        if (err) {
> +            goto out;
> +        }
> +        host_val = object_property_get_uint(OBJECT(host_cpu), prop->name,
> +                                            &err);
> +        if (err) {
> +            goto out;
> +        }
> +
> +        if (kvm_arm_idreg_field_is_blocked(field, model_val, host_val)) {
> +            QAPI_LIST_PREPEND(*blockers, g_strdup(prop->name));
> +        }
> +    }
> +out:
> +    error_free(err);
> +    object_unref(obj);
> +}
> +
>  void arm_register_named_cpu_models(void)
>  {
>      static ARMCPUInfo *arm_named_cpu_infos;
> diff --git a/target/arm/cpu-models.h b/target/arm/cpu-models.h
> index 144778744e..f6aeb17e54 100644
> --- a/target/arm/cpu-models.h
> +++ b/target/arm/cpu-models.h
> @@ -4,6 +4,7 @@
>  
>  #include "qapi/error.h"
>  #include "qom/object.h"
> +#include "cpu.h"
>  
>  typedef enum ArmModelPropType {
>      ARM_MODEL_PROP_BOOL,
> @@ -32,5 +33,8 @@ void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
>                             Error **errp);
>  void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
>                               Error **errp);
> +void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
> +                                          Object *host_obj,
> +                                          strList **blockers);
>  
>  #endif /* ARM_CPU_MODELS_H */
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index cad4a58826..83b0ca3097 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1451,6 +1451,21 @@ done:
>      return ranges;
>  }
>  
> +bool kvm_arm_idreg_field_is_blocked(const ARM64SysRegField *field,
> +                                    uint64_t model_val,
> +                                    uint64_t host_val)
> +{
> +    g_autoptr(GArray) ranges = kvm_arm_field_get_supported_values(field, host_val);
> +
> +    for (size_t i = 0; i < ranges->len; i++) {
> +        const ArmFieldRange *r = &g_array_index(ranges, ArmFieldRange, i);
> +        if (model_val >= r->min && model_val <= r->max) {
> +            return false;
> +        }
> +    }
> +    return true;
> +}
> +
>  static int
>  kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
>                          uint64_t newfv, uint64_t *appliedfv, Error **errp)
> diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
> index fb750ceaea..b867148b5d 100644
> --- a/target/arm/kvm_arm.h
> +++ b/target/arm/kvm_arm.h
> @@ -189,6 +189,19 @@ typedef struct ArmFieldRange {
>  GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
>                                             uint64_t host_val);
>  
> +/**
> + * kvm_arm_idreg_field_is_blocked:
> + * @field: The field to check
> + * @model_val: The model value to check
> + * @host_val: The host value to check
> + *
> + * Returns true if the @model_val is blocked by the @host_val, and false
> + * otherwise.
> + */
> +bool kvm_arm_idreg_field_is_blocked(const ARM64SysRegField *field,
> +                                    uint64_t model_val,
> +                                    uint64_t host_val);
> +
>  /**
>   * kvm_arm_steal_time_finalize:
>   * @cpu: ARMCPU for which to finalize kvm-steal-time

