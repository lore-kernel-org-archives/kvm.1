Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707696;
	b=2bH2fBcJZHkHd2sYJRI9WkzKJ51pN/e3k3gn4VAgqfIOiaV5ejFoB2Ztn7k3VjGw7nDN
	 u1FZXkU6x9DyRJFuSGAYkXd6nAD7eAvqgeJSCE23eiubjMw1QU+vgFHZ0LQ9o77kZdH0w
	 yehFHqn8l5jeaJHNBkrv+9BT4BhGSPhZiPROBOAiHHebeqf12hXDqvFAaO4fh5rGHofvK
	 +Df9aRx9xLgJRxFicDexpfGFDv+lkls3nmYeGKhkbr4nEDFkOMwUPQkLwNFMgOF9ipurU
	 G0JSyRPPdyGyg7l6Q9joUtvY/BXnRxaMMP0mHvXW+deDtn8wMredM4fgqqwuS0cTDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707696;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NQxSsJ1pbp+9694VgrkBcTB9RvNiiES3LKpOYGu0tlw=;
	b=RhQ+q1QuEKVw12lpuPfRjXwoVHCsL23WXJ4Zw9/UmyUh3gQPsnCvWMvm2yNDyI/15Ep5
	 8HxbPlTvd5Sgw3A6GUIVmepJurHqKVk2C6M128d7P803UqA4gMpF8j1x0mvs4Wd4CYTot
	 60dRJy7prSPZsbhO+ubFuJrvFZPIYN2KhuMRrh7o5fz3SYH8TEDG5sEo6higaOrCKQZA2
	 PYs0Kh/4s+1al95lgM2zVNphmXAHY0Iq/wspCgXFl0Cv/L+C/wE4+IDY++XeOfzdbIv++
	 BOZ1Pj6OV+4oQvQvZrMVot0/A8ERPiHMYiCtGDg0DiEydw3C8lkHnrUZHnHuXpCzrmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80466606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 05:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80466606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from k3-03 (unknown [159.226.43.8])
	by APP-05 (Coremail) with SMTP id zQCowAA30rdalRdrvxXRAg--.28152S2;
	Tue, 08 Dec 2026 13:27:55 +0800 (CST)
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	andrew.jones@linux.dev,
	radim.krcmar@oss.qualcomm.com,
	nutty.liu@hotmail.com,
	tjytimi@163.com,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	Tan Chi <tanchi25@mails.ucas.ac.cn>
Subject: [PATCH v2] RISC-V: KVM: Fix CSR restore after vCPU migration
Date: Tue,  8 Dec 2026 13:27:52 +0800
Message-ID: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:zQCowAA30rdalRdrvxXRAg--.28152S2
X-Coremail-Antispam: 1UD129KBjvJXoWxArW5CryUAw1fXry3XFWDArb_yoWrJFW8pF
	ZrCrn09r4rJFWfCa1xKr4v9r4YgrZYg3WaqryUX3yrtr4Yyry0yr4kKa4UAF98WF4kZFyI
	vFy0gF1FkFn8ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP014x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r4j6F
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67
	AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAF
	wI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc4
	0Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AK
	xVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr
	1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUjHUDPUU
	UUU==
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/

The CSR restore fast path uses last_exit_cpu, which tracks the
last guest exit rather than the last CSR restore.

Consider the following sequence:

1. A VCPU exits the guest on CPU0.
2. Userspace modifies a CSR via KVM_SET_ONE_REG.
3. The VCPU is loaded on CPU1, restoring CSRs and clearing
   csr_dirty, but returns before guest entry due to a pending signal.
4. The VCPU is reloaded on CPU0 with no other VCPU loaded on CPU0
   in between.

Since last_exit_cpu still points to CPU0 and csr_dirty is clear,
CSR restoration is incorrectly skipped. The stale CSR values
are then saved back to the VCPU context, losing the userspace
update.

Track the last CSR restore CPU separately using last_csr_cpu
and invalidate it on VCPU reset. Mark CSRs dirty when initializing
the VCPU configuration, since KVM_PRE_FAULT_MEMORY may load
the VCPU before its first KVM_RUN.

Tested on QEMU TCG with two harts. Without this fix, both the
guest and KVM_GET_ONE_REG observe the stale VSSCRATCH value
(0x100) instead of the value set by userspace (0x200).
With this fix, both observe the expected value (0x200).

Fixes: 1323a5cfe52c ("KVM: riscv: Skip CSR restore if VCPU is reloaded on the same core")
Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
Changes in v2:
- Mark CSRs dirty in kvm_riscv_vcpu_config_ran_once() to ensure
  config CSRs are restored when userspace calls KVM_PRE_FAULT_MEMORY
  before the first KVM_RUN (Sashiko).

 arch/riscv/include/asm/kvm_host.h | 3 +++
 arch/riscv/kvm/vcpu.c             | 6 +++++-
 arch/riscv/kvm/vcpu_config.c      | 2 ++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index bdce08ca4b1..521157a8eb5 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -184,6 +184,9 @@ struct kvm_vcpu_arch {
 	/* Last Host CPU on which Guest VCPU exited */
 	int last_exit_cpu;
 
+	/* Last Host CPU on which Guest CSRs were restored */
+	int last_csr_cpu;
+
 	/* ISA feature bits (similar to MISA) */
 	DECLARE_BITMAP(isa, RISCV_ISA_EXT_MAX);
 
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 1fe48918f52..def627cfdf2 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 
 	vcpu->arch.last_exit_cpu = -1;
 
+	vcpu->arch.last_csr_cpu = -1;
+
 	cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
 
 	kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
@@ -601,7 +603,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 	 */
 	if (vcpu != __this_cpu_read(kvm_former_vcpu))
 		__this_cpu_write(kvm_former_vcpu, vcpu);
-	else if (vcpu->arch.last_exit_cpu == cpu && !vcpu->arch.csr_dirty)
+	else if (vcpu->arch.last_csr_cpu == cpu && !vcpu->arch.csr_dirty)
 		goto csr_restore_done;
 
 	vcpu->arch.csr_dirty = false;
@@ -640,6 +642,8 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 
 	kvm_riscv_vcpu_aia_load(vcpu, cpu);
 
+	vcpu->arch.last_csr_cpu = cpu;
+
 csr_restore_done:
 	kvm_riscv_vcpu_timer_restore(vcpu);
 
diff --git a/arch/riscv/kvm/vcpu_config.c b/arch/riscv/kvm/vcpu_config.c
index 9b8e4f1f12f..cad430da0de 100644
--- a/arch/riscv/kvm/vcpu_config.c
+++ b/arch/riscv/kvm/vcpu_config.c
@@ -71,6 +71,8 @@ void kvm_riscv_vcpu_config_ran_once(struct kvm_vcpu *vcpu)
 		cfg->hedeleg &= ~BIT(EXC_BREAKPOINT);
 
 	kvm_riscv_vcpu_sbi_validate(vcpu);
+
+	vcpu->arch.csr_dirty = true;
 }
 
 void kvm_riscv_vcpu_config_load(struct kvm_vcpu *vcpu)

base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.43.0

