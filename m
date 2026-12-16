Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395139;
	b=cdkH7mC2TbuOudWWT6TdRYKdZjisiuhvr4BL1tW9NCiU2iKiM1GTPWXe7ia2tmcFj17n
	 D+pVVy/9N7C2T4clAy82Xc3tj8sOEmEmtgBR1rCEgFZYFwTrEpW0gsKdqjU8Jg+5iyA1t
	 7Y120rt5xQ4fKsRq/e8Zvul8u41khQNcmjYcm5rfo2udFqRB0AtAdb/e6b6FawXf4JVVg
	 2aZkARj4nVrWIMkBNU0BYdIwIDcu35lroNU6nKPHWdcBTKsNuUysMjsbVBMIz4CTAtnrL
	 EW9vDryLU9F3GHMQ6OIOuzkW1plr10q0qjowAZsUrezagSBOn3RbGOW9I7YTWm/P0og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JE1HTHS8laL4+gCFL0NomoY4jhyTnPx6t+jbkqG/l6Q=;
	b=XaMLz4kP/dqoiYDDgpmYTrJZLZyRgJWUBEno5k3eKF524f9WRdBwuNj20S8DjY1/ufK4
	 wuTZW4Iw/0rYT99DlE226q9O4Z0vp0mEOrfTyGRAS2fc0R29Lqpz8TGWkZEECnGtXniaV
	 eiccSxa3XcAC1yBm0nTRi2PGhVyAyhd9ScwyPkS60h/IZ/SSelmWSVqjGnP0RpjFwKbGx
	 1ZWIzGB0JUN5GDAvjYpJLbzvtziH5+LwK/HkzgXXQDapjA7rNTfiwH9FhPJo/JYoDrizx
	 mqmzAlihFDbSv646rXdCAPjWmJBJXWZsrQdAlCV3BSOcWwUEOD/dG+LzLQDp2SPl8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ur1UNa3j;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEBC606A68D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEBC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ur1UNa3j
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so11294895ad.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395139; x=1797999939; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JE1HTHS8laL4+gCFL0NomoY4jhyTnPx6t+jbkqG/l6Q=;
        b=Ur1UNa3jQtp1/yX0AmWHZtsAjuVZKtrn970jlQykkABOgmPNpTwqBxRf2JggBPtJiR
         ac1pIaBDPrEVY0LHTOupVqZkFIF05Y/JAB0GbbLcnLy2Gx2uaAqkh38UUOvo2mKVpOrw
         vqeUhvrL8ngN9CwDvmnM07pmw8MchcEcRga7y92lR+yepaBzP7nm7JoAqV+J6UgEwP4w
         bkNBH/AYHMndW3rdUFCR4LqVSx48QcFPP8m6JuIkFeXhFkL+a3/HprJUuybSGBd3Q0/T
         ntf6QDxncDv3SjMgs5wts7iXHlBQiKRmVBNZr7YUjoCjf8/Tc6ZCwIBRw6AsLMpRRUvA
         n98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395139; x=1797999939;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JE1HTHS8laL4+gCFL0NomoY4jhyTnPx6t+jbkqG/l6Q=;
        b=Q8YzJ9oCzf0T4enkiErV2F0SnffnzIctXQhRxqqE70FAleQ8ttOnkshq+tINjg7Q3y
         9lr9LVEZCId6br0tHMx6imqm/1pfJ4oUV/4RemDYQw23olPlp2Bp45hcN9YdeIG+UE6R
         OtoenfV2d3jWWZQcPje3fzZvJ26yaRWk1bOKDE6m43uDt/V689QdAgwWVz/dZ2fIaDT1
         Qryvbub2K5a9ylRYA99qrPf/rdBMuajt0hRdTEWhgB+XQ8VkQvtKb63daMfvmd00Tz7Q
         DY59//Riq945E2F4UVxRvApvDWdC5R6OfqdwqcpZugKoU2no437VTt39vjyKi4c2jmPs
         B4lA==
X-Gm-Message-State: AB4q+uEVGDIG9m+yg+XCNwSq6hyi1TDek+C0j9mvHkREBPhW4feAR0ML
	/D0Q3j4zbaOqcOSWhBW9u4+QUQL40j9KDsevDulHlFmxlqDU1jsR+Gp1/jovrpTGFM5lFWxlc1d
	GFlvsGQ==
X-Received: from plkb8.prod.google.com ([2002:a17:903:fa8:b0:2f4:c5d4:2937])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2f86:b0:2f3:eaae:72bd
 with SMTP id d9443c01a7336-2f51f2de61fmr12012925ad.60.1797395138788; Tue, 15
 Dec 2026 20:25:38 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:25 -0800
