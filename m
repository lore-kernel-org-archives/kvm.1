Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244190;
	b=ceGjEZARPCioA4Rj0xcVU6VHwGSitsauCireCOCqcksNBGu2vZD9Di+OutyvwadPUOiM
	 AOHAcY/C49UbJfwaAYoqO8ExVhSfNtd98+OXJfOrwmAOVu2qgJis+sIaXY704G5K53qGA
	 AYn21h6ilxT+ZlbGG73PiV/5s3148wYQ4ZCIv5HPw90RDy3amMc76R4lNt+9bQzHlk/Ki
	 OFMNNKHBEDU+VZHg57suV5r3jcpJRTJrxGN3eKFdEjO5bO9wLKb372niyETE1GQ8pYPxM
	 P6Gr0GPhCiFkL7iY1+OwJGZcJcf7enqtpH/TI2wcBGXtXMEveqXNKuijjpdHax6USsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
	b=YD2bH8L29LP0PVABrZcUsdJnzNfdsBQjSVaY5COmbTZFhhdHC6rQtaKf3cTGfgM9cb9T
	 lq5lPF2eBNPA4d31kXf4r/dv+paYKTZU7PwVU6YlvDvHP942oXACil8ginht+0gRbNUmB
	 lsj5OsuKvr5YykgPl7PsBT0MwNJTf2Ch3XRvV1yxmiqWVgRQmf60Lgoo8SOM+QDWe0Dor
	 QCM1pVsW3oYBbs+q8E3bbB4Ht5ocL0f8TLXi4/hQ5t1/nBy5KAwLTZ7QXHBB2Ld4mitd4
	 mKZ6ECRBQZKkH8po6Fm05Jwv2f+jewFalhmE0X4iJ8x4zJaQpkPbKpQby0DCzFGP5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3DRPuxw;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C1F606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 20:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3DRPuxw
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c4d288b67ccso311577766b.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 12:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244189; x=1796848989; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=G3DRPuxwcZs5tQicy3A2aDyoYNcjCnDYGRA/qSHwIxOH3K1r9OtSUVucQtjX28AG7k
         wLUbVDWBladW/pNHJa8Exd6uaN0nFXqZcdW5NvBc03XW6Htd30KK22Ubg1wBfMCPL/3I
         4FjULyedcaH12eUwjjbMJTOPCxBuYdY10R0Z9xI7h7ML33aYRG0Mg9asMT0d0P/k/LZJ
         xf0YQYquJeO+3uHGw7SbsdEr9su/tR6QuAM3gfwOEtLoAcG9mnOSR6hgsVtgidLptqBl
         gqmvHenPQqZ502MjrGe1mAoDtKtPy6ghOWoxz1BNV40Sv/61rSGpUgp1N4YLbQl97biK
         2jVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244189; x=1796848989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=fjStdZP6qPw8H9/AFFP7NAwJpFUbfu+gsK15O8VqR70WSZy4LWlqzmPSivwhbB6rwm
         wHy62IoWPO7Umb5F0ArOslheuw0jXD6YQqRYx2nTcYs5mFuSjumHqz1mmMYQ1yUeeFUT
         wS2E6Ojpci1yl6DHphBBKYXO0jNH+k4A17cgaCki7HGIHvA6LRkFzFCWLDjbi7VpdxWn
         0vjN+fJHTjxMq5Ks3BnVwSRPYzigWyji7sY4leEZyhxaNYr7CDM4MbkW//LJCEGA1F+L
         +xKFDA9qscNJ7E0FABYKU9Ay5N+gIru2wLjZSq5EFgtZKiwWE8MBY18fenvBgdCBLHnf
         VO1w==
X-Forwarded-Encrypted: i=1; AL+hErFSs6dS3zjxgmaxKqLHXGdFYY1aSJ2VZcz2nSGzH2xmsNogCB7VBu96wKydhM1jwhAeDFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z87MQgsyNURZT81CKHgRUMgDCi/8/BBe5Z0VDcqCCHxRClOrr8t
	RWrd6rk4ahqvYPItadJ49bSRfU4o/6MnFACgHTWGsBs9CTCbrf3flGOz1maRb3ckNvsVQmV7bt+
	uWbHbcVXZQ4E8IuaM6A==
X-Received: from edew5-n2.prod.google.com ([2002:a05:6402:a205:20b0:6b8:785c:1f3e])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1950:b0:6bc:31f7:146a with SMTP id 4fb4d7f45d1cf-6bc31f71491mr5776591a12.26.1796244188486;
 Wed, 02 Dec 2026 12:43:08 -0800 (PST)
Date: Wed, 02 Dec 2026 20:43:07 +0000
In-Reply-To: <2vxz7bhrvrx1.fsf@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com> <2vxz7bhrvrx1.fsf@kernel.org>
Message-ID: <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, skhawaja@google.com, sagis@google.com, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>
>> Pratyush Yadav <pratyush@kernel.org> writes:
> [...]
>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>
>>> That's not number of flags, that the number of bits in the bitmap.
>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>> + nr_optional.
>>
>> I could think three name
>>
>> KHO_SER_FLAGS_SIZE
>> KHO_SER_FLAGS_LEN
>
> This one sounds the best to me.


Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

I will wait for others if there are no objections.

~Tarun
>
>> KHO_SER_FLAGS_WORDS
>>
>> which one is more clearer?
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
