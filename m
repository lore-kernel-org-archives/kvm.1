Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957877;
	b=j9lTftd/AuG9Lc4zer40MbEmhPf2UVMFBmQQcMwX2pTwNxub+GbMU/mVxBOwYNW1L9/W
	 ZqjE+ybSCjk17A75yCxVe0NlSMjoX2if7teeLcluibzw2rTwtSJMZI06KMPdLgZfUblsA
	 ciaXhERCUnj8VrWbhOz/QmWMwbtxNJ09ZIkbBKU4SZmkRpN9miYL6C8ixA/MXoN1XTDf0
	 iWQQpyr3B6t0/0EDfiIpvvpWOlr17IdTTIQbhAtXCUcU1VrjcO350HmZtGzPJENXT/V+W
	 anCh0if2RabiJaj0Ycw3FgJ0gszqmCgFecUI+YAN8AwFE4DGl6I+K4xn//WN7gtLnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ZKPVucJXveXsnRaeWvUOxSjLo5V+992wR6rKrUARpg=;
	b=Eqv6HhEaeiLEAP2LpTRP8Efec/gbr9j+seNVl8pskl0SXiAnc94JGImVcDco9e+wQGcY
	 mrV7utchCMLw68AvEXhBq2OQewFuW9zJGHNtz8+9OC5jzcU7gdxeto3z6dJP4BvoO+GX3
	 K4WB21rcq7qaqMLZQUO8C7rvms3JQj2x1/9BsyiX62/6Lvf2dXQiwmRzpr6DFX6CYCz2O
	 gR3nVg7RvrKq8h9/MQMSSVkRPrZnGazEp67WDb/3h/3WwoqMf3de5OPDYESGPnZH27zSm
	 9WaeMckMTbvd0fHkmtkUiGwhAgPqSrSwRfAZKzMv3gc3lZmwAij68z+5F3LibQTG98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nxfq34D5;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B8606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nxfq34D5
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389b2887035so454642eec.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957876; x=1797562676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZKPVucJXveXsnRaeWvUOxSjLo5V+992wR6rKrUARpg=;
        b=Nxfq34D5P8KnG08/V2lD2x62eVsVIGb4kh8goNjJ7x+j86vu536dfnxp21E8wrQB9G
         vtzpiPNUA8jdvtJfE7b2hdG9xTmLyRE4Gjz74eR3F6zH5uRk2eQ+nqLpjVyMxnC0Ghqr
         M5eYuyO4wY/Srb9or6OoiwvW127hD8tEBzYZmoUm3FlT93S5yPFVbKZgPcLyWQ7uJXYf
         hCt43S0PMZ4Ass5bAg6Di2Nvhw59uQc0yBjsq/GENUcIPdVTZ/yq5EovezFPgmDnByPP
         4unmxLYvAzDtvLpBFMs9wTZ2rm0TrY72CJKe7n3WnVcmYN0wCqAy6BXznMr5WwC2q1MF
         7sTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957876; x=1797562676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ZKPVucJXveXsnRaeWvUOxSjLo5V+992wR6rKrUARpg=;
        b=InY8+omTjF7ibtLCtlWXeIg/zX+t3W1mGMi1qWOgJ3crYbu9dvaXRTYxUFj4sv9Bp/
         xmGwLSvqaixmejRcOo7rU3F3mBLHxy2tejkEkm4O9r2Gq31vjQO3CB2+/uadZXXgCEE9
         VYvzF3IP3PqQwzieectnvesxCo+GwKHQw5yKuVdMnfP0Eplojdt5bfITOYKtLCwCB0KN
         e2V47VHUpSICAHvDRXBb0H8dVUHowI85cax1keaNZET/nd90B+o2tu3diM8VaZH6zUDD
         tLskR32IJ5QmXIkjImIvu7Us5fIoMs2Ij0vIRGWqsnUrRv7GIQ9v5rrUiFOAZW6EmXn1
         /OXg==
X-Forwarded-Encrypted: i=1; AL+hErGWm96Ja6zBosTMGex0x8wqf5Tlq56lBwa17geTC/+r+vT94OTJ0mchSWfkWjEMSYtpMjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4U1Thsbda5o8xB/ixVz3j4d/FS4nxDQ4phtTA0Q8SoJYPBYoW
	zl+Mm0KvfR7YIpVAvRVcTf3Ex3CkuLPgFe9TE5eihqWMsddTtIWPp1S+oJTkKtPi
