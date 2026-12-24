Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105408;
	b=VG0iI8Z0mooy428K3d895EGdedh4nOs19JwhyENRkg3JrRD+rmoF79l2MZOp7x9Vab8e
	 qQzIDYOVgqkTOWgmfWISu4H4YIYO+jUOZNaR0Hm7LR75AswX1fbZjYe6dYp3f+zbAZ9Mf
	 6Ujaawq1iKrjb49aiSMNogIoMvXwtP/F2FJI362giJOf1XxBFNo18Ss3wtbAgNmAzNYJU
	 pEPJQzywBbHfIhoLKCzMcH4fVQp7FNyNpxqtOcYH6z4Qg+i99+jX+JPWfbtnylovFZBK/
	 sXrjs0wo/7jF68V5nGjcOvbB3Y0zaD7+jlTTYLOVgBRj0V2Z+kK0cOtr8UCJJxjykow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sns1VRXgDXp5l5/7cKOWT3HoZngzEPr8jUK5A3ymZQc=;
	b=W/EoexwH8Qtz/YfieI2hEZvTfwwWBScdd7FrH6v5d+56/37SN5T+IZHs+8rg1UcqeWPL
	 5r6H6M3SgzGC+qjPCvEjyKGCILQ/nr6a39GPJoi/S903N/B6YpXgKYh6o2LMx1ZykmG53
	 AFfhpICH3Qh4RAYk5i2IjjcDAlRAayN6b+bVlFV87LzuhJbDP55TrSzLBH7JEmPKw60Qs
	 nwF5aAYtta5vCPrSh4HkjoRS/j1M43Jo3bFNV6NoFRUJb5LrNujkMxQ7eYYPOkiuUUCJ1
	 iWRyhXvv/8TAdkXgXXirbFYejEdQw0MvQUm5DBYyM6a1nXGAyT9fmDz5oMu3oheWbNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsYiFsTk;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74427606A321
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 09:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74427606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsYiFsTk
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1097219b3a.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 01:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105408; x=1798710208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sns1VRXgDXp5l5/7cKOWT3HoZngzEPr8jUK5A3ymZQc=;
        b=AsYiFsTkYYMMS3bFhVfC4PvHRf5pXUMU14c0fZ1SAZck54YAF4gGEAvyX7i5hOF16w
         LaNb13EaNFXYtcq4vi/F/LFx+5TUj6mNzd2lXlEHbtne0stciJTzZew3OzQ9H8iQzE6i
         M6ThobOjBg9nPTAXOGLeFJlykYoQF3et7UrRNf6bxOyXaJw5s+y7Boz7qK9GctEacj2m
         aiIbSUu1TvQmtQj8vOUISmFTseXlEWSEb+LHbFR47DmPQ0jZ+sqVMNZl3d96eQdmho6s
         jBxH6XiQO4Qe3h7LMVydvg/SlDxHxEuyvkTpbNGCD4NcoME6YCSSwnoXw+dA5dcrD1l+
         qjFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105408; x=1798710208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sns1VRXgDXp5l5/7cKOWT3HoZngzEPr8jUK5A3ymZQc=;
        b=0bE3vdBCQgwyeP46eWLUw62Zrv0VgczhiagUwQV2nYqk5BXZnju8T6y5mBSaCgOcxF
         4aCmNS9ZRsIaEAQKVZ+1sJEG6rHb2fGbYKA7Y3F0GxoaijKeW0Az0sHFne9Ce/NYHzd5
         1ouz4qNVpvaDpmjxgMpeO8Fy0ksR4HzWcTytE+XZxFixOVyKi5YU3g6Qhfmv/8e+0Wiu
         w097PLmHu8KwdXGWJjV05Eea1YO9YS8k48t/aXCyiePsLYRCKpHnXjYg+70MOYiOXpL/
         Z884xPLw5y7sqUlW1RvEgEjXp9xad1SF7H7ZFQkGF9cCpWMyNjNIaoHZuugq/D0oxSfD
         6oww==
X-Forwarded-Encrypted: i=1; AL+hErFfLQEGZ2YM2RMZhgIkpGEantS7luhPgjjBhNT+ljrJu5daaTr/e3Bjbnboev4pp9nKsZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm4odCHK6EprTzinz5F2T7vFJVVCT2MQvmc6QEF/UMPJg6UJCP
	OHG15ootj5FfLXSdrCYd8KLxvbdhiU/WkUXhhlZk0Fdz5W6gwZN3Ksx/
