Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545360;
	b=qiKs+gCuKv4YdlSKlG9GEzJd8jXLfSSCC3iQd7OrDi6R4N6unbO2PLCMtFmC7milLxyx
	 BIpFGTYcqS4ojMDca5/6TcwHhLWksIfJ/LoANMAlGzTvaNXajKvtli5b6KukN3FTmcmYI
	 q1IzgeBrCmtRWRHz08TpSdtTMKP0Xn5omOxKlC7fNYLWdufrFZPXQ2hPQNmFdLUvbK1u2
	 Op9b8BPc/O8hXcanI+GPJHya394Stk0e9BTIbICDuSam/8IXkp35qHYdcIOivq9/aPKVZ
	 K7GVDCS1D4YkUlii0EQGq5kVvu17Jk8YwIUy3/1DiKgcafQlkh/tUIeSLghtZLFICPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
	b=cdGXxLRnX53ZEKGSAtpYhCcXKzMBPPakfL6kEIuO5XmPoYh5YNdj9xK6WzlkQ1gmU/nj
	 VaTTpbmGGOi8wJRZA3C0Ic1cO7q8POvm8nF49plhOf/uMkrOhCUk0gq4gEJD0NixoBqtw
	 3wAuRhMtWAUztL59bOZhIGPUj+01vGXk4rxfD7yo/+ZR+vA8OSpVkTdDW88wkMGGEwxsw
	 veeay2VRvQ9jE38veu7KizWxLl7a2T7YrplSUUQjIr+dVf9rD9fTholIS8wCd2NKcG+dq
	 FMANoIiNrMqiiHIZYyhu+cbBuoF9Cnx7aaVOHyN+Z0zpHm8iwUkRkv//H7CXvZk4SrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGoPDYjO;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D691606A685
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 11:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D691606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGoPDYjO
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1c80b8b9so1184300a91.1
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 03:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545359; x=1799150159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
        b=pGoPDYjOryIjGbTIE9nJZVTMmD+6tCboDOQooNYLJK/XNrCA9lawBPDd3v6tnkbcsA
         EZRqe4Cprr/T4VaErlmSlNR3MEOvz/Mq2gBmXJutbpDvSjXoFcbfZxD0v5BHaWpfEv5Y
         TA8JjZ4NyxLenNCyLkY1ZMef4FoKh9Yb8ZunJ8ly4FOAalf9VuVTrVb71Sc5PhJ2CbBv
         BN1poQY1QMubtr80WCHbeS0R+9sI2mKXBjJXGe0K4pGZ54KojmxAwqjJtXvasZxu3YQz
         j+v8yQzMSGtMho1YCx2Ax8lecY1xU3TDHx1qXnGDossF2n9QqcVtSrlmaUF5plhntnrf
         cvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545359; x=1799150159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rnp4qG6AzXgYmCXstgKXraRJoPorN3QGELQE1vcaxlY=;
        b=S/ARGieq1BDy73sHgKxqtOFYtGDtHS5C2DqzbSqEbA8T/XUmmG4VR4gE1IEQYhoobx
         mzKbXDfPqgJGTvBqao+tAi00/rq3/c86UM4zcAxfGBfp4Ni4Dy5bae8Ud1X1/xaY/8d5
         egE3krFeaO3vI500KirGvAqOdpXyJHcixsJ8QytbBuGkcvpoKWAoS6F0Qqb6NQbph4Rl
         3ePwt65tXKwV/LMJZnEtJ3laJUgWWfLuQrdEcYGQRnpl7qr3chvLbDMpQOd86CpLs9T1
         hFilRYCHB4juJK5bptzq1B0+d/YbrcUO6TPecjb+/dzxPJJ7349IGxLGeCXVJwoZkyMI
         AUQg==
X-Forwarded-Encrypted: i=1; AL+hErEvxesK9OW3Of1fOTERFFGoo8hkCTBDDj8FeS9wxL+W72lypdVCWy6NYBOlMGbZhqOPeFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGA9X0/30axE+BcVe1W6mVpkK0RbIFmI2d4kqxNyICGFWz7NX4
	MrNVtCf+KI+O0U5zuJAfJC6j1sDd7idWYPLPYbQ8UlgY/37adTIn/VtB
