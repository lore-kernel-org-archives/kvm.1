Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532326;
	b=gaMtWzBTZ+PbhvIBExvrE8sFqfY3qop2jQOPoYx7DZ7kCLLGB6A+YyBQDLYmNJhlW7gd
	 36Wpwyy+GPjCRyJv0PjoNuaTw9Nm8fDBm4bo6gREyxxuUT3LXEFPVCoNQvg0Seyit6lyB
	 ceIcFHptWWjL5Br9x9ttqpc0p5Eyh3vBT3/bO6q51w+Bj5SKSdHVSsG122AKJ7xOzA7ej
	 NK9ERaaTPtUxkO6jCJcMcspn3KlsD9Wgg6kKunLzCeBID/gLJhYnoUJxG6cwq1x8hWtoQ
	 3t9W6KhU7JG3j+mzIxFi/LtAAzwj0/XukDFs72D5cQM/40+VbsOeE06GADYBwvRm7IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532326;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=C3hlLw3CfID9Au9UsfZWzhXo7+wnCQjM55kfPwtpHwY=;
	b=vbeQ0ewiNQAn1x4Qzkk6UXUujUQT0f2ewW2cZvSGR3RC9D7PQHPTPfuQvXfTOfOvWR2X
	 o80JUa++oMuCY5OT93DuWh6Aw4GTKjdrmIXSkPhUQtc7MG6OFeeS4VYITn3ODYbB3NwfX
	 I+aTiaP+/D50FZ0uRTzg5j58e16G2wzze+8z+UqkYdD8Try1ZJ4x7flThlPiJmF7rNYn/
	 EVIVEwKBUlvmTnqlCwaWhG7oxyZRrNsQoph8eVx7HtWsK9L/72TTKwKZlDTXLx1LVeolY
	 wL/dEGebhvRu1q2SxO42t8KRF8E0Jxo6k9mpxJysIwp5K57vaTsfwzN5k89KKd6Zu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F332606A683;
	Tue, 29 Dec 2026 08:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F332606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8BxLNDcbDNrwRgtAA--.27314S3;
	Tue, 29 Dec 2026 16:18:36 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBxUuHbbDNrBygAAA--.495S2;
	Tue, 29 Dec 2026 16:18:35 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v3 0/5] LoongArch: KVM: Enhancement about kvm_arch_flush_shadow_all()
Date: Tue, 29 Dec 2026 16:18:06 +0800
Message-Id: <20261229081811.3406003-1-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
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
X-CM-TRANSID:qMiowJBxUuHbbDNrBygAAA--.495S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

There is some small enhancement about API kvm_arch_flush_shadow_all(),
add lock protection where there is race condition when VM or MM is torn
down by different tasks.

Also flush remote TLB is not necessary when kvm_arch_flush_shadow_all()
is called, and page table walker is moved out of lock in this patch set.

---
v2 ... v3:
  1. Use open-code rather than inline with mail title in patch 2.
  2. Add pgd NULL check with lock hold in patch 4.
  3. Free page table immediately in patch 5.

v1 ... v2:
  1. Add fix tag and modify comments in patch 1
  2. Flush remote TLB is removed in kvm_arch_flush_shadow_all()
  3. Move page table walker out of lock
---
Bibo Mao (5):
  LoongArch: KVM: Add lock protection with kvm_arch_flush_shadow_all()
  LoongArch: KVM: Open-code kvm_flush_range() in
    kvm_arch_flush_shadow_all()
  LoongArch: KVM: Do not flush remote TLB in kvm_arch_flush_shadow_all()
  LoongArch: KVM: Move page table walker out of lock in
    kvm_arch_flush_shadow_all()
  LoongArch: KVM: Free page table immediately in
    kvm_arch_flush_shadow_all()

 arch/loongarch/include/asm/kvm_mmu.h |  6 +++
 arch/loongarch/kvm/mmu.c             | 79 +++++++++++++++++++++-------
 arch/loongarch/kvm/vm.c              |  7 ++-
 3 files changed, 72 insertions(+), 20 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.39.3

