Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695167;
	b=Aoc1m48RoZstQ5KQSaTPhyjbQeOYsRgrLCC4qhPkeZFItiStGITu7jq8gDArlL9sB6wK
	 oLCrXJ07ClEAmHOkDql1qB/EujxS4R8nkjAcc8HA3PAgZugzaCzVjs70hssINqCvsRdp/
	 wsiJFOgiXTr3CvjKmkIs5dRcptYaqwVCejShyinJ9Bvn67nC+Y/bev/euNI5YrKIstsdA
	 Tb8I2DpIZQR+PuJJHiPAMoBD++Z5OLjMRcnKNCR9J3Wvc8UFB3evu9PYnyhkjVlNr4QjU
	 BNZZ9PftQzTpFZWSgwZ9S4UYGGr/vXphzYu62X1oELOIBkwsCIjMMTm4zXnOPTOQ/oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695167;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=hu9Ha9FPcY1opdi1LrlH/nkfWIaNG6T5vQu2QQG0IAs=;
	b=Z0mtMfq7tRvbHQot9awMclf/3xNKtC+rFGqxioSpbDpgo4nawQKsHhd1jrux/0aqrerC
	 zAzTidaPE82p6GauPmv854TWYhCGDT6bIZX25V5EMK9ZukAYlrOZIFK/tMTdjjJR2Uaad
	 xcjQrMQ2zXq5MAj0gNYwuNwCwTti3dh1yELL6+yt53HoJIBI+jg9VHPYDHalbPghIPVDX
	 wy6o4yzU0LNC6yNzGC5OeQv1YUSyoVWcX4V9uB52XwS0EQUljjKzp81rpz8Rx6pMAeKPc
	 6SToatEvzGffW7gncZrr1T0ViQesAEeTQFI5n6vCdpu+5okvC4htJ/Y4hV7xDSdLqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b="EG1Z2I/I";
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90CF606A338;
	Sat, 19 Dec 2026 15:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90CF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=EG1Z2I/I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=hu9Ha9FPcY1opdi1LrlH/nkfWIaNG6T5vQu2QQG0IAs=; b=EG1Z2I/IjGb2DQAQxlDPQSICZU
	jg3mSMXS+LFyk4QFUjzPi88w2ovmrKo6kAs9yoNcTMlzSlPC2Es7+BLpxpW6aq61lw1T2YwAgVAdr
	KM9dJaVOFBgXl7D+ycJO1qc3WyIWAGRjbz1eRkIQsvUrz3DXZYDQRDDSPWeBHUIxFj8I/7sTLp9Hq
	aLqq8M7/qKBFbPkuuZX3l3iwanBXMJblCEeNvc19Ky4Qjmf7x/KQEc5NeMVwBYvaJYLKjXU5CWeBK
	q9hRQxgbqCCkkSIS/iKr8deyWlgR/M31RTBmrDTDN9O9xJrs5dxMLeqmzKhDaFlswI4saVvwD0xaI
	BZ4a0Law==;
Received: from mailer.gwdg.de ([134.76.10.26]:53080)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdJ-007ZDj-0V;
	Sat, 19 Dec 2026 16:46:05 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdJ-000000002Bu-0QFp;
	Sat, 19 Dec 2026 16:46:05 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 19 Dec
 2026 16:46:04 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 1/2] KVM: x86: Don't process INIT/SIPI in KVM_GET_MP_STATE while userspace I/O is pending
Date: Sat, 19 Dec 2026 16:45:53 +0100
Message-ID: <20261219154554.4082373-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219154554.4082373-1-amirmohammad.eftekhar@cispa.de>
References: <20261219154554.4082373-1-amirmohammad.eftekhar@cispa.de>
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

KVM_GET_MP_STATE calls kvm_apic_accept_events(), which calls
kvm_check_nested_events() if INIT or SIPI is pending while the vCPU is
in guest mode, and so can synthesize a nested VM-Exit.  If the vCPU
exited to userspace in the middle of an L2 instruction, e.g. for PIO,
the instruction is completed by vcpu->arch.complete_userspace_io at the
start of the next KVM_RUN, which is then after the nested VM-Exit, i.e.
against L1.  complete_emulated_pio() replays L2's emulation context,
writing the data through L1's MMU and setting L1's RIP and RFLAGS to
L2's, and complete_fast_pio_in() writes L1's RAX.

Don't process INIT/SIPI in KVM_GET_MP_STATE while a userspace completion
is pending.  KVM_RUN processes them after the completion, and a latched
INIT is reported by KVM_GET_VCPU_EVENTS in the meantime.

Fixes: 1c96dcceaeb3 ("KVM: x86: fix apic_accept_events vs check_nested_events")
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 arch/x86/kvm/x86.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8633f92d4d64..75c71c28c5d6 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -9070,9 +9070,18 @@ int kvm_arch_vcpu_ioctl_get_mpstate(struct kvm_vcpu *vcpu,
 	vcpu_load(vcpu);
 	kvm_vcpu_srcu_read_lock(vcpu);
 
-	r = kvm_apic_accept_events(vcpu);
-	if (r < 0)
-		goto out;
+	/*
+	 * Don't process INIT/SIPI while an instruction is waiting for userspace
+	 * to complete it: doing so can synthesize a nested VM-Exit, and the
+	 * completion, which runs first thing on the next KVM_RUN, would then run
+	 * in L1's context instead of L2's.  KVM_RUN processes the events after
+	 * the completion, and a latched INIT is reported by KVM_GET_VCPU_EVENTS.
+	 */
+	if (!vcpu->arch.complete_userspace_io) {
+		r = kvm_apic_accept_events(vcpu);
+		if (r < 0)
+			goto out;
+	}
 	r = 0;
 
 	if ((vcpu->arch.mp_state == KVM_MP_STATE_HALTED ||
-- 
2.34.1

