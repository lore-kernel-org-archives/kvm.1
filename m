Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395136;
	b=2myBEkd/o/e9l5NjDy2544WMEBt0l1fsbuerT9S9du4uCIT52kiGr0qX7xmm+Zwtxl7T
	 TQ73H2JFZ6KbrlPTEz52/qzODJxrpOOdAGnfYGhElK8bSMECegywELH9iXLIZledI99gD
	 jnsSYJJXAZPd+r1EygXzmgsA6lBLBrL4J1NLcoFLK+L3H4zVWLfZIzUnC1pO572ODDVzg
	 ta2GWwnhaPDSq3UUD+6SjO7Nkz22erLR5evhcrfAJS3g8HtbyrhqHRD6QHVN+DCjq2xMG
	 rUMSApRydWZwIeHaeBq950TRd6jCvlo2jzXeyNlU3cctHlmrtKW9CclzWShhE1fPutw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VKGnEiwqyJItV0T7ApulmBCfbsoqIotW3e3ltkkb8n8=;
	b=wctrB7AVSNg3uVXbCrVqfYWeoFBAKXuwDrQAPLOV23g3MSxhCxDcpD8RNkHfZ386TmOh
	 q2g07tjsenZGkTZUjne1QQK6lenTTfI2d9GxMhBrrOIDi5YhdjlUZicPU1Ok0wko4aN0H
	 gYylwfEIyDtcriK631KPE4o1q/7IsnUrHHz/K4pTvoQxoxzDsSdzdqKVcAgut9n5wkpsG
	 LTj7aWaEDLH6nUK4ZY9Mp3b7PK7Ua9NrXPwkJ9MlDcNEOkWMviSsSMDmGAhWNhQNaaGm+
	 PjTPaUnTdfr69p9XHJQ5FFLDiFxgncASmSEVqRrLtWghdnGDk2QaghFtToI8PVPzEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gtS/qFWJ";
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DFB606A6A6
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DFB606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtS/qFWJ
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb86c39250so864499a12.2
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797395135; x=1797999935; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VKGnEiwqyJItV0T7ApulmBCfbsoqIotW3e3ltkkb8n8=;
        b=gtS/qFWJB+ffs+Dn9eRXCzSICQBVZCyvoMJlKRNm0j0Zm5tWyoMr5qLr6XVQdkINml
         JjvXZpYXhFauXY4lAK0XjOt4crseSF3bFXsQGxalUiTpH6nLHWWD4Z4Pq9YUPopPTBtj
         AZMjhA/HqA5mUoGRkw3sAYkJK/VPuhe+vC5T5vVc8yYFTEngykPX0cltrRJ0GKaa7arO
         i8U/WkW0ij3qwPIqSbNFjVPPC1MIkHCvYgqjXwNMZ6m1DrkQ5kXvOYSyZfqn2Exk0Y0n
         CWAC8ine1WKjJK3w+628DrFbjCbCdC+Tgmed/fjM1YvZQ5L0oGEnCBmeMMaVcVwrECKj
         TMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395135; x=1797999935;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:reply-to:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKGnEiwqyJItV0T7ApulmBCfbsoqIotW3e3ltkkb8n8=;
        b=VlJm77e7QbQpMTj6W26Nw1t6n36XGBsOUjZ/Igp3DYdNCdNcoBUzQGqP8qfdWgEfOg
         dSNZ+ZjCIYKUfU2Q3xTmQyI8qC105Pz/jzbUq11SyO/JI6Ri9MFYgB9ZTyaDj840i0Wa
         mHhXEI7+7fmrVruDvbb+aHIzNVFtBRfz90nJtmAKGNUa83Z+fAlAKrQF8EjkoHYt6OY/
         yGdxtzXo9KZcagmgA2FnfGFkny+WD5JE/k1/QH8yXHNt7k2/zFV1nYyGj5zNES/i967o
         ZtxqyPmx7HPoVSNnvaXYRJ5vIm5H54PFpIrHBu0G95YklDHnhxV+QFvhsxYexnkEqwIV
         a39w==
