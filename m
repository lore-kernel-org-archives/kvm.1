Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022325;
	b=DXBKvaM6XcJky5NzmSIgl+o6TjoHpBpewvenKMnFCnwlgRRc08qgpVVx9woLUaFyb43v
	 Z5pYmEu5ZTsMaUEMrppP6new6kZfIP8c3+FxeX272tPNmjJWRMye7iVpITx7470DoncjF
	 g5FJj1XzEf4wvBj7w+7TCiJPTHSI/AFMUihzX/HZ0UUwW1d2lysHVqfHftYQY1rxuWTGU
	 /CPV2fbjJfwsXjK+1Uvj2eVn1WVUnOJQ2g82Ul7qPkhlqzRiPRGeOMQaQDZfLjIVsipvu
	 +8snTouv6MqOscSzEEtt1KJ+jwIRp231RtVuB5qgo2bQPlGJeYi8XiPs1hYp/spjBBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022325;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gCjqvh2QpfXsVlZlzsa3a0GZ15YVgQhOJwz8cBi9WIw=;
	b=foBbgoN/B8jBS+W5W7xfPn6zSBhLO6aKdbuSpFwf2z4JTO7Fz+togRcFqGGz2ZDMyNoI
	 iHLVFgWpMV9s9E522ELbAbUAiV6nrJZBhED0w3Wvblk5W/++tOqfjMERu9dZ7mFZxVwOC
	 dYtrd7YSDNq8qgzKav0ok6cfnNRfAvv9QqNDNyyT1pMAsuR35bQCKWQpAFIJR+Oxjw9BT
	 17Q5DcAwzGibEUssai4du0NyO7EZoBmCx2D4ykXefPoayir0YUchxUK2TwrTvrdDPOJWW
	 8FqRpyLZoERKiXZ7LDCNDWb41obs+ez0ot/9myuZXsAEOGfdgNT8NppH76BSKW26xsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S+x8gAvL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iPPLROmJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE64606A33B
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 10:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE64606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S+x8gAvL;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iPPLROmJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798022323;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gCjqvh2QpfXsVlZlzsa3a0GZ15YVgQhOJwz8cBi9WIw=;
	b=S+x8gAvLSawlws5KRFKLaH/JkOrqOZP/+APXFuUuYYohDLVbkph2x6m45As3E8QMrlqNKI
	bCNejT2+TGAy+UJDIRBFZCx+mGTIWQiQcFUfaZoX3/s0ezZjRZ0FhUtP3KBuGaGzxqgsJE
	M8sb8BZcY0wHNvwdsXNBXtopFec4l04=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-2-W8FjKwHgO12ikG6jAN3jQA-1; Wed, 23 Dec 2026 10:38:41 +0000
X-MC-Unique: W8FjKwHgO12ikG6jAN3jQA-1
X-Mimecast-MFC-AGG-ID: W8FjKwHgO12ikG6jAN3jQA_1798022320
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4dddb4066baso1576417f8f.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 02:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798022320; x=1798627120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gCjqvh2QpfXsVlZlzsa3a0GZ15YVgQhOJwz8cBi9WIw=;
        b=iPPLROmJxCur8FybqGM9Vx+DhRjaH0u1ei/3dslAKiGEty78Z8Lh3Cmh4W3DSvvGlI
         4jM++xt1rPxnuVU0Y/nREtc93CgxLkJrH3ihsJYMFaVdpM8hwwfJe0sdy5IHCmtLa3XQ
         CG09PXG5bkgAtUx7NIPwd2sB02J+dUoKomGcR90fiiLdBZsLdEiyZkgd6xM+wtzt/oGG
         9CeSTSomjvNO4n074m7bOKwgk4v5fOcWOGayfe67cGqb1t//Mc6NMmXXqJQ6OymIytyV
         fuGYdI1e7SsJXpwar5MmU2S2COQkiRGGd2jFE5Lzb7KZUoMpccyQBrb/zWHVBAPI/6H7
         gSTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022320; x=1798627120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gCjqvh2QpfXsVlZlzsa3a0GZ15YVgQhOJwz8cBi9WIw=;
        b=GTk30t/GIKu4aBAY2dG0nMIhcquzkourDQyFHdMEvzBof5fguLg5j1NXa/fvdCz2z2
         ox7R/+RYK7avP+wx0nUODGp5hSDAcbPe1HV45Istj1L5Gr1+dF4DToq+Mgjs6ZQ9BIY1
         74T+Cb9JggkWfrdOTo4QlFozUPCzbs03Nju6M350dvh0BNJ4iUDX+yxqNCq/T0juYtCg
         kv8OCdRE9zBc2wiDLt0Fs1Ckxh2C6vN9LT+mPunsakFAaTQ0ErqCh3irp5vzs/pU0ys5
         9ZsftLy91ePxC8Lx9b79M4rGPwuh0esA3nNXePLV27nsrnbxATNrV6sOjpn9MrvBFBPY
         UxYQ==
