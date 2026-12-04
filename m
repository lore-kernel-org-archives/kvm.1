Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407283;
	b=kxxvbXYx7fbsNI5XeEjUNlA549xqch36na2+Wb+IGl5lJnlBOqMRjuhwigI+cdbaYINJ
	 4kVfGXR3sp2pkg3P9gW0LY7MZg8PAn5FnCfJN+Tri7Lf6uUbScSS2E8wWUttsHyioj7pU
	 0I2CqqbI8HiyPcRT50ImrfxdZ0NFL7YwgfwsE7kO0ujQkSfP3YpN7W697i/niZK3OyzBq
	 8T058fKVbOb5UW+jf6BLfc6mwgsbZJrRILB0TUgM/k7wITGISs/Ca1nCuOdIRf/IVDBfG
	 qvtreiAE1ADxvWH7tG5EHFg4wCWvoAI0jT72AeKDKaTGfM6kTFCEmJ8OrgyF1ckctzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407283;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=M4JB+UKp9o5CWNTYvXIbrvEeNvmbuE2QRlnmQst765E=;
	b=bqXBs9WZTq5owZFsxhRcWdzt1/GmW2DSxUVP1CtbPXn/8mYzLLqXP8nIeENboC6l4MVN
	 o/s5pMxC7Q/YSDiH4EGO7+R8EF5BOpHY6n/CUwTE8srU6PQf0Fb91Ox2/IGDdMTiOZY2c
	 tj8JC+haM6Ay0qc5geClGFk0xk/SXBoA+EzxbBLiW7FElXZW+ihpFBC6hjw5KYnn4anGD
	 VCi4ksiA/Yx/hwlHDDh9goVsncKtYvXBvD9M+Ze+0+pSQVZVGtm+Nd7nsy86xuTu9idqL
	 3DxlNVOy3Ohsbt05aaufNnrZPeAxoA6SxC4Tc/++c6lPMMR27KWhhmbRvcWGVWTtstw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TAX0soYy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF9460A2601
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF9460A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TAX0soYy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407282;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M4JB+UKp9o5CWNTYvXIbrvEeNvmbuE2QRlnmQst765E=;
	b=TAX0soYym8RfyR5vBXcsKHFhcyJ+Zl4PPZ/vP+4T2i29RtrkwX7elUoVi7j8PdCQ1LYNFD
	foDnAuythA06Wbfg64TYsjttUxDRSULO1o7gJTdlDwe+2MN9ZHgXNyQKPOIO1toottjSuQ
	AMRjayxXuhNl4or+Q/XfnYDro37omYc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-569-045eE6_1PHagyMhj2il67Q-1; Fri,
 4 Dec 2026 18:01:17 +0000
X-MC-Unique: 045eE6_1PHagyMhj2il67Q-1
X-Mimecast-MFC-AGG-ID: 045eE6_1PHagyMhj2il67Q_1796407275
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 23856192EF64;
	Fri,  4 Dec 2026 18:01:11 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 72CD01955E80;
	Fri,  4 Dec 2026 18:01:09 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Stefan Teodorescu <fane@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	stable@vger.kernel.org
Subject: [PATCH 6.18.y 05/17] KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC
Date: Fri,  4 Dec 2026 19:00:47 +0100
Message-ID: <20261204180059.2165490-6-pbonzini@redhat.com>
In-Reply-To: <20261204180059.2165490-1-pbonzini@redhat.com>
References: <20261204180059.2165490-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit c876175f4bb87e3e19c6ecdf9b67beb895fe8bda ]

Reset all of the local APIC timer's metadata that's tied to the current
state of the timer on INIT (and RESET) and KVM_SET_LAPIC, *except* for the
TSC deadline when doing KVM_SET_LAPIC, as kvm_timer.tscdeadline subtly
holds/tracks the value of MSR_IA32_TSC_DEADLINE and isn't computed by
__start_apic_timer().  In particular, leaving the target expiration as-is
allows a misbehaving guest to induce a divide error by overflowing a u64.

