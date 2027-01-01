Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832828;
	b=AG7WhBj9ivqJ/Kl5J0pvYc2evVoZa2pHb8nRnD6XlNSEJDzLRXo4gJnX2s82gMJp3atF
	 0Pqsmoxv5Ro98qKbVJsm7X/F60s6b3pt8ImNDN14PoQcuNTX+/KbirWnNavMC1osoh/yF
	 UjjUyNLN6vdvmv2e9Z6mdq0onqzFvud2qdL6HtRbIUQl1kNiSgRCIi7bvauIPLafO98yJ
	 eOW9Rfh2rPagVUL6QwUHwEc0EA+YZz8YQcrbwmJXPFNavWPs/bjIbP1IaxD+dnNaxmMPO
	 l/zsaFZmwteuN4MUBbOnLpxa9IuttO/4V7f1E+aZEEawtXBUoCYEjUNRATv9kwDb4nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
	b=QA4HWBrZg6hMCOWNXTW58B+F/hzYEqVxUfAqjvl5jUtyFiJXidPrmRPX3wEkZyR9bPrd
	 1lPs/pd6dh4hNKMFNYPhqWyA3sQeqPbgIanmTTz9WF2Bs+ETvBUv2I32kBPO3sR77q/E+
	 92LNeAsltsOALy4Y/90lY6+WTLL7iV6RZ6OwuI/Cfz66n0D07AuJ620WzguIs698z1kIh
	 boWRG02WOTuCSD7oKdqQ9DDM4O/1uOpjtWCfps4F79HTKBj8i0R2SRahEhVhO+Ciy+HFE
	 +ibtdEHgoPahjlE+yektX1Uog68ZLHlAZWN479mKxTJroMDCcH74azfYSfN5UIj4ctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hq9Tk/5s";
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614C9606A691
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 19:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614C9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hq9Tk/5s
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so75244971fa.0
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832825; x=1799437625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
        b=Hq9Tk/5sW90BExiChfMAR4R/rgnEt2PMsiBacKWjmHmbZR2hp8XqUuzQbxg5fvTIKY
         21X8rvMnMOXuvCfRWeRQfkNBfudUw7awzGnZV8k1mMTlna1X3mEmKJjGCDOkTEBtW9dC
         VEMs5blekOOv1mdJM0uEc4yVdEdZEiU/160cRBZ4pCb2xcVbIhLb1B4FQhyfmdzuZBNm
         Z+8O/XiAwRX6SPpJetCvMkmaAcp23cqLuCXZn5uan46AwVSlUGSIfa2WrVkQRuPFlGjW
         2pFQ7qUDGwEpOcX6jJiWwk0L9flovYGQ/dyQM7W4reIwBklnCtheglqeVOw6YnxrsIWj
         refg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832825; x=1799437625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvdbDQ6Sgh7ftS+tyk3REspB6gskrPQE9PP8+0K5lX8=;
        b=BRUVHiMZKJspWpJ4TRuX6RbhjfERhTuv4hUU3HsTxooy4BX58XLGhB05zDDXA0mTS0
         Kr5x3OFASXx+8xzKl8yrMnmvuyJlbgMeZMv4y6cq1wYTrZzjnGAgO51nU40U7xR2a7Wy
         GDmpHZmTLs+eOVJy9mIEPaITRfOxC6pNB/5/GyL+RpQq+Sd4sk+ksOUiLqeijrMY8HQx
         /txmdaRGZj/gh8ZN4S6MOGovYNPVkLE9oa3in04W4kaxDMLDD0tLv/qYt2TzMn2OG1NK
         LJotkNgiz+H9IpM2tlDc6UXpBZxf2L4B6QYVJ/S60ZUrAsUuBNVtMogH6gaT+Dodp4jQ
         T73Q==
X-Forwarded-Encrypted: i=1; AL+hErHJrImspLrNHObuVw7LJgOH6DtSDcH7tw6wxUQdWiKFWGtolnsD4Ars4bQknBrQ3u5FxMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9OnL0vX0grFdhAo7jo9zTeAVi/C4dSd3uz6T5tukJ4qiZs3Ik
	cmBX7OnCUueUlPoUkdnkurY/KA11AhEz1dtPDA/oEeqBXXK2hOZdTMl9
