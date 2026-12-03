Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298454;
	b=Ke8e4v7miv3yWWG8WhFi1CoB+emk7S9baEUiu4bhouuXM0tn8Zgfq8xAH7HHW22BQP1Y
	 pW9Vd8O8GuS5YnQ5zy8q3WA9fXHcXCenyBqLFfqP+fLRzYt7gQTy4izUeEVwrA7Vsay6D
	 fOW0JUfIA2VFX9TvE10GIuxPC9+Ssf+IugfPtZCX+hlIa7H41PIH0OADRWZXAdl84A3d9
	 pukhEeRKSOqMUoRwEslQeEh4uLAlahcdCDGhXFq0GW0vp7OlX7btHDmDdgktqzaPH83DM
	 MmZ5gLCFPIXf749vApH52VirR77zocJ9bYObHeMbrmXrOvi1Kv3CfaJR2LukoiO/Urw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
	b=OWfBWryF1yrpiVuFJeiVfcJ9S341+OsJezfupQvL8M/mIW1HGY3ZK9/XXa4XVUKD/zF3
	 0i2lVD2LoM0l1ndPAv2WjXG8f0Eg8lhaXCvFNKGJHOHkE4mLkELIDSXIbCqip0f4b1akh
	 VsZwQsuWCg8yoK2Nm0Nr2KaGxDJ8r7cVAKp2RMWTJ3BV2bV+zi6YmnTdWW79GWYmPg5gF
	 HyMF76NKg7JJrbTfOWnRyQVzJKaFpo0tDxxUzrtwJSkTuDdWSZ/VxXgTVZikNkMNdNpMj
	 0/NZsrQDiTw6PgWcjns/wJeBruPr5nizScJXjs1Xi3YTKazVMIg5VRiIbQMVivbhNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E3l1oEj3;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3E4606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 11:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E3l1oEj3
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so8778244f8f.1
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 03:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298452; x=1796903252; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=E3l1oEj3EXotPZPzUapmRKSiMmm+SeVQnsSylftgo1i24cQAM9GXlEnHK6j7dK7MDQ
         57ep1aQFmYA5v+vh3Cw0YjlBpxPjzjS+fym4UN8MQcBriTrfAfEULNGCuub+P/XxbsAu
         TZCGRanP7MINXhmxa/ZRqdzZi1wOZO3KhKzEA+/P7CgmCVcYYNfhW09izFeeDqOSCKir
         NYasPZdk9UCnCvPuQWi6cPssU8JV6T8Oghrq60Bnc8nYhrt3SbMk6MWcQ6XvdTk6OUvm
         THcUcuwecTu1nCD0tNdCSdQeFlTFB1R5XfHv6m6p6b3wOzcCzkRnRt0mFsWArSvrhl/H
         fP0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298452; x=1796903252;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=13/DWDNQrGHYqhLmkmfnlN5Tk2NG2j2xjZ5O8TLTE3qkO+LvcwCUbNkBdF5K6DGe1s
         Wk+tNRVetWj0FKQkvVPs+i7/SO3PxL8QztLIM6zQ//MPrCHC84zSTCaXHNx4fdzZeJlL
         wJODxx/fcAdui2BDJiky0EWPLXtjkKhBg+KCwdRX7Y+IHAKKlEkPh0wrNQ9//NC/JyVm
         xhvTtIWEPBD978UtLIphDwKRjlHrNhOgofF1VXpw13uleI5YQcE7n2zP5G09e7eYrlRG
         mtByFgstfgFjBf3+k2kDg+K8h0yUZJQlqg/P/3BrBxUPa2OBwcxCGfwQI3zH/ogdsunB
         NJTA==
X-Forwarded-Encrypted: i=1; AL+hErGsCu9HOhFVRosIHB4c7JaO4uYx1Ne+cQ7X1JowT4Or1IIE3oZAfqa3gljyavjysY7j2b0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HoDgTpPCmPvj4eZHjxzP3yWa/54/Lvk2uzkfmBOitkSPtaqZ9
	CYN8Oy3FF92q9yDOzabf6zNQhMsJL+PSfeXfU+NEeKX7ocRkbxMktF9O3w5JKKYZ4w==
