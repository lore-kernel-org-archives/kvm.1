Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295627;
	b=jBz26q9hvt4cTz+6X3o3WmO1JY5vu4S6Imtw+Gn0RZPaa1zAHUgpt4kdQw1osHoiYF5i
	 inmCe0+83ADHktR57gKERYxGvJ8gnIpla62+LjgXPXPPEMgqENlX9HnX4pRbol6pdc/uX
	 27zVqq/YSclP6322BAg75rAFRrUuqegNnmJVSxOWe7XCG86lLkrBTk+9ZiUtlxCJ24Nou
	 H80/Dg4E21g3FLUvYLuuciiB98igcySLpwzWi5wg4fcjK5D1B30zLUGAsj1vsYAfnzhV3
	 oRc7FyovyDM7S2QDrDgFXidZgxEa73IP84LH3QGatM/GVsUZU1WvaAfpWM2W8Pn8LsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6pWyNgLFf46VDcQWxJA9tW4FmZUHIkJ7UjX/wBaPZ7A=;
	b=wh3U9gwVyiivUJmM3+z5gMnM7h+6eDrsvbnRgnoSfng1y34EDiQH0KKo2RCXQ1TSJnVR
	 /uLvd7zti/HfFN9VYJA5PZoYA38+EdZLRLvrINBXDTU7e8k4LurCf02rx6nNt793v5dd0
	 6QFaezgB8RwBoaxg30qbSAPcPGBx++sJfELa5oK6QzzgtnPBko0u+QGELS5zPapQy2eCP
	 FTvWl7SXPqRgQ5PJHtQg/Gc7v/kcN+VcnyiMV++36rA9G8/hZmlWS/4MzTOaZ+MMqamaS
	 q6W50y89XQQXt+km5JH6k8QojOhJbDySMBx19O9CLsNNA1tNHKk6RNHIZU95C7TwWfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOHGiQpo;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0C1606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 11:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOHGiQpo
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb9f760337so468690a12.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 03:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295627; x=1796900427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6pWyNgLFf46VDcQWxJA9tW4FmZUHIkJ7UjX/wBaPZ7A=;
        b=KOHGiQpopGyR+NEIK9Mqty0vQEAdepBDvtYNQRv+6VYYkVAHCBT3ndvnwfD8ekFyfG
         789lksq6puTeoCYLCNqdLTEeyP6SdXJ2KGo50yR0+G8oTQhQlV5ery6a4WCMnySg+QwH
         IaNdKNk6p1GQUdGANzJ6d0z5/kMhObWNDX7IEBeV0EBF6ovt5nQao3ALbbnX7AiLRrxw
         CMIvTrL2yMF0neSETAGB/1ORPR7FOuipkplLYUB7ulmKs1LpnuiT8NQPy4rFio4n57qS
         cCxGQDLNwwteQacrCgkOUGeI0VaGf4YI8jDm5vG2ySuzr0dyu6pP3o5px3riVpeJXJqe
         FeLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295627; x=1796900427;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6pWyNgLFf46VDcQWxJA9tW4FmZUHIkJ7UjX/wBaPZ7A=;
        b=NhiXJ63Aw7SZeCC9ePf159/XxAPYlZyBjQ9pt21E5wLDNodwirecx/qDiMleXgbaWA
         jywH49GYvhgpqW1Mc4pCe1llWR38OXDBQeqRWcfIUbBrLtfLZVmpJjhvYKuikxhp+l5O
         t3pm5GusCSl1YZGlyG6+Az/Z6gbF7PjNYbjn0n2gwv/oU6QGPq69gIHKPNeUjLZpJ9sD
         j/jPVYEGiLn0idPiLFEZGzgjuTXKDqxYrCCLdwoeoUL9XPC1mYF4HuBTyvINkfJD+IJZ
         mYXXmUCFdA6bzwx56cKbjkw+CBLd9RX0QmuVrvvvYi3mwcgLlkhFeetfJTGJXPtpshqA
         /fXA==
X-Gm-Message-State: APuU4Z/N145Whr598vsOHYjJhzixMY92VMOfoC1zbXSlOB92Y60FYgKM
	NB4cH2OAqSuU9DTnB8kqKdpKzEU7hKZIuVLpNDcUlGLuOn1QEDSf8AEOPzhrjjMLGgOnaNpD
X-Gm-Gg: AZFdTZeb4wyh1QvylcPeUwFwT8atGqw1kgHzXXkrR8O5VIvU3OttfhxUx42YqL551CO
	7dcaX19g1IEdhof14UhOuR75ZlPcjUg8JN2p/8FNLkewiBbS7SQuoyYREGlWE/OWKn6M4lBRgAR
	K6IHdm0nEYUUo2PdCGCASgWcdR3BQXzI/rOAeG4f8GN53AkaDLMm35oKBXZ8N6xwJ0cTbrxGUCy
	+bEnGRfZHBx6R35XjNb7BPCuqPHzDncdnr+/lcWKidwBejn0UUyXabLFV1/Aoxg8K1vKQT4odUS
	mQfL3JtGN3exlf89ZOeZaCLJ/z+XLMbek4uszeH2Hwq0tPl5DU3EKhxPcv2xjDIe97VcTiF6zKs
	pMaKczXE+SLvlyrJa8WIbj8O5bJ2VE1eB15yeeX8UerTHQZnCjCgKwNiCBodwo4poAyAO03nbN3
	PHrGLFTsVwIt795lBGGp2Yk7I6DnQzmGthk7SpAUt7aAxtSZ3y4/vR6BCiJHgXoVbNzzxard0yl
	ofhZY3A3+F3TEqu5ltpJ8HTPTSLKpQsuUn1ACsy8jCSEIB6xUIfrsRzIBtZPvOn4/ynZcV5cByT
	TmJZ50FIoM3iloE4XB7Dvo1JHiM2MMtmrZ3AWHKii31wr+Q4jeqz3GTV+3zYbsORUdzZjrviVaF
	zwHoTS5tHz1CDE35YN/7UNggcNvrU9eoO2Jd3vcSOlDT24+0hOIoHWlVAiaT/shl68U4VlgO4FR
	a96WaLahLFxFpb2BiviOhxBMyO07zGuOYE0A7hdWS3Y1yxij9inbSzhPkxfYPfAq0BwV2oc0DkZ
	jRgLFI=
X-Received: by 2002:a05:6a21:3416:b0:3dd:a196:ffcf with SMTP id adf61e73a8af0-413f7f95489mr1382451637.31.1796295626377;
        Thu, 03 Dec 2026 03:00:26 -0800 (PST)
Received: from runnervm5g69j.i3usmqhibm1eljp2oaytz3rkbh.dx.internal.cloudapp.net ([172.184.211.38])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm23805732b3a.28.2026.12.03.03.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:00:25 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
To: kvm@vger.kernel.org
Cc: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2] KVM: x86/xen: defer timer event delivery on PREEMPT_RT
Date: Thu, 03 Dec 2026 11:00:24 +0000
Message-ID: <179629562424.2309.16534864585011503528@gmail.com>
In-Reply-To: <179628948570.2061.8987479680072097733@gmail.com>
References: <179628948570.2061.8987479680072097733@gmail.com>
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

Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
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


