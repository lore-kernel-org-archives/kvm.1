Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978961;
	b=OAub+i5MAIrrChP7XkeeUx2KEAkY5hLCQrRHqy2ZrnCn1qKibnxXQJqZlnc2E/5m7VZx
	 hYeFARE1Pte1kMXkuPQol9guK26vtXPIoK3ngaSzoOsg1BbtpFeGovtGZLLpngRdQHmz6
	 pag5wNbGqz5y6TbrguWwYUlHJLXxLi5W402Z2Evfmt+OYgnMEg3Qd3Kg1uoo598AQPHhC
	 KQ9f270wyOu3BkHvB1NxjeTONr/180c2qT/KuXTm/m/cZ9ein+qpS3WJfCFQRlkx28oN8
	 55HXD47ELpRIbOPHsvqOnsHp3nF0GyGYimhzB8tJbjC4x1G/9sXyx3caV8kgw1mMtVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978961;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=l8hRFCVkokGWwmGNlqY5BDFo4dAOJikkercXqfUDhMw=;
	b=Ln6VAdz+0zS4OQWZSh5PnPAnfXpjK4qNX20TIvMK9hFH5pLjF6EBiCxMaDRrduQwS7DF
	 +lH3jyDVbh/WKMU6OZM2sLdpUjovtqf3Q9X+tgZ/8Onq2c/llEe+Phny9WUM/lMFt7aqG
	 rUdIuymAvmg72faMCm252N3dyFCXQSByh7z5socQyU9OM+oga54vR3n0wi7lGqBHCOleA
	 EwWmlnJsB4mRVsuNTFdel0JeaECYm9k/BTaO7XkHsvTBIxMLDzYxvY+1fw2CpkesMqUft
	 BYU0NNfE9VJaBli/TALdSo99Jis6gBARCQxjaca/+h0JdGYywIe5jexuhSo+NpJ2pxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EYfPML++;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqLZLpR2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97DF606A692
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 08:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97DF606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EYfPML++;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OqLZLpR2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796978955;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l8hRFCVkokGWwmGNlqY5BDFo4dAOJikkercXqfUDhMw=;
	b=EYfPML++ywltj7+OqTS0grqH6d+ZqtSxwBVwe7NBFQ9rae1984Q0mG+Uh9aC7Oyqiq+Hes
	QjimdHrLRGNWD4zCw19PLCbM3uX+N0Hpy82nkzIFZ8klUR733uCxylwmSXaoKjupsTcWH6
	q1cnsxRJIOlEa1PzZjURgEt+8awqF6Q=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-102-5x-S7lmLMqiL8s9f4gLsdw-1; Fri, 11 Dec 2026 08:49:13 +0000
X-MC-Unique: 5x-S7lmLMqiL8s9f4gLsdw-1
X-Mimecast-MFC-AGG-ID: 5x-S7lmLMqiL8s9f4gLsdw_1796978953
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so456872f8f.3
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 00:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796978952; x=1797583752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l8hRFCVkokGWwmGNlqY5BDFo4dAOJikkercXqfUDhMw=;
        b=OqLZLpR2MKDZmCg7x4oZBAaMCJyMwHrXcy+2aZG4euUkHqdG2N6Z7T5BZaAGrOI8A8
         gqzg49OtT/vEjywmzj9BbSJY+kgVyDIFepq1qf4CjHyIWYa6BCzp6trtI49Q8DnZmo4h
         A7NVvHezNZAawYAdaWI1UQyKuwdr2wRSjrYfp2tHd2YKhDoJQ49LG2ITD2xQeMpz+4dX
         DSSCML5s00d11XfshQjG4bbjsxCoxMcEwZVI2qxaqZhHteCsGirnaqqxj6P4/RaIvxqi
         fCwTci3maVx3wWQ1LWHfH0OfFQs08kVkxbrB90ET8DeMSQkS7RdP40tB9TUxcvkm9ODN
         3ANg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978952; x=1797583752;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l8hRFCVkokGWwmGNlqY5BDFo4dAOJikkercXqfUDhMw=;
        b=NFG6wWePVdFRfHdYLVk4dwNTqJYf9TcxsIVBiMaDUW15uqiCt/aKgjk7tFwIbMOTwz
         OpXhHih9xudA6U8EHbGX2PS1dYgKyAq9TWN9VuF2IYZNU0IE9x4LVFmNhPC5WwysUuBZ
         Vk7VHSqw2A9NzUyK2Ui5aP5Zfk9aq5vwgJ9z+/cSyP9+ImRc+Rlj9+9Y6ybpEhRL9FkF
         98TweGdHwGPrDxz/UF7JI7ggjS9QdaDcLt6+kFTtqtZ2x/BprW3JO/WezchvwvfewYhY
         V7nYsDw0TfE0mwBw3nRLcv/2pXbetxpe03ilstLPZsfX1jdWXtI+esPdqdnVcSL2aYrQ
         1nbQ==
