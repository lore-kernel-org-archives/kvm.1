Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191715;
	b=PRMQxxsvPlghECzsQmUCC3iq3X7XLn1xb3NyO1vuDY5D4oNViTIL2oQUKwZNXoae3nIb
	 2DRVYW2GMUnjOJgVg5ZISgkAbMHqxYIel1G3XhRyxOJVgPtS6XEsAHhMb77TRT/Mi00vG
	 5uEekZPFRUW7hDlPri+KZ3skVcHhz8Huuw36K8lOTckpepBrvOXn/uUczgwC9/tEjPT44
	 rrb9akqpjBjAC52+2K8EsDwfoaCgpsTplGaz9cJZh4Ks+glKYHA8+ZvVqejmkNqUCADvg
	 C7HTJ9sa1bJEArLS271lDql1M2jKvlBGKG61FKh/wTmoefyzuW+IJOUB9dXDIJTObZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191715;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=EfRHLrnQP+DNi90p4+p4uaoIhmypW9TFK2/jJuGTEu8=;
	b=ZISuFNMktSAkF9bATOjPmGH4usTQ/JMWZzozm3XynUff3YF1n2Ni2tr+cEQhAQcDC2At
	 vEjXkJyFiXgLdeWCdSKp8nL8kPZLousZcbI2PHagNoPn91fjzi4QiHBxakfVAoge4Kbqz
	 GoWB4arE10Ce7VlN2xl41rKOEJAwfkAtEagu0QaF63GVtUj4MiOc63f1N+xEoyT9Z0Kg0
	 0bliwij/ZHaZ3rlE+0rrcaGIdJ0kTtUB7P9au9/OCVOUmk4BN+Fq4XPZ/5n9h2gUtzVE+
	 NEf3HZb9t7SMgtcAP+8ioxS/gicvYe84CRG7EyXIWFNZUjcDLeMQOGjWm0r8i7m9ejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=a7aMfG4R;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93A9606A321;
	Fri, 25 Dec 2026 09:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93A9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=a7aMfG4R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=EfRHLrnQP+DNi90p4+p4uaoIhmypW9TFK2/jJuGTEu8=; b=a7aMfG4RMaL/jIHtDEjxAu1Lff
	A+cI4pTYfLK4qV+FkzRyChxNURm0sIj08WWqgqD6HNpoRhv8bzKSHxciTYYMgt1OZuTAVaJTgbCzN
	9rg9HX6FOLkgv+SnlEb09Em5+jh3uilSRSjDbp2QY6hLbRM0vRXPFtucp0sPLfmssc2bdd26AMDxf
	Pq9kmBgZ7F1mueaZxtkB5TqKz2S4Oi8wIbumOmTcXx0PIi6PE80RJ+Kntd2X8dVvMqcJcL+QJN/Hg
	ZysdFCK8+G+CGTRCjgJPNEcLHdZCt26RRCyfBhr3I8+Mn0bvcWedEBM/bC2ewozE9FPGVXEushBiT
	t2mE0zTw==;
Received: from mailer.gwdg.de ([134.76.10.26]:48870)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1nz-009apE-07;
	Fri, 25 Dec 2026 10:41:43 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1ny-00000000LWa-496B;
	Fri, 25 Dec 2026 10:41:43 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 10:41:36 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 2/3] KVM: VMX: Reinject INT1, a.k.a. ICEBP, instead of dropping it
Date: Fri, 25 Dec 2026 10:41:22 +0100
Message-ID: <20261225094123.4018057-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: mbx19-fmz-01.um.gwdg.de (10.108.142.52) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Requeue an INT1, i.e. a privileged software exception, if its delivery is
interrupted, and reinject it as such.  Dropping it is ok if the guest
executed the INT1, as RIP still points at the instruction, i.e. the guest
executes it again.  But if L1 injected the event into L2, there's no
instruction to go back to, and the #DB is lost if VM-Enter is canceled or
if KVM has to handle an EPT Violation on e.g. L2's IDT.

For the same reason, L1 doesn't see the event in the IDT-vectoring
information if its delivery causes a VM-Exit to L1.

Handle INT1 like INT3 and INTO.  As the vector alone doesn't tell INT1 from
any other #DB, remember the type in the queued exception.  Reinjecting it
as a hardware exception isn't an option, the CPU would push the RIP of the
instruction instead of that of the next one.

Note, KVM_GET_VCPU_EVENTS provides neither the type nor the length of the
instruction, i.e. a software exception that is waiting for reinjection
still isn't restored correctly by userspace, be it INT1, INT3 or INTO.

