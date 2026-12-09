Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812336;
	b=R4mhCzFJXk5R7myP1Rw0X6TYPYkpkKX25o8LqzeMjG8n9B4dF4+Ky2Kcvxf64FtGlsvW
	 Qy/QjmA7gYRJV7xohtDzhffZNYjbD8Dzt3eSOBXWRvZn/wuvrBws6fA09KeDkjhm0HUtP
	 WF/XEX06PS4Ui/TPYiF9N/WZTIk/H+0FlWE4u0xVID0IQG0FS65iuhJkUAqgQ+MSIoQCB
	 8cNHMGuD5k5Tu2lI768+BZtPJKrNaVvvAzsv9T/yaVC5H98KGM+tWVF4+pESkF+5/nK5X
	 KRhaF39Zuy+KJ2T+Ikc2kId21rhlS89rHu6q4kZ/bCT0B5naUKg643GkgFjprMVgoaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
	b=X8jbVM1Wuswmpn1xYsiqF6IgHliO7Lx7q397z5kNv2fEZbYV7oFW1bA+0qclolErc/zt
	 9ILDdeC1JPUSoIRhtcdw6b4qZhUnSoy+IFHlOXD/IJf3XKtUkqQhzlp+abczQLVQDo6j9
	 /w8TgfMoX2Arvd4JRrd1v7ERwvOsLaYtjkiKHOrOjkw2Q8o/cjkhru46ha5AihWJxmm8M
	 aLcMFuSkAKPJcEVNorPMRhu4lQ1+LphR26QGUzQXHjXBJpnJ+g2HBGdWsuB8aXAeEkLhD
	 YwcoK3KtQpvx9JfrZDacpa5gzowK4pOuRn8oillh5Q3JMaqKy6ssAy/04iXixpPY4SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qbxKKM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220D2606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qbxKKM
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67be1e468a8so592310d50.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 02:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796812335; cv=none;
        d=google.com; s=arc-20260327;
        b=ImBo/CeXBXxITDfiwcs1Dy9Cl0cZSZN4rWS+LhaRomue0kN9ZfZtXvEGPDK4V3E7gq
         bUYpdfKJ/z7PA/BfKLbsvgdkrNvmflMIXdoRYyGnv2hSL91yoMBMrAPUvI2oBUhqnvWA
         6YSVpiEQMoH/2zf2x/qdDQDxcZJcJozXen+Q+mMv2z/bdP3w+XAx940rWmJGjEvc84JT
         wdHow9nG6yA552vE07+lxPIY/xTjwJW5IkyXe+Ay7NY/qUxYlhXSSua5zJq/25zq+4qi
         ZFrhFQQDH4iqOJ6jwhplSGCGEhGu5jHNVgTYRocIKFCfj5IsbK0FUZwM/pquQh62/xLp
         Nlzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        fh=373PiOb+edMMxpdITOh3rDGnsuoZGkVHVe8E0g6+x58=;
        b=jUkiSXxQSTFQjigKXSoy5TVA/hQ1AGmxiyxnOpUTZp/soGZi0/YIO8F3TlWx2QAhDg
         Ta18DR0uP1ti3m58yJbpatXIB6Ca6ZROoEGTAmsUZseXHPQmSikzbjQ8kpoGmUUreVyz
         4PlxMarnA2wJ3s0WKKjmpuqtA8ClgbMZDaS3wDHSf8Iw+7NPgcICggX9z4Gxe8Hzaufy
         GR2mIcELLn6z7sejsnWBAqZsw2htOErOK1fEK7mqS4HDOXd+HyPLBHl/Mmd0DfAJEqmj
         RXHIJBGxB9wkuoeEDCuJnatxZKv4KCjU0e4+lWqeOxxBFnRgoPcV67Tx2UzoqYQ2OKZM
         3caQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812335; x=1797417135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        b=p3qbxKKMDx9/BP2iG1cHZohUM4Yp9oNwHNH8VaOX97FBH9GPZLw0W8Z1OBWmWyAMfh
         rd/bkUn+88H1q9E+YyVfthdAA+Xv4gA7oRcBsI8xUnBfxYU5A3ILfeRA7AUc8noO4Rfe
         m9cWpRdzFtcG7PMtFZS7EqtNU1CR+hsK0/MPgE7LK0tGe3XD+DuAJYGBFQzK2qL59vmJ
         qUEAIJliHD8Z4Ak0CMvCYa+W4yRZ7tE3+4RTHpV2QPGQGRe4Wmo6Jzdpxcr23dHUsXKd
         EoMD9Qmd+5+YCcUdxU85EeU7/ArrxGXiAwG8eqBVk5gaoqJSSihEeRmSNZNFthlRBOwR
         Ct1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812335; x=1797417135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        b=KAGzHwtl5wrQjk6Ov/m6xmSkMfhYFGPjYhgkUsBQUiI+ii3sAz21uJwvTAI3hAPKc8
         aBQlahDXUKO6KPX6GWXgl39e6iBjLKjwvYe+8KQW9KRyYjJxeDUTMIKtLt6kO6q2glPr
         z7CXC9FO36DE4sekbo/3Y9vTxAW6MCLqaHn+wpcT7rcyEMecxkkz8WPfj5xG6AFT2chD
         /c2DHupZ9ZYd5WUNJBKfj6sQ3mIl2LjyGr19McgKYpkTNd+I8leXlHGQCSukBYD0OBjm
         iJkcx1XbSXOFSs2s8a1Rm2tWY4wbAkDmgsvjD4L3gFmv3tn8jf365fcV5bLSQl5H3Mhk
         sVrg==
