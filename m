Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395139;
	b=yHJ0tydAEziXD+q+LKL181yR5wf0mNh5kVdkpezyYBfPs2Yzbnp8UdxDvqSa81F5oPzA
	 vTWgaX1JT/2ZgWBbvXpqesLpxA3HXqOD47hirQrVHs/Gw60ktImRshTWYDO/X2gjx6sQF
	 d9olyMPo/wKPEtRl7oQFDWFr6iJshGdP89hZyKyBogj4nfLULsjpB6EOUlSMCnyHsH1T9
	 3XtRMZ7X5gIwd39hFA5MDYX4eL1bNFwxUT6GVgOKJK4F4zH9ua0rRdkbQvg1qpWYDQqth
	 /MTSoczTpiUkhz6q/8bd57oL0LTl8v8scPppFhgA5b1D9P9ve45Po6tY0k0nbO/aXyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EMK0bMS+5Mw2PAspNjSaW/v13yOSjW8+ytEuGBTJOxU=;
	b=jenFQujdQN/twf0qWasnJ2hThtd7LxaNY5eJ+WnNyWuaXWfCGEPE2Cdp8yXrw5Rv9fgY
	 /tafbWcdoBETRwDwv3LFa/5tLqoLJCPwW/ZJToAh0wljuBUwz8h3FhaYEeIV+kfuGBo9r
	 Pr9YVU1poMAIIydhpyCX5Ooq6u+DBtZq6vYWVSNeMLYgr67IAN0UmXw17S66o/aA7M6ok
	 nEiFUKmUvTTwgFZFlhg0PraWEUOj+GNNz6hWd80NBIshM8Ibm+DxE6AP51Gg7ceaTqplM
	 eOqdjNVvH7HIE/hcTQWxek+IPuRDp3CFdWouRArVKZEud4Fo6SVZc20MmZbN4CFwL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UPGJ/Kwu";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D12660A2611
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D12660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UPGJ/Kwu
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1667691a91.1
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395138; x=1797999938; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EMK0bMS+5Mw2PAspNjSaW/v13yOSjW8+ytEuGBTJOxU=;
        b=UPGJ/KwuU6gzmDZjUQPLQbg4FN+jLKRnxhVE3ZhsnTEBpoW4ZOr5MurvWzai4zkp0r
         zLeyEZq92Ity4qgpRnrb2Qnmz0Xsjgu9iCtOWWrK+k336qIOeUEoSTzEbvs36AA4Fz9O
         8BXvN4cfr83xdIPTN8glfJLWTlGSXU3lGMou0jPCYd/nmmm9yHvifOUEb9DFOdGrX/1P
         p17wPiF/rL79sGoHY+ZQAnaKjDDLIxZfcLjUAf5jgY9ZWHwUNvuPWtYXwQxHbv2IJaKH
         Qb7IVLazDI0CQEI6nFU5PXGTArElMxNez6Ee8uSmjoh8VA24v1O1TAxrYw3p053K2Cii
         ZkgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395138; x=1797999938;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EMK0bMS+5Mw2PAspNjSaW/v13yOSjW8+ytEuGBTJOxU=;
        b=s6+6LutNeTJjdy7zf1i/7x41zhzNZDyaDy70rwBmjNU+C8q5UOXSxoduCpwJRU4e2X
         K1jco2MiOsmM5ssDrb7vbnRVMtzigTzD6KAOHd9P8S668Z6mmRZOt4K5TOLlPsVPBA8O
         NR31DIhEEaaiQnGtLM9M4773a7jsxodlqnz5YyaskSQG2mIz718FOQKsR2UnwZWpDCi2
         yevEdOymvgH0lrCwR2dVS+XnwtswkQvb3WB6E/+z0drHdOogG9TJG83y23Gy1N6hC4/c
         Wwd9SudrANoQKOxSXCSMg2jxwJiyy3Zvx2oMYiva2I56l1Ds8bu0Teed0XuwS5eNa1w/
         v4hg==
X-Gm-Message-State: AB4q+uF0iJQ4lfOJXY//96nS2x+/N7RnkFEqXsU/aOWpeGLm6qYRm3Xy
	1x+1V4iKW+JfIUZCkbk5AUJ4RCPl8imYNhoYvMXXlKNl1w1/BdhmDhoM0b5gAUnth7kylxRiLSy
	uPrxcMQ==
X-Received: from pjtn14.prod.google.com ([2002:a17:90a:c68e:b0:3b5:f102:1729])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:278b:b0:3ad:3e8:12
 with SMTP id 98e67ed59e1d1-3b946040977mr1049626a91.48.1797395137535; Tue, 15
 Dec 2026 20:25:37 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:24 -0800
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
Message-ID: <20261216042525.65520-7-seanjc@google.com>
Subject: [GIT PULL] KVM: Uaccess hardening for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

