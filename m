Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336032;
	b=gZWe7nT/3oJeHgbFGDE466nYL45SCbyQfV1iZxtZh32OabByWURwt05GTM4gElAik5bq
	 Fr6UgzidUCnl+xJ97KxIBwH+oAWER4QsIMyXFPUoDbOIa4vcB31yC8oxLviCGX9qSlTFZ
	 5nxMu1ZVlg3I6fHxCjr3OIilnW+4/GL1+vQlX/GSDkM0vUDc5mN5eynySH56wiAqDt+HG
	 O31ZvFpmLTggns4EhqEOJgqZJO/EV2Wa2IPCtNe7u2+OrM6OipwrzwQ/46FftVB+/V23i
	 ZzRL1nUM04tw25HWBaqZ5LSOIWCr46+T+Q+2BFVeKBqu2K1tecXmS0pzTngNawLwSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bKFJe2ntHfP/My45V0eloxxxQK9Bl4Xu48hJJQUdxdI=;
	b=zKfd79JnFek+IhblyrWMaO+yKxK1ILwCW6VMbhxgf3sZh8tv/4FHIrATioeQ00D7iIJ/
	 gBSWn5LxHvYPxADlzGqaYQ5WWOxEJcEV0QkCykpIQUxewOa7odYMauOmTOQ0+rs6yV0YH
	 uB0Z6g3Ha7o5XNPsF1wiHt6QZJLe7mCaSNzcDh/iPVhnvt6eKcO4cAuvWNKm9u7ytrlsw
	 AyMaDLyQp7F+vcr/SUbzJIVn7PJsGNG84uM6Otnw1xBi/zCmGZ8n8Zm+XdEkZf4ccfa3F
	 yBIMT78B4AXOD+qNIWTfQ1A1iBociZ/Rgvsc/I5I5rlmqxdbgLsXCi5TbozOlTwEMbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B9giS9Ld;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48D5606A684
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 12:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48D5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=B9giS9Ld
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so535982f8f.3
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 04:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336030; x=1797940830; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKFJe2ntHfP/My45V0eloxxxQK9Bl4Xu48hJJQUdxdI=;
        b=B9giS9LdjiZvAMeJ7aS/QOk59J4Wz668AwuHWhcmpXJVxQ5WzeVoHC5VXrHulmHDi8
         M3ymNa56kHeolYJvYxTsRnpbToQUFN80PVn8jwMRGCppfGx/wvyopHRNTmLzqJ5Mq58q
         v/odAGtSX9LKlS/Z3WfOqXzAs7lTOWgWkTqrVHdHe0z+pPE0heYYRneQm57Y1wc2gCFg
         mUN7asQX+aJy5wyHqTpP9o8/n672En232eviwuXDDf5VEbBojRAvykQw7hLXXkiO5Tu4
         MKfiKm0QojRok5b3uMXE2ijz1l+d2PrYvK1lnCvo1iQbOa1B1hvKQGcY7xjq3WGyyjZk
         wN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336030; x=1797940830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKFJe2ntHfP/My45V0eloxxxQK9Bl4Xu48hJJQUdxdI=;
        b=jvoFSZpJ6zoafonesMgXIREf1XNx6YqbUXHYEiGAe3pYEItfdnEcAd1WYfNHDVt+zb
         8ChxIQVjUyswGZL6gyR/yf6lKIgBz7Gjky4Bmf+WGixlb+htzq4WKCRWruUW8UHsjmt3
         g64Uffs8ZNS0rPQjT2wCUNc3M+qJfFXxWie6Ugu0xZ8diCrfibo5CG8yvJo4asvCPcpo
         SGYSi3xj1AunCVs5JPxSJSmjc/i50gMilh13DzbaXyNb0TtPAqyHzZsm7Y9J1N7j1dsl
         iZBmSABMvssxaFRMAWJq57bUiyNT44AdV0+BQjknnFcKtLqvM0OrHvUmhxySlV873tif
         XDzQ==
