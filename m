Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235965;
	b=ygdxsFWgLZ0e88fbX/9345D5TKwvrCgRsaDhGiBLy0IsRDxK43YGzPUn8WnxokpFHRkC
	 4Nwny5wsvNvW3r6zJ80L00UbE1bonMf2Jnbx+7mayBOrIoCTpTQ0Nu67t4BYvXPNZ18lT
	 If4Vplu6LHII/e/EB4Nxp39Jxkehnx/8CO3zIyuLkupTb5I4Fl+9rS9/yDytxuzLJzfDN
	 k6v+IkRs6EXFKnsKbdpN3QxtYH0LscNLn6AlQV81rpmntHzTWeUvo24Qi1VxiEP5qQUFZ
	 skyFFqt6h0k9te8wFB31CLgOeKDkIU+ZF0VrNCIPYS2zoeE7IDWvRyLaDVw9Yzg4tnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
	b=pobA6j33R+0s/RslQFW+0HGHKYySE93IlfMnHhD9UnaJklsC3j2Z+HAYlAyLhCeeZQvJ
	 RxIqyQPW3tVMDrTAbYS8ThEoyFe7mJnWdw9nLHGwTBlB/8eYER5GSa0WyMVXw8wfXJqwE
	 +vLlITChrpnw1Z7L/bgLwJPt4DQsVFPceAL7rKmtdk7rryL/VycMhwCiqIcp1GUp0iF+/
	 S1Tl1s8m2RNFo/lZ7tmGO5sD1/WsW094My/JilnpqN4tsshysCPG5pNnojCgjPR9UPegW
	 OKkBpLPW+CAXA1YeqfyZ6VLvrAPkvbT9nRPJeGqXocuTH91mJhtQlFPNt6DCC4GUSgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmzv+5Qd;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AD8606A32D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 08:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AD8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmzv+5Qd
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1577752b3a.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 00:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235965; x=1797840765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
        b=bmzv+5QdCaFuEqySQvjaKoUwZXpw6X9gXD/D/5TxAkI3/Ac0XqaSZeSQXoVufqu5gQ
         cNXmtIKmENY/YzBq3rnTMfNuroHuE4cQIAFTyJ+emQmd9SWS8cDGwI+3oetNJ4OvuGfI
         6GFnt3NReTWpPWJSeLSM1L7DVQArQWF3VibKAMSR6ajefLIR91k6Gb5fA5BO7aT3SQxk
         ZtutSeyQ762EsYLoR+mCS3BMkPP495PKJYROKw96znXGj5n+FVdr8/9T+lgr2vIQx9zR
         2YX4MUqYmzLQUFuhmerHTD/B3gUYMMOt8wywBVKJazLH5Ck2vFK3A7sphXdBxENAmWLo
         FrEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235965; x=1797840765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
        b=LlapO4Q81tRi1oti8fL9/ZMAy3/Unzqf4gqUviG998s+7QtvfDw2txJH7jb0KNXMPz
         JzSc6JP6LywOv3HnDQrJ/r/KGbWhW4uIQRY1lo06ielY0ZTDwQ/8D4g9dPAuDHt2EJZf
         QB07py7yTl8Hb4CqOZdoh3ex1+2eFcm9BZ54u5cGKH4NsOfbcwpxypeJUZtFRjWCSUUY
         7q0Y9VjxlPJ4V/aNlsKr0aHZpduCHf4MBvP31lM+VhEKK8raW9DOP86sXPmyu4LhJJQ1
         62flBDFCMdrjBfF3CzSgPpotLq6Kn+o1glot7cMVbBwamPgg6ULjJgxLO+3nTdmmpRIU
         hkLQ==
X-Gm-Message-State: AB4q+uFBQRQhgeH9dxwKm4Xu/4h6CK6E2Ol5/mawE5SVjkqLcsk66sLT
	2AHH02NOth9xaQ469bfVp1zdeIdq8wEPsYI7KrFCySrBRQWPtHaPmBh0
X-Gm-Gg: AZFdTZd1/pLaw+xmCg/OsuPmjm+LBo5ESMc6lO2nnklD2QJc2lGi8uRv8ZkwTfXspEJ
	RS1p2+r4ia7F/impNkTjzeTNdqm50b8CT6PCTEzaLfd8IZM2BZyAkIusMVp46eEb9ydIyoZOlWF
	B5QvQvrC/fCKVw0B99nYlXSmCguyMYR8Zt4qfBrYUz0KAAsP42TTriAfumVqBfAg3Cq/jzx9/Q4
	PYc8zZMFDAF06ALjGn9uYBWP+FBTOEjdrQBfebDG/n9nMK4WD228/gezZVw5bs4MIVPirFAMjC2
	QkGRyFsof6PRosiFlsrFs1Tkask6FFbqvp3rL+lO2Kfp1YL3LRf/9ue8y3UcrLxh47waFuaOqjD
	62Y+dZZ7D2Rog/5ZvHOBfOLcA3pJCj/Ib/tdoIzL6uRsZr0u9tnIPYm4gaGOEvgM8nUjo6KItW+
	9Owa5Eh3BQ59pX0oJHcwbabkMQQ5sF3Gf24IphJKNwtYT6th6k3CTgEJ0xDZea0uOQePh1WZVaC
	GUhq7lWvw65yJVi1SkBiQRyaQmxWmGk+3wLrq2ewTQJ+KSmi4CgwP91cLPra1l9K+FQtswlBmT4
	V+BbLdm+bz/hxKt3JqM5T9tOnikiSgOHCC3/ZM5tqkiooNFm8HJEFSfJALG/vJRxKkBJyWJ9+6R
	5jaR0E2pbYCdZdEtSTHVbSSYXP4De3oErX5phIGkpkg3uxqs=
