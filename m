Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797123562;
	b=IgHf0J1jh9Kc+6wlNXIG1OKtdC50SfZ1Pp8uLsIu3nqAhsHedixgBQsJew+yoWJsauS2
	 U5ix9A5OjotlaV/D4g0B2vwLsjigyacVoftlXw2VhChmNwjYB8ahSgetvCqWFzg4sNbbY
	 bEvj2clEAN6HAs4FLbGMWs1zoFL9XIdLMVrC1E+RCOOWKKlUFGROBpyl03MzEfurVHTCI
	 YNvOC4lYn52dQCXmVZAB65wnxRfMWozvBv/sFFJzj486Iz7QpulpugRBqeere/9l2WytP
	 8s+QDtEbJ7v1tjyOhLrh7Ljn0TN1lQ+FROwc8E+qELwABLYmg32L1xxcOupL7mS0tng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123562;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xlucvxodg/URCyfOBYq/2EFOl9ETpwlGpZjhipWiniE=;
	b=Y9M3hzlO0KU4R/rwoI04ymp4DDKzIkDrW/HqdrarcLm65J5iVIEAPUkhY30Eb8qvRe2Y
	 R9e1InckI1MiwHaIyvjwvJby7hEmoDGOjPIQCI9/cXCbgxWq6FLSdRopgwdVKv5/u4E+K
	 G4yQEk0xDgmVmGEibfmP8g9KS2bgJ7CFpxaOThUu1yan7vFaS6zfAU45z27UQqqTilLPS
	 Lo3JjemG7qPncTS7QN54GaKGgQQozEk/RnSx+l610Sl8JEQ4e90Dwl+W6oesxpt6vnl1o
	 aUZ06aFOnDMdvGKIUlvyeEG6cegRp1pC5aQi5gn/Z1klLDv1OokX17TstifMEFX9o4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=othJ4lSS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E22B606A31A;
	Sun, 13 Dec 2026 00:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=othJ4lSS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797123561;
	b=R7hJGGDuivUls0EYjy8UEA0wlB3zbRE7hMCZ/5HMeA0artK/wsnH7AmSnBZrvRfp/0Xd
	 CqT5LvSuYCA/lS8MQPXLNwz7ltv2Kiyrxj1XK+MRcX9e2aebHAjwKIt8QV5PdnfSbBKXY
	 JdLC7D9prA+a+RhfwpUeMxzUMpK5nVnG90dHQ/+Fo0OAFgn0PKxUrY1uDkeVx5zDBJofn
	 yTWIc2o21qBLSo3HxZjIgg8QmOWC6i3G/1aWrf5GmlIehPZ3ObvmF1gu1tYcSJXba9a49
	 0V2TPdpOqha3iWHIHHY7ASdp1Lz3FNdvyGl38RRsyIpHFkYpMPYwaqMsb4nvi53zGcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797123561;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xlucvxodg/URCyfOBYq/2EFOl9ETpwlGpZjhipWiniE=;
	b=Mn0WI5PJyQwgMuKdSxCz/XjLkpQHi6+CC6pm5yrQvRIdZgqVoD8z5C2ytIOFfK2o072n
	 cUliQPvuUSaQN38s+iGC3GBPOgf9KLUCRJ3B7I3DDX1DQRZHDD7c6zeP2itYaA5YPsZDt
	 JQT3tCd5D3rHMHbRCtChS1kKFL/Q7qJr972d55Hr9A6H9AW+uzfhxleynT6Qczb3khUBS
	 /+37VkcYI7u3PDZ0Qdy2ySi4Oe+xJHBKsezu7PvkS5V9uBnYQnq53PB3hCpVj+1fiEqRF
	 cMzXj6xYzN0sa1ZgVk+e4o2Fsq1NU5Ym4DK3a2VVGjsV6xuiMIUuMzR1F+vIusIVhbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 61B581F01562;
	Sun, 13 Dec 2026 00:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797123561;
	bh=Xlucvxodg/URCyfOBYq/2EFOl9ETpwlGpZjhipWiniE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=othJ4lSSYHsw69jTLmyAXeVCjgdxj4upHaE0NaFkYyGslf5jH5PHiARrazS44qRG+
	 1RTpJANuMtLH4LQBG6bgDkrhqGOCKuXjjCT2QjoTM1ExCdgU6YPP0l/VgWX/E+FGDU
	 mR1ZNL+SFumOYuuTqcwCfGHAtydmArF4JUlcl4sUksIQQNtq9U4O2d3ZnVn3jU7hgY
	 LBk8KniseZWTcwdztj18VZWXHB9SkpMqw6ZUVUiFP4TefEs6CX/MnJLI8SXJwcpScZ
	 0ijIhvAYlnCQcKs63S6gImUSUj2pM2cSvWplX2taWhcW2hef7n6x4vfxdHYYMmAKh2
	 1QERT1JmlfIwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3FF3417E8;
	Sun, 13 Dec 2026 00:59:20 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 01:59:20 +0100
