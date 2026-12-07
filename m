Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682689;
	b=fKrLRKX3/GGKkhwhFuScRZjNRxaG51mOEhu01RhKvfG5PKB2BOTxbc6yypp0FQ+E6tW6
	 xDdG9mcgpTUzvf/+D2l/5xjVwb5BM2/1pvkc6zCPhE/qca6tsE31+hjoF54B0pUS+ep/o
	 NwirJVQ3HEJUg7ov4XsVI2KjpVnB5+hb6mjW0Z6FEsX3AQ2ABOCdauPjqDU9pWTb7oDiH
	 lJDeCP7G3DxyfMF0AyfqDU3TRP44U2kcAiLMDbUjDh8Zg0V6O85GSXKuIV+1huyAla6QS
	 kfzrQyhaA6nSEDRhceuCHrPnN013XrsAW02C+8rL6i2B+uaYb3G5XcxiaJmhHL5BowQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=h1dMrqNbl9jJ5gRk3u/E8Mpw9YnwIVJabRE0e1izRjI=;
	b=hrTyhBSg8qHA4z6NFVhCAaC0jNxYL6bGTsexPd5RRgb6Cq31YvhCZpwMRb5FpFDXM0nG
	 GhWkq0ivQyORVfuy9RTA+XEii8uU0jvMMKrXsoyWZi1UgbihvX352V0uyYn0RJ5KNWzGJ
	 6f6Ox8V6LBVoYC/4HNWF78h/aJ8sYka+DfaVXTZyIwxPoaEFPT3TGXVckpKsJuoGNR4yP
	 xVwywxMpj/F49lyq2MRsU4iqmjAvHjZbB0ktOF6MxQzEmuDLoPpF5EYRyPynVoaT8ALhP
	 xv4H9Aj1kY9dveKVUhBQqiudnpkhVRrXasaU+UN0x4f+N5/tamytTTXD8EuqW/5Sy9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T53Ut0e2;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE3C606A688
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE3C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T53Ut0e2
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040056fd0so1707505ad.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796682688; x=1797287488; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1dMrqNbl9jJ5gRk3u/E8Mpw9YnwIVJabRE0e1izRjI=;
        b=T53Ut0e2FNuXODAxRXCkHjJ72j8fBaZG3c3rv6j3V9C8qvl89UIZGSiB/7Gpl0yaKG
         aExAKAiPm18OpOU2OJRjmN61wwL75V1ilBRD6wHCLBLfuSY+4n48ZWmUXbB3JOoYWR4k
         IlkL/+BJEfKMUgiWI1GwARWb14fkQvPbXvMPmLsaZfEIIwDA8YkxzTgpy1XZ8XaNODmg
         jBqhG3E2K2/Is38UH3vP+UNnMJNwnz0WtNp9KvFGQjRghqiz+kijc22vGJ4jZC0bE+tC
         M0tbNpp1S4hr6/T4tlK4EMgR4UMm+nh6has1BFJRjV/EkPCnU4T4LvUk6Sh1YMB+qTWl
         5kBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682688; x=1797287488;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1dMrqNbl9jJ5gRk3u/E8Mpw9YnwIVJabRE0e1izRjI=;
        b=Dx/c0JnUsEwK1J+/mG/GXTq3qGaSckj41/QYHRUs/cX2kLUd0t9tKLpINOJHNatqlP
         kO3+8At5A4YErnbAtMxWof3hcPYZWhKX7IwX+cxqPZVedtYdis3EkpIUdbwob9xyTgci
         zr8lk5jL+7lHelAjKILvaE16mAFOd06/asbjm9v5DI4k53CFMdOFWYqhyIStZbZSiq10
         LbGPx7rNHQhqauHE+YykU/wkDfnokCztam9FxG/tRNWi36V3ci4vKUh8neC6SiQvK3rZ
         Av/98Tq3+OKqCk9qZaStJtXsrRYXrciLokVCDoNDj5lSCowJP7rOXuHGTdpJHnjtrA+r
         cwjw==
X-Forwarded-Encrypted: i=1; AL+hErHXAEkRzYv71DmizZNa6EUuzP3toZnv76hglmZjyuJyp9kDw7ywW0L31jXTE9VgWms7qh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjxeBFQm61nXGRzySmIr2TDyjD8uDwonBWpwmdWBhzKQaQVxrr
	D02nmr98qbL0epPzHQpJyBqhUigaJOlmLnHTs3wpA4+chw//vWE+oWZO40Mdxmtv4i7axQ38DMz
	jF7JqQg==
X-Received: from pjbsw7.prod.google.com ([2002:a17:90b:2c87:b0:3ab:1bc3:c7e6])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2691:b0:3b1:bd6d:fcc2
 with SMTP id 98e67ed59e1d1-3b84bd8c32dmr487893a91.40.1796682687796; Mon, 07
 Dec 2026 14:31:27 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:55 -0800
