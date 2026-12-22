Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963599;
	b=vEjqKvvOH9Izvnkd9zCxY1gUinJhb9QnlHah2h9vMj2qLNbqwuiAKCVQ8oRaEzr6OxVG
	 bjiidGLRs6000hRUFTpxSjKw19GdY+43kEgHQeRk6QllKxpaAtORrQKpuE2VnJiSsVAm5
	 q2zRUnyvRlUFHtCyP5HVhAcMFrlC7QBKlddPr6NYYeeIp3yn76YjoLka/IBIcMgGbWil0
	 3mZJOnzoaWcTOqXTn5GxT7IJfwS0rkMl1QRF+i7RRLUt42TkV/O74Kei2u5Wr1Bbc88NR
	 PvhmiF85Yi6Z1ASXZhPIb3niMJ4oEr35eMAsxAnFS75F0F8ZxbQhR+70lERpqCE5TIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963599;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KVFj6afkAM3s4HW7ZVoxoJyvVe71GzraH84VkKDat9I=;
	b=T/H6btkr5dP0fDv14SYGhNsbqSeWhNVdeLNGblYBZz7xzYmlftnjMN0YNEn0WkN8aP0U
	 xiie4QjNb8imN5rV1mMs8JiRRXG3mgiDc7P7F7H7wcN3I13jHGOZF7cCsc/FuiKDLrUua
	 j8J7Th119S6nxMCs2qK6YEsCYxr4jJuSYriRwlPQpYKuzKu3D7hsxbTqNU09JNdpHAuWM
	 zW1rHlbORIU9Y4Fpe8iUZECYG0gplkurIsrI/SKXxtJ3JMzlFg+tyX00SETLtomSe03qo
	 Ak1tYmG9UVTY+3MNBtftPl3OfAXaIcW3sht03+LHzjjBLCXlCv2EMUbmFxRP6liLaoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eI9eCBpM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aK0U3QBE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D806A606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 18:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D806A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eI9eCBpM;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aK0U3QBE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797963597;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KVFj6afkAM3s4HW7ZVoxoJyvVe71GzraH84VkKDat9I=;
	b=eI9eCBpMQFpatPzm9MZySz/HwpEsKb4i7sGX5xHL+lLoTfErX54OOyiyT2kyURK+5vktwu
	Y/hXzbwxgNe/3KURA3fIgSw14QPiECClnAUU628QNJSeQP2JDXHLSyJ/fIIUUlAeNeBz7P
	EYOza5HdIBD+w2gUuJnWZR5JOK0Q494=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-491-rwANzSBeNm2F8gxFogXXpQ-1; Tue, 22 Dec 2026 18:19:55 +0000
X-MC-Unique: rwANzSBeNm2F8gxFogXXpQ-1
X-Mimecast-MFC-AGG-ID: rwANzSBeNm2F8gxFogXXpQ_1797963595
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4eb608d72e0so663724f8f.2
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 10:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797963594; x=1798568394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVFj6afkAM3s4HW7ZVoxoJyvVe71GzraH84VkKDat9I=;
        b=aK0U3QBEu13X36Rgtuo2fV7ZoDDpycl5BSOD5QrISYEqdyu2TcLTt2QfWIinFQYV/5
         nRw33fgWkfkgYH+YslnPxzd7zsNoxhfZ/xz26r+nsRxqUq73J6NPLzFUTOwTrkh6pPgm
         IY5M+GM4VwYlrijFwIdawzhT+jQQZtQoDO8oyBMPDSF2o+feG/lCOBOg1yw1zy2iuJrj
         zTvZO2M27Qg/12xsFX2f9o+I+KTw+lzV9v+xhIHNNWHukd4skwyYEOiEHvswR4GISEkU
         7g39SeO1iGwDW2PrpoVsbATBa93iH55K7wnETwhxU8nyC94s58JM3GAcLARUxomgKMUs
         zN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963594; x=1798568394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVFj6afkAM3s4HW7ZVoxoJyvVe71GzraH84VkKDat9I=;
        b=eWjuPY+TKyw0KoxbQ+/6zFHIDd0KtVdx+Q/Jw3zgLcELElS9/KkG4rVfVDNgOCQJ5P
         4a0eV6IY5xfljBGvA1rBgW182dBEJQDJslbBJOv6Od9AOEzN/mwJa5GNEZzZp1FFgr4l
         pVCMqRYF1IDwyBw1GBQM66x6+7RxLn0Obu1r+FMkubfsajTutbppc5jwXEIs6oJCQFLX
         hO5rImD+CAeagf0VFdYdR8rIW+oS8Gw+dgB8IMnO1jdIpyA7tP87WwU3hgxtiJMBINlG
         n5cV6c77sbqyy+DRhLkpJPVNinxQdbXtNuvCTclZG7nssjRGmEjns6BL/5IG8cVW4L1c
         VrvQ==
