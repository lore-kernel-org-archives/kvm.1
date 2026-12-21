Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838444;
	b=FNru492giDX+PiaGyqMnCvblydh5NpeLJaGgQuy/njSOkZoUNMVDPKVr3K9ztNChYFnB
	 dRw3W4ALPN6MHgrF9TWd0gL5OpkHBbHYRCS/MV4XBeJCdoO9oZQ3TDtshO4zPANzYJPVM
	 nmD0g4fwOgcBkYw34tV70otO+3uaKovcLH7W0oSl76lZRUkbHAD7hVU53pyfX8ZQ4pypN
	 eLb6WldZGI/XE07i+0XdBJBtLAzNSiNzwLVOiGgHOxruOwfnSTPtxC50ER7hmYZO0li0O
	 nIt4lp99VkV6CKIJbTVjCx00J+ScxZ0hyEDxGAaqWtjNqTRhZ5sH+avwBWZQKst0vBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838444;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8RBqjoXU1YjBIJ4CRZI9yamyRMxLKUTzsdwdIwHMs8g=;
	b=1UOqISGRyNiUwNhF0SkZZvnR/SSIOMabZcN5qfd+/Rj530yWIVe4C1un8qrTTZrtKnDg
	 VM3V55+nscaYmNyssORaa7jnZOJvl0e1jP8pBekrsJa6mG/3gaP2526pcquFCBKcsiVT+
	 M6Jb7jOj3fofMIlwRV4Tpz/d2t9H8mhm2RlbGRCAlkhv8VlpCmOhn/H4w4DddlvxmyEgQ
	 3rXMvkkccUUGyi53Vyq3595yqr69QY39lM/IwUseG4XOqzAQ2pzPcbvSYh+ODGvLuJb6X
	 TDoCbU1EhKGMW+eMKO62vjB7SsHJMh797IwuxpH0fHJOU4+21uKSCgIeOcNOuSq7TDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lingcage.com;
	spf=pass smtp.mailfrom=lingcage.com;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058F7606A335
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058F7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lingcage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lingcage.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06905077|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00609704-0.00457738-0.989326;FP=7881128855456275472|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSdsxnd_1797838434;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSdsxnd_1797838434 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:33:54 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.linux.dev
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.linux.dev,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 02/10] RISC-V: Add PVM UAPI definitions
Date: Mon, 21 Dec 2026 07:33:00 +0000
Message-ID: <20261221073308.3706469-3-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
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

Add uapi/asm/pvm_para.h shared by the PVM host backend and guest. It
defines the PVCS layout, event flags, event origins, hypercall numbers,
boot-detection magic, and ABI version.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 MAINTAINERS                            |  1 +
 arch/riscv/include/uapi/asm/pvm_para.h | 87 ++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 arch/riscv/include/uapi/asm/pvm_para.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 108f16c465..630d052083 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14733,6 +14733,7 @@ S:	Maintained
 T:	git https://github.com/kvm-riscv/linux.git riscv_kvm_next
 F:	arch/riscv/include/asm/kvm*
 F:	arch/riscv/include/uapi/asm/kvm*
