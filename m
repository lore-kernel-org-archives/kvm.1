Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917096;
	b=A6I9YC0l5jq218TbocQTnGM1OHOpkSvCP7VbNqTw5ZqDePHST5Ug3X/9l5dVzHBkL2el
	 g+dfCoiVPW1WinyRHSd0HM0ma2+hw5uAUhJ2mkMOKvkcSaUMelyc+vhKO+mlBO64+6cZg
	 cGjBd6OfGCiB4LkcGEez1O88Uzb26e+Nc++2I/qTOHgSKNyJ3hLYIr4/h78S7IbYYnm6I
	 q0jkndm7zWxkLZgtgUIya1x9l7Wn+XoQdhCZL6j9vo3YnC8FOrXVWTyjATvDwvo8ZruhJ
	 qpiT7XWcKyGPg6/keJsZ9G0CnBiMjoHn/bSHjqFmKQG3wfMVuygCJyrbjs4J4Yi0iQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917096;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ps2EKE9dr6anmWEvbvgLkatjIfKu5MZ98nF6+z/h6ds=;
	b=JqO/FtD2cuchIImkBYFtnqvDOsLq6lS4hS2KgkcagLBMbKqWU2BfWLXYEw9xPtL6i4Wa
	 ENxDEHe4/ctdTQcAuHzLTVRFgerA56lcENVbOWkCXW6+MjTEmWZsToZO5vnlD85jbw4r6
	 51mjq78isdAsSH9swORkqHPO5HTnHFy4ptHfOY3Xgy7lSJtW2JeZiOe3DZpO7u0PWt1/O
	 LNwSw/lkXCQvvuE0flQizrIJtwRPtyNg5G40Celrm2fXy4DsMO25ryWQg4pXvqHmZs+Ij
	 063rtp6FEv2FYt84EtSn16Kb/jz2pwS4soUqAtZTF9YyhcwIyOif5o9eoHiLY9gSlMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOT6UK5d;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83BC606A32E
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 15:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83BC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mOT6UK5d
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lmxu63FWp3XPAHXwXGVodKkeBBNWXr3e8+BiSZ9o540=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796917093; v=1; x=1797521893;
 b=mOT6UK5dxJRfuDyIloNlrDugdkv74T4Yu4sqFrKgLk/2/IBQZw8unLN5jY3l9mgIUD7XRKtD
 OGycxHigO9P3l9Cez3062DD6eXuPF/YWo2pMJD2RVAe9PaGwDglv9zXBBkz6aRAufnr7JygjdEA
 I4sRCi6uBnIsSfPOZf9ls/HI=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f7c14d0d7a1973e8;
	Thu, 10 Dec 2026 15:38:13 +0000
X-Mizu-Trace-ID: f7c14d0d7a1973e8
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso8601e87.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 07:38:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLJlAB64fheIK6s9UfrBMyuD+HOpSct5nAwcuZHkHfjr0LYNWhGhRR7ymPMhtUi4prt+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK+6F0UymbM0o9LS4cCUbK4On9bxpdS9EOcLzAiunxQueUsxCA
	kackGY/Vohat6zETn+lPQhHMJtqE082MWBH9henQO82uYz3zSzbIFMdz3I93EbHxDieKRX+seSx
	L5rU//2UsyM1PjPHUdDzc2Hf/H/WKpWtSvijRhfRa
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr95003e87.29.1796917088767; Thu, 10 Dec 2026
 07:38:08 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-4-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-4-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 15:37:32 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
X-Gm-Features: Aa3M54peUTKjEVvCo3OOdci8NIObjUJo_GVUAUCRWpEjbfRLEKKRhyva5oWVVPk
Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run
 KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jia,

On Mon, 07 Dec 2026 14:28:51 +0000, Jia He <justin.he@arm.com> wrote:
[...]
> 2. Pre-first-run KVM_SET_VCPU_EVENTS: all-zero events do not trigger
>    early init, while SEA injection with NV_frac=0 and RAS hidden masks
>    HCR_EL2.{NV,TEA} RES0, commits the SEA to EL1, and runs the EL1
>    handler on the first KVM_RUN.

With the change suggested for patch 1, could you also add a case that
injects an SEA into a 32-bit EL1 vCPU before its first run?

Maybe you could also add a case that calls KVM_PRE_FAULT_MEMORY with a
signal pending, for the -EINTR path from patch 2? pre_fault() retries on
EINTR today.

Both could come as a follow-up...

As mentioned, I tested this patch with that change, and it passes.

Cheers,
/fuad
