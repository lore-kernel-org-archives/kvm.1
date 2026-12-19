Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722189;
	b=kznZ/nhNAV7SRvEgURBf9Ob5uTEiV2bcdSq7MzL8pb2a1NPrxew+b5qJplGC5FWsOA8s
	 3vsqw9Jv8Z2pX9/X4a9VbaT62fFC8f4vxO+C+XNYF/D81z5NJg+6K6iozwf7LADIw5+RH
	 l5jnaCdI4awtuTBRU9gho27V3Z0tBQRPTz+wUqZysBwGhIp+B1HDxvfP9WfNwsOLYtzLp
	 VF3m/NpNSikfdu+MeZ5k0xZxJtx8RkGQfe1ginV3zv+Dgrz3f1QDxR1tYfp1pVLQ9d9fg
	 RpUjDjfw18CMY/cMgGB6JocoX+kysE7M0n/Gm4LbsaDvO0ph+7pqo/gNCudPGRz52Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722189;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=gi2T3xx0d9osgrSQ9+ogcT5Hpe7BZUZG5uMD+Eg951Y=;
	b=0No2IzuoPXYFC6y06/et7wXfX2ubXNONPxUmgz44clOy5k9QanYYlKD4OuISRkLEavm3
	 tZI78aVf3Pfy98q6U1XHslhPQ9HR0SQHJSF13HA37ggGnwvdp2ucaJVS0J5rwHy8O+94J
	 kgKTsy7pUobpDn+nRDZHzxI73HuLiBhCnZEt4EoZ+pDcOCOEfw1I4zUPkleORVMYOET2x
	 tI7rxdArz6pwDnzHvE0l1PRbg2QSreGWiisdBGJRieBiWtXUhmPwUcmShGxJUJkCDYRbu
	 6DdiNOla31ymFYmb1ZTOTRDqbFekal3H+8tPAFo2TfQbei+JlcGzVpE+T9qo4xoKFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b="c/8WKyiw";
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC989606A6BB;
	Sat, 19 Dec 2026 23:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC989606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=c/8WKyiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=gi2T3xx0d9osgrSQ9+ogcT5Hpe7BZUZG5uMD+Eg951Y=; b=c/8WKyiwaG2wnNo+ZzSHkvR5fT
	LmzzlV+ki/sLeGK7MOv9H4y4uzTXYaTljeOgmhU0JWbwcdQLFOQt/9EZz/yXKP+n+1xM9C9Ihp+LN
	hkw+WgSjcYVSkYdsi/3pm6H8iJosEMCsl8agR4UwKUUuBvuZvzWMRgR2O61kd9FAMh6WLHndH972l
	ewoRS9RVwyJBNZS+Zo+E1NwJ4Tfca20hAZDGJ/GjKSgoj/p80xX+AzWCITP0jFNozjYJqggL6zS54
	gQ3JhOTFtIWraPUw8Dnq1AncfeYbSjzCFqm4c9ZD9XNqYchgQPwZ20CzL6zD1QqYse35SSxP8FV/a
	ZmgrO10w==;
Received: from mailer.gwdg.de ([134.76.10.26]:56092)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3f7-007czy-0z;
	Sun, 20 Dec 2026 00:16:25 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3f7-00000000MJU-14pc;
	Sun, 20 Dec 2026 00:16:25 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sun, 20 Dec
 2026 00:16:24 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 1/2] KVM: x86: Accept CS.L=1 outside 64-bit mode in KVM_SET_SREGS
Date: Sun, 20 Dec 2026 00:16:12 +0100
Message-ID: <20261219231613.308122-2-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
References: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-GWD-04.um.gwdg.de (10.108.142.57) To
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

The CS.L part of the check came with commit f29810335965 ("KVM/x86:
Check input paging mode when cs.l is set"), which rejected inconsistent
paging-mode input after a syzkaller WARN, on the premise that CS.L=1
means 64-bit paging.  Architecturally it doesn't, and KVM already
ignored CS.L outside long mode at the time: init_emulate_ctxt() since
commit 42bf549f3c67 ("KVM: x86: Processor mode may be determined
incorrectly"), and is_64_bit_mode() since it was added by
commit 5777392e83c9 ("KVM: x86: check DR6/7 high-bits are clear only on
long-mode").

Accept CS.L outside 64-bit mode rather than clearing it, as the bit isn't
meaningless: activating long mode with CS.L=1 #GPs.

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