X-Forwarded-Encrypted: i=1; AL+hErHBI/CBRcDGnoE+TTsJ+7Bc7U/0vBBwJzhrySLsi2FtmOt/xNxYOC7HdyN8GktTcK0ACnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdp44u08ojgq3pweCBUBIiewdIYSPqlMLRl1bgi6qt2GLU7aFw
	Twe8L3NF6BewjDNikIrGiXQG5bACOBcQhn5judjD2FbnEo+6ozwqMZEVylHWZf79FFeze5GS4vz
	0+02ny/m/gqNRn3ZJf/EtZGZ5q2YqNeZ9kc2DImIpMEwRgFkalqrnFA==
X-Gm-Gg: AZFdTZfCKbJsRMoUx1UJnHzH1YBFYwDYMtJ+B5UFMjH1UcO91xbU/t7ZNzaiub52+wM
	JmtO5EtZkhVaTCWlOr8ELRjOb3Gsj5zVawTtfx3CY2jqR6wC3uaPYV7O7KB3Wd7jXDhyxtCi26s
	oJha/ueQ+moBdf+oZRaCYaseQWKIJjWz27ICl+cqfy1s9ItmbBQD1zcesdjHMKNSDs7y5tHTYyx
	Z/ju7eD3PNaBW6n7e0mY9K+emYbSJ2/9eZkygfrpy6gxRx8YPHdTh7v8L86sJ8IGZ2gYqXJoYa6
	nwYedgEm0xb4wsplGQw81hHm6kvJgz5QEoE/N1nD+fqp/xXWhiZu5SVZjKOpgZMTrzgb9bWppfc
	+T0voh4OKRJ4h0gzsNJTVwBFwM4GCoov+4ktI59DnWIdpxfBkPpzpPXcx4ouVHiCSJAz89jcE+d
	cLdv+tLc+rITlHnurZ
X-Received: by 2002:a05:6000:2988:10b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4e33ddecfcbmr2405824f8f.15.1796978952557;
        Fri, 11 Dec 2026 00:49:12 -0800 (PST)
X-Received: by 2002:a05:6000:2988:10b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4e33ddecfcbmr2405787f8f.15.1796978952169;
        Fri, 11 Dec 2026 00:49:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342534683sm3896828f8f.41.2026.12.11.00.49.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:49:11 -0800 (PST)
Message-ID: <30d155e1-5b22-4187-80a7-b433a6c73a02@redhat.com>
Date: Fri, 11 Dec 2026 09:49:09 +0100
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
Subject: Re: [RFC PATCH v5 01/21] target/arm: expose SYSREG_ props for
 REVIDR_EL1 and AIDR_EL1
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-2-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-2-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:39 PM, Khushit Shah wrote:
> REVIDR_EL1 and AIDR_EL1 are implementation-defined and have no named
> fields in Registers.json.
> 
> Emit dummy VAL fields covering the full register for these registers
> in scripts/update-aarch64-cpu-sysreg-properties.py, then remove the
> special case for these in aarch64_add_idreg_properties(), exposing
> them as SYSREG_ props.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Thanks

