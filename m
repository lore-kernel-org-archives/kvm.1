Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289490;
	b=BF2nbxdXdfYFfrIXxaszwOpw33ApykdWqPXswrAQcNTfhg7aYOi4noPbOqnsHz13BgYx
	 nk9d++AnWy5rOYgwdN5mopWop2UJ9Qc0O1YkX0hneY8+UhxcdJ0Jn/kePBNgXy9/Auo6b
	 /bq247fBr2AIgBq3j26cLbsbc8AwU+ChT5hfNLIXHZQjxnyrEvIiFpaI6sDsQHg5ipWLP
	 0NXwD/PIHZmNumDHJg9wEGDoRdFyr7LsAXNcX0dWO5+Htr7ugDP2IZGf1I1dK5T8FlA46
	 x4IGuBR3/CXEeoamgmRp9EKJpuOeFSOV/tVFt//EUtewjkjHrXk6ctadBticdYeIXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LHmBbu7t+YGw+amGruOWVeb1iMhTpiWhtuoSnapZ3Ns=;
	b=F/q01Y6LPPa1SlXx3ueMLWX8IQyDhDtOds7NtxnIVnR5u1WiUshlZpbA9PAzaO+B/Rnt
	 4NP0ES5TqdyZ/f7dK4MtmIhC3X97vylRcsCeqR+N0rgjKKhuU0urveyI+T15vCATN27rr
	 JyfTe1MFWHlHLJ9TRFUCD7yX+evBJBotkXDeQnC7ZqF7kO4Y1vlyFEsfplSvnKd2yNG0d
	 wHkoeBa4w5ecrxczuIKmLb8QV52Q2nlPK9wmaS0i91lIIZaaKF8BeVp0Q7H6TSlnF8GiZ
	 C1ItJVvctdTxnUB8gMYiMrRurm0d1sdftyVcjswzBsd5WjQrRG3yHNQTNWc9rdMzYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnp2baSq;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED35D606A688
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 09:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED35D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnp2baSq
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4b563403c7eso3430490fac.1
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 01:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289489; x=1796894289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHmBbu7t+YGw+amGruOWVeb1iMhTpiWhtuoSnapZ3Ns=;
        b=cnp2baSqg+B7Ppl6HfD2cy4UTC5ipx5d78g8eZiuwji1tH52B1sq8DkdVAlqJkQAtj
         /3fIlCMTECYUUeaBjsWLwtQ5OMT5QIZIkAfzK3GzkZ/cHiEMtYl6VGeLbngU5N0emBMS
         SEDQf8yZyhUgSZS3ZYZzYr0gikKaFnxvmj/ujoyPk8z92IcLv96mebZgWSmAqsToDm0J
         BKztVyneB9XYBUApjiBidA7wjLNcm6t6AhMoitvXQClNvGQ4S77HUeHAC7XrqTDajMAl
         nKqzYvgBO/uC8K6zISinFbJg8G/rn53BADfrHZ3qtIaBAopaeym0IStoRoVoNPuixNW5
         shdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289489; x=1796894289;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LHmBbu7t+YGw+amGruOWVeb1iMhTpiWhtuoSnapZ3Ns=;
        b=DEF1i7OqhahYb+jz+F4SqmBS1o5yT6a7iRL4NBJ4/jlaheL6djnrQULGYkeL0eVQGe
         rQ9c8Qnh42NCCh80SoWMatVWRJIZv7UEosN4Zi1QxUXGblnwrp8zyRpCBVyXAtV9J/4y
         BC9zneh0gkk28R53lT0PjaffwG7XuowFaldZODSCD7kW8fVgLLGJCl/hG1oOjhqhJrva
         Wil+7nHUhedKapYBERzwxUT9+mIb5AIEozrs/5LCcb7W9XAFRH+jL/ZfDCP0UM/sf3ce
         26A6KGdMfqy82IXmYn7jTnklGa7RUjd7clgCs0AeHV5A+T+bNEv7YtERkpfdD1bfBosF
         5sEw==
X-Gm-Message-State: APuU4Z/5GBH3NLnLR9TXQdkM0TnIKjmf6LUMf0LEc95b2ZGk6vEnPkmn
	V6uKiHUcjKwO8NAlUvM/Ry67Xr5W3jK4h0R3DaXdX+BQhSLQayB5MsHKUE0oIvbTXF/AXyzT