X-Forwarded-Encrypted: i=1; AL+hErF7xisM7HhJxoQ8gI4JLmPz8NOZW52ny454kMb5BmhJIcqI3FX+Ze1uG0eLChl6QjuTfUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHat4MmDWbD0zcdGO/KBzW6nXu9alFP/2q2LH2FjmOurX5a566Y
	xJSwtHH/zqPthfDf8ZZgowUmYIfe7Sl2qjboh0MmbP4SIih/FzEIFH4yvFJO7H6132bXYsDtuwI
	f1q/Fm573MJ8DFgDiJtzELlpGCaQ4YXU9vlXFIHRQh9BGWNZTc//cSQ==
X-Gm-Gg: AZFdTZfSeJ68uKY3IrBaSCay3b9lnJoEohsZtwIrVkbL2A4Qd7jYI33YDb21TpjDEZD
	wd/XfkP72qTH5di3FZzdDv7C5DUux0PSelPXb5010vqUoyOMWi9W9ssNZlqSiQNE9gLnppmj+Sz
	OCX0qtaK0aW5IY/OKN3UZyfU7OtmafK6J+QAFWY0vqxH7rGHxBWFY3+HP6o77RNHMHWjRCjieUA
	aLjTs31Rfx1zIEzR+joPVCqDP9aFKLCgDt9Y+v8aRU2mGs3U/Dczf6DZFAa+OxlJGWeS0OCVLvE
	9Mdggm/t+eZ7Jqq9VM3HrdtwdWddR0RAus/qU0fkkl0ZmPjhJ1RbB9Gxi+Y0utC40nJ+drC37oL
	GcjYod13HEPateOV0PjvVDkfje9+sQvatuxHvZ5c7OAxJUG5r2R286zMM+SFcxLsm2Z+42Wl4ld
	40Fkhq0OBJ8zstx2WB9VGEmeeYIEM=
X-Received: by 2002:a5d:584b:0:b0:4ef:a35b:8b5e with SMTP id ffacd0b85a97d-4effe8b9662mr5924466f8f.42.1797963594499;
        Tue, 22 Dec 2026 10:19:54 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4ef:a35b:8b5e with SMTP id ffacd0b85a97d-4effe8b9662mr5924415f8f.42.1797963593999;
        Tue, 22 Dec 2026 10:19:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9? ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm335689f8f.0.2026.12.22.10.19.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:19:53 -0800 (PST)
Message-ID: <59fe3047-01b9-46a1-99aa-eb8be77498e2@redhat.com>
Date: Tue, 22 Dec 2026 19:19:51 +0100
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
Subject: Re: [RFC PATCH v5 11/21] target/arm: add arm-v9.0-a-v1 named CPU
 model
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-12-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-12-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add a KVM-only named CPU model for the Armv9.0-A baseline, following
> DDI0487 revision M.c. The property list is the architecture-mandated
M.c is not the latest

> ID-register field view.
>=20
> Pointer authentication is omitted because a v9.0-A core may implement
> any PAuth algorithm.
>=20
> Named models start from a zeroed ID-register view, so features whose
> "not implemented" encoding is non-zero (for example TGran64=3D0xF,
> DoubleLock=3D0xF) are set explicitly.

I think you must lsit here all the stuff that are not strictly mandated b=
y v9.
granules are part of it but there are also a bunch of stuff that depends =
on Fp+AdvSIMD
So you assume this model has this later. This needs to be documented.=20

>=20
> The model is not realizable on its own; implementation-defined fields
Do you enforce somewhere it is not realizable? I think it should.