X-Gm-Gg: AZFdTZchXNH/Y4Zl6TCKRdHVGo/fV1gmDyH/ijAKJg6nNXthQSWzYt4WH5/bFKeq+9l
	keFVT67WGhicMiAwi2uzSveGDL20adKvS++tDNinHAF6kjszsC55ErtzHykkMq6CzLm/+2iJ7/P
	ag+/bQPHd4reJEeIvizRV/BI8/N9eH4ntrqQsmRhplt7WhHftYlA7/U32SHOfxl5gYGufnfQg35
	BWvB3bLVoiImVvpyHJrX3vQqJsIFCqh+Y1UDaF3UqGa4nZnleiGMHQx3Mqz9nq06VZVDv9fUPt/
	p3DuBZuIh1BoCPE/5uf2J6KXVmTTXIl8BTA5gUv+1WiM+h0rE6Ou/aC9cOE5J8KTyG/GJ2oSjY0
	yDX0OYUKRHODziyPtgcFUQ5PR7Le1vgDQ+E9PmCTlfG4bjzrq5Fun9RU3NGH4WGW193nUnPJmm5
	rhIxeuHN/7YMezszgufZTxCBUPbM+eHxj/0jChLdpG9hnqve05bwhSLz6EWJ2TAG5zlPbyeIkmD
	OBHHfOobPD87oa10AvzXHJ12RPWVJQdC1/fMQ9sccJ3NW87qBkGfUE7h3TxPEkmY/kR2FTz74Xl
	QCSjJQshzOmMXmUhsLAkHN4valJ88+8MVRgdT2KBuXnrEBFuZIxFEMd69DgcV18GzJHvv8ynbcP
	qqpxAridZ
X-Received: by 2002:a17:90b:33c9:b0:3bb:730b:45bb with SMTP id 98e67ed59e1d1-3bbbb499e85mr7040564a91.39.1798105407629;
        Thu, 24 Dec 2026 01:43:27 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm78859135ad.34.2026.12.24.01.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:43:27 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	palmer@dabbelt.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	pbonzini@redhat.com,
	shuah@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhouquan@iscas.ac.cn,
	"Yuhang.chen" <yhchen312@gmail.com>
Subject: [PATCH v3 1/2] RISC-V: KVM: Add PMU event filter support
Date: Thu, 24 Dec 2026 17:43:10 +0800
Message-Id: <20261224094311.1032167-2-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224094311.1032167-1-yhchen312@gmail.com>
References: <20261224094311.1032167-1-yhchen312@gmail.com>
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

RISC-V KVM currently lacks a VM-scoped PMU event filter. Add
KVM_CAP_PMU_EVENT_FILTER and KVM_SET_PMU_EVENT_FILTER so userspace can
restrict the SBI PMU events a guest may configure.

The v2 event-index-only representation could not distinguish SBI RAW and
RAWv2 events. Store event_idx and event_data together, as suggested by Anup
Patel, and compare the complete event identity using the same RAW and RAWv2
masks as the perf configuration path.

Validate event encodings from userspace and guest SBI requests before
filter matching or perf event creation. Reject event_idx zero, reserved
index bits, invalid RAW/RAWv2 codes or data, invalid HW/CACHE/FW encodings,
and reserved firmware codes. Keep legal implementation-specific and
platform firmware events representable in filters even when this KVM
cannot execute them. Unsupported firmware execution continues to return
SBI_ERR_NOT_SUPPORTED.

The VM filter is replaced under kvm->lock and read under SRCU. ALLOW admits
listed events and DENY rejects listed events. An empty ALLOW list rejects
all events, while an empty DENY list allows all events. The filter applies
to new counter configurations.

