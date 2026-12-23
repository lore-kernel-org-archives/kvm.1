Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063260;
	b=aM2Rghc9IKiVu99Ukgfck3r80nSt6jzuWK3LyMnSMR6Hhi0Bysfbw3tUHLvlEwZpcyl9
	 xtxsBKFa7VyxXWLjCtm3nsWKfMQzfX6ALXSKKCGVcCQy7yamH9uBnuv2zbLWOsGFYOYsr
	 73UE/4RmlTMMgt7Y5KeEBEw4b8hfK9OC8fssKfVfgTilrRcgX94atyJfXOYhzMpTJk+GM
	 Vz4xBdY8BxZIJsU/TJGZWNiyDU1ArRFjY1SnfojeB3i+K6dIYI6FwShnNd4oasMocqnpX
	 79iYW1+4zuMSHy+fpFR7C4qSrhr9MB+01sCKoHsy6DImymmIzlQ+ASBMdjvQ0jLdAMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
	b=BfW8yKnAOxW9G0c9M5s/jDG7dzKBNRR09dsj58hqQYePpPkIY5y6dU0Hrkv5q70mGT4g
	 h4D3cytVB/7SrDsbUXHVnvaqsalFSO6LmFjNSmbpfT+YCf03uhfA5HKvsIGDtcs7AKnUN
	 X1u1ddO99mLScZhYWFCHxBFh3z5HJNsioOkXA29I7htIX44+ZiWO6bLHLJ0tIq4Y5ZqeM
	 ZYTUcAMQD5xdkssRIzibWB1xJBRDyZw307+gVj6DXFz9y1vQj/g7/ibSyf0Uze+4ybCtW
	 s9RfnRWHFXeeYyBFi+6Nj1FVb42rNp9d73Va/9+y3tT25nBolREuFAuv/CE22auCW3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0vA/aMzV";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73676606A31F
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 22:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73676606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0vA/aMzV
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9243e459b1aso32799716d6.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063259; x=1798668059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=0vA/aMzVHFVLbv665lQPDL0XbaflEyE72pxnK33VmS3KR7J0gQ6EY2OKS4yx8OczRr
         lmfNEJ3BX74oSpR46F4ZS6L73hL71qN6583ZD1aPQJIqTLulhH0oEbOOSkElJyeLxii/
         1zPOUqzaw1wWsP/x4qhUCD+B2NPY5OhQgO+41faLGDAU2lnN2YCLD3AX24sTLt99tVYU
         ZyI+ZO/VxOcg35h8GtBNDd53qjzWyBZD/nsBaR4KB8CvQ9d+G9WP0GkMoZSrC+YKh7qA
         yDvZ3o60w6aipweFDcOrEiuyDtE+q9Ss9ixJeaHNdlPYcfrC4jT5J94cFdRt8W4e5Lf/
         eAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063259; x=1798668059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng8VOe9PD7mqcWBLE95I8TWw+PwRrkgiIcVlxk1Xa0I=;
        b=clzHyem6H8eWYvZg9a4xf0iT4kdyr6QCUmxAE895eeJcwbvDHYgagfzQn4IW06ofl9
         HCBbqOi3eIdRmhPybfm09sldZ6okhVv53Ta8rcSOC2jT389VBdHdRIAC2rmfOGqp572F
         63HzOwYF5yKjfKTIHAd7LKSquPvVwv98SIH9fxaT2G5ypQJ0BPRCGrn/WPZotoqsXYYk
         RlNY4jr9wq5t3lMeU9eg8WsbIZMnAlfhkUnN1J+m+YChxEK0mQA3VRVEYxeB81JG1CFY
         sfK+wDhbDuz56wjjOWMgKTHDC1YrmKrV7P1eQZx+iYC+z930fEvFdA/NOnLHULGlSjyS
         dGag==
X-Forwarded-Encrypted: i=1; AL+hErG1hbuCdWPv6hCGTWbDQadt+7/GRcxEpG9tVfSQI8h5Z4odRtIb+Ei9Lv0KdAAfr1ADSas=@vger.kernel.org
X-Gm-Message-State: AB4q+uExdL1MKI0HZzJVcY/cdvpqCeZzFNbTj4eXs5U2xdjUzezVrqtN
	21Be7cMlvACTCV+Kc8ArsBR/zlKHfNs3PInc+PKLUdgOz+CuGYv04VtmKLtb+oOpZM0=
X-Gm-Gg: AZFdTZezQ7cQ/zn4/EeNNDFH/P47S8ZSMeoSPfNmUw7/suXDNFpJHZ5/4Mm4ct9MdzD
	bGwyRevs2ZZq9VeBv5tO6I15Bt1vxhR2/ZXKZmgMcC1QwPM6sDipc4bgWn/DnLwsNL6eeAdXhP+
	W7Awz+DNRAC8KkZ9y7X2gHbIxfS5FMWdQp9T4Dj6Cf31pEY1ZFZfRH9GebO8k3SzW4Kp+cw7YO7
	SpNqPPnUaMC34AbKNJlIOuIzTDKh5SuSOBpcSIZ+IJojcwmUuwi22t5QQYFq9yKAB/ctpkxDchp
	gznX33pbCg9g7gsRdpJrCa/6NpcndSVKo8aHiwvn7gYsRylP9XVWglaYoEqVYADQuMl9IZKeMRp
	7ndlZYbb9omxU0ylXMg0TGJ02QZmhQIUQdIZLvvzte73JxevwJwBa8eWpo6d50rRBBgB+RDhmRR
	GGwvPEDXbvNbm7A7BS0N/pLB2nFRZsqsSp1oL9NRiEP08FmP9yYGbNZ0UMCaz41BMbQ9V86DWRz
	Lf9px9rIlRsd1mh+18JiXKu9nqKtTp2VgcJO6utsjLV97L2CqUox61tXE4nmQVdiA3tE5mRY+vD
	NZCEGFxEZPtRM/JDy2mzmHXgoIqbM9d+ENU5mawpqqtHG0XBye5lMZb90HP2/wKeOAsCJexRjBp
	AVbravoi8IzoZA0t2SlfrqQvQrA==
