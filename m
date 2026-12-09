Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825229;
	b=3kH4W/yZy+QLVLL1wpyGJQesu4Puplx1/k+nd7K0OuwUHg5bsK1xQr1hAUPDhSpWQx3A
	 d0NyzEVd9tQ9q5K9NK3hFTxf96+HDgPydPZIrvSKG+23DLlRL6Ns/52ArzHH9XpFAzpsT
	 RyMTYKsvA04MM2K9oLzy2QBn0/nBCSvKJj4gYIUUula3KKkSBHvwBxpWFeKrt9gt/B2p/
	 WK+cuuRb2V8WXIpbDlNilpIho2AO3q7wPKbi65u/NeRUf3KgQXJ++YMcINX+nvcZ/4+WD
	 cIrCSbbrFLx2eRwE95D3GvU0rzLWWoOHVyCtHs6l88/AyzfUZJJrjJUvFg92KGvnVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
	b=DndaVZ/z/n0Cv1XdZD1amYLYl/RM2baPY59SP+UuspOOiNty8Y9Wew6sgGCZU8yj4MRE
	 CRCgq7WGo8YojRD4R1SZoDGBOyO7rxeRUq6Y9+LfMliSUH5wWYDo5gd0Co1oIYljNx9V3
	 5BTXGzPh+GYEwuUYgX93Yhr060cSISD1v/r93SZ0+r2ubY2RqB7cVs85gthx6XFILefaH
	 NtmRURHq9VydEsu+IOwZYbERawK0GLniwZY6k7nQyHhzemOxcLOqCrfdyB/tMwqRwAQtK
	 LtluG4IJselOoLhlccuH+mFq+1H/QJ1HqzPd047sMutoqaLzba33/N1iYy3GtHNe0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE54606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE54606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=iYAzy74p
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so7608811fa.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796825226; x=1797430026; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=iYAzy74p9IBY+4wm/5EwvxFVRLWdgfuJG3VsMfWxXuDPfSB3i/uT/ri7gdRJX4+C+J
         rrMOhK7Xtd66cbTs1NMWgVt8mTFpZIuJLJejzDg4YUU/N8rkMJtb/UVlx8/OzucVTHfh
         evbUBw9U0dzwIe06xkxbBCMS/vZQgq5hb84HdsPV8uTT6c9yxQze5M/7pxKpTCXSIjoF
         EcJ0EDzL7LJDIWw8zkRtHJsyQ93THJPbunfJi7mPghk8cEPCWjoghmIx3VDr/yYcrDr4
         arqk3v8SS9MnMy9o8Y8e17NFGp6nEPo5ozKfka5WZdk1pBMvpMfqezDKjB4h0V632i1q
         Y7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825226; x=1797430026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaVAYR9FdzhRpeQ1hQHuGVJshxYfC+RyGffmbdnEfGk=;
        b=qDj/GPvTajBzSPbuvDG3MLfGnEia1Y3DjGL6WRLJBFnHz0osxwCW39bJAoWnOuLiCY
         jgejXybN7/iXIFfE0QpvGDwXGMSXvhw5w50juli5D2YXElIZy6cUVF1+439OBevAVU/W
         FJ6oKVicMmALh01pR1klB+tyjQGwhaQj2cyt8wW1AwzB+ZJFZWkF+hWxUpgLWcEdXxfV
         os7ht0upWlOHq2IaIFROyJzsGcBe2LFRzOSU1bTV/X6F+fVhPbqDaLGY4muAUEmqjjMs
         E2VzWsAKcLmMxdb7JA/72vSQCzmI1YfK3QMODk7DsdhfPJWbKeNCTAQlxgXMzaLho5T/
         t7Sg==
X-Forwarded-Encrypted: i=1; AL+hErEMMQbNbaPgPsbLG8Z24XruyObjg/rbDTnL1jTwvNelJ+Z/Nb9MYXRH6i2onwt3FjVhgBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVyzDGQnaOUclBtqaSRHxaH/PS4jtzdufUra0ZxPNbI+pXCAqA
	uidNn8dB4SYx3hhX384oe87LNCnzVg1Yn+z6GeqX+N/f+AiIzD0EnnDJp/bjCOqopAk=
