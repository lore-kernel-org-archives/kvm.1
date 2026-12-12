Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081553;
	b=Fa4Zi7vCEC40AjEgl5p/TqcwECGEMghRLMMhqI7M0xHVFdp7Cz8jBPMT4RvGwcPHVylD
	 WOvGj3+uJcibP3jvNu6glDwzL+SwUmkx+X5QbW4dyNLV3BP44+5c6G+fEtwbvTgTeXzUU
	 F4z4PZV1yvQLRnJlaakMImJSixDpyQD2VgsmnAd4oPzWKRZbiqtBrnBwBkBJRveAmCANh
	 KMbMO6i95olZ+aH23TF3jKuJ7WxLaNv6hPiIZj4q27as+kJ4C3YitrEwSgmxx5rzmO0ui
	 JhVvWGfuf3AbWTZdIV+dJSl255+bDMNfWy9KAQ1J8hsuW4fqdsf246sVv2msf8DO+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
	b=b2cx+M4mV5g3C/ORQuWmj6DsyKxpjz2EYxZFf0CquAHaKPDTy1OdjScq15VGwV5IGqI0
	 FyjeGJHKCrAqhdL6m93lLjwR0H69H8cX1Ic79fQXgC8hOOB3ni9aY3HiDvAP/W5o4V0HQ
	 mT7rQfWp5Q1bLBSjJumXEYpKmPtcE8dwRrA5U0RA4vTHzJNcF9T8oFFNC7NcIIgBGBUK0
	 RQvFflEUhVoE2x92eXTQS0TxjSBGWucDdX1PB+WRdgT5WpI+wyy+PRGQxvFo9r6Z1S68a
	 pS6GeFhipAzqREGkHr9RYYVQD8HVrp/Ibmw3XlcKoVrb4NsLO9iTS1n+DIIGcrLHUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="s/XVvDvl";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76754606A33A
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 13:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76754606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=s/XVvDvl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so18619595e9.1
        for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 05:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081552; x=1797686352; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=s/XVvDvle4Euam2Y6Lfb1k0JC5csYnomNzW6Kl758e0cnduKrDoTGza3yx4MqIemO+
         DIXcaUD+JB9kRtNgboFeajSCfHDvnLpxOs3x4KK4AeIcxcQ3J8c/m/vJvioBmqR8gEVL
         i8K7DXyFECbH+hhWgOCSU8hPn1YT7Ml/AxaKGACBKbEIqjxSVPhxIQragyu5L4PYkDBF
         aTBgaMPP0rWxE8dEbfLjY0X3nDD1ohpaoVdF9aQUWUs33kmLVSL/j8o88ZxvxVSPxbIZ
         SYZikSOFC//gfqXLgqyRfmb7FN0MfvSvzwRd8BD2OA+/VcXQVcvks0B3TA9pE2LLmkP/
         JSqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081552; x=1797686352;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=HCARx59NdJ5IDRmg00sdZwVOoM0iFJzhWGXAVnNpNnBnL59slUD8JWb8VoQaAUWh8V
         +O+y6KPcEaolnFSyfpqWf+Mq7kQAQd4JooWl5mPToW5xLrAe3ZSlG6KWFTBp0UFt3uzG
         vLC2LIs0j0NxP4UBdSPMx4nkQQEfdcCt/SZQFoRrY2Ef/q8dQXnSC51DaL5r8xbkuM2U
         SXSJUv95+HFcVYvsx7HDsOXhmBtXpdPXdUBidgMoHIspr7QBGgzMB7QqgYVpSp0WSxZ8
         gc4yZhgnuAclnR7HvLmmWTBsv1wBKpZuy2WYOxPmIQiPzqSaStVa9JV0t/3tsChVZBCI
         MiEg==
X-Forwarded-Encrypted: i=1; AL+hErHXtWeSvXqkUl1v+3uq+6d4zy83eN07eE/HsYKJhWo+/rITRRKLzK7Brv6aPRHCHVA7Ak4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UiateQO9si/wnJtNjgnmgXxiZeIgpO6KrBv/tYOEna1pTUp3x
	VbTDabQqw98KIBqhakj0qRA1EHcAbiY6Iz0IfY/aXR3uTpgGdWibQxQTfl9alj4pXok=
X-Gm-Gg: AZFdTZdHb4V6Dizfk+5lS9w7ntxQm4dwlIDFwrU2RuXeVG7sPlN3BaTvfa25RAIS1xr
	VoRNYcvKi19lKekhh4ka3V7mM/pMAtKk0FXQb9lnl+QSQYoPQOlzMC2P3kYGr6zTyFWzuX1yHhz
	VT8yQIDS6A92rnph6oTJ5hjb7daTpfdGnmOR/OOsNGqIzm4HFfxw+8axyjA6C2hKHFzbPBrkGgE
	WT29ul81E7MC5IiYKXp9iUvD/BA9KNKgC5z4D/HFx7vdX4G2LgMMyvK9upo/zWgz0zu7b1xok9O
	1JnaDa4/oi8adk6mowa9bToqXJWFpqBTvLjjKykVodLmNYxIgLOdbd5j0c/+SW0IGBghIgy+NiK
	XWM/sR5dhOmwe4NS5bczxoewV89l270sel8t6jN7kR7lWpdN4YYm8MIztl0RVtP32uDlBODQQmV
	z55q521/NxS4p6XqZBIoAJ0iqCxzntqdyn115M5Qnd2NSvZvKvAwVAndFF4mjcrRCMnJI19RVnP
	MaSTbfyeiRdxnigLumlCAFCkt6/IhMCG3OuwymZyMuRiWBuiGRN21mIkJeGf1rUZxdrTsaeF9jS
	wFjviG+ckgmkZNq19rxV8iYPHcw4aKYBhzxfm9Xj2++IZaeeSQNQ0Ruu5D0L
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bc36817ef5mr23144085e9.2.1797081551507;
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm131046445e9.9.2026.12.12.05.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Date: Sat, 12 Dec 2026 14:19:07 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, 
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, jgg@ziepe.ca, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	dave.jiang@intel.com, nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1JfsaaZlsX4hZv@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
 <axlgcvMTqd0ozw0H@FV6GYCPJ69>
 <axlkg64Cb-F3f8Ow@kernel.org>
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
In-Reply-To: <axlkg64Cb-F3f8Ow@kernel.org>

Wed, Dec 09, 2026 at 03:24:03PM +0100, jarkko@kernel.org wrote:
>On Wed, Dec 09, 2026 at 03:07:00PM +0100, Jiri Pirko wrote:
>> Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>> >Jiri Pirko <jiri@resnulli.us> writes:
>> >
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> >
>> > [ ... 1027 lines skipped ... ] 
>> >
>> >> +/**
>> >> + * ctlv_ext_fill - Delegate an extension-point output record.
>> >> + * @ctx: operation context
>> >> + * @request: validated request root
>> >> + * @record: output record selected by the generated helper
>> >> + *
>> >> + * Return: filling callback result, or 0 for an unfilled point.
>> >> + */
>> >> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> >> +		  struct ctlv_cursor *record)
>> >> +{
>> >> +	const struct ctlv_schema_tree *tree;
>> >> +	u32 index;
>
>nit: just bothered why this is not just "unsigned int", or "int"?

True, will change this.


>
>
>> >> +
>> >> +	if (WARN_ON_ONCE(!record->tree))
>> >> +		return -EINVAL;
>> >> +	tree = record->tree;
>> >> +
>> >> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>
>Also, giving a proper name for index looks weird but cannot complain
>about it ;-)

Okay, will change.

[..]
