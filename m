Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091521;
	b=HAmtgv1HNc+amzfJDcr2p3o4j99gXR3N+vc/NYf6dfArsrM7vEGHMwMxai6t8ECAUEEj
	 qdxUTot1sBDnX9UXGRc7hz0eM1qoeQFkpJpEYllFo+GV3+6QJ8EAhrxsYVg6M7J+u6Gzb
	 cx5sLg40IM9CBLK31vdXng6gA8rVmFYsiJiV+GDAPpNu5Jj6vb42bS4X6d61kFOvmQr6b
	 hdsqy8BpLhY3P49mv7mxI6HM6cZm4waDMAiGMo27SIY+FSYgZrNwEtTGbuyTZejzBnSMy
	 WjAps8X1x9eviMtdNKDrUmBDGf/BYWDmGuhwWK6v44FViFXkwYDRLJxB0oqPMQ0GhEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o84ErMjTSJqoq6+GzuxcpkQe3e97PSV1xR/z3LysY5U=;
	b=3UeEUXKOZ7GP+WjJsCafRTietZ4QY6yN0iAhvgnDmWDjNH4pFEE7E0Fgo2oRt93nN64o
	 XXLHd0AUUgvG9ODAhJOHdQEtLkLa0828ch5BXtA4NaNWlSY8XH5YELLUCFWBR3fE2pk4U
	 dNaKUyaxNTGbcw0OknpJ4dTJWHTNxblOwtmB8pJTxNy1EZzUNQJKSC2yAJxqrcHgEjK/X
	 jzyH2lrU5yBn8VUWW3EDhHMKIbxXbqQQzxJvBK/u8M7dKLj4QNB5HLLVkeUktN8UstuWK
	 hCM2QIWkMA6nW9LvbB9d7L+c6wFBO7FMoVKf6jto8BY4NcCJNUkE+CyNoCb8Vta3/Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xh382IYa;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED5E606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 05:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xh382IYa
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso5050527eec.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 21:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091520; x=1798696320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o84ErMjTSJqoq6+GzuxcpkQe3e97PSV1xR/z3LysY5U=;
        b=xh382IYaq4DMxMhlh1+i8BReQUtRQioUwXz4ZKLC7QzbtVA9pGeMHOqiD3TI7yCyLo
         HQu8egVNaqjitGxeCB1WQaEpfXFNroDRT/vc8BHNQs7IbkHHWeElvcPTskYhpjLi/Hmw
         taJPpOux4OBEaX3ILHvMz9HBueIJafLz96JGc61VXoTKCWejy7V6ABkwU8dDzejUCmRl
         2CDyd2HW6KB7ryrb/n2VVY0RuvR8PwefB3BcjQtvW6cIX9OaejIPAd5v16HBL4mNTJq9
         pjK5I2+NDUHUvuR2LH5nPVI7Yjkjf/XY2Dkn7lwjtVwD08MzGenubOHd7WOcadSLV8e+
         vruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091520; x=1798696320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=o84ErMjTSJqoq6+GzuxcpkQe3e97PSV1xR/z3LysY5U=;
        b=0l0ZoZudcFdbYr3bg14Yvm2LVso0vp+XSRZQiqYzkFEBZRsXUzb8hF40weX78k+nOA
         yvDztqma8lkqB+2k2gnLuwooak2c2dnGIplatqJiSZg3beLiUahYgK8AOilfAL/y7lvS
         x1nVCLFhTX7kcba2XQju62BvM2tgvCWn4OiEjUzpXEYYZ8zyo2z2F56GacrmQ3UMkQTv
         1xnnpE+Urkbfr8mnBIZzUtC63ejVlE/EztF9OiKqQZJ1v6aN7FCnWcdC8Z93LD7NKt4R
         qGX/lgRUsbnnJWmXixjzXRLjWlOdvCBZdh6apxjSpKY/EHwoYybeGy7sgISzEWjd95Z/
         Rndw==
X-Forwarded-Encrypted: i=1; AL+hErHApEnuZwayBgAmjZEqOB8J9B15Yx8E0xivCKeXowcLRWW0zN/pBvfOahMqQHf+FTEHokA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi1TFY4Latoi18gdCd3NymdVSlT04yQtvc7WTUqlGT2q7GOnnS
	1eUaN3KhYzhBNyq6VDidN5lvBcwG7OpuNlYCevPzq/nhyhUK3XGSQNca
X-Gm-Gg: AZFdTZepPBVq7oXgtzPVSTgRXynTjbqsOQ9Et5WLEUrcTV2T/TCDedkfrsOrpvq+mN/
	YrqgnB+jztbCccWvLE6Ydd+UvEYRtfz3J+UyvyJWcerTyvBY/ZlAW+xBpLwyBYSkiFNx759ZgYN
	FKNAGOGM+gvl9ek7pC0YZrXn54KnoVK90ANoHrMg4DLjkVirkmu3j1m5lZtsQeds7ocHqitYGv0
	PDeodw35pmRnUl81PjipIsvc9Z4TSfx8ZwJ1du7pZlTLmvD8MyOaCXxsBF7XFRz8Q6tFCPBY472
	rtaxKK+hAD4MpOEvK1iPFd+m0ZPvtolTUpjbin4PNWPU7W+658a8k7gZCgnSsArBmGVn+U+H39E
	Ai3JwWWCdRHXssZF7oxQ2xoY0I6YwcyLLOzeD7M4AL47WtyAJHT1TLBxXQo5lptzx3USHPSjaBd
	YNOUlWG06y92ee5bKbVVEbIeVOCRAOv3G8Oh4A+c5NdJ+v2ZJU/hAJRnBd43eRbm4HowCITpXbU
	4z833rbiezbb3/UDn7ExkymcfnqzoZUYUOMhZnlsYqmJWXrSWoG4Fz6opcdST6HzVnmdntfEZLp
	lOBBJycn3JrSpJERxoO6KkuhsqbwWWYXcmCP1oLDspwN0rQ5O48cyGIQNLygfgHPQ6KxK9Ir1nb
	yiqV42yxFrE1h6Ib0+8cE2qg1bXw=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10239354eec.7.1798091520300;
        Wed, 23 Dec 2026 21:52:00 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm279565eec.27.2026.12.23.21.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:51:59 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	yeoreum.yun@arm.com,
	bwiedemann@suse.de,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org
