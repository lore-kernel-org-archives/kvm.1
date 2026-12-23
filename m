Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023863;
	b=AmcyljRX/AJZgUrkngcUoaeSnsXgyvZkp8aVA8vIDQIQFzNlz+i0PU0ou+WImN82m83w
	 +GCvTFb73tqNYVC/2XQQvSiRsqHQsEJ71elj8wmUTWE3tMw9iCpuHyh6OMMhMwVuWS3Zb
	 a+cB7nbZIWauHhTeorEYS/zcgPWp37fL9ORQOPfoZ+S07GBmD66KUxrfEAxubkGE89/Hl
	 7G1QWsI37gt0CHQPRv+HZnUtgEKRidHqLlvhmik8H+/stobmV/UJ6X6OPIucwgkv2RrkH
	 bDyMtwcChPo+HbMhCoe9Md1DI3QXT6ueIRfnBU2KmZHmrRiouIPkOmT1knztzH/hsAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023863;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZoGkDT+89dXpkwbVvMvSM8H2vMIYKlNOyECr9P0tDGQ=;
	b=sPwAQW5YF4jJjbcM6p1PwrCnBPRkL89vP9clsA7xGECeyEabn4lHeBJFqxwHpQmyINEl
	 I1pmu5UvdCR1DF/2VR/TlNMKb2Q3Ao/IdQVy4XqsqZ4af0S5DHACOgaEVL/pBgCHtyIfO
	 Wnu8LC3uZjBrDWmJvaA1Jho+UBF4xLK8yKsip7O8HO9B5+6o26rCaiu1f3mOSjVgF7nz9
	 fjfIMrfPKvR8NszFL5Hk2wbJnO8ZjJVFYygVxrxiHUuBUNjQ0eOndfAmsl64IK38Nudd/
	 gxrspyHAD06HYQb7hKAkP3wgnyjVrBrROx7gShB/H/9wkabeWMp430IMhDyHKJ36G5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cF7rYrWI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bsNQZypx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790AC606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 11:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cF7rYrWI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bsNQZypx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798023861;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZoGkDT+89dXpkwbVvMvSM8H2vMIYKlNOyECr9P0tDGQ=;
	b=cF7rYrWIIw+gzYxPvOZz+ruFRqfYuDA2a2JM2qI0UFJ6AGCoAO6BIpX1SQTq6/vyqBVEAo
	vlugPuqTpYE6IL0SUEXUqIwacC3ODNJZACixeLdgbkqvhTA7sgVQCHmaaLcZT9F892pEy4
	A6a3/RPwLb7b/Ipvj5uyCqRvUAdKBYw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-3BeSzCdkPVCSnD3VHsR9TA-1; Wed, 23 Dec 2026 11:04:19 +0000
X-MC-Unique: 3BeSzCdkPVCSnD3VHsR9TA-1
X-Mimecast-MFC-AGG-ID: 3BeSzCdkPVCSnD3VHsR9TA_1798023858
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4effafc7e82so1286458f8f.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798023858; x=1798628658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoGkDT+89dXpkwbVvMvSM8H2vMIYKlNOyECr9P0tDGQ=;
        b=bsNQZypxZTTPK1BSTcufSm4yX9KMcWINbqZ62M8rEsZrEA/4jLsMVJZTVMBiKC0U7v
         QP7kvMAXAgO0xikLSKqcElyLdg0Kf8wmvWgtI/TWtc8giybtkF/5dIACal2Zu8BkAeSM
         Acm7Y8EM++037llDD3ICYYo6iNP2IkSm/V1zhP57zpMyD5G+e3R93vS8xbY7KP55vwQh
         bzFNwQEairT0CASWvNmyN9CZzQ/l4q7ilEhgc+OejL55seXGlq3krRdejEbEgWTBOFS/
         4GQfzPdR3hffm+l0usI9r1/YJWDu2/pxYPBVe56mkqgsDEUGO4sUFFDYwHCKRahTo+tD
         /Y9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023858; x=1798628658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoGkDT+89dXpkwbVvMvSM8H2vMIYKlNOyECr9P0tDGQ=;
        b=MDMwkUfqPiRBRMCXpRFhle0s2TTcKzplu8CDm+IZCWGcwH6cibhkzFt+tOwWGFI3Mp
         Xh/VxngDp9F3d034aA9yAnvcd8KyS77mxtsgRR6fSnDUMEBHhcnPGKibLg/vuugdgw42
         JuyL92HdmxEJPqlZAsNetSrccAPtJFi01tj30F01cCsmOx+H5dPoapD9PbCz1c5iURRE
         3VYc1Y3LDj4W1rbSoNhZjTM6g/IbTMj8UcnJmUzxxAIQ6ri7bX0bh2w7uifW76weA23P
         WAjwJkWPiMQJwJAsUGpKikyNUrx6QmyLR2DqFPmTnPr1AtNPrrhmcxgZ9KpZ2mHPAHNn
         mFUQ==
