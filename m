Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031376;
	b=xfqaPRyIUm7kWOFFTP7BhnpB7Xqlkm0/MqTt9LPewijU3f0vSSIQbK7IyCc4eflOG/Z6
	 okkp3+jahMKXtSoneK/jL3cFhqgkFgaesDMr3u+Lzq0VPFTNUPMic9lpCUo/J0oVXkqOZ
	 YFLU02uvcxXMccPgZkj3BUJ/GNWXuQMGoy8rEleD2Hfjjb2QjYUT4kYWa4JwJOOG/vOBk
	 LSJOsqq66rAxWejwOyFmPW8CJ6Bf1jGDKzE39Yn5RxUOk0UVsLinLNID7gNud+bCiBFdt
	 flDIdR6OYKvIgE/usUO6kMCnjby6FJItbWd++eSFDj3l0GqvmH0RdHWwh8PlEuPYqgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031376;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
	b=pkCC6rIGNueWORO0qEEUt27ZtLDv0Nqx2jBUt4JeOk8WLVm7GMr1HxanZDn9Vk7CoK2Z
	 +ERZNBJ8igT4u/zvCMYzWLPoyV3bG4+sbnyeK4KvXwRY5jZXbX4klspiqtJ6yZDheepVO
	 BELjC8ShhSEchC8Lr7ThrYvDD5PdNDsRWHbXis37SQPs13iJ4rbOnDf8fh9Z6kJURbg6p
	 Tg6qYo/HrhyUf8DFJik4VOQmtR1FUrtL6xG2E3A0p6zPgYRg3sNZfqsmPIbGgq1YPR/5F
	 Y2iaO4RUq6j+DvRJCeR652QoslBCfC0yUiMD4vJiwKX/c6nkoR6VJ4CKmtGpsz5XHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b7JBejpb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gS5UqUJ9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6C7606A33B
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 13:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6C7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b7JBejpb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gS5UqUJ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798031375;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
	b=b7JBejpb+5fuE574T9K3xiuJu+EiR8vzCgvOhy8Qv0jyCJ8ShRt0iUhx00H2TpOKUBTi6E
	cTfH93EmOggdrSDeaVCNxvgw6B48laMOgx2/RhbBOiJjfFdA04IzoE9/Wszt8JfJhPnN1P
	VvbYad+fKh9pzNnA1PJUvSNJ0YN4+YI=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-255-wlZ2ImE1Pc6D03Y3fpOo9A-1; Wed, 23 Dec 2026 13:09:31 +0000
X-MC-Unique: wlZ2ImE1Pc6D03Y3fpOo9A-1
X-Mimecast-MFC-AGG-ID: wlZ2ImE1Pc6D03Y3fpOo9A_1798031370
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f14b0ca432so186268f8f.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 05:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798031370; x=1798636170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
        b=gS5UqUJ9vgsuJ8F8NVJLdjieCf16Vm2c/HO+x6+pRj9MhMQKOUc0lJL2eSb8CrRUZu
         I+1l7bQC1VszKCgsEhpViNrisumEeH/5rGAeFWjmFr054sB9i1GAQ5kQZIEXt7uBNlVl
         nrMTTc+Y0TuABbBfyU2ixooeb+njQk6a7pwiAnqOdjJuB9wX2J9qdIzr30EeD1XezAl0
         18lBnk6hSDioazC+MX2kgqLghwE4I3G3PNvoPEp7dDG1qkdfe0rerGlKRwZwpbCd+Jko
         3+vWgWNeuhDI8OmX9UPjn3ZFqvI5uVfxRXZlUIDihGZSi9zP8hETI4KV9txZAXJ3UH1o
         /3zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031370; x=1798636170;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
        b=jmp2uGawrbivRjKkJd/do9dCOsFInUhWrx9o3sd7PKcoMXdJ8l22wbD25OjqJeEggd
         O3S7F6HDD5jwm2Q0pj/Xj7+t6lqZoKPmHcFq7vVmU+IUEJfm6SSDS9fNGwQXV94CBoU9
         G51RS1l1CSLnGeG+v1pA1azw5ZlPs7rQbq7U6TiaFwjm0GTUnJTgMcKY98xMVb7BD4Iy
         HU+zXZ6wv100wuyiKWgwaclRFOascckD8EMlIxRVB9z+amX68+W6hoUFawa8+xdSotz5
         KF6QOMRdOFijzyayOQJMxHkKnPBzJfdUdAZGAiYzqtx4CWB81ptjNFhw/xwCjZOIZcNc
         hzpA==