X-Gm-Message-State: AB4q+uEuI1mzDTEqjFJDEpcrnpR8MntwW1NoMNzgixKJZC/0tQ8Zfr9V
	JNWqXx23+dl9IVpokhOsTbILxBabaxP0ylE2QfL7sCslv9GSACrRAy4agw44Zzl2k/tfbHlCyF+
	QQwnPsw==
X-Received: from pgzz9.prod.google.com ([2002:a05:6a02:6829:b0:ce1:53c4:791c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:e098:b0:40a:4e89:ede3
 with SMTP id adf61e73a8af0-428318ca600mr1435590637.79.1797395134852; Tue, 15
 Dec 2026 20:25:34 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:25:22 -0800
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
Message-ID: <20261216042525.65520-5-seanjc@google.com>
Subject: [GIT PULL] KVM: Selftests changes for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"

Support for TDX VMs in selftests is finally here!

This has a minor (but confusing at first glance, at least for me, probably
because I'm terrible at reading Make syntax) conflict with kvm/next due to the
s/GEN_HDRS/GEN_SYSREG_DEFS change from b2ddd6af0646 ("KVM: selftests: Fix
arm64 sysreg header dependencies").

The relevant snippet is:

@@@ -398,12 -413,16 +423,16 @@@ $(LIBKVM_STRING_OBJ): $(OUTPUT)/%.o: %.
        $(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c -ffreestanding $< -o $@

  $(shell mkdir -p $(sort $(dir $(TEST_GEN_PROGS))))
 -$(SPLIT_TEST_GEN_OBJ): $(GEN_HDRS)
 +$(SPLIT_TEST_GEN_OBJ): $(GEN_SYSREG_DEFS)
+ $(LIBKVM_OBJS): $(KVM_GEN_HDRS)
  $(TEST_GEN_PROGS): $(LIBKVM_OBJS)
  $(TEST_GEN_PROGS_EXTENDED): $(LIBKVM_OBJS)
 -$(TEST_GEN_OBJ): $(GEN_HDRS)
 +$(TEST_GEN_OBJ): $(GEN_SYSREG_DEFS)

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/kvm-x86/linux.git tags/kvm-x86-selftests-7.5

for you to fetch changes up to b4ba473adbc39fc3613527e834464dcc5bfb9f23:

  KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOBAL_CTRL field (2026-12-04 12:39:14 -0800)

----------------------------------------------------------------
KVM selftests changes for 7.5

 - Override mmemove() to prevent the compiler from generating a reference to
   the built-in memcpy() when linking against musl.

 - Add support for TDX VMs in KVM selftests.

 - Fix a goof in xen_shinfo_test where it would set GFN 0 as the shared_info
   page, and cause the test to hang if the "right" bits where set in the page.

 - Fix selftests that interact with NUMA APIs to not assume node0 and node1
   exist if there are multiple NUMA nodes.

 - Fix a handful of minor bugs.

----------------------------------------------------------------
Ackerley Tng (1):
      KVM: selftests: Add helpers to init TDX memory and finalize VM

David Woodhouse (2):
      KVM: selftests: Make the x86 SSE register helpers volatile
      KVM: selftests: Actually deactivate the HVA-based shared_info cache in xen_shinfo_test

Erdem Aktas (2):
      KVM: selftests: Add TDX boot code
      KVM: selftests: Add a helper to issue TDVMCALLs from the TDX vm

Isaku Yamahata (1):
      KVM: selftests: Update kvm_init_vm_address_properties() for TDX

Javid Rzayev (1):
      KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOBAL_CTRL field

Lisa Wang (1):
      KVM: selftests: Require guest_memfd for TDX VMs

Priyanka Mani (1):
      KVM: selftests: Fix ndata size check in test_mmio_during_vectoring

Sagi Shahar (12):
      KVM: selftests: Initialize the TDX VM
      KVM: selftests: Expose segment definitions to assembly files
      tools: include: Add kbuild.h for assembly structure offsets
      KVM: selftests: Introduce structures for TDX guest boot parameters
      KVM: selftests: Expose functions to get default sregs values
      KVM: selftests: Set up TDX boot code region
      KVM: selftests: Set up TDX boot parameters region
      KVM: selftests: Call KVM_TDX_INIT_VCPU when creating a new TDX vcpu
      KVM: selftests: Load per-vCPU guest stack in TDX boot parameters
      KVM: selftests: Set entry point for TDX guest code
      KVM: selftests: Load private memory and finalize TDX VM in kvm_arch_vm_finalize_vcpus()
      KVM: selftests: Add TDX lifecycle test

Sean Christopherson (4):
      KVM: selftests: Undef musl's PAGE_SIZE on x86 to avoid type differences
      KVM: selftests: Override memmove() to prevent "magic" references to memcpy()
      KVM: selftests: Add macros to simplify creating VM shapes for non-default types
      KVM: selftests: Add support for TDX ucalls, via TDVMCALL_REPORT_FATAL_ERROR

Shivank Garg (4):
      KVM: selftests: Prepare guest_memfd_test for arbitrary NUMA nodes
      KVM: selftests: Use an allowed memory node in test_mbind()
      KVM: selftests: Use allowed memory nodes in test_numa_allocation()
      KVM: selftests: Drop unused sysfs NUMA helpers

 tools/include/linux/kbuild.h                       |  11 +
 tools/testing/selftests/kvm/.gitignore             |   3 +-
 tools/testing/selftests/kvm/Makefile.kvm           |  35 ++-
 tools/testing/selftests/kvm/guest_memfd_test.c     |  53 ++--
 tools/testing/selftests/kvm/include/kvm_util.h     |  27 +-
 tools/testing/selftests/kvm/include/numaif.h       |  52 ----
 .../testing/selftests/kvm/include/x86/processor.h  |  82 ++++--
 .../selftests/kvm/include/x86/processor_asm.h      |  12 +
 tools/testing/selftests/kvm/include/x86/sev.h      |   2 -
 .../selftests/kvm/include/x86/tdx/td_boot.h        |  79 ++++++
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h  |  16 ++
 .../selftests/kvm/include/x86/tdx/tdx_util.h       |  85 ++++++
 tools/testing/selftests/kvm/include/x86/ucall.h    |   6 +-
 tools/testing/selftests/kvm/lib/kvm_util.c         |   2 +-
 tools/testing/selftests/kvm/lib/string_override.c  |  14 +
 tools/testing/selftests/kvm/lib/x86/processor.c    | 105 +++++---
 tools/testing/selftests/kvm/lib/x86/sev.c          |  16 --
 tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S  |  71 +++++
 .../selftests/kvm/lib/x86/tdx/td_boot_offsets.c    |  21 ++
 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S      |  39 +++
 tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c | 298 +++++++++++++++++++++
 tools/testing/selftests/kvm/lib/x86/ucall.c        |  53 +++-
 tools/testing/selftests/kvm/lib/x86/vmx.c          |   6 +-
 .../testing/selftests/kvm/set_memory_region_test.c |   2 +-
 tools/testing/selftests/kvm/x86/sev_dbg_test.c     |  13 +-
 tools/testing/selftests/kvm/x86/sev_smoke_test.c   |  40 +--
 tools/testing/selftests/kvm/x86/tdx_vm_test.c      |  33 +++
 tools/testing/selftests/kvm/x86/xen_shinfo_test.c  |   2 +-
 28 files changed, 981 insertions(+), 197 deletions(-)
 create mode 100644 tools/include/linux/kbuild.h
 create mode 100644 tools/testing/selftests/kvm/include/x86/processor_asm.h
 create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/td_boot.h
 create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx.h
 create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx_util.h
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot_offsets.c
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
 create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c
 create mode 100644 tools/testing/selftests/kvm/x86/tdx_vm_test.c
