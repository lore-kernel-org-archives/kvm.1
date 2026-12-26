Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303215;
	b=IO0dtHpTmtwa/2mxNEUoz70013C9dXMZpJlOdCvlrjDkTQfklnAMBOru2WQSSDEqUzYQ
	 49EeHXtfTADXbyruEaleNBWkOjVMzOyL/zQ9pitmkJwCRlweLY+Mv8gTdvhNiTPZeHSaz
	 CGC+IFl5SMXIyCxzYbzDG17iEaROGtYrEZAHl/Oj6lItbbO0hZtPjW4/CQQQ7VCNiPp77
	 xmd7Yffgn1d97KtFROIgtC63GOM015PlV39LIyq1b0BSdmbfUZKBfeQQN4WzDWZCx+yIe
	 ktmphwN8/DhkUYWYwmB00Ud+zUTre3wfKZNxlFevtA3rni2Y6Ei2YptkI5Wf0cRLsMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
	b=I6mz+3u3nhECoz6NuBQJw8tIBjEhz2gTyXlUQaNEmpLLD4O9kG/fTNb010UBy7UgpGes
	 2EZxARXM6ajFmiewk+SFqkNxEFcmki942R31hXKgoCAEoCqT8g2Lr2Nih+nbRiLhajIBD
	 Pqq9PIT//yOuLiJ4yoEhmfw5svwPGZ+ixUwpW3ZzOt4D0y6yRfACs1/vly9nVlmzmuM+u
	 iNXO82slgOqJZmtSp0DpHaEBW8lJXctbNu4tjxVolCEff3hCgU8sALhqrk3M0EjJxIg8+
	 Jr7MCPfmqtnSdK/4Om/YQNHzNfYS+7Ff+DbDN+8OFRh/SWhSPi46cjsULCoSyJBUbBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChmwKONa;
	arc=none smtp.remote-ip=74.125.227.193
Received: from mail-pi2-f1.google.com (mail-pi2-f1.google.com [74.125.227.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C61606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 16:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChmwKONa
Received: by mail-pi2-f1.google.com with SMTP id 41be03b00d2f7-ce476c5883fso44792a12.1
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 08:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303215; x=1798908015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
        b=ChmwKONaiKqsQoUNmlLUNM+IMWJTE2ulmfQkYWrQ1hQTHxUrAqkrZ3EFdSF4GC9EDA
         I3o7+WTzhhLDELKvLsCfEGl4MXGOu65nVlSSw5Hwrw/rTJ9/Agz/4kFeQdFwNgOq5SGa
         Yo1dlBQ+hf6k+rdb4QsI/BKpXo3EAs6ttRPS2G4nIRE+3pswpHQPKhdPqNdD5nnKtOJT
         h3HVBnc9DFBVP2XbOIXnh4ijU72GxCLx/gVzieiijkY/qkcnlt4vDqs+wQywZMmuEI93
         jzlnxnfotEbnqiPetzvwZ0jpaJ08+fhdDLR27IWkQuooy11JmspGC7wNSGwUADynqLfp
         Ed5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303215; x=1798908015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
        b=kwcC1EW1Zneomwzu8GVPQP4HC/TBFzy16vuLptOY/aWI/dkNzQ1QbyHA/kKQOnzb1g
         zFIUJdrLQOELpJ0Bn9gD6LHYGIYateDjGyHhXD1C8ef3L/m274IMa+MBHjrG97yTl8MC
         +cmZyAKKAyc3cvcL9QIjgI46+C2iQkfouQ3H9cF7zKYNwCFUwofdtZuVqD/ScEam58hR
         t8NZbj1cECZmM413BRO3QqEYwcxn7Ef00k7ovpbmJQIkdEup2vIZHi+1CEHQK+GOotLZ
         sqbJr3WlffFdLc/2L9snIADx8KsV4J3l84qeYcK6U29/mqYDfalENQx+D31mO8NvM1ri
         YZMw==
X-Forwarded-Encrypted: i=1; AL+hErFdavUXjyIITGraeQ7G3QwBULsLzEQlJEHe5b8X4380Wpg5tMCI6sr9rf6lZ88ABrMJyq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtt/OCL9ttNN7hP/6+9bHAVBTyUYrkGr0daaCx/+HKUVRoJ2+J
	Ddhi2/XsOc/dKatUOXCGRvCXy8VAG3EsJt6HLTwMOHjzxJhtSwZqnYgC
X-Gm-Gg: AZFdTZd8GZEoHv7iefp9aKCIk6VvMx9IgUpiZY+HpfpH8ONCq55QNRk2vxMUM5n35AK
	hAEAElOViLDTwDYVlK0LT/4FLJnP0yC1rOqLLO2tKq2RJkJnFLDCGOjqW+CVVmyE9Zu8/BXe2jq
	nFTFYqY+VF0L4U9xG79PurdjiM2el0fk9wRP6nfg/Fa0JzUzhjz03J+gD+wXHUzytG4+gR5zwmi
	xKN9UjBwJtD4FsDs0r3vB7wJ561C5/ilqGXaPJJyEFUU23jPBVup/CuNUdjg4Jw9JFQS/41A124
	FMMfJl3edj+q1jsO/0zqqOsKgvGqpOEme+qpW6Owd+Ai77ffpbO1lZXII15J4b2kTT+i9XXZ/D9
	4XTa/wtrLo7lU9DoPE/dTsjXUlo5LNRkRweV/xaqZaQyKsdokeAe7tNOnWpm5w6oTTWUDkAdKYA
	xz4Kwzsvo/poUs89aADCI2RhPcmT9a8N8yDDrifrjOFqUe6bcTv1x85N1OJEzGsodLg5X1Nbep6
	Lplnw9v7nQ6n9/3EybmIp4UprsQsa24rWazkqnVU4aOEZwfWYrUB+xQTLQiul1SFT2wED3z9uq2
	/g2K9vNYEF/LaYpjmTBGgfJ5CBj8oRY/W9ir4UCrmj8unMO/NCCHN2SnQq7iOtFctjRP2x6/jCT
	Pbsils82dgHx+vwE20OA4LcrkCRXU
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr11758822b3a.58.1798303214708;
        Sat, 26 Dec 2026 08:40:14 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:14 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/5] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Sat, 26 Dec 2026 16:39:59 +0000
Message-ID: <20261226164000.766825-6-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226164000.766825-1-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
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

