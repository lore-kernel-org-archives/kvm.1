Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442235;
	b=dy4o2zeAPTt6fbgfbbz3PnjOPpzzG8u/TkmN+fTu5D+hFK/UBjGKh/nKMwBll+Uq8VUx
	 f0mFMw2hOZEGbksAieupibSzxFFeRNhARwwbtMJpCbzmsx1hDSIv+g+9/HC9c/FVgsXcn
	 OkrcwILob1IvsDUQ3CNWusoUkNV/UcicbX8ChMPBQX41aRmzxVzH5kT86K2B55X7uZBHa
	 cfPGsiG8FarQHBkRIniXU2LDXh1JSMsHrHW2VTpWpldZHRep0EMX31/puc5y1s3x3JYlh
	 VkrdS+f00q4OJPRdCBQDmMFMyhLA9e2J0P6uCm8b97phvq08u29GmNUfILywbKcNkkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442235;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IqcrCqbcd2RatJSnyXJpJICbzqiocfQ8VXZTHWWIgy8=;
	b=L/+M10PZG/XwhudgHn3o7WZO0jYgFeVx6zsF3y5xgPLIUPvtqbjRdeZO+oOj9XuRw1yl
	 a4unnW0amEu4JTnNtC6ZQwm829QyvNH8J1LPH6Z2TP1wD9da3r8IgtpeOXITnF7p/3nlJ
	 QejpE9MRYgeGst+vaNoipeKVQycog1s4O/Zs5V19Y7YhMDojm97WRyTiOoigxSOfYfaMU
	 seqoJ0EoxO5Zax5my+kw8F2mpzYzv5R+PxgO5OIiA+VvgjvSxXPIcnzNBxHlkSxQ+U+if
	 PcZrW66PsPQgFBkzA8T4TXTbyjsigQelyK2rjobsNKfYYNT6FQmMQOOej8WfIwmmAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+HcFitW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80B1606A321;
	Wed, 16 Dec 2026 17:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+HcFitW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAD91F00936;
	Wed, 16 Dec 2026 17:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442235;
	bh=IqcrCqbcd2RatJSnyXJpJICbzqiocfQ8VXZTHWWIgy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K+HcFitWkYwhNJvHGP2iimyynoSU8aBCJrmpqsN5er6L8kTFHOPKgqudb6brmLIc8
	 3ZqwyW9f4qDm3AEN/hNl6jms2luXSnpT2snDOfgrztDVUgdbJEgFZTNtA1MgJcqdG2
	 D4ZZ8QMU30eKduHYBPeKvUJ0rnpd4A4vfd9iZDeL7bbdDSPlaWt/0JRiDbAbHcN7nC
	 GfQqm8CGvUvvtHe+3LsNgc6SPrejs/r5ozqVQv1e2SzeTOR1+wgXKwqiHrtT+l+0jL
	 ZdiLamv9nJS8pqGEv75wyi1eJBRSLFdWoSYcmC7Nv4EbqPxRxV5KsIGPUfeQlalnVq
	 V5ggUYZrbSzDA==
Date: Wed, 16 Dec 2026 11:30:31 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Kim Phillips <kim.phillips@amd.com>
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Nikunj A Dadhania <nikunj@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>,
	Borislav Petkov <borislav.petkov@amd.com>,
	Borislav Petkov <bp@alien8.de>, Naveen Rao <naveen.rao@amd.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, tglx@kernel.org,
	mingo@redhat.com, ardb@kernel.org, hpa@zytor.com,
	linux-kernel@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org,
	Nathan Fontenot <nathan.fontenot@amd.com>
Subject: Re: [PATCH v3 0/3] x86/sev: Make guest termination reasons
 identifiable
Message-ID: <ayLKt3BCita0Lb6F@shallyn-amd>
References: <20261215234207.841214-1-kim.phillips@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215234207.841214-1-kim.phillips@amd.com>