X-Gm-Gg: AZFdTZcyDj+GVH2lpmkj9cDBjuI2tXCz5tK5gzverzbv/a83Z/Dg5DaFnA3UI9XdMmZ
	3p2EzOs+pUBg+7n0fDMDaaLFCoMwZM2e4TEq29670XKCqebvXSbGzdxD7KC0nP9tqt/LqTssqVy
	bXBMG26vFNzjXjwGf6fslylFcdVCHrry7MIvh+r3B+PfI5ditIkgO1VNJQdRVS20zNqX3HhdTL8
	fgD7j4cWvo9tMvifEnIP1228yfecnCkCCsn9Z6V35b3EcWu3zg7i/IG9qol43H4QPSonfAEi6ea
	wHuvE5OgH2mIpXVkNbo7ykbkBgkcsQ72q+K8aXSgLY03fow+LhulgoVbp2DnFhTRMVzfTthsw83
	JLK77PEI0l8YPm8R/pdJQMQSa3COLJX2qOp98JQwLNgCmrOrMzYULIaZZ/8y3jRL3/6aDPPXUEq
	ttP1H7S5UrGa8ocT/VAbd0gYVZOuak5WIkR/gReZ+B1dE+hJL9utkXw2G/DYbSjWDfKnrbR6Ke2
	+nA2QpEJKaeg44jkp9gC779FTrDIUk4Yoi/B+LgKr0WC0AhqH9M0Mnku//KxWHkzL7NJYHd5VFb
	KsVnjETOLh86Vk3QLYSUu++/+xjiq33fyoXpoQ8RlvuPPt7+oVLqrtzahM8OIF9o7OWq8GSzNOI
	jAKiEC340DT4y+P8AYZwbc3wjSGFNrCDsl7vaibCZF0QjGzWPm2/MRb0YQPgGXxxZ2b4=
X-Received: by 2002:a05:6512:3c9f:b0:5c5:1eb8:6f56 with SMTP id 2adb3069b0e04-5c59ec0e467mr6832068e87.12.1798832825194;
        Fri, 01 Jan 2027 11:47:05 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:03 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 6/8] tun: retry XSK TX when ring space becomes available
Date: Fri,  1 Jan 2027 21:45:36 +0200
Message-ID: <20270101194538.934666-7-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

If userspace posts TX descriptors and kicks a queue while the tap
TX ring is full, the wakeup returns without consuming any descriptors.
A reader can then drain the ring without triggering another XSK
wakeup, leaving the descriptors queued until the next userspace kick.

Take inspiration from tun_net_xmit() - set tx_pending before rechecking
ring space and pair the barrier with one on the consumer side.

Retry after tun or vhost_net consumes entries and after a ring resize.
Also mark TX pending at batch completion since dropping the last
descriptor can bypass the normal reader's refill path.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/net/tun.c      | 47 ++++++++++++++++++++++++++++++++++++++++--
 drivers/vhost/net.c    |  2 ++
 include/linux/if_tun.h |  3 +++
 3 files changed, 50 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 0f6ba89b2623..0fee4f027010 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -125,6 +125,7 @@ struct tun_xsk_pool {
 	struct tun_xdp_desc *descs;
 	spinlock_t lock; /* Protects XSK pool state (this struct's members). */
 	bool tearing_down;
+	bool tx_pending;
 	u32 nb_descs;
 	atomic_t descs_rem;
 	u32 readers;
@@ -586,6 +587,7 @@ static void tun_xsk_finish_batch(struct tun_file *tfile)
 	if (xsk_uses_need_wakeup(pool))
 		xsk_set_tx_need_wakeup(pool);
 
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, true);
 	tfile->xsk_pool.nb_descs = 0;
 }
 
@@ -635,7 +637,10 @@ static void tun_xsk_pool_set(struct tun_file *tfile, struct xsk_buff_pool *pool)
 	spin_lock_bh(&tfile->xsk_pool.lock);
 	tfile->xsk_pool.nb_descs = 0;
 	tfile->xsk_pool.readers = 0;
-	tfile->xsk_pool.pool = pool;
+	/* Serialize enabling retries with consumers that skip the barrier */
+	spin_lock(&tfile->tx_ring.consumer_lock);
+	WRITE_ONCE(tfile->xsk_pool.pool, pool);
+	spin_unlock(&tfile->tx_ring.consumer_lock);
 	tfile->xsk_pool.tearing_down = false;
 	spin_unlock_bh(&tfile->xsk_pool.lock);
 }