X-Forwarded-Encrypted: i=1; AL+hErF/jw2V0WJsWLerKjWu9RML2zVhbYjY1IblBgj+dOZjdBVTptj/xfMsVJyungtzm1Auwys=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyK3UtGWa4hu2DQU9bwxalLVTR3aSAa0T9NRSKfXel/RvlOcXw
	RXQF2xi7yvlHK9l5N7M78Za/ilxxlaOthfHJhYj3sfqGVRCRARUloyXVvlnn6XGkB5Nkmpvgflr
	hK1FqhIA=
X-Gm-Gg: AZFdTZeS9VzAh3ttmfmKuUxUPWd57YGIccer1bjuwdWNAnF0ERAUuj1Cuz40Pnoab1/
	zaexpMVr4FuHONUb2tvBkKhtor3e9Vdu17JRGb2RnN3s/6LFkuLODz1RAU9kdWuWdHilTB0osTe
	hb2TcRP1mVpTVwYx75WMEfJ+in3VqNcskzEK9cNxt/v9WEnQOgcpeS2L2c4GyxcZmalO5nVCVCL
	XSam/smBl3Vgg8JKcMBlOaUh3sUEZgvjHJ/LWT9FroCGan+My/VqZG+K4Hw0Vx7kCzP47w8/TX8
	cvIoL/GnD8EKdZdm7Okc5WfRKbHR1JP8PD40cH2C3343qJRfW4HmGgQG4met2lhsSggAPDNwRve
	M3XjIto/1wm115fX3VieVkTNyzolQj/H3OQGZ9lWe1EMkY2u4eRvsGgshybP+npCuvqoCV7g7bi
	xYMV+Q2VSe/jMcfWzrZ720mxPmIRlbgLqsWt7uWYIj63nTRkrVwAVuKRblnoy6LrlWDxe3tHLfS
	tYpEloUpMchZszR5IcE64QQtiLiJPLUjss2cGq/GEGMvl3FMBxeuRw/d86KplkxNqpaYRl18DUe
	p2kw6v4HGA143wMa6pgh5mM2yrk3BJ+qis+FO/hHMw==
X-Received: by 2002:adf:e00e:0:10b0:4e5:d5a4:a85c with SMTP id ffacd0b85a97d-4e5d5a4a888mr10666441f8f.43.1797336029918;
        Tue, 15 Dec 2026 04:00:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9e2eb3ee7sm706952f8f.28.2026.12.15.04.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 15 Dec 2026 15:00:15 +0300
Subject: [PATCH 2/2] KVM: arm64: selftests: Race a stage-2 TLBI with a
 shadow stage-2 fault
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-s2-fill-race_send_v2-v1-2-0f8d4bef3e4d@pereq.eu>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
In-Reply-To: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

When a guest hypervisor clears its stage-2 entry and issues a stage-2
TLBI, a shadow stage-2 fault of its guest that has already walked the
old entry must not install it.  No selftest covers that race.

Add a test with two vcpus, both guest hypervisors at vEL2.  The first
runs an L2 that reads one page in a loop.  The page is in a memslot
registered with userfaultfd, so the L2's shadow stage-2 fault blocks
while KVM looks up the host page.  While it is blocked, the second vcpu
clears its stage-2 entry for the page and issues the TLBI.  Then the
test supplies the page and writes new data into it, as a guest
hypervisor reusing the page would.  The L2 must keep taking stage-2
aborts and never read the new data.  This is done for TLBI IPAS2E1IS,
RIPAS2E1IS, VMALLS12E1IS and ALLE1IS.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_s2_fill_race_test.c     | 567 +++++++++++++++++++++
 2 files changed, 568 insertions(+)

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 97efbe33bb65..9850c1f72dc2 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -193,6 +193,7 @@ TEST_GEN_PROGS_arm64 += arm64/hello_el2
 TEST_GEN_PROGS_arm64 += arm64/host_sve
 TEST_GEN_PROGS_arm64 += arm64/hypercalls
 TEST_GEN_PROGS_arm64 += arm64/nv_pre_fault_memory_test
