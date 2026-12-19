Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704243;
	b=h19niJTrcutmCZaAAdIypW8O+4geeMC4On4dfVsLp+w3SKD7Wk+iRtOXzv34yTKWwfSB
	 /z9Vri5/XtOsxJtqFHna4ghabLvQPd4ADffivN41todF8e6sE0jk1U0Kc/8vI5FhPC3Lu
	 sdkGoFYBYdpHg/U8UCzeyJ1esPMuhBOX7jLeGnFZkc93Gcc81sxMtJUE0Q8EyfQmkErW/
	 2Z6HYmYPRG8PSBAfEVfPrAOBqesRkr9M6uhWwBUrGtcdU0YFLuFZ+bTnxoBOy9G70zDD4
	 BBHsOvfD72lNiIndNF9QYSeWktyEmGlALXKMc0PVhfKlxImyJ16vDgbqNNGj/9YFirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704243;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=ZxgSQI7qdih6LTfe97SdwdhUP1DKdcQa8jK6LnKiCbE=;
	b=MQ6iMQ8WioIblMY0XxGjiWfXxsANWrC7ppRkQU2DTQgd6KVwbPmTDVoyaWaI9GML5UTw
	 b8DpZRHt9l+o94Y8UqMFruCY0fFwmiYh74HoyN9LWVgHePDlK0q1xabc5BzKWMLi0VfwM
	 dUsCaDFBL8nG7uEd19IgcrH8WKZxWnu8SbZdWxgICx1wMSWO1muusEl5NqE8ha527U28Y
	 X+XPiuYWRXyiHmbn3Gdci0nkoGm3riqmuInChYsx7umj6WV6h9Focmnql/Zog6dhahMyi
	 k/R3cu8ueDiEQRhkq8m1wE7Q3Zs5JrwDiw0f40GqY9pvdtLpRa3Eh2DGEqPId3vJoVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="I+5/Y29S";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B40606A32F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 18:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B40606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I+5/Y29S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797704241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ZxgSQI7qdih6LTfe97SdwdhUP1DKdcQa8jK6LnKiCbE=;
	b=I+5/Y29SrZMAffLJdw5OGz+9bu7bhPuuWIQgfUsVE3HSN37fqwWcISYzhKuJKBewChmZdr
	C+cvC1tAKCvzfiWfSrNHQ6wRn0bxT5vQV2suAyPGls1YPNwrQJN97PlJ8bSRsDxg0/TxWO
	0ao6jycfmDA9xv7U9r+jLZB/lm5NhaM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-100-YPSbJ862Ncmn2N2Z1Xf-mQ-1; Sat,
 19 Dec 2026 18:17:17 +0000
X-MC-Unique: YPSbJ862Ncmn2N2Z1Xf-mQ-1
X-Mimecast-MFC-AGG-ID: YPSbJ862Ncmn2N2Z1Xf-mQ_1797704236
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2B34819560A2;
	Sat, 19 Dec 2026 18:17:16 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 95E9130000E7;
	Sat, 19 Dec 2026 18:17:14 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [GIT PULL] Yet more KVM changes for Linux 7.4 (or 7.5?)
Date: Sat, 19 Dec 2026 19:17:12 +0100
Message-ID: <20261219181712.588911-1-pbonzini@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Linus,

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/virt/kvm/kvm.git tags/for-linus

for you to fetch changes up to ea0a7cfb015be119b1ba9cf47ce30ca2509bbeb6:

  KVM: x86: Cancel the HV timer when updating the divide count (2026-12-18 16:57:59 +0100)

Admittedly huge by all standards, not just rc8/final standards.

If you don't want to pull this for 7.4 it's fine; my main 7.5 pull request
merges all submaintainer trees on top of this commit, so if you decide not
to pull I will simply merge the two tag messages into one.

Paolo

----------------------------------------------------------------
s390:

- Even more fixes for the gmap (page table management rewrite)

- Small fixes (gisa, api, noinstr and int promotion)

- Reset fix for VFIO CCW

Arm (MMU):

- Fix handling of THP mappings when using only two levels of
  translation

- Give a sensible meaning to a TTL-based invalidation that is not
  possible by construction (unsupported page size)

- Fix freeing of split_page_cache

- Correctly manage the offset inside the mapping for the VNCR page
  using the PA bits rather than the VA bits

- Inject an SEA when the VNCR walk fails to update the access
  flag

- Fix S1 walk to always report a level-0 translation fault when the
  walk never tried to fetch anything

- Fix S2 walk to correctly indicate completion of the translation
  even if it failed, as there is no need to retry anything

