Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514004;
	b=uNclMF8FBb87h42vnCAc1zRI5UT8WKs6D8md68aMYbR/gg+yOBwYPetrNTeIcK8sl2xC
	 lNW/HEP3L/N4HsC6Yr7eXS+xgGCA3ZDXSBv0Ii7v8vRhySbjGZsd4FetXT+e8Vra47Zpt
	 X4BDcl5Sp5ihVZtmxp5w8sTi3xYgof40QKCC3U8Dj4WQnHUn2POtnGpx3dIP8Yfzscy6z
	 eNC3Aadx9FL8jgLbsJUtEPPOlZRoLnTfvenkfDnfQ9WM2b/Gag+j7DDXN1vSsGHFdxKcG
	 MLGTJkiwMYsBG7Q14u3esJOJmo9cVqVDteNVQnHAhx+/ihKHgsg7B51LUKnQfrNbPMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514004;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=gljQr/nIvFAlBJtv0DBlA2T/0Y180x5H/W2fs9lblQU=;
	b=GBtKSDI5Orjz9PlEPlgWwzofdPd1a5JQ3UKCi7aFqS5LXNUGJPL/E+ojmQ20AygYee1y
	 t5dXg4Gesjv5B69xwBjb1tEtHX8WUJHfWwfKeCPtCUNPGIKKUCzSmNLsQ6Gug767F8Cob
	 ASfbJkXJFEP7D/xm7ggJzcgCsiKJV8VTHHa6XemGCEKZy0K+rWlO5bNfdT1hJSeBELl6D
	 1yt7tWEQcC4yit78Hk+BbrqIMdrlUzp2sY+pdF5LXNLbxY4ObVmoCzryXqhMndkFgb8dD
	 kGMAvqnVh5BENll/1hvzCBj7Kfn7lGCFkzl3SCkfakF2WJ0lv/enmdbS1Nb8kw2uDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="EOhuwm/l";
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2212F606A31D;
	Thu, 17 Dec 2026 13:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2212F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=EOhuwm/l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797514004; x=1829050004;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=gljQr/nIvFAlBJtv0DBlA2T/0Y180x5H/W2fs9lblQU=;
  b=EOhuwm/ln8gTSHihUhtlbPvK2PSCeiqkE4SioSvieo/S7ggBRIu/zTj3
   kf4HyC6jI7NTjBpGExNQAUO6VhZ28jzlCl74XH6kYpQSjKaaEO2J1CUKt
   HQ1xOORUColFsbrGeS+1nf0GeDP6EnPJQwIzh98H6WCCdVbNpSVMA6PAQ
   M/ZpKIh/Y9GtreEC+Ssp5W+hW8GLH+LAMbBjy0IE99l2dwcwzAiYYjvBU
   RMFWyuPtyLJlMtVhW9BmrstemjAa+ifV7kkVHfpDdjEmxwf+fGln1Rgsi
   vp8lbmXXtRXM5H/7N8/5Oe1NQ13wI1/STxEJlaEIIp+8sVRhT8RXuT1Vn
   w==;
X-CSE-ConnectionGUID: q/XMV5sZTEeVzEwlaM3Xbg==
X-CSE-MsgGUID: Fa8JkM1PSByqrLJMUXkDiA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37091900"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 13:26:41 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:12872]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id df8821cb-cb4f-46bc-9296-00649d1d0227; Thu, 17 Dec 2026 13:26:41 +0000 (UTC)
X-Farcaster-Flow-ID: df8821cb-cb4f-46bc-9296-00649d1d0227
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 13:26:41 +0000
Received: from dev-dsk-dssauerw-1b-2c5f429c.eu-west-1.amazon.com
 (10.13.238.31) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 17 Dec 2026
 13:26:39 +0000
