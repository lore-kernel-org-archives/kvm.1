Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075095;
	b=lMBIcJRqt1Atmbu15i2uG2TDxYg1oXKAOpA4IFuYZe8iWnA0Pn5AJdZcEynsBjifDL4o
	 TjMap8gMrN4S+pO994R/sb4FMzm0S9U3nOfWVoXvXQtWdmRBtmDCCMzBA5oCgCvZQZyXE
	 39Xg+n2Doow77IWA58vsvP5MRIu48/gQIvcXS7aRZhiB2OxiQNDskX0eixQ9Rcp1602Wc
	 MuX5Q6vZptfD6q9BgrD7884+bPR1iupWIyCuzoivWkPsgSGjfe2hoM2QESdaB5scDRr4n
	 Rynz323Zu5XuFsFZQJIDQCykeVAeckawxy3WuI7MvKvIy4uh8ird3JTHfXESslcj8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075095;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=lPlzrbV3wVmiek8bZQT/FUbD1MBscx06WgH97rJXfmE=;
	b=WzNmPuNrPX9XEbSM00Uk8AFPM6hLeoK3ipwSlHK5qah8MjRBApNX7kXGEv/AD8kqNCqM
	 KTl0kYa5uB8lRsE3oGdLbTrpSJmEasibJXh6ZnCgxyG7E91qc538RZdEVCGTQ+zHkdt6+
	 CiVKTTjKHlMUazk45rl8YUsGB1KVzK0D0xEIEZEGpb4808pTMX7qHLAD6vyvZ+Qhbez8M
	 sZ7SwqvNYtqmj0fIzpSJSCzFJobMxOlc/aY9NY6O1YUndu/UbiadnmypzRTHA1Wmse5mx
	 sNmjbU3zXfQBx8LTDafaYxHspX2ZPGiEjRCI/Not4Z6yN6xfEbEL6Qcs43P4Emy3D2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 725ED606A31A;
	Thu, 24 Dec 2026 01:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8DxTtPUcixrs7YrAA--.13089S3;
	Thu, 24 Dec 2026 09:18:12 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxOs7TcixrF_NAAA--.60009S2;
	Thu, 24 Dec 2026 09:18:11 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>,
	kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev
Subject: [PATCH v2 0/4] LoongArch: KVM: Enhancement about kvm_arch_flush_shadow_all()
Date: Thu, 24 Dec 2026 09:17:57 +0800
Message-Id: <20261224011801.2691478-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJCxOs7TcixrF_NAAA--.60009S2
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
v1 ... v2:
  1. Add fix tag and modify comments in patch 1
  2. Flush remote TLB is removed in kvm_arch_flush_shadow_all()
  3. Move page table walker out of lock
---
Bibo Mao (4):
  LoongArch: KVM: Add lock protection with kvm_arch_flush_shadow_all()
  LoongArch: KVM: Inline kvm_flush_range() into
    kvm_arch_flush_shadow_all()
  LoongArch: KVM: Do not flush remote TLB in kvm_arch_flush_shadow_all()
  LoongArch: KVM: Move page table walker out of lock in
    kvm_arch_flush_shadow_all()

 arch/loongarch/kvm/mmu.c | 40 ++++++++++++++++++++++++++++++++--------
 arch/loongarch/kvm/vm.c  |  7 +++++--
 2 files changed, 37 insertions(+), 10 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.39.3