On Tue, Dec 15, 2026 at 05:42:04PM -0600, Kim Phillips wrote:
> When an SEV-ES/SNP guest dies early, the only thing that reliably escapes
> the guest is the GHCB MSR termination request: a 4-bit reason set and an
> 8-bit reason code written to the GHCB MSR before the final VMGEXIT. There
> is no console, no dmesg and no crash dump to fall back on - in a hosted
> environment the guest owner often has nothing but that one code to work
> with.
> 
> Today a large fraction of the termination sites in the guest-side SEV code
> collapse onto a handful of values that say almost nothing about what went
> wrong:
> 
>  - Seven sites terminate with the generic (SEV_TERM_SET_GEN,
>    GHCB_SEV_ES_GEN_REQ) pair. A #VC the decompressor could not handle, a
>    #VC the 32-bit boot path could not handle, a #VC the running kernel
>    could not handle, a GHCB that could not be set up, and a GHCB protocol
>    negotiation that failed are all reported identically.
> 
>  - do_vc_no_ghcb() and startup32_vc_handler(), the MSR-protocol #VC
>    handlers used before a GHCB exists, funnel every one of their failure
>    paths through a single label, so a CPUID table lookup failure, a failed
>    hypervisor CPUID fallback and a hypervisor lying about SEV being active
>    are indistinguishable.
> 
>  - Both find_cc_blob() implementations report GHCB_SNP_UNSUPPORTED when
>    the Confidential Computing blob they found has a bad header magic. That
>    code otherwise means "the hypervisor does not support SNP", so a
>    firmware or bootloader bug inside the guest's own boot chain looks
>    exactly like an unsupported host - and points debugging at the wrong
>    party.
> 
> The cost of fixing this is low: the Linux-specific reason set
> (SEV_TERM_SET_LINUX) exists precisely so the guest can report codes of its
> own choosing, and the existing GHCB_TERM_* codes already follow this
> pattern for more recently added features such as Secure TSC, SVSM and
> Secure AVIC. These patches extend that convention to the older, more
> generic sites, except where reason set 0 already names the failure.
> 
> Patch 1 replaces the seven generic callsites. Six of them move to new
> Linux-specific codes: GHCB_TERM_VC_FAIL and GHCB_TERM_GHCB_SETUP. The five
> #VC handling failures deliberately share one code, as they are the same
> failure class observed at different stages of boot. The seventh, the
> protocol negotiation failure in setup_ghcb(), moves to the architectural
> (SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED) pair instead - reason set
> 0 already names this failure, sev_enable() in the decompressor reports
> that pair for a failure of the very same sev_es_negotiate_protocol()
> helper, and a VMM can decode it without knowing Linux's private reason
> set.
> 
> Patch 2 splits the failure paths of do_vc_no_ghcb() and its 32-bit
> counterpart startup32_vc_handler(), reusing the existing GHCB_TERM_CPUID
> and GHCB_TERM_CPUID_HV codes - no new codes needed. The checks that reject
> the #VC before any CPUID work is attempted keep reporting
> GHCB_TERM_VC_FAIL.
> 
> Patch 3 adds GHCB_TERM_CC_BLOB for the invalid-blob-magic checks, leaving
> the sites that genuinely mean "hypervisor does not support SNP",
> including the CC-blob/SNP-enablement discrepancy check in sme_enable(),
> on GHCB_SNP_UNSUPPORTED.
> 
> There is no functional change for a healthy guest: every modified site
> already terminated the guest unconditionally, and only the reported reason
> changes. Hypervisors that decode termination requests will see new codes
> in the Linux reason set; that set is explicitly reserved for exactly this,
> so no hypervisor can have been relying on the old values to mean anything
> specific. The one site that stays in reason set 0 moves from the
> catch-all GHCB_SEV_ES_GEN_REQ to GHCB_SEV_ES_PROT_UNSUPPORTED, which is
> the architecturally defined code for that failure.
> 
> Changes since v2 [2]:
> 
>  - Convert startup32_vc_handler() in mem_encrypt.S, the #VC handler
>    installed by startup_32() on the 32-bit boot path, which was missed in
>    v1 and v2. It writes the termination request to the GHCB MSR by hand
>    and so was still reporting the generic pair via a bare 0x100. Patch 1
>    moves it to GHCB_TERM_VC_FAIL and patch 2 gives it the same CPUID
>    split as do_vc_no_ghcb(): GHCB_TERM_CPUID_HV for a failed
>    sev_es_req_cpuid(), GHCB_TERM_CPUID for the two SEV sanity checks.
> 
>    The reason codes are spelled out as literals there, with a comment
>    naming the macros they are built from: asm/sev-common.h declares C
>    types and cannot be included from assembly. This matches the file's
>    existing practice of hardcoding SVM_EXIT_CPUID as 0x72. Shout if you
>    would rather see sev-common.h made assembly-safe instead.

That seems better, and then you could also fix up the existing hardcoded
numbers.

>  - Patch 2: rather than v2's second fail_cpuid label and an open-coded
>    sev_es_terminate() call in the middle of do_vc_no_ghcb(), track the
>    reason in a local variable so the function keeps a single termination
>    point.
> 
>  - The generic-site count in patch 1's commit message goes from six to
>    seven and the #VC failure count from four to five accordingly.
> 
> Changes since v1 [1]:
> 
>  - Patch 1: drop the new GHCB_TERM_NEGOTIATE code. The protocol
>    negotiation failure in setup_ghcb() now reports the architectural
>    (SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED) pair, which already
>    names that failure in reason set 0 and is what sev_enable() in the
>    decompressor reports for a failure of the same helper. The series now
>    adds three new Linux-specific codes instead of four.
> 
>  - Rebased onto current master, which gained GHCB_TERM_VC_NO_GHCB (13) in
>    commit a7505e93b280 ("x86/sev: Handle DR7 accesses in the #VC handler
>    after GHCB teardown"). The new codes are renumbered accordingly:
>    GHCB_TERM_VC_FAIL is 14, GHCB_TERM_GHCB_SETUP is 15 and
>    GHCB_TERM_CC_BLOB is 16. GHCB_TERM_VC_NO_GHCB names the narrower case
>    of a #VC arriving with no GHCB available and an exit code that cannot
>    be handled in that state; that site keeps its own code and is left
>    alone, and patch 1's commit message now says so explicitly.
> 
> [1] https://lore.kernel.org/all/20261117223257.748178-1-kim.phillips@amd.com/
> [2] https://lore.kernel.org/kvm/20261211184243.149740-1-kim.phillips@amd.com/
> 
> Kim Phillips (3):
>   x86/sev: Report distinct termination reasons for generic requests
>   x86/sev: Report distinct termination reasons in do_vc_no_ghcb()
>   x86/sev: Distinguish CC-blob failures from generic SNP-unsupported
> 
>  arch/x86/boot/compressed/mem_encrypt.S   | 34 ++++++++++++++++++------
>  arch/x86/boot/compressed/sev-handle-vc.c |  4 +--
>  arch/x86/boot/compressed/sev.c           |  2 +-
>  arch/x86/boot/startup/sev-shared.c       | 13 ++++++---
>  arch/x86/boot/startup/sev-startup.c      |  2 +-
>  arch/x86/coco/sev/core.c                 |  2 +-
>  arch/x86/coco/sev/vc-handle.c            |  4 +--
>  arch/x86/include/asm/sev-common.h        |  3 +++
>  8 files changed, 46 insertions(+), 18 deletions(-)
> 
> -- 
> 2.43.0
> 
