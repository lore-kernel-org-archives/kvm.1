Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607656;
	b=JrSxoDGZXYEcqIlCD5TcKtSEB8XL1lpWiVLmJ8jP2lwKJNxHfjjPX0u9Ds92HzM+sca8
	 ugehk2kHouY7yPFNGfCUw7/kj/0E8fa6wo2BBqYqJSnh66SYXE9nhp4CYdbdYLfXttA8P
	 Hpz9ZQD5jQLuYF7OSHrxxbUMu2FhP3qzSdZUm09o95GpvcuTd8Rk5ErhoiGU0iKE9HcRT
	 Db6YqcbBlAT1kk5KXJE64IdkivUFKpgc3Vivbp/alccOQr+zbC9seV/qBzIbQTYZKfEgQ
	 CSRMl09Ai+uliTdql2Wv+Q+7rh7Isg3+5GhJ+YqQa2xIR3R21ro/Z3FeTishHNnYViA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cfTI5uMbLoUd70zsQbPniZWQ1nT0a1wStQF0b5t0IVE=;
	b=XtLICeiNos52ki368ZNfez/KDS/aIFgPI8/yvmOxCC+olCzLWq5S9/RA5x094jG5G0kI
	 p9jY/3TxsQtoFSEEqdNKtuEuXdLWCfstsczQSD4UyAuQcrrU6AGodgFwC+fqZqeUVmFlF
	 9SyAHuZE9r2fzC98JQUW0RmMtLxDpYz82jD06rcmqv+C0ELekflVSx7YVIv9FhOoBeaNO
	 iAaPklkk6J89AF6TyoUMJZrjw0YlzWg5y/QmT5lzEr+q2eKF3NaorX5ThZ487As+RnRyT
	 +dM8sKkuFUHeb3/EsuWm3RromXKjHQFoiM+wBHx9mDlhIDdd7WKD8EyC/I3J3F24uVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="YG5pA/Np";
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B3E606A684
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B3E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YG5pA/Np
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso643765a12.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 07:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797607655; x=1798212455; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cfTI5uMbLoUd70zsQbPniZWQ1nT0a1wStQF0b5t0IVE=;
        b=YG5pA/NpHAGZGnnAyCNP3zpqPtgD+T4Psi73586pHeDxe3epTkZ/SmBfYyUacDGKtJ
         EGgcInXXNaYz8OM5NsUXX6oP/5SBP7tNc8rYBntMPa7VwCzKGwDH2cOrqh5dmvuziQIV
         0GSIKHp46MsPm5xKZTNaiqTx0n1s9+OsD3pP4L8axq0s2k4mvI9j/q0we8ISgFQ0XTlg
         dBa3l/V0oMNkgI5wl+TtDhdyMyho7d3OZaB2UINQG16igzT4m5N/fxv3Ois3Szv22FAL
         C/B6yMZzaoxoC1sv0kHk6/Tt31RQZqnU634HI7F/wRLTDB4d5nIWwJ5fjg/U26bbYIry
         jsaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607655; x=1798212455;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfTI5uMbLoUd70zsQbPniZWQ1nT0a1wStQF0b5t0IVE=;
        b=Pv7Mdt/9ikpQSDYdE3v32JndJahczUYz5ilgE7QoeuI/u5Ndk7TEY+5duZYAGiq1NX
         58KVEtzquW0Ias76gZ0jnZL83MqHf7cJkNwwD0TR/8SWnpyvlXv1t84jxNCp6HFGa5G3
         a7g7CjleND01yAGu1Demibj/TZBIwsRN3XnKGS2L05ZL44bymP7QPsbznVrP6EuMO2ZL
         FXXpUpvNukGzdwz0xXwVYQgmo3Vruym7RJ5o0Q1kiQwR0v+j6pZXyMpdFar7VgRAuQwW
         NDIZj07C/Kv2happewf0yZHLEmzbSKi7EvF216WGK+LDiku9TgNfYsV8lHnMBoua8hDc
         cvqg==
X-Forwarded-Encrypted: i=1; AL+hErFT4n/bHvj2EU+55SNQlJulKBHJ5aOygm5ugrlJ8yMdPiOnoMFabTRMmL0aAg797LqZ9a4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnL2yb14eoRL6JEkKrSN4SOFV436aIm1gHc1Hgic89W1cfQmZH
	mIBSDH4mJ+cjGq93pb1AOnv6RIm/6hNyTc7v2RK7jRXLxZGxYSGwGzIXuQt38qpWzsMyOu8iSBt
	q6CP1gg==