After INIT (or RESET), the divide count register is '0', which translates
to an actual divisor of '2'.  The other divisors are 1, 4, 8, 16, 32, 64,
and 128, so the guest can scale the target_expiration from 2x-64x after
every INIT (or cut it in half, but that's uninteresting).  After enough
multiplications, things go kablooie.  E.g. setting the target_expiration
to -1u (TMICT is a 32-bit value) and then scaling by 64x via a divisor
of 128 generates a #DE after 6 rounds of INIT:

  Oops: divide error: 0000 [#1] SMP
  CPU: 0 UID: 1000 PID: 604 Comm: div_error Not tainted 7.3.0-rc7-e86da2bfcc430-sink-all #7307 PREEMPTLAZY
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 0.0.0 02/06/2015
  RIP: 0010:kvm_lapic_reg_write+0x364/0x7d0 [kvm]
   <TASK>
   kvm_set_msr_common+0x649/0x1540 [kvm]
   vmx_set_msr+0xdb5/0x13a0 [kvm_intel]
   __kvm_set_msr+0xc4/0x2a0 [kvm]
   kvm_set_msr_ignored_check+0x1d/0x140 [kvm]
   __kvm_emulate_wrmsr+0x36/0x170 [kvm]
   vt_handle_exit+0x1e/0x50 [kvm_intel]
   kvm_arch_vcpu_ioctl_run+0x972/0x21c0 [kvm]
   kvm_vcpu_ioctl+0x2c7/0x960 [kvm]
   __x64_sys_ioctl+0x90/0xd0
   do_syscall_64+0x9c/0x4d0
   entry_SYSCALL_64_after_hwframe+0x4b/0x53
  RIP: 0033:0x421d1b
   </TASK>
  Modules linked in: kvm_intel kvm irqbypass

Opportunistically purge the target_expiration and expired_tscdeadline when
the timer mode changes to/from deadline mode, even though that path should
be fine (it doesn't interact with the divide count).

Fixes: c301b909e4b9 ("KVM: LAPIC: Apply change to TDCR right away to the timer")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: David Woodhouse <dwmw2@infradead.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261028183358.1798566-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/lapic.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index e469d870dd0c..bc63d69d1d21 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1909,6 +1909,23 @@ static void cancel_apic_timer(struct kvm_lapic *apic)
 	atomic_set(&apic->lapic_timer.pending, 0);
 }
 
+static void __kvm_lapic_reset_timer(struct kvm_lapic *apic)
+{
+	struct kvm_timer *ktimer = &apic->lapic_timer;
+
+	cancel_apic_timer(apic);
+
+	ktimer->period = 0;
+	ktimer->target_expiration = 0;
+	ktimer->expired_tscdeadline = 0;
+}
+
+static void kvm_lapic_reset_timer(struct kvm_lapic *apic)
+{
+	__kvm_lapic_reset_timer(apic);
+	apic->lapic_timer.tscdeadline = 0;
+}
+
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
@@ -1917,10 +1934,8 @@ static void apic_update_lvtt(struct kvm_lapic *apic)
 	if (apic->lapic_timer.timer_mode != timer_mode) {
 		if (apic_lvtt_tscdeadline(apic) != (timer_mode ==
 				APIC_LVT_TIMER_TSCDEADLINE)) {
-			cancel_apic_timer(apic);
+			kvm_lapic_reset_timer(apic);
 			kvm_lapic_set_reg(apic, APIC_TMICT, 0);
-			apic->lapic_timer.period = 0;
-			apic->lapic_timer.tscdeadline = 0;
 		}
 		apic->lapic_timer.timer_mode = timer_mode;
 		limit_periodic_timer_frequency(apic);
@@ -2992,8 +3007,7 @@ void kvm_lapic_reset(struct kvm_vcpu *vcpu, bool init_event)
 	if (!apic)
 		return;
 
-	/* Stop the timer in case it's a reset to an active apic */
-	hrtimer_cancel(&apic->lapic_timer.timer);
+	kvm_lapic_reset_timer(apic);
 
 	/* The xAPIC ID is set at RESET even if the APIC was already enabled. */
 	if (!init_event)
@@ -3030,7 +3044,6 @@ void kvm_lapic_reset(struct kvm_vcpu *vcpu, bool init_event)
 	}
 	kvm_apic_update_apicv(vcpu);
 	update_divide_count(apic);
-	atomic_set(&apic->lapic_timer.pending, 0);
 
 	vcpu->arch.pv_eoi.msr_val = 0;
 	apic_update_ppr(apic);
@@ -3335,6 +3348,9 @@ int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s)
 		kvm_recalculate_apic_map(vcpu->kvm);
 		return r;
 	}
+
+	__kvm_lapic_reset_timer(apic);
+
 	memcpy(vcpu->arch.apic->regs, s->regs, sizeof(*s));
 
 	atomic_set_release(&apic->vcpu->kvm->arch.apic_map_dirty, DIRTY);
@@ -3342,8 +3358,6 @@ int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s)
 	kvm_apic_set_version(vcpu);
 
 	apic_update_ppr(apic);
-	cancel_apic_timer(apic);
-	apic->lapic_timer.expired_tscdeadline = 0;
 	apic_update_lvtt(apic);
 	apic_manage_nmi_watchdog(apic, kvm_lapic_get_reg(apic, APIC_LVT0));
 	update_divide_count(apic);
-- 
2.56.1


