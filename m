Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595711;
	b=AWJWa9lwXZv8TMhG/QMrlAe+mrilGFLUywtFHwZWoh8WHyGSC8RGZCrYGNg4o19fHglI
	 iJi/GNv0qV5C9/ruVj4z6LKlNe3Ya3EsZkxaIzamOnifh2n84pI3yxTPVD9KxdWP6s3/c
	 F3d8NXX1WSebsUyFDUkIzxhG1IQJ6fSaSLtS3oRvvGf7qtF59v9PbMzP9zF95r8bYA4ST
	 TBPiKar6myZv+ZZMtGE3rC8aHHlWe5JoytnGKK0gN/Sy8jCCHZHdLH0/j690X4GoEFH00
	 le7S/NF+9OSZG3z9tVNjR2sBmK7woKxA6nMdkNbDOO3kJIPRi7/r5r9gXPMbJCMLAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595711;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=lxOSENN/d1n29VjKWPZoudow6opnkiSHzkA+/R27Rqg=;
	b=wzmHMHrMFTFgnlii3fOZv0yflqwJ9O/d4BGM5sCb68p1EAssrKW6gfYWzYBtcB4nMMwN
	 IhGuc4GIBDBhHQAsvroqeZhwrr/lzxfsr+ebvSrWmiXqoP5rxWertlP4UCHVlLnV++8kf
	 qxSTFoMM29ZI/5MX66fTOZ2iFDjgTqJZLnC+QoMVqp4x21HZ7dAuCtIAGBVw8YDnLsnQ7
	 Jl9XSrDzYyRhcUSgz56sQ7oNQuPwAFVocZc4AHBkwdd2298blDKQ8Y9czXaTUt3YBkbhc
	 n8py4T47TxnjF9YveUzAhSXIXccOlrUxSREEhJonadofcDBC3obdOVa2wohWzPiN2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=ZUXc5skM;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC8D606A31F;
	Sun,  6 Dec 2026 22:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=ZUXc5skM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595707; x=1796854907;
	bh=lxOSENN/d1n29VjKWPZoudow6opnkiSHzkA+/R27Rqg=;
	h=From:Subject:Date:Message-Id:To:Cc:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ZUXc5skMhdSB/LgSRq30HBwcAdw0uSg4/jSito4Qi2LHGYL2cgfQPvxkBVfTr7Sn9
	 cAgcAQrBgKnOl2yHIBjkxJw/luvsRW03KrrRFfuGu5vWLizQl0CDeLuB8llpTkdW24
	 Iqt6MJfA7ZVGVDDjRO5rsNs5GHR0dcvydUGxVZAUH/eppxpb2fjnZ3GJHDQXzrxoi6
	 M3pfHjbRKArtiwnv793mhhl5clcAmBkFozOB1x728iTjvrF2uGbOdpYei/cFgP6FIQ
	 m5TDICQ/6gvBKziE1J5s3+USfaj0QJp81mwwEEAXmkxt/xC2SjB8XkAL5tdMOoEiyW
	 EmRUn7LRIAOTA==
X-Pm-Submission-Id: 4jjKTG2QyDz2ScNj
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: [PATCH v2 00/10] KVM: nVMX: Supervisor shadow-stack control for
 nested EPT and CET with eVMCS
Date: Sun, 06 Dec 2026 23:21:14 +0100
Message-Id: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MQQ7CIBCF4as0rMUAKS266j1MF5aZtrMBw1TUN
 Nxd7Nrl/5L37YIxEbK4NrtImIkphhrm1Ai/3sOCkqC2MMp02qhWBuQNQTKzVP3FIYBvwTpRD4+
 EM70P7DbWXom3mD6HnfVv/ctkLZW0PaDqZusmMw0Jn8wvWs4+QuXGUsoX1FcldqkAAAA=
