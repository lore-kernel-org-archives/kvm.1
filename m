Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838657;
	b=0nJvgyqvRn/YcDPVJxT6431cOPoRN8ioUxYBvcKKi4oGCZhSk76/iJ6wyU99zZvgybet
	 jYdPMRJlpjq5TTQiitzmf/W79DoL+6/McHqtDa0eeDf/7S6xQhw5B/mo2AwqVtt5+Xowy
	 VyJVrYuAjii36EFxPHw0qpP4TG+zHi5QaOvBKA0v7bLK1fafD9jTR55XTegE2LR3mGhna
	 /9aNxeHSPwmg61FU+y9kPzrIRAavInXpZ7QT7D2euPAI+K9juqDhnz6FTx26Tn1hegayz
	 2SIuummEn7StXmqyXmaj/yfL8WFqKAvBgi/W/nOtzH/sM171xrnrGhjiJSsVfGQihpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838657;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FA9jqHjpqF3+5cFz0Zzh9fboT/gFckHywQmmk5ovJtg=;
	b=0bdroonqzAptRQrZ43apt4A5QDqPj4rVbhzMUu/7vWqVj7Kw7roCbWXv4vfL4SAoxhHh
	 MyPMSFdyIsFhbiJjalIFqKffgqnmADnRMXa74zrpICsAyM2S8ZnA+xSiQJS1VOIsPhGUu
	 r5rMuYTBRKZ+kAyYrvQDjq1Nj+Lzal2/NDxHhRuIbqDb8UElhBr4U+hIuqrwBra9W2mwU
	 7hSqIHSk015lfgK/bDkwPUsXmmjsjnHvw//9LdzKOSG61OJVaaCZ/R4PKs23LtRoz9DOD
	 RmOoje6catGQLSPMu36y8oNjWvp8q85jcsQFEi2VxR0bdSmHa2ekUFCZjzAXM3amFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.122
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com [115.124.28.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFC5606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08251986|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0837815-0.00042426-0.915794;FP=7584630052611514366|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxJg_1797838648;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxJg_1797838648 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:28 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 0/10] KVM: riscv: Add PVM backend without H extension
Date: Mon, 21 Dec 2026 07:36:35 +0000
Message-ID: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

This series adds a Pagetable-based Virtual Machine (PVM) backend for
RISC-V KVM. With PVM, hosts without the Hypervisor (H) extension can run
Linux guests through /dev/kvm. The event model follows the x86 PVM
specification and uses PVCS.

RISC-V KVM uses G-stage page tables on H-extension hardware and has no
software shadow MMU, so this series adds an Sv39 shadow MMU for PVM.
The backend implements the existing RISC-V KVM UAPI, so VMMs like QEMU
do not need PVM-specific changes. The guest kernel is built with
CONFIG_PVM_GUEST=y to run paravirtualized S-mode in U-mode.

Patch 1 splits the H-extension code out of kvm.ko into kvm-riscv-h.ko
and adds kvm_riscv_ops. kvm.ko no longer creates /dev/kvm by itself;
load kvm-riscv-h.ko or kvm-pvm.ko to get /dev/kvm. Only one backend
module can be loaded at a time. Patches 2 and 3 add the UAPI header
and the specification.

Patches 4 and 5 add the shadow MMU and kvm-pvm.ko. Both guest S-mode
and guest U-mode run in hardware U-mode with two shadow page tables.
Host kernel PGD slots are aliased with PTE_U=0. The shadow MMU pins
host pages, uses rmap for mmu_notifier invalidation and dirty-log write
protection, and supports 2 MiB shadow pages.

Patch 6 enables the shared in-kernel AIA in emulated mode and emulates
S-mode AIA CSRs. Patch 7 adds the host PVCS path. Patches 8 and 9 add
the guest memory layout and guest PVCS support. Patch 10 adds KVM
selftests.

Current limits:
- The host kernel must use Sv39 paging.
- Guest RAM is limited to 4 GiB by the Sv39 guest layout.
- CONFIG_PVM_GUEST disables KVM and KASAN in the guest kernel.

