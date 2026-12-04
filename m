Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385501;
	b=IpfH6Y7kr0EG1yTluNk6+03dmB1HAtsT+7+esNFOCbOcBFKxXpv3B2miwfbkQPbK3RiJ
	 qZoYPtaH7CvMLIs6kMmm7K7icMjxHqX65yVFENJo1JtXKQxhTGtDo+0he780OR388yCAk
	 O7f7JYUdcwoTZvyGLRlkU2CH68N1y/XaS+nurW37uaEyvhAcVJdix3rWwerDtDzBTN8C5
	 37h3NecFMvCyRBUHB7iROqvRb8zMT/S50Nuyl7YKSmhioKzSvRRoMr0ckPOtTrdSJvrsg
	 OwnLY0+KLUren2wyDvPcPM9dYt2tMmFSUfMWEPHiXG1uOm4I2ijpEjCjROlI+MuOJCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385501;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=slXAys8zwv6bRub71t1z3e6IrOd8hzmGn5xKk0MdP4c=;
	b=4iKD/QK8tVQAxMcs1B8ej15DiVf0I2CpKSndgJVvP5ABMHSn3fKdP3rouGiTz3N9VHbK
	 ngFIZyunwdEJzmnODvApZEdc4QpPWnDHU1CMj+MbRRUCCCVbzn21NHQeSE4EEPxT43mhU
	 4EtA+LWi3q3ApSN+pfCV0SflWNKH8X00lbgP4Gxl/FO7QQCDVOrB6BkCxIz3X0mi09fzx
	 4eDUdKOsULbliAXURAtI4xxgRjm79BB1kDkri/iRerir1j/ABIURj1KDQhE9Si3YZxvvS
	 5WWDNx0lA/mynzcrdbu/RBdHBIvj+wmt+dYhsgZpDu2cPn6eYMm+zzMq41GjNUlO0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cXjJYP+G;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8970C606A32F;
	Fri,  4 Dec 2026 11:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8970C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cXjJYP+G
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4EF321655;
	Fri,  4 Dec 2026 03:58:17 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B04B63F632;
	Fri,  4 Dec 2026 03:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796385500; bh=Be3SMJKBg/o9VDGQYQtsUm+l04xVWS1L09NZwP56Hjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cXjJYP+Gik/IL3SsJwR1+3oc27mahy9Dpz4FhxgQK3rP3L2BFSf5Uvhawnpws634h
	 i5a4qwhccEqkJgRNkr594z3LIgOvAhd698RMLsGvt4vfx+TBk1eq8Mnb/fz3x7QBCx
	 7ELXIHRy/PqPWWj37HsoiUtAga1IHgY/zBHcFnZc=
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
Subject: [PATCH v6 08/11] KVM: arm64: CCA: Advertise private memory support for Realms
Date: Fri,  4 Dec 2026 11:57:15 +0000
Message-ID: <20261204115725.45272-9-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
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

Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
supporting private memory. This also enables gmem_in_place_conversion
for arm64. Guest_memfd slots are therefore marked gmem-only even for
non-Realm VMs, but non-Realm private-memory requests fail the VM check.

Signed-off-by: Steven Price <steven.price@arm.com>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

---
Changes since v4:
- Split private-memory capability advertisement from Realm memslot checks.
---
 arch/arm64/include/asm/kvm_host.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 3ddeddfacd06..55673d08e3eb 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1607,6 +1607,8 @@ struct kvm *kvm_arch_alloc_vm(void);
 
 #define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor == VM_REALM)
 
+#define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
+
 #define kvm_has_mte(kvm)					\
 	(system_supports_mte() &&				\
 	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))
-- 
2.43.0

