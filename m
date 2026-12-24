Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138055;
	b=Mp1P1Uhp7aisd3r3MSB2/ztOWOcPbTnGpZCllSggpWgjZdA7GRz1r1nXVVsywERVp6iQ
	 rhWUr4gOMvjxw1uUpAikZvsCc3xpCvxE1kJu1Mi24sG7oSK/fVENA12Ykdy18D3M722dn
	 ae1fGa0S9dGW7KqjGvpshn0CXDXCs5eSp4/Ro5sr1A/wbzNILG/ywpyhTujLHQ67MGZ5G
	 EcrEjAmwOt5EYQURE05/mvzA+vQCkawqtl1d7dttv1nY670bsDrQMiE1HuKsXUIiDHa/l
	 UiAoV/LvQ0R/y0dmFwO7Tc+FzOoIAQhPwhUQEQCuft4h+0hpEfSs5L7iMGREZYfp4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138055;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=FBRg/7pGjbjB3OyHsyCDA/sRNL56/ozuv4xBeuglx5c=;
	b=otwori+XpZ3uKQoLf3g31mTYW6X6bqErBjjhVquLsGiYCMqmRvct6otktekvcVpHlfpg
	 71+uoKSIApInjO02EP+5z7Ns9BkUiM+DKl7KsjDYmh4/boqS9sP1ZjpP6WSEirWPLX9dR
	 R/uS4ESXXG1ZUuHcOzx5AEo21hudoU1nTxgZ5SY8Bipsp7lNTH8UkQU/5sA/CpNJTQGDi
	 6fIk26NhgSvyu0sEhFRcravDBi7Sb7bXyJT+uVXrzznuSyRS8F/Uj7S3rSMJFfxh/T605
	 3pQb0bcQd+ime4jjbTYmSLEqdkJmV6H0sTJ8+lXW58WBj0v6bKfyFcEuFTzEWfV/2gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xrEX3Ahf;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CFD606A324;
	Thu, 24 Dec 2026 18:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CFD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xrEX3Ahf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 03DD84E41A97;
	Thu, 24 Dec 2026 18:47:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C2B8C608A0;
	Thu, 24 Dec 2026 18:47:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BA62B11550169;
	Thu, 24 Dec 2026 19:47:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138051; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FBRg/7pGjbjB3OyHsyCDA/sRNL56/ozuv4xBeuglx5c=;
	b=xrEX3AhfYUVJLQez7Ul6DdGsoiJOKZtyMgLS5NG6oSSbsRM9We5D0q0qwXR/eDVBoA36aA
	wvX0V6OQdxQgLlGaG8DyuqvPRTULCpmgBW8Ayrrhtx86LY/LziSxeOEuyY5KwEFZXdGHCG
	cPQfNbUOyB9CSGENBAz84mvkPx93zMi1ueL6siPoUnmSAVGxei5IhIzAHpdFfC1+QEcVWr
	bMNY1NKhGbjh+MVDifbm7wdAx+iLlSaHw/a0f1qqGVqiFpovVWjRQJurRvd5DAIvIiplof
	BWIzS5zP6gswp+fWnVfaBtfgK1kthecg4lTcHjK1Zp2giAzlOUw2MCRcsQfGrg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:46 +0100
Subject: [PATCH v2 16/33] MIPS: enable interrupts after TRACE_IRQS_ON in
 syscall_exit_work
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-rt-mips-preempt-rt-v2-16-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Paul Burton <paulburton@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

TRACE_IRQS_ON starts by disabling interrupts, as trace_hardirqs_on()
must be called that way. syscall_exit_work uses it after
local_irq_enable, so syscall_trace_leave() runs with interrupts
disabled if CONFIG_TRACE_IRQFLAGS=y. On PREEMPT_RT, it takes the
sighand->siglock sleeping lock through ptrace_notify().

Swap them, as is done on syscall entry.

Logs from QEMU emulating a Boston board:

    BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:48
    in_atomic(): 0, irqs_disabled(): 1, non_block: 0, pid: 145, name: fcsr64
    preempt_count: 0, expected: 0
    RCU nest depth: 0, expected: 0
    locks held by fcsr64/145: 1, on CPU#1:
     #0: a800000006d42358 (&sighand->siglock){+.+.}-{3:3}, at: ptrace_notify+0x44/0x90
    irq event stamp: 455
    hardirqs last  enabled at (455): [<ffffffff80d350dc>] _raw_spin_unlock_irqrestore+0x74/0x98
    hardirqs last disabled at (454): [<ffffffff80d34acc>] _raw_spin_lock_irqsave+0x84/0x90
    softirqs last  enabled at (0): [<ffffffff8014b938>] copy_process+0xa00/0x1fe8
    softirqs last disabled at (0): [<0000000000000000>] 0x0
    CPU: 1 UID: 0 PID: 145 Comm: fcsr64 Not tainted 7.4.0-rc3-00148-gf47fbdbad4fc #24 PREEMPT_RT
    Hardware name: img,boston
    Call Trace:
    [<ffffffff8011b284>] show_stack+0x5c/0x150
    [<ffffffff8010f84c>] dump_stack_lvl+0x90/0xf0
    [<ffffffff801999e4>] __might_resched+0x1ec/0x238
    [<ffffffff80d30968>] rt_spin_lock+0x68/0x298
    [<ffffffff8016a354>] ptrace_notify+0x44/0x90
    [<ffffffff80118e2c>] syscall_trace_leave+0x7c/0x270
    [<ffffffff80112f94>] syscall_exit_work+0x5c/0x64

Fixes: d8550860d910 ("MIPS: Fix IRQ tracing & lockdep when rescheduling")
Cc: Paul Burton <paulburton@kernel.org>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/entry.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/kernel/entry.S b/arch/mips/kernel/entry.S
index 891393626dc6..2864b650a156 100644
--- a/arch/mips/kernel/entry.S
+++ b/arch/mips/kernel/entry.S
@@ -161,9 +161,9 @@ syscall_exit_work:
 	li	t0, _TIF_WORK_SYSCALL_EXIT
 	and	t0, a2			# a2 is preloaded with TI_FLAGS
 	beqz	t0, work_pending	# trace bit set?
+	TRACE_IRQS_ON			# disables interrupts
 	local_irq_enable		# could let syscall_trace_leave()
 					# call schedule() instead
-	TRACE_IRQS_ON
 	move	a0, sp
 	jal	syscall_trace_leave
 	b	resume_userspace

-- 
2.56.1

