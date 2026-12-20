Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775661;
	b=w16GhjR4ttVG2vRblUWxji8iJgr7UZ07jkIQpRD5nVysQoot3iEE1zz7Muol3ivgAtqu
	 gkTQexhyJJO830vnIB0UmKowLNA90bVgNWp5ZVasgEVTY7CgO5Cx+1y2QvpZeLkTvRX6L
	 4xnuSjuw8A1E+XByeuUxU0E0gE9Z/NT9gZFZXEujnuhFBU1QDLbAyWTSI6FNTd8XGIzVY
	 dicqQeEyi6IeYrdKKgnqCt96noodD4JCBaBtDf9OO0Clwe39peHFg6G3dE4BIPAGGzEcY
	 CWrpKQkwbeblm/pTEVRYkqNzPMAkY83HaTWo0+SuBw9JVQBXsg7KShveP1AwpFjqRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775661;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yEaAvb0KQ3d6aiJTwA3pexQg0S/ZUUXewgRo/xO6JDQ=;
	b=P+3ya/oh44Y/yVRIOnsb0FS9bH68TpUiMlZSs6DJQGO0nH7plXh6B9BjsgOYIa0g3Kj0
	 3jCw9vTLqK6kdiUq+EbxBxXBfVYwMpLt6ZNzRqqHNPYgiVb/1+XRkgbWGSq55ncqxak+y
	 J5GIW6a7jJlwJ6AunoTPqPKcD8kS4KWwO/Yxx9K7b1+sZc2bqJmroEPGmyE612neaQIO+
	 Z9l774n9GPriKlKcgoDsPenJ9d+7V8uAS78LOqy7l9Pcazo6O078B4PT5lSINyaESdr2j
	 gkPmgTVT2u1S4bC+6cJ+BxIQNLvPJdmEMismkd7nWbs47aE3iHggEUBwjZB8Z9hmXGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BP1ye2KA;
	arc=none smtp.remote-ip=91.218.175.226
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3571260A2610
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3571260A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BP1ye2KA
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=I8jZ7lF6I35MvcU7716wXGEuyJHNvy4P5BHDgxxflCI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775657; v=1; x=1798380457;
 b=BP1ye2KANClkQIVA1qiYsqDBWw4ciGCuhTXta/0zYGO70Gl9CiAt8RT6MsQXYjGRoEP3rQtW
 RnctS/03kJSwApyNl4cdA4OLQ65BFHNDgpCp/P0mnNEPnvsiUMEvnzfZ23my6oWWYhR3sPe6FyB
 UoQ0QQ0dMrsUVW93NZz7hCis=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b1e672bd53dd7f69;
	Sun, 20 Dec 2026 14:07:37 +0000
X-Mizu-Trace-ID: b1e672bd53dd7f69
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Anup Patel <anup@brainfault.org>
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
Date: Sun, 20 Dec 2026 15:07:24 +0100
Message-ID: <20261220140727.1258131-7-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for the SBI SSE (Supervisor Software Events) extension.

This commit adds the event state machine and the ecalls to register,
unregister, enable, disable, inject and complete events, to read and
write event attributes, and to mask or unmask a hart.

Add support for local and global event using two different locks. The
vcpu lock is taken when modifying local events and the vm wide mutex is
taken for global events. If both are needed, they are always locked
starting with the VM one and then the per vCPU one.

Pending events are delivered on the target vCPU through
KVM_REQ_SSE_EVENT_INJECT which will be processed before re-entering virt
mode. Since a vCPU is now runnable if an SSE event is pending,
kvm_arch_vcpu_runnable() has been modified to account for that (ie SSE
inject request is pending).

Similarly to OpenSBI implementation, upon deinit, if global events were
assigned to the core being deinit, then they are moved to another live
core or are "detached" if it was the last core online.

This support can be tested using the kvm-unit-tests SSE testsuite or
a virtualized kernel can be run and the SSE test module can be executed
as well.

Signed-off-by: Clément Léger <clement.leger@linux.dev>
---
 arch/riscv/include/asm/csr.h              |    3 +-
 arch/riscv/include/asm/kvm_host.h         |    8 +
 arch/riscv/include/asm/kvm_vcpu_sbi.h     |    3 +
 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h |   66 ++
 arch/riscv/include/uapi/asm/kvm.h         |    1 +
 arch/riscv/kvm/Makefile                   |    1 +
 arch/riscv/kvm/vcpu.c                     |    8 +-
 arch/riscv/kvm/vcpu_sbi.c                 |   12 +
 arch/riscv/kvm/vcpu_sbi_sse.c             | 1289 +++++++++++++++++++++
 9 files changed, 1388 insertions(+), 3 deletions(-)
 create mode 100644 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h
 create mode 100644 arch/riscv/kvm/vcpu_sbi_sse.c

diff --git a/arch/riscv/include/asm/csr.h b/arch/riscv/include/asm/csr.h
index 621f84d1898f..aab2c220c195 100644
--- a/arch/riscv/include/asm/csr.h
+++ b/arch/riscv/include/asm/csr.h
@@ -17,9 +17,10 @@
 #define SR_SPP		_AC(0x00000100, UL) /* Previously Supervisor */
 #define SR_MPP		_AC(0x00001800, UL) /* Previously Machine */
 #define SR_SUM		_AC(0x00040000, UL) /* Supervisor User Memory Access */
+#define SR_SDT		_AC(0x01000000, UL) /* Supervisor Double Trap */
 
 /* zicfilp landing pad status bit */
-#define SR_SPELP	_AC(0x00800000, UL)
+#define SR_SPELP	_AC(0x00800000, UL) /* Supervisor Previous Expected Landing Pad */
 #define SR_MPELP	_AC(0x020000000000, UL)
 #ifdef CONFIG_RISCV_M_MODE
 #define SR_ELP		SR_MPELP
diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index d705b538875d..6d3254716853 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -23,6 +23,7 @@
 #include <asm/kvm_vcpu_insn.h>
 #include <asm/kvm_vcpu_sbi.h>
 #include <asm/kvm_vcpu_sbi_fwft.h>
+#include <asm/kvm_vcpu_sbi_sse.h>
 #include <asm/kvm_vcpu_timer.h>
 #include <asm/kvm_vcpu_pmu.h>
 
@@ -45,6 +46,7 @@
 #define KVM_REQ_HFENCE			\
 	KVM_ARCH_REQ_FLAGS(5, KVM_REQUEST_WAIT | KVM_REQUEST_NO_WAKEUP)
 #define KVM_REQ_STEAL_UPDATE		KVM_ARCH_REQ(6)
+#define KVM_REQ_SSE_EVENT_INJECT	KVM_ARCH_REQ(7)
 
 #define __KVM_HAVE_ARCH_FLUSH_REMOTE_TLBS_RANGE
 #define __KVM_HAVE_MSI
@@ -96,6 +98,9 @@ struct kvm_arch {
 	/* AIA Guest/VM context */
 	struct kvm_aia aia;
 
+	/* SSE Global event context */
+	struct kvm_sbi_sse sse;
+
 	/* KVM_CAP_RISCV_MP_STATE_RESET */
 	bool mp_state_reset;
 };