> such as CTR_EL0.{CWG,ERG} and ID_AA64DFR0_EL1.CTX_CMPs still have to be=

> supplied on the command line. However, this provides a useful baseline
but anyway it is not realizable, so no need to mention the above

> for upcoming reference core models.
>=20
> Final ID register state requested from KVM for "arm-v9.0-a-v1":
> [  0] AIDR_EL1                 =3D 0x0000000000000000
> [  1] CLIDR_EL1                =3D 0x0000000000000000
> [  2] CTR_EL0                  =3D 0x0000000080008000
> [  3] DCZID_EL0                =3D 0x0000000000000000
> [  4] GMID_EL1                 =3D 0x0000000000000000
> [  5] ID_AA64AFR0_EL1          =3D 0x0000000000000000
> [  6] ID_AA64AFR1_EL1          =3D 0x0000000000000000
> [  7] ID_AA64DFR0_EL1          =3D 0x000000f000101009
> [  8] ID_AA64DFR1_EL1          =3D 0x0000000000000000
> [  9] ID_AA64DFR2_EL1          =3D 0x0000000000000000
> [ 10] ID_AA64FPFR0_EL1         =3D 0x0000000000000000
> [ 11] ID_AA64ISAR0_EL1         =3D 0x0221100010210000
> [ 12] ID_AA64ISAR1_EL1         =3D 0x0000011100211002
> [ 13] ID_AA64ISAR2_EL1         =3D 0x0000000000000000
> [ 14] ID_AA64ISAR3_EL1         =3D 0x0000000000000000
> [ 15] ID_AA64MMFR0_EL1         =3D 0x00000111ff000000
> [ 16] ID_AA64MMFR1_EL1         =3D 0x0000000000211000
> [ 17] ID_AA64MMFR2_EL1         =3D 0x1001001100000011
> [ 18] ID_AA64MMFR3_EL1         =3D 0x0000000000000000
> [ 19] ID_AA64MMFR4_EL1         =3D 0x0000000000000000
> [ 20] ID_AA64PFR0_EL1          =3D 0x1101000010110011
> [ 21] ID_AA64PFR1_EL1          =3D 0x0000000000000001
> [ 22] ID_AA64PFR2_EL1          =3D 0x0000000000000000
> [ 23] ID_AA64SMFR0_EL1         =3D 0x0000000000000000
> [ 24] ID_AA64ZFR0_EL1          =3D 0x0000000000000000
> [ 25] ID_AFR0_EL1              =3D 0x0000000000000000
> [ 26] ID_DFR0_EL1              =3D 0x0000000000000000
> [ 27] ID_DFR1_EL1              =3D 0x0000000000000000
> [ 28] ID_ISAR0_EL1             =3D 0x0000000000000000
> [ 29] ID_ISAR1_EL1             =3D 0x0000000000000000
> [ 30] ID_ISAR2_EL1             =3D 0x0000000000000000
> [ 31] ID_ISAR3_EL1             =3D 0x0000000000000000
> [ 32] ID_ISAR4_EL1             =3D 0x0000000000000000
> [ 33] ID_ISAR5_EL1             =3D 0x0000000000000000
> [ 34] ID_ISAR6_EL1             =3D 0x0000000000000000
> [ 35] ID_MMFR0_EL1             =3D 0x0000000000000000
> [ 36] ID_MMFR1_EL1             =3D 0x0000000000000000
> [ 37] ID_MMFR2_EL1             =3D 0x0000000000000000
> [ 38] ID_MMFR3_EL1             =3D 0x0000000000000000
> [ 39] ID_MMFR4_EL1             =3D 0x0000000000000000
> [ 40] ID_MMFR5_EL1             =3D 0x0000000000000000
> [ 41] ID_PFR0_EL1              =3D 0x0000000000000000
> [ 42] ID_PFR1_EL1              =3D 0x0000000000000000
> [ 43] ID_PFR2_EL1              =3D 0x0000000000000000
> [ 44] MIDR_EL1                 =3D 0x00000000000f0000
> [ 45] MPIDR_EL1                =3D 0x0000000080000000
> [ 46] MVFR0_EL1                =3D 0x0000000000000000
> [ 47] MVFR1_EL1                =3D 0x0000000000000000
> [ 48] MVFR2_EL1                =3D 0x0000000000000000
> [ 49] REVIDR_EL1               =3D 0x0000000000000000
> [ 50] SMIDR_EL1                =3D 0x0000000000000000
>=20
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ------------------
> Changes from v4 -> v5:
> - Stopped setting the value 0, as that is the default.
> - Reordered MMFRx.
> - Removed TGRAN4 default.
> - Updated header comment to explain non-zero default not-mandatory
>   field settings.
> - Added SYSREG_MIDR_EL1_Architecture 0xF, which should be true for all
>   Armv9.0 plus.
> - WRPs and BRPs are now set to architecturally valid minimum value (1),=

