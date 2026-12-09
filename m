Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795090;
	b=z6IAyCV8LQxbY03FtT9bFDVoDX9BLD4Ep715UFEGTd8G1j9yvq983tGST3dPzwZ41KOx
	 cX35X6ay2xlANdfHJPXGcCFcwTHKCNNvzWzrk/7R3VXNPP1/J2TRCCaVqVuxr9XlMhyzO
	 eyg5yfjmgloUs/pprCa5/aUPtTqElnKJLYxA6mMlQbhdHMzWkjccu1ma2u5aelYodRFGO
	 DISu7FHk3kvQ9CNNsUV6QrhuUHgOLX+u2dC7+XwZSHE/iDYB0vCuQJiLklrdUTKFpH9OY
	 9QV73JdGur2y2cKgRV9Su7+ZuGyCDvida2ArTC+6e3KM8ze4jz1orw4h0Xj0Bskg7qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
	b=kzMlcRiJxSGP1maay8xe4Dbc0mQLrw9MRpfAS9tovPpjhwUaYFBPKcCiolW9+NvWxSbn
	 68aAtTEaHwzS4Y9ED589z1iXEgzoIsdXkmJD2tHlhi+Yh7WMzlUN6VT0IIXSVPbNTqTik
	 vlmTnah7/GTW1jJnCzl0WMNLxiTQ1GUcNVa7NyD2bVBMBtsEIZz3UsHBUgC8xecMhYdhC
	 1pY/9mHpm/uzGQmxjM8QJE+cNxDdlcEMXtWQcfQV8mfzyXQD6M2SBlBpwesH/fFdwzIFc
	 gx/axNHyaSOY/6uPHNqW2zMFmesQo7R5dLIRkHhVyeL5r9SLkjGNrENJET3TDZLpV5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psqpzUIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA91606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 05:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psqpzUIB
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so325291fac.3
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 21:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796795088; cv=none;
        d=google.com; s=arc-20260327;
        b=iXbbfXR3jUF+guYfAub8wsfm7GiJlFPKTiaNZg7VvRZkSOQkVa9ksU97pJYHWHNk4x
         sW6d+NuOOedbMTlgYpy70nxjsJTCbNIETLnKiFS7B7ldjnCrRG44Bdkd3085lzTUSBzz
         cZ3hRW9Cx53cxbd8kC3ozWK40w40xItfKB2e/uKihfIg8Kpyq11jgm4KSX+r3+qPb5uo
         2xJ7jYaPHNIeFHNs0d92oFJgK/MjBAQKyPvjYnIViR2q1s87XGn4KhYmRMN5HX2LbGgs
         NfZ5KE/JZ6TW4RzwQ7txLiB/rN9w9iyJrhUvb/4Mt1EJDA6cB0WYIfrCmMwdIBj9+bEY
         wUyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
        fh=QWtQnzQajuJhvJ+D6ygdZqb0WCLXo7+6TEOT8+dZ9DY=;
        b=LxG9RlDnesk8ifmJ1+8P4MtZX3DRkICJDZ+xmmB9qVCPE2lQ14PmuHlZ6h3vD8pbo2
         6/iQ4ai1FkFs9aloT5JAgLHNRJ6KpRAg33AboI7uO5U/Uc7zA3a6x5esFA/oweNcy4df
         a/VfAxgm3125rc+2WuHu2l8cq1YXADfW6nefJNbaimSMqfMbAW1Ha5J246Ia+CkRmS3S
         nqtTFIH1hjTGW0vB8XAYZ1XSb2JzPCDExSE1ZJx84DfHfQYVelrAS7Y7qHHVXchotZRT
         IZO/HwNgewAhxLzvuwkC/r6vmrWrtmNobsToDDxugBgLD4HYAT4WBbSvX/AQC7f07G8Z
         xD8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795088; x=1797399888; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
        b=psqpzUIBGTESEXSizmphJO3QKek7PahtLTUVbCpsGxQgHDo3OpRkqrCPG52BKdvjlH
         pO9G3o1ShvUsmnGNJxyZYxlD5qZh5DFdduAMu4wckbUTh4QFxHDVxSJfpQq6WzVQZ4EN
         JbhLSwv0p5XAPRGBHJaEA++bn3BsaL17XMJ/y+GIYVcwYUtyO1MKJYgV2LJQKDyv80XX
         J4KlCew7ynpkQDHLvo0Xhf13TUnNo/q64L08+YRiYUbBZgZp6Y+iwreIZVdgD0ERnjmC
         /X6bV0PeeUwvltqovdR5iYTZQyB+NlrizeQ/DW4puz86VCahSPrwUjnNNgc2irHrgdQC
         fWww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795088; x=1797399888;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zXZV9A896WRGUAkxmDZSfv66rFjYRQh4H6CDGw9bA5c=;
        b=rM0dzPd5+dBmMkblCo4qm2h1H95C231rrdd5wLiJwpIXNUjJTC1OrQyFFS/adUXSZd
         30ZzDKRegRRuWD5C+KjYSKbUXM1Iaqzq0INCrYJXju+T2RoCaCw6mOkJUpidf5y3DARo
         cw+RrDhLufH6jOvTVNZzMC3rH4QoWqmEs7atzw+c6M3tHRbRQiXBZ5oIbPO9FxRx1/Id
         MRTtzRR833JUnkWkQuwrro0zO7ovX3U+RIUiIzky87DS8Nodfg26C67BkfCTa21JB2aw
         zfl4Xf0GlCgmmqzL2nTBTNAZM1/zwmm/q3eeWU+Yf7sFq0lxlnG4Z6F9qgURWzG2rPWv
         RLXw==
