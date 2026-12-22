Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968823;
	b=4JoVrZNMvKHFAZpt8Ok8mtSWFKvh11VhqaS7PEha1WcbVu7mlzjUB+Y8SfXpwlHyRltM
	 7IXUZG9ARy4kl/8UCZNnvYYR4t7PddEdaG252Be883YQZHMCTIKKBhlTlQjn1FkxMnuOc
	 Y7M6j7VVqGrt/SLxFNvj+zXn6iAQftzUAtgKKm+SGVETqg/0deyZwx5BFa+00Zq/pppOj
	 Wrhau8Fb37JbBY72oX/7DCn0AIOycnWsYg68goggcHV6eow1bvXZctqfykcqk2zBOuFUg
	 +DBiaaD0Vhoccvg6ew8G2alpvqHtXN842xAAgmpRKnGXa7MPDOe3+f1LF4uV3pjU7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968823;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RV6tfW27Q9QGf9WSercHi6aE8FWR1kjacomoebPDa/I=;
	b=kNxk5Vx1g9xr60GgS3c2MDQLFP1tcPStT1Pxt2QBB6px2l+89TugMFklXcagSnDu2SDz
	 EgjWirflzN8pOF65mWlsivoRa+BEZIq00iiZRZE2HjdmC3JVzMK5LuTcgEOyLMZ5h0suG
	 WvySMAJqe3PxE7UtnVwFhBzQv5vM2QdFeMKDqV9tV47tzz4V3GljSnPrIkp8bhV1iNV/E
	 pLsVYflFEGDpfJoUTvOLNZmDyLFkqag0P902Y2LvCslooEiZSsmxsnLGhAzPdTl8oDOTe
	 exRU4MFgTd5oSSUo3SELMZSN8BNmL70bsEC/uMevLiuQ2SvOSK/YcYSInk/nrD88CNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zytor.com;
	spf=pass smtp.mailfrom=zytor.com;
	dkim=pass header.d=zytor.com header.i=@zytor.com header.a=rsa-sha256 header.s=2026112801 header.b=aQzRjbqt;
	arc=none smtp.remote-ip=198.137.202.136
Received: from mail.zytor.com (terminus.zytor.com [198.137.202.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD1E606A31A;
	Tue, 22 Dec 2026 19:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zytor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zytor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zytor.com header.i=@zytor.com header.a=rsa-sha256 header.s=2026112801 header.b=aQzRjbqt
Received: from [172.27.3.124] ([76.133.66.138])
	(authenticated bits=0)
	by mail.zytor.com (8.18.1/8.17.1) with ESMTPSA id 6BMJkbtF623894
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Tue, 22 Dec 2026 11:46:37 -0800
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.zytor.com 6BMJkbtF623894
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zytor.com;
	s=2026112801; t=1797968798;
	bh=RV6tfW27Q9QGf9WSercHi6aE8FWR1kjacomoebPDa/I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aQzRjbqtWZkuxsMoll9Y9AcLMlRJQCeVKPupgLhL/p2xxY2wIM0OjKMeE9h7UeY1A
	 YpNBwVzsD3n2kPaJuOCNUjUSh8K6MKu0ZSlV6K0p/frjcrrh2P73YE6p5/d5zckoWz
	 CJKHTZZv/HUthj8t5QRBduUMo8eAHjcgkgKeN7ePmkA+0Z3j8Z2tkDatY1Bc/EUZzy
	 0NB4Ozm9SaDq0EgilszQZ5LYEWJ7fmaFce6H8jD3qQlr2nnOXocS0/8HyvBEVLcM+O
	 jq1xCg5FCgkWy2EIxEnrslHHMSTl/bqMAMzxYvcftibPqHJ7O/c9qi7Flvv5ulfoN+
	 wx+9TCz18T2+w==
Message-ID: <e297eaf4-c236-4a5a-8e95-6ca06847c433@zytor.com>
Date: Tue, 22 Dec 2026 11:46:32 -0800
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
Subject: Re: [PATCH v2 2/2] KVM: selftests: Test the sregs round trip with
 CS.L=1 outside long mode
To: UYeol Jo <jouyeol8739@gmail.com>,
        Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: seanjc@google.com, pbonzini@redhat.com, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com,
        bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
        shuah@kernel.org, linux-kselftest@vger.kernel.org,
        amirmohammadeftekhar@gmail.com
References: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
 <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
 <179794520856.3191.6530886464594825187@gmail.com>
Content-Language: en-US, sv-SE
From: "H. Peter Anvin" <hpa@zytor.com>
In-Reply-To: <179794520856.3191.6530886464594825187@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026-12-22 05:13, UYeol Jo wrote:
>>  - nested SVM: L1 runs a 32-bit protected-mode L2 whose CS has L=1;
> 
> I noticed that l1_svm_code() sets CS.L but leaves CS.D clear. With
> EFER.LMA clear, that gives L2 16-bit default operand and address sizes.
> The in al, imm8 probe seems to work either way.
> 
> Is there a specific reason to call out "32-bit" here, or would
> "protected mode outside long mode" be more precise?

It is probably only possible in *16-bit* mode, in fact; since CS.L = CS.D = 1
is a prohibited combination (#GP). Thus, if CS.L = 1, then CS.D = 0 and the
CPU is in 16-bit mode, not 32-bit mode.

	-hpa

