Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438635;
	b=k6n78biNi6oG3+LmLanW4yR1d3/7ZdldzprOVGBUTzmHkN5HkNv8Mmyrtb8ZhMhHvGML
	 8Y3uZea2QHP3xspR8q2pQrfJKX0+9Rd2Jub7kCamSR6RkCEpxlwO22C3MLyFkmNuucVpw
	 cniGeHjfeSunDyTCwTfyJ3OzM9ecVvgckV0nDEGQWdSY+ixN+bs0yj3mh79VWSwjFZptA
	 uE3qnIDOtwlTqqkNVgvs/bWoYw2sWTZVtcyvDNT70buG1jZpTzNeUfvyg1E6vZYOF0oHK
	 k5Lmwf5IIBBIbXsyhqMugvikxQPC8sOT9R2H4Ql3oBLAma+mtR2jWbfCWBn/QzKWGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438635;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HoroC0Pac7THSzr4WYP8dLHek4/y8u1eIchPsTgCaoc=;
	b=XIAsiorZm+eGV17+zx4/4Zzi2RH+KHoFVE1HeWMQJ3KKgU5uRjJL6NbRFYSnwfaxH7dw
	 SzP3t150Ezqdk1ecCQjIbxwoYMR1Dd20XInFWKsOK4FTutks9XRSuSdn67IHxPppXP4pR
	 hZplK+SUiFs8pafOtGL+1QGrQlsIVwhIzN340tO021puLwkL9QoS6p4ckw6UaFgtkrw8+
	 TDgzAGprmC4IzfA+0Zk7kUJXadjXaANBKFwDQ8hINE7x/zPWufts8+EiH4RMXrA+qpoZv
	 iz19DHYq8Zz2nLS4xBl/gnWU1DXht9NB2TAQ9rjapG02LT/JuWPKDke8mwDfOI4F2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LzrACb69;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=otvQPQBs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7504606A32F
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 16:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7504606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LzrACb69;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=otvQPQBs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797438633;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HoroC0Pac7THSzr4WYP8dLHek4/y8u1eIchPsTgCaoc=;
	b=LzrACb69nifWUwU5ehFMO6+uTgpvbnCUb/wsor7sWbRbrjBugj1MFqBhLLCbWA4dp3yfrg
	MgnKxCW8/8PVkQgiYb/kMVQkafrWhbXU4Qez37jkrqRuppITx4oOxtwMGONslldZIrrS+4
	mlmVleI6nMt+bxXXyhGCxOeYiq1Y2TQ=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-351-B2mO4nLYOuKtt9HodJmswA-1; Wed, 16 Dec 2026 16:30:31 +0000
X-MC-Unique: B2mO4nLYOuKtt9HodJmswA-1
X-Mimecast-MFC-AGG-ID: B2mO4nLYOuKtt9HodJmswA_1797438630
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a68703d177so1345249f8f.2
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 08:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797438630; x=1798043430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HoroC0Pac7THSzr4WYP8dLHek4/y8u1eIchPsTgCaoc=;
        b=otvQPQBsgueMiWOMYQWnf++hXsg7y5XUSWCdqZh6Ur6EI6kUgbEJFMxFKsQJJ0Ry4/
         /9qIyQWUPbSSrdZTuIYuqNmOU68h9cU2RooafDgj9kxqyGBJvkx7Wqu5mbS15cJdDyld
         O0wutUYQs80t+bh/9kq8DZEGFjFrPdFODbcDh50LzKbWkq12fgjzcnEkTKodY8Z7YlZZ
         Cp5A9fnPpG5Da4mcTB0BPPFsDJ6ocj1uVrY8NbYbcnKgznZEXUE01a1Gt8mkU5yymtz2
         rEJKkk1VBNwftoEDFbw29EQB2ZhomC9/uP2dNn3pkxr1rDUcu9vMSm4svlnkyeyJZj68
         lBrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438630; x=1798043430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoroC0Pac7THSzr4WYP8dLHek4/y8u1eIchPsTgCaoc=;
        b=E9npoa6NNFNzrk/CmYpkLBC7SkDkl7Rw7JY/0UwMEbwYnycedrv7lNB+BwbklaFn5m
         5hO2qMty25qoZDnKQeUXB/Vb5o/YJEIaCnL3ShXYN7eX5Iz4e0+h8EKlRZk9hOAh62qr
         tFywjQ3CANgA2uC3nAU46OKG2j/P5giRzRr3vepVgGKXDv6oVQZXcBd7ydM1IYy9NEaq
         VW0l3JkpyxMNgoEiS0soLPxw5F3Q/GH6V14/vb/iqpEzg7wUNGA2DcET2VUe/ssph+Ey
         wY/rdvSpCA1d7wE5Xs57HSi9D+yxafdvBfI6RTd9km3dMp/FxrLwynFdQeAGNPND3YHq
         aNxg==
X-Forwarded-Encrypted: i=1; AL+hErEL3jYi9wf8DRo6RHZnw/QpN4BMu1mXVauTq/Cx/BnOSIGow6GQvZT0v7VBWUAhf+OxSWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvxy0A9hfmWGPH5GjqKAMFsK98VVXOeEAzmCjFGaRYT9Ye5SGC
	25bgEL5+WbxXkvr2gwCMsrDVAZRqIxdUUssBQE4I4ik38YEIYDJ7bKWCfAzQ/eqtP8af39M2I5R
	bk/kM/P1AxhOJY8m3gkY+eg6vift0ygpsB0cMPqqMBwcxZwxtfKl2Uw==