In-Reply-To: <20261030212112.2598640-1-seanjc@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261030212112.2598640-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668134346.59863.17112697910076118086.b4-ty@b4>
Subject: Re: [PATCH v4 00/23] KVM: Fix+harden against bad uaccess using dying VM
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jim Mattson <jmattson@google.com>, 
	James Houghton <jthoughton@google.com>, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Fri, 30 Oct 2026 14:20:48 -0700, Sean Christopherson wrote:
> Stupid SMM.  Patches 1-3 need to go to 7.4, everything else can and should wait.
> 
> Fix a class of bugs (limited to nested VMX, as far as we know) where KVM can
> corrupt an unrelated process' memory if KVM (attempts to) write to guest memory
> during VM destruction.  Because current->mm usually isn't kvm->mm when a VM is
> dying, e.g. because the associated kvm->mm process has already exited, writing
> to what KVM thinks is guest memory will corrupt the current address space if
> the associated userspace address happens to be writable in the victim.
> 
> [...]

Applied to kvm-x86 uaccess (the first three commits are already in Linus tree,
typing a comment was easier than dropping them from b4).

[01/23] KVM: Reject user accesses to guest memory if current->mm != kvm->mm
        https://github.com/kvm-x86/linux/commit/2520694e6048
[02/23] KVM: nVMX: Don't force a full nested VM-Exit when destroying a vCPU
        https://github.com/kvm-x86/linux/commit/99872af7b904
[03/23] KVM: PPC: Flush/zap all memslots on kvm_arch_flush_shadow_all()
        https://github.com/kvm-x86/linux/commit/93862ef1afdd
[04/23] KVM: x86: Drop dead check on an existing memslot not having any pages
        https://github.com/kvm-x86/linux/commit/f6e60ed623a2
[05/23] KVM: WARN and error out if memslot update encounters existing slot with no pages
        https://github.com/kvm-x86/linux/commit/5c1403b61eac
[06/23] KVM: x86: Unmap VMAs for KVM-internal memslots when the memslot is freed
        https://github.com/kvm-x86/linux/commit/9eeadce672f6
[07/23] KVM: x86: Delete non-SMM internal memslot if creating SMM memslot fails
        https://github.com/kvm-x86/linux/commit/478245fbbe15
[08/23] KVM: x86: Process all address spaces when deleting internal memslot
        https://github.com/kvm-x86/linux/commit/f1bef10c8192
[09/23] KVM: x86: Re-queue APICv update request if inhibiting APIC access page fails
        https://github.com/kvm-x86/linux/commit/8074840c5bb2
[10/23] KVM: x86: Map a separate VMA for each address space for internal memslots
        https://github.com/kvm-x86/linux/commit/79d5b8f636aa
[11/23] KVM: Disallow setting memslots when the VM is being destroyed
        https://github.com/kvm-x86/linux/commit/83e8d26455db
[12/23] KVM: Destroy memslots immediately after mmu_notifiers are unregistered
        https://github.com/kvm-x86/linux/commit/70659bd090ec
[13/23] KVM: WARN if KVM attempts to do guest-related uaccess with "wrong" process
        https://github.com/kvm-x86/linux/commit/cb34a4065053
[14/23] KVM: WARN and reject guest-based uaccess if VM is dying
        https://github.com/kvm-x86/linux/commit/c1e21d31667c
[15/23] KVM: Pre-check uaccesses in KVM's APIs to read/write guest memory
        https://github.com/kvm-x86/linux/commit/9f585edcc052
[16/23] KVM: VMX: Explicility free vmcs01, not the current VMCS, in vCPU free paths
        https://github.com/kvm-x86/linux/commit/59853c162463
[17/23] KVM: nVMX: Don't explicitly VMCLEAR+free() vmcs01's shadow VMCS when freeing vCPU
        https://github.com/kvm-x86/linux/commit/f936614805cb
[18/23] KVM: nVMX: Cancel the nested VMX Preemption Timer's hrtimer in free_nested()
        https://github.com/kvm-x86/linux/commit/5059b273b1f6
[19/23] KVM: Add lockdep-only APIs to query and assert that a vCPU is unreachable
        https://github.com/kvm-x86/linux/commit/ff641b735732
[20/23] KVM: VMX: Explicitly remove dying vCPUs from the PI wakeup list
        https://github.com/kvm-x86/linux/commit/b043ddba9d76
[21/23] KVM: nVMX: Don't switch to vmcs01 when freeing a vCPU
        https://github.com/kvm-x86/linux/commit/d1ad844b2ef5
[22/23] KVM: nVMX: Don't load+put the vCPU when freeing nested state for a dying vCPU
        https://github.com/kvm-x86/linux/commit/197d0019b2da
[23/23] KVM: x86: Rename __x86_set_memory_region() => x86_set_internal_memslot()
        https://github.com/kvm-x86/linux/commit/26efe7b31b60

--
https://github.com/kvm-x86/linux/tree/next
