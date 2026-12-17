Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516567;
	b=Y6L7YA6kSqIpmvVbQ1yFF+kDaumHnkEmwm++iClJfZECDUSXOs3Eycl4sa8K1uHbNdmh
	 fNnVWrVLIG9dv9Hvjpd8BIFrJhBtj+/SquYNEx74Ob1iGOrUYDe85ccjN00+1Xqr1k6uX
	 VX+1gU8z4w+sCFO0J23xp9tsa8rIIoAgx7m18yVsiF/geSfLBGmUf24MoEBf8CbetQmFH
	 IeGYkGmnuUjDjcgb57EPb+biN4YrH6vfAjmNzxf6fyPTccJyDTTcjrkwTe6c/LZNoYnG9
	 W9AFU72WjMcGUWAjN4hD7TshR+XcASEpNm4SELla9SsbT17VM56bsQAZMZIOu663ASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8jVyLRkkkzUky60bfRbZqgFTzfBf+Fxs3i5p/OOtaFQ=;
	b=CrNcGPElITPLQZVjumHV5zjdKcWxtW6IpfnTPelZ6xrXZCuKNvWwbFgMoownOUFbvqNQ
	 RLHRukBIISCvK1jx0jD39fz7VrnhvujdDkWHdxoN4TD47XKZPQNz+ivYA7Pxlk/fsqXTK
	 BKAjCDx6vjnQCzPee1rbFyiAsluFGPus5CYQBcvF7dmjF7I1zdtcuPbn2pHZJ+g+P7y/b
	 HQd5zD7qjofnGmA36xkBoZsqRTz0ZpsxKfSfgKGIekg9pOwPQcA8K3eLR+y4JSrDlrZCk
	 DvO2L/rHs6Fe0E81xPHqo+kw3dc86mV5UBnb4X/szFhvI/jQMLZsgDl0AHYSTsPBitA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YFnTXEsG;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA015606A32D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 14:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA015606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YFnTXEsG
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so575952b3a.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 06:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797516566; x=1798121366; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jVyLRkkkzUky60bfRbZqgFTzfBf+Fxs3i5p/OOtaFQ=;
        b=YFnTXEsG9vKpvzdIbedUFlF1hn8X9LahOrnbGjcFTIdHwByxHk799p0CDMid9ZnI/i
         fuCYfTFbGcWJ57/lM2sCh/rQPDDwXFVeHQje/D+RSVSOuKIOY0LtECZ55F2eCtNwTeRI
         7oJrL+WmeVRImRexQN4VBBsqjKbDz46fh8+zdURoNjnkXFAESxs23gJ0RW7W1A1DyrIK
         cBLwuCi1cd3RikvdFjklgKRNMyGJoq6JNdc0QYp+zqDdAyCvHI5J3FfY9KdXw/LZXXVj
         pcxuGjQCzU7Pllvo13SeMh6yIkK0IF1G4lp4vAzuPUaj1ROc9GvWCFHXmBIDTwDoRNcp
         3XKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516566; x=1798121366;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jVyLRkkkzUky60bfRbZqgFTzfBf+Fxs3i5p/OOtaFQ=;
        b=OHEe6kV1UjwLyL9d+kpiFXllF4XdFY9FZ11/5mMJ5AAmtSkFKLq9OHX1TPFcw6OFNX
         3NyOJ5z34rTi8auNMIQ23A8qyKU+2O5ST5efjCfphNnmHOtSE0QqdjCrkFnaGNkgmdQZ
         FfvTIpgWvE/Gf+WewOR57EjBAucruJLp4t3fMweTvGm8MX5irhPEzyAiD9ZRfMzw4Obn
         3ee/t3K/cAiX2hCAL5kPS1gec7DXfIgS7F8FjayzYmPuCFHfIcI2RZH+bsEmUUHJcOXW
         2bgLaUO5RkUum1J5ejWRR9lbtEcdER7U9CXWIl7OfQdD/AASsOQze1CdkFwl+rYZdlPt
         ScCw==
