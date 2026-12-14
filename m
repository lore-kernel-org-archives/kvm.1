Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241757;
	b=yW25HRbGw2gnm8kvgsxFFn+/0O+ljeX1Nn5S13Wh1sLGVHYINfN+PSc2MVJTKQj6ChCQ
	 WTCJPW3J9CekU1s42u4HZ6/wp8Tn6Z7H1bg0H5g40uSI1a+DIrk/uY4gpzDTsSh+vChoh
	 TfXf2GjpQt3xuFIBpnma7dEHHnlExkl5OM+m89PDCx3ZJWvonnjtJ/lUydPVR/TUtw71x
	 fVsR81Wh00wl/6WcV4md/oaMTkRRG50p7fI3njZfNo7Dn8sMZwkPWDiKN0eze99mb52XH
	 KGj+fF2FX1DvLg0zTr5EI90dshrqhnm0ND/RFJv6E+S/ifRwx4bjhhIKs5UeS5/qRjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241757;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=JFRGa9HAfnr5m0ayuS3rD5fG/KgWso21uzv5t/RVgm8=;
	b=XUbdxLvT6iBMQLUnTj0jXV7xG0KsdKg5nnad9H3MaKJQzmhXH13nnp5QqGOVfpND/pSU
	 gWNDmrGseZOGI8TW7ViQe6q4TnV9Yf8ttg2JbDNoF1htEt/0ZSTVb/MCXuxFxWgrzOaqn
	 ULbawwdZOGuuHLvSQVgnYha1p+fVK2Vi1F5pEdBiiNFHrtbroA9BMC5e1xU1mRoA3fZYz
	 7iyWU6srsDcP/RfaQhuPuVNA2FkaWTNkFubzNYNfdn3D456pee6JtI9KCv2ISuOYANbwb
	 VaKTSjFdkrP5hJzLtOQb0+faSCBUJqRmte4A7e1Bwn36grc63nRsRaBIniThi+EHf7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=osShsV5F;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF42A606A32C
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF42A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=osShsV5F
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KdHLfKLKVJG7435xTSV/ntfNzby2X1pruIt4kFVy4B0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797241754; v=1; x=1797846554;
 b=osShsV5F3OGtHXJ5ajRbUXiXKQdrYEJJU7harCupdw6wTKAEJtxEaLQR4rL8YjOzxZZ3ddNq
 bGebgXh7lom+QFP+v6QRwk0SUbQL3gBkIrjSHeYtVrvlPLE/3AJu7taS/SUM60SNcybBIq+Y2bB
 +WyTPeC4tbfayTpm7GbsFzwY=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 15f67f6c97e9ed6d;
	Mon, 14 Dec 2026 09:49:14 +0000
X-Mizu-Trace-ID: 15f67f6c97e9ed6d
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso9308e87.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:49:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGj79CVcq856QkQlwanFCKy7aqEC6yYJY8+wbLorScT8VWokmYhWIxhqg4ahS7T7nZtmm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA3oBMadKm9KRfFiXV6gRDAsYwmXeFdLduOhTrH7omQJklt+8t
	aiMUAvXgFLjuUIpRRrro9jY7QscUlY9PUzjWQrrinHnIHpPuTbfxPBWQsVSpVFn6+JAN6xWVa28
	47UYAG/BfuqtFnCmfMHo+M01CiievBQvw9azo+aM0
X-Received: by 2002:a05:6512:1389:b0:5c3:8554:def7 with SMTP id
 2adb3069b0e04-5c5133766efmr111750e87.23.1797241749515; Mon, 14 Dec 2026
 01:49:09 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-11-steven.price@arm.com>
 <20261214083757.3352502-1-fuad.tabba@linux.dev> <e3d3b053-9136-43e6-b89b-eb6b4a27af2d@arm.com>
In-Reply-To: <e3d3b053-9136-43e6-b89b-eb6b4a27af2d@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 09:48:33 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwEQX9yoR6Y8-pzxWaab-c+BzsTDFVrFPMt8tAWSfxe2Q@mail.gmail.com>
X-Gm-Features: Aa3M54oRB2ASQ3M2Ilg2_FZdSJOpdBNn50jHLf50EHlWzl9a12GrWBYjgYpJV8o
Message-ID: <CA+EHjTwEQX9yoR6Y8-pzxWaab-c+BzsTDFVrFPMt8tAWSfxe2Q@mail.gmail.com>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of memory
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-coco@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, Oliver Upton <oliver.upton@linux.dev>, 
	James Morse <james.morse@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:41, Suzuki K Poulose <suzuki.poulose@arm.com> wrote:
>
> Hi Fuad
>
> On 14/12/2026 08:37, Fuad Tabba wrote:
> > Hi Steven,
> >
> > On Thu, 10 Dec 2026 11:07:20 +0000, Steven Price <steven.price@arm.com> wrote:
> > [...]
> >> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> > [...]
> >> +static int realm_map_unprotected(struct kvm *kvm,
> >> +                             unsigned long ipa,
> >> +                             kvm_pfn_t pfn,
> >> +                             unsigned long size,
> >> +                             enum kvm_pgtable_prot prot,
> >> +                             struct kvm_mmu_memory_cache *memcache,
> >> +                             phys_addr_t *mapped_top)
> > [...]
> >> +    if (prot & KVM_PGTABLE_PROT_R)
> >> +            flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
> >> +    if (prot & KVM_PGTABLE_PROT_W)
> >> +            flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);
> >
> > RMI_S2AP_DIRECT_READ is BIT(1) and RMI_S2AP_DIRECT_WRITE is BIT(0) in
> > include/linux/arm-smccc-rmi.h, while in S2AP direct encoding 0b01 is
> > read-only and 0b10 is write-only. When prot has KVM_PGTABLE_PROT_R
> > without KVM_PGTABLE_PROT_W (for example on empty_zero_page or a
> > PROT_READ VMA in a writable memslot), realm_map_unprotected() would map
> > that memory write-only. Swap those definitions in arm-smccc-rmi.h.
>
> The flags is an input parameter for the RMM. The RMM builds the
> attributes for the S2 PTE from the flags KVM passes. i.e., flags
> is not directly embedded in the PTE.

I see, thanks. Clearly I need to read up on the RMM :)

Cheers,
/fuad