X-Gm-Gg: AZFdTZf8tWHsLLhEJpbNcSvNBSS1NE85mO5k2rBaB3+v+AjfJWJCmnGufq5vZ2S7+kX
	RhIP5fuHhpa1s8G0TpX8cnmRON/+rLltop4l7zq3eg5fn8pPFpqx2wf8ye09XrE1D3UD2QwRE0M
	SXDsvOMea9CpjZLfDLx03Ik/gcTC1r3T5UwgWEzK4Is7H94cjF4AI1cly5b0unm+y8f4W6k7soE
	SLBOzEdUD088BWRjN++OSvJCib824oksPO+Epe6vlS4EJqhlTosFJD73A8EgzpPq+t732KLPrhn
	KGMlSI2M8qUAm+V+V4oiNhbgpMimgGvELIfc8YCBuL3SUFuoMTinkCg16Z3k2+EPV9b8aIX5xi6
	pyDX2zmGxqpcRKd9wq5O797Je5kePhLsXvQaqk/2p3zLXWx6guLa/vxga/47SUosV74qe1UITl6
	9WmUf2xH2Bp2YrYPmmGe1uEvivKRj4hDhoOMQjS25fkhfJEoFrGa1IgTf154IGwAT5ZX5hfsYD+
	YAY+271zi7FekCu+HSOny2XpGtEG4i34sS1RO4Q/4aoH664egRRr6ABz/XzJu9qsbv1krS4wfOj
	Wf1SmrHj12Q4ChIL4EQpQk2CmlbC
X-Received: by 2002:a05:7301:3b8f:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389e365a1b7mr1198516eec.28.1796957875918;
        Thu, 10 Dec 2026 18:57:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 3/3] vsock/virtio: amortize RX socket locking for stream packets
Date: Fri, 11 Dec 2026 02:56:55 +0000
Message-ID: <20261211025655.17892-4-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
References: <20261211025655.17892-1-physicalmtea@gmail.com>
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

The virtio-vsock RX worker looks up a socket and takes its lock for every
packet. Retain the connected lookup reference and socket lock across a
bounded run of STREAM/RW packets for one established socket.

Reuse the locked socket while packets match the same flow. Finish the
batch on a flow change, non-RW traffic, or a change to the socket state.
A connected lookup miss falls back to the existing receive path, which
can still find a bound socket.

Limit an uninterrupted socket-lock ownership interval to 64 packets. The
limit uses VHOST_NET_BATCH as a reference; it is a policy choice rather
than a protocol limit.

Beyond this limit, a larger batch would only further amortize socket
lookup and lock/unlock operations, while virtqueue work, validation,
tracing, skb ownership, credit update, and queueing remain per-packet. I
therefore expect diminishing returns while the uninterrupted socket-lock
interval continues to grow, but I have not measured larger limits yet.

Only the guest virtio RX worker is changed. The benchmark exercises the
host-sender-to-guest-receiver direction, where this worker is on the
receive path. I have not measured the corresponding worker and socket-lock
overhead in vhost-vsock or vsock_loopback, and they use different worker
and locking models. Leave those paths unchanged pending separate policy
and validation. I plan to evaluate vhost-vsock separately as follow-up
work.

Performance:

Tested on a single-stream vsock connection (one Guest receiver thread on
CPU0, virtio-vsock IRQ on Guest CPU1, fresh QEMU Guest per state, with 16
accepted, balanced AB/BA pairs per payload). The host uses vhost-vsock.

For throughput, vsock_perf runs on the host as the
sender, with a custom single-threaded Guest receiver pinned to Guest CPU0
using blocking recv(). The table uses a 64K buffer. The virtio-vsock
IRQ/RX worker is pinned to Guest CPU1. To normalize run times across
payloads into a bounded, deterministic window and avoid long runs being
skewed by host background noise or virtualization scheduling jitter,
transfer sizes scale proportionally with the request size (64B/64M,
256B/256M, etc.), capped at 2G for 4K-64K. The custom receiver keeps the
recv() size and count explicit; vsock_perf's receiver uses poll()+read().

End-to-end RX throughput
(64K Guest recv() size, SO_RCVLOWAT=1; Gbit/s):

  payload  baseline RX  series RX  throughput change (95% CI)
           (Gbit/s)     (Gbit/s)
  64B          0.1212      0.2555  +110.81% [+106.99%, +114.70%]
  256B         0.5551      1.0212  +83.95% [+79.94%, +88.06%]
  512B         1.0568      1.8761  +77.53% [+73.02%, +82.15%]
  1K           1.9260      3.1453  +63.31% [+58.58%, +68.17%]
  4K           3.9497      7.5715  +91.70% [+86.36%, +97.19%]
  8K           4.8355      8.0738  +66.97% [+62.71%, +71.33%]
  16K          5.4708      8.0804  +47.70% [+44.61%, +50.86%]
  64K          5.8880      8.2147  +39.52% [+35.87%, +43.26%]