X-Gm-Gg: AZFdTZewHVo8Cw9W6FL/NiqOakeiubYKzopLDpgilOEMXfFj8pbh8GKyLf18NC2pv7M
	+D9bDfvSwe76TZLznUAC27mG26oXPpzyOYey4QbHh1TFybi1v8BGS7vyE+Bk50UHzkwaT7EqWS3
	Y+Hsxo/UULghu8wX8zgZU+7v6VJeKgfbnKzzwkyYNVG5g6EMuf62tf/UwHrjuwrAA3/i3ArJ116
	oAt5Hd6RvFVnzVgGLRl77Yewn6QwiVPsyH1HwYqTrEYCtyADOrI4CaCbqubJoW/4xQqXb8LJwST
	Ba9hewI/b5KnEqma8ehIgTMl+044WTg3ZPoXjFf5ogqDoeFJpCFBdHPc1gGEK+/sdJyB9sjKaI6
	Bz5zKzdXCZ0aiCHDYPTDHPIKeXVi+0tobn2SfuB//D6dN+Q6qITmWP6N3a9o6F/UzrgAwWhXsYT
	tzw8/K4HxMpBZjLF4vlwP0/tiSWQW1DPQBXxoeXbFSk2agZJ8ekD4DchvqUti+SbsUBJomQpUX8
	lq2YAksYq/iNooeQs/p/bsofc7731uzxzeCGYGK68K5995GyxHx/FKHMHaC0fSiCGmS18WiFfuB
	atWiUm44m4PLWkekDMlBNTy0cA5Qa3xOFx3Xsbmwo7ySyo1HVzmpW5/UepTaQlCvONH3Q1QwBGb
	AnlPqD28jxxNsSGB5CHzMKb4n0ep2i8DYbOUN7EiR7Lx1nA1hN6e4U2NL9qb9r37zZ3ARMT4ZUE
	qybCSqjyp2U/JNTiJrqGZlWmoPcccW+dAbAkxkdUZFUIyO/MIJ4mKFqQASmjJTWzuurImMS0FQF
	oQB
X-Received: by 2002:a05:6871:4726:b0:4ba:70b5:3a90 with SMTP id 586e51a60fabf-4bc84d1d516mr40823155fac.47.1796289488920;
        Thu, 03 Dec 2026 01:18:08 -0800 (PST)
Received: from runnervm3lb7s.pgpdmehjyjsexppwlrypfdy0cg.gx.internal.cloudapp.net ([20.221.61.21])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5fc97bb2sm37196579fac.9.2026.12.03.01.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:18:07 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
To: kvm@vger.kernel.org
Cc: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86/xen: defer timer event delivery on PREEMPT_RT
Date: Thu, 03 Dec 2026 09:18:05 +0000
Message-ID: <179628948570.2061.8987479680072097733@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xen_timer_callback() runs from an hrtimer, so it executes with interrupts
disabled. It calls kvm_xen_set_evtchn_fast(), which acquires gpc->lock with
read_lock_irqsave(). On PREEMPT_RT rwlock_t is a sleeping lock, and taking
it in that context reports:

  BUG: sleeping function called from invalid context at
       kernel/locking/spinlock_rt.c:248
  in_atomic(): 1, irqs_disabled(): 1
  kvm_xen_set_evtchn_fast
  xen_timer_callback

The callback already handles -EWOULDBLOCK by recording the pending timer
and raising KVM_REQ_UNBLOCK, and the delivery is then completed from
vCPU context by kvm_xen_inject_timer_irqs(). On PREEMPT_RT, skip the
fast path and let that deferred path run instead of taking a sleeping
lock from hardirq context.

Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 arch/x86/kvm/xen.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 6aa00f7..5440b96 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -136,7 +136,11 @@ static enum hrtimer_restart xen_timer_callback(struct hrtimer *timer)
 	e.port = vcpu->arch.xen.timer_virq;
 	e.priority = KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
 
-	rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !preemptible())
+		rc = -EWOULDBLOCK;
+	else
+		rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
+
 	if (rc != -EWOULDBLOCK) {
 		vcpu->arch.xen.timer_expires = 0;
 		return HRTIMER_NORESTART;
-- 
2.43.0


