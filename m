Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808826;
	b=r7Vb58cTa/e+E1azwnlZ9rbsUlwQDUA4/voDOItXDnBPn/PP/RHS6muNePMwFUAK6rhF
	 6Kxzd6FKOxoSOU1+Ayaz1/L1hFUO7miD87gyn9MvrEyXYVdjvFHmmsh4fUdeVi4VCVf/r
	 cNmobIiUaCXtQzexU4WP62I9XBPmHpUMagjATfTX9SLBChkHU4py9lT8NIssdwspqepaK
	 HMm2CHZdU9A//zNTKbKbQoTKmUO9Ylx4wuSDuQi+xjtf/WscTBYIpyd5o/upe4Ddl1RwU
	 MKyfVoYeVjvISBqbLTh+5FjsReY1j+xZ4d7Wo0EMv1yYkDYjmUzAIBLkr56pn+F3p9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
	b=DqA1/zSe+UXmsmRZAhkD73S37DzuceNoIhQoZjoH3fBA6yW7uIyKr4b2OEtCWWk4LLe5
	 iVwQYGPwqnf6b5QvCZ7NkXcbH916Que2tKslgXgC5hBva9puLYQNW6JCdLoThHfrbpbK+
	 Y7qTgMW4zZXenCKCvnaOcMaN3DwrpYcx20cC8BXJjzF9TMzx8i7+0k2z/FUNINzgTPSeq
	 DRLbzbLjOgjO6Fa17nJfr48X7pE4e4LnSuEtdHzb83Dju5TxmXHfn4OonbRlJulJWAHbr
	 Fv0Jhvv5vCy/bKTpsU4oub2swLyzppb92CxCMEwrH6ktYZ8+qC5XwGex9Dit7wcPtVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E64606A330
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E64606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so730392e87.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 01:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796808823; x=1797413623; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=DVU73Z1dfZ1Sa7MaWKrPnZMN63uPgQk03wbkFVvOKI9TE5QAZ0811mPK5ubXatMv0S
         Zuo8C87EebiLJiaJN7GqqPBKaMptfmBD5To180M3S61SLF+PcK8+8C+eyMExC4n2DYGC
         hwkw+uToU3ws/mvNYD0/2Jx70tqNa3JYFinsbsWh5f4IsUQ1GPCp/vmzwP2oNiyO+LGM
         Gn6jwZKmDwdcWStxroB7EQkz1uXZBm6dS1aat5JUjMt9qslHFmQYCdXbj5T28a6Ae2HU
         uHMtgkfL1vSOVGi12JgTVu4ktr6RX/YzSW/7vqqbI2YtwbRisg5Q/i+FUc08zh8dqOd7
         UyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808823; x=1797413623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=vuYSFPh0h12WpJgbvX2+RPD5KK6AwI/g2XvtemA6RvtEBh8wvzmwOIIBSStp7Fi3y6
         O0qXNVQlq1RtPr4gdsSgWEGywpAX12IWMzSVZb9QL8kjDOJrg5+81R8WoZKQ+HQmBipA
         SkUBrh3dpEg9q20kpG2/2weaJvjuAR/dhaA8EPldrZKSRxOoR6iAVlagMleFU6JnJeBb
         qhonZ6/sRM4SaL8EXsDK2FWPk6clXjh2JYV4kJpSesFAqsrSPGLSh+fcJcOPPG8xEwiD
         qMraknBgxbBICqZ9cUdbKDy0GE/LETnEiA4cEBmoS8tU+OLuRe6ehU7aH/SqEQRMVj/Z
         w+wg==
X-Forwarded-Encrypted: i=1; AL+hErF0g4kaeOYINhvdIuIoyPY+ZFl4mnw1MehkrFCKOo+2EX2qjJ65plW5reEs9ZJ/5ssgzs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM7nnBvQ4qd7eXkxv68xRcXX/cu2p5u55YY7mPZI+JVaaB7tVU
	aJz+PcFkw6aSN99Hm0NyZ+xu8mKl3LZ+l9h/W2hSbmUlBh19+U9ZDjYNBlZ7Zz1vBKU=
X-Gm-Gg: AZFdTZfP7UxN0/sYKkMqGvyZ3dtW1PMeRiooXk5oSMpli372a7PxeCLyf9Qye0QALWW
	HsjqTxEjKJDO6nNQcNDeayHDciO0DZs2bVS92x6Jn1r44Gja5oBIcXk4PMxs6pY4w6I2mxXeHpP
	VMIOR4Xm/tMd1VsHKgkOobZdFX75UEAll1fnPuJJ/Auaj7SYiKB5A6jiKBPRrDdjw+ch1nr8G7s
	6zABXUJQh0j5v603pvKP7tzIVCAtba3fhvMCNsxADvM7kPcgbsbsRwHgZBrrREBcH8Ub3Xsqbw+
	qW7t6QusNv3D+RldbL6ZzWi1fQWp3SyMjKhiE7dvdqnocX8I7qtmx/rzQ1UmbK6BfLaOCJLjS2r
	/1WPkJIgrjwc6Y6WnI4i0wBnQjTy6xMI4hmFn849HmouReGhiceb656zg/8s/+34wIRirHYNEDH
	/fmjH6e7oGkCnL1Bj9yz3GfnVBCmzJHEGiwtfzNd+EGEaZ916dQZ8b1uaTUJFzjrYV2D87PyDTW
	xATnF2gEZGkAAiWiO5MVr6U8eYhzGgMHYEn5Yrem+Fqe1aFK0nFVDqfvxaqbtwcUk1pDi9LhIoZ
	3NjggS06ZMvZa4Z5nVR8tJcFStjKJvvrNdWZ7A==
X-Received: by 2002:a05:6512:2528:b0:5c1:4e18:39d7 with SMTP id 2adb3069b0e04-5c3b4bc648emr581619e87.12.1796808823355;
        Wed, 09 Dec 2026 01:33:43 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1d5sm418736e87.84.2026.12.09.01.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:33:42 -0800 (PST)
Date: Wed, 9 Dec 2026 10:33:38 +0100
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
Message-ID: <axkgGDTgQJ40Y-BH@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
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
In-Reply-To: <axkDeGQRmONSOvmj@kernel.org>

Wed, Dec 09, 2026 at 08:30:00AM +0100, jarkko@kernel.org wrote:
>On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
>> >Measurement registers
>> >=====================
>> >
>> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>> >when the current locality is not allowed to extend a register.
>> 
>> Did you think about NV indexes measurements (TPM2_NV_Extend and
>> TPM2_NV_Read)?
>
>I thought about this. Yes, but they are an expensive resource.
>
>Side-effects are numerous such as the loss atomicity for doing quotes,
>evidence bloat and slow as hell roundtrip time ;-)

mr-selection field is used during query by userspace to explicitly
obtain atomic result for selected mr. TPM2 provider could check-refuse
that for NV-index-based mrs.


>
>If they are used, I'd have a some kind safety explanation "why this
>ought to work" somehwere, and write all down.
>
>Br, Jarkko
