Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649383;
	b=DL54PQzSurCTsl5KXG71cBVK6ZuiS6fa7I15yPn1mjwW9KQWUwI6Bt2sFYSalXjG/0Qf
	 k0njO8ptCEcXNHdOVaYTVic2tV2gWGm1/gjXCf+1IL9erkYHxKq0Mz2eV2o0vCghab/Q/
	 pJAQA/U9Rl6vCNBR31hs4FHZxyZ/tLVn1l6HqqBwh+ldBPfuS8YxvwLEbagDoq13yWNhB
	 KF+aVbPm04f0nq0ZRN99r6V8srhkegolxB6kIas7FOkSVg740hqpzhQ2jbs7icTprTN4w
	 yOudhGUYxBsXqbm9sc83RoMZYRWSoRjXKcxZzLg93xg3I+vxbYUKoBkP9rz1S8d9d/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
	b=kQ/epGzoxZ8BGKRDNy/8u1ZJojGiSCb+BpneR9WzUaBW3/JCChp2iuDhOvpuLsAld2Og
	 D395ZyFLwIWYRNoYmEJ12+zw/moMkvUFvMSPPxKG68R9yhPMC9Dsk7lJS4m2UjpTsUPL4
	 lT84VLE9xaG4fZZOF9kJ0nxI7SRNavuejF13S/Dib3/a/sIqln6BA+fp4wifaLyqe/fzO
	 LW/qtuT0lNCAX7VF06CDE/lF4AMmJla8giRLZ1RaXtDbTJCBSQk5TFfX6EuOGz/yS5jh8
	 h0o/v0gNn63WfqXL5gRJTmlKDXouzecwF9C5A2L2tbUOuFSiR2Ab6ncPUkbPUPqY7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=hh3gQk4j;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6FD606A324
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 13:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6FD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=hh3gQk4j
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso440107e87.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 05:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796649376; x=1797254176; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=hh3gQk4j4uhlCWdjsEyn+ws5HQSz29roGMgvrQ26JGZHJivInpT/lulAUuFXvxF9n8
         VHXRrWp4q/Z+S6UiCaM3d0w2QS2bsK4dpAyL7U6O3KAiyVpVUTuG/HfTiP0w08nzPfv1
         Js39E6hyEgcGL3ZastPBw02QzQddxe+0pwOggHRHza5ocQUtu6q8uwc24WfvAe+pm8m+
         5Zt0yXahM4U878hR8aONA4tBqpPknk16OZelAz8I2Rna+6mQ/YIASAomGMPp/pJXg+t7
         /R/LU7/A3QWdaCu2SuMrCIRaxWyvCXb5d8umnZkZnfRu09g4zyP7N9df7GDr761X7Jy7
         EzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649376; x=1797254176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=0th9/AHs84DwrKH6m4HuH2VFHHAeR0UBomuCfr8u0pI3So01OTiJLI83r23CqzNJQv
         3hkT2T+7weokTe1dUBHJ7kJKnjzEQ0kdp8V1NpX97vcBmgLQ4NvMTlba3vA0XlP/zrhD
         m5WetXKFukGP7Su6p1zUXWqPUNFG+YmLzTC+Go9kxk/dUuwNpu47GkrZZb1vZKJeze6Y
         7UmEqsxNGGQS5e/OenzDBxH0HzdBAyR/tppdTgXbN33W/Mdijj6kZQSHT2tMBEGOKq4g
         DJoqswucTsUxHcEstwGaJgHU0ju0ueeWavB+XVoR78Kp5g11DLugnD0lYI/V0LlCq3Dc
         Omzw==
X-Forwarded-Encrypted: i=1; AL+hErFboxscO78dUgdu8eNo0IvUr00H891PcyON0KZRFX657lZtqr1iu6Fjmr9L1Te3iPD2PBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy3o3CGYs1gFV5kvT4pCXzjmCz9+o9Hh0cniFz1gSVTfKbgIEi
	ra4VjiUmY9TgchfrqPXvw1srPRIfomjMOP/2oBIF2brs40DfRZzSQ2ASnywcoJzJto0=
