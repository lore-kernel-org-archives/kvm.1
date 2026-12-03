Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314958;
	b=inBilZmHbTWBbgDruHAcPjN5Has2ZGr0wWNxsV2F30MIgqA1YYS2b593no1tTtZfOiDI
	 2ID/R/5oadgDVdW3VvlKgG2nI9m4ADAY3ovO9GUtxL/lpKOIwYxqkjzVOde/n4Rco0PHO
	 JBhpAUvztM3++2uhciyrEzTASZfiScVj2qPrUH/6ll4NGqSkJYyt/0uvi80q/FCgTOEBJ
	 Sdp29r3mbZ6m1/OeJYyZC/6HabMjcNTsdX4txOgiFlO57hgwN8hrHOqLoc245Ri/XATNq
	 ELXQdau2IRHCWZ2JS4GFramAS1WPj24ZK/Y7YvMcHDSC7eROXXsU0NOw0Ljba5y+++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
	b=O7LJ344+m5B5nX2mqRMoMyu1x4WjFxuMpUzMOD8o4rHAkQJegCBNyVOatlJ3U0/tj9bm
	 S6bSnOxfH2rzTayx2hMe5RnEH5aGFJIHIhZ7z3x3FLdgJsL37dW3p8D+Y3GhQq6jIDpOy
	 mW/RhtNhuQfI5msoHmbDYT9k7wj2ksQ887uA9PhhN6IftuQMtYDF+f6S3fh2sVsGgzjr5
	 MIaAuCU2TqxUKFg9io7ucY0Lr6ZgXcAjo9DuVprWMC9eb6SIlFHVOXQQdVkBDPdYUznZP
	 eg0tUmF62teItCcP4asMSbdXxFq4sNbAkw/YKKTEhbgxkRagVJzmIt/af+6J+mvdUiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX9tYXIg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5130A606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5130A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX9tYXIg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so22027308eec.1
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 08:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314956; x=1796919756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
        b=EX9tYXIgkLa9p4+FT6P0HKUPoFqWRlGuGWLcfqXlUoj4QCJxuu5EAFG1h8JCZ+K0/u
         njfsQ+YAmbyOv7NyKGffhHyXzDPbXgYyRlkIUDfvtZhyP8kWfyGiFuJjV75o+bH8pbpW
         wo28BYKQTInVnBH+6psUJJuY4fyHrqVK8dTbYGOD1kU0NZU6eurZrFoAFyA/xmbhCmLG
         LPv7YaWRBbaxxq1+M6JCu8rb0srhUsHIUYpqQSeq91Pv+sXrNMjdhy+L4YVHUcnEtsIz
         XMmLDAJmnWCBTrV2+ohjDYWl/pxtCXd5Tp/VUckbb8i02vT4iSeZ/2iZxkGmWidRknE9
         HwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314956; x=1796919756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
        b=1Dw1t86ZB/beH+UYVNr8RKMxqwk25DwiTI75Tftmv1oODluhfFRFXVpc9cV2qghZBm
         DBe0ko7IWoIMlBdy2Q50Yq0ip8fyCKKmKAXOWUXOH26KfqsLWxSuXn8XcubhpimbUZAc
         7veQUolfaPCdEkoTE1N4/VrId5vVTh5E1+mF4EqJCupa17Ay1lWEkjL1MCS8J+Kv1RHv
         lPPLU52YbUy/LNFJ+IR/xD8K4mEYaj1LDGB+oGEILsuJLchE9Aq6HbXP9Ffm/gMB5f26
         LATsMXErwEaWsR1Z8okx4m0rhXX6ucpJeUP3BJQETwkVh63DsmMSNQJMHlsVi0VyR130
         +CHA==
X-Gm-Message-State: APuU4Z+S+eJHDJMLO58bNcAvY1qQZuKlScw+8Acha+MDZVxpCxWQ2OTs
	FEhNWz+xq1/doXdxqVlpn+lp3ZEvPveWJ9jc+lgQQUCWnwst+nEQQXzo
X-Gm-Gg: AZFdTZecEXIi9NqaqRnEHRkDbxfz3VQhN7T7RhxrXmdJoyyj4ItEqTFaTwVEFhEkedc
	KUG5Ew9glujPRNshjLYJkAUCYNB2sz9IoMwi4jzAkmiHCYkL4z8mX+L7dh+19HAKdtdk2TK8HNR
	ui1Qy6Wxf+v4LKbpJh8VfGtDAO26FAaZM88E3N8SL+2jLgrQn04CGdZfYKACc+TcR4Sszf/GX+O
	CFmUQ52PDe+fpE65/G/uCd4YeMp5igdNtfFT46oNiomYll/dTWUv+CbnUbxZpH4tAt3GGNnniQI
	+K0lZU4Gezgt7zEwQM5L+yH3rKHcr5pzfnneZmnN129AVobmxgtxnYZXHHdr4kJSPC/zLjmCJ5N
	WJvIaoRX+Qr8f9bUs6fv6rjpOLYaxIDdxNhK7znZ/i/XFXrOtDxsYMS/LMQIlmVKAl+hskKogMv
	D9fwrcXnqjMakpfLeDxMH1Q/tjMd5yX4Jvl1tXfwfoHYHk7qC6FmJZ2nrooJ05GlNc/Vh0fB74A
	8WpnbryZGSYeL1SGp67Eu0j+guWCgQdN/Y7Nim9TY1EaENKyAGgVJjP0ovEK8ebQrJ/4VYafyIO
	6OV9n7TUiIgA0/GfL+s1JwtpPuJtxTPSfsYxg5GQ
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id 5a478bee46e88-38744090d28mr2693057eec.35.1796314956139;
        Thu, 03 Dec 2026 08:22:36 -0800 (PST)
