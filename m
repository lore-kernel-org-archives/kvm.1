Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952491;
	b=dQmPRcgSNdeX2jNW99nHrPqwqANmi9wvuevq6v7UHUntMAUGyvsBcur+iZQ6NxEgL/Ke
	 fmHoNgOMUBCjco08yzdxxom15iaY+CVp93BHLynfM4bjbvbpsSLK7AQ8+9t6x947apxAI
	 08SVjuZiF5YBH6Uif2Bwpqkyn4qlGRc6n24y/CaNO2FPcxvfq5yY0yI0onRnOPMLdrC6Y
	 JJLJ4tG0F3B3eOyM8otmq/gkBPZmeCoLYzLCX0kvRr7LEcKC2ZmX4J7iUk++kAtE0SSlf
	 /GDWPQwCZHkkeXHwhCIPxIwljH5sVwMylIMP1h3keD6jq9iT2HqxrAfOhkZ40a5CBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952491;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=Tc3c4eINn7lcGxICVe2/Kl24d3rJG2Zm0DWP7ih5HXU=;
	b=yiwAStGYHklnoTexhtdLmekKiahdprkYdHIZRqMociCDNcTv+elhFMv09TWdX1kshzOw
	 ZZ0x2p3cEQBaxH99sWzdfKJNBZyDbMyreu7doGXZifsWly+cincW09UvfD6A1S/gkBh2V
	 Qj2ahvdZMffCSt5uFGbN1S2U8RCfHBEIOR+I2lWcEtPDnwPzc1VHer+IncfWx6qZPKYlY
	 1UwsnVmjx9CNuFffdCv5FEFESB+2ilnZn1WOKTFQU4rWHjq4Ifm8zIHEDSKd9v8RFgCtr
	 usd/lsFQqbdC7faNvoGbhPHGWC8QWMzzktRk9Qz+TcSoIt7QKf+A8W3IejOlevjtfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=bCsH3G44;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD5C606A31A;
	Tue, 22 Dec 2026 15:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=bCsH3G44
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Tc3c4eINn7lcGxICVe2/Kl24d3rJG2Zm0DWP7ih5HXU=; b=bCsH3G44XXdgf+dSnJWl7a83Wm
	OslN915HrLZC7tQbo1Ap97jLzLFoSnIsg9v+KksPVbZIRvGuJ6XuctM++7OaH0jLOSZdX5pIAuqI5
	pODja4eQAviPGT9g/+Vemjx4pntvsA1FYKb4CT5J19DkKhDF1gB4e/fbtZi9hSVr+fpMOX9m9vEgN
	t/rS5T5TMyfl0GPuq67mRNgHLKdarQ1bWgLKmwbve3Q3Q76T6eXVrWNtBWtEgWLKafT+P1sijTraw
	SytpILaywY5+rlBHV6GK47xDYZhaNjLJUGzPZpOR0rEI3xCKCvVjij9m//vlVbbX1Bb9nQm1tuGLO
	HY1vf9/w==;
Received: from mailer.gwdg.de ([134.76.10.26]:57769)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xg1Zc-008ti7-2p;
	Tue, 22 Dec 2026 16:14:44 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xg1Zc-00000000Tbm-3Lo7;
	Tue, 22 Dec 2026 16:14:44 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 16:14:44 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM creation fails
Date: Tue, 22 Dec 2026 16:14:31 +0100
Message-ID: <20261222151431.2706998-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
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
X-ClientProxiedBy: MBX19-GWD-05.um.gwdg.de (10.108.142.58) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

sev_guest() asserts that kvm->lock is held, with a waiver for VMs that are
being torn down, i.e. whose users_count is zero.  That waiver doesn't
cover a VM that is torn down because its creation failed.  If
KVM_CREATE_VM fails after kvm_arch_init_vm(), kvm_create_vm() calls
kvm_arch_destroy_vm() without kvm->lock and before it drops users_count,
so sev_vm_destroy() triggers a false positive with CONFIG_PROVE_LOCKING=y:

  WARNING: arch/x86/kvm/svm/sev.c:131 at sev_guest+0x108/0x140 [kvm_amd]
  Call Trace:
   sev_vm_destroy+0x96/0x950 [kvm_amd]
   svm_vm_destroy+0x1f/0xc0 [kvm_amd]
   kvm_arch_destroy_vm+0x188/0x230 [kvm]
   kvm_dev_ioctl+0xf45/0x1a10 [kvm]
   __x64_sys_ioctl+0x147/0x1e0

A signal is enough to get there: kvm_init_mmu_notifier() fails with
-EINTR if one is pending in mm_take_all_locks().  The VM doesn't have to
be an SEV VM, and the host doesn't have to support SEV.

Use ____sev_guest() in sev_vm_destroy().  Skipping the assertion is safe
there, as nothing else can reach the VM: either its last reference is
gone, or it was never exposed to userspace.

Fixes: ba903f738249 ("KVM: SEV: Assert that kvm->lock is held when querying SEV+ support")
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
Reproduced on 7.3.9 and on kvm-x86/next by sending signals to a task that
calls KVM_CREATE_VM, 3/3 each.  With the patch, KVM_CREATE_VM still fails
with -EINTR and there is no splat, 3/3.

This was tested in a QEMU TCG guest (-cpu max), not on AMD hardware, and
destroying an actual SEV VM isn't tested.  The patch is against
kvm-x86/next 692aec42b449.

 arch/x86/kvm/svm/sev.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index f91a477fbbbbb..16850b6ef63f4 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -3004,7 +3004,12 @@ void sev_vm_destroy(struct kvm *kvm)
 	 */
 	sev_free_have_run_cpus(sev);
 
-	if (!sev_guest(kvm))
+	/*
+	 * Checking for SEV+ outside of kvm->lock is safe, nothing else can
+	 * reach the VM.  Don't use sev_guest(), users_count is still elevated
+	 * if VM creation failed.
+	 */
+	if (!____sev_guest(kvm))
 		return;
 
 	WARN_ON_ONCE(!list_empty(&sev->mirror_vms));

-- 
2.34.1

