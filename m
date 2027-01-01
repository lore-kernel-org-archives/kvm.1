Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810799;
	b=D3uI6zZuSHgcyfVGxT14jQts62melRLMBZbnKXU8cIS7LnuzzZeATc6jB0V0dUC6kGVM
	 5LW5rLw2HOr7PaMSmhOBv9LKzdH1o5SOBJe6/5Gjhh2f20VqG+RctVmGI//DG/p3WFzk0
	 i+RP4Pg/9j9jSZlbC1VPArZQ4yvRISyxu/XvLoI1pBFVvym1V1twMLFvbxKddac93prFt
	 IC3758QLjjSKIMueZZ5ppaXZnhRR3eycxEI1Lum17azEo2BIw1g6SfaiTplsMPk1O3k9n
	 jU3aHZ2cgoX2slfeH2Uku/Y2GL638frsjpE1DAPcX3G/TXLAC280g+I9hP2nS9k7rvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6RBL1CqLoEQoqTLJph0OospU3UndQMl4f+FrbuR/dd0=;
	b=QkaA6e+85nZOYTTBE2XraHsRYdB6jlcM2i1Zu9Z2DzMPAQ92pz3b0A8WPwwevc1gOWur
	 gx16F6bc0KNAQDkXW08xMYozavtOMABVnrbwgLjCcwl6xubYTHXS1fxkRAh0Pc9yZKiUJ
	 Qfb/XGfNgn/yEtk0kF+doX0OKXEse73ECk8bT4LX7VDfAcy/fco0ZYNgGhxk9z/rysFCA
	 1zO0PnO7FZLWhKWE86pyVWsydJZ3kZM+4yrJ0psELapAj0KVTwv9wIzTrS8L0hgzO62dL
	 D+H0pNwu41AG/Km6iEpclCVpEFNfKHOkelf8wzNwTLAuvl4NT8yi2dmB8YVE15WZinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuFCuBIx;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15107606A685
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 13:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15107606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuFCuBIx
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f775b08c86so47824145ad.0
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 05:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810798; x=1799415598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RBL1CqLoEQoqTLJph0OospU3UndQMl4f+FrbuR/dd0=;
        b=vuFCuBIxIR/Bj+bkffxGFnz12IPmePteLWRC+V2LKkJ+nWP9vAIgIpXB3R2aPkf1EN
         u/QFEa9xsJ7F+1WE1v5ew2IBMuhTfmzI51kTZltWkmg9CvGmQrtT58WGQvCZs2PsgiC5
         VJX/o4M7QRgIhheug6L3NlqL1stYfjDl40HRCr6UItjOH/E5ncdnmvs6cqXgoD/1Us8A
         mXDo9sTI+DOde8edVNHzw7u2ApWV8aHAOs0bAlUWugZp6qvIpiesEwgNbiVCOXW5AP8q
         dufuVOGHjY0smgh1zWF81C/eP5SFBUvhg6hIO9y466FuQA2Qk/3ERkfEPO5qZh8kKo7u
         7w8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810798; x=1799415598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RBL1CqLoEQoqTLJph0OospU3UndQMl4f+FrbuR/dd0=;
        b=bLCGnWeEg1eFK7fXejTqvWz2MMtQY6fNiQuwP79FCn5gVNiW2vN/XlnnARHBgjhpzp
         Kik1iuwADgVMxXEBJ5hBGyyAn9PjjWtFuu7fdOiiQVGtOp16+/eJ4/EdNZwyOrAqn/91
         BFxgZf/G0lA3qO589LNFBCk37qDvTeny+oScuoUUnlzISGfZViuHQKVzx447MWOX7PMD
         nQpee4Ga/SWCcvScVhh/5ArShCMSjTwa3mKka0Kbke9A3bu6713dX7kevvILP5k0Seo9
         FQO36Jx+HWR3/mqyZgUpHOy2IQdoT7I8wDbiROywoNrNHTz5AnermzkqzCAxGUcWbfQT
         sqtQ==
X-Forwarded-Encrypted: i=1; AL+hErGiqvqDCoAZHp1BwM6OQ8Njzz3Cs6PuHPmCHzo6ynIXFTFUWutfNxqy+t4jatCRjXoB0co=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBoMSKEH7QqVn0CA2GIPeq3IhlJICvcL116/ZdsWYMyry8wYpg
	7BU4QDC4WcSAX+2nJxEq7b+F7wy7qJrQnYgIrsl+nhfJAhtsOpWZF8IV