Fixes: fe3ef05c7572 ("KVM: nVMX: Prepare vmcs02 from vmcs01 and vmcs12")
---
 arch/x86/include/asm/kvm_host.h |  1 +
 arch/x86/kvm/vmx/nested.c       |  7 ++++++-
 arch/x86/kvm/vmx/vmx.c          | 14 ++++++++++----
 arch/x86/kvm/x86.c              |  3 +++
 4 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 0d94634abcb03..69d4ac49a43c9 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -683,6 +683,7 @@ struct kvm_queued_exception {
 	bool pending;
 	bool injected;
 	bool has_error_code;
+	bool is_int1;
 	u8 vector;
 	u32 error_code;
 	unsigned long payload;
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416f..8548a4fa5f799 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3947,8 +3947,13 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
 			vmcs12->vm_exit_instruction_len =
 				vcpu->arch.event_exit_inst_len;
 			idt_vectoring |= INTR_TYPE_SOFT_EXCEPTION;
-		} else
+		} else if (vcpu->arch.exception.is_int1) {
+			vmcs12->vm_exit_instruction_len =
+				vcpu->arch.event_exit_inst_len;
+			idt_vectoring |= INTR_TYPE_PRIV_SW_EXCEPTION;
+		} else {
 			idt_vectoring |= INTR_TYPE_HARD_EXCEPTION;
+		}
 
 		if (vcpu->arch.exception.has_error_code) {
 			idt_vectoring |= VECTORING_INFO_DELIVER_CODE_MASK;
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index bfd293fb0ca9e..3a29d9f4163cb 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -1965,7 +1965,7 @@ void vmx_inject_exception(struct kvm_vcpu *vcpu)
 
 	if (vmx->rmode.vm86_active) {
 		int inc_eip = 0;
-		if (kvm_exception_is_soft(ex->vector))
+		if (kvm_exception_is_soft(ex->vector) || ex->is_int1)
 			inc_eip = vcpu->arch.event_exit_inst_len;
 		kvm_inject_realmode_interrupt(vcpu, ex->vector, inc_eip);
 		return;
@@ -1977,8 +1977,13 @@ void vmx_inject_exception(struct kvm_vcpu *vcpu)
 		vmcs_write32(VM_ENTRY_INSTRUCTION_LEN,
 			     vmx->vcpu.arch.event_exit_inst_len);
 		intr_info |= INTR_TYPE_SOFT_EXCEPTION;
-	} else
+	} else if (ex->is_int1) {
+		vmcs_write32(VM_ENTRY_INSTRUCTION_LEN,
+			     vmx->vcpu.arch.event_exit_inst_len);
+		intr_info |= INTR_TYPE_PRIV_SW_EXCEPTION;
+	} else {
 		intr_info |= INTR_TYPE_HARD_EXCEPTION;
+	}
 
 	vmcs_write32(VM_ENTRY_INTR_INFO_FIELD, intr_info);
 
@@ -7188,6 +7193,7 @@ static void __vmx_complete_interrupts(struct kvm_vcpu *vcpu,
 		 */
 		vmx_set_nmi_mask(vcpu, false);
 		break;
+	case INTR_TYPE_PRIV_SW_EXCEPTION:
 	case INTR_TYPE_SOFT_EXCEPTION:
 		vcpu->arch.event_exit_inst_len = vmcs_read32(instr_len_field);
 		fallthrough;
@@ -7200,6 +7206,7 @@ static void __vmx_complete_interrupts(struct kvm_vcpu *vcpu,
 		kvm_requeue_exception(vcpu, vector,
 				      idt_vectoring_info & VECTORING_INFO_DELIVER_CODE_MASK,
 				      error_code);
+		vcpu->arch.exception.is_int1 = type == INTR_TYPE_PRIV_SW_EXCEPTION;
 		break;
 	}
 	case INTR_TYPE_SOFT_INTR:
@@ -7214,8 +7221,7 @@ static void __vmx_complete_interrupts(struct kvm_vcpu *vcpu,
 		 * L1 injects, and which is seen here only if VM-Enter to L2 is
 		 * canceled, as it's never reported as vectoring info.
 		 */
-		if (!WARN_ON_ONCE(!is_guest_mode(vcpu)))
-			to_vmx(vcpu)->nested.mtf_pending = true;
+		to_vmx(vcpu)->nested.mtf_pending = true;
 		break;
 	default:
 		break;
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8633f92d4d641..d69ed7fb3089b 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -496,6 +496,7 @@ static void kvm_multiple_exception(struct kvm_vcpu *vcpu, unsigned int nr,
 		vcpu->arch.exception.injected = false;
 
 		vcpu->arch.exception.has_error_code = has_error;
+		vcpu->arch.exception.is_int1 = false;
 		vcpu->arch.exception.vector = nr;
 		vcpu->arch.exception.error_code = error_code;
 		vcpu->arch.exception.has_payload = has_payload;
@@ -572,6 +573,7 @@ void kvm_requeue_exception(struct kvm_vcpu *vcpu, unsigned int nr,
 
 	vcpu->arch.exception.injected = true;
 	vcpu->arch.exception.has_error_code = has_error_code;
+	vcpu->arch.exception.is_int1 = false;
 	vcpu->arch.exception.vector = nr;
 	vcpu->arch.exception.error_code = error_code;
 	vcpu->arch.exception.has_payload = false;
@@ -3105,6 +3107,7 @@ static int kvm_vcpu_ioctl_x86_set_vcpu_events(struct kvm_vcpu *vcpu,
 
 	vcpu->arch.exception.injected = events->exception.injected;
 	vcpu->arch.exception.pending = events->exception.pending;
+	vcpu->arch.exception.is_int1 = false;
 	vcpu->arch.exception.vector = events->exception.nr;
 	vcpu->arch.exception.has_error_code = events->exception.has_error_code;
 	vcpu->arch.exception.error_code = events->exception.error_code;
-- 
2.34.1

