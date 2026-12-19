Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695206;
	b=VW4L6J1PmNdtCEFZbFLO84JNowo1eRY+3eoO6pJFNSyudyx++Tc2iiNryX+lqZKhn0XA
	 pnY5m7a9PaavFJVcCm0QbgLoSdpHR/4gRSgis7rVnFPMe8JPgEQCiJGJGuSi0iduk5ZbN
	 O0Xg3+SSth9es5f8kRrgJxtuy5hdaj+s/FEf1LotVOyCiWt/zuxp8kPi4xcBOeadz5nkD
	 i/Ai5UaLU1Raa5tGcooUlrb6qrkzePrPhQtTNjiqidjFJjar1+wddjerR6o1RMmj1Rk1Y
	 iD054bTgoZuuBL8LAKslcr8iKvFPOVmgK0t8cQve9u1GQ/KKrtUHvbv5Gwvkw8k/r4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695206;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=/fTr98sau5TAxzDBhwmYg9EIuJ8H+CoUYEhcu2eKBZQ=;
	b=onkICKOHKRGCdDsHNCyp42NoIsenI9OglvuESRXD6y2euPx22ou1KM8xTpFvIFXUY34r
	 SxqbaWqTSfcaEnX+RQs5FKwaAbACbzPMQPO8MBEAsDftzxSyes8mZmHm7eP9YbQAEUs9N
	 /k8+kw0s9YsYdOFYbfZ+J3f2gf02Bh2FoYT14MM3PJwSldTYXUIu8w7hY6r5/nKEuaj4S
	 YqvYY6vi9/YXQVtxYeCVmgfsLpLGB/h5vkA8ZmDbPEm1W2Hqs9Xj1Pi7xAcZznl8UHMVo
	 wckXBrpWajZqT402JENRQfsXpTOwmt5Sq+7KtXQ5/eiSEqx+10T+hRX0paKKoEPkDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=hLQqu4Nu;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021FE606A33B;
	Sat, 19 Dec 2026 15:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021FE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=hLQqu4Nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=/fTr98sau5TAxzDBhwmYg9EIuJ8H+CoUYEhcu2eKBZQ=; b=hLQqu4NuTjC1vCgcugbJbUmx+p
	N+cnekT7lcOM2cAf9Ckf60JEOfrT2H7+TnORw9+AGSEq8+5O+gIwg1oghe2dE4Ygr4i0Mv+60dQhZ
	rvFoPq/T2Qr4gLMNsu0O7lqrg7ibImnq9Et2FoD5H5ZKecu+/uEvGrrIZamvnnU3Sm4HKhM/+SjrM
	ra5TA6+rBdlpmVgkN4EqaPwjbgW1qAcmtjoJejh6yanriLMGozfhlzWFXzqXdyRsSnRDkEWL9yh1h
	P1uUItTO2Z3zbqpmqTR+vzHfZZ8vZvHTvVpwK0lGdmAx27olb4qXEpbCTYGS/I2pu+4Wk/qzhzv94
	QQmXneIQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:59418)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdt-007ZEP-1k;
	Sat, 19 Dec 2026 16:46:41 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdt-000000002KS-24E9;
	Sat, 19 Dec 2026 16:46:41 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 19 Dec
 2026 16:46:40 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 1/2] KVM: nVMX: Check SS.DPL and the injected event on nested VM-Entry into HLT
Date: Sat, 19 Dec 2026 16:46:21 +0100
Message-ID: <20261219154622.4082832-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: mbx19-fmz-01.um.gwdg.de (10.108.142.52) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

The SDM's checks on guest non-register state include two for the HLT
activity state that KVM doesn't do:

  "The activity-state field must not indicate the HLT state if the DPL
   (bits 6:5) in the access-rights field for SS is not 0."

  With a valid VM-entry interruption-information field, "HLT. The only
  events allowed are ... external interrupt or non-maskable interrupt
  (NMI) ... hardware exception and vector 1 (debug exception) or vector
  18 (machine-check exception) ... other event and vector 0 (pending MTF
  VM exit)."

KVM accepts both.  With SS.DPL=3, L2 ends up in HLT at CPL3.  With e.g.
an injected #UD, KVM skips the halt because an event is being injected,
and delivers the #UD to an active L2.  Hardware fails both entries with
"VM-entry failure due to invalid guest state".

These go along with the checks added by "KVM: nVMX: Reject nested
VM-entry in a non-active state blocked by STI/MOV-SS" and "KVM: nVMX:
Reject nested VM-entry in wait-for-SIPI with a pending event injection".

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 arch/x86/kvm/vmx/nested.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index ff677ff64108..9197d4e596bb 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3269,6 +3269,28 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	    CC(vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK))
 		return -EINVAL;
 
+	if (vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT) {
+		u32 intr_info = vmcs12->vm_entry_intr_info_field;
+		u32 type = intr_info & INTR_INFO_INTR_TYPE_MASK;
+		u8 vector = intr_info & INTR_INFO_VECTOR_MASK;
+
+		/* HLT requires CPL0, i.e. SS.DPL must be 0. */
+		if (CC(VMX_AR_DPL(vmcs12->guest_ss_ar_bytes)))
+			return -EINVAL;
+
+		/*
+		 * The only events that can be injected into HLT are external
+		 * interrupts, NMIs, #DB, #MC and the pending MTF VM-Exit.
+		 */
+		if (CC((intr_info & INTR_INFO_VALID_MASK) &&
+		       type != INTR_TYPE_EXT_INTR &&
+		       type != INTR_TYPE_NMI_INTR &&
+		       !(type == INTR_TYPE_HARD_EXCEPTION &&
+			 (vector == DB_VECTOR || vector == MC_VECTOR)) &&
+		       !(type == INTR_TYPE_OTHER_EVENT && vector == 0)))
+			return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.34.1