X-Gm-Gg: AZFdTZfElU8tfc9oVZIvRKfr2VtnGTOdtojqn9n+ixH5ClM75GKv0V1WgCk0hjiwpwi
	kv/WyVgGF+z09e+1gs5Y28jGRj5DxSAHzgaxKHbqnKt+gX3ynylr6+Pw05cNoz5TuhypIUqMnaT
	3ChDgL13FK0GmMJGBf7OjA2vCdtMmzgSSyMoM3ys8mmGbb+QDmSKIsYXGYc425qsayg0KZ9Sf77
	ZkORyvwuvqKaMfNDz7kGdHSaFzlTbMPahbLTjil6qinH8TMrqoMIcMenKJ3aoAFo2DFvS5ZfB+/
	b8PpdylFVkN2o7hglrxvZdMQwMXDYyKXf7hD9cNwNgZIvNg1pGu0Gn8kDxk9M1On6tPrHd/wEef
	j3fmm4yWxcTVM23tJ/eLY1yvDPlEL5hLZ3nwj8quUYj0iB9treJQ6Axeu7S//FtVd0vsA9hbn8v
	VID8kxqW5tpQ2YKYYtgqhXBAc8nR4/OW+jLVCGcE2RnLqpT8Y0BIIRBYf5Ik8dMdkEd7FFsxZ1O
	8YmsBlDTfeeaNkPMana/nxGuBevuuDW0qsSWEbI1raRlI332nrUC2YofsxbQFAAfK3HdUjb7u1I
	tYuDksqW/sFOH1vNwQmaNJ8LAqPpyHgLC4La4hFBT8iNUV8=
X-Received: by 2002:a17:903:2284:b0:2f7:3736:6c7b with SMTP id d9443c01a7336-2f772110c91mr242515675ad.7.1798810798105;
        Fri, 01 Jan 2027 05:39:58 -0800 (PST)
Received: from dbg-srv ([188.253.12.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm237252865ad.56.2027.01.01.05.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:39:57 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net] vsock/virtio: set socket owner on collapsed RX skbs
Date: Fri,  1 Jan 2027 13:39:21 +0000
Message-ID: <20270101133921.45540-1-physicalmtea@gmail.com>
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

virtio_transport_recv_pkt() attaches every received skb to the target
socket with skb_set_owner_sk_safe() before queuing it on vvs->rx_queue.
When virtio_transport_collapse_rx_queue() merges small queued skbs into
a freshly allocated linear skb, however, it leaves new_skb->sk as NULL.

When the socket is attached to a BPF sockmap/sockhash with an SK_SKB
verdict program, sk_psock_verdict_data_ready() invokes
virtio_transport_read_skb(), which dequeues the collapsed skb and passes
it directly to sk_psock_verdict_recv(). The BPF program runs before
sk_psock_verdict_apply() calls skb_set_owner_r(), so skb->sk must already
be set by the transport.

bpf_convert_ctx_access() turns reads of ctx->family into instructions
that dereference skb->sk without a NULL check. A verdict program reading
this field on a collapsed skb therefore causes a kernel NULL pointer
dereference:

 BUG: kernel NULL pointer dereference, address: 0000000000000010
 RIP: 0010:bpf_prog_484684d8cbd6e0dc+0x10/0x28
 Call Trace:
  bpf_prog_run_pin_on_cpu
  sk_psock_verdict_recv
  virtio_transport_read_skb
  vsock_read_skb
  sk_psock_verdict_data_ready
  vsock_data_ready
  virtio_transport_recv_pkt
  vhost_vsock_handle_tx_kick

Attach the receiving socket to each collapsed skb with
skb_set_owner_sk_safe() so collapsed skbs preserve the same ownership
invariant as non-collapsed skbs on vvs->rx_queue.

Fixes: 2a12c05aef21 ("vsock/virtio: collapse receive queue under memory pressure")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Hi Bobby, Stefano,

While looking into some follow-up optimizations, I came across your
discussion about skb ownership in [1].

I traced the receive path and reproduced the NULL pointer dereference
through /dev/vhost-vsock, using a BPF_SK_SKB_VERDICT program that reads
ctx->family. sk_psock_verdict_recv() runs the program before the
skb_set_owner_r() call, so reading ctx->family dereferences skb->sk
while it is still NULL.

This patch adds the skb_set_owner_sk_safe() call Bobby suggested.

[1] https://lore.kernel.org/all/20260626134823.206676-1-sgarzare@redhat.com/

 net/vmw_vsock/virtio_transport_common.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a4..6e477ad 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -483,6 +483,7 @@ virtio_transport_collapse_rx_queue(struct virtio_vsock_sock *vvs,
 				   u32 min_to_free)
 {
 	struct sk_buff *skb, *next_skb, *new_skb = NULL;
+	struct sock *sk = sk_vsock(vvs->vsk);
 	struct sk_buff_head new_queue;
 	u32 saved = 0;
 
@@ -541,6 +542,12 @@ virtio_transport_collapse_rx_queue(struct virtio_vsock_sock *vvs,
 			if (!new_skb)
 				break;
 
+			if (WARN_ON_ONCE(!skb_set_owner_sk_safe(new_skb, sk))) {
+				kfree_skb(new_skb);
+				new_skb = NULL;
+				break;
+			}
+
 			memcpy(virtio_vsock_hdr(new_skb), hdr,
 			       sizeof(struct virtio_vsock_hdr));
 			virtio_vsock_hdr(new_skb)->len = 0;
-- 
2.34.1
