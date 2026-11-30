Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045753;
	b=nt1/4Q6f/VZqY8fVoRDm6yTdys23XGAmne48OKsCd96NaPNULWFG6nufhbY5afNVqqe6
	 Il7okOWG8zeD1LPHqZqaksgmvEa9gIrCol/7M+ySXaH368K1t+0I77ihdAXGAWABJy9GD
	 Ab5QtOuXfceINbB4PgYUy6W46//ghDk1WGF6nlk3zhiUFOuT3lhUscKWpMwYfRUlyhSNL
	 jw5b8pGCgJYEM7/YY321yBapX3UfJyXbFX3nmVetT7alV1ZKwqMFoLEJFaB7B+DuHd56p
	 elaxJs6I+9r2w3KpVkoXAkjUb3iU8jDG8Ehd/sgNVqgYwtaLpyrvT8OXsskf4utWS9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2g0aAde4uTaPzVWRaL3XjlkRyaWA9qmoWQBEkPPX5wM=;
	b=BU/8M08mTu/M33FEt4I3zSb0om8c4ItcnV4ch9Q+HQL4AssceMNsJm0vtJUB8vm8yJTo
	 k9HOxUTyJQ1gC4M50pFwHklcFpOl3g0x/djdvnfv+gt9zg1ZX8aFT0HjC2JmmRXxBgXNH
	 QSValyX1Pr4eVzbzuZ6ZhRwAWmezZfqlM+jgIEuwk326EzjZ4lae8sYkCW8Owz2hRe3hY
	 /OWWI9kB0QFJd0YNoATn4Y+VzpN9tSe929Jr0vzpqK1TDMorLXTnjmxNsUYye3fXr3wQA
	 QldoJdjjEK3EcRkvt6ZMKEJ1gKDYNxxdl+1XrFqedrbDzOQmOTBfk2idKjChw7L59Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNdPc92K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F156606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 13:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F156606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNdPc92K
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67daffde88dso5992680d50.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 05:35:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045752; cv=none;
        d=google.com; s=arc-20260327;
        b=asNKlHAFNd7TWpd5mjls11Uh0vuAV7qIvDJVCIXlMAp//BTlYNRhsSS4X20NHb32w2
         HdBv7l7zs06u/AjusG7ZOT6ADFr9t3x9UDwT/yebk83iE9ghXJh5gODAtfPYsfihzBcz
         JNLmAvRIZqj5fsT6F9b45gN8z4xY+ysyHPzDBoJVSRAQHkcmek2Hm5L0NrpwfVYh6y/d
         cyHSlAS9JfHzcgqSLqaelX/XW10yNXaVbAXZlX397ci+ZEfQBiW3RWIzXEUHweIcDzOh
         r+LG/YKt+Q0w95oyXCi2mf2vltaInGVvZb3Fs/r+V9EI7fEvridQsUGTdhEfyVGtknCI
         oOrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2g0aAde4uTaPzVWRaL3XjlkRyaWA9qmoWQBEkPPX5wM=;
        fh=Af0y8axn5n/RCQja06s9dzljA6gWCUsdjZ2xD+5WHXY=;
        b=lRSHNokE3vFzIjG2cXttENdzTPzQ5H4VOEvy6FlKqSLNafFrgnsM/GgZ70x9UBLqZB
         riC8B+h0dgSNmt/nCv8ZYM5zWq0C+spvJLvgoRR7US4jY/MgmON0u/HE/5XFPrm4UlC0
         7SrM/vD7Wy7/oUMuHuUG87Y1fexAbNCB+Xezd+uLEUHeWLX6kNJ9PuDPV4KOEH+bH+DW
         EsgHm2OyYct0ufwnmpfTsq1v3fNn3VqIPiAGdUnssTEMTMGkpHIIV/LHdAxw9lna9Zhv
         r9R8rCih2/6WRIYNN6z4BuF4s0xuCdwXoNv1MO4OFTpwxN1PAGwyfFr+qkkQFXwQQm0u
         YlZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045752; x=1796650552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g0aAde4uTaPzVWRaL3XjlkRyaWA9qmoWQBEkPPX5wM=;
        b=mNdPc92Ka8Tttz1cFy+YBdbx1kVZ4qYNfarzgqX7gaS16yv9I+JWOg5v+kU3BSTR/v
         Zrd26x5VhTC0VUe8+MBSs/MRV9rkSMHPvZDICm6I/pQg6lAY+BFR+r+rQeeu7nUKw/Cq
         U7IowKLutTbzatw1OwSOfKxPGJU/wh6G4mDXq9JN1RyLXX92NO+08638BAidRXlV5YbT
         rZ4Wjcwh6dCTa1gIyhS5MQc9M0UlNphy7nHqT2oE5iIr8cugD1OqawSRstb9fEvi5kY7
         TuIHFfShcLqEkMR7wvmwmgog3UUjXkff2szF0TeU/ftwIaKCvw86A46iVU3CEfj6KaNP
         +KTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045752; x=1796650552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g0aAde4uTaPzVWRaL3XjlkRyaWA9qmoWQBEkPPX5wM=;
        b=ljCr7jQdpfYbzDYQa6M57gjCU6AfoSjN/RaKgmKSQREu02f4VwgHJ8Kyn5rtWbzFBZ
         XJpRmH3YCNdwKWcURsB7JGiEo/fui0ixvU/wB2YXjwNqhkv7m4+TFUHpnNvVof7v/Lg5
         OPIV4+mbiEzxYpP4Yq/ptjLQyvSxA1aFtKlE4BiKh2QESkW9Qy/6aV6PF8btmisa1Lpf
         tODgs0t9LI3PwUJJUy+zNQlB2e2Sl1mASkKL1DqoEsuQ8uVS8PcmKXZqvkxwYjxlvDES
         HuoWrIr84RkdwNPF7SDK8hr1sh6H2TOZryI6Up3OZKKn4zaxHLOk255TNPWMn4uOImY1
         nPfg==
