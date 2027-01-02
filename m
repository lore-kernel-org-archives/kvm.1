Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878809;
	b=VKCI0SX+midiXgUJxX9kskRFQuck8wc9n5LEg9yU+2ZPQkzbUynC9VjAOC5ygOck17D/
	 dAzJrLiHTy8rlHers4NIADKWmzr9syhzzRQsS4PLL3Ra5pn2L7jmOSnaWC7z39sIioBEG
	 AphOiExAxurcNBM1HyNEIVdzPvGP0dCC3wR7BC0OMwIzEgX/23wpJDoiGjkdMY43wcgnd
	 WUom4oE6eTEXSy4ZyPFfnr57kziBPiPDWgnFKB0NG6j3N4dAiwjFZhMYCn0pWL1v+IrtH
	 Na8s8hfRuNHMx8DBxxPYvUoUEI2BV/4bojcjbNCc7+SNePKF7b2mIK9tUJrpHGBA+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
	b=yCq7pFKHqohoVMf07lSl/LGhyG7Cb8mArcSOoowaEpIuroS6rtIhfTG24/9gs1XWuVQQ
	 QQbwQSMmCScl80O5Bd1kYFrw51afPXLQgiwf6PsWGfNVxk6BaiHCzVSUmwPZSY9XBAPI2
	 Bll0dLgI4xY8HnuK2CkAOZZEhv1+gEkZG61ivlQqFkcjO9yRtnooy6F5FCPIjBksI1/kz
	 Syukp78Z0bRTwmDas7Ffnb/axxywqH1K9Hz4ZZYmQ/6igsUJgr0c+IDnw7a5OUCKYIxMj
	 UdjhWmHw8M1vyQaggxpsnzzgNsso3zG7rpKCXnt/d3qNVfioEr3vyeS0T38IHtHYKRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H70h+5ok;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738E1606A684
	for <kvm@vger.kernel.org>; Sat,  2 Jan 2027 08:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738E1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H70h+5ok
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5794266eec.0
        for <kvm@vger.kernel.org>; Sat, 02 Jan 2027 00:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878808; x=1799483608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
        b=H70h+5okbsmAKbd5S8ydRxPyauBvR3YgJVctXmFa9ajGTIImIdBBBH9b3K1kBeB+31
         GeUgCugSZRkCAEDwSEur0duxB2iHZi8fe/Es6/6V97S76tYnO1qljYjLU4wkNAcNJnMb
         3h73azuMYv8KL6T8mdzuMusXI2j2/Lq8XfWyDRMGftIVr8hbQp7w7IKN3dHZ91/KySWA
         JRHeacg+AUFA2WFpP31J8Obt51XLbrdoA4qPZU7sIMKVRFRPT3cV6d5ZEYQUqFXLdq2l
         7hk2m8BP28y7NK6oh/jJylfqP1ULofISVOvKvu4N1wV5Aq+04tloe6XxE1lGqE9u1PbV
         KA3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878808; x=1799483608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
        b=o/9GbkCVVm4UJsxmIIf8z023Bg0Djgi1e8PLlOR6ofzkDfSABVccOqjh/O51W9iSBG
         iGKDuHSAfKArpOCtQFQzKsKSnwwZRb2PGGYMF8l4220L+lLedfG2uxAK4uUDFITMrui6
         kD7WipjeEkzZsp2pVhSEsysU0bUqUqyK7CqC034qnxnZHnVj8KVveaBVbJg8jdOG/NQ+
         TxJfnP0wajvT1KPMrzn/V0zvUOYIGmH7q5mo5i00+IoGL+dSJZWgEy8rfdAXvGR4ysDY
         CeJphJDYunChmxMSq2wFt4eAQj1YSMIjh3nSj7DjCK7GbjNrxO6PPmXgj2swFv6gP3VA
         a7Eg==
X-Forwarded-Encrypted: i=1; AL+hErE1722ZVuwesxsgFy6jQ7asMRGhjdhyOylelYa/jxiS/Pk9EhOMDDrAPKyxw71cpkmGZlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5L8waqIGNaqumuXImJlUdBs85mlGjiDXRCS92Te4BVfo3Bt8q
	7lWvvoeV4y7rWdVnbY2AlRh9wItvkaS8r0ExJ0vvvW8NNy3vnjxu1TzO
