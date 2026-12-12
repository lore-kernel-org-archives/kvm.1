Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056000;
	b=1G2wBmElPbw27PFA6xPmBE+Q/2/L1Pv1y7IoYFW0n+qYCfk/0eTMiv7XJNAbyPr9yqsZ
	 KXHjn6oYyOh/rfj1fwDreQ1flbkBxhpb2wWWFuQ3ugJqAIoe5oNxZ2/js2sye1/28QoZ3
	 sLocB0u+uG6vFf+nR878EIASxdxTcOFWO4qqkMRX2PXI688FngNnxA+33MHHTSI2wmECQ
	 Lr1iJ3bD+FE4hWHSphL7KYcVeio7lJOh38FoPcEfkfYkHlDk/6OlRVLFgGHBi530SaHp6
	 1c6pfXuMpIgOu5bfR0xQC1GOWA7JI+q2YomLwXaOVaqwUVTpLwlliueCk5dXGn3L0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
	b=1kBXJCAJGVFBB3dQoXEat2xDU/63EfpfG1MAKkeulbc/w9LijN2t0dt8mVIRsVCxYNzn
	 tBAFllzVmuxcYyifQDE/Oe2cGyP4LsxZP2DQrPAfXYUi7/IKYWz7g43OXDL7qHPoXMKq6
	 i31YNtF2AWqPgiDOZbsoeKpluPUCFtdTlvoTZHQidCns/HiKRF7II32jo9n3P7L/uiiBB
	 /OT8AZxWkJN8hE5lHRm1qk5AqcHgmRIcS1wK7Fmv89QzftHl5wrFL1bHYwkFyhSNWPT/Z
	 AGlDv9KdVoB6eojVFOft2Ge4dGtiNubVZVvY+X31ZCReQtJRAjGnxM4cLRpFnCkZZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOKBkkBb;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27886606A329
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 06:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27886606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOKBkkBb
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so253674c88.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 22:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055998; x=1797660798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
        b=pOKBkkBbDrpPwm7E4QWxzFUr4feR3X4SdR4hzY6AxgtbomFHjnrRntSKfRbn/AkB/J
         pauGJUSeFS7Fb8EsKQzm0Xm0ao0PjFdM9cH/bPip7FnOYxc0Ea95TJTnqUI4g3f8LN2G
         2eD4ja1ZLoPuOxK9y7D2b/eL7nPH+jTA/sVZYkEkzYucsfDgoalYZ9FV2dP26Hmr2GWW
         6Kn3WcNeK8AZ+sjchMQd0UGgcoYOSJbvReQ22rqNqj3W/LF0zM9fBTso27CeKRkLrZRR
         PPHkDwkPc0l0LIMgabLflaKCWHc4T+6qpTqUj82wv+isBxAX9IV3kFMVh9L25LtvMjaU
         ookA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055998; x=1797660798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
        b=O7BplO/r4Xl2Uf+rEZnK04wQvRijipK+lTZ1PpCWgcL6ze93BCSQPPjSNTnNgMgivb
         T3y2uSfdrOC0xm/3gmVv3rGYRy0CCW6TgyRdaC4xky+GHCsLbKawou4hMxFsMLWoU+DN
         mdrJDdlnN7MptwDKNXf3o755o9xqqNkevCndaS1HVT9dV7fbIVgq97Bw0aVztWAiVCk1
         aFV9OwIsBG7j1Rf9O7o8AN5QQoxC6gm29GRU3U1KQUcx609NNVG3YjmYlWcA08AtlJef
         oGfapPR07llXT+N1Q4pbexjeL/XusbrrNFFZlzlRZ0eYvSKY0l/OLygkva9vEeZhvIcs
         tMCg==
X-Forwarded-Encrypted: i=1; AL+hErFmFtl0APLmsczOPR46vhS17ifBjxAEYHqN0jdL7j3t+H2b2D1ylB/czBVHRhmLQ6z+iqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1yvKGbDur0T5te68DHhzjAjXKOtTJpISRtRI35Uig3I1MtGgM
	F/Up5vIUA/S6geanrCz6HbdkfVkkxK3mVNCYJzWFDsu2ycMjwgLjQp5B