X-Received: by 2002:a05:6a00:1d9c:b0:8e7:9bd8:5b2a with SMTP id d2e1a72fcca58-8e984bdcde9mr3870687b3a.12.1797235964759;
        Mon, 14 Dec 2026 00:12:44 -0800 (PST)
Received: from deepanshu.. ([2405:201:682f:383f:996c:5736:944c:2303])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d37dsm2927286b3a.54.2026.12.14.00.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:12:44 -0800 (PST)
From: Deepanshu Kartikey <kartikey406@gmail.com>
To: dwmw2@infradead.org,
	paul@xen.org,
	seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Subject: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update on PREEMPT_RT
Date: Mon, 14 Dec 2026 13:42:21 +0530
Message-Id: <20261214081221.34097-1-kartikey406@gmail.com>
X-Mailer: git-send-email 2.34.1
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

kvm_xen_update_runstate_guest() takes the GPC locks with a manual
local_irq_save() + read_trylock() when called from an atomic context,
but releases them with read_unlock_irqrestore().

On PREEMPT_RT, rwlock_t is a sleeping lock and the _irqsave/_irqrestore
variants do not touch the IRQ state, so read_unlock_irqrestore() ignores
@flags. IRQs disabled by local_irq_save() are then never re-enabled and
the syscall returns to userspace with IRQs off:

  WARNING: syscall 16 left IRQs disabled

Add kvm_xen_gpc_read_unlock(), which releases the lock with
read_unlock() + local_irq_restore() on the atomic path, matching how it
was acquired, and keeps read_unlock_irqrestore() on the non-atomic path.
Use it on all exits that previously called read_unlock_irqrestore().

Reported-by: syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9163f51a35c2f0823135
Fixes: bbe17c625d68 ("KVM: x86/xen: Fix potential deadlock in kvm_xen_update_runstate_guest()")
Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
---
 arch/x86/kvm/xen.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 0e8ca3e4681c..22e2a6c1090e 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -49,7 +49,6 @@ static int kvm_xen_shared_info_init(struct kvm *kvm)
 	read_lock_irq(&gpc->lock);
 	while (!kvm_gpc_check(gpc, PAGE_SIZE)) {
 		read_unlock_irq(&gpc->lock);
-
 		ret = kvm_gpc_refresh(gpc, PAGE_SIZE);
 		if (ret)
 			goto out;
@@ -317,6 +316,22 @@ static void kvm_xen_stop_timer(struct kvm_vcpu *vcpu)
 	atomic_set(&vcpu->arch.xen.timer_pending, 0);
 }
 
+static void kvm_xen_gpc_read_unlock(struct gfn_to_pfn_cache *gpc,
+				    unsigned long flags, bool atomic)
+{
+	/*
+	 * The atomic path took the lock with a manual local_irq_save() +
+	 * read_trylock(), so it must be released the same way. On PREEMPT_RT
+	 * read_unlock_irqrestore() ignores @flags and would leave IRQs off.
+	 */
+	if (atomic) {
+		read_unlock(&gpc->lock);
+		local_irq_restore(flags);
+	} else {
+		read_unlock_irqrestore(&gpc->lock, flags);
+	}
+}
+
 static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 {
 	struct kvm_vcpu_xen *vx = &v->arch.xen;
@@ -429,8 +444,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 		read_lock_irqsave(&gpc1->lock, flags);
 	}
 	while (!kvm_gpc_check(gpc1, user_len1)) {
-		read_unlock_irqrestore(&gpc1->lock, flags);
-
+		kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 		/* When invoked from kvm_sched_out() we cannot sleep */
 		if (atomic)
 			return;
@@ -466,7 +480,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 		lock_set_subclass(&gpc1->lock.dep_map, 1, _THIS_IP_);
 		if (atomic) {
 			if (!read_trylock(&gpc2->lock)) {
-				read_unlock_irqrestore(&gpc1->lock, flags);
+				kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 				return;
 			}
 		} else {
@@ -475,7 +489,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 
 		if (!kvm_gpc_check(gpc2, user_len2)) {
 			read_unlock(&gpc2->lock);
-			read_unlock_irqrestore(&gpc1->lock, flags);
+			kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 
 			/* When invoked from kvm_sched_out() we cannot sleep */
 			if (atomic)
@@ -580,7 +594,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 	}
 
 	kvm_gpc_mark_dirty_in_slot(gpc1);
-	read_unlock_irqrestore(&gpc1->lock, flags);
+	kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 }
 
 void kvm_xen_update_runstate(struct kvm_vcpu *v, int state)
-- 
2.34.1

