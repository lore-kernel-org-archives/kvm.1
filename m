Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532328;
	b=lvkT3vizp9XzE/0E07W9agj5GbapPQvQp9jMObC0rONvEFvX1rG7R2C1DjyvNuohpil2
	 pCZx7zTbTY/z8c6vb6EPfcufy/SeaJxA96m4kyYJyTczhy5R+E0tbumtxDzCu3/WReZpE
	 hjCdVd6Eqvy8X9c+5L/wA3AN97dhDPylynYWEBjDLGCr6oJ+91WnQhXzW1ElVGx2p6wSB
	 72c1+0hgZjUJ4Vv20riEKSq+rSYaB0Bs6WbpQHjvcgpIMjAFZvneL+u7bp/nw4lJ1BEXg
	 MGA2GgN/2F/3o9XwBzx1ddmZAmCn5yavW/8a6FD8642K0gYvEEyypP3ZgXIZV1x87dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532328;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=6wco49IbEHObk+WcEN3Cn+miiCmNBGMQRuJNC7kvFKw=;
	b=Y1mF1WTkxJz1XuSN4UddEVEYx4IWl5uryTa7uLblH4D+SY3LDZlyOLHD5jBPYp9jD6mN
	 n+ortb2d6HWvFdaiDxPwKQnRIImtQfSdMKpBT5NrX/gviF/iC7vGHgk8Acn744mAtvdgQ
	 +mUPk7uZieywL1v15l12JWI8Ovyqnzvo6oTZu29xfGNlCqGz66puRNRtneE3fVgCT/glI
	 SQ0PDb1LNkC1E3ELzZHsymJ7YCLqXukbzn5Wq5cq/V4V+1Lf4NwKbKaSH97NxaxhmO0GA
	 i7uDqboxI7ViIottO0yIUUB05ds7KG/6zrD6khopcS6a5+5CPj22HUTS3+C8cZUo0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC0BB606A6BC;
	Tue, 29 Dec 2026 08:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0BB606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8Dx2LXgbDNr0BgtAA--.27288S3;
	Tue, 29 Dec 2026 16:18:40 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBxUuHbbDNrBygAAA--.495S4;
	Tue, 29 Dec 2026 16:18:39 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v3 2/5] LoongArch: KVM: Open-code kvm_flush_range() in kvm_arch_flush_shadow_all()
Date: Tue, 29 Dec 2026 16:18:08 +0800
Message-Id: <20261229081811.3406003-3-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261229081811.3406003-1-maobibo@loongson.cn>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJBxUuHbbDNrBygAAA--.495S4
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Open-code kvm_flush_range() in kvm_arch_flush_shadow_all(), this is a
pure code movement with no functional change, in preparation for
subsequent improvements.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
Reviewed-by: Tao Cui <cuitao@kylinos.cn>
---
 arch/loongarch/kvm/mmu.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index c79db04718d2..9432d0b2d6b6 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -491,7 +491,31 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
-	kvm_flush_range(kvm, 0, kvm->arch.gpa_size >> PAGE_SHIFT);
+	int ret;
+	kvm_ptw_ctx ctx;
+	struct list_head *pos, *temp;
+
+	ctx.ops = kvm_flush_pte;
+	ctx.flag = _KVM_FLUSH_PGTABLE;
+	kvm_ptw_prepare(kvm, &ctx);
+	INIT_LIST_HEAD(&ctx.list);
+
+	spin_lock(&kvm->mmu_lock);
+	ret = kvm_ptw_top(kvm->arch.pgd, 0, kvm->arch.gpa_size, &ctx);
+
+	/* Flush vpid for each vCPU individually */
+	if (ret)
+		kvm_flush_remote_tlbs(kvm);
+	spin_unlock(&kvm->mmu_lock);
+
+	/*
+	 * free pte table page after mmu_lock
+	 * the pte table page is linked together with ctx.list
+	 */
+	list_for_each_safe(pos, temp, &ctx.list) {
+		list_del(pos);
+		free_page((unsigned long)pos);
+	}
 }
 
 void kvm_arch_flush_shadow_memslot(struct kvm *kvm, struct kvm_memory_slot *slot)
-- 
2.39.3