X-Forwarded-Encrypted: i=1; AL+hErF+7QNHt26Wtq+gWU2jillpnHjU1u2i4MYv6XK73bEhkNUPFcwQXSdQh53vSlwj0RM7/f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIqWVH8dA4Qsn35sH7SbTRNMKmgCGWzxenFJwfAl9zr4QE/oHa
	vQHRH/6KVGYBxG3K4okBX4PM3Tzm48EfDZuHoINkPTWHqX5Fbhbn/dlVbXKTBuFdsgGX4tRLvOl
	M5sUm5j64GOrzWf2ef5VWy2k2Xp2+ousIN4OCJeJRWclrCbx/1jh4FQ==
X-Gm-Gg: AZFdTZf4Zt8lTanfKz2QsvxZ9ah3/TjTFe5auuoqGvLAINK2u2PpdFJ188wiIV7gI8q
	mvwn45WfPKGDpBu77MYRHbG+MDDJOpvDnQha64PVFEJo3jR9fNs0Y0bfvmVjBa6/FER64hKxzal
	hQ1tNRy5ed4JRMrPlsUoMQ3K2cORU1OxT87zWZfu/rmBCAdJb7gh++fQG++9a2JSM3ZM513LaIE
	6GlawDG6GmOdPKvlSn60iW+kAA84xKTeN+eDrXAmiJYVIwF89i+oV0G1r/EK/JoNBsMBc6U88Ww
	nuNcE1/yC1E01aGID+Zr5DLVb43D1AZB/knEZUCdIGNuOdc990AUGt3X5DEzbStMA2mWkjqwkwj
	h4kaC0EqQpuzm7HbJYhukgPtUX1LLjXYQemBrly3pFbUMv7tHhLjHmB7dc11HcuWvS5NRAUc4h2
	WFfqlhDWfZdBToImp2tzeH4w9TWGs=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr99112465e9.7.1798022320154;
        Wed, 23 Dec 2026 02:38:40 -0800 (PST)
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr99112055e9.7.1798022319797;
        Wed, 23 Dec 2026 02:38:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm129793175e9.0.2026.12.23.02.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:38:39 -0800 (PST)
