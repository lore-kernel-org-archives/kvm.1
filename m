Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612381;
	b=Jv5LK7AI9pZWuamosaBUuXSM49zfmqona2kM2ixUxte0OgYfaAjD7OKTPx8UeYemQjv2
	 1gS5k7ltbnBCJZkfGsOeOldFdvU1nS1+z6ulpM/3uJ9ESvvXOEeOXCSnSK7XfycGIXzMZ
	 Qr6PhziDd+6DL+ilAEtBbOVDjRbTuIvkuSNEXmnYLoV7Ysz5iLjMP2atZmu4C5iQkXEsc
	 7hYjcYyxSsorT+2NISsvKw+8LO+TU7XHZ8dTMf8r82GEDCcMDyoKBtTR06EuAwlDLIOkh
	 j+Zlci/rruDzUjp/ubUuqD6/fUD/+RONNcbI2nn9KToSGq1GhpIsVpfV8UfErB+KvEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612381;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=72V3rK5xZ8gB2lhRdbBxYrgZU4d8u4OcTvpX+d5Lelk=;
	b=W0jfNoe3o/haYYw5XgOzr+5oD0Nr+DelOzxfm2OgXMduT2SgeHdv0uQoevRRCMKzcdvA
	 peCq9b1wGGAyBNs3J/ov/Dc4mNS/rzAQ2DCqCSWcWcQ3lRY53gelFEjLZu78Jm10j/NSc
	 ADjjGyRHXNgLIDGL5MqpS8oaxnKZPD+HKNf3FI9Mws9u3y0bWjj0rEpUe5RTUu7AE2GiX
	 0+bd0kLWz8ds1XBfJuFZeEnaqZekICwj6WJgMB4AjJPYENOHk9LiKq4fFvPD6+bjAbnYE
	 B+Gakcz2wmhToT6V53kJ70k+hBKaZvLBubOZP+g2Qyrwjvt5Aa24XPYe+Smw9IPb69g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="EAU//z9c";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I6pxHuba;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F52606A685
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F52606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EAU//z9c;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I6pxHuba
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612379;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=72V3rK5xZ8gB2lhRdbBxYrgZU4d8u4OcTvpX+d5Lelk=;
	b=EAU//z9ca3cs5bofUS2GAtG3RvlUuDnlyx4NX5qFxMnnF4MP9MxixiTZCE1OuxasRejyEG
	PKNO4i5n/U3cvRBszUpLE+xlnk5bgwBYL/TK09xemv89uGYs4j9xhbvNpZFNxNny4qJK3W
	yPpUixnUU5eqUS8Q3nUbn2bSY1GOD9w=
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-3upEkB7uMaafs7S-G_CAtw-1; Fri, 18 Dec 2026 16:46:17 +0000
X-MC-Unique: 3upEkB7uMaafs7S-G_CAtw-1
X-Mimecast-MFC-AGG-ID: 3upEkB7uMaafs7S-G_CAtw_1797612377
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1652800a12.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:46:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612376; cv=none;
        d=google.com; s=arc-20260327;
        b=CIPKGxvgYTOfY+WzeXanGExNMxDF/4/Tmtaz6jX4QFvtDWcNVBbHpshJtfrKBmBk4X
         DlWn4n2kTI0kT7M76K8WLgH9G8ZlIVTYZY6QsqX62NmaghlsgydsJ0juYNDvYs4KuxK7
         JoliZ+rTDontBf0gXGtHr0Pig8JMK2SRrg4mbCfIKZnyfQMEHf3kmZKA1aeaCJI78v8i
         ZrLVvjrOnG3CMLcoQNWF/mIUPLb5+YxlE6owvEOM8bLw6tgFDnGKHLbVj7xC/PEMX5S3
         zkFeU4Y9QL2fWPHbQ7W9hAx7O7bifgLCRPlr6CYDsNsFvlaWWGwhZ7/wscTOHOU8x1Bs
         VTaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=72V3rK5xZ8gB2lhRdbBxYrgZU4d8u4OcTvpX+d5Lelk=;
        fh=qaYm4b6GKYlZ0T3gtLZ7fjEfCEC8jMv5XzYe6fOhw1Y=;
        b=MqjK9SQyAtlmqMKpXRsWe2ovJoW0NWnNFXlXSX3+KM3ivZhw9JroHm1nHHEAYXZSt1
         CoJaadbTh+Mo0HdfHSLIifRa6fZcV8TRScUJWxRAaqKYC+ivRBfin7y46LwQhhgkQSN9
         6BbLRiW0dhanxolK2HUv2boW0vInMy2/GZDBB5EVyLFQwyTybS0TcXTJ6tMrqU6+k+Vf
         sJtpI0VCBugqETH7m7gu1NAWZA8iROWk8QjfNmccyNKyyx+aetIe+M69N4MPENVDaJ3W
         XZ46kJksZV4w2YZPkRCHMaED+TZQi5IspQtQzfWGxgfB34JSTeIskKd7lwv2WMY3X8hL
         axlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612376; x=1798217176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72V3rK5xZ8gB2lhRdbBxYrgZU4d8u4OcTvpX+d5Lelk=;
        b=I6pxHubaTIIrPc5vc61UyGk/8Rvx/i/M1otfh/CyEPOz/7ofuI6i839z5SAc+mgpfc
         jAXDZEFAkxXpPURZEipAU7CUV6EvjKQHnwAs0ZnJF2T5iAn8S76gECid0KAoiMrmTIKK
         YnD5A3n4R1uT+2CaGvYLnyYSQG4x3vBBUtH3Rnki/E6/8qrymEgmeDqv9BA+6Ksn/k2s
         u+P5w0VCgz4aml6N9hvly4iPzYEmJ4Uoahe5xV+CS1l79EX/l/jAS4/MVshNn4S6Yfli
         LVG1IgCIa1TIjPLhVcqdc1fgR6tFo3MCHfxiDz6mMVOYMdDwiVBdGRP4ACn13yD+oIyh
         j/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612376; x=1798217176;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72V3rK5xZ8gB2lhRdbBxYrgZU4d8u4OcTvpX+d5Lelk=;
        b=2vQ1f1RM3+xSxcVCkp+TUT3m1PhP4+oxmctXvP+L9DFXgpeASrhMBE3j1WhLoZ69B5
         GSbUEJAkPqGByXN+51RMSJbE5n72EUjMt5E03eDnDIevv5M2gZU9/OeV3zcXOSwMIKf+
         zOcYybPdWpdRnna5mMHxtML92Q8zDE5tci+S6VpS4xF6CR2B7/4NngtpuXDoxCxn/rww
         ujdOsaMZNphYyWZ8zzT509t4kYEisEBjN6lXliWsnOx7cL3axYQxpBaqf9E9fuOs4CvF
         cN2MLZ65U0HcMd5N92mSwia889iHJ0eJJLJLLoJ7ovB8cqzqG2eDktY8qdiSlM6siAaL
         t5Dg==
