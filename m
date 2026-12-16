Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415397;
	b=ia6MkPh+MS+ML6HMYkTG9DP4iNsk8fuBv87zF1tUJQ6XmDQUMblaMBub3q5ZPGA3ncLk
	 Mzm00lM0QPiksjCC6niwlhBaJ/lnjfSfHb5ITdCLfbNIyQ6d38DBIdJkgHpH4ucvFqMdZ
	 VHxfTl5pPro1HQ7m5r1RLupYgfnI46O8WK/pJii+7TPLyiP0ggVqYogOWEf1v5iSQoV7h
	 ACG02U5pOM5DO9cQTCVJlX6Bdsjy7TqYbY+BvzkQSuWxYpWp+63W+fLYeRLB/55149Mhl
	 CtNa3sCit7NznFSAEcAy9vuX1ABTDkvOTpD5lb3dW2tSarXHQasbKBZ+6pxhDfWUrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415397;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+7sp8saFZIJYfBbChjwGsR5tguJWCvXnGUSMLWkH06o=;
	b=zwCbAa/L6IGbVConzyEl1L0gBZ1THhAo/WWVt3W07zF5AXxfX3V8z5gPhX+jyQ//8Qp5
	 pRmXmZyGplBgTDb8hSMMpu544ismeN1qm12xGHLlDc3m3fTSOiKo5UCZU3HiQSL6IsuGq
	 o/zqsygmjEIiwa2Emo/aYYNqr82bjrPPH5idLU9I37UcFSqQ+QVJEOpxJWfFanltk7bpo
	 FUlfXeHR1Rq2dNXn2iwA/pVJZcvGbRlNRKvc6SRpuB8G0acTz3hGD5wiTSDrkvgIwVPC8
	 fJbdD2gkKSVSOKlahc4+DGD3lG54xG8dU+bwpVGng9EmXp7W6k7xs96+SQJAZUQTiBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VvGtX+nT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HtA1cV9M;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC385606A31F
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 10:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC385606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VvGtX+nT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HtA1cV9M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797415395;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+7sp8saFZIJYfBbChjwGsR5tguJWCvXnGUSMLWkH06o=;
	b=VvGtX+nTF9JXBjIIeShOzV4mBYcUpTQZyE8SV872wmFYnYw5HGWApdTcZ7RQOWZfxjAvjV
	WRgmudMl012uswwUpDWUsvddd0Jbul72bklLGFYsBq2yzD02mkn9VvuGN0218Avtt3FNJ8
	8tkidcWItWrMdEeZLcB9Fjzh9rTW+fE=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-321-rOUsin_AO8OJ4fxRItPQ7w-1; Wed, 16 Dec 2026 10:03:14 +0000
X-MC-Unique: rOUsin_AO8OJ4fxRItPQ7w-1
X-Mimecast-MFC-AGG-ID: rOUsin_AO8OJ4fxRItPQ7w_1797415393
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e3359d4d4eso1273203f8f.2
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 02:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797415393; x=1798020193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7sp8saFZIJYfBbChjwGsR5tguJWCvXnGUSMLWkH06o=;
        b=HtA1cV9MJ+fFryIOQ+4PT4z/V20nisG3MD1suIcB17uVX6/T1KJzS9FMeeHlAy9R1h
         1UNEnJXIIriehliS5fmIL5poHrUq0C6+6h+pN1uB0KJibDH+8OMTG3EVbgEllk+YOuSJ
         PMl4W9K3Lf+glwdJRKAn0LJkTiIwZ836hynJSpten37Ep+i4LNHU2PnuQ05TxRGjB40f
         e7wTWs4DrawyAWQZo7XGRZqGA8aE2/p1MaahYSzbFJbiFWmg3mHnlEq6ssVodjvTvpTb
         f1IUp625L1JNYMiC21rWkwROGVDzbLnsyVqfkIaIlD9F9ABTs5gSLAnXy8NlvUSMuSkZ
         NZYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415393; x=1798020193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7sp8saFZIJYfBbChjwGsR5tguJWCvXnGUSMLWkH06o=;
        b=bgqhlVPysHL1DQeu6L+KFHjexbgoV3+84mONcHE8v0vUQBMhLQtn3xTU1JrnhVED9H
         IGt5MorvMQ9CAD5vBpQSJgFBuf8c+LXauFxGqu8opKTF/iI/n4AovbrvoCU+MrY0Rn9R
         is5SxTCpaLsTXSjKb0PYsnYf13GCYYYm80A1jQodMFSIn8jF+8f7taz29WklXFhh2o2H
         6PVX6T3/7NQK31ka31nJwZBSgA8q/1QdVkXzUVQxqgt4APFLmyJdmS+YiOLK7JztNxoo
         gi1lpPT+cE//8YGRoVe0yg2JCKkBSXvGabpRfcam2h9nPIsYVwc3GN4jxS4EJecn5GyP
         3B7A==
X-Forwarded-Encrypted: i=1; AL+hErGwIZ18qjWX5MklqFmtpLDs8s7mFjmCYO/DYBIMmtakQgimdwqqOOkaDzhVyHEhJkXDVHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUrEjqdHtXhDKFmG3Nqs27eCC318Nquga6+xBx0UvLobDhTxfm
	QXP0r3w4zvzjdW++N6DMlNgsGDcHMN6peOIpFCSSKXUpc9jqFT1UAlAh8NPKiIh48JgtHadt8Av
	i3Z9jCnmvTOLiRvptTlU9A1tDZ7cJKfoHMnGXdpB5MpikxsrPKmWsLA==