X-Change-ID: 20261204-nested-sss-0798eddc4d58
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=11559;
 i=dennis@reusswig.codes; h=from:subject:message-id;
 bh=yE0QHpK7zIORMgi4uyDA10uWZhK3ksWmU6v9+rZeU6Q=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/i8PI2RkgzDzZ7/Y9SojgfVEsHswF8KmPnJ
 Ofjs50j9A6JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf4gAKCRBgbnKEZUxr
 ggllD/9SU+4FeuaA8m0vYG8P/ODS2LKaVCJQplzrI4qs5vGq7mZ8kx1xG5uT5j6Exx8z1dXmngu
 zTevUBcT+8cvaQ7jbKgO56P/GZjg4sR1P6MiS6FPXYnKGmII3e8kPwgA///dVz5llmL54BqrQNo
 zUL2gkeL9QVdMOIwQ0aJ48/zHByeYhAxzX5h4A0caEQgBHnRQKDNd1BGEZBxIX/cp3YPzMsprZU
 HgWXwp7qGhJAy3RSUXhqlXjsVfZFdMdcwpw9bmbXjf0xojvM3tixs4Rdtnirlc1TY//J5m3PeFD
 OqnElXvaO4SFug4Ndzh6qrskzbqAFhy246g1x5yAyXSbf8yQVDIyX3jQ55MtOSgS7VeX1lF3fVP
 T1z9WWxGJcx9TezpEU92cgmI6qm/Fcou/pzL+7O5KHj+JXKKRwhttDJcSgf67+wMELJC+CTj8+v
 YPnaquI+S+TQlZTc81RIi/tK3ckx9DYQ9OMc4kl5JCFm9qWw8euyDpwgKP3MUxVpBl04Qu+nIKY
 x7479Eot5xHLfVDxzQgGFL//aGe+2j9FJ0ZTFNaaOrw6zbOtK0970BMrL3Lov+afqKqV/fnJeA+
 Irig9TByGS/9y/OyvS0bIgEo4vh7tC2SnJkXpwSqGtZv6WwCZNeoqcA7ei0X4Ej/UhUqQv5XWuV
 xmEOKadNFQ1Blhg==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Windows 11 guests with Hyper-V enabled (virtualization-based security,
HVCI, Credential Guard, WSL2) stopped booting on Intel hosts with 7.2;
they end in Automatic Repair [1][2].  Proxmox VE hides MBEC from L1
for older machine versions as a mitigation [4].