The series is based on Linux 7.4 (87b69755cfd3) with kvm-riscv/next
(113be58dcf98) applied on top.

Testing
=======

Tested on QEMU virt with H disabled (h=false, sv48=false, sv57=false):
- pvm_test, pvm_huge_test, and pvm_race_test pass.
- Unmodified upstream QEMU 8.2 boots multi-vCPU Linux guests with
  virtio-blk and virtio-net over the in-kernel AIA.
- A CONFIG_PVM_GUEST kernel also boots natively without KVM.
- On an h=true host, kvm-riscv-h.ko runs H-extension guests and handles
  MMIO read/write exits properly.

Comments and suggestions are welcome.

Thanks,
Ruoqing


Ruoqing He (10):
  KVM: riscv: Introduce backend operations
  RISC-V: Add PVM UAPI definitions
  Documentation: KVM: Add RISC-V PVM specification
  KVM: riscv: Add PVM shadow MMU
  KVM: riscv: Introduce PVM backend
  KVM: riscv: Enable in-kernel AIA for PVM backend
  KVM: riscv: Add PVCS fast path to PVM backend
  RISC-V: Add PVM guest memory layout
  RISC-V: Add PVM guest PVCS support
  KVM: riscv: Add PVM selftests

 Documentation/virt/kvm/index.rst              |    1 +
 Documentation/virt/kvm/riscv/index.rst        |   10 +
 Documentation/virt/kvm/riscv/pvm-spec.rst     |  220 ++
 MAINTAINERS                                   |    4 +
 arch/riscv/Kconfig                            |   12 +-
 arch/riscv/include/asm/fixmap.h               |    7 +-
 arch/riscv/include/asm/irqflags.h             |   43 +-
 arch/riscv/include/asm/kvm_aia.h              |    5 +
 arch/riscv/include/asm/kvm_host.h             |   30 +
 arch/riscv/include/asm/kvm_riscv_ops.h        |  104 +
 arch/riscv/include/asm/kvm_types.h            |   15 +
 arch/riscv/include/asm/page.h                 |    4 +
 arch/riscv/include/asm/pgtable.h              |   41 +-
 arch/riscv/include/asm/pvm_pvcs.h             |  102 +
 arch/riscv/include/asm/tlbflush.h             |   15 +
 arch/riscv/include/uapi/asm/pvm_para.h        |   87 +
 arch/riscv/kernel/Makefile                    |    2 +
 arch/riscv/kernel/asm-offsets.c               |   16 +
 arch/riscv/kernel/entry.S                     |   10 +
 arch/riscv/kernel/entry_pvm.S                 |  180 ++
 arch/riscv/kernel/pvm_guest.c                 |  182 ++
 arch/riscv/kernel/setup.c                     |    3 +-
 arch/riscv/kernel/smpboot.c                   |    2 +
 arch/riscv/kvm/Kconfig                        |   16 +-
 arch/riscv/kvm/Makefile                       |   77 +-
 arch/riscv/kvm/aia.c                          |   49 +
 arch/riscv/kvm/aia_device.c                   |   18 +-
 arch/riscv/kvm/aia_imsic.c                    |    2 +
 arch/riscv/kvm/backend.c                      |  630 +++++
 arch/riscv/kvm/gstage.c                       |    2 +
 arch/riscv/kvm/h_ops.c                        |   81 +
 arch/riscv/kvm/h_ops.h                        |   84 +
 arch/riscv/kvm/isa.c                          |    4 +
 arch/riscv/kvm/main.c                         |   32 +-
 arch/riscv/kvm/mmu.c                          |   34 +-
 arch/riscv/kvm/nacl.c                         |   12 +
 arch/riscv/kvm/pvm/Kconfig                    |   10 +
 arch/riscv/kvm/pvm/aia_pvm.c                  |  125 +
 arch/riscv/kvm/pvm/asm-offsets.c              |   27 +
 arch/riscv/kvm/pvm/host_mmu.c                 | 2026 +++++++++++++++
 arch/riscv/kvm/pvm/ops.c                      |  554 ++++
 arch/riscv/kvm/pvm/pvcs.c                     |  603 +++++
 arch/riscv/kvm/pvm/pvm.c                      | 2253 +++++++++++++++++
 arch/riscv/kvm/pvm/pvm.h                      |  330 +++
 arch/riscv/kvm/pvm/switcher.S                 |  313 +++
 arch/riscv/kvm/tlb.c                          |    4 +-
 arch/riscv/kvm/vcpu.c                         |   95 +-
 arch/riscv/kvm/vcpu_config.c                  |    2 +
 arch/riscv/kvm/vcpu_exit.c                    |    2 +
 arch/riscv/kvm/vcpu_fp.c                      |    2 +
 arch/riscv/kvm/vcpu_insn.c                    |    4 +-
 arch/riscv/kvm/vcpu_onereg.c                  |    2 +
 arch/riscv/kvm/vcpu_pmu.c                     |    4 +-
 arch/riscv/kvm/vcpu_sbi.c                     |    2 +
 arch/riscv/kvm/vcpu_sbi_base.c                |    2 +
 arch/riscv/kvm/vcpu_sbi_forward.c             |    2 +
 arch/riscv/kvm/vcpu_sbi_fwft.c                |    2 +
 arch/riscv/kvm/vcpu_sbi_hsm.c                 |    2 +
 arch/riscv/kvm/vcpu_sbi_pmu.c                 |    2 +
 arch/riscv/kvm/vcpu_sbi_replace.c             |    4 +-
 arch/riscv/kvm/vcpu_sbi_sta.c                 |    2 +
 arch/riscv/kvm/vcpu_sbi_system.c              |    2 +
 arch/riscv/kvm/vcpu_sbi_v01.c                 |    8 +-
 arch/riscv/kvm/vcpu_timer.c                   |    6 +-
 arch/riscv/kvm/vcpu_vector.c                  |    2 +
 arch/riscv/kvm/vm.c                           |  182 +-
 arch/riscv/kvm/vmid.c                         |    2 +
 arch/riscv/mm/context.c                       |   14 +-
 arch/riscv/mm/init.c                          |   30 +
 tools/testing/selftests/kvm/Makefile.kvm      |    3 +
 .../selftests/kvm/riscv/pvm_huge_test.c       |  316 +++
 .../selftests/kvm/riscv/pvm_race_test.c       |  735 ++++++
 tools/testing/selftests/kvm/riscv/pvm_test.c  |  495 ++++
 virt/kvm/dirty_ring.c                         |    1 +
 virt/kvm/kvm_main.c                           |   19 +-
 75 files changed, 10010 insertions(+), 315 deletions(-)
 create mode 100644 Documentation/virt/kvm/riscv/index.rst
 create mode 100644 Documentation/virt/kvm/riscv/pvm-spec.rst
 create mode 100644 arch/riscv/include/asm/kvm_riscv_ops.h
 create mode 100644 arch/riscv/include/asm/pvm_pvcs.h
 create mode 100644 arch/riscv/include/uapi/asm/pvm_para.h
 create mode 100644 arch/riscv/kernel/entry_pvm.S
 create mode 100644 arch/riscv/kernel/pvm_guest.c
 create mode 100644 arch/riscv/kvm/backend.c
 create mode 100644 arch/riscv/kvm/h_ops.c
 create mode 100644 arch/riscv/kvm/h_ops.h
 create mode 100644 arch/riscv/kvm/pvm/Kconfig
 create mode 100644 arch/riscv/kvm/pvm/aia_pvm.c
 create mode 100644 arch/riscv/kvm/pvm/asm-offsets.c
 create mode 100644 arch/riscv/kvm/pvm/host_mmu.c
 create mode 100644 arch/riscv/kvm/pvm/ops.c
 create mode 100644 arch/riscv/kvm/pvm/pvcs.c
 create mode 100644 arch/riscv/kvm/pvm/pvm.c
 create mode 100644 arch/riscv/kvm/pvm/pvm.h
 create mode 100644 arch/riscv/kvm/pvm/switcher.S
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_huge_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_race_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_test.c

-- 
2.43.0

