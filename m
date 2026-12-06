Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565312;
	b=ZQz+kFYuaVmO8Sp3ek3c1v08sg/qSzpCgIe2NB2jvoGAA2K+BSVbj4LnlR5zqUhhVEQa
	 WShYmn2ZE2IoPR8zMNwYdPzIlnF/GiguscuzIhz/p6aD8hoDMUgka4ZKjT5aUq7pJHFnm
	 cUYjzCt3TExRW5eOy7oF7EaMTJjfsFpt8hhaONU9pYnGIjBVKKlQCX/BFgCP3ZEudAHjX
	 ezRl8iAxxHz9MmVwsGoomDY2k8RjUlMmEo2MtPk7iOxzBpKg6kWbBLq90xQix74Mc8uho
	 9AL724xvskoEs+wh3LLg5/uAxVZcDp0xvuEDknHqqN1jB48B7fLDD3xSSKLOnBkl0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565312;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HehcinmwokjLGL5SeokYfcT8yNk/DRbXWSsE9KJ2Rag=;
	b=BLHaVijHIrf+vX74SGKNaqJnFw1/ZYWNdygblUzF72AyTPE8Ig77eyBpwMDyt8BrP5CY
	 y3iXGBiOoYPicwxFQ/vaSZIc+wZUMqKSZD3fJVxAsOYq3vtq0tFMilP7cdkTIsfj/X0Xs
	 rhOoBeNyPy5rw7NCFpzkqdWX+CoHfaFytiH5tci2zqaybrc7a4w8yK5ZJeCGbEqgr/qQX
	 xbmKztRXaXzsZHo6fSjPfKl3/SM73aAGUNffyOBFGqUzyigciGOX56ciUot97tpG5ORaW
	 Y/f7i1nI+xZr9sVwy2IviVWn2hWB0kEu5qI3/0AL6nRIe+9DiCebUUaJUifGKzniPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=m876vYj4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 530B7606A321;
	Sun,  6 Dec 2026 13:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530B7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=m876vYj4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C63ED1477;
	Sun,  6 Dec 2026 05:55:08 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 95FFA3F632;
	Sun,  6 Dec 2026 05:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565311; bh=fBRT07Gw/OnyK/OVp+dFEPt4xmD8zxXuZewnU3pUfYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=m876vYj46H+pKPEutHkDEzVSO6nyIJKaau3ct5XBL/VoA/kLuPEzpLxJN/c7GhgzP
	 +CBEBWIGpP/6bnkYHfF5ldtOJ+u4/yF5ahhp3+yOAUecc9l2hiItdWYdIK262hxLb5
	 PocLbxcNOLw91rFG33YYD7RKYlM9GdH9NedMVH4Q=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/10] KVM: arm64: selftests: Avoid read-modify-write for GIC write-one registers
Date: Sun,  6 Dec 2026 13:53:52 +0000
Message-Id: <20261206135354.1519499-9-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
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

The GICv3 field accessor in the selftest library does a
read-modify-write, which breaks write-one-to-set and write-one-to-clear
registers. For example, disabling SGI1 while SGI2 is enabled reads both
bits from ICENABLER0 and writes both back, disabling SGI2 as well.

Write only the requested bits for enable, pending, and active set/clear
registers, keeping read-modify-write for priority and trigger
configuration. Check the base register offset before adding the
per-INTID offset so SPI registers are covered too.

Fixes: 745068367ccb ("KVM: selftests: aarch64: Add function for accessing GICv3 dist and redist registers")
Signed-off-by: Jia He <justin.he@arm.com>
---
 tools/testing/selftests/kvm/lib/arm64/gic_v3.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/lib/arm64/gic_v3.c b/tools/testing/selftests/kvm/lib/arm64/gic_v3.c
index a99a53accfe9..fc9d2a354748 100644
--- a/tools/testing/selftests/kvm/lib/arm64/gic_v3.c
+++ b/tools/testing/selftests/kvm/lib/arm64/gic_v3.c
@@ -173,6 +173,7 @@ static void gicv3_access_reg(u32 intid, u64 offset,
 	enum gicv3_intid_range intid_range = get_intid_range(intid);
 	u32 fields_per_reg, index, mask, shift;
 	u32 cpu_or_dist;
+	bool write_one;
 
 	GUEST_ASSERT(bits_per_field <= reg_bits);
 	GUEST_ASSERT(!write || *val < (1U << bits_per_field));
@@ -182,6 +183,11 @@ static void gicv3_access_reg(u32 intid, u64 offset,
 	 */
 	GUEST_ASSERT(reg_bits == 32);
 
+	/* Writing back the other bits of a W1S/W1C register would change them */
+	write_one = offset == GICD_ISENABLER || offset == GICD_ICENABLER ||
+		    offset == GICD_ISPENDR || offset == GICD_ICPENDR ||
+		    offset == GICD_ISACTIVER || offset == GICD_ICACTIVER;
+
 	fields_per_reg = reg_bits / bits_per_field;
 	index = intid % fields_per_reg;
 	shift = index * bits_per_field;
@@ -192,8 +198,12 @@ static void gicv3_access_reg(u32 intid, u64 offset,
 
 	cpu_or_dist = (intid_range == SPI_RANGE) ? DIST_BIT : cpu;
 
-	if (write)
-		gicv3_setl_fields(cpu_or_dist, offset, mask, *val << shift);
+	if (write) {
+		if (write_one)
+			gicv3_reg_writel(cpu_or_dist, offset, *val << shift);
+		else
+			gicv3_setl_fields(cpu_or_dist, offset, mask, *val << shift);
+	}
 	*val = gicv3_getl_fields(cpu_or_dist, offset, mask) >> shift;
 }
 
-- 
2.34.1