- Fix a bunch of emulation issues when a PIE/POE is hidden from the
  guest while the HW supports it

- Fallback to SW walk on vcpu migration or when recycling a S2 MMU

- Handle VMID rollover when reloading a S2 MMU

- Correctly report level-0 translation faults when the walk
  parameters are invalid, rather than the start level

Arm (other):

- Fix pKVM handling of PMU registers, which were getting wiped on
  each switch instead of letting EL1 in charge.

- Address PMU selftest being migrated on systems with stupidly
  asymmetric PMUs.

- Fix a whole lot of vcpu_load() regressions, where both pre-faulting
  and event injection exercised before the vcpu has ever run result
  in unknown state being used, and the result being extremely ugly.

- Correctly flush pending MMIO state when committing a L2->L1
  exception entry

- Let AArch32 guest correctly observe fabricated cache topology

- Treat SCTLR2_EL2 as a R/W trap, and not something that requires
  additional treatment related to HCR_EL2.TVM

- Allow more than 256 vgic RD regions, as expected from the API

x86:

- Many incorrect cases in the LAPIC timer virtualization code.  In
  several cases, races between the timer function and hrtimer
  manipulation cause the rbtree to be corrupted and timers to be
  skipped until KVM's (possibly distant) expiry is reached.

----------------------------------------------------------------
Aashish Sharma (1):
      KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()

Ben Avison (1):
      KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1

Christian Borntraeger (1):
      KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved

Claudio Imbrenda (20):
      KVM: s390: ucontrol: Do not mask -ENOMEM when translating
      KVM: s390: Fix potential leak in kvm_s390_get_io_int()
      KVM: s390: Small miscellaneous CMMA fixes
      KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
      KVM: s390: Fix soft-dirty handling in _gmap_link()
      KVM: s390: Fix race in gmap_clear_young_pte()
      KVM: s390: Properly adjust page size before calling _gmap_link()
      KVM: s390: Fix *_test_and_clear_softdirty() functions
      KVM: s390: Do not unnecessarily drop the soft-dirty bit
      KVM: s390: Disallow 2G pages for guests up to 2G
      KVM: s390: vsie: Fix improper shadowing of non-present host ptes
      KVM: s390: Only allocate page table when cmma is enabled
      KVM: s390: Fix race in handle_essa()
      KVM: s390: Fix race in _do_shadow_crste()
      KVM: s390: Fix _crste_fc1()
      KVM: s390: Fix dat_split_crste()
      KVM: s390: Fix minor UB issue
      KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
      KVM: s390: Fix NULL ptr dereferences in case of gisa race
      KVM: s390: Fix noinstr for sie64a()

Dan Carpenter (6):
      KVM: arm64: nv: Reset MMIO state when committing a nested exception
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      KVM: arm64: nv: Check for pending unmaps in AT fast path

Fuad Tabba (5):
      KVM: arm64: Fix THP block mapping when the PMD level is folded
      KVM: arm64: selftests: Test a THP whose first fault is on a tail page
      KVM: arm64: Don't copy the PMU registers between the host and hyp vCPU
      KVM: arm64: selftests: Test PMU counter overflow in vpmu_counter_access
      KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes

James Clark (1):
      KVM: arm64: selftests: Pin vpmu_counter_access to one CPU

Jia He (6):
      KVM: arm64: nv: Locate the VNCR page in the host page from its PA
      KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
      KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults
      KVM: arm64: Initialise vCPU state before vcpu_load() in KVM_SET_VCPU_EVENTS
      KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
      KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS

Josef Bacik (1):
      KVM: x86: Cancel the hypervisor timer before the local APIC's hrtimer

Kajetan Puchalski (1):
      KVM: arm64: Mark HACR_EL2 as non-VNCR

Marc Zyngier (8):
      KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
      KVM: arm64: Fix fault reporting when the walk configuration is invalid
      KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
      Merge branch kvm-arm64/mmu-fixes-7.4-3 into kvmarm-master/fixes
      Merge branch kvm-arm64/at-nv-fixes-7.4-1 into kvmarm-master/fixes
      Merge branch kvm-arm64/misc-7.4-3 into kvmarm-master/fixes
      Merge branch kvm-arm64/pmu-fixes-7.4-1 into kvmarm-master/fixes
      Merge branch kvm-arm64/vcpu-load-fixes-7.4-1 into kvmarm-master/fixes

Mark Brown (1):
      KVM: arm64: Handle trapped reads of SCTLR2_EL2

Paolo Bonzini (2):
      Merge tag 'kvmarm-fixes-7.4-4' of git://git.kernel.org/pub/scm/linux/kernel/git/kvmarm/kvmarm into HEAD
      Merge tag 'kvm-s390-master-7.4-5' of https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux into HEAD