X-Forwarded-Encrypted: i=1; AL+hErEPQzobg9SbodUDgHogdPlPCnyr0X/s5wWPvQjb/qSdkJ+p5ym6TW+2xmepPYQxFGuibo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1LEubsb4nAV4VzsiArceUHDVWrKv+5RWnBgEBXQAJO7dwRQyJ
	Dp/HxQfLJN9YTmIchBhlx0HCuIANmyT6qu2Zaafhb8zXNFwajzisGEy/Bcz6d59BY862/wvNOiz
	b/5D7FflWHoWHzAI9UR5eCRctm3CTBHZbN9pv0rx2WcFD6P7+drJ58g==
X-Gm-Gg: AZFdTZc90KEyAxUnBnIBW55MhLapnQ9u3hydxgBn2phufTWGKrmGjM/Ay4bfAP/6tCh
	NGeaEKFeGtCZesng3TnyRswpG03WFhhMEttHZt+LzVFwb+vLnJHZbNn1HA8R1bfo1DjCb0o8Gxn
	3q3IsGBKjUIzIupnhkp2ycZfvXRXtTZk1sI7KvKfcMykK/tk7Ez6LfG9DARPnBbgAyNz4UhATgC
	VO+y59rxdKS3Wdf5S0lx3293YDEZMFcD1LeGLN5URO6j8E2nMDxCeijDmIVarslyxmG6NcT/kBs
	aL8Uvka7ObhkbYojmHba2KkG/ErX4wEV/zN7VIzodDou27oaJgjlSPQU+ySdNa7UpM27XZSWpVy
	KyndiVvSe4Hs7YUMwVtqYMYlzJinKwfP4uL95s4HtbzpCN9Yrd3DGzJdw6XNorDTRz6RCQLYzax
	M4vQLjMjB+RtnsQcBiQV5kfNnADw==
X-Received: by 2002:a05:6000:41d1:b0:4a7:5115:22c8 with SMTP id ffacd0b85a97d-4f00e1d855cmr10256187f8f.48.1798031370412;
        Wed, 23 Dec 2026 05:09:30 -0800 (PST)
X-Received: by 2002:a05:6000:41d1:b0:4a7:5115:22c8 with SMTP id ffacd0b85a97d-4f00e1d855cmr10256137f8f.48.1798031370074;
        Wed, 23 Dec 2026 05:09:30 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm13422876f8f.47.2026.12.23.05.09.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:09:29 -0800 (PST)
Message-ID: <ea395dcb-a600-42a1-8dc3-ff8e57bfe0b1@redhat.com>
Date: Wed, 23 Dec 2026 14:09:27 +0100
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
Subject: Re: [RFC PATCH v5 20/21] target/arm/qmp: implement
 query-cpu-props-info for KVM
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-21-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-21-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Implement query-cpu-props-info for ARM64/KVM by creating a temporaray
temporary

> "host" CPU object, applying current machine defaults and finalizing
> CPU features.
Why does it apply only on host. Shouldn't it also apply to named models?> 
> For numeric SYSREG_ properties, report the host-supported value ranges
> computed by kvm_arm_field_get_supported_values(). For boolean
> properties, report what the values are supported with the current host
what values?

