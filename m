Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016592;
	b=erzhggudCVJzD0zpS0sImpZA6GdrLJs/f20+V5n712QEUNGkK8Ns73nS1FQxfIOgg8oL
	 cUW1Rd72nS8QX8805o/azy+nw+fMb2t7BV05HCzCX18TMvwPCQaFe3RGevIiAWE+MxfXY
	 KpacjE5ibFOyt6sFxxJh2sCduS2RPzJidMPiY5ysjudul33JKXemw9OPDz/P6Ga7DYtGM
	 N9tFpAMzEYZAf4XmF0TixMLf6EVICCr9uqUjJP912Wg7Vym+WZvhFcI97W8oGBmTS092+
	 VNPAiqXYM52b65MfeAkzD7NtrOY1C61dCNKNvQLMO7FIw9nGGburlJfAdc0SPNVCdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016592;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
	b=PwTQWCD8cCcT6xdpf9iu076AiCC3zkMsQbKKrpi1oQneF0XbQKNmUlyzeisqbrDYmzBa
	 ln2pvmMRDx5NuZK9SNiKxERY3SUuHqIvzZ0gxiMNck5VR61mV9FFl2LrIDqlohhnXKH1y
	 2+DV8acn2j1V735zkN5bi+6KoBCWsdcph+oWPhV9fwT47y1z8n+dp7bjcnaDvMbBathZr
	 +CS20UjWyhqSh2k/4VjZz9aob5dIHRBI89qUdIUaCpLVa3rhoZCqVa7Pd8CESknYxLyxb
	 aOR0AIqjM9FgMAPLm02HdzCqjtLkG9fYKOLh2rzaZ+YspmPKkhMUgZO9MvSlHRBIECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iTl+tCZm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kb0Wx428;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04BE606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 09:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iTl+tCZm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kb0Wx428
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798016590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
	b=iTl+tCZmp/7qeuG7q/f7ZQcy5ncCZJ/Fda2q15H7lWwhZc789OTeMroeYpVR9d7tVrl9JZ
	uplj568TBuSn1JudGGNRZEpjVan9FGaPEreB4H7HxO2Qy03iEoQVMuklNfN2GebrAI3pcq
	W0ywpXE4fzYF6DP0BFm8MH+3MWo3BMc=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-393-R8ESvGgnNSeKxF3HxP_oHQ-1; Wed, 23 Dec 2026 09:03:09 +0000
X-MC-Unique: R8ESvGgnNSeKxF3HxP_oHQ-1
X-Mimecast-MFC-AGG-ID: R8ESvGgnNSeKxF3HxP_oHQ_1798016588
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c56131d881eso151618766b.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798016588; x=1798621388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
        b=kb0Wx428pHEa8F+ogRPGZ7ey3nosyi5WfJXRUQnY2wF3ucSVrALlwx2fmDUAz8hj2h
         bfrvKY385UV9KVnd+GG6J6TwYYBdN5rrIiVvqcE1tvn6TG8BHjCCXl31lK6pMG5Nlvwp
         kofCeDR0ecbIClVYraPPhZrv6NeHKaKmfxAdnMfepOSO2S58MNFl04BgT4PqDW5jn9ss
         Eb7Y4nX6ZhHIPUk6dDc4a8Oz/InHzu5jmiQauJTYyTAS71UJyLaDceohGdTyRUayfDdd
         J9JluoVq8BYy968obWFXUy/jx3gHPExIvfFHLn5R3tDyb5CxUbLl18gCwYWLrfrdhnWq
         eDXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016588; x=1798621388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
        b=g9HfOAdyb/f7IJW2W0sxNckNLdj79MnC/ap9Q1tNSz7z+8Gc7g3jBHMciKkUPmZlLW
         kuNEcCb98C2ngsEpX+vNOXNNpzWg2he3z7IxqYKh8X0ozqMP384hmi23366p28PMN9G8
         ZitH7wk75rNfZd+RSfmGGUy3VbkyxOVYV2G7EzqtJBbldd+2kGSBgg3W/2cnEJLsnhJp
         P9J8pZ56u2PoIVeFPIFV/BMNk0gEnXiyDvahZTMTgBqZUw49EeIlb7raYZ3Tsze+AU/o
         bYLCdiBdoBqeN/33ztlVGeuMiVCl7rzIRgm/29/n2xbsWsmM3baGjU/k2NxI4MJSn+rr
         BiNA==
