Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.207.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221313;
	b=x+i2b3vDAYQ3IIjKUxbuKYtbRXj3xiGWwK2LGZZymDRPslKfEcn91oTYaLrKNREUHwSZ
	 iFBH0nL1sLGns196H4+LWEKj9bcbh+753o3crhDN8n/Bu9n11Rr3l5Y4bJi5IgodqKMc2
	 WoKSrjCXW7HzOvauqP6mXk9WdLhq6DbqDX9YS20csCDljP9dehiL1CXqHNPCZUWWJh7Sh
	 XosBE/UDJkGf5Ykl5E+BQrG8ijf+8DZi9cs00kct2UBmcrWSW1Of5fxmiE4wouutm6oZy
	 ud8R3S9B/y0yzz3OBUSeR9FjeX9/clmR3YRbq7g+iw6WYjSpeSwGu6PH6kqlAsmfhKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fd1Fi6ycDcCiDFzYrffvEP3AZr724LJ1JXp0BUh3Hec=;
	b=YpqSKZKwXf/A+zTMWdXEwjq60A8Q6PHSKq2GRbmGohQIUfepCVXRHjRrGEjCAzDswoL2
	 3zPxjUvct+MBWyF17uq7ujwjIBoPIkCdInkkgRCgxa30StMgq6MPeGcZyn2GKoV0rSfgX
	 hM9vjz5aGH7x1LGMaqys9FC8OAnaLCB/yIupI2JR5fDsGuzV54uTCby9ZKtPOVyJlfQis
	 LIfnMFNtn5PuT1dXsZhphwIqb4NiLYXGQiYdgIrcfbvB3hrlnB2xRIZWWZzpxaEnPHVl4
	 MN6WsA8m2MRimdPmx05Cw+jp/KUfLRrqrfank+dH1G0XouuI24pmTlwQDUKDSU26PWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andreas-ziegler.de;
	spf=pass smtp.mailfrom=andreas-ziegler.de;
	dkim=pass header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=nx7TcMU9;
	arc=none smtp.remote-ip=213.95.207.39
