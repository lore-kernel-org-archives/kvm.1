Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191715;
	b=s9SSgHgqLflsrYF3+8nnPV0TJsTWPZdtp11tAN0KNd7cR6pmTEhrr7DHykIPqmWQd8cO
	 DhQ4ubxlDfWRiANt6a50yh1EzBa2qrFwI04jCZBISHqok9S9XlmOHWYLxFXltma3WSMC9
	 km3M+beb2N5rwNVL8k8PFue/iVoyWsvgRmOroeMWqEFKdLW51vOpJNL+JYA2TgY0unHLK
	 LUbLQOt7ls4al8Bu7wbb1+p6mJNbpEpdJMTAO32TyyaTkF2V1xGYRlys3AlD2KSSo9XPT
	 YL5oPUy10mH+GA5xIqNRK3Isy8xYzHe94oCJP8WrrAUKu8iyd/vW9XsSa8jLvz53U9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191715;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=Tk0kvIpTmVOpXi/9npQ6pXji9OTjoHnb14187px39Iw=;
	b=Ebbf8v6R3CTT/y8/aSt1a2Qtpb77yglm+W6AlVi7PUmSqwj+smhQ1mZ1/phpE+iJR8p2
	 8+gYuPtWNT8dsbRemYu1WHQcM4kYLnicxfIugfvhNLz9jKi4RcVaPdSSfUqoWSEc8QfFP
	 4aHMwo7X8nedkPIxwE3981D56k+s/94H0AB9cESPX2RNsmsf5lRYrrB6kFWrz9pecCR3c
	 6fOZxI7SDtcfYinLo6l2VeUyBcXVJiaZOuVuXJnf0COSQdDPdP3cHlEYKI9SX9dbz6KJ8
	 bbF9hiXb0bFncA4/XHi6hxKQK30o7FSxcHYA7Te0xj3lyctnsPWHeb/n1OvtRfz7ZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=JB6q4Fw2;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C925D606A31F;
	Fri, 25 Dec 2026 09:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C925D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=JB6q4Fw2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Tk0kvIpTmVOpXi/9npQ6pXji9OTjoHnb14187px39Iw=; b=JB6q4Fw26DSOIUlGWNBaznhps0
	+XUvilSotqor2F8X6cPGmisXD5ku2ifg/stq+Cm/MwaSfORqtBnkY8AyOipop7bU2QhtA+CS2oFAA
	X0xYjPKwP9N84Neh5TrQywQCOfe743/dKz3Jh9r6MIfcR1R3QY9522LU5Eh2a9twz40EQwQoZ5q4B
	Xpa6gwfd6c/nfACIYl7YGtqySvIlCS2LqIM8DQj/D9aBr/TqUWDzZNMyVGgVS5tpqAf0QXCaMwB8d
	QPq0rqZ/JAYTCyp2V+yk+urx1bKTfzFqQWGvitt5wOm2s7Xzk505O2XBAga2nm0amQYXJkjvVvdY5
	GteKVxSw==;
Received: from mailer.gwdg.de ([134.76.10.26]:55340)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1ny-009apB-2q;
	Fri, 25 Dec 2026 10:41:42 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1ny-00000000LWV-3XmG;
	Fri, 25 Dec 2026 10:41:42 +0100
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
Subject: [PATCH 1/3] KVM: nVMX: Don't lose a pending MTF VM-Exit if VM-Enter is canceled
Date: Fri, 25 Dec 2026 10:41:21 +0100
Message-ID: <20261225094123.4018057-2-amirmohammad.eftekhar@cispa.de>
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

If VM-Enter to L2 is canceled, e.g. because of a signal, and L1 has
injected a pending MTF VM-Exit, have KVM synthesize the VM-Exit.  When it
cancels the VM-Enter, KVM puts the event in vmcs02 back into its own
queues, but ignores "other events", i.e. MTF.  L2 then keeps running as if
L1 hadn't injected anything.  An L1 that uses the feature to regain control
after an instruction or an event may not get it back any time soon.

Hand the event over to nested.mtf_pending, which exists for MTFs due to
emulated instructions.  vmx_check_nested_events() does the VM-Exit once the
nested VM-Enter has completed, and the flag is part of the nested state,
i.e. survives live migration.

Fixes: fe3ef05c7572 ("KVM: nVMX: Prepare vmcs02 from vmcs01 and vmcs12")
---
 arch/x86/kvm/vmx/vmx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 47608d6f015a0..bfd293fb0ca9e 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -7208,6 +7208,15 @@ static void __vmx_complete_interrupts(struct kvm_vcpu *vcpu,
 	case INTR_TYPE_EXT_INTR:
 		kvm_queue_interrupt(vcpu, vector, type == INTR_TYPE_SOFT_INTR);
 		break;
+	case INTR_TYPE_OTHER_EVENT:
+		/*
+		 * The only "other" event is a pending MTF VM-Exit, which only
+		 * L1 injects, and which is seen here only if VM-Enter to L2 is
+		 * canceled, as it's never reported as vectoring info.
+		 */
+		if (!WARN_ON_ONCE(!is_guest_mode(vcpu)))
+			to_vmx(vcpu)->nested.mtf_pending = true;
+		break;
 	default:
 		break;
 	}
-- 
2.34.1

