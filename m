Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154983;
	b=MmyBRNg2cZutc0r8WDTTVIxzZb9z/8PxF1V8AlR9ubHaBRMmAmYMtfm3loMTc/RGltxg
	 rgq8H6cKa7zuf5xAKUN4iUmdf1STX4oZTF6Bomp/IM2Q3Jy2BDyLC5iqiMSx3ch8h/cLo
	 KgkG2zdvAXmb8sPo00nOC7UltaSKJYUPKN5bUnpLHVqrDnkcx5BnwgUn7NQ0N0yNjhMt+
	 fvEFDlmua5UW3jkmbvIQLk7StqZ/f+ADd7K8TnRQLYLlixzPuMAueKP9VB4UioflgxGep
	 DabJmoEeBjyPlDxs2NR3KndgNGNKoL+qJMwMunBnF+U7fCL6kGgXsVO6+9RMjw2hBnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
	b=uec5+ValYkORQ6mRYoaMk7FJU3m3TY/OztKPV3oN5SMzIHiUZqqlp9C/wqVWl86Z8W4p
	 dugmfj5rAu8z+RG3qEVvCUnLfnIITiB5T1bNN9lNYhUqBue8qQHKE0d7mwEuleADDCeTp
	 MecgVLg8f1h+rp1sQpmscla7qIo+8ZKo9C3Yulhe0pN6RyCt+xGT2kGp+aY3j9Di2TWuV
	 rTWH93pu+QtadlL46HOfjAJm6n8gxmpmiDl9jYe+pgXA+3lO5getuiMpmRwELUHEG9utS
	 MbxZQ6v1Brhr5PVrjRaMnFC5txTmSzdFcSD/Mv8j5MsUhwJ/8AijHp1d/m3nIF0l6Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUd1hyLX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E14606A325
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 19:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E14606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUd1hyLX
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so859e87.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 11:56:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796154981; cv=none;
        d=google.com; s=arc-20260327;
        b=KK6bBpmDrBmDY5PFmnu+OXhu6IwruKy0EEIdfHIbVB1AV8jA8Z6KjthOHzWGbfqJS7
         9cDlqWQGniaiNFrh2CQJXQaW6VCZoyrTlffOL61KzdKs9OV0E4lLCVwnRIWjdd4FaOVo
         O5YEhb4koXkEQgvxHsiUGkVfHmo6M61Opyy6Fh7m5H051zTMGK2MTY6ZzxObONVTSy8B
         l9y2mfpTEoUKcTcg9pP1WgA6SVgyD13imgcjS44pz8VmGdP0IcCWeVojADoyeF8uCBSy
         XhX1i3ofPRCTpYOzzYN1c2o6Aefplh+z9khoXZUdPEtWSKxWd4LR0SvkPLsY1cfmDb7O
         HrBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        fh=eX0UUv20AwtGz/6DjiJ0HF+j7ya/SvNd9lj9bQBJBfo=;
        b=oe6MPIUBO8nCpqdUiCkyhidZGaMSK3U35S8iH2aSDyEMMlZph8X5OjEHtIF1AHREFB
         sFuMpW+jQ0aP7YL1M5ro5wKg9zKzoyN7FmKhhHds2jiFTPEFGTskfufOecXVSY+82QuC
         ffG9BToSV+EplYmWXrd/0QYXqG0h2o2JwPLY1BXrcLajjSnBYi2nLGOTga4yxI/SxDbC
         Z0FnGRNuNaf8GmkzlG/YvJ6KVvKnS5InCMCLjSchFxfSEK1F9rfsQsKm2q6NmKaRCLmR
         UHHPtN4GzQaWfAiygFLnKhSkYidvIwxUfnB2VchaJqh3tueaQVQNI2WywTOnGAlLoYiH
         tB1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796154981; x=1796759781; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=kUd1hyLXrBDYh4K+E5YPBAhJD8aXiYyfjcemSEgeEuMtkYDkJXCVs6gSVvZgGLMflT
         lJ1Mb+i7vh9mzgEqucRDlU3wTlwUlRzU1vz36xfyl9Qrd3BXTM35wwgUfYTKIIKFfnNo
         haYFsT2bydPrcKNHQ77wbVsBX0q1b8K2I6BzpDc0Ps02nLyc+V7t01X8t/WTK4p6toh5
         Rwf1MLwIUtm+nMhJtpnBXjjCByu/lPv/GLpsflvUBA+kw90hjecCoE+59rLcHu8CIsX0
         otSU+K/OXq+eivUlAC/vUWdswLs/zQLKHSmaGFjwuJ2Y3BW25a2VnCe6OyM6SPwtLMul
         CY0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154981; x=1796759781;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=21QAT09W8uSXzLwX2rYn60Rhqz4HHkI+8He0BCOEUMeTsvWEu+44FUXH/3TZqXzwX+
         PUutVrlM8khZczOb5iGXUUN4AEq9r6nJpl/6bJ5Yui8nXMIavxVL9cmpHsUGnbOmacNA
         z8EIMCkzdAJU0DkWYnal6NgTfDAZAmmlGNhxNvz8i6tr7ZxFlS4Lsi6J1UYeQSvsFr33
         sK79t0TalhSOK2dcTmgLyQavA+QrHVhC6KnbQcA3Tk3dmT5eYhKWGZEpIpybyCpLNM18
         l7J2h6AVX4C1FwFnnvWlefNHQwLB+bwXBa84RK5eP/nDnjumbPnW/4UXXQVTxblfppq6
         DI2A==