>   instead of 0 (previously).
> - Removed ID_AA64MMFR4_EL1 from Armv9.0, as the register is introduced
>   later in the architecture and all implementation of Armv9.0 will have=

>   this register as RES0.
>=20
> Note: I am torn on whether to keep some default Granularity size and
> PAuth algo. or not. On one hand Arm ARM mandates "some" implementation
> but it is really the "cores" choice on what to implement. Currently,
> these values are kept at "not implemented" defaults.
>=20
> TODO: document named CPU models.
yep, You shall document models in a file similar to docs/system/cpu-model=
s-x86.rst.inc

> ---
>  hw/arm/virt.c           |  3 ++
>  target/arm/cpu-models.c | 91 +++++++++++++++++++++++++++++++++++++++++=

>  2 files changed, 94 insertions(+)
>=20
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index 0b11f7e328..a36c1561c9 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -4153,6 +4153,9 @@ static GPtrArray *virt_get_valid_cpu_types(const =
MachineState *ms)
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-n2")=
));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("max-v9")));
>      }
> +    if (kvm_enabled() && target_aarch64()) {
> +        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1=
")));
you should explain the versioning scheme somewhere (-v1). Also on x86 I t=
hink there are aliases on the latest. For instance GraniteRapids whereas =
there are -v1 and -v2.
> +    }
>      if (target_aarch64()) {
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53"))=
);
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a57"))=
);
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index fcc7a06c36..7095913534 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -39,7 +39,98 @@
>  /* Maximum inheritance depth for named CPU models. */
>  #define ARM_NAMED_CPU_MODEL_MAX_DEPTH 16
> =20
> +/*
> + * Most of Arm ARM's mandated Armv9.0 features.
> + *
> + * PAuth and one usable granularity size is not implemented even thoug=
h
Neither PAUTH nor any granularity size is set, although mandated, since .=
=2E.

> + * mandated as they should be decision of the core to choose the
> + * specific implementation.
> + *
> + * Fields/Features that are not mandatory, but has a non-zero
> + * "not-implemented" value needs to be set here with their
> + * "not-implemented" value, as we do not want to expose those features=
=2E
> + * Such fields are commented with "not mandatory" in the code.
> + */
> +static const ArmModelPropValue arm_v9_0_a_v1_props[] =3D {
> +    /* ID_AA64PFR0_EL1 */
> +    /* only FEAT_AA64EL0 (Armv9.0) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_EL0", NUM, 1),
> +    /* only FEAT_AA64EL1 (Armv9.0) */
while EL1 is not permitted to be !=3D 1, there is no requirement on EL0 w=
hich can be 1 or 2 per v9.

> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_EL1", NUM, 1),
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_RAS", NUM, 1), /* FEAT_RAS (Arm=
v8.2) */
this does not look sufficient.=20
FEAT_RAS and FEAT_RASv1p1 are both unconditional (v8Ap4 && RAS =E2=87=92 =
RASv1p1)
RASv1p1 needs RAS>=3D2 or (RAS=3D=3D1 && PFR1.RAS_frac>=3D1)

> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_DIT", NUM, 1), /* FEAT_DIT (Arm=
v8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_CSV2", NUM, 1), /* FEAT_CSV2 (A=
rmv8.5) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_CSV3", NUM, 1), /* FEAT_CSV3 (A=
rmv8.5) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_FP", NUM, 1), /* FEAT_FP16 */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_AdvSIMD", NUM, 1), /* FEAT_FP16=
 */
