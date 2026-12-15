Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366735;
	b=NJVGW3ZCJ598e4cOS9jjUwOMqiX76jHxdVkmewRVDGIcXY9hjRLpshnrvSSuMVSw5aQU
	 tzFarI8c4x8HePM7A1GkX7oFXHH4gbYy5zt6U5HBp2VocXrgdvFBlkeSztd5PEAKXy/v9
	 Quv9XRbZVZwlAlOwcLxPs+cAl6b9OVcqzQ0Mdpud2ZLnvMuxYpqFvd2Z2CdNbEsw69HRF
	 8s3Nouh3l4rtfsUxLWZfDPNHclp8d5GegVL4rDgBTnJkTJEwzZ0Dq/qUbkA5+ntXhEBU/
	 B9YhhW7P60SF8GVoZ2CPpBJy1x0wQhuGGUVtmsHRULY+BxqAJFq45SiTSfFHCbkxxTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
	b=yER1lKGkCeU9fU/ynFK2NOmvK+ZoL/9rJJfPGSSIikJP0+GhvaitWML7hRqHFFnZKcID
	 bFLecmk0oVAtmMKg6eA13XR95LZ9HnsvQHdX3XMZ6ovS6Ra72AEN2dMsA/KdthiiAwBAK
	 lGsMLahEgO2k8zQsFBjfKwsBzCI9ZQA+M/y2k6EEJ1R26czy0i+ovmn7ahyUWQOXv2/9T
	 0Sw6jXoQVge/M7T91wwpnovOlMXulQHgERn4R7u0kfUoOvyIRiv1pe3IAa0fI0hCArxV/
	 M81G31EkPbI655gB0bxMUaZojkQ83zrD110TlzgN0maoU54zh65njGs5pcwBtTOj6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1261606A322
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1261606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so11596195e9.3
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797366733; x=1797971533; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=UsOWxFQSXT0PPAIc7IfgI8OZZsmKvjVwDilO/j6v4fyqnkPVWqMA987FBBvR6YlSMy
         QkQrUmAlQnTtOrYOKn3FdBUUixigmqbABfoNDASoycfwgKaJJWCDsIAJAuZs9Bw8KoXv
         JxnZz/87Ndr9dMEF1IvhRp+gXX5rs7cUDJOjcFoLcbfmltFEiufhPQpJKGw/xdaBcMaN
         pHDf9w7k3hyTEzkdnGA19kb5VLNQWa6Soiwc/SEdf7tN0M/XeZ75lQWOBFGFRRia4OGo
         58QZhSdtUakLOcAPSkxA0zeSRL8glacLTe6hm/ComKif+0lv66K4Ag8xgO/nj0BNhuYr
         OGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366733; x=1797971533;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLiwwRAGeLgou09Ik9+FS62N03xj5RzTnVjSU/8L0iM=;
        b=sNM3xtcsO774kujrfFSIFnbqVqMt1oYzogIqvKMxY19XwftzqPVLko6N5zUJPgJrsP
         oVb4FYAxt+YgpdrgOf4+YZgyd0DPJUWkvwnesLePzWtWSluIJY4lQMAX2zq2sYAuFOmh
         QRGNX3+9XDJUxL4/q0PP9JwUyhpmLCZmpKNdurJI0Jk/1QhvOXo8Eb89IgwrSnTqJhgW
         bTwzXECIQ7/9BBkQQygEBIkEtxubpwQsWv7l04sp11IcwkKKxBbBNxbvYhRBuPZ7DYhB
         sPDFjrFV/EbmSMwlzzWFulFaxosxpMzd4ca49YgwgNQ+kHJGfqA7EEZp4e+yETBHVIFp
         NSKg==
X-Forwarded-Encrypted: i=1; AL+hErHKZHS+AKu6E9O/lEarYLbzwUHqTvsbmpHF8ZM77Mn5hTxsTEElvzfQzOmtobbQojHs5qY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN20hXE5grv661AnkVZy5v+1hKyn7t8GAVmj8W+wrXpP51CE8a
	nMxQ5GWQO4N3hfctAJLhmiCiizTLkSYRbhuwvdXGN/YzlgAioOJAUbENFn/xCWljuLk=