Message-ID: <36b6206c-9ac4-4370-a549-8f2f0a841bd2@redhat.com>
Date: Wed, 23 Dec 2026 11:38:37 +0100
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
Subject: Re: [RFC PATCH v5 17/21] target/arm/kvm: compute host-supported
 values for ID register fields
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-18-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-18-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add kvm_arm_field_get_supported_values() which, for a given ID register
> field, builds the set of values KVM allows it to take on the given host.
> 
> Non-writable fields are pinned to the host value. Writable fields follow
> their per-field constraints. This function must be updated when KVM
> starts exposing a new writable field that is not lower-safe (which
> should be an exception than a norm); hence the special handling of
> TGranX_2/SpecSEI/L1Ip/MIDR/REVIDR/AIDR.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -------------------
> Changes from v4 -> v5:
> - Directly return GArray from kvm_arm_field_get_supported_values
>   and directly take in the host_val.
> - Not adding yet another list of QEMU writable register as a case of
>   non-lower safe field becoming writable is rare.
> ---
>  target/arm/kvm-stub.c |   6 +++
>  target/arm/kvm.c      | 112 ++++++++++++++++++++++++++++++++++++++++++
>  target/arm/kvm_arm.h  |  16 ++++++
>  3 files changed, 134 insertions(+)
> 
> diff --git a/target/arm/kvm-stub.c b/target/arm/kvm-stub.c
> index 4c5b68d608..4e2c842585 100644
> --- a/target/arm/kvm-stub.c
> +++ b/target/arm/kvm-stub.c
> @@ -142,3 +142,9 @@ void kvm_arm_destroy_scratch_host_vcpu(int *fdarray)
>  {
>      g_assert_not_reached();
>  }
> +
> +GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
> +                                        uint64_t host_val)
> +{
> +    g_assert_not_reached();
> +}
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index ccf444ffe2..fe7104f295 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1310,6 +1310,118 @@ bool kvm_arm_cpu_post_load(ARMCPU *cpu)
>      return true;
>  }
>  
> +static bool field_matches(const ARM64SysRegField *field,
> +                          ARMIDRegisterIdx index, const char *name)
> +{
> +    return field->index == index && g_str_equal(field->name, name);
> +}
this is not kvm specific. Can be moved in target/arm/cpu-idregs.h

> +
> +static bool arm_field_is_signed(const ARM64SysRegField *field)
> +{
> +    return field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran4")    ||
> +           field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran64")   ||
> +           field_matches(field, ID_MMFR0_EL1_IDX, "InnerShr")      ||
> +           field_matches(field, ID_MMFR0_EL1_IDX, "OuterShr")      ||
> +           field_matches(field, ID_AA64DFR0_EL1_IDX, "DoubleLock") ||
> +           field_matches(field, ID_AA64DFR0_EL1_IDX, "PMUVer")     ||
> +           field_matches(field, ID_DFR0_EL1_IDX, "PerfMon")        ||
> +           field_matches(field, ID_AA64PFR1_EL1_IDX, "MTE_frac")   ||
> +           field_matches(field, ID_AA64MMFR4_EL1_IDX, "E2H0")      ||
> +           field_matches(field, ID_DFR1_EL1_IDX, "MTPMU")          ||
> +           field_matches(field, ID_AA64PFR0_EL1_IDX, "FP")         ||
> +           field_matches(field, ID_AA64PFR0_EL1_IDX, "AdvSIMD");
> +}
same

