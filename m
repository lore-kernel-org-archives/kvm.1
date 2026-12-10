Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891893;
	b=TQUQ3jCYVgmAA+tFuTek1GX6rOm7CPwefg6ynyzfXJBPacMNwMyj9RK0uVLeWwMJZB4C
	 NTAA8pE532S3V3kWN7FLmVf0YzMKo6wii/44LiCkneAoTUZeu7AT2p093dPukr6NtpxQh
	 1ivlWhyF0E689zgDubVFS5t0EQTLem+Gb4BDKOJhv6K05ccErgyRaLwEYYk6KJ1su9Pqe
	 kMvmtxhoQzNZUoiza/aCP8NdP4+Poc79T3LasgZ/YFxDVQ0rCUo7hiL72hHg1RjsBd/zo
	 DtLQbxl0WC7XUMp1hhwX4PuQIUKlxjkyemosCPFkr6jE6sLJoad2mAK++Uo3s6TPuQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
	b=dVzfc/thLaQiIRC77WjR20GecfnP9T7IyNleWH77HiBAgJDNwEB1ct2BENVAbNwdMSaC
	 vapzIJKvgCc0KdRI6H2FTur4V+/Yr1APW3kpTPfVjtXFXNMh2pG+lPpptMIB9A/il1Aax
	 5KvSpQYXHWxvsGDFT8ojgF1H2RY7cEQj1FtddKYRXU+2Yp8JiUARLXkIbucQOAoQ+k25u
	 r9R0/kmpSKnAAEcNwzLL/w7x0kgKq1PPrjinj0T+M0fjRTjFRg8iN5o+E09tL7p279mkr
	 v3UJXQzp0d+VFviRwNtEUEyQgyuDdc7lsKBykPl7+Ymrr6WErqhyNldVefmmr7vlXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=PkMwqcMb;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74687606A323
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 08:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74687606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=PkMwqcMb
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1190825e87.2
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 00:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796891890; x=1797496690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
        b=PkMwqcMbKntgVbFrxPxT+eFRyZKrfWsDChUZReaXWVVqAbTM4wOaQoK3Fe7GXjYwRZ
         ghlXCmP+PxoOrgtTl0YbsQWsaXrW6Rih0NemOU0E0VXWGJ9JdXJj/mawAKZPujP6Y70M
         QP6TYwas5TTxAhfkUgqgOVzaouqQBL1uN6XMNYaamTLtnrIT4zU4cOqqaVvEpRfluNtK
         Vk/paPKiFHDckDFHuNflhiNlqVfR6NevXBc4YAHKUBnTQ5BsVR5Zxktg2aQb4RLBqZiB
         UW0s5gSFpVfXTTj0CF45R/DL37WfTE7D41nsIgjHb0rWRqEj+osUZMOa8b2+CagyF8I6
         ERjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891890; x=1797496690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCeV4RDRgfazysks6R9iOS+I67+++XZHwUV6dDHXezc=;
        b=TXYLZJ+dJ52SuzaNdgTjCNTACCtU31s7m/pyTovla/OTT7l9rcbZuZQ/ph+M7MFUcP
         lvSZpZnxLWKaB6d3beM9/2oCfqAuG4mqdCI+BN/B29jb5cqjTSWMKnv/OuA2Wkxas9Ur
         lGTRjIU5iv861HLVDghi4jOsHjr8Vs4a58jDGcOMYphaoQyRmux9xTisQyXnJgAyK9F5
         hc7s+PYbzM6EPoVBj8TdWjzws/PYXaXTl132KoldBbetaVVgpO2t0U7bX/Pzw0CSzszd
         Vx4CLyEjYmyviG79ypxVo+FqeDo83WyF8D0uagZcX8qDJLwHqotaJ30Zh+d1chbX6sC1
         fY9Q==
X-Forwarded-Encrypted: i=1; AL+hErFAHf204A3a8GfYreQb4xGzpmr2ZwgUyAGZ6UHh1ZYLRM2XlJhfrgwL0RsjCSRUiahYNA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdvCHDXrB1BOt0Rl3E/XRu2QPZTy1cg4keIyaCRUxyJ2aNaRln
	QznVQiuTvTax5hA3GPBWXZ4k3KiF8dh8gS89zwh2yrC0Sj74+WUZJCJYCgAJxRtyT5I=
