Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981868;
	b=SxRw2u5KiiQFuQWK5uocY7YWqx/EUWR2tgRMLOVkxNDiMLEb6wzk7XGI4AVzHNK2i796
	 39cq+LPjBK+oiKT0HL+BZfMjO+yHQZlpqG1GjR7lPKfXl3fudYBrr45OatrGWMwRphu5n
	 cG9eueUsSl9CHnKnvc4TTruYkEs1XojlnNNineQkADgweUMdMcGoVG///0Ar54YE40C3H
	 HutKQ+ecyuYzpQFtcGxRO4SjUQ3A+7S8QbCDpQXlBxDow8pPfUvSiPoajShkGvXx8DM+s
	 +lkQK9vTYSr2xImcOZ5Ou8F3VwsYtRzsOa1X3hoZ0Tt8n2c64/X+WtzuJ7g88Je7pZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
	b=E2SJk2NBv+HdxX6oHaRDg44JKgoJcfVzOWhaf5sxRG707zE0QigHWTgP0N17ymnTkY6M
	 qJJiVZW9Aq+wiyBvYbbFAVANtB19k/5c2qcvdswbqD0htjgL0a9PstImm22/28ADZBKZO
	 R/RD8pUWobOvCnRfgKz6EUm2p5qb4xR818DoMuVg5dh6VUCXjPhhYGgSnDgHPXxcfVPEA
	 +EF9b4FQztwjurE3mBNOs30ah4bwTwlaP+RRagj+Pln500ODwoleL3VEtPKJgEUymFwTj
	 K6BvPW8fKNiCL6+E+XZmiKHlSqvVTYuKorImp0Ag0sGUONti9hV+xyAFmp9yUQMGJ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbP5IFH2;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC41606A32D
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 09:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC41606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbP5IFH2
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso1272422eec.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 01:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981867; x=1797586667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
        b=fbP5IFH2z4T7YV0S/bBiJPXD4XUk1Z31dym8kgursEpQQHxdxwi3zsmsEArSwrJQJv
         GuafDnycWuMzTFBlzi16grnDl0zBspmxc+7Tiv92bzO/gQwWnxk72PU31JPIrh+5g8uB
         MDYy5l7PpMwH2cDvg/JL1IlqDk/j62XVFHuJciVMFFR6CMuRN5Qtfav8Tc2UC6Jx6P81
         Yui1ka6bG5uK9kffd+AcolJRKNC67uqffeW83opeT3QPmTfhTTxX0U40Cz3Y1cX/LCWT
         MDxOgDSeuGkwA/t7OrH/9313ZayzvuLeKj9nEg+fIrSTMKtk0jnAt2EJlpdpPXkX7iGG
         aqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981867; x=1797586667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqMeCvSdmIZbEJ6G0S5/K2lh0KU7j6yGaTSY2dxHMXU=;
        b=ZWwrPAtP6dIIVkbDm1e8KVlIXa/m7Gyz340dLcxVwgujTd5tF1wFKpzfJ5hY+iHbHt
         nX0mWzsATq4ZwtEBD7G4PBdNqizvSOARttRuuDrLXXRRE5M8GMgAOwQN4dRSslRMhrsF
         tkDpH5LdvPei0ndjRu/pgy+du90cWFd+tBi9iuXI5zk7ehWghcgBOdCPKADTLKTuojtm
         ErPxUoDxYo3f6NXUOjg3mrXEdFAVKVu1h6OCQzb1H0Hb0c9FfgLIyEYZ8IzGu0BaMSm+
         rbJHwb3nq0dtjr4fVbB+7qwE6X+KGbj+VhVqRL4CJdweyiKo0u6vWhWqqjhK/ddkY70I
         G/LA==
X-Forwarded-Encrypted: i=1; AL+hErH+D/XCxYlOQSu8bpdCQIJChNuefJxuWYw3qN9avpu5etHNAYQR1tggo75WhKvHFd9sgj4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jJ7ba7NNiBtJ0kPvbcMOisn5KQzUyuYZy4RT8t7EiZLOtvyeb
	hzg+YmrBS7IJeOv4+kE+Ff9UYM9lG6YXOYB6gl06VeFv4E/YFa4rcaX+