X-Forwarded-Encrypted: i=1; AL+hErF5mQZNmB7NSd+NrAnLFl0ivIAV6xa0riSCcSVSrPTauXH9Y182Ggo2wI5Oakc0vFGCFHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSMCGBySzWxMuiOWj2wabaMi08TpVunH3LxvxmDC+rwQHvb7dS
	GrKcKbnDysmsjb/V/QV74HQDXX/BiV1cgXZBkcZXWDqqKh8m8HVglq52c0gpsmXIjZZed1uoybB
	cY6bkQSMr41TxDQ==
X-Received: from pjbds3.prod.google.com ([2002:a17:90b:8c3:b0:3b4:f94e:f40b])
 (user=jmattson job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr1468727a91.64.1797516565704;
 Thu, 17 Dec 2026 06:09:25 -0800 (PST)
Date: Thu, 17 Dec 2026 06:09:16 -0800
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
Message-ID: <20261217140916.2942925-1-jmattson@google.com>
Subject: [PATCH] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
From: Jim Mattson <jmattson@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Per APM Vol. 2 (Rev. 3.45, July 2026), section 15.6 ("#VMEXIT") and
section 15.21.4 ("Injecting Virtual (INTR) Interrupts"), hardware writes
V_IRQ back to the VMCB on #VMEXIT.  While section 15.29.8.3 ("Additional
VMRUN Handling") states that V_IRQ, V_INTR_PRIO, V_INTR_VECTOR, and
V_IGN_TPR in the VMCB are ignored on VMRUN when AVIC is enabled, it does
not suppress V_IRQ writeback on #VMEXIT.  On AMD Zen 4 (Genoa) and Zen 5
(Turin), hardware writes V_IRQ=1 back to vmcb01->control.int_ctl
on #VMEXIT while AVIC is enabled when an AVIC backing-page IRR interrupt
is pending and masked.

Leaving V_IRQ=1 in vmcb01 across AVIC deactivation violates KVM's
invariant that V_IRQ on vmcb01 is only set when KVM has armed
INTERCEPT_VINTR.  Although V_INTR_PRIO=0 and V_IGN_TPR=0 prevent
architectural virtual interrupt injection when V_TPR >= 0, stale V_IRQ=1
still pollutes vmcb01->control.int_ctl and would cause spurious
interrupt delivery or misbehavior if any software or hardware path
relies on V_IRQ being clear when no virtual interrupt is pending.

Clear V_IRQ_MASK in avic_deactivate_vmcb() whenever INTERCEPT_VINTR is
not set on vmcb01, preserving any interrupt window armed by
svm_set_vintr() prior to handling KVM_REQ_APICV_UPDATE.  Also clear
INTERCEPT_VINTR in init_vmcb() so a stale intercept is not carried
across INIT resets (where control->int_ctl is reinitialized), which
would otherwise prevent avic_deactivate_vmcb() from clearing V_IRQ.

Fixes: 44a95dae1d22 ("KVM: x86: Detect and Initialize AVIC support")
Reported-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Jim Mattson <jmattson@google.com>
---
 arch/x86/kvm/svm/avic.c | 9 +++++++++
 arch/x86/kvm/svm/svm.c  | 1 +
 2 files changed, 10 insertions(+)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..0a81fb4e061b 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -235,6 +235,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *svm)
 	struct vmcb *vmcb = svm->vmcb01.ptr;
 
 	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
+
+	/*
+	 * AMD hardware may write V_IRQ=1 back to vmcb01 on #VMEXIT while AVIC
+	 * is enabled.  Clear any hardware-written V_IRQ when no KVM interrupt
+	 * window is armed on vmcb01.
+	 */
+	if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
+		vmcb->control.int_ctl &= ~V_IRQ_MASK;
+
 	vmcb->control.avic_physical_id &= ~AVIC_PHYSICAL_MAX_INDEX_MASK;
 
 	if (!is_sev_es_guest(&svm->vcpu))
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 3a1ddd762d58..bdeedec20b71 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -1163,6 +1163,7 @@ static void init_vmcb(struct kvm_vcpu *vcpu, bool init_event)
 
 	svm_set_intercept(svm, INTERCEPT_INTR);
 	svm_set_intercept(svm, INTERCEPT_NMI);
+	svm_clr_intercept(svm, INTERCEPT_VINTR);
 
 	if (intercept_smi)
 		svm_set_intercept(svm, INTERCEPT_SMI);

base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.98.0.rc1.299.g237ac43ce3-goog

