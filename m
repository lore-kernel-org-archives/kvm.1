Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456227;
	b=wT+0/ip6B9QXLuJBR4/Iht/oU9UvxVmy1MtL0GrSjmuwL3/sZ/D/H93jmcHnE6WqSWM3
	 Itdz4nww8vsIyYJ36ZsgH6UThRiTbVhrNtvXrSsye4PSjKL/L7qxPdrJqK9EZLZ9VU43r
	 JfTGf/51xkg7N6j7NIxVMNyMBIt/mUgk0DEKfCfprFBtFVL4v8xUg164tt2vBX4Io5sWb
	 QIE1780ljzXUbW+riQ/o/GFlGLWoeAEMCEbo0ulpUrFimByIw8UfDXUHHHkT8vZHjE3K2
	 O3i2XlrIdVZUo22UHewmDr0llo3xPkjyuT5uAV/LyBf6MecDvb0oyEDPJtKxuhX2Snw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lHlOH5xkIWBg/zW0pEhNJeykGrr1jGFtML6VlaLrKWI=;
	b=fxe8IO4FkXvtuZkXp5Q3KlK3klDDjH92ABEdm2wM2CnnnlQz3hUVk6D1wnqOL7GnLKFc
	 agAUPFydcuFIbvOS8qB8tFh7IWwSQpfA6IS/vC8z1a/UVeqtP4LKo6hJb6AoVc6U4wmzw
	 cm5PGFO3j+GbDDcs1Ky19UgaE7sD6P7KZYyJ1AsElLhSf75FBJUqEeEgAFi5JAzEqSsFW
	 +peZEijVxBW/mQzobyXa2GiPDEMEyO1VcEO8L/gZhdOX7PfqtWDAeBahtsxghig9CgvDs
	 t96G2oGrD/BcXa4MthaEiuFu//Ox/3uNaoa33G7nqrzr8GvG1ZKylB7m1vkBgx9pIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hF1bf75v;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0F5606A321
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 21:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0F5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hF1bf75v
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so330005ad.2
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 13:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797456226; x=1798061026; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHlOH5xkIWBg/zW0pEhNJeykGrr1jGFtML6VlaLrKWI=;
        b=hF1bf75v38GvJ3ehzSOSnszY/+0lFqKI5ZVn0TIKY6SEfh4maK5gDSRz09b+RSeORU
         9s7ySaHWiiI1oy7M5Z3Y5fk2snaOVdYWfsMf36sd15EivWSN/Oo9wqJYIuRmiKyPHrWT
         8nnHv3b/J6Npq72AN3Nr8BsM2ZzaIxb1bgR4ezA0w4ZNBtbCjaWUzxiSnFFnoqwB1Y+e
         hEu2uvoCYUbL0OYA2Il3WDhMSeF5q7CGOA1ETLheWT4oqVXzBWTovz3VJtJjopzdRNxC
         hxWRe5b7+kWq5NfKFffriPqCWpaW12f6CDRENBZaKNZOgrtXMLi/DzKKzU8g8gpXC6Qd
         ev7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456226; x=1798061026;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHlOH5xkIWBg/zW0pEhNJeykGrr1jGFtML6VlaLrKWI=;
        b=KAHLVpHKbpBkEdAQyQZFkiBk4n/dqVp/juzR0ar1tp1L1iL88Q7hfCLR2LulZbY/HD
         JDE0/b8DjM/JchXKvLC6JMsgoTLQxvM2H5W4Th5XZ1O4RFNVM52iMMIj6jumkTyEmQoT
         Psn7XzsnlzkQQ6kleRDJsPyrR+Ly58IptyHuw06Bze/kf8txv2m2jjjcDJ+/nHCLWDHF
         uCxCbWyJloBUAW4iOTohHBP8Ys4ZseGnkrbLLs57N3Oo2Q8iSEW0jQMGugkltee/hiEY
         AzwuW6ScpK25Iq+3byRGqkmc2Nzb0bNMIp8PwYTPHL0ycr1ozFQp8VidgtO13dO3xJyF
         43xQ==
X-Forwarded-Encrypted: i=1; AL+hErEHYHWdqMooSS9pfhbBPHkAZc/mYdRNj2icy9smsS16/RCxYw7es/Nn+7qKjvmDFS1sUaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJE/mdmlcgdW9zy2VEWzkI+ms5hzC3zlD1huKVIoL28yB9UWKY
	irgj4jdT4pEl1oLkNgJOYzC/Nepz8Eb/OY3eaj+bFwEz1a0TFZr6aGcD+NCIbrhwZpdedRQEDdk
	6XQO/kg==
X-Received: from plkb7.prod.google.com ([2002:a17:903:fa7:b0:2f4:6168:20d6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41c4:b0:2ed:fdb:b37a
 with SMTP id d9443c01a7336-2f5211da4d9mr36204185ad.4.1797456225915; Wed, 16
 Dec 2026 13:23:45 -0800 (PST)
Date: Wed, 16 Dec 2026 13:23:45 -0800
In-Reply-To: <20261209005902.2515312-2-yosry@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
Message-ID: <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 09, 2026, Yosry Ahmed wrote:
> KVM flushes the TLB on nested VM-Enter and nested VM-Exit, but not when
> forcefully leaving nested. In this case, L2 TLB entries can leak into
> L1. Flush the TLB after forcefully exiting L2, similar to nested
> VM-Exits.
> 
> Note that vmx_leave_nested() handles this correctly, as it reuses
> nested_vmx_vmexit(), which handles the necessary TLB flushes on an L2 ->
> L1 transition.

I would very strongly prefer to have svm_leave_nested() synthesize a nested #VMEXIT,
and yes, send that to stable@.  As Sashiko pointed out[*] (and I'm pretty sure I've
pointed out the same TSC issues), there are more flaws lurking, probably far more
than we realize.

AFAICT, this doesn't have a hard dependency until the nSVM portion of the series,
so I'm thinking I'll grab these shortly after the 7.5 merge window:

  KVM: nSVM: Drop svm->nested.initialized
  KVM: SVM: Only flush the fallback ASID when used by a different vCPU
  KVM: SVM: Use a static ASID per vCPU
  KVM: SEV: Explicitly initialize the per vCPU ASID on SEV VM migration
  KVM: SEV: Expose sev_get_asid() outside of sev.c
  KVM: SEV: Do ASID initialization at VMCB initialization
  KVM: SVM: Fallback to flush everything if FLUSHBYASID is not available
  KVM: SVM: Add helpers to set/clear ASID flush in VMCB
  KVM: x86/mmu: Support specifying reserved TLB tags
  KVM: VMX: Generalize VPID allocation to be vendor-neutral
  KVM: SVM: Document number of ASIDs CPUID setting

and then let you iterate on the nSVM side of things.  Or I may post a new version
of just the above patches in order to pre-resolve conflicts with "Always target L1
when handling steal-time PV TLB flushes" (which is what got me looking at this).

[*] https://lore.kernel.org/all/sashiko-outbox-257763@kernel.org