> +
> +    /* ID_AA64PFR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64PFR1_EL1_BT", NUM, 1), /* FEAT_BTI (Armv=
8.5) */
> +
> +    /* ID_AA64MMFR0_EL1 */
> +    /*
> +     * Although any one Granularity size should be implemented, it is
> +     * really the cores's choice to choose one.
> +     */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64", NUM, 0xF), /* not ma=
ndatory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4", NUM, 0xF), /* not man=
datory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran16_2", NUM, 1), /* not ma=
ndatory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64_2", NUM, 1), /* not ma=
ndatory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4_2", NUM, 1), /* not man=
datory */
> +
> +    /* ID_AA64MMFR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_HPDS", NUM, 1), /* FEAT_HPDS (=
Armv8.1) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_LO", NUM, 1), /* FEAT_LOR (Arm=
v8.1) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_PAN", NUM, 2), /* FEAT_PAN2 (A=
rmv8.2) */
> +
> +    /* ID_AA64MMFR2_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_UAO", NUM, 1), /* FEAT_UAO (Ar=
mv8.2) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_CnP", NUM, 1), /* FEAT_TTCNP (=
Armv8.2) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_TTL", NUM, 1), /* FEAT_TTL (Ar=
mv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_AT", NUM, 1), /* FEAT_LSE2 (Ar=
mv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_IDS", NUM, 1), /* FEAT_IDST (A=
rmv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_E0PD", NUM, 1), /* FEAT_E0PD (=
Armv8.5) */
> +
> +    /* ID_AA64MMFR4_EL1 */
> +    /* RES0 on hardware, arm-v9.0 predates ID_AA64MMFR4_EL1 */
> +
> +    /* ID_AA64DFR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_DebugVer", NUM, 9), /* FEAT_Deb=
ugv8p4 (Armv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_DoubleLock", NUM, 0xF), /* not =
implemented */
> +
> +    /* CTR_EL0 */
> +    /* FEAT_IVIPT: VIPT cache impl. (Armv8.0) */
> +    MODEL_PROP("SYSREG_CTR_EL0_L1Ip", NUM, 2),
v9 mandates 2 or 3. This arbitrary choice, along with ID_AA64PFR0_EL1_EL0=
 needs to be documented and deviates from the actual definition of the na=
med model> +
> +    /* ID_AA64ISAR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_CRC32", NUM, 1), /* FEAT_CRC32=
 (Armv8.1) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_Atomic", NUM, 2), /* FEAT_LSE =
(Armv8.1) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_TS", NUM, 2), /* FEAT_FlagM2 (=
Armv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_TLB", NUM, 2), /* FEAT_TLBIRAN=
GE (Armv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_RDM", NUM, 1), /* FEAT_RDM (Ar=
mv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_DP", NUM, 1), /* FEAT_DotProd =
(Armv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_FHM", NUM, 1), /* FEAT_FHM (Ar=
mv9.0 & FP) */
> +
> +    /* ID_AA64ISAR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_LRCPC", NUM, 2), /* FEAT_LRCPC=
2 (Armv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_FRINTTS", NUM, 1), /* FEAT_FRI=
NTTS (v9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_FCMA", NUM, 1), /* FEAT_FCMA (=
Armv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_JSCVT", NUM, 1), /* FEAT_JSCVT=
 (Armv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_DPB", NUM, 2), /* FEAT_DPB2 (A=
rmv8.5) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_SB", NUM, 1), /* FEAT_SB (Armv=
8.5) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_SPECRES", NUM, 1), /* FEAT_SPE=
CRES (Armv8.5) */
> +    /*
> +     * FEAT_PAuth is mandated by Armv8.3 but is excluded here as refer=
ence
> +     * core can choose to implement any PAuth algorithm (APA/API/APA3)=
=2E
> +     */
> +
> +    MODEL_PROP("SYSREG_MIDR_EL1_Architecture", NUM, 0xF), /* probe ID =
regs. */
> +
> +    MODEL_PROP_END,
> +};
> +
>  static const ArmNamedCpuModel arm_cpu_models[] =3D {
> +    {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
>      {NULL, NULL, NULL}
>  };
> =20
Thanks

Eric