X-Forwarded-Encrypted: i=1; AL+hErHWxbOPnNKb5xkdif2+QCRoxhAiASeLvb2KDcmnX7WeqJUzfmq15SbfrjZpnt7+e3CkOgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz51iR/OtjQOnvtg1v4utHYU0qHWPtmAJS8RQXjXtGb5Wpq2C/
	mILeRa9atmoE2k1CBopoMJTg87x+LJ3CdVAf173RrZ2wLMqR4en6pvXz4T6LrwDJPBhx/ozXVFy
	+5JQOxJhEjAidaSgwfDJKmKYBLXdaVgfp3YSLsfUDaoS9KbjgnPy7FQ==
X-Gm-Gg: AZFdTZdfH2FMupTfpjMgdr95WPMU4av0BhF5KmgwCsV5q4oBereYKTtJgCxm6bN58a2
	Z1DSXTV+vkURcjEEAueLRVPCeS9BSIZ/us+fr4rFUaI/vTm1rnfXLL3r+NoacEYeDuuYJyxqMzU
	sP165H6AsljsklQIDaoHp5dC5qMf7I5RsxUiMrGYvdPj6BqzeZEF28j2yCheA3KflMQgKIPD8je
	WME8wr0q6lsPcaLd3Tco6tIa891hvbctaTZFuRU9jZQFkfbgOHWUo8cXQ2RRFYypP2ZtMOGGyiF
	I1TPGyjpJK4GJ0k8PamWYZqV+ipDsEnTsUsY8dEJul8ttPLTzpmCbRZ+H8Qg5q9F8tC8WO5A9hE
	sUMIQ5hZZz1cWW+Cagzb0h2RlFHIbjsKpQB6dC/RywqO52BDi6CLE3wfDuTDCMu32Yd3nFFA6Ra
	5I86OO4RjBPnitD3OT2kKs2nkR+g==
X-Received: by 2002:a17:907:86a5:b0:c59:a211:73 with SMTP id a640c23a62f3a-c59ea811aa7mr304961666b.20.1798016587722;
        Wed, 23 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a17:907:86a5:b0:c59:a211:73 with SMTP id a640c23a62f3a-c59ea811aa7mr304943066b.20.1798016585832;
        Wed, 23 Dec 2026 01:03:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm8007776f8f.55.2026.12.23.01.03.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:03:05 -0800 (PST)