Subject: [PATCH] KVM: x86/xen: Use HRTIMER_MODE_ABS for Xen timer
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
Message-Id: <20261213-kvm-xen-use-soft-hrtimer-mode-v1-1-365020da8258@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CMBAA0KuQWTuJLQE/VzEsKkxlNG3NTCEkh
 LtbcPk2bwUlYVK4VysIzaycYoE5VdCPLr4IeSgGe7atsabGzxxwoYiTEmryGUfJHEgwpIHwcmu
 v3tumdq6BcnyFPC/H/+j+1un5pj7vKWzbDyvhCBKBAAAA
X-Change-ID: 20261213-kvm-xen-use-soft-hrtimer-mode-7968ff253aa5
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797123560; l=2220;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=U3bGnd7AuiF6M/N1NCOl/wMEKAPQDgRbbRlBA8ot3bE=;
 b=Oq+ZglEb+8U4L3+LiApfLI5vVBhpEpY7EvFosnr8pf65Gu2wz2K+Ce3ZkaS+7D1RwT1QQq+By
 RJYZ22s7s2pCmKwDTIOnvuEILmmvka7IC8ModedIUUmmQhnEyWoOvBl
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

xen_timer_callback() calls kvm_xen_set_evtchn_fast(), which acquires
gpc->lock via read_lock_irqsave(). Under PREEMPT_RT, rwlock_t is a
sleeping lock and cannot be acquired from hardirq context, triggering:

  BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248

Use HRTIMER_MODE_ABS instead of HRTIMER_MODE_ABS_HARD so that the timer
callback runs in softirq context on PREEMPT_RT (matching the Hyper-V
stimer and PIT timers), while preserving hardirq execution on non-RT
kernels.

Reported-by: syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee
Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 arch/x86/kvm/xen.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 6aa00f746..952e9cc2c 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -307,7 +307,7 @@ static void kvm_xen_start_timer(struct kvm_vcpu *vcpu, u64 guest_abs,
 	else
 		hrtimer_start(&vcpu->arch.xen.timer,
 			      ktime_add_ns(kernel_now, delta),
-			      HRTIMER_MODE_ABS_HARD);
+			      HRTIMER_MODE_ABS);
 }
 
 static void kvm_xen_stop_timer(struct kvm_vcpu *vcpu)
@@ -1294,7 +1294,7 @@ int kvm_xen_vcpu_get_attr(struct kvm_vcpu *vcpu, struct kvm_xen_vcpu_attr *data)
 		 */
 		if (vcpu->arch.xen.timer_expires)
 			hrtimer_start_expires(&vcpu->arch.xen.timer,
-					      HRTIMER_MODE_ABS_HARD);
+					      HRTIMER_MODE_ABS);
 
 		r = 0;
 		break;
@@ -2371,7 +2371,7 @@ void kvm_xen_init_vcpu(struct kvm_vcpu *vcpu)
 
 	timer_setup(&vcpu->arch.xen.poll_timer, cancel_evtchn_poll, 0);
 	hrtimer_setup(&vcpu->arch.xen.timer, xen_timer_callback, CLOCK_MONOTONIC,
-		      HRTIMER_MODE_ABS_HARD);
+		      HRTIMER_MODE_ABS);
 
 	kvm_gpc_init(&vcpu->arch.xen.runstate_cache, vcpu->kvm);
 	kvm_gpc_init(&vcpu->arch.xen.runstate2_cache, vcpu->kvm);

---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-kvm-xen-use-soft-hrtimer-mode-7968ff253aa5

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