X-Gm-Gg: AZFdTZcNQuJ/f85y3oD/9wILnfhurVv8sy7U/l2hxKO+7+Fx9pp5tuCMeVmoiqQvWIo
	jyPB7vywDBjmKYNrWgS7p5O4lBAlnkf7fqa+LxweaM5BQhIijMI4GwhumnJ7T5JhVe2kgK1Cwga
	cximfMs+SvOTcM/aYQ3JlLq3G8dxyadUg5uu6Qjuw7ER/K7c2n7nOXPQvG1Nkexfm8Rn38cwWbN
	bwP43CU5pMyny0hRhap/vZRrgyDBVRsUXCrHgLcgni9foPEBKpgsxu/ikAhMjNSPU2/Afm2WmUG
	1HvLa822h7v2rEhyC9SDQ/akPH653k01bHzDogqQ+C+VC2lvYQeF9H5Jph4kVRmSalFq+Q6/CG1
	ZJSJSHZQTO/bcGoigZW+Fk+WTAKUsrj39vhbZbjaN+bWBgsfFgvA9l1iS6j527y7bMt5iuQUG2x
	KVRKIn/XApP46dIc6VS1oglo0oJJJIOic+vHZHZ+++3GSuXRZpd9penr3Zlc5yqCSxTAx3AU8+f
	Qakzt/AgZyrHGBhSCNfrEkHivGjKGRMwxxmKt1c266JZvCHlH24D20W/1in32kYjv5amD7YV5kq
	Ilf9HL3bqBaAA5+1v8InA3+3GheUOvPrMZPY
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr36081255eec.3.1798878807090;
        Sat, 02 Jan 2027 00:33:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm78193639eec.13.2027.01.02.00.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:33:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
Date: Sat,  2 Jan 2027 16:33:21 +0800
Message-ID: <20270102083321.642245-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

vhost_scsi_release() calls vhost_dev_cleanup(&vs->dev, false), which
skips synchronize_rcu() in vhost_workers_free() before freeing the
vhost workers.  This relies on the assumption from commit 5efd97e6f0c7
("vhost: synchronize with RCU readers when freeing workers") that
stopping the virtqueues in vhost_dev_stop() prevents any concurrent
vhost_vq_work_queue() callers.

That assumption does not hold for command completion.  The target core
calls vhost_scsi_release_cmd() from its target_completion kworker,
which queues svq->completion_work via vhost_vq_work_queue() ->
vhost_worker_queue().  After llist_add() and before
worker->ops->wakeup(), an awake vhost worker can run
vhost_scsi_complete_cmd_work() and release the inflight reference,
allowing vhost_scsi_clear_endpoint() to finish and
vhost_dev_cleanup(&vs->dev, false) to free the worker while the
kworker still accesses it under rcu_read_lock().

This is the same race fixed for vhost-net in commit 803b45f83129
("vhost: synchronize worker freeing on vhost-net teardown").  Pass
sync=true to vhost_dev_cleanup() in vhost_scsi_release() so
vhost_workers_free() waits for RCU readers and flushes workers before
freeing them.

Fixes: 228a27cf78af ("vhost: Allow worker switching while work is queueing")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Resend after mistakenly withdrawing v1; describe the target_completion
  kworker -> vhost_scsi_release_cmd() -> vhost_worker_queue() race path.
  Thanks to Ahmed Abdelfattah for pointing out the reachable path and
  independently reproducing it.
- Update Fixes tag from 5efd97e6f0c7 to 228a27cf78af as noted by Sashiko
  and Ahmed Abdelfattah.
- Rebase onto 4282ca8931bb.

 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 53fd58c..964caba 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2444,7 +2444,7 @@ static int vhost_scsi_release(struct inode *inode, struct file *f)
 	mutex_unlock(&vs->dev.mutex);
 	vhost_scsi_clear_endpoint(vs, &t);
 	vhost_dev_stop(&vs->dev);
-	vhost_dev_cleanup(&vs->dev, false);
+	vhost_dev_cleanup(&vs->dev, true);
 	kfree(vs->dev.vqs);
 	kvfree(vs->vqs);
 	kfree(vs->old_inflight);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0

