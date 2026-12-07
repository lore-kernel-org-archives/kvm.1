Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653061;
	b=4XiEhP3nlLETXFVW7wvVwO6k9J5bS1giUlC+yFBeLhhPcdaEaZgdfjHyqUizX/wC7gg3
	 tcdqVsdnRH7ya8a71F+zLT8rDB5ST6ZwosDEmOmqByyJxgfv8Uc2whx7HXnojTG/cm77T
	 9xbnTvPdAXpHvVdoQCGH++qHYuM4MFCEuMjjP+MtJGj2LFovMUUywq5v89tN2zaFBfeOs
	 0LjVAy5SZg1pPKE7LT3DlySBfheCvbdteNVfo8UNujTnrFBxDp9/Bhy8ZbXCgR88rm+Wu
	 gxH+MAI0Ed5/wfaGApFXz/e14oDXE67EbE+8dHYLd+IMljqjxUvm4ZSyJ0nLx9WphHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
	b=KNTvlzUkZ6zN7TTlQAuxHXC+s7alMDrXw6i5lINFowx7HiD2yEembj5eJCjWM/OJd+iR
	 yzBa9Uy4crc5x1Hd6tbo0rcUSMhaFf1t9Eu4Nova/xQvWjMACGft/f3DUj1GbpaMWFk8g
	 kyssv5TCABWxnAu6RLWFriS2xwNk22BOgEE30owSwI+1DPpoUoOhobj3XtI4EzGwCr+MO
	 ERpdaKHPiCHQFO2LXEBd2gF5T70wHxFwciesGB6m4oQhfNqNvyOgphuQWm5H/8NtAxU+v
	 EI2Tp1El4wuPSTf057ofSeSWP4G+c7UesxFpggvtc8FWM75e8nYySvFtqdfvfKkr35A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="qNH/r7Ba";
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D354606A321
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D354606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=qNH/r7Ba
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so721058e87.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796653059; x=1797257859; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=qNH/r7Ba+nYifHCcz3wVzxpRV7Dvvuwvw0ALm8XJ2k5j/H1h3tlfTVRDbgu0kOx693
         D3GxACvoeTO/w1N8m+mQlra4jo7T/I/0w5XPh7ReA8k8M7D/UlSLf29qDu9m6J5EfbQx
         wGoUnT0saRKONBbjAvCcGB8EhkfvcyoRutF9WjQTeOA7hMy7el+Zro/GWtB1qKs+kfu7
         cM2y80d4sdg/WBmZh1/NsMGZZteOwIYbkpn/2w379dttjJQ2DVwXdXS6cyCEXnwecIGz
         TOldyxM25L9+dDxz30hiATdxZ6lwLFj+p5PWAmM92ZFU9FelK/obv32eHtNkFfiz+dGC
         gZ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653059; x=1797257859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blhfMUrQBNnknd2F9SndGylvYTCayhkavaXuehRTAi4=;
        b=ctLZBZ+LpUyOZa29M7eTkWQEB0/q/dnKeVWQGqOt86zPDzlheS1fSOzGGx7/pgmZWM
         PyjiPFItJCsY9G6mgBlLud1V7qg6LA9dNDqTdtgakPn6nkbtkGNpmrCi48A5oD0/2KQ/
         U+nlllBUUYXWWlWBRMvAcSuLvhbauc5nmQMX2kiCYwqyFEf/bG9WaxvSRHkaVhPCGreS
         MyaQeq+s7S++EpPY/F25HLwYZugp1ee/mgDigqzO2qrJfSfsUbs5+mv+vYkgYW9a1xyO
         OkMpCzcc9BrZIN++Txz1RXs8HJW08siIqWJNHHX85gagir5snxnSGBL6IoW9JA/TCCbR
         6N6A==
X-Forwarded-Encrypted: i=1; AL+hErEkJWISZ6CJGikjx84th+gpbyGPaSJJs42tAfPPC+8t1J1dUw/VHirRnUa1g69FPAmN5vE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWTsX83LdfUoXosLrqrCzsTC9qFrzBg1kf4a4XvtvaJz6KSl1C
	MKeG+vKgEBTjR1lAgfbQ1kIvYEBZruLrKPTXUT+Sex0vc5+b2dEDuA7a2maDkSrYa7o=
