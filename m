Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075102;
	b=tF4I4420lLo5bxtwE2HKafH+shDqeJqy+I47oDnTfK9cLHm1uVoZwpS5MY0bEgu4ynLd
	 d5IMs5sOLk5kcggShkv0B6pGloGmnkNc4k7K9BTV8ej1Edu7syRa89bdf5KKa9YUbVcwu
	 9gCx0c5frh8Jfpwgi8lidTFjraNQg2sh+GS4qM1p+ompz1qPUQDVdF3X0Il4sQoXn+B0p
	 1op6hlYUvY3Ax1T3FKD2FKlsb7lJ6BiCYvB69T4jooobxFmMp05+KHnv25Qwqtan7yC+l
	 bb3aQPTRwJjoEh9BoJuWJl7b5B/R87vPxPnXZkkIdFQeckzlmuZlSIZjGGwvaY4w+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075102;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=L0zEnjNzek/skaXXGw5tr+d+LJF1RgI1CDKwLtFZor4=;
	b=VAU45ajhR3nUU/rkN2octDQxcJdGR9wtODv4orWBQ6rALbxmLiz24b0hnYsbcwjV2DIk
	 ZD5i2PKIVTmAs7/CFFC7kTDbzVGzRbFqVS1r5bJVjCI4sApwR9peLzMNSd6SNPfrrWhyD
	 8ODnuFvKaEPpXRo1y9NO3/FEMrNcioCCMpHXMyjl9slKthmIMGAyrKuEioRz4vQ1TmZb9
	 LUBq5TLDgOnWqWh/wlGZ9ZhN9fmuW+tldWQMy19044h7Vms6uzu+1jjaN9QhGCFarxphD
	 oYQLZ3sb8+hDQECE4uBydVBEXmp51PyBmIXZg1qdzfYywBRaBpzQXmAcNbHcxZk23OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3130B606A334;
	Thu, 24 Dec 2026 01:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3130B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8DxTNDccixr1bYrAA--.12537S3;
	Thu, 24 Dec 2026 09:18:20 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxOs7TcixrF_NAAA--.60009S5;
	Thu, 24 Dec 2026 09:18:19 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v2 3/4] LoongArch: KVM: Do not flush remote TLB in kvm_arch_flush_shadow_all()
Date: Thu, 24 Dec 2026 09:18:00 +0800
Message-Id: <20261224011801.2691478-4-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261224011801.2691478-1-maobibo@loongson.cn>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJCxOs7TcixrF_NAAA--.60009S5
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

kvm_arch_flush_shadow_all() is invoked from the MMU notifier release
callback kvm_mmu_notifier_release(), which runs while the mm or VM is
being torn down.

At mmu_notifier_release() time mm_users is already zero, and KVM only
allows running a vCPU from the VM's owning mm (current->mm == kvm->mm).
Hence no vCPU can be running now or ever again, so there is no need to
flush remote TLBs for the shadow page tables being torn down.

Drop the kvm_flush_remote_tlbs() call from kvm_arch_flush_shadow_all().

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 arch/loongarch/kvm/mmu.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 86f0ba44833f..2eab21071859 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -491,7 +491,6 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
-	int ret;
 	kvm_ptw_ctx ctx;
 	struct list_head *pos, *temp;
 
@@ -501,11 +500,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 	INIT_LIST_HEAD(&ctx.list);
 
 	spin_lock(&kvm->mmu_lock);
-	ret = kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
-
-	/* Flush vpid for each vCPU individually */
-	if (ret)
-		kvm_flush_remote_tlbs(kvm);
+	kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
 	spin_unlock(&kvm->mmu_lock);
 
 	/*
-- 
2.39.3