Link: https://lore.kernel.org/lkml/CAAhSdy3Zfdv3WzFZPPQqjR6_VPvfAGzirx=sXcy1G76TEdJYfg@mail.gmail.com/

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
---
 Documentation/virt/kvm/api.rst    |  62 ++++++++++++++++-
 arch/riscv/include/asm/kvm_host.h |   3 +
 arch/riscv/include/uapi/asm/kvm.h |  16 +++++
 arch/riscv/kvm/vcpu_pmu.c         |  98 ++++++++++++++++++++++++++
 arch/riscv/kvm/vm.c               | 112 ++++++++++++++++++++++++++++++
 5 files changed, 290 insertions(+), 1 deletion(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index e95c9cda0..a35798f97 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -5221,7 +5221,7 @@ using this ioctl.
 ------------------------------
 
 :Capability: KVM_CAP_PMU_EVENT_FILTER
-:Architectures: x86
+:Architectures: x86, RISC-V
 :Type: vm ioctl
 :Parameters: struct kvm_pmu_event_filter (in)
 :Returns: 0 on success, -1 on error
@@ -5293,9 +5293,11 @@ determining if the guest should have access:
  2. If a match is found, match the guest's unit mask to the mask and match
     values of the included filter events.
     I.e. (unit mask & mask) == match && !exclude.
+
  3. If a match is found, match the guest's unit mask to the mask and match
     values of the excluded filter events.
     I.e. (unit mask & mask) == match && exclude.
+
  4.
    a. If an included match is found and an excluded match is not found, filter
       the event.
@@ -5333,6 +5335,64 @@ Note, the "events" field also applies to fixed counters' hardcoded event_select
 and unit_mask values.  "fixed_counter_bitmap" has higher priority than "events"
 if there is a contradiction between the two.
 
+RISC-V uses the architecture-specific definition below.  It filters events
+requested through the SBI PMU COUNTER_CFG_MATCH call.  ``event_idx`` contains
+the SBI event index and ``event_data`` contains the event-specific data.
+
+::
+
+  struct kvm_pmu_event {
+	__u32 pad;
+	__u32 event_idx;
+	__u64 event_data;
+  };
+
+  struct kvm_pmu_event_filter {
+	__u32 action;
+	__u32 nevents;
+	__u32 pad[2];
+	struct kvm_pmu_event events[];
+  };
+
+``KVM_PMU_EVENT_ACTION_ALLOW`` permits an event only when both fields match
+an entry.  ``KVM_PMU_EVENT_ACTION_DENY`` rejects an event when both fields
+match an entry.  An empty allow list rejects every event.  An empty deny list
+permits every event and can be used to remove a restriction.
+
+For hardware and cache events the event index is matched and event data must
+be zero.  RAW event data uses the SBI RAW 48-bit encoding and RAWv2 data uses
+the SBI RAWv2 56-bit encoding.  Both require an event code of zero.  Reserved
+bits in event indexes and event data are rejected by the ioctl and by the
+guest SBI request path.  For all non-platform firmware events, including
+standard and implementation-specific events, event_data must be zero.
+Platform firmware events use the SBI-defined 62-bit event_data encoding.
+
+Implementation-specific and platform firmware event encodings are valid SBI
+event encodings and may be stored in the filter.  However, the current
+RISC-V KVM firmware counter implementation does not support executing these
+events.  Guest requests for these events return
+``SBI_ERR_NOT_SUPPORTED`` before PMU event-filter matching.
+
+Firmware event codes 0 through 21 are standard events.  Codes 22 through 255
+are reserved and invalid.  Codes 256 through 65534 are legal
+implementation-specific firmware event encodings, although this KVM may
+return ``SBI_ERR_NOT_SUPPORTED`` when a guest tries to execute them.  Code
+65535 is the platform firmware event encoding.  Legal events that the current
+host cannot execute may still be stored in a filter.
+
+The filter applies when a new PMU counter is configured.  It does not revoke
+an already configured counter.  Saving a valid event in a filter does not
+require the host to support that event.  Event execution can still fail when
+the underlying host PMU cannot create the requested perf event.
+
+The ``pad`` member of each ``struct kvm_pmu_event`` and both members of the
+filter's ``pad[2]`` array must be zero.  RISC-V accepts at most 256 events and
+returns ``E2BIG`` for a larger list.  Invalid event encodings return ``EINVAL``
+and an inaccessible userspace argument returns ``EFAULT``.  An ALLOW filter
+with an empty list rejects all events.  A DENY filter with an empty list
+allows all events.  Updating the filter affects newly configured counters and
+does not revoke counters that were already configured.
+
 4.121 KVM_PPC_SVM_OFF
 ---------------------
 
diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index d705b5388..709ae8501 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -98,6 +98,9 @@ struct kvm_arch {
 
 	/* KVM_CAP_RISCV_MP_STATE_RESET */
 	bool mp_state_reset;
+
+	/* KVM_SET_PMU_EVENT_FILTER */
+	struct kvm_pmu_event_filter __rcu *pmu_event_filter;
 };
 
 struct kvm_cpu_trap {
diff --git a/arch/riscv/include/uapi/asm/kvm.h b/arch/riscv/include/uapi/asm/kvm.h
index 39b0f3f1d..6d0448e64 100644
--- a/arch/riscv/include/uapi/asm/kvm.h
+++ b/arch/riscv/include/uapi/asm/kvm.h
@@ -12,6 +12,7 @@
 #ifndef __ASSEMBLER__
 
 #include <linux/types.h>
+#include <linux/stddef.h>
 #include <asm/bitsperlong.h>
 #include <asm/ptrace.h>
 
@@ -413,6 +414,21 @@ struct kvm_riscv_sbi_fwft {
 /* One single KVM irqchip, ie. the AIA */
 #define KVM_NR_IRQCHIPS			1
 
+struct kvm_pmu_event {
+	__u32 pad;
+	__u32 event_idx;
+	__u64 event_data;
+};
+
+struct kvm_pmu_event_filter {
+#define KVM_PMU_EVENT_ACTION_ALLOW	0
+#define KVM_PMU_EVENT_ACTION_DENY	1
+	__u32 action;
+	__u32 nevents;
+	__u32 pad[2];
+	__DECLARE_FLEX_ARRAY(struct kvm_pmu_event, events);
+};
+
 #endif
 
 #endif /* __LINUX_KVM_RISCV_H */
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea7886190..2292c6581 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -80,6 +80,94 @@ static bool kvm_pmu_is_fw_event(unsigned long eidx)
 	return get_event_type(eidx) == SBI_PMU_EVENT_TYPE_FW;
 }
 
+static u64 kvm_riscv_pmu_filter_event_data(unsigned long eidx, u64 data)
+{
+	switch (get_event_type(eidx)) {
+	case SBI_PMU_EVENT_TYPE_RAW:
+		return data & RISCV_PMU_RAW_EVENT_MASK;
+	case SBI_PMU_EVENT_TYPE_RAW_V2:
+		return data & RISCV_PMU_RAW_EVENT_V2_MASK;
+	case SBI_PMU_EVENT_TYPE_FW:
+		if (get_event_code(eidx) == RISCV_PLAT_FW_EVENT)
+			return data & RISCV_PMU_PLAT_FW_EVENT_MASK;
+		return 0;
+	default:
+		return 0;
+	}
+}
+
+static u64 kvm_pmu_get_perf_event_cache_config(u32 sbi_event_code);
+
+static bool kvm_riscv_pmu_event_valid(unsigned long eidx, u64 evtdata)
+{
+	u32 type, code;
+
+	if (eidx & ~SBI_PMU_EVENT_IDX_MASK || !eidx)
+		return false;
+
+	type = get_event_type(eidx);
+	code = get_event_code(eidx);
+	switch (type) {
+	case SBI_PMU_EVENT_TYPE_HW:
+		return code > SBI_PMU_HW_NO_EVENT &&
+		       code < SBI_PMU_HW_GENERAL_MAX && !evtdata;
+	case SBI_PMU_EVENT_TYPE_CACHE:
+		return !evtdata &&
+		       kvm_pmu_get_perf_event_cache_config(code) != U64_MAX;
+	case SBI_PMU_EVENT_TYPE_RAW:
+		return !code && !(evtdata & ~RISCV_PMU_RAW_EVENT_MASK);
+	case SBI_PMU_EVENT_TYPE_RAW_V2:
+		return !code && !(evtdata & ~RISCV_PMU_RAW_EVENT_V2_MASK);
+	case SBI_PMU_EVENT_TYPE_FW:
+		if (code < SBI_PMU_FW_MAX)
+			return !evtdata;
+		if (code < 256)
+			return false;
+		if (code < RISCV_PLAT_FW_EVENT)
+			return !evtdata;
+		if (code == RISCV_PLAT_FW_EVENT)
+			return !(evtdata & ~RISCV_PMU_PLAT_FW_EVENT_MASK);
+		return false;
+	default:
+		return false;
+	}
+}
+
+static bool kvm_riscv_pmu_event_allowed(struct kvm *kvm,
+					unsigned long eidx, u64 evtdata)
+{
+	struct kvm_pmu_event_filter *filter;
+	u32 normalized_idx = eidx;
+	u64 normalized_data = kvm_riscv_pmu_filter_event_data(eidx, evtdata);
+	bool in_list = false;
+	bool allow;
+	unsigned int i;
+	int idx;
+
+	idx = srcu_read_lock(&kvm->srcu);
+	filter = srcu_dereference(kvm->arch.pmu_event_filter, &kvm->srcu);
+	if (!filter) {
+		srcu_read_unlock(&kvm->srcu, idx);
+		return true;
+	}
+
+	for (i = 0; i < filter->nevents; i++) {
+		const struct kvm_pmu_event *event = &filter->events[i];
+
+		if (event->event_idx == normalized_idx &&
+		    event->event_data == normalized_data) {
+			in_list = true;
+			break;
+		}
+	}
+
+	allow = filter->action == KVM_PMU_EVENT_ACTION_ALLOW;
+	srcu_read_unlock(&kvm->srcu, idx);
+	if (allow)
+		return in_list;
+	return !in_list;
+}
+
 static void kvm_pmu_release_perf_event(struct kvm_pmc *pmc)
 {
 	if (pmc->perf_event) {
@@ -774,6 +862,11 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 		.config1 = RISCV_PMU_CONFIG1_GUEST_EVENTS,
 	};
 
+	if (!kvm_riscv_pmu_event_valid(eidx, evtdata)) {
+		sbiret = SBI_ERR_INVALID_PARAM;
+		goto out;
+	}
+
 	if (kvm_pmu_validate_counter_mask(kvpmu, ctr_base, ctr_mask) < 0) {
 		sbiret = SBI_ERR_INVALID_PARAM;
 		goto out;
@@ -786,6 +879,11 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 		goto out;
 	}
 
+	if (!kvm_riscv_pmu_event_allowed(vcpu->kvm, eidx, evtdata)) {
+		sbiret = SBI_ERR_NOT_SUPPORTED;
+		goto out;
+	}
+
 	/*
 	 * SKIP_MATCH flag indicates the caller is aware of the assigned counter
 	 * for this event. Just do a sanity check if it already marked used.
diff --git a/arch/riscv/kvm/vm.c b/arch/riscv/kvm/vm.c
index cb8f604d3..9c04c11c3 100644
--- a/arch/riscv/kvm/vm.c
+++ b/arch/riscv/kvm/vm.c
@@ -12,6 +12,7 @@
 #include <linux/uaccess.h>
 #include <linux/kvm_host.h>
 #include <asm/kvm_mmu.h>
+#include <asm/sbi.h>
 
 const struct kvm_stats_desc kvm_vm_stats_desc[] = {
 	KVM_GENERIC_VM_STATS()
@@ -53,6 +54,9 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 {
 	kvm_destroy_vcpus(kvm);
 
+	synchronize_srcu_expedited(&kvm->srcu);
+	kfree(srcu_dereference_check(kvm->arch.pmu_event_filter, &kvm->srcu, 1));
+
 	kvm_riscv_aia_destroy_vm(kvm);
 
 	kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
@@ -189,6 +193,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_MP_STATE:
 	case KVM_CAP_IMMEDIATE_EXIT:
 	case KVM_CAP_SET_GUEST_DEBUG:
+	case KVM_CAP_PMU_EVENT_FILTER:
 	case KVM_CAP_PRE_FAULT_MEMORY:
 		r = 1;
 		break;
@@ -269,7 +274,114 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm, struct kvm_enable_cap *cap)
 	}
 }
 
+static int kvm_riscv_pmu_event_validate(const struct kvm_pmu_event *event)
+{
+	u32 idx = event->event_idx;
+	u32 code = idx & SBI_PMU_EVENT_IDX_CODE_MASK;
+
+	if (event->pad || !idx || (idx & ~SBI_PMU_EVENT_IDX_MASK))
+		return -EINVAL;
+
+	switch ((idx & SBI_PMU_EVENT_IDX_TYPE_MASK) >> 16) {
+	case SBI_PMU_EVENT_TYPE_HW:
+		if (!code || code >= SBI_PMU_HW_GENERAL_MAX || event->event_data)
+			return -EINVAL;
+		break;
+	case SBI_PMU_EVENT_TYPE_CACHE:
+		if (event->event_data ||
+		    ((code & SBI_PMU_EVENT_CACHE_ID_CODE_MASK) >> SBI_PMU_EVENT_CACHE_ID_SHIFT) >=
+				PERF_COUNT_HW_CACHE_MAX ||
+		    ((code & SBI_PMU_EVENT_CACHE_OP_ID_CODE_MASK) >>
+			 SBI_PMU_EVENT_CACHE_OP_SHIFT) >=
+				PERF_COUNT_HW_CACHE_OP_MAX ||
+		    (code & SBI_PMU_EVENT_CACHE_RESULT_ID_CODE_MASK) >=
+				PERF_COUNT_HW_CACHE_RESULT_MAX)
+			return -EINVAL;
+		break;
+	case SBI_PMU_EVENT_TYPE_RAW:
+		if (code || (event->event_data & ~RISCV_PMU_RAW_EVENT_MASK))
+			return -EINVAL;
+		break;
+	case SBI_PMU_EVENT_TYPE_RAW_V2:
+		if (code || (event->event_data & ~RISCV_PMU_RAW_EVENT_V2_MASK))
+			return -EINVAL;
+		break;
+	case SBI_PMU_EVENT_TYPE_FW:
+		if (code < SBI_PMU_FW_MAX) {
+			if (event->event_data)
+				return -EINVAL;
+		} else if (code < 256) {
+			return -EINVAL;
+		} else if (code < RISCV_PLAT_FW_EVENT) {
+			if (event->event_data)
+				return -EINVAL;
+		} else if (code == RISCV_PLAT_FW_EVENT) {
+			if (event->event_data & ~RISCV_PMU_PLAT_FW_EVENT_MASK)
+				return -EINVAL;
+		} else {
+			return -EINVAL;
+		}
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+#define KVM_PMU_EVENT_FILTER_MAX_EVENTS	256
+
+static int kvm_riscv_vm_ioctl_set_pmu_event_filter(struct kvm *kvm,
+						   void __user *argp)
+{
+	struct kvm_pmu_event_filter __user *user_filter = argp;
+	struct kvm_pmu_event_filter *filter, tmp;
+	size_t size;
+	unsigned int i;
+	int ret;
+
+	if (copy_from_user(&tmp, user_filter, sizeof(tmp)))
+		return -EFAULT;
+	if (tmp.action != KVM_PMU_EVENT_ACTION_ALLOW &&
+	    tmp.action != KVM_PMU_EVENT_ACTION_DENY)
+		return -EINVAL;
+	if (tmp.pad[0] || tmp.pad[1])
+		return -EINVAL;
+	if (tmp.nevents > KVM_PMU_EVENT_FILTER_MAX_EVENTS)
+		return -E2BIG;
+
+	size = struct_size(filter, events, tmp.nevents);
+	filter = kzalloc(size, GFP_KERNEL_ACCOUNT);
+	if (!filter)
+		return -ENOMEM;
+	filter->action = tmp.action;
+	filter->nevents = tmp.nevents;
+	if (copy_from_user(filter->events, user_filter->events,
+			   flex_array_size(filter, events, filter->nevents))) {
+		ret = -EFAULT;
+		goto out_free;
+	}
+	for (i = 0; i < filter->nevents; i++) {
+		ret = kvm_riscv_pmu_event_validate(&filter->events[i]);
+		if (ret)
+			goto out_free;
+	}
+
+	mutex_lock(&kvm->lock);
+	filter = rcu_replace_pointer(kvm->arch.pmu_event_filter, filter,
+				     mutex_is_locked(&kvm->lock));
+	mutex_unlock(&kvm->lock);
+	synchronize_srcu_expedited(&kvm->srcu);
+	ret = 0;
+out_free:
+	kfree(filter);
+	return ret;
+}
+
 int kvm_arch_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 {
+	if (ioctl == KVM_SET_PMU_EVENT_FILTER)
+		return kvm_riscv_vm_ioctl_set_pmu_event_filter(filp->private_data,
+							(void __user *)arg);
 	return -EINVAL;
 }