X-Forwarded-Encrypted: i=1; AL+hErHHMy7Tf5++ymDz8JVOdbhDiXVzry8CLOwx38+LAITMri7DSWDMAfVjt7iYRKU+c4qMZaY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8l7uT/AfYuNKqLz6NJojnXYkYo+ldViX06388BGwq8gtb2jpFF
	D0WuFIO2uhj9UptQ4hKegLTGJl9DCnCjSgu7HOqsk8gtjTlrjcxpZCArVg1Pklb+DKqlKqY+N8V
	Cr6RLVgPp3os2PZzGFuwCCh0oCdfeqUI=
X-Gm-Gg: AZFdTZcsm+LBkKBcXZqJtHszmBU/ZLfBLTpGkHiJc8SoWu2KMs8gjuaZK4Tme9/eiCm
	IcVbUwtk92sgF4ZrGw52D1t1beuxw1SimVTUEZhdBdrPsdBkN9AKU+VscEhYEC65zcIPhviK+pp
	ju/BV4I7JAFKVxHzZxQVnAW4fZ4R6CiRv8/sWkAoRQMgSCpzYDjZjhruqdfP1gks0DH6AVFgq2w
	pHXfB9GUDJDfGxkQ2qIrrAtsL1190edSze5b+dXRzQMMv1KcWQiaro8brMEqKDt9gxo+D7GKqU8
	J9HG/W7Zwzk5wfJlrWSl4eTmFGJFV0RPWEdx8r8qyWPEVkPxb7Xg2gx2o4Fb35kufxsA3ZwlPNk
	Kb19UVyH5PHU5Nh0DFNEA36Rtf2BpRFnjqhAydbXiuMx6OfZ75vJN0Q4OZQ==
X-Received: by 2002:a05:690e:11c8:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-6802dad85fdmr929346d50.34.1796812334864; Wed, 09 Dec 2026
 02:32:14 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209062621.899997-1-K.Prabhakarr84@gmail.com> <7731AE53-4B9D-48DA-B969-C34EE5BD9393@linux.dev>
In-Reply-To: <7731AE53-4B9D-48DA-B969-C34EE5BD9393@linux.dev>
From: Prabhakar Reddy <k.prabhakarr84@gmail.com>
Date: Wed, 9 Dec 2026 16:02:02 +0530
X-Gm-Features: Aa3M54qG5CtcP_4YuYVeCTKhL3lAUNg9tdXTeMaQlQSj668npePjrSD0GDZW-d0
Message-ID: <CAPrLsA4re1ywXH+mj74yBA6szFk9zMJD9ZvOUaH57NGdmKAeZg@mail.gmail.com>
Subject: Re: [PATCH v3] vhost_task: don't wait for frozen worker in vhost_task_stop()
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: eperezma@redhat.com, jasowang@gmail.com, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mst@redhat.com, netdev@vger.kernel.org, 
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com, 
	virtualization@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bradley,

Thanks for pointing those out. I agree on both: IN_SIGNAL is a state
rather than a call, and the !stopped check should clearly explain that
vtsk->data may already be freed after an early vhost_task_stop() return.

I'll update both comments in v4.

Thanks,
Prabhakar