X-Forwarded-Encrypted: i=1; AL+hErHVhcRowJtvcwJmGNHsRvmGmqGkh+x5g3fUQhwcM3y+WEn3wEF44/bG48o3wQh8JVYS8mk=@vger.kernel.org
X-Gm-Message-State: APuU4Z94yRNmpqujk/F4HhkioYHnO70OsM6PktRgDWsxtvIjHme6hUNO
	4HKNzaZtyS2K4/9e9sIT7CVV4JW+2wL/wp9bnOy83Y0IpvxKuXVJJZ+ZMQKCzfRYpB3reGL5ylJ
	7knup1ds8XnxDOztdVm6C6X9vOCMFwOg=
X-Gm-Gg: AZFdTZfnJaBHie7BL5Xnue3hF9yr3qOvokIu7EkT+BSumi3cGOqX7x8FPxQj937uEtT
	uqPPZdq1W20NssR34ubG/vLMt1JB2SgqEbaMqDfcUrZH/G6xCxMtWa6kDAdf/jPH9Fp3eW9qnuL
	B6vAbQk3hJlLbtvgEtRMko401OVDVduHFAqG8W+UAMRePA4mSEXv4d5ZACuUReqsk89GmjtI2t8
	vOhN0a09AyP2qASYcgIafLf8qt7Eemv6i2yG3Kgx371u/qFHzp9RvldTdSjiXbJl+PlmGrktm4A
	gE1EHVPt9AjTwaoPMt3mvpxlFoUS5v4leuOAmk6vLGde8jBA/zrWUUoH45mWt8smI49DSrdxsfC
	eMovwGlFuE5tHB7DkicGaFXbrzr+3SaUcQt8A0PvdHuBXnplSlHLLCfTeNU7gsFufwlA=
X-Received: by 2002:a05:690e:1289:b0:67d:a676:262d with SMTP id
 956f58d0204a3-67df451c606mr14842464d50.148.1796045752159; Mon, 30 Nov 2026
 05:35:52 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn> <db45bc71c29a9011781a6e983ad89255d15f9e91.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <db45bc71c29a9011781a6e983ad89255d15f9e91.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 21:35:40 +0800
X-Gm-Features: Aa3M54rA-HTTbkY-DwBR1YgxSueuZiDW8a_mWjTztFmfoqHZaqP-PX5XA3ccDGE
Message-ID: <CAEUhbmU5YRkFs7nrM_q33GF6ccMpV4Zmvy7=Qvjb86kzjFVipg@mail.gmail.com>
Subject: Re: [PATCH v2 03/20] target/arm: report SMCCC v1.1 support
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
	kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
	Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
	=?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
	Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> Guests use the SMCCC version call to select the conduit for firmware
