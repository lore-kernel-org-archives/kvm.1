Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695157;
	b=iMOq/R8DCdBuZPJ8oe3/Nfr+WwU9zRzW932y5kDledgNJvLQa66o0VlPf+AqROG5wZqb
	 ypUOjpCAfsPrQAcktJ8DDp/fvzk1XRjAac/RrJiU2E47HABKS0L112GZXgO0py7NQDBDs
	 lu5b3EyGK/8j6TgNOuysrWHUSkOhDqzOyMiSJSVfB79HVWz4jqd2BSOd2GNZrdH41Da8V
	 Tgo+TXnAhz0Muc/5ZLNvaqUwjSqSkdrV5vhz6MhdnKL54fGiBgr4cOfHk6Hhcqcp0jryM
	 rD0aAJ9hBwhQXyEDlL/a3+ZWh9Kvs2UAzY9EAkWovi90vLHGFGKe7IqmHTwVIueYxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695157;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=xTzfW/MXjndTnfRaeiJMIEZukFTeGogh6ocvSSqotX4=;
	b=blXBpEWNDRg5n3l5YcMoCH4jmPFAHxUNE4bP6+cSAd35LqUqBlj7bRy8cvKAXr/5xXOY
	 oSD7ZnRQ97o+QDc+YPpOPlcyVA0WTlvWEtNeEoX2NCOTZdugsLmDMqGji82SSm4Aonoz2
	 2pOpQFkkxqbz/+iRRfaRrHzV3ka0bQGdFHXb5nBeRvjgxdv4+2ySYLHakjOesMpjO0XnX
	 DbVYg4gyMEeXQ3lqQuw7NfXBepS9t3I7IGywaKeSTX2deTPxDmszFcdxLr3Ok9Ufd9o8P
	 0Kj7Id0UplT18zXcpT1NnUVaPereX14nNLJ+/XPt3uXQ2h+E+vBuZHhzMWxblbsXGsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=iUc537Bj;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5C5606A333;
	Sat, 19 Dec 2026 15:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5C5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=iUc537Bj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=xTzfW/MXjndTnfRaeiJMIEZukFTeGogh6ocvSSqotX4=; b=iUc537Bjpr6MX17MTjlf9N0Fk1
	WwLEx2k/ifod94Vt7Xqfmw7ZqjDo/BT4P0Dn2VLWI7C4E460TeRgSyWbRrfvrKKZbx89no3LuHItb
	av8iMZBnVgsFWzdHCcjlI16P8rUFUPy0mjIcvQZnYVCPg9SPPpizn6fRejVOftAwEZD70kTSdfhkU
	cLh1ogbO+hnFkISy4p+pBeOOW4Ejxqofq0rUbIqY8LV1AJfRxsL/ViiwWWjShb0vZVowtUqAWHevJ
	kv6/rja0PhtcJudcUynjjSJI+AZZ6dUgZO/zJBEd9qVwgJdSC07jozHrHP5vOrJThFMxjE0A5lNLI
	OiLdtT8g==;
Received: from mailer.gwdg.de ([134.76.10.26]:35672)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewd0-007ZD3-1S;
	Sat, 19 Dec 2026 16:45:46 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewd0-0000000027w-1dei;
	Sat, 19 Dec 2026 16:45:46 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sat, 19 Dec
 2026 16:45:45 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 1/2] KVM: x86: Accept CS.L=1 outside 64-bit mode in KVM_SET_SREGS
Date: Sat, 19 Dec 2026 16:45:34 +0100
Message-ID: <20261219154535.4082048-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de>
References: <20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-FMZ-07.um.gwdg.de (10.108.142.66) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

kvm_is_valid_sregs() rejects CS.L=1 unless the vCPU is in 64-bit mode,
but a guest can legitimately be in that state, and KVM_GET_SREGS then
reports it:

 - RSM loads CS's attributes from SMRAM without checking them against
   the restored EFER/CR0, so an SMM handler can return to 32-bit
   protected mode with CS.L=1.
 - Nested VMRUN on SVM and nested VM-Enter on VMX (like hardware) only
   reject CS.L together with CS.D in long mode, so L1 can run an L2
   outside long mode with CS.L=1.

Neither vendor cares about CS.L outside 64-bit mode, and the guest runs
fine like that.  Userspace can't write back what it read, though:
KVM_SET_SREGS fails with -EINVAL on the same vCPU and on a fresh one, so
the VM can't be migrated or restored from a snapshot while it's in that
state.

The check goes back to when the emulator picked 64-bit mode based on CS.L
alone.  init_emulate_ctxt() and is_64_bit_mode() now also require
EFER.LMA.  Accept CS.L outside 64-bit mode rather than clearing it, as
the bit isn't meaningless: activating long mode with CS.L=1 #GPs.

Fixes: f29810335965 ("KVM/x86: Check input paging mode when cs.l is set")
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 arch/x86/kvm/regs.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index 417ec366e5b9..e6714c399b49 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -586,10 +586,12 @@ static bool kvm_is_valid_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs)
 			return false;
 	} else {
 		/*
-		 * Not in 64-bit mode: EFER.LMA is clear and the code
-		 * segment cannot be 64-bit.
+		 * Not in 64-bit mode: EFER.LMA is clear.  CS.L is ignored
+		 * outside 64-bit mode, but the guest can load it (e.g. via
+		 * RSM or a nested VM-Enter), and KVM_GET_SREGS reports it, so
+		 * don't reject it.
 		 */
-		if (sregs->efer & EFER_LMA || sregs->cs.l)
+		if (sregs->efer & EFER_LMA)
 			return false;
 	}
 
-- 
2.34.1

