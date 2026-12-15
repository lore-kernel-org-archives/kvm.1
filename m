Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327306;
	b=hbvj8kLoXTFOkkIni314huWYNjBzc58AOiTQDySzM/ZXw5XEw9Za1bqsBC+0utcI8qJy
	 kfHMbT3mccBnZ9UDx5SDNb97Li5oqQv2nvMzUa4GDUjU0vLJ/wsgx2DWF7CHeNMKy3nQI
	 z08c+gLoQSDn+w+/QIg0XyPL6sC5ZSbNNb+vYHstrZhejuzgbhuDhRo0LgaivaxjWXWkB
	 yqKNaTj/JwipdqLrK8T3zYPChmbJ1wqPD2H4u/4GB0V4vYSnTC9PembrocLminw+sqeHT
	 Dqnupv+2ykZyGxL9xw1G9Fh6FEt6rOL5odJGQHHZvaP3H6crywmHXy1SoOQ4ZWpRj4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327306;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=4z2zqH3rCZs2wGgAqIVZwvudN+s1kSvh6zQ3hl5GDTA=;
	b=Xbn2d+5xC5aPb20u9NRopWaqIxDk+oo+gHbrKry6BuKcT5Rn1kZxnpG+x1tzJccXTraF
	 hZIzlKCxNgf1tNZJoLXI6w3FTse4x6f6+bGfSUeMToBaTJoRL6LUkqHNZsDOFTNSK9jiz
	 VIj+BoHZ/pv758A8tjTlPihXv6YRlkwOD/tR50JrnmbYvsiFj5pF+1QFs31qvKjXOg4yN
	 YS/qgnLdMJ8TwdbOrY+q0mwIr/y7CAK6A1e9Tl2b86cVvLiu04q8wblHpe4bLIlVhw/x4
	 Y/C16uEmgqxdk5n6qyCaUV22oTQqrZGhAq1q+IYjgBZ+/fNx7ofPMxoJU/7CZudEcGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F91C606A32C;
	Tue, 15 Dec 2026 09:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F91C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8DxC9LFCSFrDa8oAA--.6101S3;
	Tue, 15 Dec 2026 17:35:01 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJDxTs+9CSFrWzA9AA--.54168S2;
	Tue, 15 Dec 2026 17:34:55 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>
Cc: kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuerui Wang <kernel@xen0n.name>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [GIT PULL] LoongArch KVM changes for v7.5
Date: Tue, 15 Dec 2026 17:34:45 +0800
Message-ID: <20261215093445.1519062-1-chenhuacai@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJDxTs+9CSFrWzA9AA--.54168S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoW7WryfJr45ArWrXFyfZF4kXwc_yoW8XF18pr
	y3urn3Jr4rGryfJFnrt34DWF1UXF1xGr13XF17Kw18Cw1DAr1DJw18Kr1kXFyDJ34rJr10
	v3W8JwnrWF1UG3cCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU9Yb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07
	AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWU
	XVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7V
	AKI48JMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v2
	6r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17
	CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF
	0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIev
	Ja73UjIFyTuYvjxU2MKZDUUUU

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-kvm-7.5

for you to fetch changes up to 6bf6d4183eb806bfcd683f7e65aedd5556903042:

  MAINTAINERS: Add the LoongArch KVM selftests directory (2026-12-14 10:27:13 +0800)

----------------------------------------------------------------
LoongArch KVM changes for v7.5

1. Add a vCPU block check condition.
2. Delete kvm_is_ifetch_fault() usage.
3. Remove unused macros and declaration.
4. Small changes in selftests and MAINTAINERS.

----------------------------------------------------------------
Gokul K (2):
      KVM: LoongArch: selftests: Free the VM when the PMU test skips
      MAINTAINERS: Add the LoongArch KVM selftests directory

Xianglai Li (2):
      LoongArch: KVM: Add a vCPU block check condition
      LoongArch: KVM: Delete kvm_is_ifetch_fault() usage

Zenghui Yu (1):
      LoongArch: KVM: Remove unused macros and declaration

 MAINTAINERS                                      |  2 +-
 arch/loongarch/include/asm/kvm_host.h            | 12 ------------
 arch/loongarch/include/asm/kvm_vcpu.h            |  9 ---------
 arch/loongarch/kvm/exit.c                        | 13 +++----------
 arch/loongarch/kvm/vcpu.c                        | 11 +++++++++--
 tools/testing/selftests/kvm/loongarch/pmu_test.c |  3 ++-
 6 files changed, 15 insertions(+), 35 deletions(-)