X-Gm-Gg: AZFdTZeiA4UdAtPfOuwnE0xXKgaOvDdQRVSORoZcZKPyOBe7fKxANCebTEHKTBaj63I
	ZN11PZTjfvQlumwYyKbe0jmkZyqtSXYKkHwmObB65Uo5KqOYGwRB+qe6VCVp5d+SBl7hqUAv5eH
	8Y+UorYFmc6CNbkbU2hWN57FHXKTDTTScQMhKZ/GQ05P0zAu8oh7Ks8EvjDqhVtoWvGs2j9CLaV
	Wq5Rf7lvW5QAsP1q03r86ex41eovoHA7P5ZMYxjCZ7xH3ccaJoHMobbI0fFG5QF6UWxUojAKKc8
	bfst8GRTUEKGorRrxEmaoH+P+vRQ5fZ1WC5KGpUMQkK2DrhsYQqpiPpT4U0V5Y698n3dIdzh0u2
	r8cPwwfo9+fXNYP94eZ5+cYqRZ5xR0PeC+w3D/PVh3MzqxSP/XsUqmXY50M6E6I/31Xpk8hVvPa
	uEYfKclBcpDu7ccw1kc2ndqZgTEfjXke/GqtogVaY4meYkrqYoAoweuYwrQ5qw8cX9ul/xItIzk
	JubXjkQHMB4UJKvYHs618HALO2Hhihsyqm8HlCTuks8NKtR455GMs7xGBb5OvvFZJBOIxa1Elyj
	LJnQwmXThndeCCKjFjq8pfYArPQlb30EdQA=
X-Received: by 2002:a2e:a9a4:0:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3b04980a5c4mr4675041fa.22.1796825225922;
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743980sm4740191fa.4.2026.12.09.06.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:07:05 -0800 (PST)
Date: Wed, 9 Dec 2026 15:07:00 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <axlgcvMTqd0ozw0H@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>
> [ ... 1027 lines skipped ... ] 
>
>> +/**
>> + * ctlv_ext_fill - Delegate an extension-point output record.
>> + * @ctx: operation context
>> + * @request: validated request root
>> + * @record: output record selected by the generated helper
>> + *
>> + * Return: filling callback result, or 0 for an unfilled point.
>> + */
>> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> +		  struct ctlv_cursor *record)
>> +{
>> +	const struct ctlv_schema_tree *tree;
>> +	u32 index;
>> +
>> +	if (WARN_ON_ONCE(!record->tree))
>> +		return -EINVAL;
>> +	tree = record->tree;
>> +
>> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>> +		const struct ctlv_ext_schema *ext_schema = &tree->ext_schemas[index];
>> +		const struct ctlv_cursor *filled_request = request;
>> +		const struct ctlv_ext_fill_schema *fill_schema;
>> +		const struct ctlv_ext_ops *ext_ops;
>> +		struct ctlv_cursor filled;
>> +		int ret;
>> +
>> +		if (ext_schema->node != record->node)
>> +			continue;
>> +		ext_ops = ctlv_ext_ops_find(ctx->ctlv, ext_schema);
>> +		if (!ext_ops || !ext_ops->fill)
>> +			continue;
>> +
>> +		if (request) {
>> +			fill_schema = ctlv_schema_fill(ctx->family, ext_schema->family_id,
>> +						       ext_schema->ext_id);
>> +			if (WARN_ON_ONCE(!fill_schema))
>> +				return -EINVAL;
>> +			filled = *request;
>> +			if (ctlv_message_input_rebind(&filled, &fill_schema->members, 0))
>> +				filled_request = &filled;
>> +			else
>> +				filled_request = NULL;
>> +		}
>> +
>> +		ret = ext_ops->fill(ctx->ctlv, ctx, filled_request, record);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +	return 0;
>> +}
>> +EXPORT_SYMBOL_NS_GPL(ctlv_ext_fill, "CTLV");
>> +
>
>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?
>
>I am using this for the SPDM changes, which extend the common
>evidence-get request with device-session-id fields.
>
>  evidence-get:
>    type: action
>    request:
>    .....
>      # Optional family-specific collection parameters.
>      parameters?: extension evidence-parameters
>    reply:
>      # Optional family-specific evidence result metadata.
>      details?: extension evidence-details
>
>and in ctlv-attestation-spdm.yaml
>
>  evidence-parameters:
>    # Connection or lock device session ID this collection belongs to.
>    device-session-id: uint
>    # Identity slot; captured host evidence requires the selected identity.
>    slot?: uint(..7)
>
>  # Fills the common evidence-details reply extension after bundle delivery.
>  evidence-details:
>    # Connection or lock device session ID of the delivered bundle.
>    device-session-id: uint
>
>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

Ugh, will fix. Thanks!