X-Forwarded-Encrypted: i=1; AL+hErETJ5lE7SCqItza05w45aJm7fiCDpLd33bit8g3R9paoYmH5ifmbJyPAlKHYr3AptxqrmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoE2XtpVc1Q/qg+y6GfB1rHlymSUvL+JTovOpoY5+gHP8cqDKo
	r7qGVXuDooFSsAgF/dY29W72ARXWx541WpppvyFfXP1J7X5yDEsdppuD1giMY6jNGW0n4kpLG8N
	gDuztG3cb2HxSmVwrHzcLYzSVCxdJsC4=
X-Gm-Gg: AZFdTZfMDIOyPReCQl6jnNRu4U7NQMx4K9WTGRYP2YAVgdi6iTUR6jzftmBAm7XqBhA
	zAzJxUsZVQdOmgQtznzNQCMERTjecMtQCD173ZL9jwEPYSfK4JmhutenP0oJ4Z3LcoeDFz1jh1a
	sk4d+FtDskp27WQ6sfYlGlNIZcBa10C+XJeZuUYj+Q1lu2EW5r5ZF2AR1M3hmEuHfRKMQUS2Saa
	9+80mrELUg7pE+cB8PzJDWl7BS0tAVk5+ikfdw8Rk3ClfKDOU1DQro1TxAvaC4+hCm7WSdNA6ys
	9hpoij1qBQW19L4gh5RmKDReQtmgwlod/SCDDghGVAKBcyHDapaF/DjzB5L2/t3ANLysLw1+eXl
	CRvBoqoO3Sjcom/ww3S/7e2ZG72hN6fet6HnNT4gf7TyOLuC6VtYE7qM7X/TrGsTEs3+u2Q==
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:67c7:b0:4d6:9293:9b54 with SMTP id
 5614622812f47-57f93ea54d3mr1307543b6e.60.1796795088054; Tue, 08 Dec 2026
 21:44:48 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 21:44:47 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
Date: Tue, 8 Dec 2026 21:44:47 -0800
X-Gm-Features: Aa3M54ox_lkvRGRQIn4YuMsh3xbs2ahB7EQZwG6oMdvSMpaUQeBeem3fJlkyxVs
Message-ID: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
Subject: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
To: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	David Woodhouse <dwmw2@infradead.org>, x86@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A KVM guest can resume from hibernation in a new VM whose clock starts
near zero. The guest registers its clock page on resume but keeps the
scheduler clock offset it set at boot. With PVCLOCK_TSC_STABLE_BIT set,
kvm_sched_clock_read() fell from 23.725 s before poweroff to 0.761 s
after restore. update_rq_clock() ignores negative deltas, so task CPU
time can stall until the new clock catches up.

Save the guest scheduler clock before hibernation. After registering the
primary CPU's clock page on resume, subtract the saved time from the new
KVM clock reading to get the offset. If the new reading is smaller, the
unsigned subtraction wraps and the scheduler clock continues from the
saved time.

On QEMU/KVM, a three-second busy loop accrued zero process CPU time
after resume in a new QEMU process. With this change it accrued 2.996 s.

Fixes: 72c930dcfc2b ("x86: kvmclock: abolish PVCLOCK_COUNTS_FROM_ZERO")
Closes: https://lore.kernel.org/r/CAGKCzNDsB-2nKWvxW_HrvVQZed_BFom58irZPAc6RjpVNeJkug@mail.gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Brian Cosgrove <cosgroveb@gmail.com>
---
I used Codex to trace the stall.

Both guest builds used the same .config and GCC 14.2.0. The test used
one vCPU on QEMU 10.0.13. With kvmclock-stable-bit masked, the
unmodified guest took longer to resume and then charged CPU time.

 arch/x86/kernel/kvmclock.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1f..77fc35f76 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -27,7 +27,12 @@ static int kvmclock __initdata = 1;
 static int kvmclock_vsyscall __initdata = 1;
 static int msr_kvm_system_time __ro_after_init;
 static int msr_kvm_wall_clock __ro_after_init;
-static u64 kvm_sched_clock_offset __ro_after_init;
+/*
+ * The offset can hold negative values after hibernation.
+ * See also commit bcc80dec91ee.
+ */
+static u64 kvm_sched_clock_offset __read_mostly;
+static u64 kvm_sched_clock_saved;

 static int __init parse_no_kvmclock(char *arg)
 {
@@ -202,11 +207,13 @@ static void kvm_register_clock(char *txt)

 static void kvm_save_sched_clock_state(void)
 {
+	kvm_sched_clock_saved = kvm_clock_read() - kvm_sched_clock_offset;
 }

 static void kvm_restore_sched_clock_state(void)
 {
 	kvm_register_clock("primary cpu clock, resume");
+	kvm_sched_clock_offset = kvm_clock_read() - kvm_sched_clock_saved;
 }

 #ifdef CONFIG_X86_LOCAL_APIC

base-commit: a881f0a88e12fc971c84ea699875540ecc3681e0