On Wed, Dec 9, 2026 at 1:09=E2=80=AFPM Bradley Morgan <bradley.morgan@linux=
.dev> wrote:
>
> On 9 December 2026 06:26:21 GMT, Prabhakar Reddy K
> <k.prabhakarr84@gmail.com> wrote:
> >vhost_task_stop() currently waits for the worker thread to exit by calli=
ng
> >wait_for_completion(&vtsk->exited). However, vhost_task workers run as
> >PF_USER_WORKER threads and call get_signal() when a signal or freeze
> >request is pending.
> >
> >This causes an indefinite hang in the following scenario:
> >1. A process holding a vhost_task worker (for example, KVM's
> >   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator=
),
> >   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
> >2. Another unfrozen process closes the last reference to the VM/device a=
nd
> >   calls vhost_task_stop().
> >3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, bu=
t
> >   get_signal() immediately loops back into the freeze/stop trap without
> >   returning to vhost_task_fn().
> >4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
> >   forever in D state.
> >
> >Fix this strictly in the signal_pending() slow path by adding
> >VHOST_TASK_FLAGS_IN_SIGNAL (serialized under the existing exit_mutex) an=
d
> >reference-counting struct vhost_task with refcount_t:
> >
> >- Initialize vtsk->refcnt to 2 in vhost_task_create() (one reference for
> >  vhost_task_stop() and one for vhost_task_fn()), releasing vtsk->task
> >  and freeing vtsk via vhost_task_put() only when the last reference is
> >  dropped.
> >- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
> >  VHOST_TASK_FLAGS_STOP is already set, it breaks out without entering
> >  get_signal(); otherwise it sets VHOST_TASK_FLAGS_IN_SIGNAL and unlocks=
.
> >- When get_signal() returns (after thaw, SIGCONT, or SIGKILL),
> >  vhost_task_fn() re-acquires exit_mutex, clears
> >  VHOST_TASK_FLAGS_IN_SIGNAL, and checks VHOST_TASK_FLAGS_STOP. If a
> >  fatal signal was received and STOP is not set, it marks
> >  VHOST_TASK_FLAGS_KILLED and invokes handle_sigkill(). If either fatal
> >  or STOP is set, it breaks out, calls complete(&vtsk->exited), drops it=
s
> >  reference via vhost_task_put(), and calls do_exit(0) without touching
> >  vtsk->data again.
> >- In vhost_task_stop(), while holding exit_mutex, check
> >  VHOST_TASK_FLAGS_IN_SIGNAL. If set, set VHOST_TASK_FLAGS_STOP, skip
> >  wake-up and wait_for_completion(&vtsk->exited), and drop its reference
> >  via vhost_task_put() after unlocking exit_mutex.
> >
> >Keeping a reference on both sides across mutex_unlock(&vtsk->exit_mutex)
> >and complete()/wait_for_completion() prevents a use-after-free if the
> >worker wakes from get_signal(), contends on exit_mutex, and exits while
> >vhost_task_stop() is still finishing __mutex_unlock_slowpath(). The
> >!signal_pending() hot path remains completely untouched.
> >
> >Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
> >Closes: https://syzkaller.appspot.com/bug?extid=3Df59eab881ec20d423ab0
> >Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps re=
gression")
> >Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
> >---
> >Changes in v3:
> >- Add refcount_t refcnt (initialized to 2) and vhost_task_put() so struc=
t
> >  vhost_task stays alive until both vhost_task_stop() and vhost_task_fn(=
)
> >  finish mutex_unlock(&vtsk->exit_mutex), fixing a use-after-free in
> >  __mutex_unlock_slowpath() when the resuming worker contends on exit_mu=
tex.
> >- Verified with KASAN + Lockdep across cgroup v1/v2 freezer, SIGSTOP/SIG=
CONT,
> >  SIGSTOP/SIGKILL, ptrace, multi-CPU unlock contention races, and the sy=
zbot
> >  reproducer.
> >
> >Changes in v2:
> >- Avoid locking exit_mutex on the !signal_pending() hot path by tracking
> >  VHOST_TASK_FLAGS_IN_SIGNAL strictly around get_signal().
> > kernel/vhost_task.c | 68 +++++++++++++++++++++++++++++++++------------
> > 1 file changed, 50 insertions(+), 18 deletions(-)
> >
> >diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
> >index 3717885a5..622de71af 100644
> >--- a/kernel/vhost_task.c
> >+++ b/kernel/vhost_task.c
> >@@ -4,6 +4,7 @@
> >  */
> > #include <linux/slab.h>
> > #include <linux/completion.h>
> >+#include <linux/refcount.h>
> > #include <linux/sched/task.h>
> > #include <linux/sched/vhost_task.h>
> > #include <linux/sched/signal.h>
> >@@ -11,6 +12,7 @@
> > enum vhost_task_flags {
> >       VHOST_TASK_FLAGS_STOP,
> >       VHOST_TASK_FLAGS_KILLED,
> >+      VHOST_TASK_FLAGS_IN_SIGNAL,
> > };
> >
> > struct vhost_task {
> >@@ -20,10 +22,19 @@ struct vhost_task {
> >       struct completion exited;
> >       unsigned long flags;
> >       struct task_struct *task;
> >-      /* serialize SIGKILL and vhost_task_stop calls */
> >+      /* serialize SIGKILL, IN_SIGNAL, and vhost_task_stop calls */
>
> ???
>
> IN_SIGNAL isnt a call! its a state. e.g. serialize SIGKILL and
> stop, and guard IN_SIGNAL
>
> >       struct mutex exit_mutex;
> >+      refcount_t refcnt;
> > };
> >
> >+static void vhost_task_put(struct vhost_task *vtsk)
> >+{
> >+      if (refcount_dec_and_test(&vtsk->refcnt)) {
> >+              put_task_struct(vtsk->task);
> >+              kfree(vtsk);
> >+      }
> >+}
> >+
> > static int vhost_task_fn(void *data)
> > {
> >       struct vhost_task *vtsk =3D data;
> >@@ -33,8 +44,33 @@ static int vhost_task_fn(void *data)
> >
> >               if (signal_pending(current)) {
> >                       struct ksignal ksig;
> >+                      bool stopped, fatal;
> >+
> >+                      mutex_lock(&vtsk->exit_mutex);
> >+                      stopped =3D test_bit(VHOST_TASK_FLAGS_STOP, &vtsk=
->flags);
> >+                      if (!stopped)
> >+                              set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk=
->flags);
> >+                      mutex_unlock(&vtsk->exit_mutex);
> >+                      if (stopped)
> >+                              break;
> >
> >-                      if (get_signal(&ksig))
> >+                      fatal =3D get_signal(&ksig);
> >+
> >+                      mutex_lock(&vtsk->exit_mutex);
> >+                      clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flag=
s);
> >+                      stopped =3D test_bit(VHOST_TASK_FLAGS_STOP, &vtsk=
->flags);
> >+                      if (fatal && !stopped) {
> >+                              /*
> >+                               * If a vhost_task_stop and SIGKILL race,=
 we
> >+                               * can ignore the SIGKILL. When the vhost=
 layer
> >+                               * has called vhost_task_stop it's alread=
y
> >+                               * stopped new work and flushed.
> >+                               */
> >+                              set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->f=
lags);
>
> You would be wondering why that !stopped matters, its not just
> the old race comment any more. If stop already set STOP and
> returned, worker is already freed, so handle_sigkill must not
> run, or it touches freed data. The changelog says do_exit
> without touching data again, but the code does not say why.
> Can you put that in a comment, e.g.
>
>                 /*
>                  * STOP wins over SIGKILL here, and it has to.
>                  * stop may already have returned and freed
>                  * the worker, so data must not be touched
>                  * after this point.
>                  */
>
> >+                              vtsk->handle_sigkill(vtsk->data);
> >+                      }
> >+                      mutex_unlock(&vtsk->exit_mutex);
> >+                      if (fatal || stopped)
> >                               break;
> >               }
> >
> >@@ -51,18 +87,8 @@ static int vhost_task_fn(void *data)
> >                       schedule();
> >       }
> >
> >-      mutex_lock(&vtsk->exit_mutex);
> >-      /*
> >-       * If a vhost_task_stop and SIGKILL race, we can ignore the SIGKI=
LL.
> >-       * When the vhost layer has called vhost_task_stop it's already s=
topped
> >-       * new work and flushed.
> >-       */
> >-      if (!test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
> >-              set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
> >-              vtsk->handle_sigkill(vtsk->data);
> >-      }
> >-      mutex_unlock(&vtsk->exit_mutex);
> >       complete(&vtsk->exited);
> >+      vhost_task_put(vtsk);
> >
> >       do_exit(0);
> > }
> >@@ -88,20 +114,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
> >  */
> > void vhost_task_stop(struct vhost_task *vtsk)
> > {
> >+      bool in_signal;
> >+
> >       mutex_lock(&vtsk->exit_mutex);
> >+      in_signal =3D test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
> >       if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
> >               set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> >-              vhost_task_wake(vtsk);
> >+              if (!in_signal)
> >+                      vhost_task_wake(vtsk);
> >       }
> >       mutex_unlock(&vtsk->exit_mutex);
> >
> >       /*
> >        * Make sure vhost_task_fn is no longer accessing the vhost_task =
before
> >-       * freeing it below.
> >+       * returning, unless it is blocked in get_signal() (e.g. frozen o=
r
> >+       * stopped), in which case it will drop its ref and exit upon res=
uming.
> >        */
> >-      wait_for_completion(&vtsk->exited);
> >-      put_task_struct(vtsk->task);
> >-      kfree(vtsk);
> >+      if (!in_signal)
> >+              wait_for_completion(&vtsk->exited);
> >+      vhost_task_put(vtsk);
> > }
> > EXPORT_SYMBOL_GPL(vhost_task_stop);
> >
> >@@ -136,6 +167,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void=
 *),
> >               return ERR_PTR(-ENOMEM);
> >       init_completion(&vtsk->exited);
> >       mutex_init(&vtsk->exit_mutex);
> >+      refcount_set(&vtsk->refcnt, 2);
> >       vtsk->data =3D arg;
> >       vtsk->fn =3D fn;
> >       vtsk->handle_sigkill =3D handle_sigkill;
> >
>
> --- Thanks!
