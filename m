Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266036;
	b=wWKzTdDt2ASPaRDetFXdQudFWDjeGlgblIkRgLLgieh8wtIRvWmWwAe4mu/+AblU+rGm
	 dudVDaaz6SMK1v+ARl9MzMxM9JoU+UOjm9+LZGcw1UNL9XV0+K1jqobInhK867KYHxf4P
	 n+s2aIGqf64xIGv4w8uxhMV5SlQZ9Uu3RF99MmCoZzbabYmaGui0hpulCjxupE1Wg0oeO
	 PAqNth5YZzjDIopa9M/6N/kpH7hdvozAr5sMxu8nrEBeNyPkVSAQFrN3U5t3KPn51X/nZ
	 O4fLXY3aNRw5CVyee1v+5kMzZJ6BSD1VbvMeTL6+MgmHV4AXZ1a2A3e9qisoxHrg/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266036;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a0AzoGRg+gBKAz76DSxqg6tkHjAapyTNQmiriIa6W7Q=;
	b=dB5vMYrZLi56s3d2YX76Rl6v/RmJ32xL3ttjDj4o46V91KfuEUiHd4TwdbR8OwFIrhoF
	 Jr2pLL1glDPvjrDODo000wNujAaQyN6irWBCN7KixmAwihtPtW8r7N139H6i3dSt/9W32
	 9gOKKznjhAOP53RrF3ZCzwNYzl9hyk/u1nGb1U3iOKLfDXlQ8UXhnAlrgtiJ+pLOmXJ3y
	 l4RyX8Vky5u0mXvoeaEqNOU8a9Rrbye3Y3UtBmtoLhDA/Gvv0Rwu9pMDloXFZslf164CS
	 VMQvNLlFpCRA9lAu9E3qMnroGpKZsHYInyLtcRE4IQWmnVszFhCdyXNXRIe97pI+KvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F61k1cT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22B5606A32E;
	Mon, 14 Dec 2026 16:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F61k1cT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2070E1F01564;
	Mon, 14 Dec 2026 16:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266036;
	bh=a0AzoGRg+gBKAz76DSxqg6tkHjAapyTNQmiriIa6W7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F61k1cT94bf4W19yotE4cQyrbs/u0PZ36tWgZd87MmUOdA3NDX86w0XOcdbU9Bq/I
	 MkUtOc3yrkb4yjL22oM+ix2MwpuCDA/8/OKZu27tB5/+AD2l4rfLEyvv7zR3pUdLun
	 IqljziFM8nRDKqSNoehdwLTyEdUJsFbk+ZXB1eIAgfbary9wFWesLW6aAiTgJkKaOc
	 CsoeaNo+66nvc2kQUKrcBLWVo2vicHzADLqCdXSRIjyDoKiKPwqhyyZdDvwsHJNcCR
	 mTM9SL0/V27mGP1jeNf2qumGdp78Nt6zt+7gdzvcrjHnXVWxMLYZQs2ulkQ4N+Kqdu
	 Mlz3I6+6CebpQ==
Date: Mon, 14 Dec 2026 10:33:47 -0600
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
Subject: Re: [PATCH v2 0/3] Subject: [PATCH v2 0/3] x86/sev: Make guest
 termination reasons identifiable
Message-ID: <ayAaa11ermlSJFFJ@shallyn-amd>
References: <20261211184243.149740-1-kim.phillips@amd.com>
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
In-Reply-To: <20261211184243.149740-1-kim.phillips@amd.com>

On Fri, Dec 11, 2026 at 12:42:40PM -0600, Kim Phillips wrote:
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
>  - Six sites terminate with the generic (SEV_TERM_SET_GEN,
>    GHCB_SEV_ES_GEN_REQ) pair. A #VC the decompressor could not handle, a
>    #VC the running kernel could not handle, a GHCB that could not be set
>    up, and a GHCB protocol negotiation that failed are all reported
>    identically.
> 
>  - do_vc_no_ghcb(), the MSR-protocol #VC handler used before a GHCB
>    exists, funnels every one of its failure paths through a single label,
>    so a CPUID table lookup failure, a failed hypervisor CPUID fallback and
>    a hypervisor lying about SEV being active are indistinguishable.
> 
>  - Both find_cc_blob() implementations report GHCB_SNP_UNSUPPORTED when
>    the Confidential Computing blob they found has a bad header magic. That
>    code otherwise means "the hypervisor does not support SNP", so a
>    firmware or bootloader bug inside the guest's own boot chain looks
>    exactly like an unsupported host - and points debugging at the wrong
>    party.

Thanks, fwiw all three of these look good and useful to me.

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

> The cost of fixing this is low: the Linux-specific reason set
> (SEV_TERM_SET_LINUX) exists precisely so the guest can report codes of its
> own choosing, and the existing GHCB_TERM_* codes already follow this
> pattern for more recently added features such as Secure TSC, SVSM and
> Secure AVIC. These patches extend that convention to the older, more
> generic sites, except where reason set 0 already names the failure.
> 
> Patch 1 replaces the six generic callsites. Five of them move to new
> Linux-specific codes: GHCB_TERM_VC_FAIL and GHCB_TERM_GHCB_SETUP. The four
> #VC handling failures deliberately share one code, as they are the same
> failure class observed at different stages of boot. The sixth, the
> protocol negotiation failure in setup_ghcb(), moves to the architectural
> (SEV_TERM_SET_GEN, GHCB_SEV_ES_PROT_UNSUPPORTED) pair instead - reason set
> 0 already names this failure, sev_enable() in the decompressor reports
> that pair for a failure of the very same sev_es_negotiate_protocol()
> helper, and a VMM can decode it without knowing Linux's private reason
> set.
> 
> Patch 2 splits do_vc_no_ghcb()'s failure paths, reusing the existing
> GHCB_TERM_CPUID and GHCB_TERM_CPUID_HV codes - no new codes needed. The
> two checks that reject the #VC before any CPUID work is attempted keep
> reporting GHCB_TERM_VC_FAIL.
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
> 
> 
> Kim Phillips (3):
>   x86/sev: Report distinct termination reasons for generic requests
>   x86/sev: Report distinct termination reasons in do_vc_no_ghcb()
>   x86/sev: Distinguish CC-blob failures from generic SNP-unsupported
> 
>  arch/x86/boot/compressed/sev-handle-vc.c |  4 ++--
>  arch/x86/boot/compressed/sev.c           |  2 +-
>  arch/x86/boot/startup/sev-shared.c       | 14 +++++++++-----
>  arch/x86/boot/startup/sev-startup.c      |  2 +-
>  arch/x86/coco/sev/core.c                 |  2 +-
>  arch/x86/coco/sev/vc-handle.c            |  4 ++--
>  arch/x86/include/asm/sev-common.h        |  3 +++
>  7 files changed, 19 insertions(+), 12 deletions(-)
> 
> -- 
> 2.43.0
> 
