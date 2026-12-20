Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786752;
	b=zIeQaRxQTeQN228jpwMMDlaOjgNdN/6YAMfZaoyWYZ6W7fxSlij2FR4alOEfZA5OSEU8
	 r94U5I4G8LYDqf2g6KL9xzbxuVe+rPggivKq2S7eXdAzhxsvwZjg5J3hJgrES98Rd+9hP
	 +GTKlZuTVKG+wlRcwzq8HWpXxejEsEoe2PeGFBzAdYp4TsavBWQLH2xBlyLoYv5Hos2Rp
	 11JP8bS+rwOTZv+vvIOlID187JQzlmwZ2ROIZMsjYCF26z56p2M5pxgeK1rE7QI3gHth0
	 ThX6eo2itGsq/eHEMtLbW8xtgYXUt8NX7yVhraPGwK/n8pFvnsKOreHID7LogB8FGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
	b=2xE0rsvZd3QGFBq2n7xSH44V2a8pD6dnsvGpTMAp8bdcZiSvjvtoCdmVwOWqnoj8aAQX
	 Vl2U+pGy5ek5jj+Wn4POhUf8hYD3c29oGzhWYbkz+KCxw8JR8bUAfd0jFS4GebJP1yu6A
	 Ttw+bYFJOQj61T4k7ibgjd2cAPnmwtkE2JgJihplV/fGNphs44OBJK8zq49KsBdE7w6mu
	 cpEe5FU2NP3KuVVzxzQI3PRR35mkiznhKAmIh6D5Os5sKGm3cY2yFiTM9SzF8CulFK1qb
	 Y8wgIGVx/GoMTNBRyIGzrGU6bcYPJMktUwvWdc4r3MgMmEji20bjowuuPNagKYojADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+DEwowz;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E806606A333
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 17:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E806606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+DEwowz
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5603e0fe3bcso39317961cf.1
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 09:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786751; x=1798391551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=X+DEwowzaQYWMt0G1Mhc9eb3Kq1D/Ew+hCXuwj8PQxpM6xaVMX8MeEMvKZvRhInoRL
         y7lhsOaEkEztuxsBfDwdNxZHiSUk+Rerh5nbd9GKTw8a/WndjbbyBlgvcixXwAN3Ur3V
         gV78usC4D1cWjaY5pd/21hRU6k3Xt6AOhUDHk9BxQduJe6XsYmnDhLpHAaiziZLg4k3x
         Gtk0UHAmLnIAVxpjkYXmlg0hKP8fJDqiOuxiOr/3AvfRw7a7IRuGPUbYQ4HxaG6fPG0i
         1Muq5YK8hfVkytQ6kav2fOBOOPUByPLHI57vduCNiKSxYh1Yy/UKrAOrMLWcKF8Do4Zp
         nFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786751; x=1798391551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hdQrhcmX3qAioykJQ5CatNU/YzEYhZakXY+C5eMFZM=;
        b=WsIZSBYKPejOd5oEDjxfTYTWKI88/KYdFmy6l+T3cXdp6kdodrS7JRh6i1XC7sBby/
         ah9qBQZrZ8Mq4CFydMPuUEucQN6Ay5KLGi4l3LVkPgnEOprrLfzGyhIybZETNl0gOie2
         EHf6ZJyrv5tx1Jra2eNp8AnieShGSz3Nt73mMMb1UsPgnapx7qDgPsqMLsPOrx/Lj+AK
         dR7g/Q9UjY+l9eKtDbtacWbBqGSc7Tmeius5PcwCYwbqVBPlbOtGsvoe9I7GKy5v7AcC
         CHziGhO50O7CJcTe5g9Gh9FDgsDwzlcUG/WCoSYjrS/rNlXvrxs6pNJAeZEo1OG8RUKz
         TLiw==
X-Forwarded-Encrypted: i=1; AL+hErF9/7qB49FuHtVSYNDKrwtmt53Uxn+sjtKZj2oQWkEVZ0M3KClAA2ovLnSAEC9/9Q0veU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuNwfigAiyOUkqixOBFjqQb3iES8ppo9nwI4jJD/yVwNWGCyET
	kTs1dTYBZh5eM7z2kY0dKDee5EK9P5IDEIC3qyoNuys1LauLaJZm5StT
X-Gm-Gg: AZFdTZdHzTqqoWQqtSMn+TGsNuk5Jn5T1s9iNlDsUKpngj6e/meMul33Wq74Y+0OQAR
	Q2xKYJnBqBYATAJRean648BTkht06JDMYcFHnTBZzv2YDB5PaBoTnIotWVVGlfa67RNITwPtIts
	tscoHC+bPwAoiB2IAV5fK8IhNL8riQujZb1UnOWKVWX5haZ9CY3B/Cnw+NOW15H+fia1muwhCFD
	j3oxVLfDRDaBJlI/chXPvyzmmRfzJy4pKYHhh36morf4bxgpLqliY0yNLZEABlQL47cRN57txKl
	vucAUkq3XdO+bPC+yu8DVGSq4dXcptJstmOyu9aGbfPuVZZmOnpFoFWVJ06zltLh6FoIQ6PTSMf
	PltSYDRlDcwBqou1lVIdA6x07xSs7Nw99euuUPCpxkeK9VHIx+rRVEBEjC69qsrnZl+melQk9kP
	GDKotspnVtaPiegx0Y9gRhIk1wII817sgaJaS0DoI6jRa4a6HlFKbkzTUiKGlEo5XntQfBMlg0V
	mzlW3sIKAW0xwiJPD6QIwrieyl1zJHuIeHGqrrLW7UPo1lV+Jc1St8dUJsLCqedHW1FZKERnv58
	7Xg1a6trS/gXYy08HmaPKBjTWUlqSA4UH9xv4713wrxkKbKkQd8kwwW+gloZcfPwnLxt1IY1O+a
	asTM9J+SFFmVFoDCOteqrzFcvRo0=
X-Received: by 2002:ac8:5981:0:b0:560:7dc1:c2ba with SMTP id d75a77b69052e-5607dc1c35bmr19687951cf.70.1797786751597;
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19463566d6.16.2026.12.20.09.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:31 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v2 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 20:12:25 +0300
Message-ID: <20261220171229.35156-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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
Sashiko review: https://sashiko.dev/#/patchset/20261220144818.1169-1-ndokutovich@gmail.com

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
QEMU/KVM on an Intel i7-8700K host; the fixed build (3d9150f70dd5) also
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

 arch/x86/kvm/svm/svm.c                        |   8 +-
 arch/x86/kvm/vmx/vmx.c                        |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 4 files changed, 186 insertions(+), 7 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

-- 
2.43.0

