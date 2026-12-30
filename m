Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635470;
	b=YM6lYkhKGM9MNMjMpChQavLWSVP78ipVTvaF8zy68GiOtIc2txONnruwVuvgNFJoBJrc
	 bl2lDdlhzaDPZBrmz+7e6RRMKv3ek79wpS90B9xzymPdIifDHKj5xCqiG+ISHpDwEHbhB
	 /mVr3T1S1yf8yEnEAyTmi0JitxSRzOmkny6zMaV5A/KMIz5+u0UqiDZsRf71Oq2q40UAv
	 o7tiA8B00d9BBiNn+GbnWNE3xfQHFMssuTnvaHdlXgs2+sa7YsWPa0eryIa2f2FmfOl+L
	 izKsmO1IdzA91DYxW4ma0K4/o6XF/tT7S/SGHgUj1Ka0B1Coq75vToERiX0Ky/xvZCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635470;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=huGuYrXi2/1XQvkKJfuZY6fKPstMyMZnO6geE/gugJw=;
	b=jCvbdQ+Wdbt61rjOXCm6Mqjfc0nI2LO9vKDWpBt5GnFNXdHZXBj1xcp8rw2G7pREy4Iu
	 ++T1zOi+K92bKRvZeGZvdBBJeKJz+qXLP368rgYZpHx/0bHWFQZPakjgYu+ExLJwB9T03
	 tGMq9XP3cR9T3kK3VtExBjGq4CsoTK4AC9JPQQ3/wqB/f0TqokvQa5Cb6LN+1lryfaQvO
	 HEJPB0cpsIdpmyWHmUIXFkdsvSVD0UPRzWxZhgpNCM8qLACggx7xM1W2FvOdE1V46y0it
	 a198QupgXoNWkxxrPZ/5E5EC6QtAVoU8lETcW4d+79Ql4HegGwDWNNn0BwT+rqYirQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhn4U8+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BD5606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 12:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhn4U8+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C6B1F000DA;
	Wed, 30 Dec 2026 12:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635470;
	bh=huGuYrXi2/1XQvkKJfuZY6fKPstMyMZnO6geE/gugJw=;
	h=From:Date:Subject:To:Cc;
	b=Dhn4U8+WOfvqQckNtTlCcd9aBCF/CllDuraGt0EnwOsBel1VGA7tHPD4JaFI7JVOW
	 apJ+maGSqWBtPZJVNCxlbuWXj1kF3Ee+EhR//B0qXpIr+SqAgeP1d8z0Hj6mTXZ0wF
	 LrMIRmf4BKD7Cj1oVH6GOpa//k/k70BjHggfy4pnt7Qo2HtoVZRlmklx/7bRtYTDHt
	 PB9w8MFoNX29ZOuKNPKErt5CUxC3ycP4JjFG2ufjYtsflrZlXjdJPeRjUYOkTSAKOT
	 w3rALzo7UcSFEoADxpz8TTRjE3zgNIjS8z5b4gtM3Qlp9azReRfLia26xjHF5o2COD
	 txOGeMMjIF06w==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Wed, 30 Dec 2026 20:57:38 +0800
Subject: [PATCH v2] RISC-V: KVM: Check VS-file locality before accessing
 HGEIE and HGEIP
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
Message-Id: <20261230-aia_imsic_put_fixup-v2-1-f3ce03d0cb90@kernel.org>
X-B4-Tracking: v=1; b=H4sIAMH/NGsC/32NUQ6CMBBEr0L225puFWL88h6ENKWssFFb0kKjI
 b27lQP4+WYybzaIFJgiXKsNAiWO7F0BdajATsaNJHgoDEqqBpU6C8NG8yuy1fO66Du/11n0KHt
 E6uVgaijLOVApdmvbFZ44Lj589pOEv/S/L6FAYaW9YHNCKVV9e1Bw9Dz6MEKXc/4C6rMKILcAA
 AA=
X-Change-ID: 20261224-aia_imsic_put_fixup-b10b11eb0da5
To: Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Nutty Liu <liujingqi@lanxincomputing.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Andrew Jones <andrew.jones@linux.dev>, 
 Fangyu Yu <fangyu.yu@linux.alibaba.com>, Guo Ren <guoren@kernel.org>
Cc: Anup Patel <apatel@ventanamicro.com>, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.3