@@ -266,6 +271,9 @@ struct kvm_vcpu_arch {
 	/* Firmware feature SBI extension context */
 	struct kvm_sbi_fwft fwft_context;
 
+	/* SBI SSE context */
+	struct kvm_sbi_sse_context sbi_sse_context;
+
 	/* 'static' configurations which are set only once */
 	struct kvm_vcpu_config cfg;
 
diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index 408a634f75f6..4213f0fff924 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -148,4 +148,7 @@ extern const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_vendor;
 #ifdef CONFIG_RISCV_PMU_SBI
 extern const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_pmu;
 #endif
+#ifdef CONFIG_RISCV_SBI_SSE
+extern const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_sse;
+#endif
 #endif /* __RISCV_KVM_VCPU_SBI_H__ */
diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h b/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h
new file mode 100644
index 000000000000..9b11d538fa9c
--- /dev/null
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi_sse.h
@@ -0,0 +1,66 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __KVM_VCPU_RISCV_SBI_SSE_H
+#define __KVM_VCPU_RISCV_SBI_SSE_H
+
+#include <linux/types.h>
+#include <linux/mutex.h>
+#include <asm/sbi.h>
+
+struct kvm;
+struct kvm_vcpu;
+struct kvm_vcpu_sbi_return;
+
+struct kvm_sbi_sse_events {
+	struct kvm_sbi_sse_event *events;
+	unsigned int count;
+};
+
+struct kvm_sbi_sse {
+	struct kvm_sbi_sse_events events;
+	/* Serializes global (VM-wide) event state shared between vCPUs */
+	struct mutex lock;
+	/* Global events are initialized by the first vcpu that runs */
+	bool init;
+};
+
+/* SSE data structure per vcpu */
+struct kvm_sbi_sse_context {
+	/* Local events are per-vcpu */
+	struct kvm_sbi_sse_events local;
+	struct list_head enabled_event_list;
+	/* Serializes enabled_event_list and local event state */
+	struct mutex lock;
+	/* Global events are shared between all vcpus */
+	struct kvm_sbi_sse_events *global;
+	bool masked;
+};
+
+struct kvm_sbi_sse_event_ops {
+	bool (*is_supported)(void *priv, struct kvm_vcpu *vcpu);
+};
+
+#define vcpu_to_sbi_sse(vcpu) (&(vcpu)->arch.sbi_sse_context)
+
+#if IS_ENABLED(CONFIG_RISCV_SBI_SSE)
+
+int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id);
+void kvm_sbi_sse_process_pending_events(struct kvm_vcpu *vcpu);
+int kvm_sbi_sse_add_event(u32 event_id, struct kvm_sbi_sse_event_ops *ops, void *priv);
+
+#else
+
+static inline int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	return SBI_ERR_NOT_SUPPORTED;
+}
+
+static inline void kvm_sbi_sse_process_pending_events(struct kvm_vcpu *vcpu) {}
+
+static inline int kvm_sbi_sse_add_event(u32 event_id, struct kvm_sbi_sse_event_ops *ops, void *priv)
+{
+	return 0;
+}
+
+#endif /* IS_ENABLED(CONFIG_RISCV_SBI_SSE) */
+#endif /* __KVM_VCPU_RISCV_SBI_SSE_H */
diff --git a/arch/riscv/include/uapi/asm/kvm.h b/arch/riscv/include/uapi/asm/kvm.h
index 39b0f3f1d486..5d539d3bcb18 100644
--- a/arch/riscv/include/uapi/asm/kvm.h
+++ b/arch/riscv/include/uapi/asm/kvm.h
@@ -232,6 +232,7 @@ enum KVM_RISCV_SBI_EXT_ID {
 	KVM_RISCV_SBI_EXT_SUSP,
 	KVM_RISCV_SBI_EXT_FWFT,
 	KVM_RISCV_SBI_EXT_MPXY,
+	KVM_RISCV_SBI_EXT_SSE,
 	KVM_RISCV_SBI_EXT_MAX,
 };
 
diff --git a/arch/riscv/kvm/Makefile b/arch/riscv/kvm/Makefile
index 296c2ba05089..f02bab683340 100644
--- a/arch/riscv/kvm/Makefile
+++ b/arch/riscv/kvm/Makefile
@@ -34,6 +34,7 @@ kvm-y += vcpu_sbi_fwft.o
 kvm-y += vcpu_sbi_hsm.o
 kvm-$(CONFIG_RISCV_PMU_SBI) += vcpu_sbi_pmu.o
 kvm-y += vcpu_sbi_replace.o
+kvm-$(CONFIG_RISCV_SBI_SSE) += vcpu_sbi_sse.o
 kvm-y += vcpu_sbi_sta.o
 kvm-y += vcpu_sbi_system.o
 kvm-$(CONFIG_RISCV_SBI_V01) += vcpu_sbi_v01.o
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index fc51adf5105e..fa364724dba5 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -233,8 +233,9 @@ int kvm_cpu_has_pending_timer(struct kvm_vcpu *vcpu)
 
 int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
 {
-	return (kvm_riscv_vcpu_has_interrupts(vcpu, -1ULL) &&
-		!kvm_riscv_vcpu_stopped(vcpu) && !vcpu->arch.pause);
+	return ((kvm_riscv_vcpu_has_interrupts(vcpu, -1ULL) ||
+		 kvm_test_request(KVM_REQ_SSE_EVENT_INJECT, vcpu)) &&
+		kvm_riscv_vcpu_running(vcpu));
 }
 
 bool kvm_arch_vcpu_in_kernel(struct kvm_vcpu *vcpu)
@@ -747,6 +748,9 @@ static int kvm_riscv_check_vcpu_requests(struct kvm_vcpu *vcpu)
 		if (kvm_check_request(KVM_REQ_STEAL_UPDATE, vcpu))
 			kvm_riscv_vcpu_record_steal_time(vcpu);
 
+		if (kvm_check_request(KVM_REQ_SSE_EVENT_INJECT, vcpu))
+			kvm_sbi_sse_process_pending_events(vcpu);
+
 		if (kvm_dirty_ring_check_request(vcpu))
 			return 0;
 	}
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index f66eac404087..4b6e64fc8dc6 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -28,6 +28,14 @@ static const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_pmu = {
 };
 #endif
 
