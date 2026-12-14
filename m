Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268945;
	b=kVvFHFpyZ+FFGzrkWTIfO1eyeJXAqFBPldkmcCyXCEmmE+uGkhoIZTDtQIo5KIHslGqA
	 0GIetdLakQtX1K2LG0KwN27MZadDiVXslUI06vH8HrT8hILGjLV3vezadSsVLOsvEoSCo
	 YfzD6QNIwYsTMR93QoST/gLX6sWhfkCpNws5Jjlukyejr/aBhoqf1MBNj6wfSEyXbOdG9
	 fcProhOoiDAVbyxr6QM7w4ZlA0W1MEoWMbLAHbZK5ej80uor8VUvffbY7Z6aKZDhHG2nV
	 yGj8kWOOsBEXgvxzhRbdyLAyOfDe+4HfhxrDBTQV7c6J+Buhr8CSJCJZ/i2vtFJebcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268945;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IXsBihRILZail9ThNdI8bWN8fIkbRB4f+KBn7T0qtZY=;
	b=WGxxUCbdfU5JJVtP5u/YBPjIFKEaUqC0kmjg3pwZUKr3C3KuMcj50sWqD+vqjv52/Ido
	 VMySUTodwtspLqGbtu+0bDo0u9ShATiOtP/XnraZ9Xb0RONs+/+bH1GePj4pDn8/4URoP
	 iY09CLwG/YVpfyvBXVgWIGOkeIaLeKBnnMnu8tNN4pGRTMTSBw2P2VtAjI8Fgd8P8vP8e
	 +w1aZOQkc+PxKtd+rBZykquHeX/2I0OkS2FO9TDDcYvHDYIGDCrcDKjChgfeyHuc+iiFu
	 Zn5ypwNXpxfKjI0STKDMvMwMBhCNpKFjXbF01uNMMAVIVg9cr+BacMCw708R2BMy1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X9ZqckZ7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FRcZ9786;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB48606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 17:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X9ZqckZ7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FRcZ9786
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268944;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IXsBihRILZail9ThNdI8bWN8fIkbRB4f+KBn7T0qtZY=;
	b=X9ZqckZ79bGXeQMmdJ1GZK0OsW1HdBj1JPDFZHUqo1WkrjUp2clvUfX7hXcLf4Co1CTPd7
	8hb9jnR38QMPSAK4Blpe+7ilUnsKGMaM/FREdBxy+B0ul1tuaRAxgqSarjLaCXgtsKAme4
	NQEaWVbNMY1Eqc0eYxIAOPXcY6p2r4M=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-352-UuYHQavgOf2hvZfmPvnmvg-1; Mon, 14 Dec 2026 17:22:22 +0000
X-MC-Unique: UuYHQavgOf2hvZfmPvnmvg-1
X-Mimecast-MFC-AGG-ID: UuYHQavgOf2hvZfmPvnmvg_1797268940
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48fcb657f32so1979087f8f.2
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268939; x=1797873739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXsBihRILZail9ThNdI8bWN8fIkbRB4f+KBn7T0qtZY=;
        b=FRcZ9786Vd8BnOekuHiURAQaR/eEMmmIWVFYJfNubACZPgSZyX9eKg2UIeAjhkDzzQ
         C0E/zXPlMGtuhKYNxJ7Eve7OIBI1qP/Y9tzH7U2uxCARXo5b7n8OI+fcuO8g+DLTU9Qs
         hixDNf0XxfTTr/75bHABqMNKO1A+tBx3w5+a06EmK+JrCK2tw5yV3/DGxoHlxSpj/Lvv
         AYnRpAMMc0LkFTJa6H2J9DKOj1iOATvaQtZDPjgzRGsrlu46sMcRj6t92kbL+FJTA/Yg
         sTObanvAGspQoiWxAPYYZ2okGBaMLi7oWPQHkcGiltrdkf8eJ4UdIVsneTBXsWqDuCLc
         um4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268939; x=1797873739;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXsBihRILZail9ThNdI8bWN8fIkbRB4f+KBn7T0qtZY=;
        b=B5cz6Rm0CLqDPIJUpfC2vPrUzanR0RPBm7M6Yz/vrEUEwGJ27gl4o/ZOOPqL8c4To5
         HDQOIZICscOpAL7KiClisdmpM0yvcGxfbTm1MyWWAMW5OkUEsY928ClQOeMD76K3jBEr
         Q1kiH7DFGhH/nOVD9bXlur1KRRR5emU3hbqaaxFjIOCOj2eZQpxmSth46DufYo80uNwz
         bZ1DQ153kMb691Ax4lt+j+YF7qIwzgp4m/yfLt1mQqaWCL7JrEHI11lQ8S90FXcnpKDE
         VBWEvKXvk5l7QYKF/NgJKHWAv5klnHyo4Ut0gUi7HG6A5kvQthuKpihkHsaQYQ2nigP3
         3G2Q==