X-Gm-Gg: AZFdTZdXUDI0HYWMKKEnYCajYf9aiYK4MUt9kgvNNx1q4Rd1SKf1UnUk4jjXgVlzvFD
	1exGG13MknpOA5CJr1506K7ztpwQhtSv9CgliEEVD6d39vHSLoF52JzTuUMtZNdmNLJe9CoDSad
	FiNAtXEEYGMNOyhjyZR2OSf2PQ+Xt9yMVZRag+4S6USdXiXOu30ybhLyJW08ohG+/jdQj4jushB
	xsYgUeb8b6GaSnuUs2QOVkEOTyCybcWc/BYokbWW/sEP0ZWR1NR8lhtqitmbqY+x/jjA13fvJUg
	6H7W0qdGU6tet9kAokInPDe0zcEYHgFLG8FKM/wCJFlIAjqgrV0h2cVcIfblo7YkDTMDzJSkNYu
	skjVcAHpIQurh5i+TAISx3fC/BSYWG3kZBFfxcuxqtzsmU1Bt5NHkxCF55+YgcBPynxYpRdtZO4
	ZCiCpib+hWvBy805WmemdtTvk7vg68eHE7LLoEiuvtuT+WVo8PaFBeoMDSybf8CwmR/M013hyjR
	1fFi2s9Eleb/HhAm6HF5Ds0AWZA/bmKO/qmmzqRo66bgAsVJT4mU/E3jbGfcVMot0bW6dBcfhtK
	9Jl3QEBGq9fKZFYpRxY+SOM6gYOTUum/0ABF4pU=
X-Received: by 2002:a05:6512:3b92:b0:5c3:b41c:dbdc with SMTP id 2adb3069b0e04-5c3b4c322aamr1426685e87.17.1796891890290;
        Thu, 10 Dec 2026 00:38:10 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4596317sm1053320e87.28.2026.12.10.00.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:38:09 -0800 (PST)
Date: Thu, 10 Dec 2026 09:38:05 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, peter.fang@intel.com
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
 <20261209151122.GS139675@nvidia.com>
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
In-Reply-To: <20261209151122.GS139675@nvidia.com>

Wed, Dec 09, 2026 at 04:11:22PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 03:54:54PM +0100, Jiri Pirko wrote:
>> Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>> >On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >> >In all three cases the values are reported in the signed evidence, not
>> >> >sure the use case of exposing them separately to userspace..
>> >> 
>> >> Exactly. What's the reason for exposing them in parallel? If userspace
>> >> is interestested in them, it can collect the evidence and parse it out,
>> >> no? Why kernel does need to do this job?
>> >> 
>> >> I'm inclining into just don't expose this "personalization" evidence
>> >> part.
>> >
>> >Well, AFAICT the use case of the personalization is to allow the VMM
>> >to inject configuration into the boot process of the VM.
>> >
>> >So, logically we'd want things along the systemd path to inspect the
>> >value and take different actions. Parsing 3 different incompatible
>> >token types to extract it is not reasonable. It is why all three
>> >arches gave a way to retrieve with a direct call.
>> >
>> >It should be made easy and uniform so personalization can be useful.
>> >
>> >I just don't know if we need a sysfs file or if a ctlv is good enough
>> >because I can't guess how people even intend to use this in Linux...
>> >
>> >But at a minimum there should be a uniform ctlv, I think.
>> 
>> Fair. I looked researched who reads these values today::
>> 
>> - Confidential Containers and Kata put the digest of their "initdata"
>>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
>>   the agent in the guest compares what it was handed against it.
>> - Azure does the same with the container policy hash in HOST_DATA.
>> 
>> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
>> practice a digest of a document the host passes in.
>> 
>> The other two TDX values are different. All three are set by the VMM
>> at launch, 48 bytes each, but I found no reader in the guest for
>> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
>> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
>> ID block fields.
>
>Yeah, not sure about SNPs other stuff myself..
>
>> So I would do this:
>> 
>> - device-get of the base family gets
>> 
>>     # What the host set at launch, immutable since.
>>     personalization?: binary(1..64)
>> 
>>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
>>   providers.
>
>That seems a reasonable place to start.
>> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
>>   them in the quote.
>
>It looks to me like the two owner IDs are also intended as
>personalization information as well (and nobody used them). Why they
>split them formally is mysterious.
>
>I think Intel should decide here if we concatinate all their values
>into a giant field or we expose owner as say personalization_owner
>with the two concatenated?
>
>Though given there doesn't seem to be use of it already maybe it was
>just an idea that didn't work out and we can ignore it.
>
>We need to document the mappings for some of this stuff so admins can
>figure out how to use it..

Peter, could you please provide feedback?
