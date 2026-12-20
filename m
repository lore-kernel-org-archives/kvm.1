Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779705;
	b=wrCtJ93HEYG60g08MuxywPJVnmZf4fcR7Mx8flJJGXGsBseUQwfCVT/ydY+T/BQws7HE
	 E92N2ajLFr00K61pLEMRV0f4lYSNfVvUhkOFvRcshTUa7fv2wMIt9gqxB6R7i96LvfbaT
	 Fg9RvERV3ch1zL421zyrJv6IPuoxqnxGlYnKo0v/0Fsqbliek4z7JHWOlmHL4ekmVbJue
	 aKm8BXl5XnEnxuwwgd5ehF3m8Zt/50RJVwAuvFQH73jVkNKM514ccLU/7CFTaHyzKVMmD
	 ykc1gyOjhZSGUfP5mBCIorkhz5dkjIEgJMNKX04WL6KAsQqpdMiXBnsRhLp4m9/fDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779705;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=mB8mjOeFAF5nvOnakpJC5A0rK7cva2N8Y0i5x+JOUTE=;
	b=slAUWQKiRN74/Z/YX/ITppJItL5iihYInZ778jea08Gy98zXCI/5UoHM9ZG5k8Aa5x1O
	 QIZ9IBuA+3LX9OOZ+l7hFlbJmdn/TP/CjkYQSz1fwkpLFdAGkmbSbN/CQtGzmc6tYXcUf
	 1y7WZcHpfOy5plSaJrT8Ue53RSZU8dyKzpk7viiIUa1Jy3xZaJF8SiTf4BHfopeXlUszJ
	 KAgcrG9iTQC/1xxqgScz/+AVVv3YTdAMXVhMyIKskfovfnMJ2k18iYob6XICPewhBkVVK
	 MwcMbFsJ+yZkWZbz+cngp92aEigi74C0klFZ1b+UN2xJR5ozvEjaOZoYLcbKjGGCoKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="S/nHg2Uu";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13540606A325
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 15:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13540606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S/nHg2Uu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797779703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mB8mjOeFAF5nvOnakpJC5A0rK7cva2N8Y0i5x+JOUTE=;
	b=S/nHg2Uu1d+t8dwci7OXsigWfWdW94UT6puyjmPzuf8luF2Sb209T3hdjT8LOL9oiEYWH0
	AqcH6pbcsPKL7QCL7qMWD1CZcuZQTVIke2WkrNCY6BVyBzLtxNlfIpUpwOctahtNPorJHU
	nXxDLWzmSuJAzxUqtRpDb4spcAwemus=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-284-1kuhP11rPDSJltOryPzXFA-1; Sun,
 20 Dec 2026 15:14:59 +0000
X-MC-Unique: 1kuhP11rPDSJltOryPzXFA-1
X-Mimecast-MFC-AGG-ID: 1kuhP11rPDSJltOryPzXFA_1797779697
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E3AFB180044D;
	Sun, 20 Dec 2026 15:14:56 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7CDF41800286;
	Sun, 20 Dec 2026 15:14:52 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: seanjc@google.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	amirmohammadeftekhar@gmail.com
Subject: Re: [PATCH 0/2] KVM: nVMX: Missing VM-Entry checks for the HLT activity state
Date: Sun, 20 Dec 2026 16:14:50 +0100
Message-ID: <20261220151450.601605-1-pbonzini@redhat.com>
In-Reply-To: <20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de>
References: <20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Sat, 19 Dec 2026 16:46:20 +0100, Amirmohammad Eftekhar wrote:
> Hi,
>
> The SDM has two checks on guest non-register state for the HLT activity
> state that nested_check_guest_non_reg_state() doesn't do.  HLT requires
> SS.DPL=0, and the only events that can be injected into HLT are external
> interrupts, NMIs, #DB, #MC and the pending MTF VM-Exit.  KVM accepts
> both entries, while hardware fails them as invalid guest state.  With an
> injected event, KVM doesn't halt the vCPU at all and delivers the event
> to an active L2.

Hi,

the AI review is correct in noting that you need to check nested_run_pending.
In fact I have a very similar commit (I hadn't seen your two other pending
patch), that I hadn't submitted because I first wanted to look for a
way to avoid that.

> This goes on top of my v3 "KVM: nVMX: Add the activity-state
> cross-checks VM-entry requires", which adds the STI/MOV-SS and
> wait-for-SIPI checks to the same function.  Patch 1 adds the HLT checks
> after those.  Patch 2 is a selftest for both cases, plus a control that
> enters HLT with an injected NMI, which has to keep working.

