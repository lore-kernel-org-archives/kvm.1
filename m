Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104585;
	b=zNgtXX0V5GybwAMNoS7t773oJ9gpyPDhGeRkEifM0h/BD5Aqn/NlTvG0w+lbFwIgNR3s
	 MXFWDoLdYVtXk2k428kn86hKsm/L4Rqa7a/Ap8VnfJZZHe2XMAzkqTVZziH9/PWRceQhl
	 usxlXtOR40PQqtqvOZ6N35auAnxBytqnI/hQ3jmD+pEXPOHsYA9WyOSTper6RjfmcY6Rc
	 Vp7K3NbAw4R1k9+smnF2eEbI3gxZuTVa5xER/fwqSGbYHUW82KgBzhshRIuLNXVv/l147
	 ulBBYMrvfVPmVeEuzZvpT8f0bdn2qA1j9/wVyF9Gh90INbtLUKERGzwXJZlKDdQ0dRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104585;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=06VDNf0MLV2ww37JFuyjoy8mLCS7DdtmPvJKpjxPshA=;
	b=XFxPyiLIYufDdClPry0QduPslye5ElC5YKEGZJMI7x5Yby0EYZDRY7uhyAOiDj6XaDOw
	 HAlRTEQh0SSWzAHK/Zo693j9SuRThBrrQ5g5OfbX5UsNOpxdxRjTxFSTk/JUacxAVrTex
	 ehPVQIeyV/xPbXGq3Az4BKGlV+z7nbCKKQM99j4omwPJniyhr2p6hVXseYbNCJ3aSkwl1
	 c6ggKufHTW0AlIlndUtWpGawze4KKCg5xonTJ3NVeRQGwjCwV9JtF0+92mx2XyDsMatN7
	 MjYLleYUDChzrvhNREaBHmshkfYRXLbDDiPtXWEAiEuUigGpCtXiRbr0a9jyZ060EEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWY48pMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3EF606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 09:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWY48pMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2A21F000D9;
	Thu, 24 Dec 2026 09:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104584;
	bh=06VDNf0MLV2ww37JFuyjoy8mLCS7DdtmPvJKpjxPshA=;
	h=From:Date:Subject:To:Cc;
	b=BWY48pMIME+3uxR/+ITwuAHCVt31VvKH16xvoUCxCTMocr7DLmV+f6JeJBZ0rv9ww
	 vZm6LOfeibmvQM4omgoqIjDOfF3RPguYQXgGYSHiVn3i58TQbrHXSMSJARLhhhdQ74
	 atJaeOfQeN21rwKtBvE9Wyxv00gCk++RAlYrD7OCfm/O816YnERoStUgl3DYrrpwk9
	 aFpQOlb0V+DwZVIL8hSe+2X6a8epPnQRM7al77/RhSKXZYIGjK0D4C40zpMs0xYYzZ
	 W5omABesumwg2peiIoGdxmqHhI0t2ij+d8NdoXsn6jQc2SIl3tO+ZDX9sydqBtxSHT
	 fX/XZNRr4QGug==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Thu, 24 Dec 2026 17:29:23 +0800
Subject: [PATCH] RISC-V: KVM: Fixup kvm_riscv_vcpu_aia_imsic_put set local
 IMSIC VS-file
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org>
X-B4-Tracking: v=1; b=H4sIAPLlLGsC/x2MQQqAIBAAvyJ7TnClOvSVCNHaag+ZaEYg/T3pO
 AwzBRJFpgSDKBDp5sSnr4CNgHm3fiPJS2XQSveodSstW8NH4tmEfJmVnxykQ+UQyanFdlDLEKm
 K/zpO7/sBr07Nw2UAAAA=
X-Change-ID: 20261224-aia_imsic_put_fixup-b10b11eb0da5
To: Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Nutty Liu <liujingqi@lanxincomputing.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Andrew Jones <andrew.jones@linux.dev>, 
 Fangyu Yu <fangyu.yu@linux.alibaba.com>
Cc: Anup Patel <apatel@ventanamicro.com>, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.14.3

A vCPU can resume on CPU B in kvm_vcpu_block() while its IMSIC
VS-file is still on CPU A. If it is preempted again before
finish_rcuwait(), kvm_vcpu_is_blocking() is still true. The IMSIC
put path then sets a bit in CPU B's HGEIE using CPU A's HGEI
number. That number may belong to another vCPU on CPU B, causing
an unnecessary SGEI and a kick to that vCPU.

  CPU A                           CPU B
  HGEI 3 belongs to vCPU X        HGEI 3 belongs to vCPU Y

  X traps on WFI
    kvm_vcpu_block(X)
      prepare_to_rcuwait()
  X is preempted
    put(X) sets HGEIE[3] for X
          |
          +---- X migrates -----> load(X)
                                  X's VS-file is still on A
                                  X is preempted again
                                    put(X) sets HGEIE[3] for Y  <-- bug

Commit 873f10cf8e4d ("RISC-V: KVM: Read HGEIP CSR on the correct cpu")
handled the read side by reporting a pending interrupt when the
VS-file is remote. This lets the vCPU leave the blocking loop and
update its VS-file before guest entry. However, the vCPU can be
scheduled out before the pending interrupt check runs.

Defer clearing vcpu->cpu until the end of kvm_arch_vcpu_put() so
the IMSIC put path can use the same CPU check as the HGEIP read
path. Only set HGEIE if the VS-file belongs to vcpu->cpu, keeping
the CPU check and HGEI lookup under vsfile_hgei_lock.

Fixes: 4cec89db80ba ("RISC-V: KVM: Move HGEI[E|P] CSR access to IMSIC virtualization")
Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
 arch/riscv/kvm/aia_imsic.c | 2 +-
 arch/riscv/kvm/vcpu.c      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kvm/aia_imsic.c b/arch/riscv/kvm/aia_imsic.c
index 302938972aa0..b66f3251c8fc 100644
--- a/arch/riscv/kvm/aia_imsic.c
+++ b/arch/riscv/kvm/aia_imsic.c
@@ -647,7 +647,7 @@ void kvm_riscv_vcpu_aia_imsic_put(struct kvm_vcpu *vcpu)
 		return;
 
 	raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
-	if (imsic->vsfile_cpu > -1)
+	if (imsic->vsfile_cpu == vcpu->cpu)
 		csr_set(CSR_HGEIE, BIT(imsic->vsfile_hgei));
 	raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
 }
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e94c..d81a4825f515 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -660,8 +660,6 @@ void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 	void *nsh;
 	struct kvm_vcpu_csr *csr = &vcpu->arch.guest_csr;
 
-	vcpu->cpu = -1;
-
 	kvm_riscv_vcpu_aia_put(vcpu);
 
 	kvm_riscv_vcpu_guest_fp_save(&vcpu->arch.guest_context,
@@ -697,6 +695,8 @@ void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 		csr->hvip = csr_read(CSR_HVIP);
 		csr->vsatp = csr_read(CSR_VSATP);
 	}
+
+	vcpu->cpu = -1;
 }
 
 /**

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261224-aia_imsic_put_fixup-b10b11eb0da5

Best regards,
-- 
GUO Ren (XuanTie) <guoren@kernel.org>

