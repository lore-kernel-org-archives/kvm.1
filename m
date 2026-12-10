Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894543;
	b=DrToTm0SascyXl0npWsHy2SNvVyJESoyXhrBQLd3TQpvAgbPFsb87dyvMWZrK536Iiw0
	 +Iir9eIYopseHlQcTjqFpgH4qQGbzo12XD61TDayFTYz3zkVRE7f6Xiwl6shU5aP3rpZ4
	 rWBpORKljYr78VVig4haMWc5eMUma9Gro475QdrfMYWpwr/a7oe/v7szafoWB2+xJ+moe
	 zc5h8L9JewMMnm/mWTZp0sU6d7O543J6QpR5ZRu1uEoxEVgiDc2uxTcbFW7DZ4Zdvu2/H
	 r6CwL5iMWOBCGUwYjwTzUk3ebfLR2iTPfjlX/yc796uxPf5zmO3/ISojhVpo9Qfkrww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894543;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=mkEu/SO+FtVmL5MffEpEiF87+isG2ObSG8UufVg1o+8=;
	b=U50mAmuD9AqgqFm8qWjS4wE5x54LSsIMU3rBJpch0CSUqyKANEz28YpJbX+RBJDN4u7o
	 9CuCtObhwrlua1JiTC3AiGrWMafzhCRXg6aIjdyX0K4EjkuwW+SQtqpPqSrrn7S4LYOJu
	 fO9r295tnXYCGG14Y6WQkZILa/QDO9A8Jm9uz1w6f+xXirnvAp3Aa5o9WgMaH/pb2NXFQ
	 O0qJhS+BPui4t6dkfSp6S7vuXYOhkGjnz+OrpYDg6Bzrk7RG/HW4f82mX+T6zgKTVDTO0
	 Tzr0xxzPOA8UYLdBkfhX0+QP4pvbAMspTchPH+OXrzHVvaPTCxQUTUinducNjLg9jMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74FE6606A31D;
	Thu, 10 Dec 2026 09:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.185])
	by gateway (Coremail) with SMTP id _____8AxX9NLbxprDlcnAA--.43520S3;
	Thu, 10 Dec 2026 17:22:19 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJDxE+RKbxpr94E7AA--.51010S2;
	Thu, 10 Dec 2026 17:22:19 +0800 (CST)
From: Xianglai Li <lixianglai@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	lixianglai@loongson.cn
Cc: Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Subject: [PATCH] LoongArch: KVM: Delete the `kvm_is_ifetch_fault` function
Date: Thu, 10 Dec 2026 17:02:05 +0800
Message-ID: <20261210090206.3696467-1-lixianglai@loongson.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:qMiowJDxE+RKbxpr94E7AA--.51010S2
X-CM-SenderInfo: 5ol0xt5qjotxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

The exit occurs during the second MMU, at which point badv is a GPA while
pc is a GVA. In the host model, it is difficult to obtain whether page
table mappings exist for the GVA and GPA, and thus we cannot determine
whether the current problem is caused by instruction prefetch. Therefore,
the original invalid flow needs to be removed.

Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
---
Cc: Tianrui Zhao <zhaotianrui@loongson.cn> 
Cc: Bibo Mao <maobibo@loongson.cn> 
Cc: Huacai Chen <chenhuacai@kernel.org> 
Cc: WANG Xuerui <kernel@xen0n.name> 

 arch/loongarch/include/asm/kvm_host.h | 12 ------------
 arch/loongarch/kvm/exit.c             |  6 ------
 2 files changed, 18 deletions(-)

diff --git a/arch/loongarch/include/asm/kvm_host.h b/arch/loongarch/include/asm/kvm_host.h
index b0692f89b243..957f50a6f186 100644
--- a/arch/loongarch/include/asm/kvm_host.h
+++ b/arch/loongarch/include/asm/kvm_host.h
@@ -339,18 +339,6 @@ static inline void update_pc(struct kvm_vcpu_arch *arch)
 	arch->pc += 4;
 }
 
-/*
- * kvm_is_ifetch_fault() - Find whether a TLBL exception is due to ifetch fault.
- * @vcpu:	Virtual CPU.
- *
- * Returns:	Whether the TLBL exception was likely due to an instruction
- *		fetch fault rather than a data load fault.
- */
-static inline bool kvm_is_ifetch_fault(struct kvm_vcpu_arch *arch)
-{
-	return arch->pc == arch->badv;
-}
-
 /* Misc */
 static inline void kvm_arch_hardware_unsetup(void) {}
 static inline void kvm_arch_memslots_updated(struct kvm *kvm, u64 gen) {}
diff --git a/arch/loongarch/kvm/exit.c b/arch/loongarch/kvm/exit.c
index 3b6daa946c76..d661593abefe 100644
--- a/arch/loongarch/kvm/exit.c
+++ b/arch/loongarch/kvm/exit.c
@@ -684,12 +684,6 @@ static int kvm_handle_rdwr_fault(struct kvm_vcpu *vcpu, bool write, int ecode)
 		if (write) {
 			er = kvm_emu_mmio_write(vcpu, inst);
 		} else {
-			/* A code fetch fault doesn't count as an MMIO */
-			if (kvm_is_ifetch_fault(&vcpu->arch)) {
-				kvm_queue_exception(vcpu, EXCCODE_ADE, EXSUBCODE_ADEF);
-				return RESUME_GUEST;
-			}
-
 			er = kvm_emu_mmio_read(vcpu, inst);
 		}
 	}

base-commit: 2076c0591c1f232f3c1e6ce047f189bcf59610b4
-- 
2.43.0