Message-ID: <2c350043-7418-480b-9efc-81ee1fecb3fd@redhat.com>
Date: Wed, 23 Dec 2026 10:03:03 +0100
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
Subject: Re: [RFC PATCH v5 14/21] target/arm: add grace-v1 named CPU model
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-15-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-15-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add a KVM-only named CPU model for NVIDIA Grace, inheriting from
> neoverse-v2-v1. Because there is no public Grace TRM, this model is
> based on ID register dumps from actual Grace systems, which appear to
> implement Neoverse V2 r0p0 with the SoC crypto opt-ins enabled.
> 
> The extra properties are SM3/SM4, SHA1/SHA2/SHA3/PMULL, the matching
> SVE AES/SHA3/SM4 bits, and CTR_EL0.DIC.
> 
> Final ID register state requested from KVM for "grace-v1":
> [  0] AIDR_EL1                 = 0x0000000000000000
> [  1] CLIDR_EL1                = 0x0000000000000000
> [  2] CTR_EL0                  = 0x00000000b444c004
> [  3] DCZID_EL0                = 0x0000000000000004
> [  4] GMID_EL1                 = 0x0000000000000000
> [  5] ID_AA64AFR0_EL1          = 0x0000000000000000
> [  6] ID_AA64AFR1_EL1          = 0x0000000000000000
> [  7] ID_AA64DFR0_EL1          = 0x000000f010305009
> [  8] ID_AA64DFR1_EL1          = 0x0000000000000000
> [  9] ID_AA64DFR2_EL1          = 0x0000000000000000
> [ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
> [ 11] ID_AA64ISAR0_EL1         = 0x0221111110212120
> [ 12] ID_AA64ISAR1_EL1         = 0x0011111101211052
> [ 13] ID_AA64ISAR2_EL1         = 0x0000000000000000
> [ 14] ID_AA64ISAR3_EL1         = 0x0000000000000000
> [ 15] ID_AA64MMFR0_EL1         = 0x0000011100101125
> [ 16] ID_AA64MMFR1_EL1         = 0x0000000010312122
> [ 17] ID_AA64MMFR2_EL1         = 0x1221011110001011
> [ 18] ID_AA64MMFR3_EL1         = 0x0000000000000000
> [ 19] ID_AA64MMFR4_EL1         = 0x0000000000000000
> [ 20] ID_AA64PFR0_EL1          = 0x1101000120110011
> [ 21] ID_AA64PFR1_EL1          = 0x0000000000000021
> [ 22] ID_AA64PFR2_EL1          = 0x0000000000000000
> [ 23] ID_AA64SMFR0_EL1         = 0x0000000000000000
> [ 24] ID_AA64ZFR0_EL1          = 0x0000110100110021
> [ 25] ID_AFR0_EL1              = 0x0000000000000000
> [ 26] ID_DFR0_EL1              = 0x0000000000000000
> [ 27] ID_DFR1_EL1              = 0x0000000000000000
> [ 28] ID_ISAR0_EL1             = 0x0000000000000000
> [ 29] ID_ISAR1_EL1             = 0x0000000000000000
> [ 30] ID_ISAR2_EL1             = 0x0000000000000000
> [ 31] ID_ISAR3_EL1             = 0x0000000000000000
> [ 32] ID_ISAR4_EL1             = 0x0000000000000000
> [ 33] ID_ISAR5_EL1             = 0x0000000000000000
> [ 34] ID_ISAR6_EL1             = 0x0000000000000000
> [ 35] ID_MMFR0_EL1             = 0x0000000000000000
> [ 36] ID_MMFR1_EL1             = 0x0000000000000000
> [ 37] ID_MMFR2_EL1             = 0x0000000000000000
> [ 38] ID_MMFR3_EL1             = 0x0000000000000000
> [ 39] ID_MMFR4_EL1             = 0x0000000000000000
> [ 40] ID_MMFR5_EL1             = 0x0000000000000000
> [ 41] ID_PFR0_EL1              = 0x0000000000000000
> [ 42] ID_PFR1_EL1              = 0x0000000000000000
> [ 43] ID_PFR2_EL1              = 0x0000000000000000
> [ 44] MIDR_EL1                 = 0x00000000410fd4f0
> [ 45] MPIDR_EL1                = 0x0000000080000000
> [ 46] MVFR0_EL1                = 0x0000000000000000
> [ 47] MVFR1_EL1                = 0x0000000000000000
> [ 48] MVFR2_EL1                = 0x0000000000000000
> [ 49] REVIDR_EL1               = 0x0000000000000000
> [ 50] SMIDR_EL1                = 0x0000000000000000
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>

Both Graviton and Grace overrides look good to me. Just had this comment related to the usage of r0p0 as a parent.

Maybe if some crypto features are usually grouped together, you may add an helper to factorize the code.

Thanks

Eric

> ---
>  hw/arm/virt.c           |  1 +
>  target/arm/cpu-models.c | 23 +++++++++++++++++++++++
>  2 files changed, 24 insertions(+)
> 
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index 426c9c1514..0fa58ac8d3 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -4157,6 +4157,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v2-v1")));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("graviton4-v1")));
> +        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("grace-v1")));
>      }
>      if (target_aarch64()) {
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 6fb3fc63a6..7657d3b2c6 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -17,6 +17,7 @@
>   * arm-v9.0-a-v1
>   *   neoverse-v2-v1 (r0p0)
>   *     graviton4-v1
> + *     grace-v1
>   * SPDX-License-Identifier: GPL-2.0-or-later
>   */
>  
> @@ -252,10 +253,32 @@ static const ArmModelPropValue graviton4_v1_props[] = {
>      MODEL_PROP_END,
>  };
>  
> +/* Based on neoverse-v2-v1, with opt-in cryptographic features. */
> +static const ArmModelPropValue grace_v1_props[] = {
> +    /* ID_AA64ISAR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM4", NUM, 1), /* FEAT_SM4 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM3", NUM, 1), /* FEAT_SM3 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA3", NUM, 1), /* FEAT_SHA3 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA2", NUM, 2), /* FEAT_SHA256 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA1", NUM, 1), /* FEAT_SHA1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_AES", NUM, 2), /* FEAT_PMULL */
> +
> +    /* ID_AA64ZFR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_AES", NUM, 2), /* FEAT_SVE_PMULL128 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SHA3", NUM, 1), /* FEAT_SVE_SHA3 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SM4", NUM, 1), /* FEAT_SVE_SM4 */
> +
> +    /* CTR_EL0 */
> +    MODEL_PROP("SYSREG_CTR_EL0_DIC", NUM, 1),
> +
> +    MODEL_PROP_END,
> +};
> +
>  static const ArmNamedCpuModel arm_cpu_models[] = {
>      {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
>      {"neoverse-v2-v1", "arm-v9.0-a-v1", neoverse_v2_v1_props},
>      {"graviton4-v1", "neoverse-v2-v1", graviton4_v1_props},
> +    {"grace-v1", "neoverse-v2-v1", grace_v1_props},
>      {NULL, NULL, NULL}
>  };
>  

