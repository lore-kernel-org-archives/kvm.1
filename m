Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959560;
	b=SZWOiMoyI3pzE+Fud1IWeyCfpXDgyb9eSZQnLqgWrxjli1DW65F/ptGYbR8nB4J2xxc7
	 5YefbFwkMO2AfLhb0CEih5vlPA+VJlifpDoLhPmDpxdkbvBZmpGBo7lEVLR0fN7RGodpZ
	 HQ1vnXQRK3lH5hOxBvJ2wVXRssFNhNfnHUJeGiAJWKLRzWcji56ETqeLRzs7WagrnN8d5
	 48qvlp1tACBin1kYFqCwSGNuyAvpYzaRG/r8OlD74+DfAv3qBJgp1OnkQa2QLdmkhepvf
	 25fe9zMTYi6SdNx8NeJI6crAlsauITEgADqQKh5BPHG6jiKpOheFePC3z6zx4ezxKsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959560;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4ePH1LJQ1+13mKaC3N9Xh1p3iP+sYEsuMMQ7XEpPncw=;
	b=ND9Mk4r78eYNz3hE18jwkG98D3r91XYubGrSRlrPrD22tpqnPOKa/U+ak++Chq5u1G6G
	 AhbA33N27AC8DiZrAnH/azbxz8EcgpgDIjm8eMa+rxmiNzAs3kbn2EUSrGV53JKXc+ZtJ
	 +/QLGw9r8HXyMdPXOVc5u0DGGz05xQWvkxwBLnzSIOxiOS5gkpIPmJYHJU/sckwjjc+1r
	 bls110rBrvNkPC1fScgQNtmYQD5xQGn8vSaLt2hkvjc9a7yDkcnG7kMrD6wUQjlpObtdo
	 WBDUh8ms4SjySq7ExIJmkmpskYk0rmdnyLgGhxY8gPuGSj7B76kAjuRjdDZ/Ix0mvgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O5nzFVJM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nh7p6rTK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB76606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O5nzFVJM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nh7p6rTK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797959559;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4ePH1LJQ1+13mKaC3N9Xh1p3iP+sYEsuMMQ7XEpPncw=;
	b=O5nzFVJMedk1mbB36FFnF5qPDrwnnL3SZUTUlppwsIY31kvmyhxLh5niml9sV/1aL4ddYS
	lNdirFd9/a9CkHtUfnLCgNvzstBTfO0gUMg4aA+oOjwPlU8jmvU7UQqoCr1A05ER5ipV8H
	hCqJ4aCoPqq4ZDy9hACxRWbHbXrF8vE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-6rViLZodOO6fcDKkARAz0g-1; Tue, 22 Dec 2026 17:12:37 +0000
X-MC-Unique: 6rViLZodOO6fcDKkARAz0g-1
X-Mimecast-MFC-AGG-ID: 6rViLZodOO6fcDKkARAz0g_1797959556
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso13238995e9.2
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797959556; x=1798564356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ePH1LJQ1+13mKaC3N9Xh1p3iP+sYEsuMMQ7XEpPncw=;
        b=nh7p6rTKxAbkn3P/bWLV5cWF0UtBtOazUuDrT4PFsXDEo8D57nPhxRW7nyFpQR/pGO
         PQXTFufnjoHgSCDmnaHtfyXCxmBceZD4E5L4DFa6hBXqCIJQjofY0MDq0YU+z5pamVjP
         wacPRqbHjuu4ivWfmoNSMss1gqoWIuE7AfKOLUDqxMjogoNLfDyEnicSfWYtNWqbIVw3
         7pxBQe1GxL5fTBH4Fw7vgxO0KRFAjAB1aALQFvbl6qGRZSkcxHDRH4Nz/G3uNxPsxRMm
         sP5Drv+nR/8im4tk36oo/1iSkjlQEuLHlDzdU3F0fi07tlIBHXx+3Fwl654VfjGdFnE5
         QIyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959556; x=1798564356;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ePH1LJQ1+13mKaC3N9Xh1p3iP+sYEsuMMQ7XEpPncw=;
        b=e83Kt1VIBkqH9PQWhwzm+SwMa516DhR/fl/BUWUBofnUo59kxAHb1BY3JlSu22hvR7
         ViOHFPhRhJ6DcQ197SUOtU2zlAuYdtxpNYAFkt2ZVpDnKElCXlfU2/Lw7vuQ7x4KWZmN
         Nl9Ilr7+7nsr9+oPxcWm2HFl8cAdWJOVPmvrKbTEPPGjxQaEqX4eLQuW/e0p+jq+eMc5
         r7hcQUkPLJBBfiiS7lGFI8V857uGiFDPfS7ctw5YOJq0QJsyp7Fr/6iaZu7fEdTb/7Q0
         fpk9nYReIf26tE9kczv8VkUXmbg8lL9Jfcc3bDKY5oLybm4nknvwz7lY640BiFmLOPTL
         gdAQ==