Received: from l5m.de (l5m.de [213.95.207.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83402606A327;
	Mon, 14 Dec 2026 04:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83402606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=nx7TcMU9
Received: from localhost (localhost [127.0.0.1])
	by l5m.de (Postfix) with ESMTP id E6C9E10F956;
	Mon, 14 Dec 2026 05:08:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=
	andreas-ziegler.de; h=content-transfer-encoding:mime-version
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=default; t=1797221302; bh=W3lBH0elz/kELvgn
	zzBO6rohRY/8BYwhr/af0CCs3FM=; b=nx7TcMU9GQyHn9yj/Y6zr5kciq82y8Rh
	v5hSZY8noRoSLcaJmKYXBqpWp8tBQh32v3QmFwxSjMdkiqH+t5HCbc8tyXRqVHdR
	LHPatRLjyO4tkfRAq6jmu0L571TPMfr20RQ2nGnU5m/osK4b9Ug5j4OQnaLjXlrn
	7pLOuqn4QgA=
X-Virus-Scanned: Debian amavis at l5m.de
Received: from l5m.de ([127.0.0.1])
 by localhost (l5m.de [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yaLOq_yaJC53; Mon, 14 Dec 2026 05:08:22 +0100 (CET)
Received: from andreas-6a (unknown [IPv6:2001:9e8:3347:a800:fcb:4bf1:dc6c:67eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by l5m.de (Postfix) with ESMTPSA id C8D8410F865;
	Mon, 14 Dec 2026 05:08:21 +0100 (CET)
From: Andreas Ziegler <dev@andreas-ziegler.de>
To: stable@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>
Subject: [PATCH 6.6 0/5] KVM: x86: fix CONFIG_KVM_HYPERV=n build failures
Date: Mon, 14 Dec 2026 05:08:00 +0100
Message-ID: <cover.1797220776.git.dev@andreas-ziegler.de>
X-Mailer: git-send-email 2.56.1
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

Hi,

Linux 6.6.163 and 6.6.164 fail to build on x86 whenever CONFIG_KVM=y/m
and CONFIG_KVM_HYPERV=n (still present on linux-6.6.y HEAD 5988c32aec6c,
"Linux 6.6.164").

This was introduced by two ordering/prerequisite gaps in the 6.6.y
backports:

1. Commit 51383f32fe9e ("KVM: x86: Make Hyper-V emulation optional",
   upstream commit b4f69df0f65e from v6.8, picked for 6.6.163 as a
   Stable-dep-of 2abb25273c82) wrapped arch/x86/kvm/hyperv.h --
   including to_kvm_hv(), to_hv_vcpu(), and to_hv_synic() -- and
   struct kvm_hv in #ifdef CONFIG_KVM_HYPERV, but four prerequisite prep
   commits from Vitaly's v6.8 series were not backported:

     cfef5af3cb0e ("KVM: x86: Move Hyper-V partition assist page out of Hyper-V emulation context")
     16e880bfa637 ("KVM: x86: Introduce helper to check if auto-EOI is set in Hyper-V SynIC")
     0659262a2625 ("KVM: x86: Introduce helper to check if vector is set in Hyper-V SynIC")
     af9d544a4521 ("KVM: x86: Introduce helper to handle Hyper-V paravirt TLB flush requests")

   51383f32fe9e already includes the #else stubs in
   arch/x86/kvm/hyperv.h for kvm_hv_synic_has_vector(),
   kvm_hv_synic_auto_eoi_set(), and kvm_hv_nested_transtion_tlb_flush(),
   but without those four patches the callers still invoke to_kvm_hv(),
   to_hv_vcpu(), and to_hv_synic() directly.

2. Commit fcef67506c02 ("KVM: nSVM: Raise #UD if unhandled VMMCALL isn't
   intercepted by L1", backport of upstream commit c36991c6f8d2) landed
   in 6.6.y before CONFIG_KVM_HYPERV existed there and therefore dropped
   the !CONFIG_KVM_HYPERV hunks from c36991c6f8d2. When 51383f32fe9e was
   later applied on top, it wrapped nested_svm_is_l2_tlb_flush_hcall()
   in #ifdef CONFIG_KVM_HYPERV without an #else stub.

With CONFIG_KVM_HYPERV=n, nine call sites across seven files fail to
compile (seven with CONFIG_HYPERV=n, plus two with CONFIG_HYPERV=y/m):

  - arch/x86/kvm/lapic.c:1492-1493  apic_set_eoi():
      to_hv_vcpu(), to_hv_synic()
  - arch/x86/kvm/lapic.c:2985       kvm_get_apic_interrupt():
      to_hv_vcpu(), to_hv_synic()
  - arch/x86/kvm/vmx/nested.c:1185  nested_vmx_transition_tlb_flush():
      to_hv_vcpu()
  - arch/x86/kvm/svm/nested.c:507   nested_svm_transition_tlb_flush():
      to_hv_vcpu()
  - arch/x86/kvm/svm/nested.c:1565  nested_svm_exit_special():
      nested_svm_is_l2_tlb_flush_hcall()
  - arch/x86/kvm/svm/svm.c:3343     vmmcall_interception():
      nested_svm_is_l2_tlb_flush_hcall()
  - arch/x86/kvm/x86.c:12503        kvm_arch_free_vm():
      to_kvm_hv()
  - arch/x86/kvm/vmx/vmx.c:542      hv_enable_l2_tlb_flush():
      to_kvm_hv() [CONFIG_HYPERV=y/m]
  - arch/x86/kvm/svm/svm_onhyperv.c:22  svm_hv_enable_l2_tlb_flush():
      to_kvm_hv() [CONFIG_HYPERV=y/m]

Reproducer (x86-64):

  make defconfig
  ./scripts/config -e KVM -e KVM_INTEL -e KVM_AMD -d KVM_HYPERV -d HYPERV
  make olddefconfig
  make -k -j$(nproc) arch/x86/kvm/

(Using -e HYPERV additionally hits vmx/vmx.c and svm/svm_onhyperv.c.)

We hit this on OpenWrt 24.10 while disabling CONFIG_KVM_HYPERV in the
generic config during the 6.6.163 bump (CONFIG_ALL_KMODS + WERROR):
  https://github.com/openwrt/openwrt/actions/runs/48862595310/job/150532126715
  https://github.com/openwrt/openwrt/pull/26487#issuecomment-7675809964

Rather than inventing downstream stubs, this series brings 6.6.y in line
with mainline:

  1/5  Backport cfef5af3cb0e (kvm_host.h context adjusted for 51383f32fe9e)
  2/5  Backport 16e880bfa637 (applies cleanly)
  3/5  Backport 0659262a2625 (applies cleanly)
  4/5  Backport af9d544a4521 (hyperv.h context adjusted for 51383f32fe9e)
  5/5  Restore the two !CONFIG_KVM_HYPERV hunks from c36991c6f8d2

Build-tested on 6.6.164 (5988c32aec6c) with gcc 16.2.1 and
CONFIG_WERROR=y:
  - KVM=y, KVM_HYPERV=n, HYPERV=n  (arch/x86/kvm/)
  - KVM=y, KVM_HYPERV=n, HYPERV=y  (arch/x86/kvm/)
  - KVM=y, KVM_HYPERV=y, HYPERV=y  (arch/x86/kvm/, also per-commit 1/5..4/5)
  - KVM=m, KVM_HYPERV=n, HYPERV=y  (full vmlinux + modules + modpost)
  - KVM=m, KVM_HYPERV=n, HYPERV=m, KVM_XEN=y (full vmlinux + modules + modpost)

All builds exited 0 with zero errors or warnings in KVM and zero
unresolved Hyper-V emulation symbols in kvm.ko/kvm-intel.ko/kvm-amd.ko.

Thanks,
Andreas

Andreas Ziegler (1):
  KVM: nSVM: Restore !CONFIG_KVM_HYPERV stub for
    nested_svm_is_l2_tlb_flush_hcall()

Vitaly Kuznetsov (4):
  KVM: x86: Move Hyper-V partition assist page out of Hyper-V emulation
    context
  KVM: x86: Introduce helper to check if auto-EOI is set in Hyper-V
    SynIC
  KVM: x86: Introduce helper to check if vector is set in Hyper-V SynIC
  KVM: x86: Introduce helper to handle Hyper-V paravirt TLB flush
    requests

 arch/x86/include/asm/kvm_host.h |  2 +-
 arch/x86/kvm/hyperv.h           | 32 ++++++++++++++++++++++++--------
 arch/x86/kvm/kvm_onhyperv.h     | 20 ++++++++++++++++++++
 arch/x86/kvm/lapic.c            |  5 ++---
 arch/x86/kvm/svm/hyperv.h       |  4 ++++
 arch/x86/kvm/svm/nested.c       | 10 ++--------
 arch/x86/kvm/svm/svm_onhyperv.c | 10 +++-------
 arch/x86/kvm/vmx/nested.c       | 10 ++--------
 arch/x86/kvm/vmx/vmx.c          | 14 +++-----------
 arch/x86/kvm/x86.c              |  4 +++-
 10 files changed, 64 insertions(+), 47 deletions(-)

-- 
2.56.1
