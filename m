Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438272;
	b=b1LS7iWfvM2UN5r+xnuVsEUCi2bEpyv9gNg2PEUAguqKdTIUWowO5gnEWiLlgRL7mSUY
	 wNn8uX/KPE/eKtoUNo56CmZwn9J/i7LQ7J0H6Ppx0H1XLPHT+Zid1+6N2WREgmMb7d+mt
	 yjTNzz0VaAmfa4db6gHOge0BlL+PhCuX+OWG1R+YWpbaFKPLnjIYhSfH5AcN7XurlwrfJ
	 C+lRZBXmAyumttG0ZnAPMQ64Jk33L0fWnSCgFVKWJrXRPeGJmmhGch6zL/MMO/bkNEYUM
	 qQLCblrVayM5TbY/CvZS8i+QbR7m59FawrWutYksbEu3fzUOh4iaz0eyAu/KCh9vMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438272;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KvmbE1AmTRbAbPg2bixXO9LMBqMJu46VBk37webQKQk=;
	b=tZJkdRd9bL8mFXgOaXFjv0TjvbwDMY7g/3vBrEDciGS2Vo+qB0ihTX+kpsmw2Jn0LQym
	 oD70R+BfP4seK7PQzhSXQLDKLDYpqgish90CxKUDUxhqKZo11pvIVwpWNqxb8BgjtIYdG
	 85pVIYDrmwaU0pDsspz6DVA9R5G5SIsRd6aiXspO1O3+o4BeUS4i+gIRu4AaxJ19SAgJr
	 n1dCxYvRSUQy8yU5uT0sJIKjQeJD+lGRrVRQ/H8hFj1MLdbiOnZwaEtnOeXWiSEyakgnf
	 7skLQkHvs6DeEjGtKsGEa+pKClA0XlxPG+QrNVa2g0u1HtQ1yILJxJCUcdSk0orfUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjezAt8H;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=N3idnBkU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20697606A327
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 16:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20697606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GjezAt8H;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=N3idnBkU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797438271;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KvmbE1AmTRbAbPg2bixXO9LMBqMJu46VBk37webQKQk=;
	b=GjezAt8H4rUs1aFOBCJwX7ry4kgqk65j285eILEtc3uZ7YFRU/V8KbaIpZPLOomVZ9y3Uf
	+nQGKjZPWdB/0nqAPXi8PQsA2z3KKch7GhIliSF7UhAASBGcNk51Pi1HNcPzjuZCVinriO
	eTguS5DZvL1+kAotlN0GMTKspCPRP/o=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-625-aUvGtfZBM4qkLpz8T6x6pg-1; Wed, 16 Dec 2026 16:24:27 +0000
X-MC-Unique: aUvGtfZBM4qkLpz8T6x6pg-1
X-Mimecast-MFC-AGG-ID: aUvGtfZBM4qkLpz8T6x6pg_1797438267
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so16255655e9.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 08:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797438267; x=1798043067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvmbE1AmTRbAbPg2bixXO9LMBqMJu46VBk37webQKQk=;
        b=N3idnBkUrE9r9JxmuTobfUNOrF/QgJ6zA9RSuKOxYZNXxVu7xDtilt76njPgmOsTI9
         8hk9RPKFgYYUXWDrWPaySBiuJt5pgznr5PVZCLBxGxuyOMnADXu8rS3MO3PLm2rgNpxa
         +3usIv4qtqAnhMOBTcT6w9OIdZkGWtDtpRk6OvVW7nnh7VatfnWA0S9RIpJ+jf22PqvQ
         WILguK/bYoG+ePUVIr+W00dKjOvwMJU90eNduhUrsciWJlb21ckt5N5XqfCA95UVqGxL
         4Dr7dXDwdwdqx3kbKTwFLYtXDeBBq/DjOoY6A4aP53SZdqV/7xkwMevdq/MXtV4D2dAq
         JQhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438267; x=1798043067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvmbE1AmTRbAbPg2bixXO9LMBqMJu46VBk37webQKQk=;
        b=G8k1jVjWVr1mK68fmbmAp6J9NZqX5FqRF8J7NiYMMuUN/z6Pu6paNkGmY36yh/RPtp
         jQ4THQODiL0FxRYj8PPy/QT+oiCpkxbpK7A0RsxW80lErzzNPHL43hg33o7vjKK/XAT3
         bFRSM4CSPMc8XHhzBys1Iery5L2hKvARDRKSkNV0YCTidxdwiwuE164nS4y3YD6OK07+
         82ntdix7aRN7mus+XI0GolvdHarzMPeNEVW1l4gmnCQamRwOZDxXNIMJ1yOgdn0V4Crq
         8zokGPZwuMRMvOX+azPcOtXd/uN1KjHJes4WXV/uKqsLeDpwhLPOGh4I++R7FZ9tXuCE
         /Ehg==
