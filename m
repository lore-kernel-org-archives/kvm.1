Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099694;
	b=F2NbGosHe2AlzgVDNsiUolqfvXIX56t9+EpclIb6K1CgDc6FAZG6sbyihAkkPZ/UktJg
	 Q4D55K6YK8dcmqaXxppFFt+eZsRvvut7Rkx1EoLI4AkOY5fHDyuJ3nmKsKqqm6jLDH/7f
	 TTrv42w7uJf23xsTgqgskTh/1MP/YK98kzrXiFAc7HNDTq/+NO9HBpJpU8Lqn+5Jn7HqJ
	 AqB6X3SHyihkFnDgR3zq07LXfcursF07UDHn42xbDaRsmHIWCP8V5XaQgu8UmpTtxItBS
	 0B9YepZzU7xdyeZaxPvwLoG/FcvE2a6L4f1BDkhhmCmiKfp0wQ3mZ3ZHN7LKxIZvo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099694;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L95mUZiGSozCZtLPDIRnfpLigQfHGL9RdAsY532z834=;
	b=Zdz42QC5ZG9+/3Uv5CQL/TswZ9X2lKQXQWuy7KEYWmVr4ok8vaN7MBKT1vB0zW8pFzUI
	 kgqhyFF/+4jpKCfyE4GkIH6HW7bBLYmR33pnoAFlSPp8+oNmF1k5ay5fZbHVyI03UwmM7
	 HTuZW0gLShIN9j1GzDZ0vgnDRmIYvQwoMi4HP4wvJXNmrGcyN4RZZ47Uuarfj4/xGg8l0
	 Bw+9D5rTf1apy7xXwMgAexYc4WF3aplAl/83uhSGwiC3Sap9/QHDSn7KVBqdvCLBixU/A
	 flK/0imqTtG3wsl+5wG4NohFukllvxgZux0sOBd6mf1Nd7bdOdVCVg1sGtugMUGYmPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hOsCg5wN;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39E7606A31A;
	Thu, 24 Dec 2026 08:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hOsCg5wN
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798099684; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=L95mUZiGSozCZtLPDIRnfpLigQfHGL9RdAsY532z834=;
	b=hOsCg5wNU0iego+uJ2mh2Vuu4DySFdyVZ0WTMI152TQC08tqU/fxu9HPC9KcEnJupplKUQf9wrb+Nmv4h4k19Lgga5TkBdjusYy3uSXS7DIWhTbOt3a4DDf/sOEU85/hu0umEuaOxELFIE6airFRqFirS4lHD5+uXXIxyWlF5UE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XIQNJqg_1798099672;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XIQNJqg_1798099672 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 16:08:02 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	robin.murphy@arm.com,
	seanjc@google.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	vasant.hegde@amd.com,
	will@kernel.org,
	x86@kernel.org
Subject: [PATCH v2 0/2] iommu/amd, KVM: SVM: Recover vCPU wakeups lost on GA log overflow
Date: Thu, 24 Dec 2026 16:07:17 +0800
Message-ID: <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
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

The AMD IOMMU GA log is a 512-entry ring shared by all VMs.  On overflow
the IOMMU discards log entries but still posts interrupts in the vAPIC
IRR.  A blocked vCPU can miss the wakeup carried by a discarded entry;
restarting the log does not replay it.

This series compensates for those lost wakeups:

  Patch 1 (iommu/amd) exports an overflow notifier and calls it after the
  GA log restart attempt, unconditionally.

  Patch 2 (KVM: SVM) registers that notifier and uses delayed work to
  scan all VMs, waking vCPUs whose in-kernel LAPIC has IRR bits set.
  Apply patch 2 after patch 1 (it references the exported symbol).

v2 changes (see per-patch changelogs below ---):
  - Patch 1: move __rcu onto the pointer type to fix sparse address-space
    warnings (0-DAY/kernel test robot); add Reported-by/Closes trailers.
  - Patch 2: rate-limit scan admissions under kvm_lock (100 ms minimum
    interval, worker-owned absolute deadline); document why blocking
    state and APICv are not hard filters.
  - Both: simplify commit messages.

Patch 2 touches KVM code and needs an ack from the KVM maintainers.

Guanghui Feng (2):
  iommu/amd: Notify KVM when the guest APIC log overflows
  KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

 arch/x86/kvm/lapic.c      | 61 +++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h      |  2 ++
 arch/x86/kvm/svm/avic.c   | 48 ++++++++++++++++++++++++++++--
 drivers/iommu/amd/iommu.c | 31 +++++++++++++++++++-
 include/linux/amd-iommu.h |  4 +++
 5 files changed, 143 insertions(+), 3 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.7

