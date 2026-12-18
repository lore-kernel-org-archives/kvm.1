Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554544;
	b=jfcbOCsbxy3Rt/joRgvzlBPYNyFfguBELlyuEsS2qfz+reBHbK/scffix9n2hktZVxhC
	 kZiZVhJhkwPISeqFlDUmmI52K5urrKDiFXSoG/89xNKS0FbbbicPTnV+fQBxLLpNAEFKZ
	 fu0TPFBtkN1cZajQ5Veufkv4BH4piSu5cw+H499PRUQacrddWKYvXR8Wi+5IN+9mWPyeM
	 lCVZHYg8jFCykdGCIGNyIrTfmXUkS2SKAvMc0hMi5CIcD3JKBUFSFoe5v6BXWZarWKCej
	 HwM8idZVXutBxDAW54OKuZ82j5Mc6bjWAS4NmMigzmZU5Js04KuOd3O9F2IfuCzmGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Reply-To:Date:
	 Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3VTnbl5u4VpXr1wTDht/DGdKDvt7ueGnZgdjBq8N6ac=;
	b=xW4vggISMLwUqbhnaSKr8NMFrdsH1hYFcR+quUBlEQqC5zVm16+FU7X7HcPdjtefpeOL
	 VwRWkGE2oL9qVqhBgMf7iIqA1JXWa9gUwAJ0dkXDPopF6clx8EzpoICxDg+cO0hJMxCSl
	 jayy653fVoM3GM6RvfeJ/MpQLoZH00b/M2i0K1Vn8zyFzWiYJZAD+0bJrEPKvlbYWKdGd
	 wKIwY2dMBqe37KsOr7RDfmntZW2r4cZtxTTfSeqxiH/0fGC06miaGfuL8g8mr8Yy3uySm
	 uwWP5G2RqdO2PfbMQYPoF7iBm7LHMLNx6fOB2Tz7Vasz7e887mdr/HalU/cuXbChZXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d8xgNm7J;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6028606A323
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 00:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6028606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d8xgNm7J
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1224064a91.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 16:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797554543; x=1798159343; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VTnbl5u4VpXr1wTDht/DGdKDvt7ueGnZgdjBq8N6ac=;
        b=d8xgNm7JSgzVPG9P49LqYQ5Atvu7/Ky9hOdMkQFsl+XtSx9NNhlDXSTlNPw68+LrhQ
         EfemvCi9UIMRzYgpezVL/J/PYSQEcNMJ4IvsZRjo4TKXT+kmBVEOPnatFDxUMWcO76Jp
         nQjWJ/3xNxPTtXwqFuJeCK1ZmBgoKceMdlmjEwG07A/w91aV1q5tsVuF7mXF6SzcHBXo
         uMlFhS36BgSi9iedwpiyF9CO2xYBw4mzhl7wYdrDU3QrAjECWRLkCRTEbvtVvtuj7KaN
         Boug3z4rDZ5e6zRFfGPbOTOVycUXlTrpgUNay4paG2eOm3en77hsEox/RShpSNPlRUuw
         Hc4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554543; x=1798159343;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3VTnbl5u4VpXr1wTDht/DGdKDvt7ueGnZgdjBq8N6ac=;
        b=RuPhgggYGPmBYL2Z6XewkOVLMO+nRE/1jFRnikrp7EdvnP8Juh5eS+4MRot0kuky49
         UzK+iWqGiC/9mG3hr8+TAnDD/CRg4P5JMM2+26vDm8y1rgEBa92W0tNc6AUonTI6uPGL
         9hw3d5cGwtYa+/mPaQjiy8hWQKpxbxJ77Q1d3IgtJFU1Gure96qaNKUwuqHp75f+RWfO
         Eam0RdDOfve4GU3SKnQVo337n6P0la5yC6qOQlDXBCVnnO827vpkzki9ky09a+vHe7Ar
         O8+6tWUQGo0vYrFM1QQG/LMANew9DMZ6EettstIoK9G1O65ncattlMQh/xqtIhKR8Kfe
         eQ1w==
X-Forwarded-Encrypted: i=1; AL+hErGvqWNEbTyXNwZAxZj1J6HRNFrs8p6OxLzn/0jHpZr232x5bcbqB5yxIJnaE5m7ju1tWCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtfYHsLXrVa/uHQB1WmteMWpV7WLHIoP6Y2t0xc6UanCFXVEUX
	QcKqXdDMezh5A/5Z7qQ/CJOZ5JntMbRBFUUwVbwGWZ6soW5Ofs5lIqY+1q2FMCJoovOFRkbClvB
	NO2DR+w==
X-Received: from pjzg21.prod.google.com ([2002:a17:90a:e595:b0:3b4:51c7:396f])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2685:b0:3b3:b36e:8c40
 with SMTP id 98e67ed59e1d1-3b9701f3965mr2516729a91.62.1797554542751; Thu, 17
 Dec 2026 16:42:22 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Thu, 17 Dec 2026 16:41:44 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218004144.10618-1-seanjc@google.com>
Subject: [PATCH] KVM: selftests: Finalize vCPUs in the pre-fault dirty ring testcase
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, Oliver Upton <oupton@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Finalize vCPUs in the pre-fault memory test's dirty ring testcase to fix
a collision with an in-flight bug fix on arm64[*] (and for good hygiene).
Once KVM arm64 requires vCPUs to be initialized when pre-faulting, trying
to pre-fault will fail with -EBUSY if the test doesn't init the VM's vGIC.

  ==== Test Assertion Failure ====
    pre_fault_memory_test.c:334: !ret
    pid=23429 tid=23429 errno=16 - Device or resource busy
       1	0x400977: test_pre_fault_dirty_ring at pre_fault_memory_test.c:334 (discriminator 20)
       2	 (inlined by) main at pre_fault_memory_test.c:424
       3	0x416987: __libc_start_call_main at libc-start.o:0
       4	0x416dfb: __libc_start_main at ??:0
       5	0x400faf: _start at ??:0
    KVM_PRE_FAULT_MEMORY failed, rc: -1 errno: 16 (Device or resource busy)

Link: https://lore.kernel.org/all/20261207142851.3709151-3-justin.he@arm.com [*]
Fixes: 0a4c6ef2d632 ("KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring")
Reported-by: Mark Brown <broonie@kernel.org>
Closes: https://lore.kernel.org/all/05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk
Cc: Oliver Upton <oupton@kernel.org>
Signed-off-by: Sean Christopherson <seanjc@google.com>
---

I'm going to chuck this on top of kvm-x86/next as soon as the lore link is
viable so that linux-next stops failing, but I'll ask Paolo to grab it
directly for the "official" commit.

 tools/testing/selftests/kvm/pre_fault_memory_test.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/kvm/pre_fault_memory_test.c b/tools/testing/selftests/kvm/pre_fault_memory_test.c
index 9588781fc540..1f4a7eedc916 100644
--- a/tools/testing/selftests/kvm/pre_fault_memory_test.c
+++ b/tools/testing/selftests/kvm/pre_fault_memory_test.c
@@ -312,6 +312,8 @@ static void test_pre_fault_dirty_ring(void)
 	vm = vm_create(1);
 	vm_enable_dirty_ring(vm, TEST_RING_SIZE);
 	vcpu = vm_vcpu_add(vm, 0, NULL);
+	kvm_arch_vm_finalize_vcpus(vm);
+
 	gfns = vcpu_map_dirty_ring(vcpu);
 
 	/* A ring entry is a host page. */

base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.98.0.rc1.299.g237ac43ce3-goog