X-Forwarded-Encrypted: i=1; AL+hErEY2vryJ74ewTWgh49Xq4tomDZ9z2zua+sx+EWWdMv7S360JEaeZ6M5KyJFf4fxRn77NEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+pf0feDo1S0JayuVr2lVCAuufMB6FjeRwYD3EFYvQlyrcwnKN
	t6/A2hXGf2vqDvKcGO5Qo4K/fw0KiavMWI1h4y/lwYP5tagI+DfvVP4Ayfcy3PYMvbonZa0Oi/f
	kgAjXVxBmh1u09qStnXiF8O8TWGPHGNnMRbsiQh9bHi69b59R41w2mA==
X-Gm-Gg: AZFdTZeYgLavWNqGWY0pgrQsi7Dyg6zImGWXvYQ/rmGysAo5w0z8jjX03wVj6GQFkss
	YGY0qcU6hKVGCol2jSbUCMJPXQ+xKZ04SKcGnvcvpPCmt/N++RTL3LeHFdAfe4f9WlvuFg9FvY8
	eQSbuN8F9NFDylvYKA+uZuzkFZjQ2brzRb9JhWoeGJDRDoRHso6dIHodn7s8XakR6Jmt3YA+CuD
	C4scMEt8jkehBWcQGU/soonLKfWMUF1BJwoTTo3i3AkUEu8IBfSwDmMco/iyHGy91sragnE/F5z
	yKr5jvvsH1ZE9vj8QeXegWhKuFxitEWyvebGJ2vS2U7s3pDKSTndDjkhQnBzjk6ee+uX/5wPKkL
	z+Uk4GdRVtr8Is96rS+L3ncQNgGLM45uxPiBgFDfrpiVsRt/jE3FbKZtgAAr2z5BUgdnHynnUoZ
	IwL2tlb3/3rd6acODyoa0EZxJti5Q=
X-Received: by 2002:a05:600c:2348:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bd936a9f62mr45632965e9.12.1797438266600;
        Wed, 16 Dec 2026 08:24:26 -0800 (PST)
X-Received: by 2002:a05:600c:2348:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bd936a9f62mr45632165e9.12.1797438265881;
        Wed, 16 Dec 2026 08:24:25 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93498e43sm50839395e9.4.2026.12.16.08.24.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:24:25 -0800 (PST)
Message-ID: <c6845f4c-4bbe-4e0f-8cea-71356374ebdf@redhat.com>
Date: Wed, 16 Dec 2026 17:24:23 +0100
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
Subject: Re: [RFC PATCH v5 08/21] target/arm: introduce named CPU model
 infrastructure
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-9-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-9-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add scaffolding for named CPU models on Arm64 on top of the property
> layer. A model is a list of (property, value) overrides plus an
> optional parent; a child inherits its parent's property values and may
> override them.
> 
> Properties can either be of uint64_t type or bool type. bool properties
> are required to set SVE Vector lengths for the models.
I understand below that you may have other legacy composite props inherited from machine settings. That would deserve clarification I think.

> 
> Instance init steps:
>     - host feature discovery.
>     - install SYSREG_ props
>     - reset ID regs to consistent, mostly zeroed out view.
not only, lowest arch enum value can be used too.

>     - install sveNNNN properties
At this stage of the reading I fail to understand why the sveNNNN need to be special cased

>     - walk the parent chain root-first and apply each level's
>       properties.
> 
> This assumes that each property is idempotent.
> 
> named CPU models and legacy properties:
> 
> `pauth` and `sve` is intentionally not installed because the model's ID
> register view is authoritative and can be configured through SYSREG_
> properties. sveNNNN (vector lengths) are installed for named CPU models
> as there is not SYSREG_ alternative, same with aarch64 property.
Here is the justification. Should be at the top. Also give a top level view of props available for those named vcpu models.