X-Gm-Gg: AZFdTZeidTRqPY6OnrhFIFTXMKdAUCMYb3X2rdRm72QardBdZdjeMJTVBqa0sOe9A3N
	+Z9k1VAJoMQXOX/iMTOiCLTECEY44XFYcFWih4V7LUmrvkIC7JV13uArzqZuGwo9zNPTIEfASqf
	8kTYw3h0IPmTf+xR5xWT8j3ZkP/AUqbulMeth9YFHMYiqKUa5NDEwJnIhIWyQE87ig2mxrgUhBp
	++508NFZwX+TxEUDbMSzdxHo1/g2r4AG0OL2FRPYi9x40j4UvbSAB0dzyjNZCEQ1y7byJQ02yzh
	ND5v522FHlWuyTuZyveUG5ZCGXkdT7scTSIs3a3ir6vKva275yrYqyXXrRQws2WXNOPkHau931p
	BVF07pxQny2rUYTQRCAR+I8cMn/4VRooOWDvE2X8UtpwWdmYSeZ6vC855L6ImK6RWtAau6Dx2nT
	ijXqM4PZ518vK6BYL3np+bequn87yW+vfJs4xQa9b3oMTAg+sPlsSym6miPICC/IOh7S9BHdMFc
	BcwQiB6T07X8TMKUDxQL5qcMFQTblohgQiNgWCDu6aULXcX73m96ZU675n6g0ikXMhcoLkBPXTN
	uktBYk2S541iN+ptK7INDSj+nqGUKfQaFp0wjw==
X-Received: by 2002:a05:600c:64c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bd936c779fmr2633105e9.33.1797366732489;
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Received: from localhost ([208.127.45.13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm65326875e9.5.2026.12.15.12.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:32:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:07 +0100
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
Subject: Re: [PATCH RFC v2 15/15] tools/ctlv: Add ctlvctl
Message-ID: <ayGjYwSoA2gRFEgO@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-16-jiri@resnulli.us>
 <yq5atskt1mjr.fsf@kernel.org>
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
In-Reply-To: <yq5atskt1mjr.fsf@kernel.org>

Fri, Dec 04, 2026 at 09:23:52AM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>
>> From: Jiri Pirko <jiri@nvidia.com>
>>
>> Add a command-line client that discovers and queries any CTLV device,
>> with optional names from a specification directory.
>>
>
> [ ... 182 lines skipped ... ] 
>
>> +In JSON, a blob is ``{"file": "<path>"}``, passed as ``va`` memory. An input
>> +blob holds the file. An output blob is written to the file whole, so give it
>> +the ``"length"`` the operation writes; without one it starts at a byte and
>> +grows to each ``required-length`` the operation fails with, the operation
>> +being retried. An ``inout`` blob is read from the file and written back.
>> +
>
> [ ... 1376 lines skipped ... ] 
>
>> +/* The device does not say how much it wrote, so a file gets the whole blob. */
>> +static int blobs_save(const struct blob_files *blobs)
>> +{
>> +	unsigned int i;
>> +
>> +	for (i = 0; i < blobs->count; i++) {
>> +		const struct blob_file *blob = &blobs->files[i];
>> +		FILE *file;
>> +		int ret = 0;
>> +
>> +		if (blob->node->blob_direction == CTLV_BLOB_DIRECTION_INPUT)
>> +			continue;
>> +		file = fopen(blob->path, "we");
>> +		if (!file)
>> +			ret = -errno;
>> +		else if (fwrite(blob->data, 1, blob->len, file) != blob->len)
>>
>
>Should we limit this write to the length returned by evidence-get? IIUC,
>blob->len is the output buffer capacity, while evidence-get reports the
>actual evidence length in results.length. That can be smaller than
>blob->len

You are right. Whenever the caller gives a longer "length" than the
operation needs, the file ends with bytes that were never written.
ctlvctl can't use results.length for this though. It knows no family,
so it can't tell that this reply field belongs to that blob.

I fixed it in CTLV itself, for v3:

- A TLV of an action's request may carry a new header flag,
  CTLV_HDR_F_WRITABLE, by which the caller lets the kernel write its
  payload. A family declares which of its request fields take the
  flag, integers, bools, enums and flags only, so the message keeps
  its shape, and op-schema-get reports them. The kernel writes only
  once the action succeeded. A failed one leaves the request as it
  was sent.
- The blob descriptor got such a field, "written-length": the bytes
  the op wrote to an output or inout blob, counted from its start,
  and zero for a blob the op did not touch. "length" stays what the
  caller sent. The core fills it from what the family wrote, so it
  works for every family and every blob with no code in the family,
  and op-schema-get says which blobs take it.

ctlvctl asks for it and saves only that many bytes of an output blob.

[..]