X-Forwarded-Encrypted: i=1; AL+hErEyLouxpBno25a3LCL3S7Hdk9dt21jz/giwABO+LHF/E0eYHGxkKwc+7Ci8su+nHh5Viy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEin0llivxmAeKC132IWyPWJ60nSNMvqrIUFJYb4RzQUXGaS7Ib
	VmJq9Gd/RRGD4b7m9nELRsxdtOaaDauik6fRiDYithi5XG5eo9xCqqSkgWpHT4A0iSD3gY6qz77
	inHU9CGmcBd0B92fu6pkdd/TqWs9GohXm4q8Yz0AKSgmFm/td7Yyhhw==
X-Gm-Gg: AZFdTZdzONCq73frw+qjn0lO6PxYycCTQ1gucMqFqgMFPEGscrxfAhoBO+GD8hM4TDb
	/9tnAwtNUcofPL5mRAOtjsgayWgngWdZoncwa/w+LYNXNc/p/eIPbrQ+h1NhDj999pVNutpjBTD
	NWsdlItJNFYxLubn9Qd0mw8uw5/34Z7o92wzAfKx9rpZntnoMHH5L++tITbByJt4iIFgyGWbYZK
	yC/RodbpUGoJk4h5g+PWWD+7puaIHisNG+1Y8ICkxxKMsV2MFF70nMWoEZ98JQNMm6Ps4+ROG3M
	9morF9SVGEpUe4Z1b9JPI4QrZqjv9jp2HVPsDL9muQtRfzreJbshYYZTOet9D20gLhY1/w8+m/H
	82Ggm3+Z26/gb2SFSzf2eSHCKRpl8b9KCosJGx5bz0EFm1AKLRmcCvRwVChUa0pmYCSH5bfVUcJ
	0P3b6+t2PME3iyni2Z
X-Received: by 2002:a05:6000:2907:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4e55a8ce702mr12434646f8f.14.1797268939435;
        Mon, 14 Dec 2026 09:22:19 -0800 (PST)
X-Received: by 2002:a05:6000:2907:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4e55a8ce702mr12434546f8f.14.1797268938846;
        Mon, 14 Dec 2026 09:22:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm11515970f8f.16.2026.12.14.09.22.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:22:18 -0800 (PST)
