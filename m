Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795644;
	b=X+LRrKxwKdnMxUZ3SFP8lYN2aAuqi0pjyaeMXkuTf4IWauJl384u3YT+3u/NC3ymu+2C
	 60t4b99DZW/yJ8bcZfdBlWlMGmC6RMuJ6oCUnrSeEQ9YjLOjktSFXfvLdr7AaK+09hTqx
	 yIIv9k3RyYvCTxoroW647zwctgwMGRIJlANHjb65OhEBYEA8K/5Yj4/nPDxg3gvEzaXAq
	 kww8KTf3/jpYuQr0lHd9/hPVjdbIDE8DJEFOQKzeF4eJbAaWMdK8M7mQchaV/DyIYE/Oo
	 MyvmH49o9Lwu+YDGVY7yUT8e4AoXN5bKQRV59XfXV7YlpgBKSRdEQ9O4G/U30FnQ1Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
	b=NrBpaywryGx3GCABs/N+uMQP/82ZS8uiXcSvK4qfB0XGtQz/uZwp3CdM3ulT8tlVVYdh
	 SACtW+JYHcgNCP2EDoRwKtcMibDuT2XnBov18GqVPMa8sKfB3jLLDucrWzJ0zdV3YZnW/
	 nCHIKmD+Sm/OA0716jYU+C8wAFDhh6gvSkn/fgKRnO4pdXYSxMoJ1GgArdhGIMUaxiRHH
	 gksofCGw3WwtUK2DLY2knLtS/nJzt0FX+x3V8JOqS3AlHsg8ch9p8d1vwXLbgQBiVGyBM
	 6Fe5Nx+8tBRkwb/V88/5BOnscpS/w6RQz0cgzk96D5Ik4n5MxaqEA5z/H65wLYu/mYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U5Dip/IV";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82F4606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5Dip/IV
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56073bddeb9so10316701cf.0
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 11:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795643; x=1798400443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
        b=U5Dip/IV999MqWeTgfiHAoKN5EPiPWJl8kEbOZ0sPRyz8dO9mB+WVnRSLqIzFdLAOr
         1wBUayFXJPufmS24dmn2vFf9+aSJ3zDYmqBIGwtVKds1oD/OXIdEVSw8f5enFFQBsHHF
         7afX1F2Z7pE5/Qps8KfqnVUwG3mOr0f7hhhH9FU7E/f78NyKRwmywl2I7oEAq9bgZUMC
         H1s62MYEE7OHdtUR9CRSC3XLON17TIoOvRnjXJKzQmhnGyokDYU2UJBgZZkCrkzAu5TO
         2LZ1DSn8n7FKVmLSCasBLASr0kED4yV0I9rA19+Q2jYeflkxF5S5s/SgaG4bJ69Lx00h
         ojcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795643; x=1798400443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oXvvAmG2pzy+uuxzM12IQ74pstAul0Z2RZVEEzIS90=;
        b=MXe511LkIgI/eLZo2cWnrGv3ape9ZOlYwQmEBf5pf6vLeRZQM+xhUCUm18uEibZ3zw
         MAi5d14WH4oCz5l3TONvruKeazhQ/p58dOJz8lP3r6nyUK5bFT1Zsvf4KGuj+uFL59XD
         i+RgsLaWsJrztaCI/pnRfb5WuL3zUbnliqlgusMby1EYi4sqblA0N5i58Y9UTLB7F6BZ
         kxrrbd1HkgjiHux2mK/KwOo1a8pFn4B8QXB+a3HkdSvNtKpL+b2LyovyFq9YSkxr5xvp
         JraTFMJXuaQAip9qm8XXZ+Ya9ea2kuaJQcvqWM0RyKhhxbfIXQJM/Nh0eG8TnJoGcXuD
         l7GQ==
X-Forwarded-Encrypted: i=1; AL+hErETsrKSbsetr1DU10mn2gHTcB/cX1t1xZ6skFupVm2aLIbwEsGchcRUAhm5uTBZT9ChX54=@vger.kernel.org
X-Gm-Message-State: AB4q+uGti8lN6LAmkm2eRjpqobNDDdXBroXsSeCocGV0a9k4LB5vI9dB
	gc1nsBZiPKehVW8SH0cLr42UQyoumb0ZLCkSfAUGIzSrjFv8I+4eskiz
X-Gm-Gg: AZFdTZeKwH+RrJ09dSsTqDsEE1dcx+W0fDsniiuoodQXQKKH6c3IqtBcB6IdJNrBQ14
	7KZlhBOr8rKTZ1ewTiwkGsVknOGJJXzCzuMjKqnfHfe1oNHvJXPMQArxoS4jF9+IdFOhyQaoyoN
	tFSkcfBPrwMlk5rFTPH6IcwFQqfDWzPMEcWqUM/c6cASATnxGzVumPhvTWfvFrnlLgJXSpV5U7W
	l7l1RJ2MYEIxEOTibAPMfCFv7RGJzeKlaAcnLLdXibgvPkXH7bKi+pWkaYWZ6f+ODaRNnivBl5a
	bpA7gMwYbcIObOQCWWoakE2BO9U6qc5xAJYAWL0RRSbTylc4GHr4Fn8ddmyn9PXOzIY64skvQQp
	WG9KyCxLmlmjnLGMZ3ya72M5hfDFlw9kJD9jWUsYexwHWU1NeSWsy+l0xhqJTFIi8wjdcQJvjrR
	qcM3N3Opt08tnYtYx9Z+BJ8xiunY9362hku9nCjDdJbZql4mEA+UDtYdny7kA+RVhir2ANZAoa7
	JyQnDrdCoA0yiZuBhmBYPIRmY4NB39PlUB8WGm8RqcJrSkyJfyUPtGjlws4wDgRc3MTDxd32Y6h
	YbCpMNigoKWQUs1RDyco2pB0ctycfmRLkVXG4jrnPlsKuFfAKXRC7N8z/+8+cY2AdWmWvCCejBF
	6w3EJEnsRh9kCYK22E+g4wrELZ2k=