Fix the underlying bugs/messes that contributed to the now-fixed bugs where KVM
would perform uaccesses using the wrong address space, and add more hardening
to try and prevent such bugs from being introduced in the future.

This will conflict with Linus' tree (KVM fixes that already landed).  The
resolution from linux-next is right (or both Mark and I got it wrong; hopefully
it's the former).

https://lore.kernel.org/all/axbN3eKahCVhnErQ@sirena.org.uk

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://github.com/kvm-x86/linux.git tags/kvm-x86-uaccess-7.5

for you to fetch changes up to 26efe7b31b60aca005a6bfef37b494820f675ea7:

  KVM: x86: Rename __x86_set_memory_region() => x86_set_internal_memslot() (2026-12-03 08:39:15 -0800)

----------------------------------------------------------------
KVM uaccess hardening for 7.5

Continue hardening KVM against rogue uaccesses in a dead/dying VM/process.

When destroying a VM, nuke the memslots before calling kvm_arch_destroy_vm(),
e.g. to guard against writing to guest memory during kvm_arch_destroy_vm()
without going through uaccess, and disallow updating memslots from that point
forward.

Then, to regain the detection (via WARNs) that is effectively lost by nuking
the memslots (which will short-circuit most bad uaccess calls), add checks on
the validity of accessed *before* the memslot check, e.g. to help detect KVM
bugs that might otherwise go silently unnoticed.

Double down on open coding nVMX's vCPU teardown by tearing down the vCPU
"as-is", instead of forcing a switch to L1 and then doing teardown.  The
forced switch is quite heinous, as it requires KVM to *load* the vCPU when
it's dying due to architectural constraints for active VMCSes.  Not only is
that gross, it was also papering over a bug (hopefully just the one) where
KVM was relying on the vCPU load for nested VMX to take vCPUs off the
posted interrupts wakeup list.

----------------------------------------------------------------
Sean Christopherson (20):
      KVM: x86: Drop dead check on an existing memslot not having any pages
      KVM: WARN and error out if memslot update encounters existing slot with no pages
      KVM: x86: Unmap VMAs for KVM-internal memslots when the memslot is freed
      KVM: x86: Delete non-SMM internal memslot if creating SMM memslot fails
      KVM: x86: Process all address spaces when deleting internal memslot
      KVM: x86: Re-queue APICv update request if inhibiting APIC access page fails
      KVM: x86: Map a separate VMA for each address space for internal memslots
      KVM: Disallow setting memslots when the VM is being destroyed
      KVM: Destroy memslots immediately after mmu_notifiers are unregistered
      KVM: WARN if KVM attempts to do guest-related uaccess with "wrong" process
      KVM: WARN and reject guest-based uaccess if VM is dying
      KVM: Pre-check uaccesses in KVM's APIs to read/write guest memory
      KVM: VMX: Explicility free vmcs01, not the current VMCS, in vCPU free paths
      KVM: nVMX: Don't explicitly VMCLEAR+free() vmcs01's shadow VMCS when freeing vCPU
      KVM: nVMX: Cancel the nested VMX Preemption Timer's hrtimer in free_nested()
      KVM: Add lockdep-only APIs to query and assert that a vCPU is unreachable
      KVM: VMX: Explicitly remove dying vCPUs from the PI wakeup list
      KVM: nVMX: Don't switch to vmcs01 when freeing a vCPU
      KVM: nVMX: Don't load+put the vCPU when freeing nested state for a dying vCPU
      KVM: x86: Rename __x86_set_memory_region() => x86_set_internal_memslot()

 arch/x86/kvm/lapic.c           |  42 ++++++++++++++++++++++++------------------
 arch/x86/kvm/vmx/nested.c      |  76 ++++++++++++++++++++++++++++++++++++----------------------------------------
 arch/x86/kvm/vmx/posted_intr.c |  68 ++++++++++++++++++++++++++++++++++++++++++--------------------------
 arch/x86/kvm/vmx/posted_intr.h |   1 +
 arch/x86/kvm/vmx/vmx.c         |  23 ++++++++++++++---------
 arch/x86/kvm/x86.c             | 110 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-------------------------------------------------
 arch/x86/kvm/x86.h             |   4 ++--
 include/linux/kvm_host.h       |  22 +++++++++++++++++++---
 virt/kvm/kvm_main.c            |  70 +++++++++++++++++++++++++++++++++++++++++++++++++---------------------
 9 files changed, 248 insertions(+), 168 deletions(-)