X-Gm-Gg: AZFdTZdctt0ra+TvX0MBzboIFGWGUrcwAmLIls2KCMisEgViSVwrfbqlBJnoDXinzRM
	XjJM6M1XyN1XuJyWIEmYUBQ8rTRy1IA7dp2VaxFg0zepq/qxnpaoW9oM0swdT63F1UQ1DOmzDSf
	wd9Bjg0DGJS4f7saF0KoqbvwTXQOkUkT5ED9E9Q+bqZyJPxzzoJWfR24gHweBWjaopRiLJePT4l
	jYLLqML4hfMvEER8pOXhCxATN+L2Tbz8Kg7TeJ1epAWpuvX4m9TwOqdjQO3vD7OH6maKShD2Cb2
	ElbEJ5nEXQsMFRIiZYp0ROohB+C+tAhMhs7NrlNwbjCbRlSU0YQuGkucXkWdj4Rxf0Bu7d1Rf/o
	O7vYgwfCKPdZKM7nWxN7JqQWQDrOUZKscNvak1LFgEBO6Gi3Qdo6mrz+pfQXdZsm7huIDB2B23W
	/SfnHfK0UXNhNm5iY/grYVKmrxrNEQQen6CzvCo1RIuwFXCCXaMSRbn/c4DyB/Z/K4Bw4ut8Me+
	06CdqqJdvEoYMxJx4XJuSY8IskI9pyG9+bTujociHPdwkvOH38nnO16GTCIg8/H1I4FUMofif+Y
	cLZylvYq53Nhm8ypBwXsEUtTyopkf60=
X-Received: by 2002:a05:7022:29c:20b0:184:992:c9ec with SMTP id a92af1059eb24-1b614dfad84mr1837001c88.38.1796981866525;
        Fri, 11 Dec 2026 01:37:46 -0800 (PST)
