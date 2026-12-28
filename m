Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426010;
	b=JT0buU/t2u4jniBVoIN5UaAcQ6WgJX9bg1JvyyTOlc6XFBrogqhgzANNV6IxShO1NzIV
	 TOfonaEIoZeCa8gX0B+JebdsSfGlAJTQYT7G4gA2HniVkxa9zqhl9OEq9E+BLt2KZXQes
	 ElExOG6TNxBHO0gZPbVupgFpJPxAzM1Ah9B/B3TXPk1pCPV4n30fvdnlVX97XhaY17gRH
	 aGJhB9+b6TnS5u6zSnb47Hjh47eOt5uy4pHpoY4/f1pvFAohtmRsCYaydfwaFIpqUhuGO
	 T5xZaMe51PShLc2IpJyxc1i6UZY7HX2Jxgo7LXHWUDA2QnRDbht199dmxeEEQ0OeHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
	b=fHYWgwyBcqfLuBF1t/qdxULZffS7J7aPsccye1cUVexAhVYvlumfzuZqYBKUdz7lgK5A
	 dbswZzBv1nhRRar20SW8mbVvYg4XyLeLEcwZfOnG58JaNWibvaY5EBnhBdXuUwfLSxrGb
	 faouywbmGl4JO0jzJvoqDoZS90xAqEso3v0OufUBWncx48b6bmRQiEvpIqyFZ53CXcRG1
	 sMG7oHHrfaUlH80WMJxbTn1eFxtz8u2luzM+Maj8Pieoz8Cbq76FGCvvoSQ4Cqn/YiW/L
	 HEELnOZs3YgAxXctPxKSoCFie9O67cpuWBYOEO/65Pa44ufRiHnBf6fOHMmn4071Ufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MkqdyY0Q;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE87606A682
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 02:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE87606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MkqdyY0Q
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f76f7542edso34705165ad.1
        for <kvm@vger.kernel.org>; Sun, 27 Dec 2026 18:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426009; x=1799030809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
        b=MkqdyY0Qo5Mi09ErUxZqJcApWC+h4zGTM4bSgJu4zFIHmmoOOOeOguGv2V/5Hij8tl
         WhE425tRk1B2aE83VxOKVmP7BosNiB7Snj0bZGul09qGdZGtxGYXZotd/5/rcF+s8ZM1
         0nDi+++O0qtp1yTMGaF0lK9Zw/hLicq6wy+ZK1qTN7Gv9Z/IM4nUo7VtcC9LjcYccaX2
         ZO8W5KfYWYIdcBh6m2AAiK71RNgzKUnZ9ViSXM2dNIDVlD2r4Xfa92U768erd19AXR/A
         CkwWUnZzAUsmcvbhrKOXytJDzJLS6GTLdF91KX3O3QS1JjS4JTYt+/Y5kSiyDdDR6TR3
         ht6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426009; x=1799030809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
        b=JBiPYH4TBe7aVbcnqNEVoYmG6HR0IHh+KEAjzzKmUU0X9Egr2vXX4n84jSJPvIAXPF
         G/f8aY1Vbmt4LWVc8NPD8oIIS6yfmiExMKPpnabnRgX9DBUP5X3hgTIrqUTESCPluBbl
         D4Bx+JJygVi60LuDTSdsVJ7Os/CH/f11DFoW+HblBUQ6Rb81poKOB11acAjQs3yllNbD
         eHTvAiX4l9zOqM8g0t8shcY67U3OOIOdsdjIQmq7HrudNcZzDzBEOwgUyD9NSHK/bH3q
         xvIyW0Udp4HX1ud+UsEClrymBgqjxq9kcRALmy7Mt2HP4Ic2Bb02hPxIpkfutN9veqH3
         clWA==
X-Forwarded-Encrypted: i=1; AL+hErHIcoqM2/Z7Sns/PjUceJXNPPlMNUuVE+PA0s/EkMJ20KE9oLVHim9xBVll812aoO1gmZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJc+oOaNz0PAQC0h5BbPKNV9/7aQPdkZRjSJemahjjE5CxizL0
	uCzOSV7fRPt17dah0EZAezaPr0AK1/oXKoB0HMqDH78M8GAYSxL1/uCLfrBJBQZGnLQ=
