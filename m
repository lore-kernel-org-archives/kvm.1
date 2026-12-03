Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310836;
	b=klM62Zb9xr9UPhF7BNJT4kFr7OYu4v53F/rbxb7iTB5MGbDBOgxSnxGybKKJHF/q+AQp
	 59Nd2BDrJhpdu3mx5gdEJgZQaVp0AE2MG+jeaoaJhvEeanzAKEwtT9/obD4Z0Pnok0Pmp
	 lmB81iunfW5lX4Gr/EDlFZ3Aje9ez+Mw5nlQl9tmY/QA1++nHIrxU5xmCdxhH4UxHAb5j
	 gVy83ESQ8NkFRVRR493uhqRrKbsDGZodI+kkzdvTXfMOt08UXooSxjObMWGaL9rghfBim
	 PiYBUbWrjwsVx6EzTpmdN4w6O2VwJH5ZMvURlKLoaxVxeU1K28n0WIZY3lBhRe7HYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DLxuzt0HSyXi+xl6G8LgQOw93JiU1smsu0M+bK9EVvQ=;
	b=ZCax/+nwtc1EBx2e4B3TLL1XMTPdS6X8njihlLEIFg8w7L3s39jcxUPb7zxAhPhtrqka
	 kRMy0rIJeaE3mvYGoKALHYKMxNEwLC7aWlXz4JYgyw3j8gMJ1qv/SWohQ8UXw3o2eJlGV
	 3peJ/IS+gWGUeBpt3iObnBOLrVmvrKin32w8AExj2sCQMQ+A/HYMpz6EDQIf4Qn4mEJd7
	 LpwehTN9jp4PJb/kw8ZLy+N3vFGQPM3p3Ru66Yy2XF4ApGUgsYL0Ykso1UlnqTKoNTHb7
	 +lPhsLZDzPN/bhhw4OZEYu6xyndgmPbDG8ChmBrgyhFIgc0a9CJdb+FMVZDa5+uy3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Ycw/J3fR";
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7708C606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 15:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7708C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ycw/J3fR
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17b9759d2so27673955ad.3
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796310836; x=1796915636; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DLxuzt0HSyXi+xl6G8LgQOw93JiU1smsu0M+bK9EVvQ=;
        b=Ycw/J3fRfxdpEwggVyr2sJubjuntwbqqzrNCMP3ZhPjGM4ynBSZxpCitlwFaJtq6hG
         /5P59in2kwCxXZY+yrLK9IpesQpFte75c/UKEKACsitr2YaMNagir4GpGXm/OABCbrd2
         uULKpj9elAk7DmTG1Ubr7zKZd6MsIUUFzAI6l/nODeLMQyHLYbPW1cljlfYV50SjXlKY
         N1RLNmsth6x8fvt8xby3ifbKp6hVXfIQ8kQuTepIPRv0ELJiU3qwcG6Xrih/P5LyS45q
         SHk+KByMtV/glkC9NoKzWuw2Hn5y0X7KLPLCYddtuDHvsQR6gTeKBITivotkXZbyaWIk
         lIag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310836; x=1796915636;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLxuzt0HSyXi+xl6G8LgQOw93JiU1smsu0M+bK9EVvQ=;
        b=YQnrYJAekBiv9OoFxcuoGg0KZ6Env0zgN1x0FSqS7mzV1GoiVsZ6Kw7TTp1KvIiJGU
         LNaq/FumRNKmdnBRJpB+9qgSCms5FlcjXUGf4txo6hxmYUG0XC4u/qt20PrUhk74aJqY
         lQyObZOahOBsYD4F68l1hanlVdDctAHkRENA5hvJY9pj89YIHz69kaXzc5Tz3Dw7fI90
         ecw+6My2OQMGtBi2xge0CcejgkdC29UYnk1S/31F6vI7ycMXZp+/YkwAPoK5XDWP7hFb
         /90DVgM63lKFpei59UlyKir6+5oz6JLJu8dFPybZtQGyCThTmqzh1UyssW5m7x2U+U82
         yY7A==
X-Gm-Message-State: APuU4Z+VVliqhJrBnO8zlt3VWWlTJpQsNBiJxgYLDZyaxI1FwumU5Kny
	jPj/E4HChrTxIbXjBD9usREG0eaJNDXmRSkCiuUWVLOA5L0sWbIkH5CEuBdzKp/oKfkCBb37SQl
	MttKbmQ==
X-Received: from plse12.prod.google.com ([2002:a17:902:b78c:b0:2f0:3c6e:a74c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:41c2:b0:2dd:b795:9cb6
 with SMTP id d9443c01a7336-2f03f1cfad8mr479142925ad.21.1796310835461; Thu, 03
 Dec 2026 07:13:55 -0800 (PST)
Date: Thu, 3 Dec 2026 07:13:54 -0800
In-Reply-To: <179629562424.2309.16534864585011503528@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179628948570.2061.8987479680072097733@gmail.com> <179629562424.2309.16534864585011503528@gmail.com>
Message-ID: <axGHMlz7L4FQ_pi9@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2] KVM: x86/xen: defer timer event delivery on PREEMPT_RT
From: Sean Christopherson <seanjc@google.com>
To: Yang Luohan <ylh440104@gmail.com>
Cc: kvm@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 03, 2026, Yang Luohan wrote:
> xen_timer_callback() runs from an hrtimer, so it executes with interrupts
> disabled. It calls kvm_xen_set_evtchn_fast(), which acquires gpc->lock with
> read_lock_irqsave(). On PREEMPT_RT rwlock_t is a sleeping lock, and taking
> it in that context reports:
> 
>   BUG: sleeping function called from invalid context at
>        kernel/locking/spinlock_rt.c:248
>   in_atomic(): 1, irqs_disabled(): 1
>   kvm_xen_set_evtchn_fast
>   xen_timer_callback
> 
> The callback already handles -EWOULDBLOCK by recording the pending timer
> and raising KVM_REQ_UNBLOCK, and the delivery is then completed from
> vCPU context by kvm_xen_inject_timer_irqs(). On PREEMPT_RT, skip the
> fast path and let that deferred path run instead of taking a sleeping
> lock from hardirq context.
> 
> Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
> Signed-off-by: Yang Luohan <ylh440104@gmail.com>
> ---
>  arch/x86/kvm/xen.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
> index 6aa00f7..5440b96 100644
> --- a/arch/x86/kvm/xen.c
> +++ b/arch/x86/kvm/xen.c
> @@ -136,7 +136,11 @@ static enum hrtimer_restart xen_timer_callback(struct hrtimer *timer)
>  	e.port = vcpu->arch.xen.timer_virq;
>  	e.priority = KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
>  
> -	rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !preemptible())
> +		rc = -EWOULDBLOCK;
> +	else
> +		rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
> +

This is a long-known issue, and is being addressed by switching away from rwlocks
entirely.

Thanks!

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