X-Gm-Gg: AZFdTZfjLQV3GaakJmO043DlzyvVQyGTBUElHILYQWSL35kyJPvvZMUpl2cH61F7PKU
	AUx7pKE0bExRSicmlypHATzsGi1bC4wrCZ1m5Ps/8ionQxpuO7cCpIHgI3iYDNoaePI2/kQUNOq
	LAveAf3sb54xp4gpbACZfMr25Cdse2l7t3+LgHifa7kHdxLeaqxfg2g9UV1zGBIdRC2QZj3EnQi
	4upRhR2kxa3rWJ0gILC0S+SwVBB2v8BhmA2RrEtj4O3ize8S2yufZJ7l4bG5rQShd0hKoAaxko2
	3gx6DngtYF9OHV0qYl81pMRIy7O4f7b6BXRN2YAonpX7ArnQdkXScx260e9CI22YydZrrDBQBSG
	0ysMowgp/iqM4At6YKiLBtC7+VRWH7vbmoWTxIXmaQIMDySQ9AibM/XksePolRbEKLNcvXnyt6S
	eq02tWc24HZOQ3/MweXLvS3eOT7tY=
X-Received: by 2002:a05:6000:2087:b0:48e:b62:d133 with SMTP id ffacd0b85a97d-4ea7a886acfmr2946226f8f.5.1797415392726;
        Wed, 16 Dec 2026 02:03:12 -0800 (PST)
X-Received: by 2002:a05:6000:2087:b0:48e:b62:d133 with SMTP id ffacd0b85a97d-4ea7a886acfmr2946150f8f.5.1797415391919;
        Wed, 16 Dec 2026 02:03:11 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f26a9sm4756020f8f.47.2026.12.16.02.03.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:03:11 -0800 (PST)
Message-ID: <9a808fe1-1ef3-4492-9b12-c536bd90aa5c@redhat.com>
Date: Wed, 16 Dec 2026 11:03:09 +0100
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
Subject: Re: [RFC PATCH v5 06/21] target/arm: skip creating SYSREG_ properties
 for few ID registers
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-7-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-7-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Few ID registers (and fields) should not be written back to KVM as
> either KVM does not expose them, or KVM own's them, or QEMU does not
owns

> properly support them.
> 
> Those are:
>   - SMIDR_EL1: KVM currently does not support SME and hence also does
>     not expose this field to the userspace (no r/w).
>   - GMID_EL1: KVM does not expose this field to the userspace. This is a
>     genuine miss when MTE is enabled for the guest.
>   - MPIDR_EL1: It is per vCPU register which KVM owns, let's not create
>     a property for this.
>   - AA64PFR0/PFR1.GIC: This is owned by gic-version property and we
>     should not allow user to writing to it.
to write it. Actually you could and check it matches gic-version prop

>   - CLIDR/CCSDIRx_EL1: CCSIDRx is not correctly exposed today (no
CCSIDRx_EL1

>     properties for DEMUX registers and the normal SET_ONE_REG path used;
well the fact DEMUX regs are not exposed as props is a choice of this series and prereq series and if I understand correctly nothing would prevent us from writing/reading CCSIDRx_EL1/CCSELR using   regular KVM_SET|GET _ON_REG with KVM_REG_ARM64 | KVM_REG_SIZE_U32 | KVM_REG_ARM_DEMUX
    | KVM_REG_ARM_DEMUX_ID_CCSIDR | csselr_index

>     Let's not expose them till QEMU properly supports these regs)
> 
> DCZID_EL0 is an exception to these are it's not exposed but we can
> verify if named CPU models (or user) sets the same value as host or not.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/cpu64.c | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
> 
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index f09ad6308c..b473b0fe9e 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -835,6 +835,35 @@ static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
>      return NULL;
>  }
>  
> +/*
> + * List of ID registers and fields, which cannot/should not be written to
remove comma 

> + * KVM in normal scenario.
> + */
At first reading this was a bit confusing so see a mix or reg names and prop names. Wondering whether it would be cleaner to have a list of regs separate from a list of reg fields

> +static const char * const sysreg_prop_skiplist[] = {
> +    "SMIDR_EL1", /* no KVM SME support; not exposed by KVM */
> +    "CLIDR_EL1", /* no proper support in QEMU to expose cache ID regs */
Maybe move the comment above to cover the next 3 regs and remove /* ... */ below

> +    "CCSIDR_EL1", /* ... */
> +    "CCSIDR2_EL1", /* ... */
> +    "GMID_EL1", /* not exposed by KVM; genuine miss when mte is enabled */
> +    "MPIDR_EL1", /* per-vCPU instance */
> +    "SYSREG_ID_AA64PFR0_EL1_GIC", /* owned by gic-version */
same, move above.

> +    "SYSREG_ID_PFR1_EL1_GIC", /* ... */
> +};
> +
> +static bool aarch64_sysreg_prop_skipped(const ARM64SysReg *reg,
> +                                        const char *prop_name)
> +{
> +    for (int i = 0; i < ARRAY_SIZE(sysreg_prop_skiplist); i++) {
> +        const char *entry = sysreg_prop_skiplist[i];
> +
> +        if ((reg->name && g_str_equal(entry, reg->name)) ||
> +            g_str_equal(entry, prop_name)) {
> +            return true;
> +        }
> +    }
> +    return false;
> +}
> +
>  /*
>   * SYSREG properties that are known to map to vCPU init flags and should be
>   * pre-applied or checked for consistency before vCPU is created.
> @@ -1148,6 +1177,11 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>              prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
>          }
>  
> +        if (aarch64_sysreg_prop_skipped(reg, prop_name)) {
> +            g_free(prop_name);
> +            continue;
> +        }
> +
>          object_property_add(obj, prop_name, "uint64", &uint64_type_info,
>                              get_sysreg_prop, set_sysreg_prop, NULL, field);
>          trace_add_idreg_property(prop_name, lower, upper, field_writable_mask);
Thanks

Eric