X-Gm-Gg: AZFdTZdK2hQ1L6McfiPQ0vlA3pad5vekVNSpscBAWxO/eGSKrWzhxQn7C9V9icLz37r
	F1gz9HPqSNExuHRiotO7MvVgo/CZkBM69LBE9T4s9vhfR/70A9pQ4TWQG1laYX+uZL/MR2HhUgI
	cs3/FcwM+ky/1mScoKVDOxupmADZnCOnF9yq6ZKNDEVx8lZWwG0ArqBh7yjXe5oRknO/0+9wcAu
	Ql/4f5+QUlZfsOHOqU0g4gjsM7okXZAZo6wF7JJlNY5bhHH1wpHF8GeCzV0I5QkLS5niYg7JOqA
	LABE/WXxtXGQGarHn1Rq7NC0c0jlA0IpmGeEncRV9BGknVgyV/nAW7c4HIjUvJP3CXqisGsRW/4
	m1lU1AAvsMv+Hd09pddiy11W/lJgPWuiV9PeDxCRQn17AboSErRLwMwSKSass6yMhq3My9FrH8H
	1/OH45e5dPwr95T/0yiWibe6sb2WaLBWOWSs0N0xMfCX4ICthLTFxs8XUJQZrZ7QS/y9x6Fv2mM
	8+G6mXkaXLa8E4e/R6PzpyRyGlHA/fE4mU17baQBebZMRidYc0LxHB+jG/9YkmSshQBoPowNOGi
	ppESey0/WHd6hrbvMOHwVLiQpgiuyksbWXFW
X-Received: by 2002:a05:6512:1243:b0:5c3:2502:b4e0 with SMTP id 2adb3069b0e04-5c3861d729amr2566458e87.59.1796649375851;
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1655905e87.77.2026.12.07.05.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Date: Mon, 7 Dec 2026 14:16:09 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axat0UH0kEm5JNpL@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> Linux has several attestation interfaces, each tied to one technology.
>> Extending a measurement takes device-specific flows for TPM, CCA, TDX
>> and SEV, none of them discoverable, and requesting a signed quote takes
>> another set, SPDM included. A new root of trust has no logical home
>> short of squeezing it into tsm_report and tsm_mr: tsm_report covers
>> reports alone, the MRs went to tsm_mr, and SPDM fits neither.
>
>Here's my initial thoughts on TPM2. I considered this additionally from
>SGX perspective too but that hits the wall: the trust boundary i.e.,
>kernel TCB is untrusted in the enclave threat model.
>
>This one possible breakdown for ctlv-attestation-tpm2.
>
>Protocol
>========
>
>/dev/attestation/* should be auth and policy session free and statelss
>meaning operations such as TPM2_Quote, TPM2_ReadPublic, TPM2_PCR_Extend
>but not operations such as TPM2_Create, TPM2_EvictControl an
>TPM2_ActivateCrendetial.

Agreed, that is what I had in mind for TPM2 as well.

>
>Signing
>=======
>
>TPM2 has no implicit quote key and EKs cannot sign (they can only bless
>AKs).
>
>Using pre-provisioned empty-auth persistent siging keys (i.e., AK/IAK's
>blessed by an EK) is what I see as the only possible option.
>
>Evidence 
>========
>
>Initial right of the bat specs:
>
>- signed: TPM2_Quote over active PCRs/banks, and bound to its signing
>  key object.
>- auxiliary: signing key TPM2B_PUBLIC.
>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').
>- cert-chain: EK X.509 certs from TCG NV indices.
>
>E.g., in this laptop:
>
>	$ tpm2sh memory
>	HANDLE     CLASS      DETAILS
>	01c00002   nv-index   rsa-2048:sha256
>	01c0000a   nv-index   ecc-nist-p256:sha256
>
>	$ tpm2sh memory 01c0000a | openssl x509 -text -noout | head
>	Certificate:
>	    Data:
>		Version: 3 (0x2)
>		Serial Number: 1298017026 (0x4d5e2b02)
>		Signature Algorithm: ecdsa-with-SHA256
>		Issuer: C=DE, O=Infineon Technologies AG, OU=OPTIGA(TM), CN=Infineon OPTIGA(TM) TPM 2.0 ECC CA 042
>		Validity
>		    Not Before: Sep 16 22:18:38 2020 GMT
>		    Not After : Sep 16 22:18:38 2035 GMT
>		Subject:
>
>The drawback: while I think certs at NV indexes are common, they are not
>unconditionally there. However where I've seen them being loss, is
>mostly gaming desktop PCs, and I see this like a data center feature for
>the most part. So would not think this as a show stopper either.
>
>Measurement registers
>=====================
>
>Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>when the current locality is not allowed to extend a register.

Did you think about NV indexes measurements (TPM2_NV_Extend and
TPM2_NV_Read)?


>
>Open questions
>==============
>
>device-get assumes the list of evidence objects is fixed for the
>lifetime of the device, whereas user space may make an attestation key
>persistent with TPM2_EvictControl after boot.
>
>Should a provider be able to update its evidence objects dynamically?

Yeah, this is changed in my working tree now. RFCv3 will have this
dynamic.
