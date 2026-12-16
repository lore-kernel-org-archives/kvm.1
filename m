Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437887;
	b=q5sdAessmCPNE3H2InU5pN+WWnqwHMNTvzgpgeATvPf4vWhMut+T2if+zkff7bt3HTHU
	 MqfQnEJswi7cz4EAA6YzPePoW+H2RfbXhhC/Y5PpTNFUExMrgK7+bvfUfHPqiHwuqUzKT
	 /Aq7VTMfCplfbLAcolnPh/WxKI5hOOySrVV2Plsoh45gX1URF7GX/XIYNrFASmQcEjvtG
	 vKez9OIZmTY2iN8dd2/wphiKhwUXBYENGTl0ZLON9OpmQKHIxe2Aj9sc9MNjxP5OgwKTT
	 Ffhiy42cg7zo2i9oLhTF5rEpglW+0uwIBCTKppktSjSBNF+rrM1h4Yj+XzPBNfoRXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jA0lq9gR0fJDe9D5OdEQIeImqrRueCbrDNRd0nI2RT0=;
	b=2O4GlmQq18UWNJsErUhkgz/P1Gbaf+Njy/FHE6aUE31MS3XjeLaTvh333r60Yeo+OzDW
	 bXTrYz3HePExnOWgFBhc7thd9prC9TYOflgwwpAayshXhT+kcs6TcO2XFV1PkVvFWvM4x
	 Jaxrw1qOacwWam8zMkUXKBOl+VvXtM1rgDagNNmNHplwT32awjaKi2SxkzIBe/wU/sjOw
	 zPqcwTG31Avc8ywiMdV//Ve6q+Cdf7DbvPdtPoIKZAwresSqUZFjCCeeAk23VDEJeSpv1
	 OuUQXrJrW2a7LeQYf5YKWbpmayo9XimtwCDhXo13+y7PcIU4rDsIbRKY7Cr60BkhY2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HRGOV+jh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11B61606A31D;
	Wed, 16 Dec 2026 16:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HRGOV+jh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B65BD1476;
	Wed, 16 Dec 2026 08:18:03 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.33.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4A25B3F628;
	Wed, 16 Dec 2026 08:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437886; bh=gzg88fICyERc/GMcXtPvVCgQr3qtHb54qj4MqGFyzwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HRGOV+jhA8Jsf/4we48lpBFTvYJbDzcqPmuWw2WWQF0oVZ42UlHx8pZpX1uZs3cuI
	 KyYhzcWEkX2EgJc00PB8is/Kk2vZOsz9P5cUv2SMmDE5q9KNTP6ta3mCZr6RNqDYWL
	 +y5sZjTAgnDKYb01QlehHF/uyHqF2dfetl3iuBKw=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Steven Price <steven.price@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	linux-coco@lists.linux.dev,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>
Subject: [PATCH v8 01/12] KVM: arm64: Reject stage-2 access flag faults for protected VMs
Date: Wed, 16 Dec 2026 16:17:35 +0000
Message-ID: <20261216161749.161009-2-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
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

Protected VMs do not use stage-2 access flags. Reject an unexpected
access flag fault before calling handle_access_fault(), which cannot
make the mapping young for pKVM and would otherwise report the fault as
handled.

This applies to both pKVM and CCA realms, so establish the common
behavior before introducing realm stage-2 MMU operations.

Signed-off-by: Steven Price <steven.price@arm.com>
---
New patch for v8
---
 arch/arm64/kvm/mmu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..0607ee9dc5d2 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2562,6 +2562,11 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
 
 	if (esr_fsc_is_access_flag_fault(esr)) {
+		/* Protected VMs have no stage-2 access flags. */
+		if (WARN_ON_ONCE(kvm_vm_is_protected(kvm))) {
+			ret = -EFAULT;
+			goto out_unlock;
+		}
 		handle_access_fault(vcpu, fault_ipa);
 		ret = 1;
 		goto out_unlock;
-- 
2.43.0