X-Gm-Gg: AZFdTZdWP7bwdKlriKxwLJEdJQ3BjX7yNXBfe4ctx202kC7nVZPI7426/UQDT4TgRo1
	7MKNK7WCpDHWNaMN0F1YjoHRNRgKoRKAEVIgTrlT5lVM1QP46gQT8peYKmMOQxYQPtLSG/F1K6D
	3EQ6TuFc45PPFOr7qNrdI+7SdxYrcORUqnDw7AhqiA4462SN+l/22IGP9UNzSeIUiBcu06LkJYe
	pLtKzzFD0f+mwMhf3Q3gKvJTkPhi4m/YSwAyhfsfT8Z6vcXwckVsqj6sY8v10pE808Y6ZazmOMb
	GVr9bVMXIxE4yV4bB0X+v0jRBkQemZXR7t3sXpyPqrInye1HtV1wtKV3VPpBA5g6JHC5F40/NkY
	zDR6RsdsWq5CZbw0A+KNkJKhSbin9xFg+DZVJ0bU5Z2ab4TZT8d6BFcj3Mj3V3H1P11wdbQfenY
	sVbY8AOUTUngTvFNoyNMJA5l0BDSrl12mdOCOF1Tyt00e3DAs29roUTzMHbm0R23G3y+LfSjDaa
	ZWxJKGWMbvD5u8vkFZgQi9FLJHgoJkPH7Ad5Qna08Y0raZT6QErqUcBC+DtDQ7/nVmehEVcRX85
	RxTeP3vGfariHbrmOR2E/vMm3gbiy70eU3D+
X-Received: by 2002:ac2:4bc4:0:b0:5bf:f39f:cfc1 with SMTP id 2adb3069b0e04-5c386188d30mr2750844e87.31.1796653059255;
        Mon, 07 Dec 2026 06:17:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb97sm37233281fa.35.2026.12.07.06.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:38 -0800 (PST)
Date: Mon, 7 Dec 2026 15:17:33 +0100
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axa9Zw07B2rlh06m@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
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
In-Reply-To: <axAf-XzKgcyP1Fmb@FV6GYCPJ69>

Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>>> >> +  # A layout of an evidence object that one vendor defines, given by the
>>> >> +  # device's family.
>>> >> +  evidence-vendor-format: extension
>>> >
>>> >I find this 'standard' 'vendor' distinction confusing. Is this an
>>> >artifact of the compilation process?
>>> >
>>> >This would be more usable if there was one enum but both this yaml and
>>> >the driver yaml can contribute values to it. If we made an 'extendable
>>> >enum' then the values could be full 64 bit ID numbers with the tree
>>> >coding so that the extension works the same way as a op and record?
>>> >
>>> >Though I'm a bit nervous about what happens if something in a driver
>>> >turns into a standard. It would be nice to be able to make the
>>> >driver's ID promoted to a global ID without changing the ID. That
>>> >sounds like something the generator could learn to do later I guess.
>>> 
>>> I see your point. Bit if we have 64bit enum value what included the
>>> family id, we still have per-family namespace of enum values. Hard to
>>> "promote to global id". We would have to have one range of enum values,
>>> some of which would be driver, some global. How exactly you see this
>>> happening?
>>
>>I would just do the dumb simple thing, if we put something in a driver
>>and realise later it was really global, then have some syntax like
>>
>>  xx:
>>    - new_global = 0x1212342345
>
>Ugh, hate this... Will try to figure something else up.

I was thinking about this:

Say we have extendable enum values, where child adds values prefixed by
it's family prefix. It is a bit confusing to see such in userspace, as
the parent values do not have any prefix. So should we add the family id
prefixes to *all* enum values according to where it is defined?

Also, regarding promotion. How likely is that some vendor-specific thing
(format, etc) is going to get promoted to something "generic"? I would
rather think that instead something new will replace it.

I think that 2 fields, evidence-format and evidence-vendor-format give
to the user very clear distinction about what it reads:
1) evidence-format X -> generic format
2) evidence-vendor-format A -> vendor/provider specific format
In unlikely scenario that vendor format A is going to be promoted to
something generic, X is going to be introduced and both evidence-format
and evidence-vendor-format can be passed alongside each other? That
would maintain backwards compatibility.

I would rather like to avoid oddities like mixed enums and promotion.

Makes sense?

[..]