Message-ID: <cadc15bb-a1fe-4e13-9782-c89faa6b1452@redhat.com>
Date: Mon, 14 Dec 2026 18:22:16 +0100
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
Subject: Re: [RFC PATCH v5 05/21] target/arm: let SYSREG_ props drive KVM vCPU
 init features
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-6-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-6-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Legacy CPU properties such as pmu, pauth and sve determine which
> feature flags QEMU passes to KVM_ARM_VCPU_INIT. These features are
> enabled in KVM through those init flags, and currently SYSREG_ props
> are only applied to KVM after the vCPU has been created, so they cannot
> affect these flags.
> 
> This is an effort in generalizing SYSREG_ infra as that seems to be the
you can reference "arm/kvm: select an nVHE-only EL2 with SYSREG_ID_AA64MMFR1_EL1_VH"
thread
> future while also helping named CPU models as they struggle with these
> kinds of fields as they really do need to provide a field value and not
> coarse-grained legacy property state.
> 
> To achieve this, before the aarch64 CPU features are finalized, peek
> into the set SYSREG_ props and sync legacy property state to them.
> Hence, if set, SYSREG_ props will take precedence over the legacy props.
> 
> Note, that this is only for -cpu properties and not -machine properties
> (mte, virtualization). Legacy machine properties are still
> authoritative and conflicting SYSREG_ values are rejected in that case.
> 
> Examples with KVM and -cpu host:
>   pmu=on/off,pauth=on/off,sve=on/off
>     -> works same as before
> 
>   pmu=off,SYSREG_ID_AA64DFR0_EL1_PMUVer=1
>     -> PMU is enabled
I don't like much this scenario where we would silently accept antagonist explicitly set settings> 
>   SYSREG_ID_AA64ISAR1_EL1_APA=0,SYSREG_ID_AA64ISAR1_EL1_GPA=0
>     -> pauth is disabled, on a host implementing QARMA5
in that case this looks more acceptable to me as pauth was not explictly set but 'on' by default.
> 
>   SYSREG_ID_AA64PFR0_EL1_SVE=0
>     -> SVE is disabled
> 
> query-cpu-model-expansion now also sets SYSREG_ props before finalize
> for these SYSREG_ props to take effect.

