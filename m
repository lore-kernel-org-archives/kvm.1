Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426020;
	b=i2+UCJt3pUWD1bDqMtWa0Wt8r7sZQ42kzSCAafL78WfVA+vO12OAwR17YEaDrux05FL+
	 KngVP18wkf+NFfsRWRvrTzsan1CYEmYgx1xAbrXDEUoKIayb2gzW/fuVXj5Cc6c49mDDi
	 zZKr4Sxy15Vd6T78KDnRPlvAROeewCNfMt9L7vgCnUYZDPjVLXkdbfuJQ+RiPgRyasCEb
	 aPvUGqnrVI7vxW9QncXV20vV9k3ahxco4idtt6vr+AzDqqpcIy5jnAn9al8Zonxk1c3C4
	 dE8gXOe7LfOb5t1cCjS1LY7zZdHjl7pgiDVa5q3vdH6nWZpUih9eMXpRnhp61T2mEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
	b=srwFujmuvXr1Yjq4eEHnxyasemihIzofeJqkAEZrU5js4V1bz4pwRMbfobCqD3CJp4KR
	 cPMMHsMBxT2XW7+T54B7iC5UxzjAC2fc6utkaAYz/il+vU94FNNjEsD+hOB6V4RWEkaGu
	 spHiZNvvxjcsVC067vjAlA9pLm0Mqwr3ZL+rLGVoWZAVQi+FjTAbASkHSXJhKW3FXlCFm
	 zSvfSaIdwkeH9HJFgMOWowpfe6L2qjXi8ss9IQZDgue0m8tyZ/4kEnkeVm+/wv8YnHHE6
	 cREdL0KxbKc9soqXiquSghNqrr9FEQwHvjkLB2rMkoLuCrEE48V7v5kAcf0+K/SxI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e97Gi5j3;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08487606A682
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 02:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08487606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e97Gi5j3
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f47a86637fso24964935ad.1
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 18:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426019; x=1799030819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
        b=e97Gi5j3W1N38YM1qIBe5OKdBFfCxT0PBL5//VaWh2BADrpEDf4ksbIcFrFkbXHciE
         E2lpmRCLDs9SnOtjKsi6wBT/TBAt/6MmWC92hiwHki9kJtiwQB0fojIx2fdtZI3uUzym
         nEiU4enqrFwmVE9nj2CrsDdZLSXv0QKMPWhdvO2HH9Sytkw1TkutobDANb+aUqnBrunf
         V/OGT8nC3ifTWbV6V6rWeHC026FT3wa1NIVoXeVkp0V1sIhMUmk7cAFIv14jNNNfZ89G
         Qqwx7k1x9R/CTNNu+MPuToDwF17oaiUrTI1nmla+v+19EEaiLwdRiNiWDxEXKJGLWnG4
         wWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426019; x=1799030819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
        b=nO5vxX7bAWc535H3IHdstvW0n7zrNuJKQezlroTWffah1TFEWPuTw4X//04wa01t0F
         DngIevYvH0Ir4f0thYMv3kFQmuuiJO6LS/qJYAg3RyqjxKE5F+qF9jJHQGXvDqtpgRi1
         avSQJ/drZEaYlA65J/bgL9P033qcuGxbKWUfvmtGDincNnEZaUMhgWqVM0ZCPFY7mBJB
         KbX8IjhvQPmD3As+H9ZwPmy26CFr5Ab89VjXIQM7T8amE88iJ2UazbFRQOg6KWjcHXo1
         Gw6of5QD2E3cM0UQpsKi7UwUlIUchiDhAfi6Zl8yj/j32GqMeOhR6aAEB3MauPNMTyP7
         sdXw==
X-Forwarded-Encrypted: i=1; AL+hErGGjVpaOiuuqIrORIAPvxluK6hCcY85P45PIAkWPa+HKJZ9XOfWlOuUGepBPMMTJByNx18=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkrW9lSNleq1e3+XHJtXi2XOAO7oAz1TzkbkNQQUGLjkygdskM
	apEKif4f6+OMKFo8fipqPP1lcLYzk0iCxAxPnE5C/sKFUzLl0t6xDDj7fsr/tDt7oog=