Received: from fedora ([2409:40f0:505e:57cb:4726:e53a:8463:cf7a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm4266319c88.1.2026.12.11.01.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:37:46 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: [PATCH v4] vhost_task: don't wait for frozen worker in vhost_task_stop()
Date: Fri, 11 Dec 2026 15:06:39 +0530
Message-ID: <20261211093639.74817-1-K.Prabhakarr84@gmail.com>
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
wait_for_completion(&vtsk->exited). However, vhost_task workers run as
PF_USER_WORKER threads and call get_signal() when a signal or freeze
request is pending.

This causes an indefinite hang in the following scenario:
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

Fix this strictly in the signal_pending() slow path by adding
VHOST_TASK_FLAGS_IN_SIGNAL (serialized under the existing exit_mutex) and
reference-counting struct vhost_task with refcount_t (similar to commit
360395e8dbf9 ("io_uring/sqpoll: don't wait for the thread to exit")):

- Initialize vtsk->refcnt to 2 in vhost_task_create() (one reference for
  vhost_task_stop() and one for vhost_task_fn()), releasing vtsk->task
  and freeing vtsk via vhost_task_put() only when the last reference is
  dropped.
- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
  VHOST_TASK_FLAGS_STOP is already set, it breaks out without entering
  get_signal(); otherwise it sets VHOST_TASK_FLAGS_IN_SIGNAL and unlocks.
- When get_signal() returns (after thaw, SIGCONT, or SIGKILL),
  vhost_task_fn() re-acquires exit_mutex, clears
  VHOST_TASK_FLAGS_IN_SIGNAL, and checks VHOST_TASK_FLAGS_STOP. If a
  fatal signal was received and STOP is not set, it marks
  VHOST_TASK_FLAGS_KILLED and invokes handle_sigkill(). If either fatal
  or STOP is set, it breaks out, calls complete(&vtsk->exited), drops its
  reference via vhost_task_put(), and calls do_exit(0) without touching
  vtsk->data again.
- In vhost_task_stop(), while holding exit_mutex, check
  VHOST_TASK_FLAGS_IN_SIGNAL. If set, set VHOST_TASK_FLAGS_STOP, skip
  wake-up and wait_for_completion(&vtsk->exited), and drop its reference
  via vhost_task_put() after unlocking exit_mutex.

Keeping a reference on both sides across mutex_unlock(&vtsk->exit_mutex)
and complete()/wait_for_completion() prevents a use-after-free if the
worker wakes from get_signal(), contends on exit_mutex, and exits while
vhost_task_stop() is still finishing __mutex_unlock_slowpath(). The
!signal_pending() hot path remains completely untouched.

Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Changes in v4:
- Rebase onto latest master (resolving context conflict with
  resume_user_mode_work()).
- Clarify exit_mutex comment to describe IN_SIGNAL as a state rather
  than a call (Bradley Morgan).
- Update comment in if (fatal && !stopped) to explain that !stopped
  prevents touching freed vtsk->data after an early vhost_task_stop()
  return (Bradley Morgan).
- Add Suggested-by tag for Jiaming Fan and reference commit 360395e8dbf9.

Changes in v3:
- Add refcount_t refcnt (initialized to 2) and vhost_task_put() so struct
  vhost_task stays alive until both vhost_task_stop() and vhost_task_fn()
  finish mutex_unlock(&vtsk->exit_mutex), fixing a use-after-free in
  __mutex_unlock_slowpath() when the resuming worker contends on exit_mutex.
- Verified with KASAN + Lockdep across cgroup v1/v2 freezer, SIGSTOP/SIGCONT,
  SIGSTOP/SIGKILL, ptrace, multi-CPU unlock contention races, and the syzbot
  reproducer.

Changes in v2:
- Avoid locking exit_mutex on the !signal_pending() hot path by tracking
  VHOST_TASK_FLAGS_IN_SIGNAL strictly around get_signal().
 kernel/vhost_task.c | 68 +++++++++++++++++++++++++++++++++------------
 1 file changed, 50 insertions(+), 18 deletions(-)

diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
index f63ac0052..83748a429 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -4,6 +4,7 @@
  */
 #include <linux/slab.h>
 #include <linux/completion.h>
+#include <linux/refcount.h>
 #include <linux/sched/task.h>
 #include <linux/sched/vhost_task.h>
 #include <linux/resume_user_mode.h>
@@ -12,6 +13,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -21,10 +23,19 @@ struct vhost_task {
 	struct completion exited;
 	unsigned long flags;
 	struct task_struct *task;
-	/* serialize SIGKILL and vhost_task_stop calls */
+	/* serialize SIGKILL and vhost_task_stop, and guard IN_SIGNAL */
 	struct mutex exit_mutex;
+	refcount_t refcnt;
 };
 
+static void vhost_task_put(struct vhost_task *vtsk)
+{
+	if (refcount_dec_and_test(&vtsk->refcnt)) {
+		put_task_struct(vtsk->task);
+		kfree(vtsk);
+	}
+}
+
 static int vhost_task_fn(void *data)
 {
 	struct vhost_task *vtsk = data;
@@ -42,8 +53,33 @@ static int vhost_task_fn(void *data)
 
 		if (signal_pending(current)) {
 			struct ksignal ksig;
+			bool stopped, fatal;
+
+			mutex_lock(&vtsk->exit_mutex);
+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+			if (!stopped)
+				set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+			if (stopped)
+				break;
 
-			if (get_signal(&ksig))
+			fatal = get_signal(&ksig);
+
+			mutex_lock(&vtsk->exit_mutex);
+			clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			stopped = test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+			if (fatal && !stopped) {
+				/*
+				 * STOP wins over SIGKILL here, and it has to.
+				 * vhost_task_stop() may already have returned
+				 * and the caller may have freed vtsk->data, so
+				 * it must not be touched after this point.
+				 */
+				set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
+				vtsk->handle_sigkill(vtsk->data);
+			}
+			mutex_unlock(&vtsk->exit_mutex);
+			if (fatal || stopped)
 				break;
 		}
 
@@ -60,18 +96,8 @@ static int vhost_task_fn(void *data)
 			schedule();
 	}
 
-	mutex_lock(&vtsk->exit_mutex);
-	/*
-	 * If a vhost_task_stop and SIGKILL race, we can ignore the SIGKILL.
-	 * When the vhost layer has called vhost_task_stop it's already stopped
-	 * new work and flushed.
-	 */
-	if (!test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
-		set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
-		vtsk->handle_sigkill(vtsk->data);
-	}
-	mutex_unlock(&vtsk->exit_mutex);
 	complete(&vtsk->exited);
+	vhost_task_put(vtsk);
 
 	do_exit(0);
 }
@@ -97,20 +123,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
  */
 void vhost_task_stop(struct vhost_task *vtsk)
 {
+	bool in_signal;
+
 	mutex_lock(&vtsk->exit_mutex);
+	in_signal = test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
 	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
 		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
-		vhost_task_wake(vtsk);
+		if (!in_signal)
+			vhost_task_wake(vtsk);
 	}
 	mutex_unlock(&vtsk->exit_mutex);
 
 	/*
 	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
-	 * freeing it below.
+	 * returning, unless it is blocked in get_signal() (e.g. frozen or
+	 * stopped), in which case it will drop its ref and exit upon resuming.
 	 */
-	wait_for_completion(&vtsk->exited);
-	put_task_struct(vtsk->task);
-	kfree(vtsk);
+	if (!in_signal)
+		wait_for_completion(&vtsk->exited);
+	vhost_task_put(vtsk);
 }
 EXPORT_SYMBOL_GPL(vhost_task_stop);
 
@@ -145,6 +176,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void *),
 		return ERR_PTR(-ENOMEM);
 	init_completion(&vtsk->exited);
 	mutex_init(&vtsk->exit_mutex);
+	refcount_set(&vtsk->refcnt, 2);
 	vtsk->data = arg;
 	vtsk->fn = fn;
 	vtsk->handle_sigkill = handle_sigkill;

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1

