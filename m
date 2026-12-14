Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269765;
	b=Lj6rRwhxqkf3zYPMnLLA/S3V44MdR0+yCfJPxuLKE4Gqk8VrMB3g9qNewAZDinMp6k0e
	 3JDZ67RxfPGU88eqsSnbblWhSCkVMaB40nsmPiQTg2tPIN/tK3ViIpHkK9oKucUyXLXIE
	 V/ljBHB0C3/M4bN9fnPfX9eKXkSVvqPMgCKOk7Sk3gEjol68tWWMxKa+PiuSQ/K7atc0z
	 wpEcO6KxAxHdHSaAq5WtotO5LhQCIyqUWbcnzOy7Nv+2ltkXrRWfCWs9hm7Bh5uoeucLH
	 ba+v5FUfamBDPQjj4KOuW1SBLunFXnwnlccDCqQW89OVIkH0GoOvQzYL/rzt+wzYqAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
	b=YXCBPXmJyB2XIN6ZPwvGDgnnKEJUR3b5RFA1/U/h4fWZgx1U8qjAcw7KBWa1/zE/7kB4
	 3pdpYaZ0pmJX2hTGg90JTA+qbvfdAHgZitDfzDeSWHFO2qujRL7Grk/dA4n2KqqaaBqtx
	 ROqk3Jn9SHET0Dl59n4vlwj4p+UxDzAqKr8mpAqXZkniKpyujuhCkx7vw+CPnvjbCjYap
	 FsAGxL3tcB9ihcvW/CATx3UUsosR6CgvC3A/mXZ13+mFbUvnXjYdxWh8pa7i2aNtwFbEl
	 BJMtcGYA7aaq2u4AzEvwYfsICPDQeP5xfyvXNiGGUaB7DRnE9KavezqfiZbj9BxdQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mbCJT4Ls;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60881606A329
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 17:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60881606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mbCJT4Ls
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4838574a91.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797269765; x=1797874565; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
        b=mbCJT4LsX+vuSNLxdxHI1cqv2s3hYj5qMPwj84Q4ffpKIusW5P4Zo8EechokHuENRM
         vBFwydC+Oy1vfZWxK67cmPnac8BaDMGEzNt8Rqk2MxZkh0JkILXVGxk7kccvQREllBLD
         GArHWyW5i2su63/WuPXIWpFkYf2v5hDf5kMZeofkOu0lj+Q5ccfYsW2w8ctbOwCkdIBD
         1cguIUxWXE+GRxcSigHJlp9DDcjgtnTWTAINLzJlsplbl4tBg/iPUS+e0HXWnlsgWKyd
         4P8eyvmGvPtjuoEJPAZV06t82rmkzXDfA/5cjTbFwedZgT1Wfnrs9cNLPgWwwaS+h2uN
         LPUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269765; x=1797874565;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
        b=bEJfNynuvFFmbXLZKkhk4+kXaLykr/r2urvTzvuGKt8pZsusFOE9WhICNd3sjlGzDJ
         mdCOXcr+F2l8DQYFkHhwzg50XHtD/wCl9Yk0cdCxeaI809qxtWHqYBIxMjFGdSxhP23w
         0Lh5JCJYnMBb+0I/EDw0KOoPABVGcBYLxBs/I1NB212nNwpHLlMclqo2KnSJuUjkXYfN
         wq2CG/BNS5G8Heb/kf5RJm8sMgAkXgQnPuzS8D3ufZ+Qoqy5rDoQI4zWkutpgiPPiIew
         JcqcV3R5u+qjj8QSRTAd5ibH64ZqebxBAB/MO9E/qANU9UPyKq1OkxbsT1d+6pr/Tf0K
         0mog==
X-Forwarded-Encrypted: i=1; AL+hErFZ/XITCsCcNSX8z/D+Lc0MsRzT9UtCS6k/qKm79HlCfM+DEeKjpiE0wdv1eRtCzlXZpLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzvdhrof2dhkJfpz6/1rnWZRaGBBv74YCZgeg3wreQQQm50M45
	XOi7qEN9MWIrJFLGeE1w8ZpqqJA7D8vS7FOc4cgLZ9Ov6YRe2g4d17ExKfjBTKw98DdaZ5uq7pE
	VBgV+Eg==
X-Received: from pjbcx12.prod.google.com ([2002:a17:90a:fd8c:b0:3b3:f7b5:a10a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c4d:b0:3ad:ce24:acfa
 with SMTP id 98e67ed59e1d1-3b8e9fdd24emr5161800a91.20.1797269764483; Mon, 14
 Dec 2026 09:36:04 -0800 (PST)
Date: Mon, 14 Dec 2026 09:36:03 -0800
In-Reply-To: <20261213-kvm-xen-use-soft-hrtimer-mode-v1-1-365020da8258@yandex.ru>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213-kvm-xen-use-soft-hrtimer-mode-v1-1-365020da8258@yandex.ru>
Message-ID: <ayApA6-nKP1-0t-u@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Use HRTIMER_MODE_ABS for Xen timer
From: Sean Christopherson <seanjc@google.com>
To: Slava Birin <slavabirin1@yandex.ru>
Cc: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Sun, Dec 13, 2026, Slava Birin wrote:
> xen_timer_callback() calls kvm_xen_set_evtchn_fast(), which acquires
> gpc->lock via read_lock_irqsave(). Under PREEMPT_RT, rwlock_t is a
> sleeping lock and cannot be acquired from hardirq context, triggering:
> 
>   BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
> 
> Use HRTIMER_MODE_ABS instead of HRTIMER_MODE_ABS_HARD so that the timer
> callback runs in softirq context on PREEMPT_RT (matching the Hyper-V
> stimer and PIT timers), while preserving hardirq execution on non-RT
> kernels.

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