X-Gm-Message-State: AB4q+uFXKzXDfs1AqkAiuvX2AeNyh+HqYa9V+AK6lNdyDogjAmB7YRMc
	G0I7+UVi/SJns5GBUxHSGt6gNnHFO93jZR3uhlgBQ5wu/csHnhq7fKdjtooJEquqCnTTk1VyXDh
	XQlhCwNX4ZZFEkdXDixeeZNkCl0mu2L3tXCwbhhUaftqNqZHCzL6eA+AUUb5OXWir/q2QuOuX2v
	dI3lCMICXVgc5ri68kms2Bowf/AyYc
X-Gm-Gg: AZFdTZd73dRPHwKFveOI7Q9cqa7blx41tXZVNVguRFyp0sgb+xXxqT6Uwt7R+lREhqR
	FISqn8230RgLCyZu0Wgk+J6pNAB7xARVmHoksocz/Lr5YZrsB4J6y7BxZDRoJBh6zhTupJNSq1t
	lNBl6dUhlrVpRIEYEeDykFDXJLPH//+kFyOVQxLAcKmIX7mMgFa8WLK+qYK+mjS8Iaa7UrOefnT
	IitGug0F57Ewg5ihGLBKXr+rYbnPCWnVBzKT58d7AoET2L1KxMqUk1PUqKoVRRRG/b3frr6HdRr
	lb/VQaQrO1CuEX/x4lIFuMTqtoXRGo4=
