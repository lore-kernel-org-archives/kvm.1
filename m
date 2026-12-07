Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633700;
	b=2It1XNqpbyE4NWEwtc4jK69FMXs1vXH3AKnPX2NhAVPcyXNUQaKUIxxEjv3FcDndGZA+
	 eaibbcQ/M6rD7egFaxShIzCJtzKvaYRdIR5MOvAucvE2xS0QjfzlNraOlHoT5EHiBBA9o
	 AXwtZP7HI75qHqmGeNNZ1Gq6AFaefhcFGfe7GIf9F04RZSetTJUXizgvLqmm9J4YrmCxZ
	 uQVBZR0bg573l/Kaukjugjhk6rHeAXKVq5IoHzM57zu5SE4tQOWLtUSWUmM4Pl4zoFQwV
	 kgW37p6UPW54/u2NLQ1WSuXewuipwfqtLdobC/s2TIbvzmq3eSNdc6+FNh1kYWxIpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633700;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jSYbX2125q6Xd9A/UjSDmw8cTqqeK2ZqpfcyVkRFscc=;
	b=QfOzelhD2OlLQx8AahEgcJ2Xkan5cbG7vd6swffdvagb3zpk9E+JehhWmwiOzMCqIKVU
	 xxP+vlOjVgfIcS4n3euAK6Puuw2t32WDPDmqddWdiJjZCynyw6N8iSwzpi9RhkKTE9xAb
	 40LMYDC+wwl93juzgBirU3a4NKus6lBDWMoCUhhFku0jvUKrwIN6sdrHXRmIRSjXgZbbU
	 3PK7aJfUJtvKAxiFR3BdSX7H55t6o0C1m0lmznqO6S/R8olF1JOudltS2lqVzPuTBL3ML
	 YQGld+sZpwui9sXhX4/RPol1Zmk75XOTldSjPCoV+kNWiT0aps4qI8OxDasGIO2E5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+wvo5ee;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C5C606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 08:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+wvo5ee
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gpzRMJdhrVErBOAnykpIMVEqHIuIgG9Imr5ZaCo+SPw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633697; v=1; x=1797238497;
 b=L+wvo5eet/91KytoFd1SKDkjJ5VlmzeAgq7ljvhKusyk1AmUjXmKCd9YItWnL+P2x/tjNDKA
 U93jE3BIi899iS+HlFsBa0XMXrawMFSGRuwMiqqskVKKmWwBjDjK4OEepxSe3Iz0WVQyVuPO3QT
 tjl0pWiDk6IlC6aZr8oes0JI=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ff9e6fe5099c9884;
	Mon, 07 Dec 2026 08:54:56 +0000
X-Mizu-Trace-ID: ff9e6fe5099c9884
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] KVM: arm64: Honour KVM_VM_TYPE_ARM_IPA_SIZE under pKVM
Date: Mon,  7 Dec 2026 08:54:53 +0000
Message-ID: <20261207085456.3756860-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

Hi folks,

Changes since v2 [1]:
  - Dropped the patch aligning the PGD of EL2's selftest VM. (Vincent)
  - Added patch 2, which removes map_donated_memory_noclear(). (Vincent)
  - guest_s2_zalloc_pages_exact() returns NULL on a failed allocation,
    rather than WARN. (Vincent)
  - Marked EL2's copy of the IPA limit __ro_after_init. (Vincent)
  - Rebased on 7.4-rc3.
  - Collected a tag from Vincent. (thanks!)

pKVM ignores KVM_VM_TYPE_ARM_IPA_SIZE and gives every VM the host's IPA
limit, so the vgic_init selftest fails on any pKVM host whose limit
exceeds 40 bits.

With patch 3, a VM gets the IPA size its VMM requested, or the default
40 bits if the VMM didn't request one. An out-of-range size is
rejected, and so is the default on a host whose limit is below 40 bits,
as they are without pKVM. kvmtool and QEMU request a size that covers
their memory map, and crosvm requests the host limit, so their guests'
memory and devices stay in range.

Patch 1 rejects a PGD donation that isn't aligned to its size, which
crashes EL2 today. Patch 3 lets the host choose the PGD's size and
relies on that check.

Tested on QEMU, with a 64K/PA_BITS_48 pKVM host on a 52-bit part, where
the IPA limit is 52 bits and EL2 sizes a guest's stage 2 at 48. Without
patch 3, KVM_RUN fails on a 52-bit VM's first access to a memslot above
2^48. With patch 3 the access succeeds.

On an M4, a protected kvmtool guest boots with the 32 bits it requests.

Based on Linux 7.4-rc3 (aebb727447640).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261105075606.367005-1-fuad.tabba@linux.dev/

Fuad Tabba (2):
  KVM: arm64: Remove map_donated_memory_noclear()
  KVM: arm64: Honour the requested IPA size under pKVM

Quentin Perret (1):
  KVM: arm64: Check PGD alignment when creating a pVM

 arch/arm64/include/asm/kvm_hyp.h      |  1 +
 arch/arm64/kvm/arm.c                  |  1 +
 arch/arm64/kvm/hyp/nvhe/mem_protect.c |  3 ++
 arch/arm64/kvm/hyp/nvhe/pkvm.c        | 51 ++++++++++++++-------------
 arch/arm64/kvm/mmu.c                  |  4 +--
 5 files changed, 32 insertions(+), 28 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