> services such as SCMI.  QEMU reports PSCI 1.1 but rejects the SMCCC
> version call, so a guest running with the SMC PSCI conduit never
> initializes SMCCC and cannot use SCMI over SMC.
>
> Advertise SMCCC 1.1 through PSCI_FEATURES and the SMCCC version call.
>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  target/arm/kvm-consts.h |  5 +++++
>  target/arm/tcg/psci.c   | 15 +++++++++++++++
>  2 files changed, 20 insertions(+)
>
> diff --git a/target/arm/kvm-consts.h b/target/arm/kvm-consts.h
> index 9fba3e886d..ab64c91888 100644
> --- a/target/arm/kvm-consts.h
> +++ b/target/arm/kvm-consts.h
> @@ -88,6 +88,11 @@ MISMATCH_CHECK(QEMU_PSCI_0_2_FN64_CPU_ON, PSCI_0_2_FN6=
4_CPU_ON);
>  MISMATCH_CHECK(QEMU_PSCI_0_2_FN64_MIGRATE, PSCI_0_2_FN64_MIGRATE);
>  MISMATCH_CHECK(QEMU_PSCI_1_0_FN_PSCI_FEATURES, PSCI_1_0_FN_PSCI_FEATURES=
);
>
> +/* SMCCC architecture calls. */
> +#define QEMU_SMCCC_VERSION_FUNC_ID                0x80000000
> +#define QEMU_SMCCC_ARCH_FEATURES_FUNC_ID          0x80000001
> +#define QEMU_SMCCC_VERSION_1_1                     QEMU_PSCI_VERSION_1_1
> +
>  /* PSCI v0.2 return values used by TCG emulation of PSCI */
>
>  /* No Trusted OS migration to worry about when offlining CPUs */
> diff --git a/target/arm/tcg/psci.c b/target/arm/tcg/psci.c
> index d8e01df762..81ca2fbb44 100644
> --- a/target/arm/tcg/psci.c
> +++ b/target/arm/tcg/psci.c
> @@ -95,6 +95,20 @@ void arm_handle_psci_call(ARMCPU *cpu)
>      case QEMU_PSCI_0_2_FN_PSCI_VERSION:
>          ret =3D QEMU_PSCI_VERSION_1_1;
>          break;
> +    case QEMU_SMCCC_VERSION_FUNC_ID:
> +        ret =3D QEMU_SMCCC_VERSION_1_1;
> +        break;
> +    case QEMU_SMCCC_ARCH_FEATURES_FUNC_ID:
> +        switch ((uint32_t)param[1]) {
> +        case QEMU_SMCCC_VERSION_FUNC_ID:
> +        case QEMU_SMCCC_ARCH_FEATURES_FUNC_ID:
> +            ret =3D 0;
> +            break;
> +        default:
> +            ret =3D QEMU_PSCI_RET_NOT_SUPPORTED;
> +            break;
> +        }
> +        break;
>      case QEMU_PSCI_0_2_FN_MIGRATE_INFO_TYPE:
>          ret =3D QEMU_PSCI_0_2_RET_TOS_MIGRATION_NOT_REQUIRED; /* No trus=
ted OS */
>          break;
> @@ -177,6 +191,7 @@ void arm_handle_psci_call(ARMCPU *cpu)
>      case QEMU_PSCI_1_0_FN_PSCI_FEATURES:
>          switch (param[1]) {
>          case QEMU_PSCI_0_2_FN_PSCI_VERSION:
> +        case QEMU_SMCCC_VERSION_FUNC_ID:
>          case QEMU_PSCI_0_2_FN_MIGRATE_INFO_TYPE:
>          case QEMU_PSCI_0_2_FN_AFFINITY_INFO:
>          case QEMU_PSCI_0_2_FN64_AFFINITY_INFO:
> --

This is exactly what I have met when I added Phytium E2000Q [1]
support previously.

My understanding is that SMCCC v1.1 support is being added so that the
kernel can use SCMI over SMC, with QEMU providing the firmware
services. On real RK3588 hardware, these services are normally
provided by TF-A BL31, whereas this series boots without running BL31.

Patches 4 and 14 appear to follow from that choice: patch 4 allows
machine models to register handlers for vendor SMC function IDs, and
patch 14 uses that mechanism to implement the RK3588 SCMI Base and
Clock protocols inside QEMU.

I suggest a BL31 boot path should be added so that BL31 provides these serv=
ices.

[1] <20260908104159.1621764-1-bin.meng@processmission.com>

Regards,
Bin