X-Received: by 2002:a05:6a20:7d99:b0:423:16f:7548 with SMTP id adf61e73a8af0-429e89a713fmr5708427637.53.1797612376458;
        Fri, 18 Dec 2026 08:46:16 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:423:16f:7548 with SMTP id
 adf61e73a8af0-429e89a713fmr5708402637.53.1797612375920; Fri, 18 Dec 2026
 08:46:15 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-3-seanjc@google.com>
In-Reply-To: <20261216042525.65520-3-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:46:04 +0100
X-Gm-Features: Aa3M54otcXVzbI9JKaacYDNYOHp6uxrcBKA_L-kyQM77gXwZkMRVRNyzrCCQxcc
Message-ID: <CABgObfYhvh0608M-R5NRTVMohj6a7ySOxkDpq-PQ+SeP7NfR3Q@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: x86: Misc changes for x86
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> I know I said "we probably don't need to do a fixes only cycle like arm64=
", but
> as I was typing up these pull requests, I realized I basically ended up d=
oing
> that this cycle.  Doh.  On the bright side, it's kinda neat having so man=
y
> unique contributors.
>
> Anyways.  Fixes.  Lots of them.
>
> This will conflict with the 'mmu' and 'vmx' requests due to the
> s/WARN_ON/WARN_ON_ONCE.  Details in those requests, though the conflicts =
should
> be straightforward.
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-misc-7.5
>
> for you to fetch changes up to 6aadc7e0642e1d8355eff8d9f2cc43e9b5261312:
>
>   KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before mutating state=
 (2026-12-03 09:46:14 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM x86 misc changes for 7.5
>
>  - Fix an off-by-one goof when handling KVM_CAP_MAX_VCPU_ID.
>
>  - Fix even more EFER LMA and SVME issues.  Most notably, inject a #GP if=
 the
>    guest attempts to illegally clear SVME instead of synthesizing a SHUTD=
OWN,
>    which proved to be woefully insufficient.
>
>  - Guard all runtime WARNs with ONCE, and ratelimit all runtime printks.
>
>  - Fix a flaw in KVM's x2APIC hotplug hack where KVM would fail to apply =
the
>    hack to a vCPU with a lower numeric vCPU ID than its alias.
>
>  - Fix several bugs in KVM's handling of CR3 loads on nested transitions.
>
>  - Add support for virtualizing Linear Address Space Separation (LASS).
>
>  - Fix a pile of misc bugs.
>
> ----------------------------------------------------------------
> Alejandro Jimenez (2):
>       KVM: x86: Prefer exact vCPU ID matches for physical APIC map aliase=
s
>       KVM: selftests: Test exact vCPU ID matching for aliased xAPIC IDs
>
> Amirmohammad Eftekhar (1):
>       KVM: x86: Ratelimit all I/O APIC and local APIC kernel log messages
>
> Binbin Wu (1):
>       KVM: x86: Add an emulator flag to differentiate branch targets from=
 fetches
>
> Bruno Produit (1):
>       KVM: x86: Cancel PIT timer on failed creation
>
> Daolong Zhang (1):
>       KVM: x86: Validate all KVM_SET_VCPU_EVENTS inputs before mutating s=
tate
>
> David Woodhouse (1):
>       KVM: x86/xen: Don't block memslot updates while halted in SCHEDOP_p=
oll
>
> Dmytro Maluka (4):
>       KVM: selftests: Fix treating KVM_CAP_MAX_VCPU_ID as inclusive
>       KVM: x86: Fix off-by-one in max_vcpu_ids bounds checks
>       KVM: selftests: Improve bsp_vcpu_id and max_vcpu_ids out-of-bound t=
ests
>       Documentation: KVM: Clarify that KVM_CAP_MAX_VCPU_ID is exclusive
>
> Ingyu Jang (1):
>       KVM: x86: Move PIT existence checks into the PIT ioctl helpers
>
> Jiaming Fan (2):
>       KVM: x86: Reevaluate pending interrupts when hardware-disabling the=
 local APIC
>       KVM: selftests: Add a test for ExtINT latched while LVT0 is masked
>
> Laurian Iacob (1):
>       KVM: x86: Fix spelling typo 'RECIEVED' to 'RECEIVED'
>
> Matthew Leach (1):
>       KVM: x86: Reevaluate pending interrupts when unmasking an LVT entry
>
> Pablo Azuaje (1):
>       KVM: x86: Initialize the PIO bounce buffer on PIT control-port read=
s
>
> Paolo Bonzini (1):
>       KVM: nVMX/nSVM: check unconditionally whether CR3 is valid
>
> Peng Hao (1):
>       KVM: x86: Reject KVM_CREATE_VCPU when the host TSC frequency is unk=
nown
>
> Sasha Levin (1):
>       KVM: x86: Compute the max guest TSC frequency from the current tsc_=
khz
>
> Sean Christopherson (19):
>       KVM: x86: Reset MMU back to the root MMU when leaving guest mode
>       Revert "KVM: x86: Skip EFER vs. guest CPUID checks for host-initiat=
ed writes"
>       KVM: x86: Treat EFER.LMA, not EFER.LMA, as an EFER MMU role bit
>       KVM: x86: Reject clearing EFER.SVME via KVM_SYNC_X86_SREGS if L2 is=
 active
>       KVM: nSVM: Synthesize #GP instead of SHUTDOWN if L2 attempts to cle=
ar EFER.SVME
>       KVM: x86: Recompute EFER.LMA instead of inheriting the current valu=
e on EFER writes
>       KVM: selftests: Update nSVM EFER test to expect #GP when clearing S=
VME in L2
>       KVM: selftests: Expect failure when trying to set EFER that violate=
s vCPU model
>       KVM: x86: Convert WARN_ON(preemptible()) to lockdep assertion
>       KVM: x86: Convert all runtime WARNs to ONCE variants
>       KVM: VMX: Update EOI bitmaps even if APICv is (temporarily) inhibit=
ed
>       KVM: x86: Switch to vmcs01 to update EOI exiting bitmap on-demand i=
f L2 is active
>       KVM: x86: Consolidate invocations of kvm_x86_ops.load_eoi_exitmap()
>       KVM: x86/hyperv: Explicitly reject VP Assist Page reads if cache wa=
s clobbered
>       KVM: nSVM: Pre-check current (L2's) CR3 during KVM_SET_NESTED_STATE
>       KVM: nSVM: Mark CR3 as dirty when loading CR3 on nested transitions
>       KVM: x86: Consolidate nVMX vs. nSVM logic for loading CR3 on nested=
 xfer
>       KVM: x86: Initialize MMU+PGD before loading PDPTRs on nested transi=
tions
>       KVM: x86: Acquire SRCU read lock in KVM_SET_SREGS[2]
>
> Shivansh Dhiman (1):
>       Documentation: KVM: x86: Update nested live migration status on AMD
>
> Sohil Mehta (2):
>       KVM: x86: Use linear_read_system() to read the TSS I/O bitmap
>       KVM: selftests: Extend set_sregs_test to cover LASS
>
> Yosry Ahmed (3):
>       KVM: x86/pmu: Recalc PMC emulation when deferring counter reprogram=
ming
>       KVM: x86/pmu: Always defer PMU reprogramming on SVM nested transiti=
ons
>       KVM: selftests: Set EFER.SVME via KVM_SET_SREGS in svm_pmu_host_gue=
st_test
>
> Zeng Guang (3):
>       KVM: x86: Add LASS violation checks during instruction emulation
>       KVM: VMX: Implement LASS violation check
>       KVM: x86: Virtualize LASS and advertise support to userspace
>
>  Documentation/virt/kvm/api.rst                     |  13 +-
>  Documentation/virt/kvm/x86/errata.rst              |   9 +-
>  .../virt/kvm/x86/running-nested-guests.rst         |  16 +-
>  arch/x86/include/asm/kvm-x86-ops.h                 |   1 +
>  arch/x86/include/asm/kvm_host.h                    |   7 +-
>  arch/x86/kvm/cpuid.c                               |   1 +
>  arch/x86/kvm/emulate.c                             |  28 ++-
>  arch/x86/kvm/hyperv.c                              |  11 +-
>  arch/x86/kvm/i8254.c                               |  29 ++-
>  arch/x86/kvm/ioapic.c                              |   4 +-
>  arch/x86/kvm/irq.c                                 |   4 +-
>  arch/x86/kvm/kvm_emulate.h                         |   4 +-
>  arch/x86/kvm/lapic.c                               |  35 +--
>  arch/x86/kvm/mmu.h                                 |   2 +-
>  arch/x86/kvm/mmu/mmu.c                             |   2 -
>  arch/x86/kvm/mmu/tdp_mmu.c                         |   4 +-
>  arch/x86/kvm/msrs.c                                |  55 +++--
>  arch/x86/kvm/pmu.c                                 |   1 -
>  arch/x86/kvm/pmu.h                                 |  32 ++-
>  arch/x86/kvm/regs.c                                |  48 +++-
>  arch/x86/kvm/regs.h                                |  14 +-
>  arch/x86/kvm/svm/avic.c                            |   2 +-
>  arch/x86/kvm/svm/nested.c                          |  66 ++----
>  arch/x86/kvm/svm/sev.c                             |   2 +-
>  arch/x86/kvm/svm/svm.c                             |  27 +--
>  arch/x86/kvm/svm/svm.h                             |  18 +-
>  arch/x86/kvm/vmx/main.c                            |   1 +
>  arch/x86/kvm/vmx/nested.c                          |  66 ++----
>  arch/x86/kvm/vmx/posted_intr.c                     |   2 +-
>  arch/x86/kvm/vmx/sgx.c                             |   3 +-
>  arch/x86/kvm/vmx/vmx.c                             |  80 ++++++-
>  arch/x86/kvm/vmx/vmx.h                             |   3 +
>  arch/x86/kvm/x86.c                                 | 136 ++++++------
>  arch/x86/kvm/x86.h                                 |   2 +-
>  arch/x86/kvm/xen.c                                 |   8 +
>  tools/testing/selftests/kvm/Makefile.kvm           |   2 +
>  tools/testing/selftests/kvm/include/x86/apic.h     |   1 +
>  .../testing/selftests/kvm/include/x86/processor.h  |   2 +
>  .../selftests/kvm/x86/apic_id_routing_test.c       | 217 +++++++++++++++=
++++
>  .../selftests/kvm/x86/max_vcpuid_cap_test.c        |  17 +-
>  .../selftests/kvm/x86/pic_lvt0_extint_test.c       | 241 +++++++++++++++=
++++++
>  tools/testing/selftests/kvm/x86/set_boot_cpu_id.c  |   4 +-
>  tools/testing/selftests/kvm/x86/set_sregs_test.c   |   3 +
>  .../selftests/kvm/x86/svm_nested_efer_test.c       |  94 ++++----
>  .../selftests/kvm/x86/svm_pmu_host_guest_test.c    |  31 ++-
>  45 files changed, 963 insertions(+), 385 deletions(-)
>  create mode 100644 tools/testing/selftests/kvm/x86/apic_id_routing_test.=
c
>  create mode 100644 tools/testing/selftests/kvm/x86/pic_lvt0_extint_test.=
c
>
