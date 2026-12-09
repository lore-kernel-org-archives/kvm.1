Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828104;
	b=Y4zTxFeSB0PlgQBmN0tXUsq7dtf1Agfa0dF4i/fSf9vZt9smtWhj5IGLw4+zZDYAKjQe
	 yk1j9rN9zzbMGuXbbe01oypWZbH8VR7vqZ/vkgJFwtWvq4y3OwknvQJwe9ka3/gQV+mbZ
	 WR72t3av6xplGoifwJNKVKwNvjBFq/dWvhGKfPhUzoW30uG8uqA2vv8wykMboob+Yanhh
	 Pctxq8aL7+8d4tO8hzgW8Zr/i8q3ONFd4uZk5XCtw8nMnUOm5BkhRLiJlji4DcUwhzIvG
	 mR8Sa0s1TCymwdq6hW4fhi+9wHJgIBVQursIGlWJeMYtqSKhusijBDCxrISrwkk/c9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
	b=OjrJD1ygVJadDjZshoBlGqHdSQEMAiBmLqClmQT5f6fNZw6NHoiWKjptlTS2JizqWBRz
	 s/hdki3hHT9UpwWf1cgAZBq6p3tmKm0AeWahSx5Yf5FhU/bR1/PS3ZsSXGebPKaMytXwv
	 Wz6neUh1HzpfmDo8ATrhHaZxDD9eIk7Koc0woiQVdz/Q1WKx1ZICkeQ5FVTnON29isTwe
	 qrqeWonilKYJnAYGKpoxON3RAgXr+0TTld/IFuZwgoAMiPs5gT+MGOjSpSwTcrrZf9UYy
	 DhfvrpvYTmX0Y+ayKzkWGD8qZdg2+aM0L1S4oEU61m7AD712YmIZMfDtG8oRNLWXLww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DA1606A33C
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DA1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso725770e87.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796828102; x=1797432902; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=KvaApi7dcKQFU2XKI9pg6UcboTSayUFtWJ6WC8gfndq7W85mvlauBs6d7Vzk1y4Nun
         jOXfaKmPWTDBWnGyNu/mT/n0pgEdM8APipctQvohi3JEL29q+I1ZvSyBObvhammRkCzi
         81oE6Vu6SQPVCqlk0MvPichxQH7m7NAKGdMtQebND6fmHcZLAGHiCNX8sSPTVTiwJtDl
         d36zy4JRBuk5ClSKgUp92VvQB8xA1X6CjGGi1EtOrlC0PYrXqyQNlHRWsKfNXX7NY+AN
         COJ0lhHYcACrWWE6JvO6+BaZOw8RL4wKGnt7z5pEVK8hWSXg0WfD8fGPf0STw0YD5Scz
         lMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828102; x=1797432902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=icpuo/Efe6zyzqmtv8Ot4MqvAxmPZimFgeXjv8qWFxyq8ToSj9i+UJFR6NplDnhI3E
         +WLV7sfk5+0ttT7K9CEOEGwksEG6LdOSkd2zkO/bWbGqNamUACNeCgNbQuAM7CzlIiRY
         C2iS1HzID8HXJS2kQETrzntbdG+WRtlY97paGeYq1xXI5DeXzTM8wvOBiW0tJUbKRffo
         HOKoTnOw8HX+2rJODmKK3oCurcrxwueXzhNfSSEXxH6Dy5CAWrqrNz7ZzMEgNhf0ZwiY
         v2UDsnOjhNH2TdaP181BNfZ3pV/kNTNVHsU/MzSRERFbDdsqLACiQ55cpFHZaSOLN8GR
         npVQ==
X-Forwarded-Encrypted: i=1; AL+hErGl7/Q6y7QPlxJN0xd5avPpsUUJWuWe6XhV2OoGM6G26vPWbxw/tYgdh44h3jDWwK0Vp9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmCdt2tNOrlGUhOEHfOqshy1DbLtK8ha7cyKa5+URQ/qC2P68X
	WaDaZ1IedUhnkBLLRbPnm7ZPhO0plmr0i+wWTcynzmtdRv7FKE5Ouol75VaXnctmLn0=
