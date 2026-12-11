Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979601;
	b=Yh+J2e46xZpcA6PYslVCL4dRkj+9TC+8NPsk67wu478PuP4w23x66K3I7UOfmMf3FLzi
	 zaW+OkRLOYuE4uXv3MTg4oWiabsJOl4pdvKT1WPF5ZW8RffWYj3hbKA8a9afznG9kla9b
	 UvOfWhijndrQgtgxIhtRl3wSDoHrUp+2h5bVrSa44yI/Oyzmh6CllhCdtXWUmjEUYDZBB
	 LlsmTrcRYRJ8dCvAR5y2qFuMD8IwzMs+OQRpDabVNbFP9blS1/NAoZ5eA7A2AWwuuRQE8
	 1pfR0p43EBTsDSmS8NkcptmUjrg/ufHDwX2cL1Su7lJYNkF6lTJ/T8wfqnb5NzfoqTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979601;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
	b=fJA5H8bd6GJ+LbmOo3AHLUJgUB1/BXCe9F/xxp8Cd3gYcOLTmrHSNzNBwXvvtop99DgY
	 Stl/dIHlEM8Doo4YLml2NvN0Fl7I5dY6NCYwIZgV/v5s82Xf+p6wfYZIQ9lVqfohvLES6
	 R+qRcac3liLcakix3kDvNRI+FMr5g1jmlRSX0FUHEE8Bf0ly9ETWk7N9zjPJy2akDVB+u
	 wKwW7A+5fa/NbuUiceVgcK0fgfOCA0hgQqhpjllzkHmRYX2U6dHMFobQB1HWFJMINvVyX
	 IqLf3JBnaLvd+TabtnnQf1624ziRdkrRQAbXWNqclZBIqo6hRzkhv/oF+2J0cfglDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GxLiakri;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XfvkzYfI;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848D5606A33B
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 08:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848D5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GxLiakri;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XfvkzYfI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796979597;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
	b=GxLiakriFKPPHhQu3rxJm8KuU7W6D6+iJ23e1UmrTXOuzLpawi4QUSFLgj4f0gin/usGhP
	D3qV0OqdrfkdKb7SNxILfcBo90BKgI9PRyf1YvZYz7BrX9ts9fU/0Wp4d7zjXuhGQavLOn
	u1J/6SpErTzzTxaFOg2eaKLqyDSdRJE=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-139-CB8-5O1INUyK1JXKglzsqQ-1; Fri, 11 Dec 2026 08:59:55 +0000
X-MC-Unique: CB8-5O1INUyK1JXKglzsqQ-1
X-Mimecast-MFC-AGG-ID: CB8-5O1INUyK1JXKglzsqQ_1796979594
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1194a728so5084065e9.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 00:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796979594; x=1797584394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
        b=XfvkzYfIW0cdc/9cgLRMk8ajsLGWtoA+AqOLFKdRtfi3gibLND+8sHeQB740bRCJug
         ItVapwHEFlgtUcog33ZTt1e+MDYkbl/kBzuPV5abgF2QhsP8Bsg39rPtJpkE8WCett6M
         TYtFLw2pI8O9rCAEq2epoVEExR4wZ7e1G2WUEysY5ROSGt04PW04tQvEhfvHrDByFPY5
         c4ypjD06jNMfUE3EkgUwkMp/hBv7ewtfMpNNrd5ljaR3eyh3Y4AlCucv51wjYbXvWTXw
         WX+iUmny8G/nbtkPO8q42dGwcuTUYf9NcwItDXFPlx8GnDSzeYsBauGNhd7EgmfGU5Ee
         0BqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979594; x=1797584394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
        b=w45yuONU4+YccvXpAHeCvQALNNLKyiHg5xtK+NDLMDsZpbxDT1xKGEPigqwHMBqKht
         SPKxggoZVgvteimGgF7XLO/cWXHgghwX84rvwhDuZiJx6jfTT9W4SNVmq4+TxpjHW2//
         ZCE0b1LiwaDw48osuno9gDryoC4yvB1SNTjqps1JFzqi3Z9F6n8O9lnTwnTd3t9pErb1
         fwKiM2rFcTfzx1sxSYwBQtorhv0XC3/TkMVmPjwgsx9jMNjMiiagShbTQA825M5xc/Fg
         9YSP/4OyzpGRJz8hS0XOxKth8SLMXy/j3gFt/OjQL+UbnCKcG2OQ4s7pm0wvs7KdGD2o
         Dw1Q==