X-Received: by 2002:a05:622a:120a:b0:55d:360c:a4ba with SMTP id d75a77b69052e-5606a4bf46amr75876351cf.2.1797795642357;
        Sun, 20 Dec 2026 11:40:42 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm46295571cf.2.2026.12.20.11.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:41 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v3 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 22:40:34 +0300
Message-ID: <20261220194038.58967-1-ndokutovich@gmail.com>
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

Sending v3 shortly after v2 to address a potential regression introduced
by v2's patch 2/4 (SEV-SNP), identified during Sashiko review.

The report at
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
shows that a guest can make KVM_RUN loop forever when an EPT misconfig
occurs while the CPU is delivering an event (e.g., the IDT lives in an
MMIO page).  handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, including
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the
guest with the same event pending and takes the same exit again.

Scope and validation:
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and
  compile-tested with CONFIG_KVM_AMD=y; not runtime-tested.
- Patch 3 (SVM): fix the vectoring predicate to test
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero
  external interrupts).  Compile-tested only; not separately exercised by
  this #UD selftest.
- Patch 4 (selftest): exercises the same guest on both vendors where
  supported, using a five-second timeout per KVM_RUN.  The existing
  test_mmio_during_vectoring() covers an unprimed MMIO IDT access; this
  test primes an MMIO SPTE first and checks the hardware exit info.

I don't have access to an AMD host, so independent SVM runtime testing
would be appreciated.

Changes in v3:
- Patch 2: do not set PFERR_PRIVATE_ACCESS for reserved-bit #NPFs on
  SEV-SNP.  An encrypted access (PFERR_GUEST_ENC_MASK) to a GPA with an
  MMIO SPTE installed via a shared access would otherwise reach
  KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault()
  through the new fallthrough (Sashiko High review of v2).  Reserved-bit
  #NPFs are MMIO faults and emulated MMIO is shared-only; the SEV-SNP
  path remains compile-tested only (no AMD/SNP host).

Changes in v2:
- Do not report KVM_INTERNAL_ERROR_DELIVERY_EV early from
  handle_ept_misconfig() / npf_interception().  On
  X86EMUL_UNHANDLEABLE_VECTORING, skip only the KVM_FAST_MMIO_BUS shortcut
  and fall through to kvm_mmu_page_fault().  This lets
  handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first;
  active MMIO SPTEs reach x86_emulate_instruction(), which prepares the
  delivery-vectoring exit (Sashiko review).
- Selftest: reuse struct desc_ptr/set_idt(), sizeof(struct idt_entry),
  shared UD_VECTOR and TEST_ASSERT_KVM_EXIT_REASON(), accept ndata >= 4,
  report diagnostics through ksft_print_msg(), and use kselftest TAP
  wrappers (Sashiko low-severity review).  The test remains standalone
  because it needs hang detection and primed-MMIO-SPTE coverage.

v1: https://lore.kernel.org/all/20261220144818.1169-1-ndokutovich@gmail.com/
v2: https://lore.kernel.org/all/20261220171229.35156-1-ndokutovich@gmail.com/
Sashiko review (v2): https://sashiko.dev/#/patchset/20261220171229.35156-1-ndokutovich@gmail.com

Fixes and dependencies:
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the
  pre-existing handle_ept_misconfig() pre-check).
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it
  npf_interception() did not call svm_check_emulate_instruction()).
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).
Patches 2 and 3 both touch the SVM fast-MMIO path.  On trees carrying
01cde4eaaecaf, take patch 2 before patch 3; trees without that fast-MMIO
caller (e.g. 6.18.y) can take patch 3 independently.

Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under
QEMU/KVM on an Intel i7-8700K host; the fixed build (d4adb5ad9b45) also
compiled with CONFIG_KVM_AMD=y.  For the VMX selftest:
- unpatched kernel: not ok 1 KVM_RUN timed out during EPT misconfig/NPF run
  (EPT misconfig/NPF vectoring loop), PROBE_RC=1
- patched kernel: # KVM_EXIT_INTERNAL_ERROR suberror=3 ndata=5
  data[1]=0x31 data[3]=0x700000060, ok 1 EPT_MISCONFIG_VECTORING_RESULT=PASS,
  PROBE_RC=0

Nikolai Dokutovich (4):
  KVM: VMX: Report event vectoring error on EPT misconfig
  KVM: SVM: Report event vectoring error on NPF
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
  KVM: selftests: Test EPT misconfig/NPF during event vectoring

 arch/x86/kvm/svm/svm.c                        |  17 +-
 arch/x86/kvm/vmx/vmx.c                        |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 4 files changed, 194 insertions(+), 8 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c


base-commit: d36794e015336c3d3a3778e05a34d58dc3a0ebf6
-- 
2.43.0