From: David Sauerwein <dssauerw@amazon.de>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, David Woodhouse
	<dwmw@amazon.co.uk>, <nh-open-source@amazon.com>, Darshit Shah
	<darnshah@amazon.de>, Mina Petrovic <petmin@amazon.de>, David Sauerwein
	<dssauerw@amazon.de>
Subject: [RFC PATCH] KVM: Let userspace lock down KVM_ENABLE_CAP
Date: Thu, 17 Dec 2026 13:26:31 +0000
Message-ID: <20261217132631.62269-1-dssauerw@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Once a VM is set up and running, typically only a few KVM capabilities
need to be toggled on and off. A VMM that sandboxes itself would like to
refuse the rest from that point on, so that a VMM compromised later
cannot grant itself capabilities the VM was never configured with.

A seccomp filter cannot express this. KVM_ENABLE_CAP is one ioctl number
for every capability, and which capability is being enabled sits in
struct kvm_enable_cap behind the ioctl's pointer argument, where a
filter cannot reach. Denying the ioctl outright would also deny the
capabilities a VMM legitimately toggles while the VM runs, such as
KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2.

Add KVM_CAP_LOCK_ENABLE_CAP, which allows user space to lock down the
capabilities that can still be enabled on a VM. User space passes an
allowlist in the form of a bitmap. Once KVM_CAP_LOCK_ENABLE_CAP itself
is disallowed, the VM's capabilities remain locked for its whole
lifetime.

KVM_CAP_LOCK_ENABLE_CAP only locks down KVM_ENABLE_CAP. Capabilities
enabled beforehand stay enabled. Behaviour is unchanged for a VM that
never installs an allowlist.

The allowlist bitmap is KVM_ENABLE_CAP_ALLOWLIST_BITS (512) wide. That
also caps the KVM_CAP_* numbers it can express; the highest capability
today is 253.

Signed-off-by: David Sauerwein <dssauerw@amazon.de>
---
 Documentation/virt/kvm/api.rst                |  29 ++++
 arch/loongarch/kvm/vcpu.c                     |   3 +
 arch/mips/kvm/mips.c                          |   3 +
 arch/powerpc/kvm/powerpc.c                    |   3 +
 arch/s390/kvm/s390/s390.c                     |   3 +
 arch/x86/kvm/x86.c                            |   3 +
 include/linux/kvm_host.h                      |   3 +
 include/uapi/linux/kvm.h                      |   9 ++
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/enable_cap_lockdown_test.c  | 126 ++++++++++++++++++
 virt/kvm/kvm_main.c                           |  48 +++++++
 11 files changed, 231 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/enable_cap_lockdown_test.c

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index e95c9cda085d..d04e3940b70e 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -9181,6 +9181,35 @@ enabled, cmma can't be enabled anymore and pfmfi and the storage key
 interpretation are disabled. If cmma has already been enabled or the
 hpage_2g module parameter is not set to 1, -EINVAL is returned.
 
+7.48 KVM_CAP_LOCK_ENABLE_CAP
+----------------------------
+
+:Architectures: all
+:Parameters: args[0] is the userspace address of the allowlist bitmap
+:Returns: 0 on success; -EINVAL if flags or any of args[1..3] is non-zero;
+          -EFAULT if the bitmap cannot be read; -EPERM if the allowlist in
+          force does not name KVM_CAP_LOCK_ENABLE_CAP.
+
+Lock down KVM_ENABLE_CAP so that only capabilities set in the allowlist
+can still be enabled for this VM. Until this capability is enabled every
+capability is enableable, which is the historical behaviour. Afterwards
+KVM_ENABLE_CAP returns -EPERM for any capability the allowlist does not
+name, both on the VM file descriptor and on a vCPU file descriptor.
+
+The bitmap is KVM_ENABLE_CAP_ALLOWLIST_BITS wide and is read in full, as
+an array of __u64 words indexed by capability number: bit i of word w
+stands for capability 64 * w + i. A clear bit denies that capability, a
+set bit allows it.
+
+KVM_CAP_LOCK_ENABLE_CAP can only be called once unless
+it is part of the allowlist itself. This means KVM_CAP_LOCK_ENABLE_CAP
+can be used to permanently lock down the capabilities of a VM.
+
+KVM_CAP_LOCK_ENABLE_CAP is not serialised against a KVM_ENABLE_CAP
+already in flight on another thread. Userspace that relies on the
+allowlist as a boundary must therefore call KVM_CAP_LOCK_ENABLE_CAP
+before it lets a vCPU run guest code.
+
 8. Other capabilities.
 ======================
 
diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
index 76afd386abd2..5657476ecd22 100644
--- a/arch/loongarch/kvm/vcpu.c
+++ b/arch/loongarch/kvm/vcpu.c
@@ -1276,6 +1276,9 @@ long kvm_arch_vcpu_ioctl(struct file *filp,
 		r = -EFAULT;
 		if (copy_from_user(&cap, argp, sizeof(cap)))
 			break;
+		r = -EPERM;
+		if (!kvm_enable_cap_allowed(vcpu->kvm, cap.cap))
+			break;
 		r = kvm_vcpu_ioctl_enable_cap(vcpu, &cap);
 		break;
 	}
diff --git a/arch/mips/kvm/mips.c b/arch/mips/kvm/mips.c
index 273dd932d119..81b8b6752788 100644
--- a/arch/mips/kvm/mips.c
+++ b/arch/mips/kvm/mips.c
@@ -957,6 +957,9 @@ long kvm_arch_vcpu_ioctl(struct file *filp, unsigned int ioctl,
 		r = -EFAULT;
 		if (copy_from_user(&cap, argp, sizeof(cap)))
 			break;
+		r = -EPERM;
+		if (!kvm_enable_cap_allowed(vcpu->kvm, cap.cap))
+			break;
 		r = kvm_vcpu_ioctl_enable_cap(vcpu, &cap);
 		break;
 	}
