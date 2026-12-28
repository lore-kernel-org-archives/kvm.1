Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426036;
	b=OFqCVyU+ZVfXzaMG0FVarSz2snWNECJi2IztIDMqk4VFs83fA8LG1Q2wlzT4XoHjsK0i
	 vSflXQvhn/1n1p4xD8xW03uWZsrTYYeXArDYDsrAXDJDryfoUf1IHdpNXsu7T3lZ4/Sa6
	 aPFqoMxplu7L1D/KTz8PfkOCNdalOGGcIiqb6I6chO1G6yTgqn+XYu0WB0CLUjz0pN6ww
	 xP/rNEU74LgcoCbkJpFc8Lct44+2yz82LPmNdU5LjSFy5B84medBPywviY1bCVFKPDdsj
	 clw4JBPu59c+Hg86C1NCPeAlx3jSw7tswT2NjwdyHmYQsunw46mNoXQ7WEBXm+F1DXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
	b=PqstnPMtFQWcox0iTXrNU35L3OROKGXSG/4tRdeGPc5g20+GxD14Tuy9oURXFJG+BKxz
	 6/yINveApmLi2uXqI/8nJmKbXH7lKjfbSx8LxGjDy+ucR+N0PPM4/MuB9VFaOQjRtYE9K
	 5/gyCa6Mh1IM32d3n/Jg3UXHtn8aHbR2ZKvpbjoVCagZ7c7wMw3fxKs6Y9Q1lIFlhNfdL
	 f20siUuVNWvGlW666KnaLFU5lHFgIwhlkZcJTOD+pVioU7LRkpH+lpJRC/gqNV3ePfZU4
	 5+Q7o6RODNU1J6PmACG2luURPpIwrIJGf2OUW0qO6t9z1KRAx6hNCPpnSwXuz1E+N6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asg4Yndt;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF28606A686
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 02:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF28606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Asg4Yndt
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7607efdb3so42867895ad.3
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 18:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426035; x=1799030835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
        b=Asg4Yndt6yvH03FvlFOVBVO6Skkc+TklJT++0rVimThSfh88Sa9NbeFukuP/3Gt4Ew
         YrpDYTbxL9UtX0mwG+gqCD+1ddrIS6hnxfTlgIlFlP0IN4lLMho45I9s5zOrxLp6LVsa
         aNk5Ey8UWHBRgwxrzIZxRtpRiPGSGFlz9pnTRazDlmwL46v20ghCYMo1EfSAfTOBYK8K
         D9kr02qj99n6GRdTj/rX4gc697ck5OqsupIVDZUPa87WyQHMz9pkngzxLPd0tgG3ZdnV
         qiEJ5oJMGsPwsX37+lUgI0Wyz4KcUZemCM5Kx56qDMu4llAnX9rLKb9QrJ5JDKcJZhfZ
         5pZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426035; x=1799030835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jc2zE6M4eg+dhHgS8LgagucLW8NBKfPN5dbZ+CV8fuo=;
        b=MnVJiuY7e4QrKYEqceiQr9qaHqINOMuTL2d3KehHMLPRhcnokLO9nyOi7p/Ikp6Zor
         xCJnCkdIU8IeOEGOsWL9TUHpWfDeDiRaDCJ7/pqliqvmirYgelRoGXt7kUy+O/UuxRy3
         dZkU0F8rYWvdWz85yCG0/TPpDw4U8sGYmaWize3RYrILS+cUAHNku6jdYmfUQzRKPLrj
         9tamheIL/Xb32QEbCvu9Yn40GzemW5HtpK2Epd78zihNaf5Am3LDu9E1McGV1ymDSAhq
         DNKf98KQwGaaKWzLouv2QRIhCH//0c+94LrUPYjHoSr8OqSYrBqr7h4e1MwtSiw8XDCR
         8mlQ==
X-Forwarded-Encrypted: i=1; AL+hErHiwhDUKhSCgdOCIotc1Txy/EBcmzzKMiVX4h6zCZltd7CuMXJSGUE6dmN6PLOJ2NZ2dAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0OPTX6C1yelwlSlYGHn2g8yRLFLsXH4sIyjgKZGSOB8N9LfDk
	BjioiIYji7Z38ASk+c6dG1hsgsmNpm9sdj6yEN+9EEz65LkXm3QA4m6tsocOInz8zOo=