@@ -713,7 +718,8 @@ static void tun_xsk_pool_cleanup(struct tun_file *tfile)
 	if (tfile->xsk_pool.nb_descs)
 		tun_xsk_finish_batch(tfile);
 
-	tfile->xsk_pool.pool = NULL;
+	WRITE_ONCE(tfile->xsk_pool.pool, NULL);
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, false);
 	spin_unlock_bh(&tfile->xsk_pool.lock);
 }
 
@@ -1638,6 +1644,17 @@ static int __tun_xsk_wakeup(struct tun_file *tfile)
 		xsk_set_tx_need_wakeup(pool);
 
 	budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+	if (unlikely(!budget)) {
+		/* Publish the retry before rechecking space. Pairs with tun_xsk_retry() */
+		smp_store_mb(tfile->xsk_pool.tx_pending, true);
+		budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+		if (!budget) {
+			spin_unlock_bh(&tfile->tx_ring.producer_lock);
+			return 0;
+		}
+	}
+
+	WRITE_ONCE(tfile->xsk_pool.tx_pending, false);
 	produced = tun_xsk_produce(tfile, budget);
 	if (produced && xsk_uses_need_wakeup(pool))
 		xsk_clear_tx_need_wakeup(pool);
@@ -1650,6 +1667,22 @@ static int __tun_xsk_wakeup(struct tun_file *tfile)
 	return 0;
 }
 
+static void tun_xsk_retry(struct tun_file *tfile)
+{
+	if (!READ_ONCE(tfile->xsk_pool.pool))
+		return;
+
+	/* Publish freed slots before testing the producer's retry request */
+	smp_mb();
+	if (!READ_ONCE(tfile->xsk_pool.tx_pending))
+		return;
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	if (READ_ONCE(tfile->xsk_pool.tx_pending))
+		__tun_xsk_wakeup(tfile);
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+}
+
 static int tun_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
 {
 	struct tun_struct *tun = netdev_priv(dev);
@@ -2632,6 +2665,8 @@ static void *tun_ring_consume(struct tun_struct *tun, struct tun_file *tfile)
 		__tun_wake_queue(tun, tfile, 1);
 
 	spin_unlock(&tfile->tx_ring.consumer_lock);
+	if (ptr)
+		tun_xsk_retry(tfile);
 	return ptr;
 }
 
@@ -4234,6 +4269,7 @@ static int tun_queue_resize(struct tun_struct *tun)
 		for (i = 0; i < tun->numqueues; i++) {
 			tfile = rtnl_dereference(tun->tfiles[i]);
 			tun_force_wake_queue(tun, tfile);
+			tun_xsk_retry(tfile);
 		}
 	}
 
@@ -4371,6 +4407,13 @@ void tun_wake_queue(struct file *file, int consumed)
 }
 EXPORT_SYMBOL_GPL(tun_wake_queue);
 
+void tun_xsk_retry_tx(struct file *file)
+{
+	if (file->f_op == &tun_fops)
+		tun_xsk_retry(file->private_data);
+}
+EXPORT_SYMBOL_GPL(tun_xsk_retry_tx);
+
 /* For NETDEV_XSK_POOL_DISABLE handlers, which run under RTNL */
 struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
 {
diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index b8e2ef4661f4..16c708fc0618 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -191,6 +191,8 @@ static int vhost_net_buf_produce(struct sock *sk,
 		tun_wake_queue(file, rxq->tail);
 
 	spin_unlock(&nvq->rx_ring->consumer_lock);
+	if (rxq->tail)
+		tun_xsk_retry_tx(file);
 	return rxq->tail;
 }
 
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index db6619023f12..75befc0a4533 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -31,6 +31,8 @@ struct socket *tun_get_socket(struct file *);
 struct ptr_ring *tun_get_tx_ring(struct file *file);
 /* Callers must hold the consumer_lock of the ring of file */
 void tun_wake_queue(struct file *file, int consumed);
+/* Call after releasing the ring's consumer_lock. */
+void tun_xsk_retry_tx(struct file *file);
 struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev);
 
 static inline bool tun_is_xdp_frame(void *ptr)
@@ -82,6 +84,7 @@ static inline struct ptr_ring *tun_get_tx_ring(struct file *f)
 }
 
 static inline void tun_wake_queue(struct file *f, int consumed) {}
+static inline void tun_xsk_retry_tx(struct file *f) {}
 
 static inline struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
 {
-- 
2.43.0