Received: from fedora ([2409:4070:8e95:7706:a0da:ff07:8e64:44dc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm115614113eec.19.2026.12.03.08.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:22:35 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: [PATCH v2] vhost_task: avoid hanging in vhost_task_stop() when worker is frozen
Date: Thu,  3 Dec 2026 21:51:42 +0530
Message-ID: <20261203162142.787153-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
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

vhost_task_stop() currently waits for the worker thread to exit by calling
wait_for_completion(&vtsk->exited). But, vhost_task workers run as
PF_USER_WORKER threads and call get_signal() when a signal or freeze
request is pending.

This causes an indefinite hang in the following scenarios:
1. A process holding a vhost_task worker (for example, KVM's
   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
2. Another unfrozen process closes the last reference to the VM/device and
   calls vhost_task_stop().
3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
   get_signal() immediately loops back into the freeze/stop trap without
   returning to vhost_task_fn().
4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
   forever in D state.

Fix this strictly in the signal_pending() slow path by adding a single
internal state bit, VHOST_TASK_FLAGS_IN_SIGNAL, serialized under the
existing exit_mutex:

- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
  VHOST_TASK_FLAGS_STOP is already set, it breaks out and exits via the
  normal completion path without entering get_signal(); otherwise it sets
  VHOST_TASK_FLAGS_IN_SIGNAL and releases exit_mutex.
- In vhost_task_stop(), while holding exit_mutex to set
  VHOST_TASK_FLAGS_STOP, check VHOST_TASK_FLAGS_IN_SIGNAL. If set, the
  worker is guaranteed to be inside get_signal() (not running vtsk->fn()),
  so return immediately and transfer vtsk cleanup ownership to the worker.
- When the worker later returns from get_signal() (after thaw, SIGCONT, or
  SIGKILL), it re-acquires exit_mutex. If VHOST_TASK_FLAGS_STOP is set, it
  releases vtsk->task, frees vtsk, and calls do_exit(0) directly without
  invoking vtsk->fn() or handle_sigkill(). Otherwise it clears
  VHOST_TASK_FLAGS_IN_SIGNAL and continues normally.

Because VHOST_TASK_FLAGS_IN_SIGNAL and VHOST_TASK_FLAGS_STOP are paired
under exit_mutex, exactly one side frees vtsk, and the worker can never
access vtsk->data after vhost_task_stop() returns. The !signal_pending()
hot path and non-frozen teardown remain completely unchanged.

Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Changes in v2:
- Removed per-iteration exit_mutex locking in vhost_task_fn() and
  refcount_t on struct vhost_task per Michael S. Tsirkin's feedback.
- Restricted synchronization to the signal_pending() slow path using
  VHOST_TASK_FLAGS_IN_SIGNAL under the existing exit_mutex.

Tested with the syzbot cgroup v1 reproducer, custom cgroup v2 and SIGSTOP
(SIGCONT/SIGKILL) reproducers, and a 50-iteration race loop under KASAN,
Lockdep, and KCSAN with no vhost_task warnings or leaked worker threads.

 kernel/vhost_task.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
index 3717885a5..4fd38e092 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -11,6 +11,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -33,8 +34,29 @@ static int vhost_task_fn(void *data)
 
 		if (signal_pending(current)) {
 			struct ksignal ksig;
+			bool dead;
 
-			if (get_signal(&ksig))
+			mutex_lock(&vtsk->exit_mutex);
+			if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
+				mutex_unlock(&vtsk->exit_mutex);
+				break;
+			}
+			set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+
+			dead = get_signal(&ksig);
+
+			mutex_lock(&vtsk->exit_mutex);
+			if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
+				mutex_unlock(&vtsk->exit_mutex);
+				put_task_struct(vtsk->task);
+				kfree(vtsk);
+				do_exit(0);
+			}
+			clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+
+			if (dead)
 				break;
 		}
 
@@ -88,13 +110,19 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
  */
 void vhost_task_stop(struct vhost_task *vtsk)
 {
+	bool in_signal = false;
+
 	mutex_lock(&vtsk->exit_mutex);
 	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
 		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+		in_signal = test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
 		vhost_task_wake(vtsk);
 	}
 	mutex_unlock(&vtsk->exit_mutex);
 
+	if (in_signal)
+		return;
+
 	/*
 	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
 	 * freeing it below.
-- 
2.56.1