X-Gm-Gg: AZFdTZd1Jg7opmV36rN2dTrLbT7mbTAuUr3iK/Lhm110h468r6AjWmitYzxErNRPIWT
	iiUD7FICVlwwc4qllYRBfDjC+BO88D0QFw3cpU8HqMl2qCrGnGk93uv54plPbEVLVNlluX5V6VD
	zhAZS0rSRVm2W/jA5EZMmoNfOXJgu1WDz5X9iHVStug5STfECxw1FijoPOXEJFFnXQQQMZcDrjp
	e4bN+Z1W3nUuJmjXogE6Pxaj5EcZ5nGnvZeRPoyi0Un7+QkBIq/sN0jWGq4cmWEg+yofpo1RA3h
	lllosxXUqggR1qJSY1maIGVJv8Mye54vlq0HQyog9I02l2lD1LAwNiMyIeGMIRiw9oQ27ak8imj
	cFSmrLT00FSOgLx9UJsFGoCi6aZ89ogVshg8KSLafgmdCjxJCnjfBe+zPsGTOaYtMqDqYFNxSBk
	u0PWkwxSal2DLOJZc3SIf36WbQKx8Ysbvva+kDOTPe7UH6R8HCttin6eGoTznkAcDPAlxrDu3cc
	wDr5Da1WZV8jmZFsws7548XnL5sVn52rMO7u73aCWjGrv8rn18fAdLNyS2WcshFX5s0C+DBypub
	QRqEUbHn0Hrt/tVv9eRZQWjHLUgO4bXSdI93N5UCPDswJOoF7OqjLw==
X-Received: by 2002:a17:90b:48c1:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3bbbb46ef5cmr13746460a91.31.1798545359355;
        Tue, 29 Dec 2026 03:55:59 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:67e1:5400:6ff:fef9:5e78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm27037237a91.2.2026.12.29.03.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:55:59 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Free G-stage split page cache when dirty logging ends
Date: Tue, 29 Dec 2026 19:55:44 +0800
Message-Id: <20261229115544.53313-1-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Currently kvm->arch.pgd_split_page_cache (up to
KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE = 32 pre-allocated 4K pages plus its
object pointer array per VM) is topped up during eager huge-page
splitting under dirty logging, but is only released in
kvm_arch_destroy_vm(). After dirty logging is disabled (for example,
following a cancelled or completed snapshot/migration pass), those
cached pages remain pinned for the rest of the VM's lifetime.

Release kvm->arch.pgd_split_page_cache in
kvm_arch_commit_memory_region() once kvm->nr_memslots_dirty_logging
reaches zero (matching arm64's split_page_cache cleanup while keeping
the cache warm if other memslots still have dirty logging enabled).

Concurrency is guaranteed by kvm->slots_lock: kvm_commit_memory_region()
updates nr_memslots_dirty_logging and invokes
kvm_arch_commit_memory_region() under slots_lock, and every caller of
mmu_split_huge_pages() (mmu_split_memory_region() and
kvm_arch_mmu_enable_log_dirty_pt_masked() via GET/CLEAR_DIRTY_LOG or
dirty-ring reset) holds slots_lock across the entire split and top-up
loop. kvm_mmu_free_memory_cache() preserves gfp_zero (__GFP_ZERO) and
resets objects/capacity so subsequent dirty-logging passes top up
cleanly, and remains idempotent at VM teardown.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Bingyu.Xian <shanbeeyoo@gmail.com>
---
Tested on RV64 QEMU virt (-cpu rv64,h=true,sstc=true) with repeated
2M THP dirty-logging enable/split/disable/re-enable cycles and multi-slot
KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 (KVM_CLEAR_DIRTY_LOG) toggling and
memslot deletion; verified RV64 and RV32 W=1 builds.

 arch/riscv/kvm/mmu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 6b7fd567d..bbe1d30f4 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -253,6 +253,14 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
 
 		if (READ_ONCE(eager_page_split))
 			mmu_split_memory_region(kvm, new->id);
+	} else if (!atomic_read(&kvm->nr_memslots_dirty_logging)) {
+		/*
+		 * Release any leftover pages in the eager split cache once no
+		 * memslot has dirty logging enabled, rather than keeping them
+		 * allocated until VM teardown. All users of
+		 * pgd_split_page_cache are serialized by kvm->slots_lock.
+		 */
+		kvm_mmu_free_memory_cache(&kvm->arch.pgd_split_page_cache);
 	}
 }
 

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.34.1


