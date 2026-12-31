Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.91.131.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682782;
	b=zTwK0AsQwCRykb0vHy3PTH/saZgDtaDdVrGQ7oDGXGzkOXS/5VmZueXA3Vw7STwWhcM3
	 wkPgaeUM0/1wR1Y5hpPF7YHWaxLAPScexnQdhBcrNtsJKhuJPruzwNm3yiYSA655jZeDA
	 BDr9JWfXg/ShFh9zeGL19BsoG9p1pr6X+Mu4roubZ0ctsFfwGjBlrtm2wvZt22CdzoJ9W
	 fdn8iPUMsKYwpvArPvlTdWB0n+shiDSvHeEtdCWQicq6qCF7vBz53AszEk687QiobVdnJ
	 IZP4xug1zHYuCNSMAlJ2/0oROSDS8CyV7zhoGz1fypowq2qBqME/Defizvaq9Q3NsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682782;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9fzeukiVavjNVO27wYzhNhMTWvwSCkuVR7jnosBELkU=;
	b=VDXQRGhsW0e3+lcdFJfS6Uxko/+KQ3iRGQVdeprHCV7NJA+xo64p8MYRKcDM3flnWGS6
	 qnBz+e95IcxdAIU4xtxl9b8TDcf/0Bl0z/a6zSA4SSCU3pTcVJnDMFpZ+4MUkdsrymVUV
	 ncWytMrRhXGnsZeDiaeeURlEKCliYnj6utUN1ZrtGWOzIy0tO/kFyBesbDUoGAdgf7bf6
	 8BBh43qo8BmTUZz4Q2TvEoY04GGjQ5lRsZNV6GN3U6DtNy77wawRX1F/id6XjvZOEpdlR
	 xn2KvNFHoYU0/bLRNlMzzsxwN5vpvpS3o4ioGZqe6hfi64fgE9ztqPxUQhVsmnkWWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tls.msk.ru;
	spf=pass smtp.mailfrom=tls.msk.ru;
	dkim=pass header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=daWUmEjf;
	arc=none smtp.remote-ip=195.91.131.166