X-Gm-Gg: AZFdTZePuM52c6ovv42lnU2tl9awsPS/eey2pyQPnTsnSoGeMbJXlXwVoeL+l+bXXyb
	PbS9XA5/YLptl4U51OunX0Xzhh2/n27EWqweMzv6I6r4eoc2iXtaURY05JY5oIFOca79nfyCceg
	QPM5hF4/me67f0fsgikpHaBqhqPQ/FWexcH7ONnfrhVlnXzYvQOLHmEpfXKXZ4QhobVvL87vmUM
	kmCsd6WxHdFg8fG/VRLlNUBl5x5iZ5cIC8Ye6upE85ZFRUaWPiKeZyf5vqKOxQXC6jtyEzKOESO
	Nqr2FsmasG6NnApz+HQZBdoE5tM+cFcFPqZJhV82HyYly3tavjIoTUfUNiOYPK9WdZJHf1/jLdD
	8numLmtuX2w1iF3YYLB+0G65FnvJRT88rlP+cqduI+EVrFNnQ/knL1VOdJeAvpCAd3WSSg9IORA
	7hHp6muI7R7Z0N9hVZ8QzRUk7CI+ozRf5Xf8uQz2qQI5m4jpJeLcYzy7ZxAzgunOkuogUAfTuL2
	uROAY2UmR6P1SeTzMQNDRTrme7RUsfLCOYQNizKsWl0FjnaQRl6bfsMrIqc/x0EpZa7/Cyo7PUd
	5uxAc+RPCKl2+ULSIxY3OfEQ20bhflkNC6eO1qTzUE/8XMPpOobsYJQjzoNmVmp9hIDc5yyf3pT
	P9M5Wz/po5eZ/Gw==
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr141060135ad.3.1798426019365;
        Sun, 27 Dec 2026 18:46:59 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:58 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 2/5] riscv: fpu: Avoid extra FS writes in kernel_fpu_begin/end()
Date: Mon, 28 Dec 2026 10:46:30 +0800
Message-Id: <20261228024633.96310-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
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

Kernel FP use needs FS enabled between kernel_fpu_begin() and
kernel_fpu_end(). The user FP save and restore helpers each turn FS
on and off.

Enable FS before saving dirty user state and leave it enabled
through the restore at kernel_fpu_end(). This cuts FS writes from
six to two with dirty user FP state and from four to two with clean
user FP state.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h  |  3 +++
 arch/riscv/kernel/fpu.S             | 15 +++++++++++++++
 arch/riscv/kernel/kernel_mode_fpu.c | 18 ++++++++++++++----
 3 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..ee3268e845581 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -19,6 +19,9 @@
 #ifdef CONFIG_FPU
 extern void __fstate_save(struct task_struct *save_to);
 extern void __fstate_restore(struct task_struct *restore_from);
+/* These two helpers expect FS to be enabled by the caller. */
+void __fstate_save_fs_on(struct task_struct *save_to);
+void __fstate_restore_fs_on(struct task_struct *restore_from);
 
 static inline void __fstate_clean(struct pt_regs *regs)
 {
diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index ae82214ac7a15..9856c50a7dc39 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -117,6 +117,21 @@ SYM_FUNC_START(__fstate_restore)
 	ret
 SYM_FUNC_END(__fstate_restore)
 
+SYM_FUNC_START(__fstate_save_fs_on)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	fstate_save_regs
+	ret
+SYM_FUNC_END(__fstate_save_fs_on)
+
+SYM_FUNC_START(__fstate_restore_fs_on)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	fstate_restore_regs
+	ret
+SYM_FUNC_END(__fstate_restore_fs_on)
+
 #define get_f32(which) fmv.x.s a0, which; j 2f
 #define put_f32(which) fmv.s.x which, a1; j 2f
 #if __riscv_xlen == 64
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index 03d847fbfcf68..e47ed72677b3e 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -13,16 +13,26 @@
 
 void kernel_fpu_begin(void)
 {
+	struct pt_regs *regs = task_pt_regs(current);
+
 	preempt_disable();
-	fstate_save_preempt_off(current, task_pt_regs(current));
-	csr_set(CSR_SSTATUS, SR_FS);
+	csr_set(CSR_STATUS, SR_FS);
+	if ((regs->status & SR_FS) == SR_FS_DIRTY) {
+		__fstate_save_fs_on(current);
+		__fstate_clean(regs);
+	}
 }
 EXPORT_SYMBOL_GPL(kernel_fpu_begin);
 
 void kernel_fpu_end(void)
 {
-	csr_clear(CSR_SSTATUS, SR_FS);
-	fstate_restore_preempt_off(current, task_pt_regs(current));
+	struct pt_regs *regs = task_pt_regs(current);
+
+	if ((regs->status & SR_FS) != SR_FS_OFF) {
+		__fstate_restore_fs_on(current);
+		__fstate_clean(regs);
+	}
+	csr_clear(CSR_STATUS, SR_FS);
 	preempt_enable();
 }
 EXPORT_SYMBOL_GPL(kernel_fpu_end);
-- 
2.39.2 (Apple Git-143)

