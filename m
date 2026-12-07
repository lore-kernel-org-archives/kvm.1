Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655178;
	b=loJZcSw1LsFGG/NeYiyHf+GoSNNJ9g9FS84Lpa0L4JgVtOqCJHN/2sA/eFXeq+aEdgby
	 jA8hGguEBf5GGSQGNzBxz99fZEaFQp/oUnBdlaudVOVuNRFHTw3E7nUMCXdy48mUH0obR
	 ZJLT1SkJo9cXNxZpoxdGd36OIRbHXbHrmdN84nXI1Q3H8h+sWA4n1LxJiSqHeeDhKg5m2
	 KGyqgfZdyzU8PGUE8wl40Y/kkiKyxvcSX7K6HxYH62Q1+Abfr2+aB2qRMC+/TIBhejfjC
	 TaXxHhHVgvtXCEgV+0h3qeiPlb9YPO3oQhxuBX0fLtEws6eE1kW5HOzBKbDytg/RUlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655178;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=dKkSF4aiHUcLgAvX/qIVFYT7bDAU4/yjISP1X+8l7Xc=;
	b=oOMZDIWqFB3rpy3wM+MqQVWQRz8bY+tp4arfgrqoZOiSGXKP3yQqguqp724uxX3ofW0G
	 6pH3eGJ+yTNW+Az3AXZtl/wOMKAeBvnKhqCGk5x/CuE+ZcpdaFdBRaZcjK/iENuUdUBKv
	 rBmNoFQitTcf6DULWHb28+BpDjVo4UJkuEjrI5n9VIaIe7PMvWkdqc4drCXXY+wrNsQAu
	 DHkzDYWqBv7thv12RHGq6uQnrc0+XzVf1iqwkK2SAhpvrpi1abjIS9eKAkb5Q8jA6b+3E
	 ApAImhYgkod9i+ylrUZJ12nO4Prjq1AjruontOzky1rN1IbyZqgh4B/HJF5GLJiODpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B24606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from k3-03 (unknown [159.226.43.8])
	by APP-05 (Coremail) with SMTP id zQCowAB31bopyBZrdfLHAg--.22010S2;
	Mon, 07 Dec 2026 22:52:26 +0800 (CST)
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
Subject: [PATCH] RISC-V: KVM: Fix CSR restore after vCPU migration
Date: Mon,  7 Dec 2026 22:52:24 +0800
Message-ID: <20261207145224.606771-1-tanchi25@mails.ucas.ac.cn>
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
X-CM-TRANSID:zQCowAB31bopyBZrdfLHAg--.22010S2
X-Coremail-Antispam: 1UD129KBjvJXoWxArW5CryUAw1fXry3XFWDArb_yoW5Ww18pF
	Z3CrnY9r4rXryfC3WI9r4q9r1YvrZYg3WaqryUXFWftr4Yyry0yr4kKa4UAF98XF48ZFyI
	vFyUWw1rua1DZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPj14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14
	v_Xryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUnE_NDUUU
	U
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
and invalidate it on VCPU reset.

Tested on QEMU TCG with two harts. Without this fix, both the
guest and KVM_GET_ONE_REG observe the stale VSSCRATCH value
(0x100) instead of the value set by userspace (0x200).
With this fix, both observe the expected value (0x200).

Fixes: 1323a5cfe52c ("KVM: riscv: Skip CSR restore if VCPU is reloaded on the same core")
Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/include/asm/kvm_host.h | 3 +++
 arch/riscv/kvm/vcpu.c             | 6 +++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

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
 

base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.43.0