Eric> ------------
> Changes from v4 -> v5:
> - Property names are now SYSREG_REVIDR_EL1/SYSREG_AIDR_EL1
> ---
>  .../update-aarch64-cpu-sysreg-properties.py   |  9 ++++++++
>  target/arm/cpu-idregs.h.inc                   |  2 ++
>  target/arm/cpu64.c                            | 22 ++++++++-----------
>  3 files changed, 20 insertions(+), 13 deletions(-)
> 
> diff --git a/scripts/update-aarch64-cpu-sysreg-properties.py b/scripts/update-aarch64-cpu-sysreg-properties.py
> index 86a2d2db84..8c9729bf76 100644
> --- a/scripts/update-aarch64-cpu-sysreg-properties.py
> +++ b/scripts/update-aarch64-cpu-sysreg-properties.py
> @@ -287,6 +287,15 @@ def generate_sysreg_properties_from_registers_json(idregs, raw_json_path):
>          # Sort by decreasing lsbs
>          sorted_fields = sorted(unique_fields.items(),
>                                 key=lambda x: x[1]['lsb'], reverse=True)
> +        if len(sorted_fields) == 0:
> +            # For cases like REVIDR_EL1, add a dummy field covering the
> +            # full register.
> +            sorted_fields.append(('VAL', {
> +                'lsb': 0,
> +                'msb': 63,
> +                'width': 64,
> +                'enums': []
> +            }))
>  
>          for unique_key, bits in sorted_fields:
>              enums_list = bits.get('enums', [])
> diff --git a/target/arm/cpu-idregs.h.inc b/target/arm/cpu-idregs.h.inc
> index b9beda484b..aced4baf4a 100644
> --- a/target/arm/cpu-idregs.h.inc
> +++ b/target/arm/cpu-idregs.h.inc
> @@ -10,6 +10,7 @@
>  /* IDREG_END(REG) */
>  
>  IDREG_START(AIDR_EL1)
> +    IDREG_FIELD(AIDR_EL1, VAL, 0, 64)
>  IDREG_END(AIDR_EL1)
>  
>  IDREG_START(CCSIDR2_EL1)
> @@ -1514,6 +1515,7 @@ IDREG_START(MVFR2_EL1)
>  IDREG_END(MVFR2_EL1)
>  
>  IDREG_START(REVIDR_EL1)
> +    IDREG_FIELD(REVIDR_EL1, VAL, 0, 64)
>  IDREG_END(REVIDR_EL1)
>  
>  IDREG_START(SMIDR_EL1)
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index d4f98d83e8..ba616fe654 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -1092,7 +1092,13 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>              continue;
>          }
>  
> -        prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
> +        if (field->index == REVIDR_EL1_IDX || field->index == AIDR_EL1_IDX) {
> +            g_assert(field->length == 64);
> +            prop_name = g_strdup_printf("SYSREG_%s", reg->name);
> +        } else {
> +            prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
> +        }
> +
>          object_property_add(obj, prop_name, "uint64", &uint64_type_info,
>                              get_sysreg_prop, set_sysreg_prop, NULL, field);
>          trace_add_idreg_property(prop_name, lower, upper, field_writable_mask);
> @@ -1120,19 +1126,9 @@ static void aarch64_add_idreg_properties(Object *obj)
>      for (int i = 0; i < NUM_ID_IDX; i++) {
>          ARM64SysReg *sysregdesc = &arm64_id_regs[i];
>  
> -        if (!sysregdesc->writable_mask) {
> -            continue;
> -        }
> -        /*
> -         * special case REVIDR_EL1 and AIDR_EL1 which are writable but
> -         * do not expose named fields. They will need to be handled
> -         * separately
> -         */
> -        if (!strcmp(sysregdesc->name, "REVIDR_EL1") ||
> -            !strcmp(sysregdesc->name, "AIDR_EL1")) {
> -            continue;
> +        if (sysregdesc->writable_mask) {
> +            aarch64_add_one_idreg_properties(obj, sysregdesc);
>          }
> -        aarch64_add_one_idreg_properties(obj, sysregdesc);
>      }
>  }
>  #endif