X-Gm-Gg: AZFdTZd4wSdp3Tp5020TfqqSggDveYmPCdS3C5Cg9rdV75MmFa9PzZnMT7155gii5DZ
	VuWTN2BuxrzdJ1W1gy/CRceGARElybDiGmlD2jRv0yetl0Ovuqhf8uGN5GMnlYHPrdb0m5+2zuO
	lMH+L0tmBtmin5ZafA5me4bovDGthSKKpSJzPMs8GfocnxdjR/pZoD5dcMUBz/GYaIFeflPblnW
	h2gEjYY51y3yKvW7qqE1oSvCbSQxWa/xh/eDsBXZ4Qoh8r9uQfC+CnwFRL7Af24S1ZJSWkiWdyS
	veMyp1jyaZQyCMdE/Qm/hqZw4WmwUoQ2uGcammhSyuRJkg0BrNloD4Uapqf7K9jTlEtH6cRu4RH
	UFO4aClPZMjSApaY0q9W0BKqm76yXV1EYNMVk5/+Rp2r6y8VomMkKZmvRSR19Kn5SlBOEQoLzFL
	/SGKOyhwATmlZDoZAG9KjdTdI6P7ivLTcLk0SAUg57uNPhmzOSnFT0SX76OYC8qeLYf1nct2NYR
	oOgPeBRJILo16TGWZQg/eP4AIcxrYeBjbw8DeljxXMu6qSR8T2bBcsm8nPXjCDqWGPa1/vYx2C9
	sfTpcmtrfRgtwByt0eBo+6iWjgXs7PGpkYp2xllMTxNjlZluwNCs2WVEyVOo2M2VNF3qcL4Is/O
	rlNnK+hv51He0cQYfUqQp
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id ffacd0b85a97d-4abb83116bdmr98419775f8f.51.1796298451061;
        Thu, 03 Dec 2026 03:47:31 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm86818520f8f.20.2026.12.03.03.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:47:30 -0800 (PST)
Date: Thu, 3 Dec 2026 11:47:26 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Fuad Tabba <tabba@google.com>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
Message-ID: <axFWzuGkaLuUajj4@google.com>
References: <20261125153911.106793-1-fuad.tabba@linux.dev>
 <20261125153911.106793-2-fuad.tabba@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125153911.106793-2-fuad.tabba@linux.dev>

On Wed, Nov 25, 2026 at 03:38:52PM +0000, Fuad Tabba wrote:
> EL2 allows a protected VM both ptrauth features whatever the system
> supports. An id_aa64isar1 override can leave a system with generic but
> not address auth. EL2 then doesn't trap the guest's key accesses, but
> it doesn't switch the keys either, since the switch is gated on
> ARM64_HAS_ADDRESS_AUTH. The host can read and write the guest's
> APGAKey.
> 
> Only allow the ptrauth features when the system has full ptrauth, as
> the host does.
> 
> Fixes: b56680de9c648 ("KVM: arm64: Initialize trap register values in hyp in pKVM")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_pkvm.h | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_pkvm.h b/arch/arm64/include/asm/kvm_pkvm.h
> index fd042d2b54624..155ac35069245 100644
> --- a/arch/arm64/include/asm/kvm_pkvm.h
> +++ b/arch/arm64/include/asm/kvm_pkvm.h
> @@ -76,11 +76,14 @@ static inline void kvm_pkvm_vcpu_allowed_features(struct kvm *kvm,
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PMU_V3))
>  		set_bit(KVM_ARM_VCPU_PMU_V3, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
> +	/* Without address auth, EL2 doesn't switch the guest's keys. */
> +	if (system_has_full_ptr_auth()) {
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +	}
>  
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_SVE))
>  		set_bit(KVM_ARM_VCPU_SVE, allowed);
> -- 
> 2.47.3
> 

If we mandate both GENERIC and ADDRESS on the host, do we need to also update
vm_has_ptrauth() to

  system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
                                 kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

and pvmid_aa64isar1 to

  MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
  MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),
                                 

-- 
Vincent