Subject: [PATCH V5 2/2] powerpc: Support for generic TIF bits
Date: Thu, 24 Dec 2026 11:21:38 +0530
Message-ID: <20261224055138.2742845-3-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224055138.2742845-1-mkchauras@gmail.com>
References: <20261224055138.2742845-1-mkchauras@gmail.com>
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

powerpc already uses GENERIC_ENTRY, but defines its own thread_info flag
bit numbers, which conflicts with the layout in
include/asm-generic/thread_info_tif.h.

Select HAVE_GENERIC_TIF_BITS and include <asm-generic/thread_info_tif.h>
for the arch-independent bits. HAVE_TIF_NEED_RESCHED_LAZY and
HAVE_TIF_POLLING_NRFLAG are defined to get TIF_NEED_RESCHED_LAZY and
TIF_POLLING_NRFLAG from the generic header. The powerpc-private bits
(TIF_RESTORE_TM, TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR,
TIF_EMULATE_STACK_STORE, TIF_ELF2ABI, TIF_32BIT) are renumbered to start
at bit 16, which the generic header reserves for architecture use.
TIF_MEMDIE is now provided by the generic header as well.
No assembly code in arch/powerpc refers to these bits.

This also provides:

  - a dedicated TIF_RSEQ bit, so RSEQ work is only done when the bit is
    set instead of aliasing TIF_NOTIFY_RESUME and forcing the slow path
    on every return to user for RSEQ-registered threads.
  - RSEQ_SLICE_EXTENSION, which depends on HAVE_GENERIC_TIF_BITS.
  - HRTIMER_REARM_DEFERRED, which depends on HAVE_GENERIC_TIF_BITS and
    is enabled by default once its dependencies are met.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * Boot and basic workload testing shows no regression

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 36 +++++++++-----------------
 2 files changed, 13 insertions(+), 24 deletions(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index 42ae97b0d16d..b51ad7d47980 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -262,6 +262,7 @@ config PPC
 	select HAVE_FUNCTION_GRAPH_TRACER
 	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC_IS_GCC))
 	select HAVE_GCC_PLUGINS
+	select HAVE_GENERIC_TIF_BITS
 	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
 	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
 	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)
diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
index 8ea422efcff3..ffc97d27d338 100644
--- a/arch/powerpc/include/asm/thread_info.h
+++ b/arch/powerpc/include/asm/thread_info.h
@@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
 
 #endif /* __ASSEMBLER__ */
 
+#define HAVE_TIF_NEED_RESCHED_LAZY
+#define HAVE_TIF_POLLING_NRFLAG
+
+#include <asm-generic/thread_info_tif.h>
+
 /*
  * thread information flag bit numbers
  */
-#define TIF_SIGPENDING		1	/* signal pending */
-#define TIF_NEED_RESCHED	2	/* rescheduling necessary */
-#define TIF_NOTIFY_SIGNAL	3	/* signal notifications exist */
-#define TIF_RESTORE_TM		5	/* need to restore TM FP/VEC/VSX */
-#define TIF_PATCH_PENDING	6	/* pending live patching update */
-#define TIF_SINGLESTEP		8	/* singlestepping active */
-#define TIF_NEED_RESCHED_LAZY	9       /* Scheduler driven lazy preemption */
-#define TIF_RESTOREALL		11	/* Restore all regs (implies NOERROR) */
-#define TIF_NOERROR		12	/* Force successful syscall return */
-#define TIF_NOTIFY_RESUME	13	/* callback before returning to user */
-#define TIF_UPROBE		14	/* breakpointed or single-stepping */
-#define TIF_EMULATE_STACK_STORE	16	/* Is an instruction emulation
+#define TIF_RESTORE_TM		16	/* need to restore TM FP/VEC/VSX */
+#define TIF_SINGLESTEP		17	/* singlestepping active */
+#define TIF_RESTOREALL		18	/* Restore all regs (implies NOERROR) */
+#define TIF_NOERROR		19	/* Force successful syscall return */
+#define TIF_EMULATE_STACK_STORE	20	/* Is an instruction emulation
 						for stack store? */
-#define TIF_MEMDIE		17	/* is terminating due to OOM killer */
 #if defined(CONFIG_PPC64)
-#define TIF_ELF2ABI		18	/* function descriptors must die! */
+#define TIF_ELF2ABI		21	/* function descriptors must die! */
 #endif
-#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
-#define TIF_32BIT		20	/* 32 bit binary */
+#define TIF_32BIT		22	/* 32 bit binary */
 
 /* as above, but as bit values */
-#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
-#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
-#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
-#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
-#define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
 #define _TIF_32BIT		(1<<TIF_32BIT)
 #define _TIF_RESTORE_TM		(1<<TIF_RESTORE_TM)
-#define _TIF_PATCH_PENDING	(1<<TIF_PATCH_PENDING)
 #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
 #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
 #define _TIF_NOERROR		(1<<TIF_NOERROR)
-#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
-#define _TIF_UPROBE		(1<<TIF_UPROBE)
 #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)
 
 #define _TIF_USER_WORK_MASK	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | \
-- 
2.56.1