X-Gm-Gg: AZFdTZcRxy/9YWdy3n6Wu6OvLuNm9ovzHarH0HkZcm9Zc6yaWIV61Nl7EUaeVTNuGqB
	KU6OAoFMvAtWbO3t6eFaCXQmLXFGhYUwriRv0fV/jCrwNZ6/rXSpO0vyspAKX9QnbrWo/OYmc/6
	/yqCIjhQfGjZ9t98xrJRzRRT3StQnYF/jMefuga6dFHQB1AehczSnMjSK4ATB2FogZpvft0gKAo
	t+0FM14M5dm+AUNta02y+wsWHkwZg/yJtVgRmeyKDiZ7tUtxILIn9mgk/EsM7q4k1+qfAK88Tsh
	QJdrpSN3fBrlqHJr4IZ3UzgtMkSAbGftlOtpXV7wNayUwclBb1Z3J/F+Qr4tVD7WSm1GRNK/KiH
	wEiP8rhLPwvxaKkBbMWkcLjM/dU90A9YeQ0UYqMkuQsSU0XkqCgc8LqnLlQuA8wGB2pfMF49pao
	mP+pLPFTmBp06oLyZbe8qxM54+137bXRxoJ4LVRSY7kRLs3aa7nFhCT8cOkKB4NUimUCLj5CDUP
	L4tuoMFqweXAR7bUNMvg7WV212dzorS+pjQYYiklGSPzxTAdrnkSs2sp0uQEmU78rob2kS2wvW+
	PXgnbLngJjnwOEoW4m1GO8EX3jk/MA4FefJNapHmV5J60e7BCKxhPa329cMDhgFDt370Rdfe0HN
	ps9DT0G88He3Zgg==
X-Received: by 2002:a17:902:c40c:b0:2f7:7250:3762 with SMTP id d9443c01a7336-2f772503e2emr151596715ad.34.1798426009023;
        Sun, 27 Dec 2026 18:46:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:48 -0800 (PST)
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
Subject: [PATCH 0/5] riscv: fpu: Reduce FP save and restore overhead
Date: Mon, 28 Dec 2026 10:46:28 +0800
Message-Id: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

Changes
-------

An FP task can leave its state in the registers when it switches to
idle or another task with FS off. Reuse the state if the task returns
to the same CPU and still owns the registers.

Keep FS enabled across the save and restore when a context switch
needs both, cutting FS writes from four to two. Keeping FS enabled
from kernel_fpu_begin() to kernel_fpu_end() cuts writes from six to
two with dirty user FP state and from four to two with clean state.

Performance
-----------

For 4 KiB random direct reads (psync, depth 1), register reuse reduced
FP restores on switches from idle to the fio worker from about 782 to
1 per 1,000 completed reads.

On an RV64 system, the five optimization patches reduced fio task
CPU time per read by 1.21%. A futex ping-pong test where both tasks
modify FP state before each handoff took 2.02% less time. Both metrics
improved in all six pairs, and the percentages are paired medians.
Elapsed time in perf bench sched pipe was essentially unchanged.

Deferred restore
----------------

Deferral can skip a restore if the task switches out again before
reaching userspace. In a separate perf bench sched pipe comparison
(300,000 loops), deferral performed about as many restores per switch
and cut runqueue lock hold time by about 26 ns per switch. Elapsed time
rose by a paired median of 1.11%. The extra amoor.d and amoand.d used to
set and clear the pending bit may account for part of the increase.
The series therefore keeps the remaining restores in the switch path.

Yunhui Cui (5):
  riscv: fpu: Split FP state save and restore into macros
  riscv: fpu: Avoid extra FS writes in kernel_fpu_begin/end()
  riscv: fpu: Avoid extra FS writes in __switch_to_fpu()
  riscv: fpu: Record and invalidate the FP register owner
  riscv: fpu: Skip FP restore when the task still owns the registers

 9 files changed, 188 insertions(+), 22 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.39.2 (Apple Git-143)