diff --git a/arch/powerpc/kvm/powerpc.c b/arch/powerpc/kvm/powerpc.c
index f9f6ebc344a9..a18e37230dd0 100644
--- a/arch/powerpc/kvm/powerpc.c
+++ b/arch/powerpc/kvm/powerpc.c
@@ -2107,6 +2107,9 @@ long kvm_arch_vcpu_ioctl(struct file *filp,
 		r = -EFAULT;
 		if (copy_from_user(&cap, argp, sizeof(cap)))
 			goto out;
+		r = -EPERM;
+		if (!kvm_enable_cap_allowed(vcpu->kvm, cap.cap))
+			goto out;
 		vcpu_load(vcpu);
 		r = kvm_vcpu_ioctl_enable_cap(vcpu, &cap);
 		vcpu_put(vcpu);
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 9900a1a1c148..805d0ddf05a4 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -5635,6 +5635,9 @@ long kvm_arch_vcpu_ioctl(struct file *filp,
 		r = -EFAULT;
 		if (copy_from_user(&cap, argp, sizeof(cap)))
 			break;
+		r = -EPERM;
+		if (!kvm_enable_cap_allowed(vcpu->kvm, cap.cap))
+			break;
 		r = kvm_vcpu_ioctl_enable_cap(vcpu, &cap);
 		break;
 	}
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index d99ba2cb239e..5ea654da599f 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -3753,6 +3753,9 @@ long kvm_arch_vcpu_ioctl(struct file *filp,
 		r = -EFAULT;
 		if (copy_from_user(&cap, argp, sizeof(cap)))
 			goto out;
+		r = -EPERM;
+		if (!kvm_enable_cap_allowed(vcpu->kvm, cap.cap))
+			goto out;
 		r = kvm_vcpu_ioctl_enable_cap(vcpu, &cap);
 		break;
 	}
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fe300a22ab0f..16b81b0bd0bc 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -851,6 +851,7 @@ struct kvm {
 
 	struct list_head devices;
 	u64 manual_dirty_log_protect;
+	DECLARE_BITMAP(enable_cap_allowlist, KVM_ENABLE_CAP_ALLOWLIST_BITS);
 	struct dentry *debugfs_dentry;
 	struct kvm_stat_data **debugfs_stat_data;
 	struct srcu_struct srcu;
@@ -1116,6 +1117,8 @@ static inline bool kvm_memslots_empty(struct kvm_memslots *slots)
 
 bool kvm_are_all_memslots_empty(struct kvm *kvm);
 
+bool kvm_enable_cap_allowed(struct kvm *kvm, u64 cap);
+
 #define kvm_for_each_memslot(memslot, bkt, slots)			      \
 	hash_for_each(slots->id_hash, bkt, memslot, id_node[slots->node_idx]) \
 		if (WARN_ON_ONCE(!memslot->npages)) {			      \
diff --git a/include/uapi/linux/kvm.h b/include/uapi/linux/kvm.h
index 8dff2fc1972e..d1ca81ed3314 100644
--- a/include/uapi/linux/kvm.h
+++ b/include/uapi/linux/kvm.h
@@ -1000,6 +1000,15 @@ struct kvm_enable_cap {
 #define KVM_CAP_PPC_COMPAT_CAPS 250
 #define KVM_CAP_ARM_PMU_V3_STRICT 251
 #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
+#define KVM_CAP_LOCK_ENABLE_CAP 253
+
+/*
+ * See KVM_CAP_LOCK_ENABLE_CAP
+ * This effectively limits the maximum capability number. If increased, we need
+ * to make sure that KVM_CAP_LOCK_ENABLE_CAP accepts both the old and new size
+ * from user space.
+ */
+#define KVM_ENABLE_CAP_ALLOWLIST_BITS 512
 
 struct kvm_irq_routing_irqchip {
 	__u32 irqchip;
diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..8e79e7a1c6f0 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -63,6 +63,7 @@ TEST_PROGS_x86 += x86/nx_huge_pages_test.sh
 # Compiled test targets valid on all architectures with libkvm support
 TEST_GEN_PROGS_COMMON = demand_paging_test
 TEST_GEN_PROGS_COMMON += dirty_log_test
+TEST_GEN_PROGS_COMMON += enable_cap_lockdown_test
 TEST_GEN_PROGS_COMMON += guest_print_test
 TEST_GEN_PROGS_COMMON += irqfd_test
 TEST_GEN_PROGS_COMMON += kvm_binary_stats_test
diff --git a/tools/testing/selftests/kvm/enable_cap_lockdown_test.c b/tools/testing/selftests/kvm/enable_cap_lockdown_test.c
new file mode 100644
index 000000000000..183cd96e4bc4
--- /dev/null
+++ b/tools/testing/selftests/kvm/enable_cap_lockdown_test.c
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Verify that KVM_CAP_LOCK_ENABLE_CAP installs an allowlist of the
+ * capabilities KVM_ENABLE_CAP still accepts, and enforces it afterwards.
+ */
+#include <errno.h>
+#include <sys/mman.h>
+
+#include "kvm_util.h"
+#include "test_util.h"
+
+#define ALLOWLIST_WORDS	(KVM_ENABLE_CAP_ALLOWLIST_BITS / 64)
+
+/* The ioctl helpers return the raw ioctl() result, so errno carries the error. */
+#define ASSERT_FAILS(expr, err)						\
+do {									\
+	int r_ = (expr);						\
+									\
+	TEST_ASSERT(r_ == -1 && errno == (err),				\
+		    "want -1/" #err ", got %d/%d", r_, errno);		\
+} while (0)
+
+static void allow(u64 *allowlist, u32 cap)
+{
+	allowlist[cap / 64] |= 1ULL << (cap % 64);
+}
+
+static int lock_enable_cap(struct kvm_vm *vm, u64 *allowlist)
+{
+	return __vm_enable_cap(vm, KVM_CAP_LOCK_ENABLE_CAP, (u64)allowlist);
+}
+
+/* An empty allowlist denies everything, including a second lockdown. */
+static void test_deny_all(void)
+{
+	u64 allowlist[ALLOWLIST_WORDS] = {};
+	struct kvm_vm *vm = vm_create_barebones();
+
+	TEST_ASSERT_EQ(lock_enable_cap(vm, allowlist), 0);
+	ASSERT_FAILS(__vm_enable_cap(vm, KVM_CAP_HALT_POLL, 1), EPERM);
+	ASSERT_FAILS(lock_enable_cap(vm, allowlist), EPERM);
+
+	kvm_vm_free(vm);
+}
+
+/* An allowlisted capability stays enableable, everything else does not. */
+static void test_allow_one(void)
+{
+	u64 allowlist[ALLOWLIST_WORDS] = {};
+	struct kvm_vm *vm = vm_create_barebones();
+
+	allow(allowlist, KVM_CAP_HALT_POLL);
+
+	TEST_ASSERT_EQ(lock_enable_cap(vm, allowlist), 0);
+	TEST_ASSERT_EQ(__vm_enable_cap(vm, KVM_CAP_HALT_POLL, 1), 0);
+	ASSERT_FAILS(lock_enable_cap(vm, allowlist), EPERM);
+
+	kvm_vm_free(vm);
+}
+
+/* Allowlisting the lock capability keeps the allowlist replaceable. */
+static void test_relock(void)
+{
+	u64 allowlist[ALLOWLIST_WORDS] = {};
+	struct kvm_vm *vm = vm_create_barebones();
+
+	allow(allowlist, KVM_CAP_LOCK_ENABLE_CAP);
+
+	TEST_ASSERT_EQ(lock_enable_cap(vm, allowlist), 0);
+	ASSERT_FAILS(__vm_enable_cap(vm, KVM_CAP_HALT_POLL, 1), EPERM);
+
+	allow(allowlist, KVM_CAP_HALT_POLL);
+
+	TEST_ASSERT_EQ(lock_enable_cap(vm, allowlist), 0);
+	TEST_ASSERT_EQ(__vm_enable_cap(vm, KVM_CAP_HALT_POLL, 1), 0);
+
+	kvm_vm_free(vm);
+}
+
+/* A VM that never locks down behaves as it always has. */
+static void test_unlocked(void)
+{
+	struct kvm_vm *vm = vm_create_barebones();
+
+	TEST_ASSERT_EQ(__vm_enable_cap(vm, KVM_CAP_HALT_POLL, 1), 0);
+
+	kvm_vm_free(vm);
+}
+
+static void test_bad_args(void)
+{
+	u64 allowlist[ALLOWLIST_WORDS] = {};
+	struct kvm_vm *vm = vm_create_barebones();
+	struct kvm_enable_cap cap = {
+		.cap = KVM_CAP_LOCK_ENABLE_CAP,
+		.args = { (u64)allowlist, 1 },
+	};
+	void *faulting;
+
+	ASSERT_FAILS(__vm_ioctl(vm, KVM_ENABLE_CAP, &cap), EINVAL);
+
+	faulting = mmap(NULL, getpagesize(), PROT_NONE,
+			MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	TEST_ASSERT(faulting != MAP_FAILED, "mmap() failed");
+	ASSERT_FAILS(lock_enable_cap(vm, faulting), EFAULT);
+	munmap(faulting, getpagesize());
+
+	/* Neither request may have installed an allowlist. */
+	TEST_ASSERT_EQ(__vm_enable_cap(vm, KVM_CAP_HALT_POLL, 1), 0);
+
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_LOCK_ENABLE_CAP));
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_HALT_POLL));
+
+	test_unlocked();
+	test_deny_all();
+	test_allow_one();
+	test_relock();
+	test_bad_args();
+
+	return 0;
+}
diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index be9f4cc6e2ed..bfd16714b8e0 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1139,6 +1139,8 @@ static struct kvm *kvm_create_vm(unsigned long type, const char *fdname)
 	KVM_MMU_LOCK_INIT(kvm);
 	mmgrab(current->mm);
 	kvm->mm = current->mm;
+	/* Allow all capabilities by default */
+	bitmap_fill(kvm->enable_cap_allowlist, KVM_ENABLE_CAP_ALLOWLIST_BITS);
 	kvm_eventfd_init(kvm);
 	mutex_init(&kvm->lock);
 	mutex_init(&kvm->irq_lock);
@@ -4987,6 +4989,24 @@ static int kvm_ioctl_create_device(struct kvm *kvm,
 	return 0;
 }
 
+/**
+ * kvm_enable_cap_allowed - whether @cap may be enabled on @kvm
+ * @kvm:	the VM
+ * @cap:	the KVM_CAP_* number
+ *
+ * Check if enabling a capability is allowed according to the
+ * enable_cap_allowlist bitmap. This bitmap is modifiable via
+ * KVM_CAP_LOCK_ENABLE_CAP.
+ */
+bool kvm_enable_cap_allowed(struct kvm *kvm, u64 cap)
+{
+	/* Outside the allowlist's range, so outside what the ABI can permit. */
+	if (cap >= KVM_ENABLE_CAP_ALLOWLIST_BITS)
+		return false;
+
+	return test_bit(cap, kvm->enable_cap_allowlist);
+}
+
 static int kvm_vm_ioctl_check_extension_generic(struct kvm *kvm, long arg)
 {
 	switch (arg) {
@@ -5006,6 +5026,7 @@ static int kvm_vm_ioctl_check_extension_generic(struct kvm *kvm, long arg)
 	case KVM_CAP_CHECK_EXTENSION_VM:
 	case KVM_CAP_ENABLE_CAP_VM:
 	case KVM_CAP_HALT_POLL:
+	case KVM_CAP_LOCK_ENABLE_CAP:
 		return 1;
 #ifndef __KVM_NO_MMIO
 	case KVM_CAP_COALESCED_MMIO:
@@ -5216,6 +5237,30 @@ static int kvm_vm_ioctl_enable_cap_generic(struct kvm *kvm,
 
 		return r;
 	}
+	case KVM_CAP_LOCK_ENABLE_CAP: {
+		u64 allowlist[BITS_TO_U64(KVM_ENABLE_CAP_ALLOWLIST_BITS)];
+
+		if (cap->flags || cap->args[1] || cap->args[2] || cap->args[3])
+			return -EINVAL;
+
+		/*
+		 * Copy into a local before taking the lock: a faulting address
+		 * must not leave a half-written allowlist behind.
+		 */
+		if (copy_from_user(allowlist, u64_to_user_ptr(cap->args[0]),
+				   sizeof(allowlist)))
+			return -EFAULT;
+
+		/*
+		 * Serialise against another thread installing an allowlist.
+		 */
+		mutex_lock(&kvm->lock);
+		bitmap_from_arr64(kvm->enable_cap_allowlist, allowlist,
+				  KVM_ENABLE_CAP_ALLOWLIST_BITS);
+		mutex_unlock(&kvm->lock);
+
+		return 0;
+	}
 	default:
 		return kvm_vm_ioctl_enable_cap(kvm, cap);
 	}
@@ -5295,6 +5340,9 @@ static long kvm_vm_ioctl(struct file *filp,
 		r = -EFAULT;
 		if (copy_from_user(&cap, argp, sizeof(cap)))
 			goto out;
+		r = -EPERM;
+		if (!kvm_enable_cap_allowed(kvm, cap.cap))
+			goto out;
 		r = kvm_vm_ioctl_enable_cap_generic(kvm, &cap);
 		break;
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.47.3