> CPU snapshot.
> 
> NOTE: This only give per-field/property supported values and does not
> imply that all combinations of the supported values are supported. For
> example, .SVE may say 0 and 1 as supported, while ZFR0 fields also says
> 0 and 1 as supported. Now, combination of SVE=0 while some ZFR0 field
> != 0 is obviously not supported.
> 
> The final check if the full requested state is supported or not should
> be done with cpu-model-expansion or the management layer should be smart
> enough to infer these dependencies.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ------------
> Changes from v4 -> v5:
> - Now use arm_cpu_apply_machine_defaults() and
>   kvm_arm_create_init_scratch_vcpu().
> - Fix aarch64 and kvm-* cpu props handling.
> ---
>  target/arm/arm-qmp-cmds.c | 113 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 113 insertions(+)
> 
> diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
> index 9b24bde450..084c3f50e2 100644
> --- a/target/arm/arm-qmp-cmds.c
> +++ b/target/arm/arm-qmp-cmds.c
> @@ -117,6 +117,119 @@ static void arm_cpu_apply_machine_defaults(Object *obj)
>      }
>  }
>  
> +
> +CpuPropertyInfoList *qmp_query_cpu_props_info(Error **errp)
> +{
> +    CpuPropertyInfoList *head = NULL;
> +    ObjectPropertyIterator iter;
> +    ObjectProperty *prop;
> +    Error *err = NULL;
> +    ObjectClass *oc;
> +    Object *obj;
> +    int fdarray[3];
> +    int fd = -1;
> +
> +    if (!kvm_enabled()) {
> +        error_setg(errp, "query-cpu-props-info requires KVM");
> +        return NULL;
> +    }
> +
> +    oc = cpu_class_by_name(TYPE_ARM_CPU, "host");
> +    if (!oc) {
> +        error_setg(errp, "The 'host' CPU type is not available");
> +        return NULL;
> +    }
> +
> +    /* Spin up a scratch "host" vCPU object and walk its QOM properties. */
> +    obj = object_new_with_class(oc);
> +
> +    arm_cpu_apply_machine_defaults(obj);
> +
> +    arm_cpu_finalize_features(ARM_CPU(obj), &err);
> +    if (err) {
> +        error_propagate(errp, err);
> +        object_unref(obj);
> +        return NULL;
> +    }
> +
> +    fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(obj), fdarray, errp);
> +    if (fd < 0) {
> +        goto bail_out;
> +    }
> +
> +    object_property_iter_init(&iter, obj);
> +    while ((prop = object_property_iter_next(&iter))) {
> +        CpuPropertyInfo *info;
> +
> +        if (g_str_has_prefix(prop->name, "SYSREG_")) {
> +            const ARM64SysRegField *field = prop->opaque;
> +            CpuPropertyValueRangeList *ranges = NULL;
> +            size_t k;
> +            uint64_t host_val = extract64(ARM_CPU(obj)->isar.idregs[field->index],
> +                                          field->shift, field->length);
> +            g_autoptr(GArray) vs = kvm_arm_field_get_supported_values(field,
> +                                    host_val);
> +
> +            info = g_new0(CpuPropertyInfo, 1);
> +            info->name = g_strdup(prop->name);
> +            info->type = CPU_PROPERTY_TYPE_NUMBER;
> +
> +            for (k = 0; k < vs->len; k++) {
> +                ArmFieldRange *src = &g_array_index(vs, ArmFieldRange, k);
> +                CpuPropertyValueRange *r = g_new0(CpuPropertyValueRange, 1);
> +
> +                r->min = src->min;
> +                r->max = src->max;
> +                QAPI_LIST_PREPEND(ranges, r);
> +            }
> +            info->u.number.supported_values = ranges;
> +        } else if (g_strv_contains(cpu_model_advertised_features, prop->name)) {
> +            bool cur = object_property_get_bool(obj, prop->name, &error_abort);
> +            boolList *values = NULL;
> +            bool support_false;
> +            bool support_true;
> +
> +            info = g_new0(CpuPropertyInfo, 1);
> +            info->name = g_strdup(prop->name);
> +            info->type = CPU_PROPERTY_TYPE_BOOLEAN;
> +
> +            if (g_str_equal(prop->name, "aarch64")) {
> +                support_true = true;
> +                support_false = kvm_arm_aarch32_supported();
> +            } else if (g_str_equal(prop->name, "kvm-steal-time")) {
> +                support_false = true;
> +                support_true = ARM_CPU(obj)->kvm_steal_time != ON_OFF_AUTO_OFF;
> +            } else if (g_str_has_prefix(prop->name, "kvm-no-adjvtime")) {
> +                support_false = true;
> +                support_true = true;
> +            } else {
> +                /* Other legacy props, "off" is always supported */
> +                support_false = true;
> +                support_true = cur;
> +            }
> +
> +            if (support_false) {
> +                QAPI_LIST_PREPEND(values, false);
> +            }
> +            if (support_true) {
> +                QAPI_LIST_PREPEND(values, true);
> +            }
> +            info->u.boolean.supported_values = values;
> +        } else {
> +            continue;
> +        }
> +
> +        QAPI_LIST_PREPEND(head, info);
> +    }
> +bail_out:
> +    if (fd >= 0) {
> +        kvm_arm_destroy_scratch_host_vcpu(fdarray);
> +        CPU(obj)->kvm_fd = -1;
> +    }
> +    object_unref(obj);
> +    return head;
> +}
> +
>  CpuModelExpansionInfo *
>  qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
>                                    CpuModelInfo *model,

Thanks

Eric
