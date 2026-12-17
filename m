Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518715;
	b=Eyi0QUAQ5/OP9uyHA+97iC8MdzkAETdTkoUmcfFdL0NURaTLQjB45KtXGK5r4pjvuiL/
	 ErHI0spMYDeogB4dyD0I5XjIMgrv4zO/5xZZM43E3UXJaNiDZSSVRYBu8JrY5iyXoQDru
	 dMFjuUlXAFQ7814kUT0I5Is+Q6FCqJ9uztSWc0s89hMufinueqpwBNdiOLBeHQH+x5sln
	 fnwUwTnyl8TUIXdrtNkOySvCFElJ1GpQfvkASpnk8kDeUHo47DF/uEBW6PqcPQfhNxdGi
	 o+iGP2msKPXbNsIyTxYxCt0ZNsmGmYyk4pq+FOcKOcrcBOvpVj5ahxZAjNSfI/gsZZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518715;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RhVKTt38SjE/qZFxIk2+l4TkN/rciXqGw0p+ZE76ObA=;
	b=GUkH/nhFr1TkihAnK2nsR8d6JPi5cX4tKLIQS/VhY9aPkqxs8TtUWCu4k03H42Hn2scj
	 imOcYJK5QzGCz119vOC7hzQQr9vwPrRQahq0y4kPyrLyZI1t0Hvrq9GEHd8M9oMztjq7Y
	 FkiY0b0swxxCswb0lF3TbIsJLmdJyzTI4w5qCB+Fxz8kC1nkpQp6+jdMe0zAIRq4cTz3k
	 HGK06Q2ifNeJZSSiBhH1iCyD3Z1RE4Ej3wUGvfdcXqRG7No5ynqrVizDWuwn5E+jLb3TF
	 XQNJ3FTtqCRmqaV/Ho/A8Sb1OQtp3nOi3zFnasHxPHjUN8vWp0rp3NUMxJ6Z1fLniJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hGNWxlpK;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03537606A332;
	Thu, 17 Dec 2026 14:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03537606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hGNWxlpK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797518703; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RhVKTt38SjE/qZFxIk2+l4TkN/rciXqGw0p+ZE76ObA=;
	b=hGNWxlpKNUj6JDhEAAaBg+CVfdUnu33hbu736Fgt4oguJ/KSKPYv5StkYMo5dS+73XvJ+7UT4JxKBQNDWQyekHyr8EH8SJsZuWGTp9bH570q+ioNVzdwyqzkkQraD+AG1YR8Lhy+TIz4Qd+IfuXcTbb5S6orYEwLEJdzoTQlb7c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R801e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHbphSJ_1797518652;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHbphSJ_1797518652 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 22:45:02 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 0/2] iommu/amd, KVM: SVM: Recover vCPU wakeups lost on GA log overflow
Date: Thu, 17 Dec 2026 22:43:42 +0800
Message-ID: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

The AMD IOMMU GA log is a single 512-entry ring shared by all VMs on
an IOMMU.  On overflow the IOMMU discards new log entries, but it
always updates the vAPIC backing page IRR, so the pending interrupt
itself is not lost.  What is lost is the wakeup notification carried
by the discarded entry: a blocked vCPU is never told to wake up and
re-evaluate its IRR, and restarting the log does not recover it.

This series recovers those wakeups:

  Patch 1 (iommu/amd) adds an overflow notifier so the IOMMU driver
  can tell KVM that GA log entries were discarded.

  Patch 2 (KVM: SVM) registers a callback that scans all VMs and
  wakes any vCPU whose in-kernel LAPIC has IRR bits set.  It must be
  applied after patch 1, which exports the registration symbol.

A related fix, "iommu/amd: Wait for the log to halt before restarting
it", has been posted separately:

  https://lore.kernel.org/all/20261215131618.3120610-1-guanghuifeng@linux.alibaba.com/

It fixes the log restart itself stalling silently; this series
compensates for entries already discarded.  The two are complementary
and apply independently.

Patch 2 touches KVM code and needs an ack from the KVM maintainers.

Guanghui Feng (2):
  iommu/amd: Notify KVM when the guest APIC log overflows
  KVM: SVM: Wake vCPUs with pending IRQs when the GA log overflows

 arch/x86/kvm/lapic.c      | 42 +++++++++++++++++++++++++++++++++++++++
 arch/x86/kvm/lapic.h      |  1 +
 arch/x86/kvm/svm/avic.c   | 24 ++++++++++++++++++++--
 drivers/iommu/amd/iommu.c | 31 ++++++++++++++++++++++++++++-
 include/linux/amd-iommu.h |  4 ++++
 5 files changed, 99 insertions(+), 3 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.7

