Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426026;
	b=qWAOwzbmBgZ241hiicVYgPjQPkBBZEykHGA7lsOGJ/gV/M1+DF0jxjpJGX284qfApGtx
	 gWPdECwotzKRH3vYoPSmdRPo71DyOeJB/1pv65gFsxQ9ZDsr+0u18Mzxj4KsOMNMDNdVc
	 hMYQpEVUS9qOCsW5G9X4Iq600aGum3FTEK7L7XZuSAgJ6I+WknXTrtIDLzPjmsItEseIb
	 +E5l827vwLEFuhhyCI4dgdYX9E9upMM4UQ/plZzsmLzDior4RkF+VQMyWbcpCFhc2ngOC
	 T5OTTk+0l/gHY3/I3OFyE1znv0FUgFnw9a9JSQFQagTyobPpQ1gJpi5if0JNHhEm1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
	b=mv3k0MKRqzbzebnp23469+l2gUZXw+YUTOCSb6De+ms8PRzBKASIe4WVTrAF2IO4sBVl
	 x/A8JlE0/PVTgxB9wS031FDTx9iYlHBOwipOarMUnYsG+maa/mz2jReL2we3yINKanQ5R
	 pwtzEZDc5qo97tpN+b6eExUKxzki3pvLAaB5JyApCuaBBx2JK4z8K3Om72AdBh9jk/mV7
	 6qB+jjtYrKKlwp8EQgfBM0fJQQr2vFROFuVChssIOWnYuPX0SiMOhFoqVhapTSzqvdQos
	 V/UW/J1GwIjg9SosXfRHRYKlnWDutZydq3PE6WcYjdu10Q4rztaysoK4XyA4SzKaU1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=M9dVkJMQ;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30165606A687
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 02:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30165606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=M9dVkJMQ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f76bb5e893so39334855ad.2
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 18:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426025; x=1799030825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
        b=M9dVkJMQdvh0kkghcNJ/WBh73UyzNJaw+pvON2X09ZenR0TjVDqN90ItQjpZ3q8qmN
         456dO0c2Me82QIcuFIn1gYW1vT4lMPpE7sjaZ1mPN/yCGNtUyleJCRRvlD8quTf6oJwu
         jKvO4LaCcXOSym4PC4+rbhGz+zXQykh8mZPcSrH0wk32f1/LxFUTlGJgnJAEQ295labT
         n+yBy19sPpAqmmDYM/5N4McA3PS0avO0WxpbfjI034JHhjTnIX6Nv6KH65TNoxBcAgkD
         mKCUot4fEUxfGcO1vlLBwlFjn+unUndPI5rBaYcsFkKqUXNoO2DQQQw2U8pLcBWRV1aY
         x6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426025; x=1799030825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
        b=2dABsaxvdiYfKvcrLKtw3kxwZQNeSB+65yH8QSoNDcLhIwJC7gvVtWBmVv6ZTTcI7q
         +t11j2AkpWmly8ea8hYNz6D7siMwJRW4f0WVTMAqBF0gex+jDNEkDtKWVdun+9FxGFsf
         kpxLHZVclf18Hhzm2cV0lR91bEoqHElXzP6kzAmm6cXBc/VQcshKm7M6ht6r4/eoltiL
         g89/1HaJxBMBVSJb/fDHL3Oo2NJzAC10JI2ODSgKRr76sjlxy7lWF5yqN7ZmbCfq9DG+
         hKl66zDvBvZbZ8hLFZeXlh5E+SKhrQO15fIfySoUkox3s0fA8lzYz+eA+QbJKZ6wyxTn
         TJXw==
X-Forwarded-Encrypted: i=1; AL+hErGx84B8OAsDOECCXo2A5dUjoL/q4ZtALB14J/kz6AdtOXuOiPzwRclR/J9mh5gtA4CIF10=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt38aMd4t10iVFQm8g8Ta1l7EM5BwjNoguhMi04VlJiao/bw80
	fkwWUqtkTkdP8zFVeGXQQ3MSY2asn2cg957oejzo2acvNZIp8+B/flvGgP6t+sZT660=