Received: from gate-dom.corpit.ru (gate-dom.corpit.ru [195.91.131.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DC3606A31F
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 02:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tls.msk.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tls.msk.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=daWUmEjf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
	t=1798682771; bh=9dHmq8dOsJ+Nos21d+Psi1KKAeMbNVseuWRnSH9sMTs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=daWUmEjftECUfJglKoyKXEONit+oQ1U44TU7Z0hsHWGiaqJgodn24iJagAB0gERNA
	 GjXjJl7+UKvjZ9C7T6AkJUEf33QatZHl5xhLKQVY+AbVr4nARZn1Sc/i2NXkBHShhB
	 LaKLRYbNV+Xcc0WG/is75aTWxmKaTcK1s6R9eFfidnFWkdq530kp6vghsg0QwCOS3J
	 +V+mEUcvz9cnv8tlmWl07AxWpQ5oUJmBCz5vNoDue8nK7nsYCz7+lKql5reuULvoeC
	 Xi83K5NckHIxJDcJgiY2/mVzrpls319aWkaiQ5Wf3xWsCq/S+DmRL3HWcGzncQuu55
	 jiacq1E7aYpyg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
	by isrv.corpit.ru (Postfix) with ESMTP id 323FE1F8474;
	Thu, 31 Dec 2026 05:06:11 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
	by tsrv.corpit.ru (Postfix) with ESMTP id 13CD64822E0;
	Thu, 31 Dec 2026 05:06:11 +0300 (MSK)
Message-ID: <aa63b212-e6ee-4f12-917a-8e321fafe068@tls.msk.ru>
Date: Thu, 31 Dec 2026 05:06:10 +0300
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
Subject: Re: [RFC PATCH stable-10.0] hide unsupported CET features
To: koazy <koazy271@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, pbonzini@redhat.com, mtosatti@redhat.com,
 zhao1.liu@intel.com, kvm@vger.kernel.org
References: <179859765290.16416.14577085476427611956@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <179859765290.16416.14577085476427611956@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/30/26 05:27, koazy wrote:
> With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
> (CPUID.7.0:ECX[7]) and XSAVES, but did not enumerate CET_USER.
> CPUID.0xD.1:ECX[11] was clear and CPUID.0xD.11:EAX was zero.
> 
> The proposed fix does not add CET state support. In
> kvm_arch_get_supported_cpuid() it masks off the SHSTK and IBT bits
> for CPUID leaf 7 subleaf 0.
> 
> This deliberately disables guest CET protection (both SHSTK and
> IBT). It avoids new migration state, but still changes guest-visible
> CPU features, which may itself affect migration between hosts or
> versions.
> 
> Verification so far is limited to build and synthetic checks.
> The patched QEMU 10.0.17 builds for x86_64 KVM, all 42 existing
> cases in test-x86-cpuid-compat passed, and a 5,276-vector CPUID
> check confirms that only the SHSTK and IBT bits change.

It feels fine for the stable series.  But I really want a note
from other maintainers about this one.

Thank you!

/mjt

> AI-used-for: code
> Signed-off-by: koazy <koazy271@gmail.com>
> ---
>   target/i386/cpu.h     | 4 ++++
>   target/i386/kvm/kvm.c | 6 ++++++
>   2 files changed, 10 insertions(+)
> 
> diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> index d5484f0..a884ee7 100644
> --- a/target/i386/cpu.h
> +++ b/target/i386/cpu.h
> @@ -887,6 +887,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
>   #define CPUID_7_0_ECX_WAITPKG           (1U << 5)
>   /* Additional AVX-512 Vector Byte Manipulation Instruction */
>   #define CPUID_7_0_ECX_AVX512_VBMI2      (1U << 6)
> +/* CET shadow stack */
> +#define CPUID_7_0_ECX_CET_SHSTK         (1U << 7)
>   /* Galois Field New Instructions */
>   #define CPUID_7_0_ECX_GFNI              (1U << 8)
>   /* Vector AES Instructions */
> @@ -930,6 +932,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
>   #define CPUID_7_0_EDX_TSX_LDTRK         (1U << 16)
>   /* Architectural LBRs */
>   #define CPUID_7_0_EDX_ARCH_LBR          (1U << 19)
> +/* CET indirect branch tracking */
> +#define CPUID_7_0_EDX_CET_IBT           (1U << 20)
>   /* AMX_BF16 instruction */
>   #define CPUID_7_0_EDX_AMX_BF16          (1U << 22)
>   /* AVX512_FP16 instruction */
> diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
> index 3896b12..7ebd9d8 100644
> --- a/target/i386/kvm/kvm.c
> +++ b/target/i386/kvm/kvm.c
> @@ -490,12 +490,18 @@ uint32_t kvm_arch_get_supported_cpuid(KVMState *s, uint32_t function,
>           if (host_tsx_broken()) {
>               ret &= ~(CPUID_7_0_EBX_RTM | CPUID_7_0_EBX_HLE);
>           }
> +    } else if (function == 7 && index == 0 && reg == R_ECX) {
> +        /* QEMU lacks the CET state needed for shadow stacks. */
> +        ret &= ~CPUID_7_0_ECX_CET_SHSTK;
>       } else if (function == 7 && index == 0 && reg == R_EDX) {
>           /* Not new instructions, just an optimization.  */
>           uint32_t edx;
>           host_cpuid(7, 0, &unused, &unused, &unused, &edx);
>           ret |= edx & CPUID_7_0_EDX_FSRM;
>   
> +        /* IBT also requires the CET control registers. */
> +        ret &= ~CPUID_7_0_EDX_CET_IBT;
> +
>           /*
>            * Linux v4.17-v4.20 incorrectly return ARCH_CAPABILITIES on SVM hosts.
>            * We can detect the bug by checking if MSR_IA32_ARCH_CAPABILITIES is

