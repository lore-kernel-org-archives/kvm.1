Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053564;
	b=XDoEphzSVq/R32kGZXVMG9sy2qzDe5fmqNJML8k1i+xPhCTwL6r6C4PyVZTdtBYt08S2
	 MLa04o2e9xDVgq3surilEEcLd7i79HeLecCVfJTVIk7X5Wwel1y4VyzszWtztSiucjgws
	 hZGTNsvwm/TWIDDGjnSzZ2sp38proEuO35iPHSBT0De0G9zEzEXT+PNnCqt7AEOsbpJeZ
	 bcUY9KdvfMRgxclZtDmfBMNbonc4yPNMiO024BgP0QNNrr7aoxgrVLkmq7cS2dbP5l/cf
	 bxBzltotbAM6xXUUJzrs2U97FQcgE3kZI9bx3gVlJ9R/ORluAxVq6s8v/abWCPTpYJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053564;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=7VgqIE0bPXODYmahFNGxF8BZWoSkDx4QbRKdHEE1d6c=;
	b=g1PK/uYgwfRnvTbKjgUTkfMHRymI78bY2zuZwdkI9K2Gg8sdxaBGASpSZFFRMYhfL0vL
	 QZu6l1hz8EtCAPtpW9VyJUTzumURLTD7R8R+gn73on9I/S2Ix1IkAunI4aAhIPEzYt1Yy
	 ig8dLEeEK6GNz7ORV3u6D+nIrAUwRh9CbibrIQPQilXiG+az0fK7NcqnVq1GSAJX6etBF
	 sR8KJAImq0Y7OyHnewqlsVoz9Skq1BRIQ0NGelMeOrfaRELeuY14S+4UZ91EpyNHAg7y4
	 A//n8Zc1OD707Ns/DgeZTkGb4WlNkcxvKDfk/TVia27hufRx2xPLqItrZOiXcwqKgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Be+yLfWp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B143E606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 19:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B143E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Be+yLfWp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798053562;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=7VgqIE0bPXODYmahFNGxF8BZWoSkDx4QbRKdHEE1d6c=;
	b=Be+yLfWpvMHxXAi3W8ivr3tEwegvAJ3hw6wdjQSHcU/cKW9F8np5ND/VNvXUTIiMdEUEkr
	BJbOv/PCiXiK7aLWeoTduLy0krcgk6WFdYIMdik5IwZC/Xb63ijNLdvizVz1HoECUjmwbP
	sEJ8+lMxxq6ssgThhCknKGPy7ul6mh8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-126-ZX9CwduvOACIFpNj_lXDlA-1; Wed,
 23 Dec 2026 19:19:19 +0000
X-MC-Unique: ZX9CwduvOACIFpNj_lXDlA-1
X-Mimecast-MFC-AGG-ID: ZX9CwduvOACIFpNj_lXDlA_1798053557
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 40BF1180034A;
	Wed, 23 Dec 2026 19:19:17 +0000 (UTC)
Received: from [100.90.222.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id ED6B61956088;
	Wed, 23 Dec 2026 19:19:13 +0000 (UTC)
Message-ID: <5d2fe160-6d96-4b01-98a1-257963c93d9c@redhat.com>
Date: Wed, 23 Dec 2026 20:19:12 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: x86: Read YMM registers only after checking that AVX
 is usable
To: Sean Christopherson <seanjc@google.com>,
 Kyungjae Lee <holyting07@gmail.com>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, hpa@zytor.com, kbusch@kernel.org,
 x86@kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223143206.390740-1-holyting07@gmail.com>
 <ayvf8hQYztBIo4Hn@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Content-Language: en-US
Autocrypt: addr=pbonzini@redhat.com; keydata=
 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
In-Reply-To: <ayvf8hQYztBIo4Hn@seanjc-mac.roam.internal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On 12/23/26 15:51, Sean Christopherson wrote:
> On Wed, Dec 23, 2026, Kyungjae Lee wrote:
>> Fetch YMM operands in x86_emulate_insn(), after the CR0, CR4.OSXSAVE and
>> XCR0 checks, instead of in __decode_register_operand().
>>
>> KVM reads YMM registers with VMOVDQA, which takes a #UD if AVX isn't
>> enabled on the host.  The guest can set XCR0.YMM only if the host supports
>> it, i.e. the XCR0 check in x86_emulate_insn() also protects the host, but
>> KVM reads the registers while decoding, before that check.  As a result,
>> decoding a VEX.256 instruction on a host without AVX takes a #UD in the
>> host kernel.  And because kvm_fpu_get() disables softirqs on non-RT
>> kernels, the oops panics the host even with panic_on_oops=0:
>>
>>    Oops: invalid opcode: 0000 [#1] SMP
>>    RIP: 0010:__decode_register_operand+0x2ef/0x350 [kvm]
>>    Kernel panic - not syncing: Fatal exception in interrupt
>>
>> This affects CPUs that don't support AVX, and CPUs where the kernel
>> disables AVX, e.g. with gather_data_sampling=force on a CPU that doesn't
>> have the updated microcode.
>>
>> Follow the approach used for MMX operands, which are also fetched only
>> once it's known to be safe.  XMM operands aren't affected, KVM reads them
>> with MOVDQA.
> 
> Paolo, is this the fix you had in mind?  Or were you envisioning something more
> comprehensive?

Yes, this works for me.  I've applied it to kvm/queue.

Paolo

