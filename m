Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192130;
	b=bCjSTHUFQ9jl9Nef3ZgIB48N33uClWRoy9Qz7Xx2m6ye+atJN9FELPrzGHKVVP3yhss8
	 z40bfwmtNreiOuZWcQInkkFLnLY9ywGIV99RKDtERIDeYL/kmQmUHUOyJLMKnzFl02duX
	 B2PrX9wd5PqNCeL7idhtyfKlpbt+lcjhjB4soTmnxBdsMkcHWYf4b84oOW72YeedxPWkP
	 f7WS7OZNrZCGk+lUS1/tARPR3OZeRnMdcVIqGCckyrSd8vF1p4M6cpyp/qcFx/xyQTIOZ
	 WGCgIXWikKp58yJnxYH6IlxBkigYr91wNwllGmhmpScsh3Oe/I+/sxMKsxHnTFaoT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192130;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=Tc3c4eINn7lcGxICVe2/Kl24d3rJG2Zm0DWP7ih5HXU=;
	b=mNAoPLC/MJYpcwRCvtq9scOAjTNGceQMxEwVwNoPpwmghzpA6j/DLeWxs875vOFb9Q8b
	 UjgiH3iLO9PS+iPHddchJFPB4YpABXLzBDHxwHWQdfS/Zd5Ur1LsDuZ3rBAHD6HCgEN4S
	 2VJOt61UOs00P5AKNxKxtcv/5Ae3N3WUkTp13nEct45fyScymY7COw5b3ncZgr+SuY4UY
	 8DmP/z8vf9WC4WXOx1UQWUyLW/EzTyrq/afl3VQ7zpnXI4SA8fLiBNAlYuRLb6RZFXyUW
	 xXeJQIC0/IU2n0CyZ8zeNUsATbjSWXP3bOOn2k1YLAfjQQBs5uB0qTM/i9odhvo97Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=J7P6MU8E;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C40606A322;
	Fri, 25 Dec 2026 09:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=J7P6MU8E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Tc3c4eINn7lcGxICVe2/Kl24d3rJG2Zm0DWP7ih5HXU=; b=J7P6MU8EA+JocX/fB5sBICTwDN
	TVkK7eZqq/kYen/DiJcvjyQU0RPdY5a0AwmUdrOLwlxpGvlK12mgS7qC+R7uR9OD4p3XdsUI7XFaW
	VbzoRjbFolaZXxhwvGQei/4nW7j1+iypcJu3LsEJImsp+1y71ryHE4P+U7rcJdCe+nsyxZGyRfnWV
	tH8C5IY4OMVIt2TxlScf3hDxHB0Z2A+uADCQv0klW0ZgZZHap8oETcpiEZJyl7UvGXxdlFi9XE1sd
	bmcOOkDLJQV2VvOmYJ5zjvMt8O2hvipileQsLF3N/WlexivPzirUYBbVYjmdGflSGoMjUd18T5M9p
	/3xdhkYw==;
Received: from mailer.gwdg.de ([134.76.10.26]:52059)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1uq-009atQ-0C;
	Fri, 25 Dec 2026 10:48:48 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1uq-00000000MRo-00hd;
	Fri, 25 Dec 2026 10:48:48 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 10:48:47 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM creation fails
Date: Fri, 25 Dec 2026 10:48:30 +0100
Message-ID: <20261225094830.4023454-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: mbx19-gwd-01.um.gwdg.de (10.108.142.50) To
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