X-Forwarded-Encrypted: i=1; AL+hErFRzVOLik0Q7U4oGRhsarMWgpjTM0ObPXJCqB1TD49Mty8qCyEw6UBa/+M1O/SXoe7M13w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvoi0RKbyR+7j6YZGux05OEl7WkqlbOaBPpUqDxj0E7hbtaV5b
	hJsjTSCcHwMUIZ2EnSVS6JczC6HFTsXIp4b9vq/w2f/W1QdPkEIBqwlL2YfMxEZxqLUxYoRa+og
	A7DxFmESb9I/DQOaOHsB44aCTrzy86lECoC4RYXdXcuUVcyyA+Z9yvw==
X-Gm-Gg: AZFdTZdMzaGgi2APrF7a+kV9b743DHvR5LwsjvVV+rNP/FfgfeE0gFH23ufkqN4JGsK
	/DR31azeURR/DYJRb2fgDOIObpSRhKgvO9IKRq1heMg43u2VhHlEn1mzbqJEs/rdQjNE07lz0/v
	S3ZdclVak2pcWmM1gfXs8GGnWdvsqslEDeKMuCuIgpYkSVXBOd0zdDXQeVOPbNmzsZoOuw1f6YH
	V3e6noInu4qJhw5bBwHFWUzQG5u/D7BRQJPpAH2ToYiJj6H8M0OeZorJ7BN8DM/OM2Oo1eaRecc
	mSTBKBMhmYpySBzEMXxs+rSJNzDvR+udHTKG4nQ1RQ+GXVI1ikjuTZ6JmyHW/e7PN5UO2uyWniU
	Rwyf3rqDD7edfHceZ4VerSt7n3SjLGjm9Id+rNr1oaO61SBbC+MLMFDtBMbO2+UtIc7eCNsKNKs
	CkuxpYbwZhG9NwVa+AbMHyVsblLA==
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdcf8b7642mr41509445e9.5.1797959556404;
        Tue, 22 Dec 2026 09:12:36 -0800 (PST)
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdcf8b7642mr41508965e9.5.1797959556019;
        Tue, 22 Dec 2026 09:12:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm304489605e9.11.2026.12.22.09.12.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:12:35 -0800 (PST)
Message-ID: <54b394f7-49e1-4b5c-b8c2-b3c4d9d1cd2b@redhat.com>
Date: Tue, 22 Dec 2026 18:12:33 +0100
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
Subject: Re: [RFC PATCH v5 10/21] target/arm: disable PMU support for named
 CPU models
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-11-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-11-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Under KVM, the guest PMU is backed by the host PMU (event set, PMCR.N,
> and PMCEID), which may not be portable across heterogeneous hosts.
> 
> Disable PMU support for named CPU models by clearing ARM_FEATURE_PMU in
> the named-model init path so arm_cpu_post_init() does not create the
> "pmu" property.
> 
> Note that users can still enabled PMU by setting
> SYSREG_ID_AA64DFR0_EL1_PMUVer to a non-zero value with a named CPU
> model.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/cpu-models.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 243efd079f..fcc7a06c36 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -185,10 +185,14 @@ static void arm_named_cpu_initfn(Object *obj)
>      /* 1.b Reset ID regs */
>      reset_idregs_props(cpu);
>  
> -    /* 2. Add sveNNNN properties */
> +    /* 2. Add sveNNNN and SYSREG_ properties */
>      aarch64_add_sve_properties(obj);
>      object_property_del(obj, "sve"); /* Don't need the 'sve' prop */
>  
> +    /* Disable PMU for named CPU models. */
> +    unset_feature(&cpu->env, ARM_FEATURE_PMU);
> +    cpu->has_pmu = false;
but what about the pmu legacy composite option, does it still exist?

Eric> +
>      /* 3. Realize the model chain. */
>      arm_realize_model_chain(obj, model, &err);
>  