X-Received: from pgin17.prod.google.com ([2002:a05:6a02:8791:b0:cd6:23e7:ad7a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7d9a:b0:427:935d:3c9d
 with SMTP id adf61e73a8af0-42c3e49d358mr209735637.32.1797607654681; Fri, 18
 Dec 2026 07:27:34 -0800 (PST)
Date: Fri, 18 Dec 2026 07:27:33 -0800
In-Reply-To: <sashiko-outbox-277968@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218-kvm-msr-filter-fastpath-v2-1-c57d1ac0b7d1@ahmedabdelfattah.dev>
 <sashiko-outbox-277968@kernel.org>
Message-ID: <ayVQ5YckJPW_ubAT@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2] KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't
 always be filtered
From: Sean Christopherson <seanjc@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 18, 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: x86: TSC deadline filter doc contradicts
>   __handle_fastpath_wrmsr()
> --
> 
> commit 5a2cb4ace8cfe8539c6731427f1f4e1f06c5e508
> Author: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
> 
> KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't always be filtered
> 
> This commit adds a warning under KVM_X86_SET_MSR_FILTER documenting that
> MSR_IA32_TSC_DEADLINE accesses cannot be filtered when the local APIC is
> emulated in-kernel and TSC deadline mode is advertised to the guest.
> 
> Link: https://lore.kernel.org/all/ayPosHeWqK0erOzy@seanjc-mac.roam.internal
> 
> > diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
> > index 03d5e1241196a..f454033badda9 100644
> > --- a/Documentation/virt/kvm/api.rst
> > +++ b/Documentation/virt/kvm/api.rst
> > @@ -4355,6 +4355,10 @@ an error.
> >     x2APIC MSR accesses cannot be filtered (KVM silently ignores filters that
> >     cover any x2APIC MSRs).
> >  
> > +   MSR_IA32_TSC_DEADLINE accesses cannot be filtered if the local APIC is
> > +   emulated in-kernel and TSC deadline mode is advertised to the guest (KVM
> > +   may or may not honor such filters).
> 
> [Severity: Low]
> Does __handle_fastpath_wrmsr() actually honor MSR_IA32_TSC_DEADLINE filters
> when the local APIC is in userspace or TSC deadline mode is omitted from
> guest CPUID?
> 
> Unlike the adjacent APIC_ICR case, __handle_fastpath_wrmsr() handles
> MSR_IA32_TSC_DEADLINE unconditionally without checking lapic_in_kernel() or
> whether TSC deadline mode is enabled:
> 
> arch/x86/kvm/msrs.c:__handle_fastpath_wrmsr() {
>     ...
> 	case MSR_IA32_TSC_DEADLINE:
> 		kvm_set_lapic_tscdeadline_msr(vcpu, data);
> 		break;
>     ...
> }
> 
> kvm_set_lapic_tscdeadline_msr() silently returns void when
> !kvm_apic_present(vcpu) or !apic_lvtt_tscdeadline(apic), so
> __handle_fastpath_wrmsr() still skips the instruction and returns
> EXIT_FASTPATH_REENTER_GUEST instead of falling back to kvm_msr_allowed().
> 
> As a result, L1 WRMSR writes to MSR_IA32_TSC_DEADLINE bypass a userspace
> deny filter even with a userspace local APIC or without
> X86_FEATURE_TSC_DEADLINE_TIMER advertised, neither injecting #GP nor exiting
> to userspace.
> 
> Should __handle_fastpath_wrmsr() return EXIT_FASTPATH_NONE in those cases,
> or should this warning drop the in-kernel APIC and CPUID conditions?

Ya.  Untested, but this should do it.  Want to insert this as patch 1 for v3,
assuming it works?

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index e91650af44c2..9c1cd2fa5940 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -918,9 +918,13 @@ static fastpath_t __handle_fastpath_wrmsr(struct kvm_vcpu *vcpu, u32 msr, u64 da
 	if (!kvm_pmu_is_fastpath_emulation_allowed(vcpu))
 		return EXIT_FASTPATH_NONE;

+	/* All other fastpath MSRs are contigent on an in-kernel local APIC. */
+	if (!lapic_in_kernel(vcpu))
+		return EXIT_FASTPATH_NONE;
+
 	switch (msr) {
 	case APIC_BASE_MSR + (APIC_ICR >> 4):
-		if (!lapic_in_kernel(vcpu) || !apic_x2apic_mode(vcpu->arch.apic) ||
+		if (!apic_x2apic_mode(vcpu->arch.apic) ||
 		    kvm_x2apic_icr_write_fast(vcpu->arch.apic, data))
 			return EXIT_FASTPATH_NONE;
 		break;