X-Gm-Gg: AZFdTZeCnpeXidqHB/RFjTt37Oas+IZfq8ujMJJMz1p5Nz8ta/cWxXCezw2noN6uI2g
	xqCZ4j5o+WaxlHPOe3j/MqZOuDc5UzVakQCaY1LRAXLrRVlIulZiAkW60qGIx1p0bZqx03g8lQz
	zXKqu5C7b041OFfP8Sja+K5WlAMl5H5VBFA0QOUlYYeQgIpE8p5ZeQowQcbqxGXlPdadwBDxG1O
	UyznRH9o5p/QkarUQ6ox/oDOX+tVTepipU9rcR5RsJltWWZAVE7eZo+zM8CsmybAWjHdDnGyqOe
	/H0Agl99bjl2adCvnHUd1Pc6oBFev8PBxvp24dcXjpbx351ymUfppBhl7ZPhsjpqPTs4wJ3wKkf
	ox6BADCsnXPHh16gAvkAPg1hwCd6O+nYY1abf6aw/pK9bRuMy9XX3SyiO1YvOd5dth6uLbbvI9j
	BpRJbSNF4a4kL35PcWVZsuKeCJtko=
X-Received: by 2002:a05:6000:178d:b0:4e9:1c8b:bcd7 with SMTP id ffacd0b85a97d-4ea55e1602dmr6650170f8f.0.1797438630177;
        Wed, 16 Dec 2026 08:30:30 -0800 (PST)
X-Received: by 2002:a05:6000:178d:b0:4e9:1c8b:bcd7 with SMTP id ffacd0b85a97d-4ea55e1602dmr6650106f8f.0.1797438629702;
        Wed, 16 Dec 2026 08:30:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm7089890f8f.36.2026.12.16.08.30.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:30:29 -0800 (PST)
Message-ID: <90f76815-2a63-471e-9844-9e26d797b065@redhat.com>
Date: Wed, 16 Dec 2026 17:30:27 +0100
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
Subject: Re: [RFC PATCH v5 04/21] target/arm: expose all ID register fields as
 properties
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-5-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-5-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,
On 12/8/26 4:39 PM, Khushit Shah wrote:
> Upcoming named CPU model infra will require exposing all the field
> properties.
> 
> Furthermore, this exposes the host values of all the ID register fields
> to the management stack, which can use them to infer migration
> compatibility constraints between different hosts.
> 
> All non-writable fields properties values cannot currently change from
> the host values as otherwise the KVM writeback will fail.
> 
> Handling of fields which help in constructing vCPU init flags follows
> this commit.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/cpu64.c | 25 ++-----------------------
>  1 file changed, 2 insertions(+), 23 deletions(-)
> 
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index ba616fe654..245a313e18 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -1052,10 +1052,6 @@ static void get_sysreg_prop(Object *obj, Visitor *v,
>   *
>   * @obj: CPU object
>   * @reg: Description of the sysreg
> - *
> - * Always check the consistency between writable_mask and register
> - * fields description: if a field is writable make sure all its bits
> - * are writable. Also make sure only named fields are writable.
>   */
>  static int
>  aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
> @@ -1080,18 +1076,6 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>              continue;
>          }
>  
> -        if (field_writable_mask &&
> -            field_writable_mask != MAKE_64BIT_MASK(0, length)) {
> -            /* only a part of the field is writable, this should never happen */
> -            error_report("field %s is not fully writable! (0x%"PRIx64")",
> -                         field->name, field_writable_mask);
> -        }
> -        map = map & ~field_mask;
> -
> -        if (!field_writable_mask) {
> -            continue;
> -        }
> -
>          if (field->index == REVIDR_EL1_IDX || field->index == AIDR_EL1_IDX) {
>              g_assert(field->length == 64);
>              prop_name = g_strdup_printf("SYSREG_%s", reg->name);
> @@ -1105,10 +1089,7 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>          g_free(prop_name);
>          nb_sysreg_props++;
>      }
> -    if (map) {
> -        error_report("%s has writable bits which do not match "
> -                     "any named field! (0x%" PRIx64")", reg->name, map);
> -    }
> +
>      trace_nb_sysreg_props(reg->name, nb_sysreg_props);
>      return 0;
>  }
> @@ -1126,9 +1107,7 @@ static void aarch64_add_idreg_properties(Object *obj)
>      for (int i = 0; i < NUM_ID_IDX; i++) {
>          ARM64SysReg *sysregdesc = &arm64_id_regs[i];
>  
> -        if (sysregdesc->writable_mask) {
> -            aarch64_add_one_idreg_properties(obj, sysregdesc);
> -        }
> +        aarch64_add_one_idreg_properties(obj, sysregdesc);
I already commented on that.  Nothing prevents you from having named vcpu models exposing all id reg fields while host model only exposes writable ones (advertised by the writable bitmasl). If my understanding is correct here you also modify the behavior of host model which is unexpected in this series. Please comment on the prereq series to raise the discussion there. It does not belong to this series.

Thanks

Eric>      }
>  }
>  #endif

