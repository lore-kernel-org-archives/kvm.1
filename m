Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080777;
	b=2G30/h4OlDpsld7ct4NeS3LcozJTTEKSvghV5wlYKrp3Qbwbl7NIWd6mbStyy/Y5d2WC
	 BMW0Ltc7B5tlNI8/Xq4KOhOaOBUJc7ZuMHmo0FEJrvqeaR9148wZ9lLEkMlVZUf4iDKsK
	 bugUlwtuoel1J/kzB9mANJFzGY/WGlzPaGwQd0yC2iuZOWG5moq7h4+6JwRaAb5WrFebA
	 l8fGFLpyEyM4+hukhM3abQzeDyiWRl6p5PQg6de6L1BT8/7tBUhgglVUfYALmpPyVsJjf
	 IMQD8PXBp6CRcmFnqJhmgAkMVr4WdapTU7nEfN4JmmTcGY1qtImEWR5NAOEuJRutxmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080777;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:CC:
	 Subject:User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jcEuqr9h2jAwtPPcsQW0kcFxdOsXvhAqrYoxjOO8mBI=;
	b=tPEoJIV1Mx9BI4eNPoHthFRK5Wsmxfsv6MrvvjFgDqIRh18DQ3tWgKCXguQWvydDcny+
	 gR8Pt1HcVtzmHbpTABGngWBFKjsIY6c+dN1OWeT0VaLK/d8ynN8zPT22rYxxNAGS79ymT
	 SNx8pMKxhu1yrVE5kVPlyErc0NRt9OFcr1enr6hhFYumGPPBI5Y30J9OMfCRnWTScsJLl
	 Ue3Jsbw8sps6Df8qNmutoJTU1rSMqaxn5A57ZeFmQlZOJoXcY1ID0sOqQc6QvlVasOfey
	 I+RTnceOM7EQuYcZV4taKjuDujkZTTFMoIQbMZm5qqEJ/nEX+Q2aGUP8mYYZa6Hkp/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zytor.com;
	spf=pass smtp.mailfrom=zytor.com;
	dkim=pass header.d=zytor.com header.i=@zytor.com header.a=rsa-sha256 header.s=2026112801 header.b=TtEQT+Rs;
	arc=none smtp.remote-ip=198.137.202.136
Received: from mail.zytor.com (terminus.zytor.com [198.137.202.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A1B606A31A;
	Mon, 30 Nov 2026 23:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zytor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zytor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zytor.com header.i=@zytor.com header.a=rsa-sha256 header.s=2026112801 header.b=TtEQT+Rs
Received: from ehlo.thunderbird.net (c-76-133-66-138.hsd1.ca.comcast.net [76.133.66.138])
	(authenticated bits=0)
	by mail.zytor.com (8.18.1/8.17.1) with ESMTPSA id 6AUNIkgC2787979
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Mon, 30 Nov 2026 15:18:47 -0800
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.zytor.com 6AUNIkgC2787979
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zytor.com;
	s=2026112801; t=1796080728;
	bh=jcEuqr9h2jAwtPPcsQW0kcFxdOsXvhAqrYoxjOO8mBI=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:From;
	b=TtEQT+Rshm2EofktirCGL2VDcEK47tbAFbnqcMUHx6C51E+RNiLvDdaSWaXNMTQMS
	 wc3Mc5Qb/CTQtXjDS7CBRiKFKnEAl/DBq74/N94+bC/IwG8Etr5VeqbEkvvwMXN9mu
	 ibjb9sVjnunrQuSLrGgXzmncJQz/8IflSLPRh4xljJ25Rd1WFalqQZDoRVunMHHR7q
	 L82bhPb7KUhcepq4SHTpnVqE8PGBXdtsp6EIPATtzR0/Gf7Ilf1ps9fHweq1UnBu2o
	 FlZvlhbeuReyZuENA+dF8Z2LpkUu4e/3MMWtZOlqmnsnhOUZ8ItN4vcLFesLQwhUPd
	 lVMIyohiPYX9g==
Date: Mon, 30 Nov 2026 15:18:40 -0800
From: "H. Peter Anvin" <hpa@zytor.com>
To: Dave Hansen <dave.hansen@intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Borislav Petkov <bp@alien8.de>
CC: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        x86@kernel.org, Xin Li <xin@zytor.com>,
        Andy Lutomirski <luto@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>,
        Binbin Wu <binbin.wu@linux.intel.com>,
        Tom Lendacky <thomas.lendacky@amd.com>,
        "Chang S . Bae" <chang.seok.bae@intel.com>,
        Chao Gao <chao.gao@intel.com>, Sean Christopherson <seanjc@google.com>,
        Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_x86/fred=3A_Consolidat?=
 =?US-ASCII?Q?e_the_FRED_stack_pointer_assignments?=
User-Agent: K-9 Mail for Android
In-Reply-To: <8525439b-5b3e-4eed-a09f-f387d8377013@intel.com>
References: <20261124200659.471685-1-sohil.mehta@intel.com> <8525439b-5b3e-4eed-a09f-f387d8377013@intel.com>
Message-ID: <6F472667-8E3B-4CA7-BC38-27C55B8354AA@zytor.com>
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

On November 30, 2026 2:43:40 PM PST, Dave Hansen <dave=2Ehansen@intel=2Ecom=
> wrote:
>On 11/24/26 12:06, Sohil Mehta wrote:
>> +static unsigned long this_cpu_fred_sp(u32 msr)
>> +{
>
>I don't super like where this is going=2E
>
>The previous code kinda showed in one place how the FRED stack levels
>map to the exception stacks:
>
>>  	/* The FRED equivalents to IST stacks=2E=2E=2E */
>> -	wrmsrq(MSR_IA32_FRED_RSP1, __this_cpu_ist_top_va(ESTACK_DB));
>> -	wrmsrq(MSR_IA32_FRED_RSP2, __this_cpu_ist_top_va(ESTACK_NMI));
>> -	wrmsrq(MSR_IA32_FRED_RSP3, __this_cpu_ist_top_va(ESTACK_DF));
>
>But the new abstraction hides it completely:
>
>> +	wrmsrq(MSR_IA32_FRED_RSP1, this_cpu_fred_sp(MSR_IA32_FRED_RSP1));
>> +	wrmsrq(MSR_IA32_FRED_RSP2, this_cpu_fred_sp(MSR_IA32_FRED_RSP2));
>> +	wrmsrq(MSR_IA32_FRED_RSP3, this_cpu_fred_sp(MSR_IA32_FRED_RSP3));
>>  }
>
>It also says MSR_IA32_FRED_RSPX in a redundant way=2E
>
>Can this be done without the redundancy? Could it also be done with a
>build warning instead of a runtime one? I'd honestly be OK with this
>thing going in a header even=2E It's *tiny*=2E
>
>BTW, does the KVM code need the MSR value or does it also need to do a
>wrmsr()?

It *is* doing a wrmsr? The point is that it doesn't need to do a rdmsr=2E