X-Gm-Gg: AZFdTZcTaviHRwvs6Y177LnqMSh6HJQHeZuJZiKBCHmkGAlhik1tR06NnEzWMhc3wJ9
	zfMZWWDPnPQ9K5Ni7Y9six1VNsr35QZh5jXXndXlep6qXqWT7fmxMmNj6JZU+l/cSZNVfRYxz1G
	Je4FgcJVhDzBEoXx3dQNxkodH1hOSG8kJqCwaWveOz4bLxq/OGdcepGHfAeb3AxOq/ZIjnPrUAn
	Obg5qB2Tc9MPjgaixRJBDFzwzFdqYpYdONyHlJuSIi5vag+FZBx9cJ7grvwjjWZgRVCuGLjFEVt
	++N8j99RLE3RaPH86tUKrholZliLqovv+ccOJEAIz49vYcacbXhIizKobQhId+JWd5/l3hQvC9A
	KGzTmYzlHZ6FW1MqMKUx2Cbzb4NuJFhnB5QFF69pkJmSweBpASdEUz6+Hh6FsGHYu4w7JazE77A
	Z91MJbQK/8il8S0JOKqeai3Y3q/cmIYF9dbUPOM6NbRnQXG5abBX1nTHiM5at56i7uj5zjZCC/t
	G9iFF8ci+j/qnPzmKda/U1pZf4lrvJ8Oj4QIKoS31z95x1XzRBm2j6FtKutq20nDwxEpw4Gurat
	SrMrkKCZEnw5xeApMdHqV+uhVyJyR/UfWCYkSyb8KcYQkR31L+cHgHSk1iPBfD0jvKmbCxlyUFg
	Ddlq/wNqvdL2ScAFNgQigmNYa22r3
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr36142c88.16.1797055998177;
        Fri, 11 Dec 2026 22:13:18 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:17 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Sat, 12 Dec 2026 06:13:03 +0000
Message-ID: <20261212061303.3478504-5-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212061303.3478504-1-youzih27@gmail.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5 allows only these injected events when the
activity state is HLT: an external interrupt, an NMI, a #DB or #MC
hardware exception, and the pending MTF VM exit (other event, vector
0). KVM does not check this, and as with the SS.DPL check the hardware
never sees vmcs12's activity state, so L1 can inject, for example, a #GP
into an L2 that is in the HLT state and get a successful VM-Enter.

Add the check, and do it only when a nested run is pending, as for the
guest's IA32_EFER. vm_entry_intr_info_field keeps its valid bit until
the next nested VM-Exit, while KVM_GET_NESTED_STATE derives the activity
state from vcpu->arch.mp_state. Without the condition, the saved state
of an L2 that executed HLT after L1 injected, for example, a #PF, would
fail KVM_SET_NESTED_STATE. prepare_vmcs02_early() ignores the field in
that case anyway.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index be2fe8fd89df..a1f3362e4664 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3252,7 +3252,26 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
 /*
  * Checks related to Guest Non-register State
  */
-static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
+/* Events that may be injected in the HLT state (SDM 29.3.1.5). */
+static bool nested_hlt_event_allowed(u32 intr_info)
+{
+	u8 vector = intr_info & INTR_INFO_VECTOR_MASK;
+
+	switch (intr_info & INTR_INFO_INTR_TYPE_MASK) {
+	case INTR_TYPE_EXT_INTR:
+	case INTR_TYPE_NMI_INTR:
+		return true;
+	case INTR_TYPE_HARD_EXCEPTION:
+		return vector == DB_VECTOR || vector == MC_VECTOR;
+	case INTR_TYPE_OTHER_EVENT:
+		return vector == 0;
+	default:
+		return false;
+	}
+}
+
+static int nested_check_guest_non_reg_state(struct kvm_vcpu *vcpu,
+					    struct vmcs12 *vmcs12)
 {
 	if (CC(vmcs12->guest_activity_state != GUEST_ACTIVITY_ACTIVE &&
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_HLT &&
@@ -3263,6 +3282,19 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
 		return -EINVAL;
 
+	/*
+	 * The valid bit of vm_entry_intr_info_field stays set until the next
+	 * nested VM-Exit, while the activity state saved with the nested state
+	 * is derived from vcpu->arch.mp_state. Check the injected event only on
+	 * VM-Enter, not when restoring an L2 that halted after the event was
+	 * delivered.
+	 */
+	if (vcpu->arch.nested_run_pending &&
+	    CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       (vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK) &&
+	       !nested_hlt_event_allowed(vmcs12->vm_entry_intr_info_field)))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -3362,7 +3394,7 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 	}
 
-	if (nested_check_guest_non_reg_state(vmcs12))
+	if (nested_check_guest_non_reg_state(vcpu, vmcs12))
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0