Given we are obliged to keep using some legacy composite options (when we cannot do otherwise), ie. sveNNNN, aarch64, I wonder why we cannot also rely on old legacy composite options for pauth or sve for instance.

> 
> The machine properties (mte, virtualization) are still installed, but
> user must proved consistent SYSREG_ prop overrides when using those.
user SYSREG settings are checked to be consistent with them?

> 
> For example,
>     -machine virtualization=on -cpu named-model,SYSREG_.._NV=1, (and
>     other KVM's limit_nv_id_reg() overrides)
> 
> No models are defined yet.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ----------------
> Changes from v4 -> v5:
> - Accommodated Eric's reviews.
>     - added kvm_arm_set_cpreg_mig_tolerances();
> - Now, works on top of hashtable based SYSREG_ props.
> - properly set error in host_cpu_probe_err to report named CPU models
>   init errors.
> ---
>  target/arm/cpu-models.c | 226 ++++++++++++++++++++++++++++++++++++++++
>  target/arm/cpu-models.h |  36 +++++++
>  target/arm/cpu64.c      |   4 +-
>  target/arm/internals.h  |   2 +
>  target/arm/meson.build  |   1 +
>  5 files changed, 267 insertions(+), 2 deletions(-)
>  create mode 100644 target/arm/cpu-models.c
>  create mode 100644 target/arm/cpu-models.h
> 
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> new file mode 100644
> index 0000000000..243efd079f
> --- /dev/null
> +++ b/target/arm/cpu-models.c
> @@ -0,0 +1,226 @@
> +/*
> + * ARM named CPU models.
> + *
> + * Each model is defined as an array of MODEL_PROP macros, listing only
> + * the properties that DIFFER from the parent model.
> + *
> + * Initialization starts with a zeroed idregs[] array.
not fully correct. If arch enum values exist, the lowest one is used

> + *
> + * During initialization, the parent chain is walked root-first and every
> + * level's properties are applied via QOM, so the leaf's values naturally
> + * override its ancestors.
> + *
> + * Assumptions:
> + *     - All named CPU model properties are idempotent.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/error-report.h"
> +#include "system/kvm.h"
> +#include "cpu.h"
> +#include "internals.h"
> +#include "kvm_arm.h"
> +#include "cpu-idregs.h"
> +#include "cpu-models.h"
> +
> +#define MODEL_PROP_FIELD_STR  str
> +#define MODEL_PROP_FIELD_BOOL b
> +#define MODEL_PROP_FIELD_NUM  num
> +
> +#define MODEL_PROP(_name, _type, _value) \
> +    { .name = (_name), .type = ARM_MODEL_PROP_##_type, \
> +      .u.MODEL_PROP_FIELD_##_type = (_value) }
> +
> +#define MODEL_PROP_END  { .name = NULL }
> +
> +/* Maximum inheritance depth for named CPU models. */
> +#define ARM_NAMED_CPU_MODEL_MAX_DEPTH 16
> +
> +static const ArmNamedCpuModel arm_cpu_models[] = {
> +    {NULL, NULL, NULL}
> +};
> +
> +const ArmNamedCpuModel *arm_find_model(const char *name)
> +{
> +    for (size_t i = 0; i < ARRAY_SIZE(arm_cpu_models); i++) {
> +        if (!arm_cpu_models[i].name) {
> +            break;
> +        }
> +
> +        if (g_str_equal(arm_cpu_models[i].name, name)) {
> +            return &arm_cpu_models[i];
> +        }
> +    }
> +    return NULL;
> +}
> +
> +void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
> +                           Error **errp)
> +{
> +    const ArmModelPropValue *pv;
> +    ERRP_GUARD();
> +
> +    for (pv = props; pv->name; pv++) {
> +        switch (pv->type) {
> +        case ARM_MODEL_PROP_BOOL:
> +            object_property_set_bool(obj, pv->name, pv->u.b, errp);
> +            break;
> +        case ARM_MODEL_PROP_NUM:
> +            object_property_set_uint(obj, pv->name, pv->u.num, errp);
> +            break;
> +        default:
> +            g_assert_not_reached();
> +        }
> +
> +        if (*errp) {
> +            error_prepend(errp, "property '%s': ", pv->name);
> +            return;
> +        }
> +    }
> +}
> +
> +void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
> +                             Error **errp)
> +{
> +    const ArmNamedCpuModel *cur, *parent;
> +    /*
> +     * Parent chain collected leaf-first:
> +     *   chain[0]         = the child model being realized
> +     *   chain[1..]       = parents it derives from (increasing ancestry)
> +     *   chain[depth - 1] = root ancestor
> +     *
> +     * Properties are applied root-first below so leaf values override
> +     * ancestors.
> +     */
> +    const ArmNamedCpuModel *chain[ARM_NAMED_CPU_MODEL_MAX_DEPTH];
> +    size_t depth = 0;
> +
> +    for (cur = model; cur; ) {
> +        if (depth >= ARRAY_SIZE(chain)) {
> +            error_setg(errp, "model '%s': parent chain too deep", model->name);
> +            return;
> +        }
> +        chain[depth++] = cur;
> +
> +        if (!cur->parent) {
> +            break;
> +        }
> +        parent = arm_find_model(cur->parent);
> +        g_assert(parent);
> +        cur = parent;
> +    }
> +
> +    while (depth--) {
> +        arm_apply_model_props(obj, chain[depth]->props, errp);
> +        if (*errp) {
> +            return;
> +        }
> +    }
> +}
> +
> +static void reset_idregs_props(ARMCPU *cpu)
> +{
> +    Object *obj = OBJECT(cpu);
> +    ObjectProperty *prop;
> +    ObjectPropertyIterator iter;
> +
> +    object_property_iter_init(&iter, obj);
> +    while ((prop = object_property_iter_next(&iter))) {
> +        const char *name = prop->name;
> +        ARM64SysRegField *field = prop->opaque;
> +        uint64_t reset_value = 0;
> +
> +        if (!g_str_has_prefix(name, "SYSREG_")) {
> +            continue;
> +        }
> +
> +        g_assert(field);
> +
> +        if (field->arch_value_ranges) {
> +            /*
> +             * Pick any architecturally valid value; the named CPU model
> +             * will override every non-zero default.
> +             */
> +            reset_value = field->arch_value_ranges[0].lo;
> +        }
> +        object_property_set_uint(obj, name, reset_value, &error_abort);
> +    }
> +}
> +
> +
> +static void arm_named_cpu_initfn(Object *obj)
> +{
> +    ARMCPU *cpu = ARM_CPU(obj);
> +    Error *err = NULL;
> +    ARMCPUClass *acc = ARM_CPU_GET_CLASS(obj);
> +    const ArmNamedCpuModel *model = arm_find_model(acc->info->name);
> +
> +    if (!model) {
> +        error_setg(&err, "'%s' CPU model entry not found",
> +                   acc->info->name);
> +        goto out;
> +    }
> +
> +    if (!kvm_enabled()) {
> +        error_setg(&err, "'%s' CPU model requires KVM (-accel kvm)",
> +                   acc->info->name);
> +        goto out;
> +    }
> +
> +    kvm_arm_set_cpu_features_from_host(cpu);
> +    if (!arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
> +        error_setg(&err, "'%s' CPU model requires AArch64 host",
> +                   acc->info->name);
> +        goto out;
> +    }
> +
> +    kvm_arm_set_cpreg_mig_tolerances(cpu);
> +
> +    /* 1.a Add all ID reg properties */
> +    aarch64_add_idreg_properties(obj);
> +
> +    /* 1.b Reset ID regs */
> +    reset_idregs_props(cpu);
> +
> +    /* 2. Add sveNNNN properties */
> +    aarch64_add_sve_properties(obj);
> +    object_property_del(obj, "sve"); /* Don't need the 'sve' prop */
ouch. That's unusual. I guess this will be frown upon.
Should we avoid the registration of this prop in case of named vcpu model instead?

> +
> +    /* 3. Realize the model chain. */
> +    arm_realize_model_chain(obj, model, &err);
> +
> +out:
> +    if (err) {
> +        /* properly report error at realize time. */
> +        error_propagate(&cpu->host_cpu_probe_err, err);
> +    }
> +
> +    return;
> +
> +}
> +
> +void arm_register_named_cpu_models(void)
> +{
> +    static ARMCPUInfo *arm_named_cpu_infos;
> +    size_t i, n = ARRAY_SIZE(arm_cpu_models);
> +
> +    if (!n) {
> +        return;
> +    }
> +
> +    arm_named_cpu_infos = g_new0(ARMCPUInfo, n);
> +    for (i = 0; i < n; i++) {
> +        if (!arm_cpu_models[i].name) {
> +            break;
> +        }
> +
> +        arm_named_cpu_infos[i].name = arm_cpu_models[i].name;
> +        arm_named_cpu_infos[i].initfn = arm_named_cpu_initfn;
> +        arm_cpu_register(&arm_named_cpu_infos[i]);
> +    }
> +}
> +
> +type_init(arm_register_named_cpu_models)
> diff --git a/target/arm/cpu-models.h b/target/arm/cpu-models.h
> new file mode 100644
> index 0000000000..144778744e
> --- /dev/null
> +++ b/target/arm/cpu-models.h
> @@ -0,0 +1,36 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef ARM_CPU_MODELS_H
> +#define ARM_CPU_MODELS_H
> +
> +#include "qapi/error.h"
> +#include "qom/object.h"
> +
> +typedef enum ArmModelPropType {
> +    ARM_MODEL_PROP_BOOL,
> +    ARM_MODEL_PROP_NUM,
> +} ArmModelPropType;
> +
> +typedef struct ArmModelPropValue {
> +    const char *name;
> +    ArmModelPropType type;
> +    union {
> +        bool b;
Still a bit of mystery to me why we can't use uint64_t props everywhere?

> +        uint64_t num;
> +    } u;
> +} ArmModelPropValue;
> +
> +typedef struct ArmNamedCpuModel {
> +    const char *name;
> +    const char *parent;
> +    const ArmModelPropValue *props;
> +} ArmNamedCpuModel;
> +
> +void arm_register_named_cpu_models(void);
> +
> +const ArmNamedCpuModel *arm_find_model(const char *name);
> +void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
> +                           Error **errp);
> +void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
> +                             Error **errp);
> +
> +#endif /* ARM_CPU_MODELS_H */
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index b473b0fe9e..ee29d94dba 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -771,7 +771,7 @@ static void aarch64_a53_initfn(Object *obj)
>  }
>  
>  #if defined(CONFIG_KVM)
> -static void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
> +void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
>  {
>      /*
>       * Registers that may be in the incoming stream and not exposed
> @@ -1201,7 +1201,7 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>   *
>   * @cpu: cpu the properties are attached to
>   */
> -static void aarch64_add_idreg_properties(Object *obj)
> +void aarch64_add_idreg_properties(Object *obj)
>  {
>      for (int i = 0; i < NUM_ID_IDX; i++) {
>          ARM64SysReg *sysregdesc = &arm64_id_regs[i];
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 6551e5b6d7..6bc2e5c35b 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1811,6 +1811,7 @@ int aarch64_gdb_get_tag_ctl_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tag_ctl_reg(CPUState *cs, uint8_t *buf, int reg);
>  int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
> +void aarch64_add_idreg_properties(Object *obj);
>  void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
> @@ -1822,6 +1823,7 @@ void aarch64_add_pauth_properties(Object *obj);
>  void aarch64_add_sve_properties(Object *obj);
>  void aarch64_add_sme_properties(Object *obj);
>  void aarch64_aa32_a57_init(ARMCPU *cpu, bool aa64_enabled);
> +void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu);
>  void aarch64_host_initfn(Object *obj);
>  
>  /* Return true if the gdbstub is presenting an AArch64 CPU */
> diff --git a/target/arm/meson.build b/target/arm/meson.build
> index 384d90c530..dd28146c52 100644
> --- a/target/arm/meson.build
> +++ b/target/arm/meson.build
> @@ -32,6 +32,7 @@ arm_common_system_ss.add(files(
>    'arm-qmp-cmds.c',
>    'cpu-idregs.c',
>  ))
> +arm_system_ss.add(when: 'TARGET_AARCH64', if_true: files('cpu-models.c'))
>  arm_system_ss.add(when: 'CONFIG_KVM', if_true: files('hyp_gdbstub.c', 'kvm.c'))
>  arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
>  
Thanks

Eric