+#ifndef CONFIG_RISCV_SBI_SSE
+static const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_sse = {
+	.extid_start = -1UL,
+	.extid_end = -1UL,
+	.handler = NULL,
+};
+#endif
+
 struct kvm_riscv_sbi_extension_entry {
 	enum KVM_RISCV_SBI_EXT_ID ext_idx;
 	const struct kvm_vcpu_sbi_extension *ext_ptr;
@@ -86,6 +94,10 @@ static const struct kvm_riscv_sbi_extension_entry sbi_ext[] = {
 		.ext_idx = KVM_RISCV_SBI_EXT_MPXY,
 		.ext_ptr = &vcpu_sbi_ext_mpxy,
 	},
+	{
+		.ext_idx = KVM_RISCV_SBI_EXT_SSE,
+		.ext_ptr = &vcpu_sbi_ext_sse,
+	},
 	{
 		.ext_idx = KVM_RISCV_SBI_EXT_EXPERIMENTAL,
 		.ext_ptr = &vcpu_sbi_ext_experimental,
diff --git a/arch/riscv/kvm/vcpu_sbi_sse.c b/arch/riscv/kvm/vcpu_sbi_sse.c
new file mode 100644
index 000000000000..d654c1031d3f
--- /dev/null
+++ b/arch/riscv/kvm/vcpu_sbi_sse.c
@@ -0,0 +1,1289 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/errno.h>
+#include <linux/err.h>
+#include <linux/kvm_host.h>
+#include <asm/csr.h>
+#include <asm/sbi.h>
+#include <asm/kvm_nacl.h>
+#include <asm/kvm_vcpu_sbi.h>
+#include <asm/kvm_vcpu_sbi_sse.h>
+
+#define EVENT_IS_GLOBAL(__event_id)	(((__event_id) & SBI_SSE_EVENT_GLOBAL) ? 1 : 0)
+#define SBI_SSE_ATTR_STATUS_PENDING_BIT	BIT(SBI_SSE_ATTR_STATUS_PENDING_OFFSET)
+
+static bool sse_event_is_global(struct kvm_sbi_sse_event *event);
+
+struct sbi_sse_entry_state {
+	unsigned long pc;
+	unsigned long arg;
+};
+
+struct sbi_sse_interrupted_state {
+	unsigned long sepc;
+	unsigned long flags;
+	unsigned long a6;
+	unsigned long a7;
+};
+
+struct kvm_sbi_sse_event {
+	struct kvm_sbi_sse_event_desc *desc;
+	unsigned long state;
+	unsigned long pending;
+	unsigned long prio;
+	unsigned long config;
+	unsigned long hartid;
+	bool supported;
+	struct sbi_sse_entry_state entry;
+	struct sbi_sse_interrupted_state interrupted;
+	struct list_head node;
+};
+
+/*
+ * Per-vCPU lock serializing the vCPU enabled_event_list and the state of
+ * its local events. Hot paths (e.g. PMU overflow events delivered as local
+ * SSE events) only take this lock.
+ */
+DEFINE_GUARD(sse_ctx, struct kvm_sbi_sse_context *,
+	     mutex_lock(&_T->lock),
+	     mutex_unlock(&_T->lock))
+
+/*
+ * VM-wide lock serializing the state of global events, which are shared
+ * between all vCPUs and can migrate from one vCPU enabled list to another.
+ * Lock ordering when both locks are taken: VM sse lock -> per-vCPU lock.
+ */
+DEFINE_GUARD(sse_events, struct kvm_sbi_sse *,
+	     mutex_lock(&_T->lock),
+	     mutex_unlock(&_T->lock))
+
+static struct mutex *sse_event_lock(struct kvm_vcpu *vcpu,
+				    struct kvm_sbi_sse_event *event)
+{
+	if (sse_event_is_global(event))
+		return &vcpu->kvm->arch.sse.lock;
+
+	return &vcpu_to_sbi_sse(vcpu)->lock;
+}
+
+struct kvm_sbi_sse_event_desc {
+	struct list_head node;
+	u32 event_id;
+	struct kvm_sbi_sse_event_ops *ops;
+	void *priv;
+};
+
+enum event_desc_type {
+	EVENT_DESC_LOCAL,
+	EVENT_DESC_GLOBAL,
+	EVENT_DESC_COUNT,
+};
+
+static DEFINE_MUTEX(event_descs_lock);
+
+struct sse_event_desc_list {
+	int count;
+	struct list_head list;
+};
+
+static struct sse_event_desc_list event_descs[EVENT_DESC_COUNT] = {
+	{
+		.count = 0,
+		.list = LIST_HEAD_INIT(event_descs[0].list)
+	},
+	{
+		.count = 0,
+		.list = LIST_HEAD_INIT(event_descs[1].list)
+	},
+};
+
+/*
+ * This array is used to distinguish between standard event and platform
+ * events in order to return SBI_ERR_NOT_SUPPORTED for them.
+ */
+static const u32 standard_events[] = {
+	SBI_SSE_EVENT_LOCAL_HIGH_PRIO_RAS,
+	SBI_SSE_EVENT_LOCAL_DOUBLE_TRAP,
+	SBI_SSE_EVENT_GLOBAL_HIGH_PRIO_RAS,
+	SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW,
+	SBI_SSE_EVENT_LOCAL_LOW_PRIO_RAS,
+	SBI_SSE_EVENT_GLOBAL_LOW_PRIO_RAS,
+	SBI_SSE_EVENT_LOCAL_SOFTWARE_INJECTED,
+	SBI_SSE_EVENT_GLOBAL_SOFTWARE_INJECTED,
+};
+
+static bool sse_is_standard_event(u32 event_id)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(standard_events); i++) {
+		if (event_id == standard_events[i])
+			return true;
+	}
+
+	return false;
+}
+
+static u32 sse_event_id(struct kvm_sbi_sse_event *event)
+{
+	return event->desc->event_id;
+}
+
+static bool sse_event_is_global(struct kvm_sbi_sse_event *event)
+{
+	return EVENT_IS_GLOBAL(sse_event_id(event));
+}
+
+/* Must be called with the target vCPU lock held */
+static void kvm_sbi_sse_event_insert_ordered(struct kvm_vcpu *vcpu,
+					     struct kvm_sbi_sse_event *event)
+{
+	struct kvm_sbi_sse_event *tmp;
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+
+	/* 0 is the highest priority */
+	list_for_each_entry(tmp, &ctx->enabled_event_list, node) {
+		if (event->prio < tmp->prio)
+			break;
+		if (event->prio == tmp->prio &&
+		    sse_event_id(event) < sse_event_id(tmp))
+			break;
+	}
+	list_add_tail(&event->node, &tmp->node);
+}
+
+static struct kvm_sbi_sse_event *
+kvm_sbi_sse_event_get(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	int i;
+	struct kvm_sbi_sse_events *events;
+	struct kvm_sbi_sse_event *event;
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+
+	if (EVENT_IS_GLOBAL(event_id))
+		events = ctx->global;
+	else
+		events = &ctx->local;
+
+	for (i = 0; i < events->count; i++) {
+		event = &events->events[i];
+		if (sse_event_id(event) != event_id)
+			continue;
+
+		if (!event->supported)
+			return ERR_PTR(SBI_ERR_NOT_SUPPORTED);
+
+		return event;
+	}
+
+	if (sse_is_standard_event(event_id))
+		return ERR_PTR(SBI_ERR_NOT_SUPPORTED);
+
+	return ERR_PTR(SBI_ERR_INVALID_PARAM);
+}
+
+static int kvm_sbi_sse_event_register(struct kvm_sbi_sse_event *event,
+				      unsigned long handler_entry_pc,
+				      unsigned long handler_entry_arg)
+{
+	if (event->state != SBI_SSE_STATE_UNUSED)
+		return SBI_ERR_INVALID_STATE;
+
+	if (handler_entry_pc & 0x1)
+		return SBI_ERR_INVALID_PARAM;
+
+	event->state = SBI_SSE_STATE_REGISTERED;
+	event->entry.arg = handler_entry_arg;
+	event->entry.pc = handler_entry_pc;
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_register(struct kvm_vcpu *vcpu, u32 event_id,
+				unsigned long handler_entry_pc,
+				unsigned long handler_entry_arg)
+{
+	struct kvm_sbi_sse_event *event;
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+
+	scoped_guard(mutex, sse_event_lock(vcpu, event)) {
+		return kvm_sbi_sse_event_register(event, handler_entry_pc,
+						handler_entry_arg);
+	}
+}
+
+static void kvm_sbi_sse_event_reset(struct kvm_sbi_sse_event *event)
+{
+	WRITE_ONCE(event->state, SBI_SSE_STATE_UNUSED);
+	WRITE_ONCE(event->pending, 0);
+
+	event->prio = 0;
+	event->config = 0;
+	event->entry.pc = 0;
+	event->entry.arg = 0;
+	event->interrupted.sepc = 0;
+	event->interrupted.flags = 0;
+	event->interrupted.a6 = 0;
+	event->interrupted.a7 = 0;
+}
+
+static int kvm_sbi_sse_event_unregister(struct kvm_vcpu *vcpu,
+					struct kvm_sbi_sse_event *event)
+{
+	if (event->state != SBI_SSE_STATE_REGISTERED)
+		return SBI_ERR_INVALID_STATE;
+
+	kvm_sbi_sse_event_reset(event);
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_unregister(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	struct kvm_sbi_sse_event *event;
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+
+	scoped_guard(mutex, sse_event_lock(vcpu, event)) {
+		return kvm_sbi_sse_event_unregister(vcpu, event);
+	}
+}
+
+/* Request SSE event injection on @vcpu and kick it to process the request */
+static void sse_event_request_inject(struct kvm_vcpu *vcpu)
+{
+	kvm_make_request(KVM_REQ_SSE_EVENT_INJECT, vcpu);
+	kvm_vcpu_kick(vcpu);
+}
+
+/* Must be called with the target vCPU lock held (and the VM lock for global events) */
+static int kvm_sbi_sse_event_enable(struct kvm_vcpu *target_vcpu,
+				    struct kvm_sbi_sse_event *event)
+{
+	if (event->state != SBI_SSE_STATE_REGISTERED)
+		return SBI_ERR_INVALID_STATE;
+
+	event->state = SBI_SSE_STATE_ENABLED;
+	kvm_sbi_sse_event_insert_ordered(target_vcpu, event);
+
+	if (event->pending)
+		sse_event_request_inject(target_vcpu);
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_enable(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+	struct kvm_vcpu *target_vcpu = vcpu;
+	struct kvm_sbi_sse_event *event;
+	int ret;
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+
+	if (sse_event_is_global(event)) {
+		scoped_guard(sse_events, &vcpu->kvm->arch.sse) {
+			target_vcpu = kvm_get_vcpu_by_id(vcpu->kvm, event->hartid);
+			if (!target_vcpu) {
+				target_vcpu = vcpu;
+				event->hartid = vcpu->vcpu_id;
+			}
+			scoped_guard(sse_ctx, vcpu_to_sbi_sse(target_vcpu)) {
+				ret = kvm_sbi_sse_event_enable(target_vcpu, event);
+			}
+		}
+	} else {
+		scoped_guard(sse_ctx, ctx) {
+			ret = kvm_sbi_sse_event_enable(vcpu, event);
+		}
+	}
+
+	return ret;
+}
+
+static int kvm_sbi_sse_event_disable(struct kvm_sbi_sse_event *event)
+{
+	if (event->state != SBI_SSE_STATE_ENABLED)
+		return SBI_ERR_INVALID_STATE;
+
+	list_del(&event->node);
+	event->state = SBI_SSE_STATE_REGISTERED;
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_disable(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+	struct kvm_vcpu *target_vcpu = vcpu;
+	struct kvm_sbi_sse_event *event;
+	int ret;
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+
+	if (sse_event_is_global(event)) {
+		scoped_guard(sse_events, &vcpu->kvm->arch.sse) {
+			target_vcpu = kvm_get_vcpu_by_id(vcpu->kvm, event->hartid);
+			if (!target_vcpu)
+				target_vcpu = vcpu;
+			scoped_guard(sse_ctx, vcpu_to_sbi_sse(target_vcpu)) {
+				ret = kvm_sbi_sse_event_disable(event);
+			}
+		}
+	} else {
+		scoped_guard(sse_ctx, ctx) {
+			ret = kvm_sbi_sse_event_disable(event);
+		}
+	}
+
+	return ret;
+}
+
+static void kvm_sbi_sse_event_resume(struct kvm_vcpu *vcpu,
+				     struct kvm_sbi_sse_event *event)
+{
+	struct kvm_cpu_context *cp = &vcpu->arch.guest_context;
+	struct kvm_vcpu_csr *csr = &vcpu->arch.guest_csr;
+	unsigned long vsstatus = ncsr_read(CSR_VSSTATUS);
+
+	cp->sstatus &= ~SR_SPP;
+	if (vsstatus & SR_SPP)
+		cp->sstatus |= SR_SPP;
+
+	if (riscv_isa_extension_available(vcpu->arch.isa, ZICFILP)) {
+		cp->sstatus &= ~SR_SPELP;
+		if (vsstatus & SR_SPELP)
+			cp->sstatus |= SR_SPELP;
+	}
+
+	vsstatus &= ~SR_SIE;
+	if (vsstatus & SR_SPIE)
+		vsstatus |= SR_SIE;
+
+#define check_resume_flag(_flag) \
+	do { \
+		vsstatus &= ~SR_##_flag; \
+		if (event->interrupted.flags & \
+		    SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_##_flag) \
+			vsstatus |= SR_##_flag; \
+	} while (0)
+
+	check_resume_flag(SPIE);
+	check_resume_flag(SPP);
+	check_resume_flag(SPELP);
+	check_resume_flag(SDT);
+
+	csr->vsstatus = vsstatus;
+	ncsr_write(CSR_VSSTATUS, vsstatus);
+
+	cp->sepc = ncsr_read(CSR_VSEPC);
+	csr->vsepc = event->interrupted.sepc;
+	ncsr_write(CSR_VSEPC, event->interrupted.sepc);
+
+	cp->a7 = event->interrupted.a7;
+	cp->a6 = event->interrupted.a6;
+}
+
+static int kvm_sbi_sse_event_complete(struct kvm_vcpu *vcpu,
+				      struct kvm_sbi_sse_event *event,
+				      struct kvm_vcpu_sbi_return *retdata)
+{
+	if (event->state != SBI_SSE_STATE_RUNNING)
+		return SBI_ERR_INVALID_STATE;
+
+	if (event->hartid != vcpu->vcpu_id)
+		return SBI_ERR_INVALID_PARAM;
+
+	event->state = SBI_SSE_STATE_ENABLED;
+	if (event->config == SBI_SSE_ATTR_CONFIG_ONESHOT)
+		kvm_sbi_sse_event_disable(event);
+
+	kvm_sbi_sse_event_resume(vcpu, event);
+	retdata->skip_regs_update = true;
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_complete(struct kvm_vcpu *vcpu,
+				struct kvm_vcpu_sbi_return *retdata)
+{
+	int ret = SBI_SUCCESS;
+	struct kvm_sbi_sse_event *event = NULL;
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+
+	scoped_guard(sse_events, &vcpu->kvm->arch.sse) {
+		scoped_guard(sse_ctx, ctx) {
+			list_for_each_entry(event, &ctx->enabled_event_list, node) {
+				if (event->state == SBI_SSE_STATE_RUNNING) {
+					ret = kvm_sbi_sse_event_complete(vcpu, event, retdata);
+					break;
+				}
+			}
+		}
+	}
+
+	kvm_make_request(KVM_REQ_SSE_EVENT_INJECT, vcpu);
+
+	return ret;
+}
+
+static unsigned long kvm_sbi_sse_interrupted_flags(unsigned long vsstatus)
+{
+	unsigned long flags = 0;
+
+#define check_save_flag(_flag) \
+	do { \
+		if (vsstatus & SR_##_flag) \
+			flags |= SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_##_flag; \
+	} while (0)
+
+	check_save_flag(SPIE);
+	check_save_flag(SPP);
+	check_save_flag(SPELP);
+	check_save_flag(SDT);
+
+	return flags;
+}
+
+static void kvm_sbi_sse_inject(struct kvm_vcpu *vcpu,
+			       struct kvm_sbi_sse_event *event)
+{
+	struct kvm_cpu_context *cp = &vcpu->arch.guest_context;
+	struct kvm_vcpu_csr *csr = &vcpu->arch.guest_csr;
+	unsigned long vsstatus = ncsr_read(CSR_VSSTATUS);
+
+	WRITE_ONCE(event->pending, 0);
+	WRITE_ONCE(event->state, SBI_SSE_STATE_RUNNING);
+
+	event->interrupted.a6 = cp->a6;
+	event->interrupted.a7 = cp->a7;
+	event->interrupted.flags = kvm_sbi_sse_interrupted_flags(vsstatus);
+	event->interrupted.sepc = ncsr_read(CSR_VSEPC);
+	vsstatus &= ~(SR_SPP | SR_SPIE);
+	if (cp->sstatus & SR_SPP)
+		vsstatus |= SR_SPP;
+	if (vsstatus & SR_SIE)
+		vsstatus |= SR_SPIE;
+
+	vsstatus &= ~SR_SIE;
+
+	if (riscv_isa_extension_available(vcpu->arch.isa, ZICFILP)) {
+		vsstatus &= ~SR_SPELP;
+		vsstatus |= cp->sstatus & SR_SPELP;
+		cp->sstatus &= ~SR_SPELP;
+	}
+
+	csr->vsstatus = vsstatus;
+	csr->vsepc = cp->sepc;
+	ncsr_write(CSR_VSSTATUS, vsstatus);
+	ncsr_write(CSR_VSEPC, cp->sepc);
+
+	/* Setup entry context */
+	cp->a6 = vcpu->vcpu_id;
+	cp->a7 = event->entry.arg;
+	cp->sepc = event->entry.pc;
+
+	/* Return to VS-mode */
+	cp->sstatus |= SR_SPP;
+}
+
+static bool kvm_sbi_sse_hart_id_valid(struct kvm *kvm,
+				      unsigned long hart_id)
+{
+	struct kvm_vcpu *vcpu;
+
+	if (hart_id >= KVM_MAX_VCPU_IDS)
+		return false;
+
+	vcpu = kvm_get_vcpu_by_id(kvm, hart_id);
+	if (!vcpu)
+		return false;
+
+	return !kvm_riscv_vcpu_stopped(vcpu);
+}
+
+static void kvm_sbi_sse_event_set_pending(struct kvm_vcpu *vcpu,
+					  struct kvm_sbi_sse_event *event)
+{
+	event->pending = 1;
+	sse_event_request_inject(vcpu);
+}
+
+static int kvm_sbi_sse_inject_event_to_hart(struct kvm_vcpu *vcpu,
+					    u32 event_id,
+					    unsigned long hartid,
+					    struct kvm_vcpu_sbi_return *retdata)
+{
+	struct kvm_sbi_sse_context *ctx;
+	struct kvm_sbi_sse_event *event;
+
+	/* Request to inject a local event on another CPU */
+	if (!EVENT_IS_GLOBAL(event_id) && hartid != vcpu->vcpu_id)
+		vcpu = kvm_get_vcpu_by_id(vcpu->kvm, hartid);
+
+	ctx = vcpu_to_sbi_sse(vcpu);
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+
+	if (sse_event_is_global(event)) {
+		/* In case of global event, provided hart_id is ignored */
+		scoped_guard(sse_events, &vcpu->kvm->arch.sse) {
+			if (event->state == SBI_SSE_STATE_UNUSED)
+				return SBI_ERR_INVALID_STATE;
+
+			hartid = event->hartid;
+			vcpu = kvm_get_vcpu_by_id(vcpu->kvm, hartid);
+			if (!vcpu)
+				return SBI_ERR_FAILURE;
+
+			kvm_sbi_sse_event_set_pending(vcpu, event);
+		}
+	} else {
+		scoped_guard(sse_ctx, ctx) {
+			if (event->state == SBI_SSE_STATE_UNUSED)
+				return SBI_ERR_INVALID_STATE;
+
+			kvm_sbi_sse_event_set_pending(vcpu, event);
+		}
+	}
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_inject_from_ecall(struct kvm_vcpu *vcpu, u32 event_id,
+					 unsigned long hart_id,
+					 struct kvm_vcpu_sbi_return *retdata)
+{
+	if (!EVENT_IS_GLOBAL(event_id) &&
+	    !kvm_sbi_sse_hart_id_valid(vcpu->kvm, hart_id))
+		return SBI_ERR_INVALID_PARAM;
+
+	return kvm_sbi_sse_inject_event_to_hart(vcpu, event_id, hart_id, retdata);
+}
+
+int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id)
+{
+	int ret;
+	/* We don't really care about return value here */
+	struct kvm_vcpu_sbi_return out;
+
+	ret = kvm_sbi_sse_inject_event_to_hart(vcpu, event_id, vcpu->vcpu_id, &out);
+
+	return sbi_err_map_linux_errno(ret);
+}
+
+static int sbi_sse_event_access_attr_buf(struct kvm_vcpu *vcpu, gpa_t ga,
+					 size_t size, bool read, u8 *attrs)
+{
+	unsigned long hva;
+	bool writable;
+	int ret;
+
+	hva = kvm_vcpu_gfn_to_hva_prot(vcpu, ga >> PAGE_SHIFT, &writable);
+	if (kvm_is_error_hva(hva))
+		return SBI_ERR_INVALID_ADDRESS;
+
+	if (read) {
+		ret = kvm_vcpu_read_guest(vcpu, ga, attrs, size);
+		if (ret)
+			return SBI_ERR_INVALID_ADDRESS;
+	} else {
+		if (!writable)
+			return SBI_ERR_INVALID_ADDRESS;
+
+		ret = kvm_vcpu_write_guest(vcpu, ga, attrs, size);
+		if (ret)
+			return SBI_ERR_INVALID_ADDRESS;
+	}
+
+	return SBI_SUCCESS;
+}
+
+static int sbi_sse_event_access_attr(struct kvm_vcpu *vcpu,
+				     u32 attr_count, unsigned long phys_lo,
+				     unsigned long phys_hi, bool read,
+				     u8 *attrs)
+{
+	gpa_t ga = phys_lo;
+	size_t size = attr_count * sizeof(unsigned long);
+
+	if (!IS_ENABLED(CONFIG_64BIT))
+		ga |= (gpa_t)phys_hi << 32;
+
+	return sbi_sse_event_access_attr_buf(vcpu, ga, size, read, (u8 *)attrs);
+}
+
+static int sbi_sse_attr_check(u32 base_attr_id, u32 attr_count,
+			      unsigned long phys_lo)
+{
+	const unsigned int align = __riscv_xlen >> 3;
+	u64 end_id = (u64)base_attr_id + (attr_count - 1);
+
+	if (attr_count == 0)
+		return SBI_ERR_INVALID_PARAM;
+
+	if (end_id >= SBI_SSE_ATTR_MAX)
+		return SBI_ERR_BAD_RANGE;
+
+	if (!IS_ALIGNED(phys_lo, align))
+		return SBI_ERR_INVALID_ADDRESS;
+
+	return 0;
+}
+
+static int sbi_sse_read_attrs(struct kvm_vcpu *vcpu,
+			      struct kvm_sbi_sse_event *event, u32 base_attr_id,
+			      u32 attr_count, unsigned long phys_lo,
+			      unsigned long phys_hi)
+{
+	u32 attr, attr_id;
+	unsigned long attrs_buf[SBI_SSE_ATTR_MAX] = {0};
+
+	for (attr = 0; attr < attr_count; attr++) {
+		attr_id = base_attr_id + attr;
+		switch (attr_id) {
+		case SBI_SSE_ATTR_STATUS:
+			attrs_buf[attr] = event->state |
+					  (event->pending << SBI_SSE_ATTR_STATUS_PENDING_OFFSET) |
+					  BIT(SBI_SSE_ATTR_STATUS_INJECT_OFFSET);
+			break;
+		case SBI_SSE_ATTR_PRIO:
+			attrs_buf[attr] = event->prio;
+			break;
+		case SBI_SSE_ATTR_CONFIG:
+			attrs_buf[attr] = event->config;
+			break;
+		case SBI_SSE_ATTR_PREFERRED_HART:
+			attrs_buf[attr] = event->hartid;
+			break;
+		case SBI_SSE_ATTR_ENTRY_PC:
+			attrs_buf[attr] = event->entry.pc;
+			break;
+		case SBI_SSE_ATTR_ENTRY_ARG:
+			attrs_buf[attr] = event->entry.arg;
+			break;
+		case SBI_SSE_ATTR_INTERRUPTED_SEPC:
+			attrs_buf[attr] = event->interrupted.sepc;
+			break;
+		case SBI_SSE_ATTR_INTERRUPTED_FLAGS:
+			attrs_buf[attr] = event->interrupted.flags;
+			break;
+		case SBI_SSE_ATTR_INTERRUPTED_A6:
+			attrs_buf[attr] = event->interrupted.a6;
+			break;
+		case SBI_SSE_ATTR_INTERRUPTED_A7:
+			attrs_buf[attr] = event->interrupted.a7;
+			break;
+		}
+	}
+
+	return sbi_sse_event_access_attr(vcpu, attr_count, phys_lo, phys_hi,
+					 false, (u8 *)attrs_buf);
+}
+
+static int kvm_sbi_sse_read_attrs(struct kvm_vcpu *vcpu, u32 event_id,
+				  u32 base_attr_id, u32 attr_count,
+				  unsigned long phys_lo, unsigned long phys_hi)
+{
+	int ret;
+	struct kvm_sbi_sse_event *event;
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+
+	scoped_guard(mutex, sse_event_lock(vcpu, event)) {
+		ret = sbi_sse_attr_check(base_attr_id, attr_count, phys_lo);
+		if (ret)
+			return ret;
+
+		return sbi_sse_read_attrs(vcpu, event, base_attr_id, attr_count,
+					  phys_lo, phys_hi);
+	}
+}
+
+static int sbi_sse_attr_write_check(struct kvm_vcpu *vcpu,
+				    struct kvm_sbi_sse_event *event,
+				    u32 attr, unsigned long val)
+{
+	switch (attr) {
+	case SBI_SSE_ATTR_CONFIG:
+		if (event->state >= SBI_SSE_STATE_ENABLED)
+			return SBI_ERR_INVALID_STATE;
+
+		if (val & ~SBI_SSE_ATTR_CONFIG_ONESHOT)
+			return SBI_ERR_INVALID_PARAM;
+
+		return SBI_SUCCESS;
+	case SBI_SSE_ATTR_PRIO:
+		if (event->state >= SBI_SSE_STATE_ENABLED)
+			return SBI_ERR_INVALID_STATE;
+
+#if __riscv_xlen > 32
+		if (val != (u32)val)
+			return SBI_ERR_INVALID_PARAM;
+#endif
+		return SBI_SUCCESS;
+	case SBI_SSE_ATTR_PREFERRED_HART:
+		if (event->state >= SBI_SSE_STATE_ENABLED)
+			return SBI_ERR_INVALID_STATE;
+
+		if (!sse_event_is_global(event))
+			return SBI_ERR_DENIED;
+
+		if (!kvm_sbi_sse_hart_id_valid(vcpu->kvm, val))
+			return SBI_ERR_INVALID_PARAM;
+
+		return SBI_SUCCESS;
+	case SBI_SSE_ATTR_INTERRUPTED_FLAGS:
+		if (val & ~(SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPP |
+			    SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPIE |
+			    SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPELP |
+			    SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SDT))
+			return SBI_ERR_INVALID_PARAM;
+		fallthrough;
+	case SBI_SSE_ATTR_INTERRUPTED_SEPC:
+	case SBI_SSE_ATTR_INTERRUPTED_A6:
+	case SBI_SSE_ATTR_INTERRUPTED_A7:
+		if (event->state != SBI_SSE_STATE_RUNNING)
+			return SBI_ERR_INVALID_STATE;
+
+		if (vcpu->vcpu_id != event->hartid)
+			return SBI_ERR_INVALID_PARAM;
+
+		return SBI_SUCCESS;
+	default:
+		return SBI_ERR_DENIED;
+	}
+
+	return SBI_SUCCESS;
+}
+
+static int sbi_sse_attr_write(struct kvm_vcpu *vcpu,
+			      struct kvm_sbi_sse_event *event,
+			      u32 attr, unsigned long val)
+{
+	switch (attr) {
+	case SBI_SSE_ATTR_PRIO:
+		event->prio = (u32)val;
+		break;
+	case SBI_SSE_ATTR_CONFIG:
+		event->config = val;
+		break;
+	case SBI_SSE_ATTR_PREFERRED_HART:
+		event->hartid = val;
+		break;
+	case SBI_SSE_ATTR_INTERRUPTED_SEPC:
+		event->interrupted.sepc = val;
+		break;
+	case SBI_SSE_ATTR_INTERRUPTED_FLAGS:
+		event->interrupted.flags = val;
+		break;
+	case SBI_SSE_ATTR_INTERRUPTED_A6:
+		event->interrupted.a6 = val;
+		break;
+	case SBI_SSE_ATTR_INTERRUPTED_A7:
+		event->interrupted.a7 = val;
+		break;
+	}
+
+	return SBI_SUCCESS;
+}
+
+static int sbi_sse_write_attrs(struct kvm_vcpu *vcpu,
+			       struct kvm_sbi_sse_event *event,
+			       u32 base_attr_id, u32 attr_count,
+			       unsigned long phys_lo, unsigned long phys_hi)
+{
+	unsigned long attrs_buf[SBI_SSE_ATTR_MAX] = {0};
+	int ret;
+	u32 i;
+
+	ret = sbi_sse_event_access_attr(vcpu, attr_count, phys_lo, phys_hi,
+					true, (u8 *)attrs_buf);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < attr_count; i++) {
+		ret = sbi_sse_attr_write_check(vcpu, event, base_attr_id + i, attrs_buf[i]);
+		if (ret)
+			return ret;
+	}
+
+	for (i = 0; i < attr_count; i++) {
+		ret = sbi_sse_attr_write(vcpu, event, base_attr_id + i, attrs_buf[i]);
+		if (ret)
+			return ret;
+	}
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_write_attrs(struct kvm_vcpu *vcpu, u32 event_id,
+				   u32 base_attr_id, u32 attr_count,
+				   unsigned long phys_lo,
+				   unsigned long phys_hi)
+{
+	struct kvm_sbi_sse_event *event;
+	int ret;
+
+	event = kvm_sbi_sse_event_get(vcpu, event_id);
+	if (IS_ERR(event))
+		return PTR_ERR(event);
+
+	scoped_guard(mutex, sse_event_lock(vcpu, event)) {
+		ret = sbi_sse_attr_check(base_attr_id, attr_count, phys_lo);
+		if (ret)
+			return ret;
+
+		return sbi_sse_write_attrs(vcpu, event, base_attr_id, attr_count,
+					  phys_lo, phys_hi);
+	}
+}
+
+static bool kvm_sbi_sse_event_is_ready(struct kvm_sbi_sse_event *event)
+{
+	return event->pending && event->state == SBI_SSE_STATE_ENABLED;
+}
+
+static bool kvm_sbi_sse_event_check_inject(struct kvm_vcpu *vcpu,
+					   struct kvm_sbi_sse_event *event)
+{
+	/*
+	 * List of event is ordered by priority, stop at first running
+	 * event since all other events after this one are of lower
+	 * priority. This means an event of higher priority is already
+	 * running.
+	 */
+	if (event->state == SBI_SSE_STATE_RUNNING)
+		return true;
+
+	if (kvm_sbi_sse_event_is_ready(event)) {
+		kvm_sbi_sse_inject(vcpu, event);
+		return true;
+	}
+
+	return false;
+}
+
+static int kvm_sbi_sse_hart_unmask(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+
+	if (!ctx->masked)
+		return SBI_ERR_ALREADY_STARTED;
+
+	ctx->masked = false;
+	kvm_make_request(KVM_REQ_SSE_EVENT_INJECT, vcpu);
+
+	return SBI_SUCCESS;
+}
+
+static int kvm_sbi_sse_hart_mask(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+
+	if (ctx->masked)
+		return SBI_ERR_ALREADY_STOPPED;
+
+	ctx->masked = true;
+
+	return SBI_SUCCESS;
+}
+
+void kvm_sbi_sse_process_pending_events(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+	struct kvm_sbi_sse_event *event;
+
+	if (ctx->masked)
+		return;
+
+	scoped_guard(sse_events, &vcpu->kvm->arch.sse) {
+		scoped_guard(sse_ctx, ctx) {
+			list_for_each_entry(event, &ctx->enabled_event_list, node) {
+				if (kvm_sbi_sse_event_check_inject(vcpu, event))
+					return;
+			}
+		}
+	}
+}
+
+static int kvm_sbi_ext_sse_handler(struct kvm_vcpu *vcpu, struct kvm_run *run,
+				   struct kvm_vcpu_sbi_return *retdata)
+{
+	struct kvm_cpu_context *cp = &vcpu->arch.guest_context;
+	unsigned long funcid = cp->a6;
+	int ret = 0;
+
+	switch (funcid) {
+	case SBI_SSE_EVENT_ATTR_READ:
+		ret = kvm_sbi_sse_read_attrs(vcpu, cp->a0, cp->a1, cp->a2,
+					     cp->a3, cp->a4);
+		break;
+	case SBI_SSE_EVENT_ATTR_WRITE:
+		ret = kvm_sbi_sse_write_attrs(vcpu, cp->a0, cp->a1, cp->a2,
+					      cp->a3, cp->a4);
+		break;
+	case SBI_SSE_EVENT_REGISTER:
+		ret = kvm_sbi_sse_register(vcpu, cp->a0, cp->a1, cp->a2);
+		break;
+	case SBI_SSE_EVENT_UNREGISTER:
+		ret = kvm_sbi_sse_unregister(vcpu, cp->a0);
+		break;
+	case SBI_SSE_EVENT_ENABLE:
+		ret = kvm_sbi_sse_enable(vcpu, cp->a0);
+		break;
+	case SBI_SSE_EVENT_DISABLE:
+		ret = kvm_sbi_sse_disable(vcpu, cp->a0);
+		break;
+	case SBI_SSE_EVENT_COMPLETE:
+		ret = kvm_sbi_sse_complete(vcpu, retdata);
+		break;
+	case SBI_SSE_HART_UNMASK:
+		ret = kvm_sbi_sse_hart_unmask(vcpu);
+		break;
+	case SBI_SSE_HART_MASK:
+		ret = kvm_sbi_sse_hart_mask(vcpu);
+		break;
+	case SBI_SSE_EVENT_INJECT:
+		ret = kvm_sbi_sse_inject_from_ecall(vcpu, cp->a0, cp->a1, retdata);
+		break;
+	default:
+		ret = SBI_ERR_NOT_SUPPORTED;
+	}
+
+	retdata->err_val = ret;
+
+	return 0;
+}
+
+/*
+ * Must be called with the VM sse lock and the lock of the vcpu being
+ * deinitialized held.
+ */
+static void sse_global_event_detach(struct kvm_vcpu *target,
+				    struct kvm_sbi_sse_event *event,
+				    struct list_head *detached)
+{
+	if (target)
+		event->hartid = target->vcpu_id;
+
+	if (event->state < SBI_SSE_STATE_ENABLED)
+		return;
+
+	if (event->state == SBI_SSE_STATE_RUNNING || !target) {
+		/* A running handler cannot migrate to another vcpu */
+		list_del_init(&event->node);
+		kvm_sbi_sse_event_reset(event);
+		return;
+	}
+
+	list_move_tail(&event->node, detached);
+}
+
+/* Must be called with the VM sse lock held */
+static void sse_global_event_move(struct kvm_vcpu *target,
+				  struct list_head *detached)
+{
+	struct kvm_sbi_sse_event *event, *tmp;
+
+	scoped_guard(sse_ctx, vcpu_to_sbi_sse(target)) {
+		list_for_each_entry_safe(event, tmp, detached, node) {
+			list_del_init(&event->node);
+			kvm_sbi_sse_event_insert_ordered(target, event);
+
+			if (event->pending)
+				sse_event_request_inject(target);
+		}
+	}
+}
+
+/*
+ * Redirect global events assigned to @vcpu to the first available vcpu
+ * so that they don't dangle once @vcpu is freed. @vcpu may still be
+ * visible in the VM vcpu array here: kvm_destroy_vcpus() erases it only
+ * after kvm_vcpu_destroy() returns. The VM lock is held throughout and
+ * the two vcpu locks are taken sequentially, never nested.
+ */
+static void kvm_sbi_sse_redirect_global_events(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+	struct kvm_sbi_sse *global = &vcpu->kvm->arch.sse;
+	struct kvm_sbi_sse_event *event;
+	struct kvm_vcpu *target = NULL, *iter;
+	LIST_HEAD(detached);
+	unsigned long i;
+	unsigned int j;
+
+	scoped_guard(sse_events, global) {
+		if (!global->init)
+			return;
+
+		/* First available vcpu, skipping this one */
+		kvm_for_each_vcpu(i, iter, vcpu->kvm) {
+			if (iter == vcpu)
+				continue;
+			target = iter;
+			break;
+		}
+
+		scoped_guard(sse_ctx, ctx) {
+			for (j = 0; j < global->events.count; j++) {
+				event = &global->events.events[j];
+
+				if (event->hartid != vcpu->vcpu_id)
+					continue;
+
+				sse_global_event_detach(target, event, &detached);
+			}
+		}
+
+		if (target)
+			sse_global_event_move(target, &detached);
+	}
+}
+
+static void kvm_sbi_sse_deinit(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+
+	kvm_sbi_sse_redirect_global_events(vcpu);
+	kfree(ctx->local.events);
+}
+
+int kvm_sbi_sse_add_event(u32 event_id, struct kvm_sbi_sse_event_ops *ops, void *priv)
+{
+	struct sse_event_desc_list *descs = &event_descs[EVENT_IS_GLOBAL(event_id)];
+	struct kvm_sbi_sse_event_desc *desc;
+
+	scoped_guard(mutex, &event_descs_lock) {
+		list_for_each_entry(desc, &descs->list, node) {
+			if (desc->event_id == event_id)
+				return -EEXIST;
+		}
+
+		desc = kzalloc(sizeof(*desc), GFP_KERNEL);
+		if (!desc)
+			return -ENOMEM;
+
+		descs->count++;
+
+		desc->event_id = event_id;
+		desc->ops = ops;
+		desc->priv = priv;
+		list_add(&desc->node, &descs->list);
+	}
+
+	return 0;
+}
+
+static void kvm_sbi_sse_events_exit(void)
+{
+	struct kvm_sbi_sse_event_desc *desc, *tmp;
+	struct sse_event_desc_list *descs;
+	int i = 0;
+
+	scoped_guard(mutex, &event_descs_lock) {
+		for (i = 0; i < EVENT_DESC_COUNT; i++) {
+			descs = &event_descs[i];
+			list_for_each_entry_safe(desc, tmp, &descs->list, node) {
+				list_del(&desc->node);
+				kfree(desc);
+			}
+			descs->count = 0;
+		}
+	}
+}
+
+static int kvm_sbi_sse_events_init(void)
+{
+	int ret;
+	u32 default_events[] = {SBI_SSE_EVENT_LOCAL_SOFTWARE_INJECTED,
+				SBI_SSE_EVENT_GLOBAL_SOFTWARE_INJECTED};
+
+	for (int i = 0; i < ARRAY_SIZE(default_events); i++) {
+		ret = kvm_sbi_sse_add_event(default_events[i], NULL, NULL);
+		if (ret) {
+			kvm_sbi_sse_events_exit();
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int kvm_sbi_events_alloc(struct kvm_sbi_sse_events *event, unsigned int count)
+{
+	event->events = kcalloc(count, sizeof(struct kvm_sbi_sse_event), GFP_KERNEL);
+	if (!event->events)
+		return -ENOMEM;
+
+	event->count = count;
+
+	return 0;
+}
+
+static void kvm_sbi_sse_destroy_vm(struct kvm *kvm)
+{
+	struct kvm_sbi_sse *global = &kvm->arch.sse;
+
+	kfree(global->events.events);
+	global->init = false;
+}
+
+static int kvm_sbi_sse_init_vm(struct kvm *kvm)
+{
+	struct sse_event_desc_list *descs = &event_descs[EVENT_DESC_GLOBAL];
+	struct kvm_sbi_sse *global = &kvm->arch.sse;
+
+	mutex_init(&global->lock);
+
+	scoped_guard(mutex, &event_descs_lock) {
+		return kvm_sbi_events_alloc(&global->events, descs->count);
+	}
+}
+
+static void kvm_sbi_sse_init_events(struct kvm_vcpu *vcpu, struct kvm_sbi_sse_event *events,
+				    enum event_desc_type event_type)
+{
+	struct sse_event_desc_list *descs = &event_descs[event_type];
+	struct kvm_sbi_sse_event_desc *desc;
+	struct kvm_sbi_sse_event *event;
+	int i = 0;
+
+	list_for_each_entry(desc, &descs->list, node) {
+		event = &events[i];
+		event->desc = desc;
+		event->hartid = vcpu->vcpu_id;
+		event->supported = true;
+		i++;
+	}
+}
+
+static void kvm_sbi_sse_check_event_supported(struct kvm_vcpu *vcpu,
+					      struct kvm_sbi_sse_event *event)
+{
+	if (event->desc->ops && event->desc->ops->is_supported)
+		event->supported = event->desc->ops->is_supported(event->desc->priv,
+								  vcpu);
+}
+
+static void kvm_sbi_sse_check_is_supported(struct kvm_vcpu *vcpu,
+					   struct kvm_sbi_sse_events *events)
+{
+	int i;
+
+	for (i = 0; i < events->count; i++)
+		kvm_sbi_sse_check_event_supported(vcpu, &events->events[i]);
+}
+
+static void kvm_sbi_sse_post_init(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse *global = &vcpu->kvm->arch.sse;
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+
+	scoped_guard(sse_ctx, ctx) {
+		kvm_sbi_sse_check_is_supported(vcpu, &ctx->local);
+	}
+
+	scoped_guard(sse_events, global) {
+		if (!global->init) {
+			scoped_guard(mutex, &event_descs_lock) {
+				kvm_sbi_sse_init_events(vcpu, global->events.events,
+							EVENT_DESC_GLOBAL);
+			}
+			kvm_sbi_sse_check_is_supported(vcpu, &global->events);
+			global->init = true;
+		}
+	}
+}
+
+static int kvm_sbi_sse_init(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse *global = &vcpu->kvm->arch.sse;
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+	int ret;
+
+	INIT_LIST_HEAD(&ctx->enabled_event_list);
+	ctx->global = &global->events;
+	ctx->masked = true;
+	mutex_init(&ctx->lock);
+
+	scoped_guard(mutex, &event_descs_lock) {
+		ret = kvm_sbi_events_alloc(&ctx->local, event_descs[EVENT_DESC_LOCAL].count);
+		if (ret)
+			return ret;
+
+		kvm_sbi_sse_init_events(vcpu, ctx->local.events, EVENT_DESC_LOCAL);
+	}
+
+	return 0;
+}
+
+static void kvm_sbi_sse_reset(struct kvm_vcpu *vcpu)
+{
+	struct kvm_sbi_sse_context *ctx = vcpu_to_sbi_sse(vcpu);
+	struct kvm_sbi_sse *global = &vcpu->kvm->arch.sse;
+	struct kvm_sbi_sse_event *event, *tmp;
+	LIST_HEAD(detached_list);
+	unsigned int i;
+
+	scoped_guard(sse_events, global) {
+		scoped_guard(sse_ctx, ctx) {
+			/* Restore the defaults established by kvm_sbi_sse_init() */
+			ctx->masked = true;
+			kvm_clear_request(KVM_REQ_SSE_EVENT_INJECT, vcpu);
+
+			/* Detach all enabled events from this vcpu list */
+			list_for_each_entry_safe(event, tmp, &ctx->enabled_event_list, node)
+				list_move_tail(&event->node, &detached_list);
+
+			list_for_each_entry_safe(event, tmp, &detached_list, node) {
+				list_del(&event->node);
+				kvm_sbi_sse_event_reset(event);
+			}
+
+			for (i = 0; i < ctx->local.count; i++) {
+				event = &ctx->local.events[i];
+				kvm_sbi_sse_event_reset(event);
+			}
+
+			if (global->init) {
+				for (i = 0; i < ctx->global->count; i++) {
+					event = &ctx->global->events[i];
+
+					if (event->hartid != vcpu->vcpu_id)
+						continue;
+
+					kvm_sbi_sse_event_reset(event);
+				}
+			}
+		}
+	}
+}
+
+const struct kvm_vcpu_sbi_extension vcpu_sbi_ext_sse = {
+	.extid_start = SBI_EXT_SSE,
+	.extid_end = SBI_EXT_SSE,
+	.handler = kvm_sbi_ext_sse_handler,
+	.init = kvm_sbi_sse_init,
+	.deinit = kvm_sbi_sse_deinit,
+	.reset = kvm_sbi_sse_reset,
+	.vcpu_post_init = kvm_sbi_sse_post_init,
+	.global_init = kvm_sbi_sse_events_init,
+	.global_exit = kvm_sbi_sse_events_exit,
+	.init_vm = kvm_sbi_sse_init_vm,
+	.destroy_vm = kvm_sbi_sse_destroy_vm,
+};
-- 
2.55.0