The trigger is commit 606ddbfb4c02 ("KVM: nVMX: advertise MBEC to
nested guests").  Hyper-V appears to enable CET for its guests only
when it is offered MBEC (or GMET): without the series, Windows boots
with vmx-mbec=off, and also with MBEC but without CET
(cet-ss=off,cet-ibt=off).  With CET, Hyper-V needs two things that KVM
does not provide to L1:

1. Supervisor shadow-stack control for EPT (IA32_VMX_EPT_VPID_CAP bit
   23, EPTP bit 7, EPT bit 60).  KVM never advertised it.

2. The VM-entry and VM-exit controls that load CET state.  KVM offers
   them, but with the enlightened VMCS nested_evmcs_filter_control_msr()
   removes them, and the CET fields of the eVMCS are not wired up.

This matches the report: vmx-mbec=off boots, hv-evmcs=off alone does
not.  AMD hosts are not affected: Windows with VBS and GMET boots on
7.2 and kvm-x86/next on a Zen 3 host.

Which patches a configuration needs:

- without enlightened VMCS: patches 2 to 6;
- with enlightened VMCS (hv-evmcs, or implicitly via hv-passthrough):
  patches 1 to 6.

Patch 1 is first because it is small and independent of the MMU work,
but on its own it does not make Windows boot; it carries a Fixes tag
because it is half of the fix for eVMCS users.

The series:

- Patch 1 lets L1 use the CET entry/exit controls and fields with
  eVMCS.
- Patch 2 moves the A/D tracking type of TDP SPTEs from bits 60-61 to
  bits 56-57, because the CPU interprets bit 60 as the supervisor
  shadow-stack permission when EPTP bit 7 is set.  This is the only
  layout change and is meant to have no functional effect.
- Patch 3 passes the shadow-stack bit of EPT violations to the MMU as
  PFERR_SS, as Paolo suggested in the report thread.
- Patch 4 makes the MMU treat bit 60 like the writable bit (write
  protection, unsync, dirty logging, TLB flushes), since it lets the
  guest write the page with shadow-stack accesses.  A software bit
  (MMU-SSS, bit 59) plays the role of MMU-writable for it.
- Patch 5 implements supervisor shadow-stack control in the nested EPT
  walker, with two new role bits, and reports exit qualification bits
  13 and 14 to L1.
- Patch 6 advertises the capability and accepts EPTP bit 7.
- Patches 7 to 10 add selftests: the SSS rules of the walker and of
  KVM's shadow pages for L1 huge pages, MBEC supervisor and user
  fetches, and the VMX capabilities that L1 needs for CET with MBEC,
  with and without eVMCS.  The last one fails without the series.

With CET, Hyper-V does not boot unless the capability is offered, but
it did not set EPTP bit 7 in any of my runs.  KVM cannot advertise the
capability without implementing it, hence patches 2 to 5; the Windows
boots exercise the capability and the eVMCS part, and the enforcement
is covered by the selftest of patch 8.  For the same reason none of the
v2 changes, which all act only with EPTP bit 7, are reached by Windows;
the v1 Windows results below still hold, and the main Windows boot was
repeated with v2.

v1 had a permission aliasing bug for L1 huge pages, found by Sashiko:
KVM's direct shadow pages did not record the bit 60 grant, so L1 huge
pages that differ only in bit 60 shared 4K shadow pages, and L2 could
make supervisor shadow-stack accesses through a mapping without bit
60.  It is fixed in v2, and the selftest of patch 8 now covers it.

The VMM has to pass bit 23 of IA32_VMX_EPT_VPID_CAP to L1.  QEMU drops
EPT capability bits it does not know, so with QEMU 11.1.4 the series
alone is not enough; the QEMU patch that adds the "vmx-ept-sss"
property (depending on cet-ss) is at [5].

Testing, base kvm-x86/next cbe54fc3462b vs the series:

Intel Core i7-13700K, QEMU 11.1.4 with the property added, OVMF
2025.11 with Secure Boot, swtpm 0.10.1, -cpu host:
- Windows 11 Pro 25H2 (26200) with VBS, HVCI and WSL2: base fails,
  the series boots with eVMCS on and off; 5 of 5 in-guest reboots;
  Alpine runs in WSL2.  The series with an unmodified QEMU still
  fails, as expected.  (v1; v2 repeated the VBS/HVCI boot.)
- Windows 11 Enterprise evaluation (26300): Credential Guard and HVCI
  running.  (v1)
- Linux L1 running an L2 and KVM selftests inside L1.  (v1)
- KVM selftests and kvm-unit-tests vmx with default parameters: same
  results with and without the series apart from the new tests, for
  all 93 x86 selftests.  With kvm_intel ept=0, the nested, MMU and
  Hyper-V selftest subset and kvm-unit-tests vmx give the same results
  as without the series; with mbec=0 and enable_apicv=0 the subset has
  no failures.
- KASAN, PROVE_LOCKING and DEBUG_ATOMIC_SLEEP kernel: the selftest
  subset passes, no reports.
- Negative tests: supervisor and user fetches under MBEC fault as L1
  configured them, with and without the series.  Restricted supervisor
  shadow-stack accesses cause EPT violations as L1 configured them,
  also through a 2M L1 leaf whose region is mapped a second time with
  bit 60 (fails with v1), and after L1 clears bit 60 in a used 2M leaf.
  Without the series L1 cannot enable supervisor shadow-stack control
  at all.  The 7.2 bug over-restricted L2 and did not let it bypass
  L1's EPT permissions.
- A shadow-stack read (RET) from a never-written page completes; with
  v1 it faulted forever.  Without EPTP bit 7 the same read completes
  at CPL 0 with and without the series, and at CPL 3 without the
  series; with the series it also completes at CPL 3 with EPTP bit 7.
  Shadow-stack writes show up in the dirty log, also after it was
  fetched and cleared.

AMD Ryzen 5 5600G (regression check for the shared MMU code), with
v1: Windows with VBS and GMET boots with and without the series; KVM
selftests the same, also with kvm_amd npt=0, avic=0 and gmet=0.

Not tested: Windows Sandbox; the host lockup reported on a Xeon 6426Y
while testing the MBEC series [3] (not reproduced on my hardware); the
missed TLB flush that MMU-SSS prevents (patch 4) needs a race between
dirty logging and write-protection for shadow paging, which the
selftests cannot force.

There is no Cc: stable.  The series changes the SPTE layout and is
large for a backport; if a minimal fix for 7.2.y is preferred, I am
happy to prepare one, for example not offering MBEC to L1 when
supervisor shadow-stack control cannot be offered.

Thanks to Panayotis Katsaloulis for the report, to Paolo for the
PFERR_SS pointer, and to Sashiko for the review of v1.

[1] https://lore.kernel.org/kvm/58dcd595e3187d335e103a042d196cb7@panayotis.com/
[2] https://bugzilla.suse.com/show_bug.cgi?id=1277716
[3] Earlier report while testing the MBEC series (Xeon, host lockups,
    -cet-ss,-cet-ibt workaround): https://lkml.iu.edu/2605.2/05048.html
[4] Proxmox mitigation hiding MBEC from L1 for older machine versions:
    https://lore.proxmox.com/all/20260713124025.121154-4-f.ebner@proxmox.com/
[5] https://lore.kernel.org/r/20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes

---
Changes in v2:
- Patch 3: update the permission_fault() comment, EPT violations now
  provide the SS bit.
  https://lore.kernel.org/kvm/sashiko-outbox-248797@kernel.org/
- Patch 4: add the software SPTE bit MMU-SSS (bit 59), set with bit
  60, so that write-protection for shadow paging still flushes TLBs
  after dirty logging cleared bit 60; MMU-writable cannot be used
  because fast_page_fault() makes MMU-writable SPTEs writable.  Skip
  the second atomic in __rmap_clear_dirty() if bit 60 is clear.
  https://lore.kernel.org/kvm/sashiko-outbox-248811@kernel.org/
- Patch 5: add role.sss_access for direct shadow pages: v1 shared the
  4K shadow pages of L1 huge pages that differ only in bit 60.
  https://lore.kernel.org/kvm/sashiko-outbox-248812@kernel.org/
- Patch 5: fault in supervisor shadow-stack accesses under EPTP bit 7
  like writes, so that a shadow-stack read from a read-only host page
  (zero page, KSM, CoW) no longer faults forever.
  https://lore.kernel.org/kvm/sashiko-outbox-248809@kernel.org/
- Patch 5: FNAME(sync_spte) and FNAME(prefetch_gpte) use the EPTP bit
  7 setting of the shadow page, not of the active root.
  https://lore.kernel.org/kvm/sashiko-outbox-248812@kernel.org/
- Patch 7: add __vm_get_pte() and declare __tdp_map().
- Patch 8: new cases for huge pages with and without bit 60, bit 60
  cleared in a used huge page, shadow-stack reads from a never-written
  page (supervisor with and without EPTP bit 7, and CPL 3), and
  shadow-stack writes in the dirty log; TAP output.
  https://lore.kernel.org/kvm/sashiko-outbox-248798@kernel.org/
- Patch 9: user-mode instruction fetches, which also fail if MBEC is
  not enabled in vmcs02; TAP output.
  https://lore.kernel.org/kvm/sashiko-outbox-248803@kernel.org/
- Patch 10: take the expectations from the host's VMX capability MSRs
  and skip if they cannot be read; TAP output.
  https://lore.kernel.org/kvm/sashiko-outbox-248806@kernel.org/
- Link to v1: https://lore.kernel.org/r/20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes

---
Dennis Reußwig (10):
      KVM: nVMX: Allow CET entry/exit controls with enlightened VMCS
      KVM: x86/mmu: Move TDP A/D tracking type to SPTE bits 56-57
      KVM: VMX: Report shadow-stack accesses in EPT violations as PFERR_SS
      KVM: x86/mmu: Handle the EPT supervisor shadow-stack bit like a write bit
      KVM: nVMX: Shadow supervisor shadow-stack control of nested EPT
      KVM: nVMX: Advertise supervisor shadow-stack control for nested EPT
      KVM: selftests: Add helpers for nested EPT shadow-stack and MBEC tests
      KVM: selftests: Add nested EPT supervisor shadow-stack test
      KVM: selftests: Add nested EPT mode-based execute control test
      KVM: selftests: Check VMX capabilities for CET in L2 with MBEC

 Documentation/virt/kvm/x86/mmu.rst                 |   9 +
 arch/x86/include/asm/kvm_host.h                    |  34 +-
 arch/x86/include/asm/vmx.h                         |   5 +
 arch/x86/kvm/mmu.h                                 |  15 +-
 arch/x86/kvm/mmu/mmu.c                             |  70 ++-
 arch/x86/kvm/mmu/paging_tmpl.h                     |  96 +++-
 arch/x86/kvm/mmu/spte.c                            |  34 +-
 arch/x86/kvm/mmu/spte.h                            |  67 ++-
 arch/x86/kvm/vmx/common.h                          |   3 +
 arch/x86/kvm/vmx/hyperv_evmcs.c                    |  24 +-
 arch/x86/kvm/vmx/hyperv_evmcs.h                    |   6 +-
 arch/x86/kvm/vmx/nested.c                          |  52 +-
 arch/x86/kvm/vmx/vmx.c                             |   4 +
 tools/testing/selftests/kvm/Makefile.kvm           |   3 +
 .../testing/selftests/kvm/include/x86/processor.h  |   7 +
 tools/testing/selftests/kvm/include/x86/vmx.h      |  11 +
 tools/testing/selftests/kvm/lib/x86/processor.c    |  14 +-
 .../selftests/kvm/x86/vmx_nested_cet_caps_test.c   | 140 +++++
 .../selftests/kvm/x86/vmx_nested_mbec_test.c       | 220 ++++++++
 .../selftests/kvm/x86/vmx_nested_sss_test.c        | 620 +++++++++++++++++++++
 20 files changed, 1346 insertions(+), 88 deletions(-)
---
base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
change-id: 20261204-nested-sss-0798eddc4d58

Best regards,
-- 
Dennis Reußwig <dennis@reusswig.codes>