X-Forwarded-Encrypted: i=1; AL+hErE3aaJAOz2aMGR5kfaeXNCf5FM5v8JU5qPu0Y6gclJ7pAq74M86Dmw8RPEXiykAMtR4xN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHktU4Fc8YAamBc8n9RJn4GDWXpvVIEwATIoMpOMvYGo3v2N0G1
	IaRnpbnxLfFRdL0obVSGdItnJm6TZe/FGu64iFDxxVan9C1sSNd1uBBGV7NFMelQsotNLYCQvZ8
	t4e1Uz06wkEq5eq9u3NvwLdyKhyMqHAwZRm1fknBSlQX/saHWJCJxNw==
X-Gm-Gg: AZFdTZc1CLhnaRKAtiQcmflWN0/AbdZZSNuijbsuLEDtV1qzAgbUQBp4doX8e2lqzAm
	mb8jZfU1GSTKtlbtXpuesbLtXeAJvAeT5LzRTT7yYp7d+2SxiPnFoLC8O0/ng3eX5UefT3djXu2
	hSh9RCdX2s/jbYGWBSTEtL6m0bGi8eFyd7IL79UhE+WfKv57mID0DgwdK08jkFwI6K+hmq3sdNr
	YHwC4mZzg+SCknEpISTciYF+XuOjTHoGU5wxl3E9CmJTZU4VOgn3NPXHwjO3uMNujFbQhexG43J
	CFXj2CwWpkDd5tWuiz9U+gEIMaV2zRXAfnogxaFAD2geJY+5yI6vl00hrDZy1Bw50Q+NhNTpTsd
	blAdDuPhKlYIQaZA8kZ7E33EkZP2Wp4i2i5dZkF4pgmew+ketdF4HzrCQ5UiY9mkm2T8bwBB275
	pbnmzfZffK6cw7jvVTf+eUPalWoA==
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id ffacd0b85a97d-4f14b0ca57emr773310f8f.24.1798023858005;
        Wed, 23 Dec 2026 03:04:18 -0800 (PST)
X-Received: by 2002:a05:6000:420a:b0:4f1:4b0c:a2d8 with SMTP id ffacd0b85a97d-4f14b0ca57emr773265f8f.24.1798023857604;
        Wed, 23 Dec 2026 03:04:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm26266011f8f.19.2026.12.23.03.04.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:04:17 -0800 (PST)
Message-ID: <3b971b41-f633-4e5d-a60f-7d4a214877a0@redhat.com>
Date: Wed, 23 Dec 2026 12:04:15 +0100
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
Subject: Re: [RFC PATCH v5 18/21] target/arm: report 0 as supported for ID
 fields gated by vCPU init flags
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-19-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-19-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Features like SVE and PAuth and SVE are configured with vCPU init flags
> and hence the writable masks for those fields are 0.
> 
> The supported-values list only shows the enabled host value (e.g., 5).
> This falsely flags a model as blocked, even though the features can be
> masked by omitting those flags during vCPU initialization. For these
> fields, even if KVM reports them as non-writable, we explicitly append
> "0" to the list of supported values if the host value is non-zero.
> 
> We can only do this for SVE and PAuth as those are CPU-properties and
> MTE and EL2 while being enabled with flags, should not show support as
> those are machine controlled.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 
> ----------------
> Changes from v4 -> v5:
> - add PerfMon to kvm_arm_field_off_via_vcpu_flags
> ---
>  target/arm/kvm.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index fe7104f295..cad4a58826 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -1338,6 +1338,28 @@ static void ranges_add(GArray *ranges, uint64_t min, uint64_t max)
>      g_array_append_val(ranges, r);
>  }
>  
> +/*
> + * Some fields are reported as non-writable by KVM but can still be
> + * disabled by not requesting the corresponding vCPU init feature flag
> + * (SVE, pauth). The supported values are derived from a scratch vCPU
> + * whose init flags may differ from the real vCPU, so for these fields
> + * '0' is a supported value in addition to the host value.
> + *
> + * Intentionally excludes EL2 and MTE as those are gated by machine
> + * properties (virtualization=, mte=).
> + */
> +static bool kvm_arm_field_off_via_vcpu_flags(const ARM64SysRegField *field)
> +{
> +    return field_matches(field, ID_AA64PFR0_EL1_IDX, "SVE")   ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "APA")  ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "API")  ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "GPA")  ||
> +           field_matches(field, ID_AA64ISAR1_EL1_IDX, "GPI")  ||
> +           field_matches(field, ID_AA64ISAR2_EL1_IDX, "APA3") ||
> +           field_matches(field, ID_AA64ISAR2_EL1_IDX, "GPA3") ||
> +           field_matches(field, ID_DFR0_EL1_IDX, "PerfMon");
I don't really understand that patch. If the field is not writable (per the writable mask), any value different from the host one will be rejected by the host. So exposing a different value on top of the host one looks wrong to me. This is the composite legacy option that can take another value but not the SYSREG prop value, right?

Eric

> +}
> +
>  GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
>                                             uint64_t host_val)
>  {
> @@ -1349,6 +1371,13 @@ GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
>      /* A non-writable field can only ever hold the host value. */
>      if (!writable) {
>          ranges_add(ranges, host_val, host_val);
> +        /*
> +         * ...unless it is one of the fields that can still be turned off
> +         * via vCPU init flags, in which case "off" (0) is also supported.
> +         */
> +        if (host_val != 0 && kvm_arm_field_off_via_vcpu_flags(field)) {
> +            ranges_add(ranges, 0, 0);
> +        }
>          goto done;
>      }
>  

