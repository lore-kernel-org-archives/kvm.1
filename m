Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072325;
	b=XVOZZdwd4v/qSTL+v3i+eA3LKAW7FOxlQzGsxGemLdBd7V+aUyzURA6ZgOjvB7ve4NVA
	 Wr2K+M0+mzDcAjtYh8WFSlEsLp7yXqAAmhAM5FXMxzD4hPEcAE9LWF4kN7kcJ3Z95HwEm
	 OM11KyslHpKhbDV6IDyJkCtDAfGn0mVclJJeNJW5Y3eLxhlE1RdOEGJ0lYI+yIi3W1wLz
	 VvlLa6mn4lwfcUzotd055SM7UP9FrYYVDcutLsoRd+zgxnbkT2LgjyUkjzAD5IEFeG2AY
	 BUeWWGXgiAHgaU8OriB0w9DYqMTxebioBZZF+6xh2571FqRgGY9R7enssJhaxjnl+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072325;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:CC:Subject:
	 User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=tMGJZzw0OJkA0Lx8eGJZR4wrt2BgO4sZZtijE046PXM=;
	b=BFDORdO4XLT4rqZ0+jzfE36ZwqeD4yfzIL0Qj4GdUGJhY3qtbxjAjHn8Lg07U+uwiCA1
	 2E3nwaDv9av/o2quHa815Woi0hqMPs0kwC1dNHVTi+bs8GWbdxtllzG9xmcDM7/vPjW99
	 1Zd1g489E6u+xw1snwBtfnwOFG0a+iJEFatBB39f76NH4R3b+XRUIaAcO39/2jeTMOwFD
	 6pvQi0RNmhOOhCGnX3E53gVkI4oDkSqS7I7wYeUmN9q2PGZzcH+BNlVwfDzt/9qgX3Pn9
	 2lF2mx9DVSUqSqbzCMAWUpRbYPzO/cBcfY4wDmrh0XLmGJ7jCOJ2tMGKL72j6hfUBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=desiato.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YIw6JtGN;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A982606A31A;
	Sat, 12 Dec 2026 10:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A982606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=desiato.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YIw6JtGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Message-ID:References:In-Reply-To:Subject:CC:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=tMGJZzw0OJkA0Lx8eGJZR4wrt2BgO4sZZtijE046PXM=; b=YIw6JtGNPo5+ek2KEu9hiyG9KO
	H+O8IYa6pPzIKuXZC4S2bTHSOI9R3WZDodJe69k7TNzQWhr65pMBFZAGx6n34evm+B01zTN3Ys+gF
	djO9Ka6bcqzpdEPkNP3G3+C5mxun+iQJFst2Xt1eX3+R1hALfIuHBuiCUl1abdyiEQraaFFRD+BXr
	F2u2QSKqeH2ZDRWSPXYUplOnt/LN+Lmupa12H+4ve4KSwVneBjcU6MK+EvQ8DiD8LhqlrjDfaA3VX
	kKautrH5ceyzoYP0kK+kFwYfoSoNGPga57R4lkn2hezj0FfVjsgQruKd+c8VMYZ/1VjiLhzCssDZK
	1SYeg15Q==;
Received: from [2001:8b0:10b:5:9bf6:bb8e:70c7:4677] (helo=ehlo.thunderbird.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKbO-00000003OyH-2hxx;
	Sat, 12 Dec 2026 10:45:18 +0000
Date: Sat, 12 Dec 2026 10:45:15 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: Paolo Bonzini <pbonzini@redhat.com>
CC: kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
 xen-devel@lists.xenproject.org, x86@kernel.org,
 Sean Christopherson <seanjc@google.com>, Paul Durrant <paul@xen.org>,
 Vitaly Kuznetsov <vkuznets@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Juergen Gross <jgross@suse.com>,
 Boris Ostrovsky <boris.ostrovsky@oracle.com>,
 Jonathan Cameron <jic23@kernel.org>,
 Sascha Bischoff <Sascha.Bischoff@arm.com>, Marc Zyngier <maz@kernel.org>,
 Joey Gouly <joey.gouly@arm.com>, Jack Allister <jalliste@amazon.com>,
 Dongli Zhang <dongli.zhang@oracle.com>, joe.jin@oracle.com,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v13_10/26=5D_KVM=3A_x86=3A_Re-s?=
 =?US-ASCII?Q?ynchronize_TSC_after_KVM=5FSET=5FTSC=5FKHZ?=
User-Agent: K-9 Mail for Android
In-Reply-To: <20261212101506.1373079-1-pbonzini@redhat.com>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-11-dwmw2@infradead.org> <20261212101506.1373079-1-pbonzini@redhat.com>
Message-ID: <7B7A6917-12E7-45B4-BB89-572D388B9135@infradead.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by desiato.infradead.org. See http://www.infradead.org/rpr.html

On 12 December 2026 10:15:05 GMT, Paolo Bonzini <pbonzini@redhat=2Ecom> wro=
te:
>On Wed, 11 Nov 2026 10:09:06 -0800, David Woodhouse wrote:
>> The arithmetic corners =E2=80=94 a tuple sampled just before a sibling =
opens a
>> newer generation, the wrap-safe matching window, the zero clamp for an
>> unrun vCPU forced onto a younger generation =E2=80=94 are documented wh=
ere
>> they live, in __kvm_synchronize_tsc_at()=2E The virtual_tsc_mult/shift
>> pair is still published non-atomically, exactly as it always was=2E A
>> KVM_GET_CLOCK issued before the resulting masterclock update is
>> serviced still returns the correct time: the masterclock snapshot is
>> self-consistent, and the ns it yields is independent of the guest
>> frequency it encodes=2E
>
>This is 1000% Claudish=2E

There's probably *some* Claudish in there yes, from the rebasing and sashi=
ko feedback=2E Not everything is from 2023=2E And I'm probably a little bli=
nd to it=2E

And honestly, I read some of my original 2023 messages about kvmclock with=
 today's brain and I'm still slightly lost=2E A lot of it is just hard to p=
age back in either way=2E As I said, I'll do another pass on the messages=
=2E

