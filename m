Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681573;
	b=XCmTRlMAba5TMfjPNECxZM5qSoRbW1LB8omaZmEVjq53JaXsvce0dhIdt26WAPLhqvXU
	 Xw8nffWuCWwn13Rqqg13/aQwiPzvfwmEX7a7P8fHAoNnx6i/2KVEhrMYcRod/YBRJlJF1
	 cGS/uQdXw+KGXykEQLIzMb4b9bu32kbNe4H663Vb7GXthu6JPsGtWNUZHPbQdn1nNzrhp
	 y+RnNz1TA4aYtubsj8HBHGOwfOw52RwON7khJvDERwknnf7eWTbRB81u1wHGobhXNdTXj
	 cUh+OGgqv1tN/oc9Vfp09SJeJIpwQkqUk1MVIQzG6ogi+dfLKDpGcLEshWb1oEzLyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
	b=SMVXhfQlm83kDwkk727q5XqEqs8DiR9V/r7ZO2la+R/KO8SCyWYLFGZoTbfYtKUQZjsz
	 afdGHjFt3SXWR0Iqs7UwNhRs9GJ4+qsvvdZpcybqwiTFtEqaaXkzvR2xdq1lTDkahQwY1
	 RqXOPuaGK6TkT1LwvRHee38ah/wC9wOEcpk7ZphkRhzTQEbdcnURwFD8FVao8rdxFzeK5
	 /d6kkN3SoyDnisNDyZ2SnrhvxodbmB9m8+mSB12uBOJJrrICH/aiuCHjSmcug+Nivq+21
	 1qarswXXHx7xoIm7AG9kD6NX9Dqd/FmAqJCNCQ9yw+RZXLeMZtCCQHp1ck/a49gU8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+xI96qR;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9AB606A682
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+xI96qR
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso302684a91.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681573; x=1797286373; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=D+xI96qR6QrwSDqT4D4tAnLxoRIxqUkRAP73wIHj5qoeO35wd8xohXse1gjTMLT6eW
         zF3G2UnFYZK1uttMkeThmKanFYXLXzW8uBWZ9fBuOWpMZmoJheGfPZa+BWqGKWYMDX01
         U3cLTF6aZZnoFX0FrFPzPWaNdZ2fktTq55E1DH/UlwNzlCzhfnz2OvsPAyORczWEBJh0
         ltWoK5HjtSJzC5SkI7CZbXiMPcJOcDZhpuULkkNplmOFUIxaTUmSKE61ECtI1Q6zAikj
         4dChIoapd4Ei52yHJqc7kCCiU2VvgaV2vmb/gRCQ4x2CO7Lh+GO97l1ZuYwmYE6Kzswv
         U0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681573; x=1797286373;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=Wns0Fu66UUUO2l8JryyJkTsHRArPd22llSKzf3eLuJmDtEvHy/no/sjjqjmbnD6yVY
         0hNu89eVHGJ0O1itLV5TpX9U1t4qYO19Q18MSVPG+G4EgbG7My8h57VHDIlnDl7QgLNO
         8LDruvrhNwMx4C5L1RTb5LrTsaI6x/Riy0BL5GLgxeQMzb6n/PfUlwesoqq71XQ7kZVX
         FVtBYsTHz3M4e2SNl5NS6x0qcs5BqdB3+MwyLxUryec6mEOotLaLB5zPVkCOQq47VGlW
         YHs1FhjvuAlv0U5Tss77xDY6ewOeTMzQs7clsNGv3OTCcD7Ur2ikrcjlcZ8oSHMKBfzb
         3UNA==
X-Gm-Message-State: AB4q+uE2XMCz2rgSAXMED9mFBCIxKFW7m1dQ1hefr1nK/MkhQvJeS1xm
	6j+5qOaby8O3go7os2KY3BghohPlCI0Hn2j6ih2GZPN8qdSh0Yu0N2cv5Nr99kB3xAPFZ+x+K9Z
	smIsJFw==
X-Received: from plbll6.prod.google.com ([2002:a17:903:906:b0:2f3:bd0a:f7e3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3901:b0:3b0:9409:6969
 with SMTP id 98e67ed59e1d1-3b84bd4c8a6mr468375a91.19.1796681572529; Mon, 07
 Dec 2026 14:12:52 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:01 -0800
In-Reply-To: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668116742.58383.3478586518842826851.b4-ty@b4>
Subject: Re: [PATCH v3 0/3] KVM: Bound KVM_PRE_FAULT_MEMORY by the vCPU's
 dirty ring
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Isaku Yamahata <isaku.yamahata@intel.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	Wei-Lin Chang <weilin.chang@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atish.patra@linux.dev>, kvm-riscv@lists.infradead.org, 
	Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 11:34:32 +0000, Fuad Tabba wrote:
> Changes since v2 [1]:
>   - Added patch 2, which warns in api.rst against calling ioctls other
>     than KVM_RUN while an exit is pending. (Sean)
>   - Mentioned riscv as well as arm64 in patch 1's exit_reason
>     paragraph. (Lorenzo)
>   - Collected Lorenzo's Acked-by on patch 3. (thanks!)
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/3] KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
      https://github.com/kvm-x86/linux/commit/7c3f1b0b771c
[2/3] KVM: Warn userspace against ioctls while an exit is pending
      https://github.com/kvm-x86/linux/commit/fc065602da61
[3/3] KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
      https://github.com/kvm-x86/linux/commit/0a4c6ef2d632

--
https://github.com/kvm-x86/linux/tree/next