In-Reply-To: <20261216042525.65520-1-seanjc@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216042525.65520-8-seanjc@google.com>
Subject: [GIT PULL] KVM: x86: VMX and TDX changes for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

This has a conflict with the s/WARN_ON/WARN_ON_ONCE cleanup from the 'misc'
branch.  This one drops a WARN in free_loaded_vmcs(); just do the same when
resolving the conflict.

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/kvm-x86/linux.git tags/kvm-x86-vmx-7.5

for you to fetch changes up to 7bdbbe4fdda069a79be8af6f10e52157fbb3a128:

  KVM: TDX: Validate userspace CPUID input for KVM_TDX_INIT_VM (2026-11-17 16:32:24 -0800)

----------------------------------------------------------------
KVM VMX changes for 7.5

 - Fix a handful of misc TDX bugs.

 - Validate the CPUID info from userspace for TDX VMs, so that KVM doesn't
   inadvertantly let userspace enable KVM-unsupported features in the
   TDX-Module.

 - Fix bugs in KVM's emulation of LMSW for L2.

 - Fix misc bugs all over the place.

----------------------------------------------------------------
Amirmohammad Eftekhar (1):
      KVM: nVMX: Nullify cached vmcs12 pointers if entering VMX operation fails

Binbin Wu (5):
      KVM: TDX: Charge misc cgroup before allocating HKID
      KVM: TDX: Track configurable CPUID bits allowed by KVM
      KVM: TDX: Add CORE_CAPABILITIES to the allowlist
      KVM: TDX: Report only KVM-allowed CPUID bits in KVM_TDX_CAPABILITIES
      KVM: TDX: Validate userspace CPUID input for KVM_TDX_INIT_VM

Changyuan Lyu (1):
      KVM: TDX: Set SIGNIFCANT_INDEX flag as appropriate when filling CPUID entries

Mahmoud Abumandour (3):
      KVM: nVMX: Honor L1-owned CR0 bits when emulating intercepted LMSW for L2
      KVM: nVMX: Synthesize #GP if L2 writes a "bad" CR0 value via LMSW
      KVM: selftests: Verify KVM handling of L1-owned CR0 bits on writes from L2

Mushahid Hussain (1):
      KVM: nVMX: Clear stale vmcs02 sync flag in free_nested()

Peng Hao (1):
      KVM: VMX: Remove redundant CPU_BASED_TPR_SHADOW check in nested_vmx_check_tpr_shadow_controls()

Sean Christopherson (12):
      KVM: TDX: Ratelimit the "EPT Violation on pending acceptance page" warning
      KVM: x86: Add a helper to prepare vcpu->run for a SHUTDOWN exit to userspace
      KVM: TDX: Synthesize SHUTDOWN instead of returning -EIO on unhandled EPT violation
      KVM: nVMX: Preserve L1-owned bits in CR{0,4} read shadows
      KVM: nVMX: Take full ownership of the post-VMXON CR{0,4} must-be-1 bits
      KVM: VMX: Re-pend KVM_REQ_APIC_PAGE_RELOAD if getting backing pfn fails
      KVM: nVMX: Do eVMCS consistency check on secondary controls iff they're enable
      KVM: nVMX: Do eVMCS consistency check on VMFUNC controls iff they're enable
      KVM: TDX: Reject KVM_TDX_INIT_VM if indexed CPUID functions don't match
      KVM: VMX: Clear vmx->fail before exiting to userspace on failed VM-Enter
      KVM: VMX: Dedup VM-Enter error handling for VM-Fail and VM-Exit
      KVM: nVMX: Save shadow VMCS when getting nested state iff L2 is active

 Documentation/virt/kvm/api.rst                     |   9 +-
 arch/x86/kvm/regs.c                                |   6 -
 arch/x86/kvm/regs.h                                |   1 -
 arch/x86/kvm/svm/svm.c                             |   3 +-
 arch/x86/kvm/vmx/hyperv.c                          |  12 +-
 arch/x86/kvm/vmx/nested.c                          |  36 +--
 arch/x86/kvm/vmx/tdx.c                             | 319 ++++++++++++++++++---
 arch/x86/kvm/vmx/vmx.c                             |  75 +++--
 arch/x86/kvm/x86.c                                 |   3 +-
 include/linux/kvm_host.h                           |   8 +
 .../testing/selftests/kvm/include/x86/processor.h  |   5 +
 .../testing/selftests/kvm/x86/feature_msrs_test.c  |   2 +-
 .../selftests/kvm/x86/nested_exceptions_test.c     |  73 +++++
 13 files changed, 421 insertions(+), 131 deletions(-)