It is important to get a consensus on this design because once we introduce SYSREG props we cannot change their behavior. Peter, what is your preference here?
In case this design is adopted we need to backport it to the prereq series I think.> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/arm-qmp-cmds.c |  14 ++++
>  target/arm/cpu.c          |   8 +++
>  target/arm/cpu32-stubs.c  |   5 ++
>  target/arm/cpu64.c        | 139 ++++++++++++++++++++++++++++----------
>  target/arm/internals.h    |   1 +
>  5 files changed, 130 insertions(+), 37 deletions(-)
> 
> diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
> index 313167d7a4..d5b7e9b9f2 100644
> --- a/target/arm/arm-qmp-cmds.c
> +++ b/target/arm/arm-qmp-cmds.c
> @@ -198,6 +198,20 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
>              }
>          }
>  
> +        /* some SYSREG_ props might also afffect vCPU init flags */
> +        for (const QDictEntry *entry = qdict_first(qdict_in);
> +             entry != NULL; entry = qdict_next(qdict_in, entry)) {
> +            const char *key = qdict_entry_key(entry);
> +
> +            if (!g_str_has_prefix(key, "SYSREG_")) {
> +                continue;
> +            }
> +            if (!object_property_set_qobject(obj, key,
> +                                            qdict_entry_value(entry), &err)) {
> +                break;
> +            }
> +        }
> +
>          if (err) {
>              goto bail_out;
>          }
> diff --git a/target/arm/cpu.c b/target/arm/cpu.c
> index cc1891f945..c5bb8cdb4f 100644
> --- a/target/arm/cpu.c
> +++ b/target/arm/cpu.c
> @@ -1787,6 +1787,14 @@ void arm_cpu_finalize_features(ARMCPU *cpu, Error **errp)
>      Error *local_err = NULL;
>  
>      if (arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
> +        if (kvm_enabled()) {
> +            aarch64_preapply_vcpu_init_sysreg_props(cpu, &local_err);
> +            if (local_err != NULL) {
> +                error_propagate(errp, local_err);
> +                return;
> +            }
> +        }
> +
>          aarch64_cpu_sve_finalize(cpu, &local_err);
>          if (local_err != NULL) {
>              error_propagate(errp, local_err);
> diff --git a/target/arm/cpu32-stubs.c b/target/arm/cpu32-stubs.c
> index d42b1a5d6a..ee5abd34f9 100644
> --- a/target/arm/cpu32-stubs.c
> +++ b/target/arm/cpu32-stubs.c
> @@ -44,3 +44,8 @@ void aarch64_cpu_register_gdb_regs_for_features(ARMCPU *cpu)
>  {
>      g_assert_not_reached();
>  }
> +
> +void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
> +{
> +    g_assert_not_reached();
> +}
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index 245a313e18..f09ad6308c 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -836,13 +836,10 @@ static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
>  }
>  
>  /*
> - * SYSREG properties that are not exposed yet because the fields
> - * are not yet writable and which are known to conflict with legacy
> - * composite options (EL3, MTE, SVE, pauth, ...). In case they get
> - * exposed by the kernel we will mention qemu is not ready to support
> - * them
> + * SYSREG properties that are known to map to vCPU init flags and should be
> + * pre-applied or checked for consistency before vCPU is created.
>   */
> -static const char * const aarch64_sysreg_prop_not_fully_handled[] = {
> +static const char * const aarch64_vcpu_init_sysreg_props[] = {
>      "SYSREG_ID_AA64PFR1_EL1_MTE",
>      "SYSREG_ID_AA64PFR0_EL1_SVE",
>      "SYSREG_ID_AA64ISAR1_EL1_APA",
> @@ -851,19 +848,114 @@ static const char * const aarch64_sysreg_prop_not_fully_handled[] = {
>      "SYSREG_ID_AA64ISAR1_EL1_GPI",
>      "SYSREG_ID_AA64ISAR2_EL1_APA3",
>      "SYSREG_ID_AA64ISAR2_EL1_GPA3",
> +    "SYSREG_ID_AA64DFR0_EL1_PMUVer",
> +    "SYSREG_ID_AA64PFR0_EL1_EL2"
>  };
>  
>  static bool
> -aarch64_sysreg_prop_is_not_fully_handled(const char *prop_name)
> +aarch64_is_vcpu_init_sysreg_prop(const char *prop_name)
>  {
> -    for (int i = 0; i < ARRAY_SIZE(aarch64_sysreg_prop_not_fully_handled); i++) {
> -        if (g_str_equal(prop_name, aarch64_sysreg_prop_not_fully_handled[i])) {
> +    for (int i = 0; i < ARRAY_SIZE(aarch64_vcpu_init_sysreg_props); i++) {
> +        if (g_str_equal(prop_name, aarch64_vcpu_init_sysreg_props[i])) {
>              return true;
>          }
>      }
>      return false;
>  }
>  
> +/**
> + * aarch64_preapply_vcpu_init_sysreg_props:
> + *
> + * Apply and sync SYSREG_* properties which maps to vCPU init flags. With
> + * this, SYSREG_ prop if provided is the authoratative state of cpu
> + * properties (not the machine properties) related to vCPU init flags.
> + * properties that are controlled by the machine are verified for
> + * consistency.
> + *
> + * NOTE: 'aarch64' is not handled here as there is no SYSREG_ prop that
> + * describes the same thing.
> + */
> +void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
Couldn't you reuse the arm_cpu_apply_sysreg_props() function byusing a new accel_set_idreg_field_fn implementation? The code looks quite similar.> +{
> +    gpointer key_ptr, value_ptr;
> +    GHashTableIter iter;
> +
> +    bool pauth_found = false;
> +
> +    g_hash_table_iter_init(&iter, cpu->sysreg_props);
> +
> +    while (g_hash_table_iter_next(&iter, &key_ptr, &value_ptr)) {
> +        uint64_t key = (uint64_t)key_ptr;
> +        uint64_t newfv = (uint64_t)value_ptr;
> +        uint32_t reg_idx = IDREG_FIELD_KEY_TO_REG_IDX(key);
> +        uint8_t lower = IDREG_FIELD_KEY_TO_SHIFT(key);
> +        ARM64SysReg *reg = &arm64_id_regs[reg_idx];
> +        ARM64SysRegField *field = arm_sysreg_get_field(reg, lower);
> +
> +        if (!field) {
> +            error_setg(errp, "SYSREG property key 0x%" PRIx64
> +                       " does not match any field of %s", key, reg->name);
> +            return;
> +        }
> +
> +        g_autofree char *propname =
> +            g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
> +
> +        if (!aarch64_is_vcpu_init_sysreg_prop(propname)) {
> +            continue;
> +        }
> +
> +        /* no handling for SVE is needed as isar is the referenced state */
This comment is misleading as it gives the impression it applies to next block while I don't think so. It should rather be in the doc comment introducing
the function. Also you can precise that SVE is fully controller by isar.regs settings and not by separate cpu field. 
> +
> +        if (reg_idx == ID_AA64ISAR1_EL1_IDX || reg_idx == ID_AA64ISAR2_EL1_IDX) {
> +            pauth_found = true;
why is the handling postponed until the end. Would be worth a comment.> +        }
> +
> +        if (!strcmp(propname, "SYSREG_ID_AA64DFR0_EL1_PMUVer")) {
> +            cpu->has_pmu = newfv > 0;
> +            if (cpu->has_pmu) {
> +                set_feature(&cpu->env, ARM_FEATURE_PMU);
> +            } else {
> +                unset_feature(&cpu->env, ARM_FEATURE_PMU);
> +            }
again if the prop was explicitly set by the end user it should rather be rejected.> +        }
> +
> +        /* machine controlled, just verify consistency */
> +        if (!strcmp(propname, "SYSREG_ID_AA64PFR1_EL1_MTE")) {
> +            if (!cpu->kvm_mte && newfv > 0) {
> +                error_setg(errp, "%s is non-0 whereas mte is unset", propname);
> +                return;
> +            } else if (cpu->kvm_mte && newfv == 0) {
> +                error_setg(errp, "%s is 0 whereas mte is set", propname);
> +                return;
> +            }
> +        }
> +
> +        /* machine controlled, just verify consistency */
> +        if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL2")) {
> +            if (cpu->has_el2 && newfv == 0) {
> +                error_setg(errp,
> +                           "Inconsistent -machine virtualization=on and %s=0",
> +                           propname);
> +                return;
> +            } else if (!cpu->has_el2 && newfv > 0) {
> +                error_setg(errp,
> +                           "Inconsistent -machine virtualization=off and %s > 0",
> +                           propname);
> +                return;
> +            }
> +        }
> +
> +        cpu->isar.idregs[field->index] =
> +            deposit64(cpu->isar.idregs[field->index],
> +                      field->shift, field->length, newfv);
> +    }
> +
> +    if (pauth_found) {
> +        cpu->prop_pauth = cpu_isar_feature(aa64_pauth, cpu);
> +    }
> +}
> +
>  /**
>   * arm_cpu_validate_sysreg_prop:
>   *
> @@ -877,20 +969,7 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
>      g_autofree char *propname =
>          g_strdup_printf("SYSREG_%s_%s", sysregdesc->name, field->name);
>  
> -    /* virtualization */
> -    if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL2")) {
> -        if (cpu->has_el2 && value == 0) {
> -            error_setg(errp,
> -                       "Inconsistent -machine virtualization=on and %s=0",
> -                       propname);
> -            return false;
> -        } else if (!cpu->has_el2 && value > 0) {
> -            error_setg(errp,
> -                       "Inconsistent -machine virtualization=off and %s > 0",
> -                       propname);
> -            return false;
> -        }
> -    } else if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL3")) {
> +    if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL3")) {
>          if (!cpu->has_el3 && value) {
>              error_setg(errp,
>                         "Inconsistent -machine secure=off and %s > 0",
> @@ -903,15 +982,6 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
>                         propname);
>              return false;
>          }
> -    /* PMU */
> -    } else if (!strcmp(propname, "SYSREG_ID_AA64DFR0_EL1_PMUVer")) {
> -        if (cpu->has_pmu && value == 0) {
> -            error_setg(errp, "%s is 0 whereas pmu is set", propname);
> -            return false;
> -        } else if (!cpu->has_pmu && value) {
> -            error_setg(errp, "%s is non null whereas pmu is unset", propname);
> -            return false;
> -        }
>      /* aarch64=off */
>      } else if (!arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
>          if ((!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL0") ||
> @@ -922,11 +992,6 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
>              return false;
>          }
>      }
> -    if (aarch64_sysreg_prop_is_not_fully_handled(propname)) {
> -        error_setg(errp, "%s is now exposed but qemu is not ready to support it",
> -                   propname);
> -        return false;
> -    }
>      return true;
>  }
>  
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 033d6d66da..6551e5b6d7 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1811,6 +1811,7 @@ int aarch64_gdb_get_tag_ctl_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tag_ctl_reg(CPUState *cs, uint8_t *buf, int reg);
>  int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
> +void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
Thanks

Eric