HGEI numbers are local to each hart. The IMSIC put path uses the
HGEI number saved for a blocking vCPU without checking which hart
owns its VS-file. If the vCPU migrates in kvm_vcpu_block(), its
VS-file can stay on the old hart until the next guest entry.

  Hart A                            Hart B
  HGEI 3 belongs to vCPU X          HGEI 3 belongs to vCPU Y

  X traps on WFI
    prepare_to_rcuwait()
    HGEIP[3] is clear
  X is preempted before schedule()
    put(X) sets HGEIE[3] for X
          |
          +----- X migrates ------> load(X)
                                    X calls schedule()
                                      put(X) sets HGEIE[3] for Y

kvm_vcpu_is_blocking(X) remains true until finish_rcuwait(). The
second put therefore enables wakeups for Y. A pending interrupt in
Y's VS-file can now cause an unnecessary SGEI on B and a kick to Y.

Set HGEIE only if vsfile_cpu matches smp_processor_id(). At this
point kvm_arch_vcpu_put() has already set vcpu->cpu to -1.

There is no need to send an IPI to arm wakeups on A. In the case
above, the sched-out notifier on A has already set HGEIE[3] for X.
If X migrates before the check, the change in commit 873f10cf8e4d
("RISC-V: KVM: Read HGEIP CSR on the correct cpu") lets X leave the
wait loop. With VSIE.SEIE set, the IMSIC pending interrupt check
returns true for a remote VS-file.

The HGEIP read also needs to check the hart executing the CSR
access. During directed yield, X can check whether Y is runnable
while Y is being scheduled out. Assume the same HGEI assignments
as above and that Y has VSIE.SEIE set.

  Hart A (vCPU X)                   Hart B (vCPU Y)
                                    Y enters kvm_vcpu_block()
                                      prepare_to_rcuwait()
                                    Y is preempted
                                      kvm_sched_out()
                                        Y->ready = true
  kvm_vcpu_on_spin(X, ...)
    vcpu_dy_runnable(Y)
      kvm_arch_dy_runnable(Y)
        kvm_arch_vcpu_runnable(Y)
          ...
          imsic_has_interrupt(Y)
            vsfile_cpu == Y->cpu (B)
            read HGEIP[3] on A

X reads its own HGEIP[3] while checking Y. Compare vsfile_cpu with
smp_processor_id() so that X recognizes Y's VS-file as remote and
returns true without reading HGEIP.

Fixes: 873f10cf8e4d ("RISC-V: KVM: Read HGEIP CSR on the correct cpu")
Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
Changes in v2:
- Check vsfile_cpu against smp_processor_id() before setting HGEIE.
  This leaves kvm_arch_vcpu_put() unchanged.
- Apply the same check before reading HGEIP. During directed yield,
  kvm_vcpu_on_spin() can query another vCPU whose vcpu->cpu differs
  from the hart reading the CSR.
- Both paths hold locks that prevent migration. Using
  smp_processor_id() preserves the CONFIG_DEBUG_PREEMPT check.
- Explain why WFI wakeups are preserved when a vCPU migrates before
  or after the HGEIP check in kvm_vcpu_block().
- Update the Fixes tag to 873f10cf8e4d, which introduced the
  comparison with vcpu->cpu in the HGEIP path.

v1: https://lore.kernel.org/r/20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org
---
 arch/riscv/kvm/aia_imsic.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kvm/aia_imsic.c b/arch/riscv/kvm/aia_imsic.c
index 302938972aa0..5206b129dcb1 100644
--- a/arch/riscv/kvm/aia_imsic.c
+++ b/arch/riscv/kvm/aia_imsic.c
@@ -616,7 +616,7 @@ bool kvm_riscv_vcpu_aia_imsic_has_interrupt(struct kvm_vcpu *vcpu)
 		 * does not match the imsic->vsfile_cpu hence this function
 		 * must check imsic->vsfile_cpu before accessing HGEIP CSR.
 		 */
-		if (imsic->vsfile_cpu != vcpu->cpu)
+		if (imsic->vsfile_cpu != smp_processor_id())
 			ret = true;
 		else
 			ret = !!(csr_read(CSR_HGEIP) & BIT(imsic->vsfile_hgei));
@@ -647,7 +647,7 @@ void kvm_riscv_vcpu_aia_imsic_put(struct kvm_vcpu *vcpu)
 		return;
 
 	raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
-	if (imsic->vsfile_cpu > -1)
+	if (imsic->vsfile_cpu == smp_processor_id())
 		csr_set(CSR_HGEIE, BIT(imsic->vsfile_hgei));
 	raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
 }

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261224-aia_imsic_put_fixup-b10b11eb0da5

Best regards,
-- 
GUO Ren (XuanTie) <guoren@kernel.org>

