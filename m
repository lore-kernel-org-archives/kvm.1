Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894543;
	b=a75UBrwbq38TbCDYYU9qTj9wXvEHL2+MnmnHsbCrqntXQwltwZ4TPJapEqAh2H65aldg
	 oJDQKxgE9TmRi5b7qfXFof9K9yiCC6XMj4umrFZPZMvRO0/JMGca4SogawNIyxYOV+NOJ
	 DKrI/x2XuEgtuFpCOOR5Q8AvZqhLEZsx8fPX/r80KIIIAKMg/WNkEFsO4SKwSGzQMhRfW
	 barpBLznTgh/7Z5SejSMtEvtdehlI2I3iLfDNEpzB4aoMsYH7NYnrLDI+oAf2sUACq3/f
	 P4JSV1t+ubhPI4HZ/3sutmchJE8Uce8/bmL1DEZVqlasyUlbnV6aHhbthQ7U71Bl1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894543;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Kl+kdDLJz48nw87q489Sj+Or3LR38ludSizY6Y95Xkg=;
	b=ywjyzyt71xavUXhIhF0lL7tPh6KsqMv3DTBwGijsrvRSFR4meXfY/71SnSffT7lew3Dj
	 XojSLpBvpts88JwmfbATyMPlynidUBkPLgJSCXkGet3EQNNfrPWQR3u1lPqPWhQWAHX1h
	 ZGj/rHuwi2omYSnKSatvy6jMcYHdcW9e2EJP4WL6PFMkBb4mXkhMyOZDQU+4UQpYlOL1F
	 SkbGColfZZDmSno0wbeYxpqO+4ozThnJHN5pB1mFBKQQIP5Ihe2UgvL+DEMp+OlQ840SO
	 lSwSnsgfl6mYKuF3V0tKySXYFtlIOA7/3Q7kWqp4NW+prBa0WxK6NE7x5h2q5JEQATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 843FB606A325;
	Thu, 10 Dec 2026 09:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843FB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.185])
	by gateway (Coremail) with SMTP id _____8DxC9JLbxprElcnAA--.3091S3;
	Thu, 10 Dec 2026 17:22:19 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJDxE+RKbxpr94E7AA--.51010S3;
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
Subject: [PATCH] LoongArch: KVM: Add a vCPU check block condition
Date: Thu, 10 Dec 2026 17:02:06 +0800
Message-ID: <20261210090206.3696467-2-lixianglai@loongson.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210090206.3696467-1-lixianglai@loongson.cn>
References: <20261210090206.3696467-1-lixianglai@loongson.cn>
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
X-CM-TRANSID:qMiowJDxE+RKbxpr94E7AA--.51010S3
X-CM-SenderInfo: 5ol0xt5qjotxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

When a vCPU still has unhandled interrupts, it should not enter the block
state. The following describes an abnormal case fixed by this patch:

When an IPI interrupt is asserted, the vCPU should not enter the idle state
otherwise, the secondary core will fail to start.

Signed-off-by: Xianglai Li <lixianglai@loongson.cn>
---
Cc: Tianrui Zhao <zhaotianrui@loongson.cn> 
Cc: Bibo Mao <maobibo@loongson.cn> 
Cc: Huacai Chen <chenhuacai@kernel.org> 
Cc: WANG Xuerui <kernel@xen0n.name> 

 arch/loongarch/kvm/vcpu.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
index 76afd386abd2..ab48ec22b3af 100644
--- a/arch/loongarch/kvm/vcpu.c
+++ b/arch/loongarch/kvm/vcpu.c
@@ -373,10 +373,18 @@ static int kvm_handle_exit(struct kvm_run *run, struct kvm_vcpu *vcpu)
 	return RESUME_GUEST;
 }
 
+static inline bool kvm_vcpu_has_pending_interrupts(struct kvm_vcpu *vcpu)
+{
+	unsigned long estat = kvm_read_hw_gcsr(LOONGARCH_CSR_ESTAT);
+
+	estat &= CSR_ESTAT_IS;
+	return !!vcpu->arch.irq_pending || !!estat;
+}
+
 int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
 {
-	return !!(vcpu->arch.irq_pending) &&
-		vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE;
+	return kvm_vcpu_has_pending_interrupts(vcpu) &&
+		(vcpu->arch.mp_state.mp_state == KVM_MP_STATE_RUNNABLE);
 }
 
 bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
-- 
2.43.0