X-Received: by 2002:a05:620a:172a:b0:951:54a0:1915 with SMTP id af79cd13be357-9562b842e88mr1217531485a.19.1798063259142;
        Wed, 23 Dec 2026 14:00:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm1105382785a.31.2026.12.23.14.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:00:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Thu, 24 Dec 2026 01:00:52 +0300
Message-ID: <20261223220056.58-1-ndokutovich@gmail.com>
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

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Handle X86EMUL_UNHANDLEABLE_VECTORING directly in handle_ept_misconfig()
and npf_interception(): prepare KVM_INTERNAL_ERROR_DELIVERY_EV with
kvm_prepare_event_vectoring_exit() using the fault GPA and return 0,
matching what x86_emulate_instruction() does when it reaches that check.
Other non-zero results keep returning 1.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same misuse in npf_interception() after
  commit 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to
  the fast MMIO bus") wired up its fast-MMIO path.  Runtime-tested on AMD
  Ryzen 5 7600 bare-metal host with the patched kernel (b1ac9a6291fd
  #26): the #UD subcase exits with KVM_INTERNAL_ERROR_DELIVERY_EV,
  suberror=3, data[0..3]=0x700000060/0x400/0x10000000d/0x700000060
  (SVM_EXIT_NPF) and passes.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  The selftest's external-interrupt subcase
  (guest xAPIC self-IPI) exercises this path and passes on the same AMD
  host: data[0..3]=0x700000200/0x400/0x10000000d/0x700000200.
- Patch 4 (selftest): exercises the guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks DELIVERY_EV, ndata >= 4 and
  data[3] (other fields are diagnostics).  It covers both a hardware
  exception (#UD) and an external interrupt.
- SEV/SEV-ES/SEV-SNP paths are compile-tested only; no SEV-SNP host
  was available.

Changes in v4:
- Patches 1 and 2: on X86EMUL_UNHANDLEABLE_VECTORING, call
  kvm_prepare_event_vectoring_exit(vcpu, gpa) and return 0 directly
  instead of falling through to kvm_mmu_page_fault().  This restores the
  pre-commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
  check_emulate_instruction()") VMX behavior and keeps vectoring faults
  away from the MMIO/stale-SPTE paths; patch 2 no longer falls through to
  kvm_mmu_page_fault() and drops the v3 SEV-SNP PFERR_PRIVATE_ACCESS
  guard.
- Patches 1-3: drop Cc: stable per review feedback (not stable
  material).  Drop the patch 3 backport note.
- Patch 4: add an external-interrupt subcase using guest xAPIC self-IPI
  and drop vendor-specific data[0..2] assertions (Sashiko low review).

Changes in v3:
- Patch 2: do not set PFERR_PRIVATE_ACCESS for reserved-bit #NPFs on
  SEV-SNP.  An encrypted access (PFERR_GUEST_ENC_MASK) to a GPA with an
  MMIO SPTE installed via a shared access would otherwise reach
  KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault()
  through the fallthrough (Sashiko High review of v2).

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault(); active MMIO SPTEs reach the
  emulator, which prepares the delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

Link: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220171229.35156-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220194038.58967-1-ndokutovich@gmail.com/
Link: https://sashiko.dev/#/patchset/20261220194038.58967-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring
  error in check_emulate_instruction()")
  (added X86EMUL_UNHANDLEABLE_VECTORING to the pre-existing
  handle_ept_misconfig() pre-check).
- Patch 2: Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited
  writes to the fast MMIO bus")
  (v7.0 fast-MMIO caller; before it npf_interception() did not call
  svm_check_emulate_instruction()).
- Patch 3: Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring
  error in check_emulate_instruction()")
  (v6.14 TYPE_MASK predicate).
Patch 3 fixes the SVM predicate used by patch 2's vectoring check; take
patch 2 before patch 3.

Tested on base d36794e01533.  The Intel VMX logs below are from the
earlier commit 8bf5614ff01b ("KVM: selftests: Test EPT misconfig/NPF
during event vectoring") #15 build with the original 1-case selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060,
  ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS, PROBE_RC=0

Runtime-tested on an AMD Ryzen 5 7600 bare-metal host with the patched
commit b1ac9a6291fd ("KVM: selftests: Test EPT misconfig/NPF during
event vectoring") #26 and the 2-case selftest (KVM_AMD built-in):
- #UD: suberror=3 ndata=5 data[0..3]=0x700000060/0x400/0x10000000d/
  0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS
- external interrupt: suberror=3 ndata=5 data[0..3]=0x700000200/0x400/
  0x10000000d/0x700000200, ok 2
  EPT_MISCONFIG_VECTORING_EXT_IRQ_RESULT=PASS, EXIT=0
- SEV/SEV-ES/SEV-SNP remain compile-tested only (no SEV-SNP host).

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |  10 +-
 arch/x86/kvm/vmx/vmx.c                        |  11 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 191 ++++++++++++++++++
 4 files changed, 208 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c


base-commit: d36794e015336c3d3a3778e05a34d58dc3a0ebf6
-- 
2.43.0