Raffaele Tranfaglia (2):
      KVM: arm64: vgic-v3: Don't truncate the redistributor region index
      KVM: arm64: selftests: Test redistributor region indices above 255

Sean Christopherson (9):
      KVM: x86/mmu: Allocate shadow paging metadata only from core KVM_RUN loop
      KVM: x86/mmu: Allocate shadow paging metadata under slots_lock, not slots_arch_lock
      KVM: x86: Don't fall back to hrtimer when switching from hrtimer to hv timer
      KVM: x86: Compute the LVTT mask on-demand
      KVM: x86: Force one-shot if the guest puts the local APIC timer into a reserved mode
      KVM: x86: Explicitly cancel the hypervisor timer on writes to MSR_IA32_TSC_DEADLINE
      KVM: x86: Preserve expired_tscdeadline if the vCPU has a queued timer IRQ
      KVM: x86: Fully reset APIC timer when disarming/postponing deadline/expiration
      KVM: x86: Cancel the HV timer when updating the divide count

Steffen Eiden (1):
      KVM: s390: arm64: Drop an incomplete MMIO access when resetting a vcpu

Timo Keller (2):
      s390/uvdevice: Fix UVC bit for retrieve secret ioctl
      s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition

Yuho Choi (1):
      vfio/ccw: Flush notoper_work before returning from reset

 Documentation/virt/kvm/api.rst                     |  18 +-
 arch/arm64/include/asm/kvm_host.h                  |   7 +-
 arch/arm64/include/asm/kvm_mmu.h                   |   1 -
 arch/arm64/include/asm/kvm_nested.h                |  20 +
 arch/arm64/kvm/arm.c                               |  26 +-
 arch/arm64/kvm/at.c                                |  71 +++-
 arch/arm64/kvm/emulate-nested.c                    |   2 +-
 arch/arm64/kvm/guest.c                             |  48 ++-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h         |  36 +-
 arch/arm64/kvm/hyp/nvhe/hyp-main.c                 |  12 +-
 arch/arm64/kvm/hyp/vhe/switch.c                    |   7 +-
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c                 |  12 +-
 arch/arm64/kvm/mmu.c                               |  14 +-
 arch/arm64/kvm/nested.c                            |  45 +--
 arch/arm64/kvm/sys_regs.c                          |   6 +-
 arch/arm64/kvm/vgic/vgic-kvm-device.c              |   2 +-
 arch/s390/include/asm/kvm_host_s390.h              |   7 +-
 arch/s390/include/uapi/asm/uvdevice.h              |   2 +-
 arch/s390/kvm/arm64/reset.c                        |   2 +
 arch/s390/kvm/gmap/dat.c                           |   5 +-
 arch/s390/kvm/gmap/dat.h                           |   5 +-
 arch/s390/kvm/gmap/faultin.c                       |  27 +-
 arch/s390/kvm/gmap/gmap.c                          | 203 ++++++++--
 arch/s390/kvm/gmap/gmap.h                          |   1 +
 arch/s390/kvm/gmap/kvm_mmu.c                       |  10 +-
 arch/s390/kvm/s390/gaccess.c                       |   5 +-
 arch/s390/kvm/s390/interrupt.c                     |  67 ++--
 arch/s390/kvm/s390/priv.c                          |  32 +-
 arch/s390/kvm/s390/s390.c                          |  28 +-
 arch/s390/kvm/s390/vsie.c                          |   3 +-
 arch/x86/kvm/cpuid.c                               |   8 +-
 arch/x86/kvm/lapic.c                               |  80 +++-
 arch/x86/kvm/lapic.h                               |   1 -
 arch/x86/kvm/mmu.h                                 |  14 +
 arch/x86/kvm/mmu/mmu.c                             |  32 +-
 arch/x86/kvm/mmu/page_track.c                      |   4 +-
 arch/x86/kvm/x86.c                                 |   4 +
 drivers/s390/char/uvdevice.c                       |   2 +-
 drivers/s390/cio/vfio_ccw_ops.c                    |   8 +
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_pre_fault_memory_test.c | 424 ++++++++++++++++++---
 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c  | 260 +++++++++++++
 .../selftests/kvm/arm64/stage2_block_transitions.c |  56 ++-
 tools/testing/selftests/kvm/arm64/vgic_init.c      |  13 +
 .../selftests/kvm/arm64/vpmu_counter_access.c      | 217 ++++++++++-
 45 files changed, 1557 insertions(+), 291 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c