+TEST_GEN_PROGS_arm64 += arm64/nv_s2_fill_race_test
 TEST_GEN_PROGS_arm64 += arm64/external_aborts
 TEST_GEN_PROGS_arm64 += arm64/mmio_sign_ext
 TEST_GEN_PROGS_arm64 += arm64/page_fault_test
diff --git a/tools/testing/selftests/kvm/arm64/nv_s2_fill_race_test.c b/tools/testing/selftests/kvm/arm64/nv_s2_fill_race_test.c
new file mode 100644
index 000000000000..571a1daf1072
--- /dev/null
+++ b/tools/testing/selftests/kvm/arm64/nv_s2_fill_race_test.c
@@ -0,0 +1,567 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * nv_s2_fill_race_test - Check that a stage-2 TLBI from a guest hypervisor
+ * (L1) can't be overtaken by a shadow stage-2 fault of its guest (L2).
+ *
+ * KVM fills the shadow stage-2 on an L2 fault: it walks the L1's stage-2,
+ * looks up the host page and then installs the shadow entry.  If the L1
+ * removes the entry and issues a stage-2 TLBI after the walk and before the
+ * shadow entry is installed, the fault must be retried.  Otherwise the L2
+ * keeps a mapping of a page that the L1 has taken back.
+ *
+ * Two vcpus, both L1s at vEL2.  vcpu 0 runs an L2 that reads one page over
+ * and over.  The page behind it is in a memslot registered with userfaultfd,
+ * so the shadow fault blocks while the host looks up the page.  While it is
+ * blocked, vcpu 1 clears the L1's stage-2 descriptor of the page and issues
+ * the TLBI (and TLBI VMALLE1IS).  Then the host supplies the page and writes
+ * new data into it, as an L1 reusing the page would.  The L2 must not read
+ * the new data.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <pthread.h>
+#include <semaphore.h>
+#include <signal.h>
+#include <stdio.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+
+#include <linux/bitfield.h>
+#include <linux/sizes.h>
+#include <linux/userfaultfd.h>
+
+#include <asm/sysreg.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "ucall.h"
+
+#include "kselftest_harness.h"
+
+#define DATA_SLOT		10
+#define TEST_IPA		0xc0000000UL	/* the L2's IPA of the page */
+#define DATA_GPA		0x100000000UL	/* the L1's IPA of the page */
+#define L1_IPA_BITS		32
+#define TEST_VMID		1UL
+
+#define OLD_TAG			0x01d01d01d01d01d0UL	/* the page as the L2 had it */
+#define REUSED_TAG		0x5ec2e75ec2e75ec2UL	/* the L1's data after the TLBI */
+
+/* Normal Write-Back memory, read/write, Inner Shareable, AF set. */
+#define S2_ATTRS		((0xfUL << 2) | (3UL << 6) | (3UL << 8) | BIT(10))
+#define S2_BLOCK		(S2_ATTRS | BIT(0))
+#define S2_PAGE			(S2_ATTRS | BIT(0) | BIT(1))
+#define S2_TABLE		(BIT(0) | BIT(1))
+
+/* A 4K stage-2 with a 32-bit IPA space starts at level 1 (SL0 1). */
+#define S2_START_LEVEL		1
+#define VTCR_PS_40		2UL
+
+#define HVC_REUSED		1
+
+enum l1_tlbi {
+	L1_TLBI_IPAS2E1IS,
+	L1_TLBI_RIPAS2E1IS,
+	L1_TLBI_VMALLS12E1IS,
+	L1_TLBI_ALLE1IS,
+};
+
+/* Set up by the host. */
+static u64 l2_stack_top;
+static u64 test_vtcr;
+static u64 test_vttbr;
+static u64 *leaf;		/* the L1's stage-2 descriptor of the page */
+static u64 tlbi_op;
+
+/* Counted by the L1 on vcpu 0, read by the host. */
+static u64 l2_aborts;
+
+static void l2_code(void)
+{
+	for (;;) {
+		u64 v = READ_ONCE(*(u64 *)TEST_IPA);
+
+		if (v == REUSED_TAG) {
+			register u64 x0 asm("x0") = HVC_REUSED;
+			register u64 x1 asm("x1") = v;
+
+			asm volatile("hvc #0" : "+r"(x0) : "r"(x1) : "memory");
+		}
+	}
+}
+
+/* The L1's stage-2 has no entry for the page: let the L2 try again. */
+static void l1_dabt_handler(struct ex_regs *regs)
+{
+	WRITE_ONCE(l2_aborts, l2_aborts + 1);
+}
+
+static void l1_hvc_handler(struct ex_regs *regs)
+{
+	GUEST_ASSERT_EQ(regs->regs[0], HVC_REUSED);
+	GUEST_SYNC_ARGS(HVC_REUSED, regs->regs[1], 0, 0, 0);
+}
+
+/* vcpu 0: enter the L2 at vEL1 on the test's stage-1. */
+static void l1_run_l2(void)
+{
+	GUEST_ASSERT_EQ(get_current_el(), 2);
+
+	write_sysreg_s(read_sysreg(sctlr_el1), SYS_SCTLR_EL12);
+	write_sysreg_s(read_sysreg(tcr_el1), SYS_TCR_EL12);
+	write_sysreg_s(read_sysreg(ttbr0_el1), SYS_TTBR0_EL12);
+	write_sysreg_s(read_sysreg(mair_el1), SYS_MAIR_EL12);
+	write_sysreg_s(read_sysreg(cpacr_el1), SYS_CPACR_EL12);
+	write_sysreg_s(read_sysreg(vbar_el1), SYS_VBAR_EL12);
+	write_sysreg(l2_stack_top, sp_el1);
+
+	write_sysreg(test_vtcr, vtcr_el2);
+	write_sysreg(test_vttbr, vttbr_el2);
+	isb();
+	write_sysreg((read_sysreg(hcr_el2) & ~HCR_EL2_TGE) | HCR_EL2_VM, hcr_el2);
+	isb();
+
+	write_sysreg(PSR_MODE_EL1h | PSR_F_BIT | PSR_I_BIT | PSR_A_BIT |
+		     PSR_D_BIT, spsr_el2);
+	write_sysreg((u64)l2_code, elr_el2);
+	asm volatile("eret");
+
+	GUEST_FAIL("eret to L2 returned");
+}
+
+static void issue_tlbi(void)
+{
+	/* TG 4K, SCALE 0, NUM 0: two pages from TEST_IPA. */
+	u64 range = (1UL << 46) | (TEST_IPA >> 12);
+
+	switch (tlbi_op) {
+	case L1_TLBI_IPAS2E1IS:
+		asm volatile("tlbi ipas2e1is, %0" : : "r"(TEST_IPA >> 12) : "memory");
+		break;
+	case L1_TLBI_RIPAS2E1IS:
+		asm volatile("sys #4, c8, c0, #2, %0" : : "r"(range) : "memory");
+		break;
+	case L1_TLBI_VMALLS12E1IS:
+		asm volatile("tlbi vmalls12e1is" : : : "memory");
+		break;
+	case L1_TLBI_ALLE1IS:
+		asm volatile("tlbi alle1is" : : : "memory");
+		break;
+	default:
+		GUEST_FAIL("Unknown TLBI %lu", tlbi_op);
+	}
+}
+
+/*
+ * vcpu 1: each time the host runs it, remove the page from the L1's
+ * stage-2 the way an L1 must before it reuses the page.
+ */
+static void l1_unmap_page(void)
+{
+	GUEST_ASSERT_EQ(get_current_el(), 2);
+
+	/* The TLBIs by VMID use the current VTTBR_EL2. */
+	write_sysreg(test_vttbr, vttbr_el2);
+	isb();
+
+	for (;;) {
+		GUEST_SYNC(0);
+
+		WRITE_ONCE(*leaf, 0);
+		dsb(ishst);
+		issue_tlbi();
+		dsb(ish);
+		asm volatile("tlbi vmalle1is" : : : "memory");
+		dsb(ish);
+		isb();
+	}
+}
+
+static u64 get_id_reg(struct kvm_vcpu *vcpu, u64 id)
+{
+	return vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(id));
+}
+
+/* A zeroed, page-aligned 4K stage-2 table in guest memory. */
+static u64 *alloc_s2_table(struct kvm_vm *vm, gpa_t *gpa, gva_t *gva)
+{
+	gva_t va = vm_alloc(vm, 2 * SZ_4K, KVM_UTIL_MIN_VADDR);
+	gpa_t pa = addr_gva2gpa(vm, va);
+	u64 off = ((pa + SZ_4K - 1) & ~(SZ_4K - 1UL)) - pa;
+	u64 *table = addr_gpa2hva(vm, pa + off);
+
+	memset(table, 0, SZ_4K);
+	*gpa = pa + off;
+	*gva = va + off;
+	return table;
+}
+
+static unsigned int s2_index(int level, u64 ipa)
+{
+	return (ipa >> (12 + (3 - level) * 9)) & 511;
+}
+
+/*
+ * The L1's stage-2 maps IPA 0 to TEST_IPA 1:1 with 1G blocks, for the L2's
+ * code, stack, page tables and counters, and TEST_IPA to DATA_GPA with a
+ * page.  Returns the host's pointer to the page's descriptor.
+ */
+static u64 *build_l1_stage2(struct kvm_vm *vm)
+{
+	gpa_t table_gpa, next_gpa;
+	gva_t table_gva, next_gva;
+	u64 *table, *next;
+	int level;
+	u64 ipa;
+
+	table = alloc_s2_table(vm, &table_gpa, &table_gva);
+	test_vttbr = table_gpa | (TEST_VMID << 48);
+
+	for (ipa = 0; ipa < TEST_IPA; ipa += SZ_1G)
+		table[s2_index(S2_START_LEVEL, ipa)] = ipa | S2_BLOCK;
+
+	for (level = S2_START_LEVEL; level < 3; level++) {
+		next = alloc_s2_table(vm, &next_gpa, &next_gva);
+		table[s2_index(level, TEST_IPA)] = next_gpa | S2_TABLE;
+		table = next;
+		table_gva = next_gva;
+	}
+
+	leaf = (u64 *)(table_gva + 8 * s2_index(3, TEST_IPA));
+
+	test_vtcr = (64 - L1_IPA_BITS) | (1UL << 6) | (1UL << 8) | (1UL << 10) |
+		    (3UL << 12) | (0UL << 14) | (VTCR_PS_40 << 16) | BIT(31);
+
+	sync_global_to_guest(vm, test_vttbr);
+	sync_global_to_guest(vm, test_vtcr);
+	sync_global_to_guest(vm, leaf);
+
+	return &table[s2_index(3, TEST_IPA)];
+}
+
+static bool l1_has_4k_s2(struct kvm_vcpu *vcpu)
+{
+	u64 mmfr0 = get_id_reg(vcpu, SYS_ID_AA64MMFR0_EL1);
+	u64 tgran_2 = FIELD_GET(ID_AA64MMFR0_EL1_TGRAN4_2_MASK, mmfr0);
+	u64 tgran = FIELD_GET(ID_AA64MMFR0_EL1_TGRAN4_MASK, mmfr0);
+
+	if (tgran_2 == ID_AA64MMFR0_EL1_TGRAN4_2_TGRAN4)
+		return tgran != ID_AA64MMFR0_EL1_TGRAN4_NI;
+	return tgran_2 != ID_AA64MMFR0_EL1_TGRAN4_2_NI;
+}
+
+static bool l1_has_tlbirange(struct kvm_vcpu *vcpu)
+{
+	return FIELD_GET(ID_AA64ISAR0_EL1_TLB_MASK,
+			 get_id_reg(vcpu, SYS_ID_AA64ISAR0_EL1)) >= ID_AA64ISAR0_EL1_TLB_RANGE;
+}
+
+/* The userfaultfd side: hold the L2's fault until the host says so. */
+struct uffd_state {
+	int uffd;
+	u64 page_size;
+	void *src;
+	bool armed;
+	sem_t faulted;		/* the shadow fault is blocked on the page */
+	sem_t release;		/* the host says supply the page */
+	sem_t supplied;
+};
+
+static void *uffd_thread(void *arg)
+{
+	struct uffd_state *u = arg;
+
+	for (;;) {
+		struct pollfd pfd = { .fd = u->uffd, .events = POLLIN };
+		struct uffdio_copy copy;
+		struct uffd_msg msg;
+		u64 addr;
+
+		if (poll(&pfd, 1, -1) < 0)
+			continue;
+		if (read(u->uffd, &msg, sizeof(msg)) != sizeof(msg))
+			continue;
+		if (msg.event != UFFD_EVENT_PAGEFAULT)
+			continue;
+
+		addr = msg.arg.pagefault.address & ~(u->page_size - 1);
+
+		if (READ_ONCE(u->armed)) {
+			WRITE_ONCE(u->armed, false);
+			sem_post(&u->faulted);
+			sem_wait(&u->release);
+		}
+
+		copy = (struct uffdio_copy) {
+			.dst = addr,
+			.src = (u64)u->src,
+			.len = u->page_size,
+		};
+		if (ioctl(u->uffd, UFFDIO_COPY, &copy) && errno == EEXIST) {
+			struct uffdio_range range = { addr, u->page_size };
+
+			ioctl(u->uffd, UFFDIO_WAKE, &range);
+		}
+		sem_post(&u->supplied);
+	}
+	return NULL;
+}
+
+/* The vcpu running the L2. */
+struct l2_runner {
+	struct kvm_vcpu *vcpu;
+	bool stop;
+	u64 reused_reads;
+	u64 value;
+	bool failed;
+};
+
+static void kick_handler(int sig)
+{
+}
+
+static void *l2_thread(void *arg)
+{
+	struct l2_runner *r = arg;
+	struct ucall uc;
+
+	while (!READ_ONCE(r->stop)) {
+		if (__vcpu_run(r->vcpu)) {
+			if (errno == EINTR)
+				continue;
+			WRITE_ONCE(r->failed, true);
+			break;
+		}
+
+		switch (get_ucall(r->vcpu, &uc)) {
+		case UCALL_SYNC:
+			WRITE_ONCE(r->value, uc.args[2]);
+			WRITE_ONCE(r->reused_reads, r->reused_reads + 1);
+			break;
+		case UCALL_ABORT:
+			REPORT_GUEST_ASSERT(uc);
+			WRITE_ONCE(r->failed, true);
+			return NULL;
+		default:
+			WRITE_ONCE(r->failed, true);
+			return NULL;
+		}
+	}
+	return NULL;
+}
+
+static u64 now_ms(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
+}
+
+static bool sem_wait_ms(sem_t *sem, u64 ms)
+{
+	u64 end = now_ms() + ms;
+
+	while (sem_trywait(sem)) {
+		if (now_ms() > end)
+			return false;
+		usleep(100);
+	}
+	return true;
+}
+
+#define ROUND_TIMEOUT_MS	60000
+#define ABORTS_AFTER_REUSE	3
+
+FIXTURE(nv_s2_fill_race) {
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpus[2];
+	struct uffd_state u;
+	struct l2_runner runner;
+	pthread_t uffd_tid, l2_tid;
+	u64 *leaf_hva, leaf_desc;
+	u64 *page_hva;
+	u64 *aborts_hva;
+};
+
+FIXTURE_VARIANT(nv_s2_fill_race) {
+	enum l1_tlbi op;
+	int rounds;
+};
+
+FIXTURE_VARIANT_ADD(nv_s2_fill_race, ipas2e1is) {
+	.op = L1_TLBI_IPAS2E1IS,
+	.rounds = 20,
+};
+
+FIXTURE_VARIANT_ADD(nv_s2_fill_race, ripas2e1is) {
+	.op = L1_TLBI_RIPAS2E1IS,
+	.rounds = 20,
+};
+
+/* These unmap the whole of each shadow stage-2, which is slow under emulation. */
+FIXTURE_VARIANT_ADD(nv_s2_fill_race, vmalls12e1is) {
+	.op = L1_TLBI_VMALLS12E1IS,
+	.rounds = 5,
+};
+
+FIXTURE_VARIANT_ADD(nv_s2_fill_race, alle1is) {
+	.op = L1_TLBI_ALLE1IS,
+	.rounds = 5,
+};
+
+FIXTURE_SETUP(nv_s2_fill_race)
+{
+	struct uffdio_register reg;
+	struct uffdio_api api = { .api = UFFD_API };
+	struct kvm_vcpu_init init;
+	struct sigaction sa = { .sa_handler = kick_handler };
+	void *guest_code[2] = { l1_run_l2, l1_unmap_page };
+	struct kvm_vm *vm;
+	u64 page_size;
+	gva_t stack;
+	int i;
+
+	if (!test_supports_el2())
+		SKIP(return, "no nested virtualization (boot with kvm-arm.mode=nested)");
+
+	self->vm = vm_create(2);
+	vm = self->vm;
+	kvm_get_default_vcpu_target(vm, &init);
+	init.features[0] |= BIT(KVM_ARM_VCPU_HAS_EL2);
+	for (i = 0; i < 2; i++)
+		self->vcpus[i] = aarch64_vcpu_add(vm, i, &init, guest_code[i]);
+
+	if (!l1_has_4k_s2(self->vcpus[0]))
+		SKIP(return, "the L1 can't use a 4K stage-2 granule");
+	if (FIELD_GET(ID_AA64MMFR0_EL1_PARANGE_MASK,
+		      get_id_reg(self->vcpus[0], SYS_ID_AA64MMFR0_EL1)) < VTCR_PS_40)
+		SKIP(return, "the L1's PA range is smaller than 40 bits");
+	if (variant->op == L1_TLBI_RIPAS2E1IS && !l1_has_tlbirange(self->vcpus[0]))
+		SKIP(return, "the L1 doesn't have FEAT_TLBIRANGE");
+
+	kvm_arch_vm_finalize_vcpus(vm);
+	vm_init_descriptor_tables(vm);
+	for (i = 0; i < 2; i++)
+		vcpu_init_descriptor_tables(self->vcpus[i]);
+	vm_install_sync_handler(vm, VECTOR_SYNC_LOWER_64, ESR_ELx_EC_HVC64,
+				l1_hvc_handler);
+	vm_install_sync_handler(vm, VECTOR_SYNC_LOWER_64, ESR_ELx_EC_DABT_LOW,
+				l1_dabt_handler);
+
+	stack = vm_alloc(vm, 4 * vm->page_size, KVM_UTIL_MIN_VADDR);
+	l2_stack_top = stack + 4 * vm->page_size;
+	sync_global_to_guest(vm, l2_stack_top);
+
+	tlbi_op = variant->op;
+	sync_global_to_guest(vm, tlbi_op);
+
+	page_size = getpagesize();
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, DATA_GPA, DATA_SLOT,
+				    page_size / vm->page_size, 0);
+	virt_map(vm, TEST_IPA, TEST_IPA, 1);
+	self->page_hva = addr_gpa2hva(vm, DATA_GPA);
+
+	self->leaf_hva = build_l1_stage2(vm);
+	self->leaf_desc = DATA_GPA | S2_PAGE;
+
+	self->aborts_hva = addr_gva2hva(vm, (gva_t)&l2_aborts);
+
+	/* The page is missing until the uffd thread supplies it. */
+	self->u.page_size = page_size;
+	self->u.uffd = syscall(__NR_userfaultfd, O_CLOEXEC | O_NONBLOCK);
+	if (self->u.uffd < 0)
+		SKIP(return, "no userfaultfd: %s", strerror(errno));
+	TEST_ASSERT(!ioctl(self->u.uffd, UFFDIO_API, &api), "UFFDIO_API");
+	reg = (struct uffdio_register) {
+		.range = { (u64)self->page_hva, page_size },
+		.mode = UFFDIO_REGISTER_MODE_MISSING,
+	};
+	TEST_ASSERT(!ioctl(self->u.uffd, UFFDIO_REGISTER, &reg), "UFFDIO_REGISTER");
+	TEST_ASSERT(!madvise(self->page_hva, page_size, MADV_DONTNEED), "MADV_DONTNEED");
+
+	self->u.src = aligned_alloc(page_size, page_size);
+	for (i = 0; i < page_size / 8; i++)
+		((u64 *)self->u.src)[i] = OLD_TAG;
+	sem_init(&self->u.faulted, 0, 0);
+	sem_init(&self->u.release, 0, 0);
+	sem_init(&self->u.supplied, 0, 0);
+	pthread_create(&self->uffd_tid, NULL, uffd_thread, &self->u);
+
+	sigaction(SIGUSR1, &sa, NULL);
+}
+
+FIXTURE_TEARDOWN(nv_s2_fill_race)
+{
+	/* The L2's vcpu may still be in KVM_RUN: let the process exit free the VM. */
+}
+
+TEST_F_TIMEOUT(nv_s2_fill_race, tlbi_beats_shadow_fault, 1800)
+{
+	struct ucall uc;
+	int round, stale = 0;
+
+	/* vcpu 1 waits for the first round. */
+	vcpu_run(self->vcpus[1]);
+	ASSERT_EQ(get_ucall(self->vcpus[1], &uc), UCALL_SYNC);
+
+	self->runner.vcpu = self->vcpus[0];
+	pthread_create(&self->l2_tid, NULL, l2_thread, &self->runner);
+
+	for (round = 0; round < variant->rounds; round++) {
+		u64 reused_before = READ_ONCE(self->runner.reused_reads);
+		u64 aborts, end;
+
+		/* Make the page missing again and let the L1's stage-2 map it. */
+		WRITE_ONCE(self->u.armed, true);
+		ASSERT_EQ(madvise(self->page_hva, self->u.page_size, MADV_DONTNEED), 0);
+		WRITE_ONCE(*self->leaf_hva, self->leaf_desc);
+
+		/* The L2's shadow fault has walked the L1's stage-2 and is blocked. */
+		if (!sem_wait_ms(&self->u.faulted, ROUND_TIMEOUT_MS)) {
+			TH_LOG("round %d: the L2 never faulted on the page", round);
+			ASSERT_TRUE(false);
+		}
+
+		/* The L1 removes the page and issues the TLBI. */
+		vcpu_run(self->vcpus[1]);
+		ASSERT_EQ(get_ucall(self->vcpus[1], &uc), UCALL_SYNC);
+		ASSERT_EQ(READ_ONCE(*self->leaf_hva), 0);
+
+		/* Finish the shadow fault, then reuse the page. */
+		sem_post(&self->u.release);
+		ASSERT_TRUE(sem_wait_ms(&self->u.supplied, ROUND_TIMEOUT_MS));
+		aborts = READ_ONCE(*self->aborts_hva);
+		WRITE_ONCE(*self->page_hva, REUSED_TAG);
+
+		/* The L2 must keep taking stage-2 aborts and never read the new data. */
+		end = now_ms() + ROUND_TIMEOUT_MS;
+		while (READ_ONCE(self->runner.reused_reads) == reused_before &&
+		       READ_ONCE(*self->aborts_hva) < aborts + ABORTS_AFTER_REUSE &&
+		       !READ_ONCE(self->runner.failed) && now_ms() < end)
+			usleep(100);
+
+		ASSERT_FALSE(READ_ONCE(self->runner.failed));
+		if (READ_ONCE(self->runner.reused_reads) != reused_before) {
+			stale++;
+			TH_LOG("round %d: after the TLBI the L2 read 0x%lx from the reused page",
+			       round, READ_ONCE(self->runner.value));
+		} else if (READ_ONCE(*self->aborts_hva) < aborts + ABORTS_AFTER_REUSE) {
+			TH_LOG("round %d: the L2 neither read the page nor faulted", round);
+			ASSERT_TRUE(false);
+		}
+	}
+
+	TH_LOG("%d rounds, the L2 kept a stale mapping in %d", variant->rounds, stale);
+	EXPECT_EQ(stale, 0);
+
+	WRITE_ONCE(self->runner.stop, true);
+	pthread_kill(self->l2_tid, SIGUSR1);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