> +
> +static void ranges_add(GArray *ranges, uint64_t min, uint64_t max)
> +{
> +    ArmFieldRange r = { .min = min, .max = max };
> +    g_array_append_val(ranges, r);
same

> +}
> +
> +GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
> +                                           uint64_t host_val)
> +{
> +    bool is_signed = arm_field_is_signed(field);
> +    GArray *ranges = g_array_new(false, false, sizeof(ArmFieldRange));
> +    bool writable = extract64(arm64_id_regs[field->index].writable_mask,
> +                              field->shift, field->length) != 0;
> +
> +    /* A non-writable field can only ever hold the host value. */
> +    if (!writable) {
> +        ranges_add(ranges, host_val, host_val);
> +        goto done;
> +    }
> +
> +    if (field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran4_2")  ||
> +        field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran16_2") ||
> +        field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran64_2")) {
> +        /* Either support the host value or the "off" value */
> +        ranges_add(ranges, host_val, host_val);
> +        if (host_val != 1) { /* 1 = "off" */
> +            ranges_add(ranges, 1, 1);
> +        }
> +    } else if (field_matches(field, CTR_EL0_IDX, "L1Ip")) {
> +        /* Only safe to downgrade to VIPT, other values are reserved. */
what do you mean by reserved? 0 is reserved but others are not.

> +        ranges_add(ranges, host_val, host_val);
> +        if (host_val != 2) { /* 2 = "VIPT" */
For all those special handlings, can you explain where the safe policy comes from?

> +            ranges_add(ranges, 2, 2);
> +        }
> +    } else if (field_matches(field, ID_AA64MMFR1_EL1_IDX, "SpecSEI") ||
> +               field_matches(field, ID_MMFR4_EL1_IDX, "SpecSEI")) {
> +        /* It is safe to upgrade SpecSEI to 1, other values are reserved. */
same question here

> +        ranges_add(ranges, host_val, host_val);
> +        if (host_val != 1) {
> +            ranges_add(ranges, 1, 1);
> +        }
> +    } else if (field->index == MIDR_EL1_IDX ||
> +               field->index == REVIDR_EL1_IDX ||
> +               field->index == AIDR_EL1_IDX) {
> +        /*
> +         * No restriction on value that can be set for implementation ID
> +         * registers fields.
> +         */
> +        uint64_t max = 0;
> +        if (field->length == 64) {
> +            max = ~0ULL;
> +        } else {
> +            max = (1ULL << field->length) - 1;
> +        }
> +        ranges_add(ranges, 0, max);
> +    } else {
> +        /*
> +         * After handling the special cases, other writable fields are
> +         * either lower-safe or signed lower-safe.
> +         */
> +        if (field->arch_value_ranges_count) {
> +            for (uint32_t i = 0; i < field->arch_value_ranges_count; i++) {
> +                const ARM64SysRegArchValueRange *r =
> +                    &field->arch_value_ranges[i];
> +
> +                if (is_signed) {
> +                    for (uint64_t av = r->lo; ; av++) {
> +                        int64_t v = sextract64(av, 0, field->length);
> +                        int64_t hv = sextract64(host_val, 0, field->length);
> +
> +                        if (v <= hv) {
> +                            ranges_add(ranges, av, av);
> +                        }
> +                        if (av == r->hi) {
> +                            break;
> +                        }
> +                    }
> +                } else if (r->lo <= host_val) {
> +                    ranges_add(ranges, r->lo, MIN(r->hi, host_val));
> +                }
> +            }
> +        } else {
> +            g_assert(!is_signed); /* No signed field with no arch vals */
> +            ranges_add(ranges, 0, host_val);
> +        }
> +    }
> +done:
> +    return ranges;
> +}
> +
>  static int
>  kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
>                          uint64_t newfv, uint64_t *appliedfv, Error **errp)
> diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
> index 7b9cf8a733..fb750ceaea 100644
> --- a/target/arm/kvm_arm.h
> +++ b/target/arm/kvm_arm.h
> @@ -173,6 +173,22 @@ int kvm_arm_read_sys_reg64(int fd, uint64_t *val,
>   */
>  void kvm_arm_add_vcpu_properties(ARMCPU *cpu);
>  
> +typedef struct ArmFieldRange {
> +    uint64_t min;
> +    uint64_t max;
> +} ArmFieldRange;
you can directly use struct Range  in include/qemu/range.h

I can do the same in 
b3b8de5d2854  arm/cpu: Add infra to handle generated ID register definitions instead of using ARM64SysRegArchValueRange

> +
> +/**
> + * kvm_arm_field_get_supported_values:
> + * @field: The field to get the supported values for
> + * @host_val: The host value for the field
> + *
> + * Returns a GArray of ArmFieldRange structs representing the supported
> + * values for the @field
> + */
> +GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
> +                                           uint64_t host_val);
> +
>  /**
>   * kvm_arm_steal_time_finalize:
>   * @cpu: ARMCPU for which to finalize kvm-steal-time

Thanks

Eric

