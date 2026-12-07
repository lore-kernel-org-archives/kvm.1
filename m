Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625334;
	b=klHWf1jDnqzB9mYVhNMwxD+l2oCR5eYAUtKACRkcu8Bb/RyCkcg88eCnVEuq/PInFTZ3
	 KJS2O/RuBfHwGR3tHgtYHQewij0d093IL+eOPYtyIhDzpxYZ3gfy4VV7nkXU5/uyi3+AR
	 4n+udYzkXY7Cs25/fSVFdPH7PMleLaYJ6xDoH8qHuOv61zkcZKWbWZ4Q6F8+G5fWHvhdL
	 dMMnhodcI4C4Qz7TEHxcqBDBl2ft2OpMGb9TFlj1ywH5koySqt0f+L/osI1haQMa/qerA
	 z3zgWKd/Xf6K/8f4wxrKMBi3dXaJsri0lsHH7cNwio25kXVp2uzg4FZPF7Qy+IGr7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5+KacZ3PvGsabrmiNu4Y5pKiScd0G4yGPlyflKuJJU=;
	b=NaPi5jjEvLFy0QzdP7id2pm0EGKQ4j5I6wdAkDtAqqKT1DTpnMZNcjbAdyqy5k1O4p24
	 6vKiqyuUDTHKu7zSA08n25ZA1oBS+xiNKKbnT0TQyUG9d1CYdn03WOI+84aZcRGVPd4O8
	 cZfRR4aj9tlLxp3qrdq6LAl3y5/GbivdZvGOOcQQN3f46U0X+Rd+kLj4VwA+oLs6ST7q9
	 oHlTTn2WXZKa0hSIbdNggxg2qlTCb+4E40i/kGq/Mo7c74P8qipNcvMPV3dDzmTc0T5PW
	 Xdbnr6oaxPkvihW3nUi1QWGEzgKmXo9SbRW+DzkefIuCZgHRJQTz7/9x78YjfLw/Xkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMrUBLRR;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C319606A683
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C319606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMrUBLRR
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so1058675eec.1
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 22:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625333; x=1797230133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5+KacZ3PvGsabrmiNu4Y5pKiScd0G4yGPlyflKuJJU=;
        b=MMrUBLRRXtpxn1zwsXpEL2GLU8FAOax9bmjbdz+uIXGIMjTZag/7W9sMR02UBTkTNf
         QAuxB8VarpOc915jVxY2wOwpXkbwrKoxuUFMYNkmZPTd+Mt3ZWZinY8GFBlhb2z7S0+5
         ab3/6ECUQC5o0tUVKxL9QzkwjvVAXds52Xj747AY/5dGxVp0U0ywK17IA6KPxAoEieCh
         Qdal+SXPoVHsmDf0rRbjqwGgMzVdHGDdJJS6nkWk0LEYf2vlHTGDKRU8tDAsOuzW2rAf
         r9sMAZs30nJXHxQcdzJO1JQc75ZfNFyR8TzFn3ZkJFGnyhqOQJh5X1LAYPOev9m6AAg6
         i+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625333; x=1797230133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5+KacZ3PvGsabrmiNu4Y5pKiScd0G4yGPlyflKuJJU=;
        b=tSSAO3ZbeSbGJjFKQQ0IzIIrslfz+d3KOZm3RwlDDASsS+HPUS5g2BZiCbtHpNt51W
         3ljvcma/aMCNG80wYZ/gsBO0FbT+ejA8nOQ1icA14o9lSjmHyxtCMSe9P1YnZnBQ2mvk
         4fTwe9c7GgUXNEWQUFd3hUzNpLsxnjUOr5JA/sK3XpUv3c0TRGvf1TaFvaqLGMxF6idf
         gWZlC8MF4d2I5uEtltWJQZg2FNi12zmCeggB3CoKgD61wUbgnyzt1g56On3CjeyWd4M0
         zVryvNehvgUc0UJbreJinhbhVvHgfeNyNMLU6vQSQQAjCwzaV3rBl7E+aBW36OXPRuMm
         Svng==
