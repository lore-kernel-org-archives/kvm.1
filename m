Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682602;
	b=S2Di3ZzmAZSLurMl6wkzUxZmCgZ1uSSuKKsJCgNmB2iVHLk2MBingBs7Lbp2naYMKU8I
	 hh4MB0iEQohoZ14ILGBt+9xxEtJEzp1FekXNUtYcoa0Ff9xbE/Nz8R0A/1X+n/1dEdZnG
	 5yxGkbsN6k9eMbgohTUDbMbsrkvAi8oM4I3oBMScDjgHtr1Idye8BdcZMfz7xWlBDt1Mo
	 /ljHhtluNyfMAiipSazynMmSJ3WLraDoofrFAPjnykLAS0IZ/zwGsQByGB/Jwe+epD3X6
	 YcVFoOPdA99yLmjcKOZwRnhFEPU4AMgJ7TibR33cEc/b7TOvV9rFNDYRn5Z9h3YVU7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ciQCT2PF0pOmpqkMSuiMzJbt2eQF0PjE9xE6HH4Oz8o=;
	b=CkMQEdr96z1g1yLKdIceriG6SiArM5SY32U6jUKkCc6pGluydD3I5ujtgQNYfY8bUyol
	 Wxc6uYO0+cPi4dTQGf3wpf5kcgEJAifYCYEfxbkqndM4tzBCLx8xJD1GX+2KhKS1M8Vju
	 s+cRIMrVg16rGNDGR5U3dwNELVKzbrxbx74uEKEa4YBOpto6jtYStYeHc9qJl3+INoxlv
	 hgvoqY3oHK7lFoTsyTEG0XMLv4ci5egMF9qLq8X+wISEhMO6djUj82L8gaU4xj/a00pDT
	 aei3uPHwbikLV54i46iLI5jo41FlRUHrFjmt6bjJnAcdD8VB6VNLrOe1peGV4yVpl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nLzQiMGs;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012C7606A686
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012C7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nLzQiMGs
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so5049069a91.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682601; x=1797287401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciQCT2PF0pOmpqkMSuiMzJbt2eQF0PjE9xE6HH4Oz8o=;
        b=nLzQiMGsf29lF0HkXzWpJGAnjPE/aJozBdqYG0lQwG97YtjhASr1MAOi1JpNs3Li/r
         eLm9CdZq6ttPC/9CmxpS/GTuf32ktHJw0Z7Pp13QqNwieCRRQvYBgzLykuxHTxNJdx2n
         /avMiFLhua/F9GMofUyJRlJX99fB9Lhp/YTOonnJXyoQI9rPCVN5waKdBCbPSPipAahN
         RMgEG2ubewGHr4Mwlk4fb0dcFXXdsgbIqNmAzJdKiFU1OWLKB3f9dRb5qVnppUPtoR67
         c06i6Gcj1nre45rDgNwMRMupQFaVMV1HWzdD57nFNHaeVNUQ4EBGVpDXoTSRdMsDnK6a
         iXGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682601; x=1797287401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciQCT2PF0pOmpqkMSuiMzJbt2eQF0PjE9xE6HH4Oz8o=;
        b=SJTgcus7T2h3Lef4R5ZQ0YlnXxbNvfQgS/3QwBqAl1rmGwc07ngBXaI+U99VtrWVuZ
         lIPlqYUg0UX2M0wz4J/GkC9xmNjer5Kx3mfb7aHAgaWhOpqOlxpf/KIY8rbFRJSaIBnN
         tEdwBdJD3kkUpl3Huq366S+71GE61meC2F/JxG2SqA6HX+B6ezfAC6VPnaPHBpAP7mgf
         CCiTUisb/bvV8M8loa4SC4nP+o7kwuJroSZ5J5L12Kv33xCcb1KixdHlr55v4Jnjpdyn
         MprXwqgKtLn4bGBXkCYE+oPemhHn18YMhlUML0TYT/ow7C0wWe5KU5CAfh62pevdKzrN
         6Wsw==
X-Forwarded-Encrypted: i=1; AL+hErHci6o0iLC16tS2vt9SKG2j4c43ZvG2CnZK+03mnMrRzXsfU3jwb7rr2Q/oQVhfidr9Als=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/I68yRhyJGr09eASPNSbL2MTtVXYA0iJvB1ULOSd9R9HznFF6
	xOoXgFVyGwr6sOdGWRfNuxvAk7arybmVFZalthTGxPLnkv66H1/B+DMsw0cz/tn5as1ahtukb8y
	nvZyHlQ==
X-Received: from pja15.prod.google.com ([2002:a17:90b:548f:b0:3b4:13d2:a56b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2790:b0:3b5:aa21:c5e2
 with SMTP id 98e67ed59e1d1-3b5e069fbd4mr11546234a91.49.1796682601153; Mon, 07
 Dec 2026 14:30:01 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:49 -0800
In-Reply-To: <20261114000730.2190544-1-jmattson@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261114000730.2190544-1-jmattson@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668146531.61101.11369649709708293765.b4-ty@b4>
Subject: Re: [PATCH v2] KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state()
 on guest SHSTK
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, 13 Nov 2026 16:07:30 -0800, Jim Mattson wrote:
> svm_copy_vmrun_state() should gate copying s_cet, isst_addr, and ssp on
> guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) (i.e. the feature is advertised
> to the guest), without which the shadow stack MSRs cannot be set. Instead,
> copying is gated on kvm_cpu_cap_has(X86_FEATURE_SHSTK) (i.e. the host
> supports shadow stacks).
> 
> Check guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) instead of
> kvm_cpu_cap_has(X86_FEATURE_SHSTK) in svm_copy_vmrun_state().
> 
> [...]

Applied to kvm-x86 svm, thanks!

[1/1] KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state() on guest SHSTK
      https://github.com/kvm-x86/linux/commit/a7d83ea3ec0c

--
https://github.com/kvm-x86/linux/tree/next