X-Gm-Gg: AZFdTZdo8zsSFCGfaXDhdjtSKKETZSunB1bmfueewMmas8kejMObTFbj/UJQo42k2ka
	UBW4QpGXQXErDTt0kobbL8uYvNy7ORDuUFVnGg3dvZ8+xFI6VOpAQReY4A56n5LPsNWRC0mqbnN
	NR66+vAdBbjelmrq3CwpH7jkkxsx5D+EJS7ngtcNyiK1wVebi60OlmqGrUGPBZf93dzULzstBKT
	gIY5Y2rXIBOy3yUVyc2fJMfPiG4q/mfJQE+3Os9uGAvXaK/wY+Gg6BKM2A4xb6Pf5Bp6WQpDckb
	caDP6boVlSK/KPBD9ldsrFx0rkcrgL22zbDuX3GeZFZD6elsY94gC1jl253eYhTMu1mXUXJgaj4
	i744R1+vJdyglK9EroTGHcyc+ATMkVv4pOtCVo1vGVeBz4GnhvW3EX9fOHCCt01jNKLgYmBYzbB
	r673WYoHbh1Gpl/O1krCoMlkzxpgbIU4t6hBdAdSjrLsyCBQF4O+n7if4m5eETWQDxVXSW9xxkt
	w2uFzAnKGhW6POkiZ44H5M47/t8Bn6OtCUbhJGG/bTBTL5Yl+YCluOtlATD9xsqBsDnmR9pLuhO
	bSQiCHJvW2DrnmOD6OkWFkNiqaasX29zL3Qtf8+jZ+vgbiAP0tIyA1FuFaT/sHdcAvYREaJPQw3
	/2WWcoUQz18HDk+JqmRkv6fYXk51nUMERrkg=
X-Received: by 2002:a17:902:d4c3:b0:2f7:296e:9fd8 with SMTP id d9443c01a7336-2f77238452dmr161777825ad.48.1798426034985;
        Sun, 27 Dec 2026 18:47:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:14 -0800 (PST)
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
Subject: [PATCH 5/5] riscv: fpu: Skip FP restore when the task still owns the registers
Date: Mon, 28 Dec 2026 10:46:33 +0800
Message-Id: <20261228024633.96310-6-cuiyunhui@bytedance.com>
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

When switching from a task with FS off to one with FP enabled, skip
the restore if the incoming task last ran on this CPU and still owns
the registers.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h  | 18 +++++++++++++-----
 arch/riscv/kernel/kernel_mode_fpu.c | 12 ++++++++++++
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 5161d23b96292..7509db44515ba 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -27,6 +27,7 @@ void __fstate_save_restore(struct task_struct *prev,
 
 void riscv_fpu_invalidate_cpu(void);
 void riscv_fpu_save_and_record(struct task_struct *task, struct pt_regs *regs);
+void riscv_fpu_restore_or_reuse(struct task_struct *task, struct pt_regs *regs);
 void riscv_fpu_invalidate_task(struct task_struct *task);
 
 static inline void __fstate_clean(struct pt_regs *regs)
@@ -91,11 +92,18 @@ static inline void __switch_to_fpu(struct task_struct *prev,
 		return;
 	}
 
-	if (prev_fs == SR_FS_DIRTY) {
-		__fstate_save_restore(prev, next);
-		__fstate_clean(prev_regs);
-		__fstate_clean(next_regs);
-		return;
+	if (unlikely(prev_fs != SR_FS_CLEAN)) {
+		if (prev_fs == SR_FS_DIRTY) {
+			__fstate_save_restore(prev, next);
+			__fstate_clean(prev_regs);
+			__fstate_clean(next_regs);
+			return;
+		}
+
+		if (prev_fs == SR_FS_OFF) {
+			riscv_fpu_restore_or_reuse(next, next_regs);
+			return;
+		}
 	}
 
 	__fstate_restore(next);
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index c172d0344ec22..31b7675359b44 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -67,6 +67,18 @@ noinline void riscv_fpu_save_and_record(struct task_struct *task,
 	fstate_set_owner(task->flags & PF_EXITING ? NULL : task);
 }
 
+noinline void riscv_fpu_restore_or_reuse(struct task_struct *task,
+					struct pt_regs *regs)
+{
+	if (READ_ONCE(*this_cpu_ptr(&riscv_fstate_owner)) == task &&
+	    fstate_task_cpu(task) == smp_processor_id())
+		return;
+
+	fstate_set_owner(NULL);
+	__fstate_restore(task);
+	__fstate_clean(regs);
+}
+
 void kernel_fpu_begin(void)
 {
 	struct pt_regs *regs = task_pt_regs(current);
-- 
2.39.2 (Apple Git-143)