X-Gm-Gg: AZFdTZcIqtQzspmy7dsKnQxnOElC6fC1ffUsgZBoX3N+r40LzGx16L9IbGIl8synKDd
	0dhrOJUdbBXUWWAfZzHDqqBz7JD3qK7mEPepBwfLl8V2gCFaYMqLiVT5rkLxM4bczZerwAgGhzB
	dtXKXbontb3AmRMULD7VvleVydwYI7JsA0DvGDGNdTbVTsK2qJi2BY05IJSsadT0GRwWeFdsDdA
	EJBD6IvZXZ4bffgo7ETiUHcF7QaGwv4ug6A1siMFXWBKowmspXbXOkSKEmyubLlZrnl0n8GdY5g
	4gqUV9uc8LVkG/3HKbl7HGZTfWgQl/r8LaoOtzOoYeQjCXEBT/XS3dp/ylTfMEAh+RNcn2HE1Ob
	XHa0GwkZFRcN+Nh+qiAasw8W5ITE+zN/Q2M6YZTPMB9eOC8ltj2Y3Wox9Cx6BUVLeCWHuCxHkVy
	AS1aVhuQJWhCmgR/9FErRih9qwtyTNlwzCHSoIq5+Q7qGeSmxv74Qcz0T35ecsMNmHDqlg0djpu
	I3TqZ0SKTPK7JTZ4v8jln6B72Jw7/kobwWPavyX7OAU6c4tr+ydp6rNVEWqJlBNXr2k9jQNx6qj
	Ab/SSjxJz3IYzpbzjyIqH/SDgjoylr4b42o=
X-Received: by 2002:ac2:4bc9:0:b0:5c3:98d3:242f with SMTP id 2adb3069b0e04-5c3b4bc58eamr798229e87.40.1796828101580;
        Wed, 09 Dec 2026 06:55:01 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm613740e87.29.2026.12.09.06.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 15:54:54 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axlq9OdfXKPDN9LI@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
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
In-Reply-To: <20261209133339.GL139675@nvidia.com>

Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >In all three cases the values are reported in the signed evidence, not
>> >sure the use case of exposing them separately to userspace..
>> 
>> Exactly. What's the reason for exposing them in parallel? If userspace
>> is interestested in them, it can collect the evidence and parse it out,
>> no? Why kernel does need to do this job?
>> 
>> I'm inclining into just don't expose this "personalization" evidence
>> part.
>
>Well, AFAICT the use case of the personalization is to allow the VMM
>to inject configuration into the boot process of the VM.
>
>So, logically we'd want things along the systemd path to inspect the
>value and take different actions. Parsing 3 different incompatible
>token types to extract it is not reasonable. It is why all three
>arches gave a way to retrieve with a direct call.
>
>It should be made easy and uniform so personalization can be useful.
>
>I just don't know if we need a sysfs file or if a ctlv is good enough
>because I can't guess how people even intend to use this in Linux...
>
>But at a minimum there should be a uniform ctlv, I think.

Fair. I looked researched who reads these values today::

- Confidential Containers and Kata put the digest of their "initdata"
  (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
  the agent in the guest compares what it was handed against it.
- Azure does the same with the container policy hash in HOST_DATA.

So on every platform it is one opaque value, 48, 32 or 64 bytes, in
practice a digest of a document the host passes in.

The other two TDX values are different. All three are set by the VMM
at launch, 48 bytes each, but I found no reader in the guest for
MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
ID block fields.

So I would do this:

- device-get of the base family gets

    # What the host set at launch, immutable since.
    personalization?: binary(1..64)

  filled from MRCONFIGID here, HOST_DATA and the RPV in the other
  providers.
- ignore mrowner and mrownerconfig in TDX provider. A verifier has
  them in the quote.