X-Gm-Gg: AZFdTZcfnABQu3utMt/VCKJMEYtStyjLTiy541BRUmC94vnqEPsLqljfJ6J/vWAfBm3
	/pfquz5cE4WReEMKHLG3AA8RZEDzX2Ibs7yKWAejyb3jqt/kz7yF7YloPZd1z2uhSi+SRr8YAvK
	oF02sfcN29QcjOvzfpPZXLMgIYxDg4j/zzLOV+wTAJ2VD8izRo2OED4A/XF4i0fPNNNAQo56JHV
	lucsFqq4sestDwnSxUIY4p5tY27bJRJR+2ZGQQsqq/FUwg3gE+y5SYt60LExav2Az7f64nbO618
	jV7nKpZ4L9P4DfsoFUvQuJFuucsFmh+ASKW7hQLbAvtZW6Mf10Rlh2O1rrwz7l+NlT4nN8eZbz/
	DmsTW6iVOGI8BQjavVts8hpzQC8gojctSFkyqCw84uKtdXgCPXhtjq26QgjpYq+KrS/9DBBhfoz
	VOyla9qoBKxI7ryL6eTMQEnvVfpRmE7eDLZPRN8vZSTqt2cz9TvlBqeMsPCpIR/+R/7b7C/N/Q0
	AMkvMWAmD63sBcXjh9lggSLxGxfnIJb+n1ALFRujQW0q2CuD2mf5iRVmMYjZlDnDYBG8bqOuTvQ
	jgUdMPcXC+2QkiKR1M/9esljZmMRFGEZs/ZZ1IDcKJwVL05vWoefLt9djteI5TAXbLCeqQzDGBr
	5Wth8cW5mZlItO+g=
X-Received: by 2002:a17:902:f789:b0:2e9:9522:ed3a with SMTP id d9443c01a7336-2f772325c26mr151848475ad.22.1798426025367;
        Sun, 27 Dec 2026 18:47:05 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:05 -0800 (PST)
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
Subject: [PATCH 3/5] riscv: fpu: Avoid extra FS writes in __switch_to_fpu()
Date: Mon, 28 Dec 2026 10:46:31 +0800
Message-Id: <20261228024633.96310-4-cuiyunhui@bytedance.com>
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

A switch from a task with dirty FP state to one with FP enabled
saves the old state and restores the new one. Keep FS enabled
between the save and restore, reducing FS writes from four to two.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h | 18 ++++++++++++++----
 arch/riscv/kernel/fpu.S            | 13 +++++++++++++
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index ee3268e845581..9130dd02956f0 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -22,6 +22,8 @@ extern void __fstate_restore(struct task_struct *restore_from);
 /* These two helpers expect FS to be enabled by the caller. */
 void __fstate_save_fs_on(struct task_struct *save_to);
 void __fstate_restore_fs_on(struct task_struct *restore_from);
+void __fstate_save_restore(struct task_struct *prev,
+			   struct task_struct *next);
 
 static inline void __fstate_clean(struct pt_regs *regs)
 {
@@ -73,11 +75,19 @@ static inline void fstate_restore(struct task_struct *task,
 static inline void __switch_to_fpu(struct task_struct *prev,
 				   struct task_struct *next)
 {
-	struct pt_regs *regs;
+	struct pt_regs *prev_regs = task_pt_regs(prev);
+	struct pt_regs *next_regs = task_pt_regs(next);
+
+	if ((prev_regs->status & SR_FS) == SR_FS_DIRTY &&
+	    (next_regs->status & SR_FS) != SR_FS_OFF) {
+		__fstate_save_restore(prev, next);
+		__fstate_clean(prev_regs);
+		__fstate_clean(next_regs);
+		return;
+	}
 
-	regs = task_pt_regs(prev);
-	fstate_save_preempt_off(prev, regs);
-	fstate_restore_preempt_off(next, task_pt_regs(next));
+	fstate_save_preempt_off(prev, prev_regs);
+	fstate_restore_preempt_off(next, next_regs);
 }
 
 static __always_inline bool has_fpu(void)
diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index 9856c50a7dc39..bf859e2907f41 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -132,6 +132,19 @@ SYM_FUNC_START(__fstate_restore_fs_on)
 	ret
 SYM_FUNC_END(__fstate_restore_fs_on)
 
+SYM_FUNC_START(__fstate_save_restore)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	csrs CSR_STATUS, t1
+	fstate_save_regs
+	add a0, a1, a2
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	fstate_restore_regs
+	csrc CSR_STATUS, t1
+	ret
+SYM_FUNC_END(__fstate_save_restore)
+
 #define get_f32(which) fmv.x.s a0, which; j 2f
 #define put_f32(which) fmv.s.x which, a1; j 2f
 #if __riscv_xlen == 64
-- 
2.39.2 (Apple Git-143)