X-Forwarded-Encrypted: i=1; AL+hErF+MZmDrsw6cLQ98pXj8AFqpP2uvJNSrF/TSE6lORHvCN5Wb8Tz4Z3B6WJ01BLqwrqDziY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EbZQBjndftwiagBQJs0GZJQGWjUmS8Ep0u0ffomdQYhmPXJEe
	E6H/0Zp9xqJ3f2fHHZ6t9YO72tDovRULUL7nIakBpWrp6wqETNxCTbl7CM8owdQdNhJVLBzJiEz
	a5okj1gHFpf4T7OKtsCrXUpmnFY92xMHaZ/PcP9eT7rTSsqGCIJ4gYA==
X-Gm-Gg: AZFdTZcOPGfbTPpfxkiCxyEoav3C0a8UufRA2IUbfLT+dO1WOqJiAspa4lVCVQUSgY2
	DBP05HZAzS7xnkWJqmGBecO7avce+cLvA7MwW+BFSb/qtVeuRv8HTw1K8bIpWVZz5dRFj0is3AR
	CFK2NWwNZ5QGLQ5sjAkPrY8ST4hLYvuEVm1CMyRnzsNz0L//P5hULb7BSrJSJtiFW1xQ94Iyo6U
	JD4bGMpWEZwkkvur7+5Giufu1ornYjbXt7cPoSMEe/Co6qW0kLaz+dMQyoMh56KK6U5+Y+8hYlZ
	MqwgGNVYjdDX1N7xWiogvfhbj+YAi0jd11icTP7Wvj8zHt40pfz9CX8zy0S5v5RHDV/qPOSeHpJ
	tDDzO3HtJ1FbBka+9qRYCgh8RKkahX/YQLul3vFxEu6/8wOv49OCKKvdSL0BZJBYI5I7BaQT7VL
	XvAhXWpPdv/kB3+/tU
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr33962225e9.28.1796979594430;
        Fri, 11 Dec 2026 00:59:54 -0800 (PST)
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr33961735e9.28.1796979594030;
        Fri, 11 Dec 2026 00:59:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee123sm4082641f8f.4.2026.12.11.00.59.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:59:52 -0800 (PST)
Message-ID: <c20e17e4-1848-45c7-91a2-bf31a12ec1ab@redhat.com>
Date: Fri, 11 Dec 2026 09:59:50 +0100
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
Subject: Re: [RFC PATCH v5 02/21] target/arm/kvm: enable writable
 implementation ID registers
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-3-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-3-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Enable KVM_CAP_ARM_WRITABLE_IMP_ID_REGS if the host kernel supports it.
explain again what it does, ie.
lets userspace override the PE implementation ID register: MID8RlE1, REVIDR_EL1, AIDR_EL1.
> This allows QEMU to write implementation-defined ID registers (MIDR,
> REVIDR) so that named CPU models can present the intended values to the
> guest instead of the host value.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 
> -------
> Guest errata management will require Shameer's RFC as a prerequisite:
> https://lore.kernel.org/qemu-devel/B789DAF5-F8F9-444C-B0FF-4CA0081AFDED@nutanix.com/
point to Shameer's RFC V2:
https://lore.kernel.org/all/20260911152754.706518-1-skolothumtho@nvidia.com/
> ---
>  target/arm/kvm.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index a06f873956..bcabf31bb3 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -783,6 +783,13 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
>          }
>      }
>  
> +    if (kvm_check_extension(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS)) {
do we want to expose the REVIDR and AIDR props if the capability is not advertised by the host?

Eric> +        if (kvm_vm_enable_cap(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS, 0)) {
> +            error_report("Failed to enable "
> +                         "KVM_CAP_ARM_WRITABLE_IMP_ID_REGS cap");
> +        }
> +    }
> +
>      if (s->kvm_eager_split_size) {
>          uint32_t sizes;
>  

