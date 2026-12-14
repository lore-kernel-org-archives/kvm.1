Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269733;
	b=vFIVwz3xDvLpBIblmriHl+CNU7gZmDq2+CZn++3qnt2+Q0LTNLZITC3dk6JPkcuGNd3/
	 0iiZOIDGNibMTYv+/+3RMhdfec5bzPupGHBlh4vRJKK6S5RIgGSyUEhuGWBZjM8hIWtJA
	 LW9OIXbyqpVhENQD+3KBs2yxid5u2JYChqBhaknJJ6sAR4s82zECW3GdNil0FMfPPclv0
	 86WSFvyJpvh6BvbHs7+kR91ofs/WnomXP5jOjq7Jc6rn3IshpM/y9wE3kOpU7eXn4TtgC
	 G51XmmrLfyNJG4DOKv8xepTWHuBVts492kwbIndN6/s9A2x4P/8aNk+ytaUElWwjp/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M4Rl+i2xAy2oKRLuf/EayCP7uFGri5q03ZVd6J0LojQ=;
	b=2QG5redf6CjzTYz3riTuVF3v7OdDrCyeSj8GrTDjTauP4hHvAVMfh17pMaqRnVmlf/al
	 aRxvWpiWVQpJQiSuQFPMVZfKwmT0li3kq/nCEAA+WTyHurQUK4Dyj2QjzViWJYLPsEcZ/
	 5wtv0jlED1iv7+v8f7DhcdDusIbBINiMVequIynvwYdg2mhTSwZZXOs1vQQewlkDtpdpD
	 784JD6sgVP4gBmQdpitlnJwPnSU8brqCs3UQsERV/eQPHQom8bdZld+uVnnJECnhuIhfH
	 iPgW0rcEauibQR69nXm2q2mY/m9LNc8wY/OkS68VleyvVplvSSNlmCN0T0seZwNuySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IXXivbOe;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B41606A329
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 17:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B41606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IXXivbOe
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f398eed127so45601655ad.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797269732; x=1797874532; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4Rl+i2xAy2oKRLuf/EayCP7uFGri5q03ZVd6J0LojQ=;
        b=IXXivbOeCWbWYDs3YXxu0dpO2qmuB9jsC1nzgbyDEEN5ZqauWy0whi3sIvFvOsgWn2
         zG1w/T7LMb1Hx1OdqwAwwaAv9wntP7vhS/fjMpxzeIe0YPkD0MwSuPbF8vIdd69ncvP7
         z3wB1sC5d6yGZFQaVIxGwcth/eNj20a+hAnO0zX3EaI+TqHE6safRUrkUfwRoVaRMoAI
         XGfnG27TQmGvOu7wcfH3LpXTt0sMevwFSh8RyHXcnmD/mGrXpjX0cA0p1hrUwVzt4NG+
         W0j2GkhFVokEMgD63uRrUr9tSYl9xy/F1o1Csz2ODnuCz5xEKd03LtrBFXoKzkHnMhiO
         l3bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269732; x=1797874532;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4Rl+i2xAy2oKRLuf/EayCP7uFGri5q03ZVd6J0LojQ=;
        b=NVoT8llwGQi0+r6zjPqV8oEddKtDLK15S88/L4gd/TgF6UXuCrXWNUnBG+gaDRHFnW
         S/QrCzqVT7300Fol04AkmUhOAULpIcrh1NNDI0T0wXD+roG/UYlANUqAJzZrVq6k1TYf
         8Kq44wXWUyv7AztG8o7+BEVUkyNr59v3xwmhhWFqqZ1jlXRel/xWCy8os9/zr5OEa5Jg
         GBCZPEq/KfprW04TwnKPoVx85mzIZhkUdwFJDD8+IUVxz50eolWwWKaNTNr3aTaj6lgx
         3ngHXv3ZbNOfpotAIeEG4G0JxVUK96az4gQWTl7u/zL8Ki6DzVoSe3UXu5e5k+NvObNg
         D7OA==
X-Forwarded-Encrypted: i=1; AL+hErGdRzChtSUJF3vuV/5rabWfcKprxEY6nq2ZIoQX7DKyJsgVTim9aRCjmAl/lhQ2QtGvTmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfhVp6yBWfKJpLlsqgYVi34nGa1WEAyEsQTvcOFxA+89PulF6G
	HrEmk4HBmzNR9QzOw8GZg8IAWClbkmasFcWvSlklhGiRiUt7EFsKU0Oh/+PCXdPKESnk8FkNBcO
	uYWk+Zg==
X-Received: from plhn5.prod.google.com ([2002:a17:903:1105:b0:2f0:3fc0:c08])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:37c6:b0:3b3:ec88:72a6
 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr5542952a91.3.1797269731547; Mon, 14
 Dec 2026 09:35:31 -0800 (PST)
Date: Mon, 14 Dec 2026 09:35:30 -0800
In-Reply-To: <20261213050834.89030-1-rkun422@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213050834.89030-1-rkun422@gmail.com>
Message-ID: <ayAo4rEjNxcpJNa4@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Don't use the fast path for timer delivery
 on PREEMPT_RT
From: Sean Christopherson <seanjc@google.com>
To: "YuKun.Song" <rkun422@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, David Woodhouse <dwmw2@infradead.org>, 
	Paul Durrant <paul@xen.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Sun, Dec 13, 2026, YuKun.Song wrote:
> The Xen timer is a hard hrtimer (HRTIMER_MODE_ABS_HARD), so
> xen_timer_callback() runs in hardirq context even on PREEMPT_RT. Since
> commit 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer
> delivery") the callback calls kvm_xen_set_evtchn_fast(), which takes
> gpc->lock with read_lock_irqsave(). gpc->lock is an rwlock_t, which is a
> sleeping lock on PREEMPT_RT, so arming a Xen vCPU timer is enough to
> trigger:
> 
>   BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
>   ...
>   [ BUG: Invalid wait context ]
>   swapper/0/0 is trying to lock:
>    (&gpc->lock){....}-{3:3}, at: kvm_xen_set_evtchn_fast
>   context-{2:2}
>   Call Trace:
>    <IRQ>
>    rt_read_lock
>    kvm_xen_set_evtchn_fast
>    xen_timer_callback
>    __hrtimer_run_queues
>    hrtimer_interrupt
> 
> On PREEMPT_RT, treat the fast path as having returned -EWOULDBLOCK, so
> the callback takes the existing deferred path: it bumps timer_pending
> and kicks the vCPU, which delivers the event from
> kvm_xen_inject_timer_irqs() in process context. This is what the
> callback did before the commit above. The timer still expires at the
> same time; only the delivery moves to the vCPU. Non-RT kernels are not
> affected.
> 
> Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
> Cc: stable@vger.kernel.org
> Reported-by: syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee
> Signed-off-by: YuKun.Song <rkun422@gmail.com>
> ---
> Tested on mainline 007722b8211f with the syzbot PREEMPT_RT config and
> the syzbot C reproducer, in QEMU/KVM with nested VMX and
> "-cpu host,+invtsc" (KVM refuses to load on PREEMPT_RT without a
> constant TSC). Without the patch, 3 of 4 VMs hit the splat about one
> second after the reproducer starts. With the patch, 4 VMs ran the
> reproducer for 15 minutes each (about 22,700 runs per VM) with no splat.

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