X-Gm-Message-State: APuU4Z9tCV23DQPlDTzfLutD9GEnewm8L7qYXTOWgi93TDNBAkDN5g+/
	M/EZvAoLA7Y1Fyk/a4r/ARHIMzeusffXJYuD+u3xRSwWu9LkxPxS5ZuhWEQQjAB1NCI2vKwFc+u
	QUsyqy7lZdXYWD0wTTkiVyfaxj1hZBMgKXnVqjVDK
X-Gm-Gg: AZFdTZeftsknUsnRSH0gECNusIZrykXraFFs4PKCzz2dUBzhQMjFLQHlpPqgAP/wb9O
	Ayo52dmriWMz6FGqsMEPRkQPVFu4Ex00iQZRZ8nWY9jmuzyW0KLPT42X42xkwazov/GL9nc5H4+
	ovC/XxKTTy43dpKNKSBOEd6OCTuFUfLMRS3e1uraTJvPxIU2XK7nwpTppGD4ti/P7ikCQ9A4jZX
	mUuYVOhiCTufUPp4E8GB9H0VdDB0AdquKHwtgleDghQH5HZzNspEBb51gWR7HqbpgJgAlfnHxzs
	O6sUrrw13hLNYk3N8m6wP9mbzm96tcSNlkIyvkz+ZWMH5jvrgJ9YXNKUI7IVg0IX0hjeg8061Uz
	8FU/gqlHDouJwAwMIZ752rGziGiaqDwuuF2/vPRjhieBYa632hTeyxVOUuNBqtLfMH6/ZWGPQgY
	CWzFaqHZ7b0KW1CJ9KMOXcqy/4G5s=
X-Received: by 2002:a05:6512:10c7:b0:5bf:f84f:1d74 with SMTP id
 2adb3069b0e04-5c21a27810amr1335124e87.13.1796154980853; Tue, 01 Dec 2026
 11:56:20 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-11-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-11-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Tue, 1 Dec 2026 19:55:44 +0000
X-Gm-Features: Aa3M54rxhl-wAfCekz3Eod4KAow-WGOhx1tmND5NBx7E1Se78A3ggeHjqVhX2QI
Message-ID: <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of memory
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steven,

On Mon, 30 Nov 2026 14:25:31 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
[...]
>  static inline void kvm_fault_lock(struct kvm *kvm)
>  {
> -        if (is_protected_kvm_enabled())
> +        if (kvm_vm_hyp_is_distrusting(kvm))

Could you move the conversions from is_protected_kvm_enabled() to
kvm_vm_hyp_is_distrusting() into their own patch, with the ptdump one
from patch 11? That would make it easier to see that they don't change
anything for pKVM VMs.

Cheers,
/fuad
