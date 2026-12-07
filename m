Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681816;
	b=Bhi3aZak208CWKoRsUi34Dw1vc1BX6kWDhOPBIFKKa4eSI4L+czntXeFXET00Ovicak6
	 /EdcjAaLrAIBmMpGEXTJpOSMfikSug8nJvEoAkFqbLnrbSjNs4uOUoN9sP7Eow+YQg2ai
	 eDxmGVChCK1YMcb36PJF0eX/PfG4IHOSBNpqjeceKMoW1/6tdxN0WVCVHSnFvFxmwg4zX
	 g9pUBU7vfshzgB5ZdRBo7qRZrpDNpv47oE+5uVCeWkNKo7F7LPeqgMy5p+fGfiBIgV89e
	 S98RnQ1jvZ4HoSAGBsQMpZt8RhhHGlzoaDag9UXOHB7HyWEC8lHAWw7rqjQ3q4wRAkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ommXUU1ysG7LFkLYofRyhjGSsvnh87LrV/AWcm1L7P8=;
	b=qVbta35jlY8uPa08xX4FNkZDJLhsUDGHXH3k7JS4BHRhpGyld4CmwQXBijaQTPamwfNC
	 CGIaU/Aa7zQTpf5Efnxy+OTNZeFNMGk7Yf5b+onOWye4QIZI70GOo2cAG7ptCovr2UFK/
	 7i2IyPQPcdZWFkHtp/5pPw1Lw8p5mFgOpt0Kj1CIkJ+XE+Aa26Pop4SbiKzY3UD1pDrue
	 JzBCXT51o50pINpXmPF1qoRRf0Ga7UOg03Xi6dN9AT+SipcODH9XP4DdQ7i1G/3Cpvl9v
	 d/jGto00rdvr2UTUFM/GBBWV+z26wCRtENg8wCrgpQhlli0Dj4q4nVw8qzu0fOCPjZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxRbx8r7;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDAF606A338
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDAF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxRbx8r7
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053f95aadso39656515ad.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681815; x=1797286615; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ommXUU1ysG7LFkLYofRyhjGSsvnh87LrV/AWcm1L7P8=;
        b=fxRbx8r7tqgzymjLxJyRn79aUxJmYPfQ0X3tGmIEI6x/uw3fcNDy5I4T29grEUWm9g
         oCZQmPwqGlOjrVd377AGvHuBjbf2GnEyjyLdm06BuHzvBu9DDl/oCDM2YdGqLqK3fZTH
         jQRF4HgnIfIc9Kjmj3Q/04eHhef26Atq08MDHZgk5SCyX1jMBogevxD+bbwDzm/+5nA2
         QC6mB5nOWmqcZdUFDbqug/yxwiKlsLp/ZgIS91PxhXfOGfgTlMofYchRKfNsQHloNq6X
         +7ZLbbfSNwVpeJRdhiA0K8xYMKkHGj3+M2K251/E4o8J/SmyWP9N5biIT674traWh4if
         QVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681815; x=1797286615;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ommXUU1ysG7LFkLYofRyhjGSsvnh87LrV/AWcm1L7P8=;
        b=YwVU9EWbhBcWGl0JsJXrbdRunHVPcKwcoDYFoZVI53wLQgNbD/QSrC0PVXrdnG7Cwa
         mbVZ+lVH2K/KxzHYGiM/KhDFFmpbN9xa8RjHhhaOujRTb5uS/qnr7NPoIh5W2YoIBpV9
         ePZWYCGcw1j6SM42yof6HWEd3rroAuoFR1kZj5KJ2USDGLKu59P+i7gCZDiRWN1VdrY1
         hy0dE5sx52Jz2s02K/QhVnxYr0a7s93t3LFgtLhaG7lvDFKqyuz1/71fLVlMZilRU3U8
         OnH8QvqfXArmIVaehOkD9SZjUUq9yMv3rTOlN0odHgeaFafF8XukwwUNNHsa+Lq1iwXp
         1ktQ==
X-Forwarded-Encrypted: i=1; AL+hErGGmC7cdcrTmdU4d3zGBGoPYx5/ApNwOF6vRxD8PnamI8q6DYtQznXQ1AKc3bQVijfjiY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKaK7EfUvKEqdotu2c/iAEAS+UQdsqGznfRAc7i9FlRCGa0Bvw
	J9driN7rmTsBLcvmPLmlgFsKjMTkQwmi2q+LNdglX1/vdBiTlVk14FWyjfUgI9DS6Q8h0eH8F4W
	v8urgNA==
X-Received: from pllj7.prod.google.com ([2002:a17:902:7587:b0:2ed:5073:70bd])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cece:b0:2ed:379:1592
 with SMTP id d9443c01a7336-2f1ba1a1933mr124129225ad.26.1796681814912; Mon, 07
 Dec 2026 14:16:54 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:22 -0800
In-Reply-To: <20261015201940.1655956-1-sohil.mehta@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261015201940.1655956-1-sohil.mehta@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668142252.60286.15571359851341338255.b4-ty@b4>
Subject: Re: [PATCH v5 0/6] KVM: x86: Add LASS virtualization support
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, x86@kernel.org, 
	Sohil Mehta <sohil.mehta@intel.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H . Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Chang S . Bae" <chang.seok.bae@intel.com>, 
	Kai Huang <kai.huang@intel.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Chao Gao <chao.gao@intel.com>, Yosry Ahmed <yosry@kernel.org>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, David Matlack <dmatlack@google.com>, 
	Bala-Vignesh-Reddy <reddybalavignesh9979@gmail.com>, Kishen Maloor <kishen.maloor@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Farrah Chen <farrah.chen@intel.com>, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Thu, 15 Oct 2026 13:19:34 -0700, Sohil Mehta wrote:
> Linear Address Space Separation (LASS) is a security feature that blocks
> accesses across the user/kernel boundary based on bit 63 of the linear
> address alone, before any page walk is performed. Host support for LASS
> has been merged [1][2]. This series adds the KVM virtualization support.
> 
> Patches
> -------
> I am posting a refreshed version because kvm-x86/next has advanced and some
> patches needed to be rebased. v5 contains only a couple of minor changes.
> Overall, the series is ready for maintainer review (and potential inclusion
> in the next cycle).
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/6] KVM: x86: Add an emulator flag to differentiate branch targets from fetches
      https://github.com/kvm-x86/linux/commit/1baef42d4cfd
[2/6] KVM: x86: Use linear_read_system() to read the TSS I/O bitmap
      https://github.com/kvm-x86/linux/commit/da9607dbb194
[3/6] KVM: x86: Add LASS violation checks during instruction emulation
      https://github.com/kvm-x86/linux/commit/a183dc1b29e0
[4/6] KVM: VMX: Implement LASS violation check
      https://github.com/kvm-x86/linux/commit/dfb113cda3fb
[5/6] KVM: x86: Virtualize LASS and advertise support to userspace
      https://github.com/kvm-x86/linux/commit/ec1d9da39d95
[6/6] KVM: selftests: Extend set_sregs_test to cover LASS
      https://github.com/kvm-x86/linux/commit/90df48ba78b6

--
https://github.com/kvm-x86/linux/tree/next
