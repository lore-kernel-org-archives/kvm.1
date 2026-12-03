Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298836;
	b=cDf6dKUkNfS8MLPMiWm+17dgV0YiEqvHAaMqBkR9zSnE3tf3l72EMbQIf7PB7rhHyq+0
	 elVtMfQ9oD++Y1iSniTvjhyzqCy+e4SHyEqvQ5cE5CnAt8bRuzJUDovGN7vIy68j+gFlD
	 vsCaj33msJi3iFPMZg+SQNVlOHO413hvtmuj7PkLzNSM9shXOqnhZM+vZbfgXz0Lc1qFV
	 eX31Ch7LB3auKVbvGJsaFA6lsngHbq6LAiHm0XTQ5lLIlIuY1j/avshBinwsutDp+GN2c
	 gjih8fNAXlVU8+V9GH0pOGrZ2Cv+m7HD9j+ESHT/ALR+OI9ba6Mol5acSFDvg2t7VkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298836;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=YoYz66d+qwWLdbW09Geb5GgDfiyTV1O9Kizb5uwJjAE=;
	b=NPGiePPITvV2EJld8CT3VmfFVqyOQI7AwzcnBNS5zOVNhSij67g6UfUn0VLirn031j59
	 1Rtl69GGBu6BX1GF9xIG/z22yxGC82yrcSTHXjl6/uqKw2Nlhb37LEye1Dwhln/Y/ENpg
	 U7E43GsCh+iIfy4dEUhA8JfZc7yKNnht9g5TX8j3VzNopkEBQzOavf2CwLB6adfPkmafs
	 FGYoJt+MkgatkrvLIjuRvPHCW6hHO/heV5EM2RWWxo9WJzF1ZE7/zJkcEECHQIIFKJpLn
	 IwmRSFHfzN7WE/mBrcYTX7qVhcb6m59MEjpFW80Mpz5yp/Y2mCqb/BJ8YPfqoMWC47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38493606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 11:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38493606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from k3-03 (unknown [159.226.43.8])
	by APP-05 (Coremail) with SMTP id zQCowAAnxLk8WBFr8u1_Ag--.3702S2;
	Thu, 03 Dec 2026 19:53:37 +0800 (CST)
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	Tan Chi <tanchi25@mails.ucas.ac.cn>
Subject: [PATCH] RISC-V: KVM: Avoid saving and restoring host argument registers
Date: Thu,  3 Dec 2026 19:53:29 +0800
Message-ID: <20261203115329.491536-1-tanchi25@mails.ucas.ac.cn>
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
X-CM-TRANSID:zQCowAAnxLk8WBFr8u1_Ag--.3702S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ary7Cr1UJry8CrWrKryrtFb_yoW8trykp3
	98WwnxuFy7GFykuF1vq3s8Cr1UJF48XrW8ur47Ga1Sy34jg3yrt3yY9Fn7tr1UXr18Z34D
	ZFy8ZayUJFsayrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBK14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s
	0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVW8JVWxJw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAG
	YxC7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwV
	W8KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUjtCztUUUUU=
	=
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/

Host registers a1-a7 are caller-saved according to the RISC-V
calling convention and need not be preserved across the world
switch, including the NACL path.

Remove their redundant save and restore operations, saving
14 load/store instructions per guest entry/exit pair.

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/kvm/vcpu_switch.S | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_switch.S b/arch/riscv/kvm/vcpu_switch.S
index 47686bcb21e..6613451fee1 100644
--- a/arch/riscv/kvm/vcpu_switch.S
+++ b/arch/riscv/kvm/vcpu_switch.S
@@ -12,20 +12,13 @@
 #include <asm/csr.h>
 
 .macro SAVE_HOST_GPRS
-	/* Save Host GPRs (except A0 and T0-T6) */
+	/* Save Host GPRs (except A0-A7 and T0-T6) */
 	REG_S	ra, (KVM_ARCH_HOST_RA)(a0)
 	REG_S	sp, (KVM_ARCH_HOST_SP)(a0)
 	REG_S	gp, (KVM_ARCH_HOST_GP)(a0)
 	REG_S	tp, (KVM_ARCH_HOST_TP)(a0)
 	REG_S	s0, (KVM_ARCH_HOST_S0)(a0)
 	REG_S	s1, (KVM_ARCH_HOST_S1)(a0)
-	REG_S	a1, (KVM_ARCH_HOST_A1)(a0)
-	REG_S	a2, (KVM_ARCH_HOST_A2)(a0)
-	REG_S	a3, (KVM_ARCH_HOST_A3)(a0)
-	REG_S	a4, (KVM_ARCH_HOST_A4)(a0)
-	REG_S	a5, (KVM_ARCH_HOST_A5)(a0)
-	REG_S	a6, (KVM_ARCH_HOST_A6)(a0)
-	REG_S	a7, (KVM_ARCH_HOST_A7)(a0)
 	REG_S	s2, (KVM_ARCH_HOST_S2)(a0)
 	REG_S	s3, (KVM_ARCH_HOST_S3)(a0)
 	REG_S	s4, (KVM_ARCH_HOST_S4)(a0)
@@ -161,20 +154,13 @@
 .endm
 
 .macro RESTORE_HOST_GPRS
-	/* Restore Host GPRs (except A0 and T0-T6) */
+	/* Restore Host GPRs (except A0-A7 and T0-T6) */
 	REG_L	ra, (KVM_ARCH_HOST_RA)(a0)
 	REG_L	sp, (KVM_ARCH_HOST_SP)(a0)
 	REG_L	gp, (KVM_ARCH_HOST_GP)(a0)
 	REG_L	tp, (KVM_ARCH_HOST_TP)(a0)
 	REG_L	s0, (KVM_ARCH_HOST_S0)(a0)
 	REG_L	s1, (KVM_ARCH_HOST_S1)(a0)
-	REG_L	a1, (KVM_ARCH_HOST_A1)(a0)
-	REG_L	a2, (KVM_ARCH_HOST_A2)(a0)
-	REG_L	a3, (KVM_ARCH_HOST_A3)(a0)
-	REG_L	a4, (KVM_ARCH_HOST_A4)(a0)
-	REG_L	a5, (KVM_ARCH_HOST_A5)(a0)
-	REG_L	a6, (KVM_ARCH_HOST_A6)(a0)
-	REG_L	a7, (KVM_ARCH_HOST_A7)(a0)
 	REG_L	s2, (KVM_ARCH_HOST_S2)(a0)
 	REG_L	s3, (KVM_ARCH_HOST_S3)(a0)
 	REG_L	s4, (KVM_ARCH_HOST_S4)(a0)

base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.43.0