+F:	arch/riscv/include/uapi/asm/pvm*.h
 F:	arch/riscv/kvm/
 F:	tools/testing/selftests/kvm/*/riscv/
 F:	tools/testing/selftests/kvm/riscv/
diff --git a/arch/riscv/include/uapi/asm/pvm_para.h b/arch/riscv/include/uapi/asm/pvm_para.h
new file mode 100644
index 0000000000..c9d03cf63d
--- /dev/null
+++ b/arch/riscv/include/uapi/asm/pvm_para.h
@@ -0,0 +1,87 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef _UAPI_ASM_RISCV_PVM_PARA_H
+#define _UAPI_ASM_RISCV_PVM_PARA_H
+
+#ifndef __ASSEMBLER__
+#include <linux/types.h>
+#endif
+
+#define PVM_RISCV_MAGIC                 0x50564d52ULL /* "PVMR" */
+#define PVM_RISCV_ABI_VERSION           1
+
+/* Match x86 PVM hypercall number base for cross-arch tooling consistency */
+#define PVM_HC_SPECIAL_MAX_NR           256
+#define PVM_HC_SPECIAL_BASE             0x17088200UL
+#define PVM_HC_SPECIAL_MAX              (PVM_HC_SPECIAL_BASE + PVM_HC_SPECIAL_MAX_NR)
+
+#define PVM_HC_LOAD_PGTBL               (PVM_HC_SPECIAL_BASE + 0)
+#define PVM_HC_IRQ_WIN                  (PVM_HC_SPECIAL_BASE + 1)
+#define PVM_HC_TLB_FLUSH                (PVM_HC_SPECIAL_BASE + 3)
+#define PVM_HC_TLB_INVLPG               (PVM_HC_SPECIAL_BASE + 5)
+
+/* RISC-V PVM specific hypercalls */
+#define PVM_HC_SET_PVCS                 (PVM_HC_SPECIAL_BASE + 16)
+#define PVM_HC_SET_EVENT_ENTRY          (PVM_HC_SPECIAL_BASE + 17)
+#define PVM_HC_SET_SYSCALL_ENTRY        (PVM_HC_SPECIAL_BASE + 18)
+#define PVM_HC_ERETU                    (PVM_HC_SPECIAL_BASE + 19)
+#define PVM_HC_SRET                     (PVM_HC_SPECIAL_BASE + 21)
+#define PVM_HC_FEATURES                 (PVM_HC_SPECIAL_BASE + 127)
+
+/* PVCS event_flags bits (aligned with x86 PVM ABI) */
+#define PVM_EVENT_FLAGS_IP_BIT          8
+#define PVM_EVENT_FLAGS_IP              (1UL << PVM_EVENT_FLAGS_IP_BIT)
+#define PVM_EVENT_FLAGS_IF_BIT          9
+#define PVM_EVENT_FLAGS_IF              (1UL << PVM_EVENT_FLAGS_IF_BIT)
+
+/* PVCS event_vector high bits (aligned with x86 PVM ABI) */
+#define PVM_PVCS_EVENT_VECTOR_STD_BIT   8
+#define PVM_PVCS_EVENT_VECTOR_STD       (1UL << PVM_PVCS_EVENT_VECTOR_STD_BIT)
+
+#define PVM_LOAD_PGTBL_FLAGS_TLB        (1UL << 0)
+
+/* Origin of the most recently delivered event */
+#define PVM_EVENT_ORIGIN_USER           0
+#define PVM_EVENT_ORIGIN_SUPERVISOR     1
+
+/*
+ * Offset between user-mode event entry and supervisor-mode event entry,
+ * mirroring x86 PVM's MSR_PVM_EVENT_ENTRY vs MSR_PVM_EVENT_ENTRY + 512.
+ */
+#define PVM_EVENT_ENTRY_SUP_OFFSET      512
+
+#ifndef __ASSEMBLER__
+/*
+ * PVM VCPU Struct (PVCS) for RISC-V.
+ * Mapped read/write in the PVM supervisor shadow page table, and unmapped
+ * in the PVM user shadow page table.
+ *
+ * User-return fields (sepc..s11) are modified by the hypervisor when
+ * delivering an event from PVM user mode, and by the guest before
+ * PVM_HC_ERETU. Supervisor-mode events use a pt_regs frame on the
+ * interrupted supervisor stack and leave the user-return state intact.
+ */
+struct pvm_riscv_vcpu_struct {
+	__u64 event_flags;   /* IF (bit 9), IP (bit 8) */
+	__u64 scause;        /* virtual scause of delivered event */
+	__u64 stval;         /* virtual stval (faulting addr / insn) */
+	__u64 event_vector;  /* PVM_PVCS_EVENT_VECTOR_* | cause */
+	__u64 event_origin;  /* PVM_EVENT_ORIGIN_* */
+
+	__u64 sepc;          /* user PC at trap / resume PC */
+	__u64 sstatus;       /* user virtual sstatus */
+	__u64 sp;            /* user stack pointer */
+	__u64 tp;            /* user thread pointer (TLS) */
+	__u64 ra, gp;        /* user return address / global pointer */
+	__u64 t0, t1, t2, t3, t4, t5, t6;
+	__u64 a0, a1, a2, a3, a4, a5, a6, a7;
+
+	__u64 s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11;
+
+	__u64 kernel_sp;     /* supervisor stack top for events from user mode */
+	__u64 kernel_tp;     /* supervisor per-hart pointer */
+	__u64 reserved[6];
+};
+
+#endif /* __ASSEMBLER__ */
+
+#endif /* _UAPI_ASM_RISCV_PVM_PARA_H */
-- 
2.43.0