I think the whole set of checks is small enough that I'd do it in a single
patch.  Also, the tests are more appropriate for kvm-unit-tests instead
of selftests, because they apply to any hypervisor and not just KVM.

Thanks,

Paolo

------------------ 8< ---------------------
From: Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] KVM: nVMX: implement checks on guest non-register state

Guest non-register state covers interrupt shadow, activity state, and
injected event information.  In particular, for wait-for-SIPI and hlt
states the vmentry is emulated entirely in software, so hardware never
gets a chance to flag the invalid guest state.

Check the interrupt shadow and interruption-information fields against
the conditions that the manual specifies for each activity state;
note that KVM does not implement the shutdown state.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>

 arch/x86/kvm/vmx/nested.c | 66 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index e7b75e024af1..9f654acac4fb 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3248,13 +3248,69 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
 /*
  * Checks related to Guest Non-register State
  */
-static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
+static int nested_check_guest_non_reg_state(struct kvm_vcpu *vcpu, struct vmcs12 *vmcs12)
 {
-	if (CC(vmcs12->guest_activity_state != GUEST_ACTIVITY_ACTIVE &&
-	       vmcs12->guest_activity_state != GUEST_ACTIVITY_HLT &&
-	       vmcs12->guest_activity_state != GUEST_ACTIVITY_WAIT_SIPI))
+	u32 interruptibility = vmcs12->guest_interruptibility_info;
+	u32 shadow = interruptibility & (GUEST_INTR_STATE_STI | GUEST_INTR_STATE_MOV_SS);
+	u32 misc = to_vmx(vcpu)->nested.msrs.misc_low;
+	u32 intr_info = vmcs12->vm_entry_intr_info_field;
+
+	if (CC(interruptibility & GENMASK(31, 5)))
 		return -EINVAL;
 
+	switch (vmcs12->guest_activity_state) {
+	case GUEST_ACTIVITY_ACTIVE:
+		if (CC(shadow == (GUEST_INTR_STATE_STI | GUEST_INTR_STATE_MOV_SS)))
+			return -EINVAL;
+		if (CC((shadow & GUEST_INTR_STATE_STI) && !(vmcs12->guest_rflags & X86_EFLAGS_IF)))
+			return -EINVAL;
+		break;
+	case GUEST_ACTIVITY_HLT:
+		if (CC(shadow) ||
+		    CC(!(misc & VMX_MISC_ACTIVITY_HLT)) ||
+		    CC(VMX_AR_DPL(vmcs12->guest_ss_ar_bytes)))
+			return -EINVAL;
+		break;
+	case GUEST_ACTIVITY_WAIT_SIPI:
+		if (CC(shadow) ||
+		    CC(!(misc & VMX_MISC_ACTIVITY_WAIT_SIPI)))
+			return -EINVAL;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	/*
+	 * Check L1's event against L2's state only if nested VM-Entry is
+	 * pending.  If not the interruptibility info does not matter,
+	 * because KVM has already done the checks and injected the event,
+	 * but it hasn't cleared the valid bit in vmcs12 as that happens
+	 * only on VM-Exit to L1.
+	 */
+	if (!vcpu->arch.nested_run_pending || !(intr_info & INTR_INFO_VALID_MASK))
+		return 0;
+
+	if (CC((interruptibility & GUEST_INTR_STATE_NMI) &&
+	       nested_cpu_has_virtual_nmis(vmcs12) && is_nmi(intr_info)))
+		return -EINVAL;
+
+	switch (vmcs12->guest_activity_state) {
+	case GUEST_ACTIVITY_ACTIVE:
+		if (CC(shadow && (is_external_intr(intr_info) || is_nmi(intr_info))))
+			return -EINVAL;
+		break;
+	case GUEST_ACTIVITY_HLT:
+		if (CC(!is_external_intr(intr_info) && !is_nmi(intr_info) &&
+		       !is_debug(intr_info) && !is_machine_check(intr_info) &&
+		       !is_intr_type_n(intr_info, INTR_TYPE_OTHER_EVENT, 0)))
+			return -EINVAL;
+		break;
+	case GUEST_ACTIVITY_WAIT_SIPI:
+		return -EINVAL;
+	default:
+		break;
+	}
+
 	return 0;
 }
 
@@ -3354,7 +3410,7 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 	}
 
-	if (nested_check_guest_non_reg_state(vmcs12))
+	if (nested_check_guest_non_reg_state(vcpu, vmcs12))
 		return -EINVAL;
 
 	return 0;