X-Forwarded-Encrypted: i=1; AL+hErGBzsQpLYizVZhDFQ7gWuXYWe+Y51FguY3gxozLbWqq+5loDfuwt289L+c1oth0OZJ0JEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm88573MxH7E4PEInDXzwNcMWBXKGWWhJ2tUiUIlVAvocf5HxC
	qJpm0pQSSNHnRtHOtE+oHMZ6wWDpqilWFExuQIa8kInc5pbCtT0BeBRT
X-Gm-Gg: AZFdTZcdslrdWVgsW4YoGHFfZARN/p2AJgeRkO+8bvJFY//Gqzx92MpKGWPPafMm17j
	y2xyXIgLYy0C9ccRj8Npv/qgyL0ssJMo/3KTfwkHLdrCz0CkL0GPTLa4eTpsFpHjKIHiQWfmsv3
	HhBliT4CGt1P2BsDrV5X9vYUiMOM4bz+6SSXYtf+GuQI/ppSon0PbZOlrLTmt2p7D8izi/eJFkX
	Eslc7144j0txDirMLyTEH/PDWKA7vY4i1IXAzFjq5JtOfi+gSPi8sudWCUBPVEsOKjLH6E1yYb0
	YSa6GGNlDd8XzUQSfl5IcplYbYXa4xJ7ydMV4Ml6uq5JGW1wEdjK8ULfTg5gxynK6a3GaivK8aW
	DzIzcfYzioZnNyigzZCuQFc4D5ONd3Hg/OwekXsoh452f6O5kexL4PMctR6nKf/toZek0sMZ/4I
	QVHWHLOiS8Nft0FLMQpeeqVq9igA/p2Yyfk055Ypr0eeeRRGb0VLz1GraMizopKpuH798MJRWnY
	zCILqhqMKHwy0lkXGkPAhHjBA2tWQdd0GUO+6jwYQf+/pFc0MA+2jXQGJFDtsvMN6KBKhSQdP8g
	9DggsFlXWqqEXee2XWAqGzIdZn+CijQzw3f3LiH9qARvMrTa8k6NVjMBBqv2HI5sGgCoVYzXEov
	BRdyIACg=
X-Received: by 2002:a05:693c:69d9:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-387521619f6mr8528416eec.9.1796625333400;
        Sun, 06 Dec 2026 22:35:33 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:33 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Mon,  7 Dec 2026 06:35:22 +0000
Message-ID: <20261207063522.3605425-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207063522.3605425-1-youzih27@gmail.com>
References: <20261207063522.3605425-1-youzih27@gmail.com>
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
the next nested VM-Exit, while KVM_GET_NESTED_STATE syncs the activity
state from vmcs02. Without the condition, the saved state of an L2 that
executed HLT after L1 injected, for example, a #PF, would fail
KVM_SET_NESTED_STATE. prepare_vmcs02_early() ignores the field in that
case anyway.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 35 +++++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index fe7dce3879b8..af6d9f64f920 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3282,7 +3282,26 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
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
@@ -3293,6 +3312,18 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
 		return -EINVAL;
 
+	/*
+	 * The valid bit of vm_entry_intr_info_field stays set until the next
+	 * nested VM-Exit, while the activity state is synced from vmcs02 when
+	 * nested state is saved. Check the injected event only on VM-Enter,
+	 * not when restoring an L2 that halted after the event was delivered.
+	 */
+	if (vcpu->arch.nested_run_pending &&
+	    CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       (vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK) &&
+	       !nested_hlt_event_allowed(vmcs12->vm_entry_intr_info_field)))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -3391,7 +3422,7 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 	}
 
-	if (nested_check_guest_non_reg_state(vmcs12))
+	if (nested_check_guest_non_reg_state(vcpu, vmcs12))
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0