Fixed-syscall stress test
(receiver recv() size = sender write size; Gbit/s):

  payload  baseline RX  series RX  throughput change (95% CI)
           (Gbit/s)     (Gbit/s)
  64B          0.1435      0.2750  +91.60% [+82.19%, +101.50%]
       recv() calls (baseline/series): 1048577/1048577
  256B         0.4218      0.9659  +129.00% [+110.65%, +148.95%]
       recv() calls (baseline/series): 1048577/1048577
  512B         0.8062      1.6979  +110.60% [+94.49%, +128.04%]
       recv() calls (baseline/series): 1048577/1048577
  1K           1.5116      2.9585  +95.72% [+85.22%, +106.82%]
       recv() calls (baseline/series): 1048577/1048577
  4K           3.0190      6.3147  +109.16% [+99.17%, +119.66%]
       recv() calls (baseline/series): 537756/525298
  8K           4.0434      7.3899  +82.76% [+75.28%, +90.56%]
       recv() calls (baseline/series): 276505/263947
  16K          4.9556      8.2543  +66.56% [+61.89%, +71.38%]
       recv() calls (baseline/series): 147233/132504
  64K          5.8581      8.2548  +40.91% [+36.91%, +45.03%]
       recv() calls (baseline/series): 50990/33103

Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 include/linux/virtio_vsock.h            |  8 +++
 net/vmw_vsock/virtio_transport.c        | 45 ++++++++++++-
 net/vmw_vsock/virtio_transport_common.c | 89 +++++++++++++++++++++++--
 3 files changed, 135 insertions(+), 7 deletions(-)

diff --git a/include/linux/virtio_vsock.h b/include/linux/virtio_vsock.h
index f91704731057e..fff7580fc543e 100644
--- a/include/linux/virtio_vsock.h
+++ b/include/linux/virtio_vsock.h
@@ -282,6 +282,14 @@ void virtio_transport_destruct(struct vsock_sock *vsk);
 
 void virtio_transport_recv_pkt(struct virtio_transport *t,
 			       struct sk_buff *skb, struct net *net);
+
+/*
+ * For length-validated STREAM/RW packets. A non-NULL *batch_sk owns a socket
+ * lock and a connected lookup reference that the caller must release.
+ */
+bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
+				     struct sk_buff *skb, struct net *net,
+				     struct sock **batch_sk);
 void virtio_transport_inc_tx_pkt(struct virtio_vsock_sock *vvs, struct sk_buff *skb);
 u32 virtio_transport_get_credit(struct virtio_vsock_sock *vvs, u32 wanted);
 void virtio_transport_put_credit(struct virtio_vsock_sock *vvs, u32 credit);
diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
index 4f9aa9c4c3aa5..a21579c4d2650 100644
--- a/net/vmw_vsock/virtio_transport.c
+++ b/net/vmw_vsock/virtio_transport.c
@@ -22,6 +22,12 @@
 #include <linux/mutex.h>
 #include <net/af_vsock.h>
 
+/*
+ * Bound the number of packets processed while an RX worker owns a socket
+ * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
+ */
+#define VIRTIO_VSOCK_RX_BATCH_MAX	64
+
 static struct workqueue_struct *virtio_vsock_workqueue;
 static struct virtio_vsock __rcu *the_virtio_vsock;
 static DEFINE_MUTEX(the_virtio_vsock_mutex); /* protects the_virtio_vsock */
@@ -633,6 +639,9 @@ static void virtio_transport_rx_work(struct work_struct *work)
 {
 	struct virtio_vsock *vsock =
 		container_of(work, struct virtio_vsock, rx_work);
+	struct sock *batch_sk = NULL;
+	unsigned int batch_pkts = 0;
+	struct sock *prev_batch_sk;
 	struct virtqueue *vq;
 
 	mutex_lock(&vsock->rx_lock);
@@ -685,11 +694,45 @@ static void virtio_transport_rx_work(struct work_struct *work)
 			/* Force virtio-transport into global mode since it
 			 * does not yet support local-mode namespacing.
 			 */
-			virtio_transport_recv_pkt(&virtio_transport, skb, NULL);
+			if (hdr->op != cpu_to_le16(VIRTIO_VSOCK_OP_RW) ||
+			    hdr->type != cpu_to_le16(VIRTIO_VSOCK_TYPE_STREAM)) {
+				if (batch_sk) {
+					release_sock(batch_sk);
+					sock_put(batch_sk);
+					batch_sk = NULL;
+					batch_pkts = 0;
+				}
+
+				virtio_transport_recv_pkt(&virtio_transport,
+							  skb, NULL);
+				continue;
+			}
+
+			prev_batch_sk = batch_sk;
+			if (!virtio_transport_recv_pkt_batch(&virtio_transport,
+							     skb, NULL,
+							     &batch_sk)) {
+				batch_pkts = 0;
+				continue;
+			}
+
+			if (batch_sk != prev_batch_sk)
+				batch_pkts = 0;
+
+			if (++batch_pkts >= VIRTIO_VSOCK_RX_BATCH_MAX) {
+				release_sock(batch_sk);
+				sock_put(batch_sk);
+				batch_sk = NULL;
+				batch_pkts = 0;
+			}
 		}
 	} while (!virtqueue_enable_cb(vq));
 
 out:
+	if (batch_sk) {
+		release_sock(batch_sk);
+		sock_put(batch_sk);
+	}
 	if (vsock->rx_buf_nr < vsock->rx_buf_max_nr / 2)
 		virtio_vsock_rx_fill(vsock);
 out_nofill:
diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index bebf63115b263..8764405c07c4b 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1787,10 +1787,21 @@ virtio_transport_find_socket(struct sockaddr_vm *src,
 	return sk;
 }
 
+static bool
+virtio_transport_recv_pkt_set_owner(struct sk_buff *skb, struct sock *sk)
+{
+	if (skb_set_owner_sk_safe(skb, sk))
+		return true;
+
+	WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
+	return false;
+}
+
 /*
- * The caller holds sk's socket lock.
+ * The caller holds sk's socket lock. Return false if socket/source validation
+ * rejects the packet.
  */
-static void
+static bool
 virtio_transport_recv_pkt_locked(struct virtio_transport *t,
 				 struct sk_buff *skb, struct sock *sk,
 				 struct net *net)
@@ -1813,7 +1824,7 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
 	     !vsock_check_source(vsk, &t->transport, &src))) {
 		(void)virtio_transport_reset_no_sock(t, skb, net);
 		kfree_skb(skb);
-		return;
+		return false;
 	}
 
 	space_available = virtio_transport_space_update(sk, skb);
@@ -1846,6 +1857,8 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
 		kfree_skb(skb);
 		break;
 	}
+
+	return true;
 }
 
 /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
@@ -1892,10 +1905,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 		goto free_pkt;
 	}
 
-	if (!skb_set_owner_sk_safe(skb, sk)) {
-		WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
+	if (!virtio_transport_recv_pkt_set_owner(skb, sk))
 		goto free_pkt;
-	}
 
 	lock_sock(sk);
 	virtio_transport_recv_pkt_locked(t, skb, sk, net);
@@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 }
 EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt);
 
+bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
+				     struct sk_buff *skb, struct net *net,
+				     struct sock **batch_sk)
+{
+	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
+	struct sock *sk = *batch_sk;
+	struct sockaddr_vm src, dst;
+
+	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
+			le32_to_cpu(hdr->src_port));
+	vsock_addr_init(&dst, le64_to_cpu(hdr->dst_cid),
+			le32_to_cpu(hdr->dst_port));
+
+	if (sk && !vsock_connected_match(vsock_sk(sk), &src, &dst, net)) {
+		release_sock(sk);
+		sock_put(sk);
+		*batch_sk = NULL;
+		sk = NULL;
+	}
+
+	if (!sk) {
+		sk = vsock_find_connected_socket_net(&src, &dst, net);
+		if (!sk)
+			goto recv_pkt;
+
+		if (sk->sk_type != SOCK_STREAM) {
+			sock_put(sk);
+			goto recv_pkt;
+		}
+
+		lock_sock(sk);
+		*batch_sk = sk;
+	}
+
+	trace_virtio_transport_recv_pkt(src.svm_cid, src.svm_port,
+					dst.svm_cid, dst.svm_port,
+					le32_to_cpu(hdr->len),
+					le16_to_cpu(hdr->type),
+					le16_to_cpu(hdr->op),
+					le32_to_cpu(hdr->flags),
+					le32_to_cpu(hdr->buf_alloc),
+					le32_to_cpu(hdr->fwd_cnt));
+
+	if (!virtio_transport_recv_pkt_set_owner(skb, sk)) {
+		kfree_skb(skb);
+		goto release;
+	}
+
+	if (!virtio_transport_recv_pkt_locked(t, skb, sk, net) ||
+	    sk->sk_state != TCP_ESTABLISHED || sock_flag(sk, SOCK_DONE))
+		goto release;
+
+	return true;
+
+release:
+	release_sock(sk);
+	sock_put(sk);
+	*batch_sk = NULL;
+	return false;
+
+recv_pkt:
+	virtio_transport_recv_pkt(t, skb, net);
+	return false;
+}
+EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt_batch);
+
 /* Remove skbs found in a queue that have a vsk that matches.
  *
  * Each skb is freed.
-- 
2.53.0

