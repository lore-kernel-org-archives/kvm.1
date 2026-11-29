Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962219;
	b=IK3tgtwLJKHlBX1xwXjaIvUeAoDThHqp3cG+BYClAAWyuanoIaX5IhEiWkDPylefFwJw
	 Lh3qz5iTv7/x1tOKXVI8L/uANSd0Q+t/ecFw/uAv2WqgUosUT9fZR0tY047Au3dW17x2V
	 olJn+n1TrmsG4s2u5Ozjh3mpte2WFMjAB3JEdVxlDYKmTcUxANDprr4qtaJDq6tzzgRh3
	 uD6n2gXUo9VjmHHkKfCZ7whJ7SGWjEydQ0kiNfuiC3tJs1Jxax22QxD1nY6K176E74UI5
	 Hs3gRGlfelzA89r9XimHvrAj+5Vr5k/YhXof4pGafgBBKn2oqL/r82pgHPpSQeds5Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962219;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=yDeZmOz/qNr2dwaT6sqWo5p9dAyVGrPNyW35udTvtJw=;
	b=gGnfqZIARWVPlt6yXDEJPBlh27Ws9KOKLRyO5w38/wi0el48TcbGD8OVxA4/IHrxYBwP
	 n8xmvvbN+lvWUPQHf3TjOKb3Q0jhrhIFXgvxGmaQjvWgWVLTFaUp1mYljLdLd/MqDhk/L
	 dCVE9IdbNlY0rZTaDLwx9ekZw2s5ogIoyjnr8cvtKi1Ckt4L8P2OI43/iDZTDZeX5MPac
	 vaKsLtXeI/dPk6OPIFHTNH3aQlYuqAKRV4I0JKpZ4L/EwQA7seLPcbnWIQFIYNrSecr0w
	 k4dtkmo+PIxD2/eGRjfWUH2LIte6EqOUghU/hQ9J/FwlnNMWHz+rpz5O0L19fwO6f1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CEA606A31C
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 14:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CEA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACnzvhNNQxromD3AQ--.42652S2;
	Sun, 29 Nov 2026 22:23:10 +0800 (CST)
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
Subject: [RFC PATCH 0/3] KVM: riscv: Reclaim unused G-stage page tables
Date: Sun, 29 Nov 2026 22:22:49 +0800
Message-ID: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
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
X-CM-TRANSID:qwCowACnzvhNNQxromD3AQ--.42652S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFy8AFW3Zw45CryUCr17Wrg_yoW5KrWrpF
	WfGryaqws8tryfCrsrJw4qvr1rC3yrGrW5Jr13G3WkZ3ZxCw1jvryUKryxXFy5JrykJF1j
	qr4qqas8uw4kCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPj14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67
	AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAF
	wI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc4
	0Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AK
	xVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr
	1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjfUYXdjDUUU
	U
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/

The current G-stage unmap implementation retains unused page tables
until the VM is destroyed.

This series introduces a recursive page table walker, similar to the
arm64 stage-2 page table walker, as a basis for reclaiming unused
G-stage page tables.

Different reclamation policies are used depending on the unmap context:

- Memslot removal: reclaim fully covered page tables that are empty
  after unmapping.
- MMU notifier invalidation: reclaim fully covered page tables that
  were already empty before unmapping.
- I/O unmapping: keep the existing behavior, as the current use case
  only unmaps individual IMSIC pages.

A similar selective reclamation approach has been proposed for the
x86 TDP MMU [1].

Testing
=======

Tests were performed on a RISC-V KVM host running under QEMU TCG
with 2 vCPUs and 2 GiB of memory.

Performance
-----------

Each memslot_perf_test subtest was run in three interleaved
baseline/patched pairs with the slot limit set to 32.

The following table shows the mean time per iteration and the
range of individual paired percentage changes.

    Test                  Before       After    Change      Range
    ----------------------------------------------------------------------
    Map                 15.710 s    16.338 s    +4.00%   -2.32% to  +8.47%
    Single-page unmap   11.664 s    12.006 s    +2.93%   -4.16% to  +8.04%
    Chunked unmap       45.990 ms   45.299 ms   -1.50%   -2.37% to  -1.01%
    Move active         15.414 ms   15.186 ms   -1.48%   -6.86% to  +1.50%
    Move inactive       13.599 ms   12.688 ms   -6.70%  -12.57% to  -2.70%
    RW                 169.537 s   172.291 s    +1.62%   -3.76% to  +5.73%

Positive values indicate increased execution time. The RW subtest
completed one iteration per run.

Page table reclamation and the additional TLB synchronization
required before freeing detached page tables introduce overhead
that may affect performance in some workloads.

Memory reclamation
------------------

With one 4 KiB mapping per 2 MiB of GPA space, memslot removal reduced
G-stage page table memory usage from 2084 KiB to 32 KiB for a 1 GiB
memslot, and from 16448 KiB to 32 KiB for an 8 GiB memslot.

For a 1 GiB sparse mapping repeatedly invalidated and accessed again,
the remaining page table memory usage was:

    Hot region      Before       After    Reduction
    ------------------------------------------------
    10%            2084 KiB     240 KiB       88.5%
    50%            2084 KiB    1060 KiB       49.1%
    90%            2084 KiB    1876 KiB       10.0%

Memory usage was measured with additional G-stage page table accounting.

RFC notes
------------------

The mean single-page unmap time increased, although the results
varied across runs. Obtaining consistent performance results under
QEMU TCG has been difficult. I will try to address this issue in
the next revision.

To mitigate the single-page unmap overhead, the current implementation
retains a separate leaf lookup path in kvm_riscv_gstage_unmap_range().
Suggestions on reducing this overhead while sharing the recursive
walker would be appreciated.

Feedback on the reclamation policies and other aspects of the design
is also very welcome.

[1] https://lore.kernel.org/kvm/apVOV56MX4p4anIM@192.168.1.215/

Tan Chi (3):
  KVM: riscv: Introduce a recursive G-stage unmap walker
  KVM: riscv: Reclaim G-stage page tables on memslot removal
  KVM: riscv: Selectively reclaim G-stage page tables on invalidation

 arch/riscv/include/asm/kvm_gstage.h |  14 ++-
 arch/riscv/kvm/gstage.c             | 180 ++++++++++++++++++++++++----
 arch/riscv/kvm/mmu.c                |   8 +-
 3 files changed, 174 insertions(+), 28 deletions(-)


base-commit: bc069e58fa1c1da46f7601840f2079a381370893
-- 
2.53.0

