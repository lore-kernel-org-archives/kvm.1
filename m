Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395137;
	b=1R+y8bGenc97p/2V5vHjrxLVnuink5OcIA5PL+Syv63gksHMxzMmXkK4SlJsmBespj3a
	 Zc46k3bdZQH/cYegIXTr7qd/udkmgpSjPArvcR+T2ixBAtBMVSkKdR9c2oEvmuaMXVc5p
	 zJ8EKm8dM2luT9jPGRNM0j07c35K229JaVjxecHt3MHwXv6QLwWR9zkIm9NuZPBQqjg8P
	 jZXyI3HsS2QFFcF2NQlIGGywUNLvW1cgTmVHp6yyUKLxofyDp2xA7tXQy2h35PR0he7B4
	 msOyhFQ6FFhEmG/ud6400Xd7yh8ev8YbPTJPqcXB/0uka/vd56N5U2bYKOaMPvboPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tI06CBIe2BFZ5RiFUzH37FnMPY4no3NTpgitHkkMCz4=;
	b=bJB/gOA16+oFsp82QDQJqv/6YvHzSB637VrmwSMqCxjKhTteFI536cH8rEFRQmzzpZym
	 q2sh1DctPZK1ipMqI/uI/jmOONFxZSnPnWSP9631zuYDLTMx0IycvPwzIfGRJ87TSDJ+B
	 R5cZeoorE25zCmrsQWIJrazyEF4fDgOS9kLhfuwBqMM8/w+j8FLWMMvjcehT1/V0ZbatJ
	 gbhYzK08EVT+3ktaN5hdHmoG7beyNrdSgchpRYf2dCyPu4NxqnKgsEASQjCg6m5Pd5aNs
	 KkTr/8OQO+64LgtXkJDYiMUENW0i3H5zU3UQ2a7a0jMH/dcjygbNHPmWEmoLNpVZiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eM6pzxAW;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85631606A68D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85631606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eM6pzxAW
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8660622459cso1439533a34.1
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395136; x=1797999936; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tI06CBIe2BFZ5RiFUzH37FnMPY4no3NTpgitHkkMCz4=;
        b=eM6pzxAW7g8D9/0MsEEOwJz83A1FM8YFoFOKYi7xQ8oF8JxV5L6D3uAild4e5w0ouH
         Q0WOvWHGIhms2tIE4cBq8aX4l4DsCXNHfibYNASUjYfZg61IYox2Bl3y2CO5wXiA/3t2
         wi96sX/wZ+y+RNZf/+fEjBB48p78QVvXR2UovY0ow/klKT6Q4EKsyFwL6JBZOkFU2SZk
         gsLFJH/fghhoRhMA3un9qsQftp7TTZbri+uN17+FtSv7lca0cdG8CgNOOOn9JxCMUZy7
         gePFrJQ1ZLgC+BhFVlQZpH8un64P/9RTIxCDB3bEI5yKxZdghA34WhAY3Gh5NMD1IOb6
         BIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395136; x=1797999936;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tI06CBIe2BFZ5RiFUzH37FnMPY4no3NTpgitHkkMCz4=;
        b=ZckG+yv6dGowL+2P4S4eLnknKF9ghLu7URVpugfj3rhPx7lMHJm26snNagOK+XEGnk
         sI3N9qrbhFssHytMRMhX4xi2i24atB5j8AD+ItTKem30GR9wCg87TcwitFg/okFM0deL
         vZR5FDmMnpv0Yw/Wa5Xsjd24ByMlBo4fNMfIufSzHspt9/YJE9Wa7D6qsXW4Nk++mZ0S
         Qa4EYcQiDV+2JS1YGvHGRLJkP/0Gj/lKuT4wWH7GwcBf9qjlm2a5ONjovOMD+3x1LkWz
         CbS8qge4/Hvg/+LqqkpI2j+seCO39JvtMth7fOh6apmQ+/8NUtXtSDB16vth5hVi8Zd5
         juWg==
X-Gm-Message-State: AB4q+uErka13FxW1uuUITYdBMgEjcUmRDqgIapKKyS2gLocE7HXDeoFg
	NLVcA6nhlVME7sBN4TOAemEn9Ajbf8Hg4VXRGn8FUK1rkwnS6bLtyANzxk3GsLcdQDNyq6hcUR6
	v8u7iLA==
X-Received: from jacnj24-n1.prod.google.com ([2002:a05:6639:298:10b0:624:4795:b05a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:81c9:b0:71c:9940:2b38
 with SMTP id 006d021491bc7-71ff3098f01mr823495eaf.41.1797395136358; Tue, 15
 Dec 2026 20:25:36 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:23 -0800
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
Message-ID: <20261216042525.65520-6-seanjc@google.com>
Subject: [GIT PULL] KVM: x86: SVM changes for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

Jim found himself a good AI model (and a few fix from others as well).

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/kvm-x86/linux.git tags/kvm-x86-svm-7.5

for you to fetch changes up to 985f2fff3ee540d9faec6ddf1385eaed11620533:

  KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ window (2026-12-03 08:41:08 -0800)

----------------------------------------------------------------
KVM SVM changes for 7.5

 - Drop KVM's completely broken emulation of MSR_VM_CR and simply treat it as
   locked at all times.

 - Sync CR8 from the VMCB to the local APIC after marking the VMCB clean so
   that KVM doesn't clobber the dirty bit if the sync itself updates the VMCB.

 - Add missing VMRUN consistency checks for CET, and actually disable
   interception of CET shadow stack MSRs for L2 (when appropriate/safe).

 - Fix a number of minor bugs.

----------------------------------------------------------------
Chris Oo (1):
      KVM: SVM: Sync CR8 to the local APIC after marking the VMCB clean

Jim Mattson (9):
      KVM: SVM: Stub out MSR_VM_CR to return VM_CR.LOCK and ignore writes
      KVM: nSVM: Mark all of vmcb01 dirty when restoring nested state
      KVM: nSVM: Set NMI_VECTOR in synthesized NMI exit_int_info
      KVM: SVM: Set NMI_VECTOR in event_inj in svm_inject_nmi()
      KVM: nSVM: Gate CET state copy in svm_copy_vmrun_state() on guest SHSTK
      KVM: nSVM: Mark VMCB_CET dirty on active VMCB in svm_set_msr()
      KVM: nSVM: Add CET shadow stack MSRs to merge_msrs[]
      KVM: nSVM: Add missing CET VMRUN consistency checks
      KVM: SVM: Set V_IGN_TPR when enabling a dummy V_IRQ for an IRQ window

Priyanka Mani (1):
      KVM: nSVM: Check full nested state size before writing to user buffer

Sean Christopherson (1):
      KVM: SEV: Ratelimit all #VMGEXIT-induced info and error messages

 Documentation/virt/kvm/x86/errata.rst |  9 ++++++-
 arch/x86/kvm/svm/nested.c             | 35 ++++++++++++++++++++-----
 arch/x86/kvm/svm/sev.c                | 28 ++++++++++----------
 arch/x86/kvm/svm/svm.c                | 49 ++++++++++-------------------------
 arch/x86/kvm/svm/svm.h                |  1 -
 5 files changed, 64 insertions(+), 58 deletions(-)
