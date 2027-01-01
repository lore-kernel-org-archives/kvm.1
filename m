Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810842;
	b=ypGtySR8v0rzJsDPJ3Db0Mf3DfK1Uu1loJvf3J4nlwKIy9yrBsBrntoXh1qs+77i4wOS
	 X0v/eUB+X4waTcFdbG4hPS+B3QQvbw0MvDWrCCnMIwFDld99wqApTlrCFVXgG9/btZYZS
	 T3ArOeLaSYJj7Or/CEW3yB1ry/3g5HEUaiYx0Rqz0vC8ULKupUn7WNQv7Z5aA+8Q7F1QK
	 hVT+hPE5XO83Smg96byXfoXM1E4Ts57D/JNrl7+1R0GGHmV2XLhlRDD2XxntqsJXPd2u4
	 JP/jqwo1HfZSA8Pbka9hJcN/ESQpXfytJ98c5luZRV2dahv1VtfpDsYbC1l3kTNkYkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
	b=MCksSesJl5BLaDIaOGWH/FweCqv6QWkgnss2MAweTjKHCne81c1fIiMnYgney01aK5Fk
	 USBRtyDt6J/cGwxGZTOylhJfMUylXvZHmMI0etTDHvre32M5zy2cg27MxJnW74E2VKL4o
	 YYiWotfUC60ip2Fpue/ZaAWzfAYKalValWQ70A1lRczQTGf+QiGEs7JZ24/AhsW2MewTK
	 UJeO67CzDO7Wy6zUpLUPNEjmQspe95lLy7VT5umwDyb6e2pqqUJ+8xGZAcRtHGJ/XeN2u
	 xV4Fof9JQMmBAzc0ghtcV8ETTUscNkMCNI7als3jXFszsFqd+ZneFgw/91BFmXW67fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAX24Jn3;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0914606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 13:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0914606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAX24Jn3
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7470ce351so81017295ad.1
        for <kvm@vger.kernel.org>; Fri, 01 Jan 2027 05:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810841; x=1799415641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
        b=sAX24Jn3MECNcMD+LjpyhI582o4COlqYqscwaQShSF5fvst9s0Jk45Lty0hIuAGe7v
         4yho0J8tX75WI6V8Vz15Ok7yAI8dAiZSSWO4Ntl9wEj0AV4UjJUyacflsujTn6MfHtg5
         vMGG1DBQYu1dGu62riVKtGVm7a2IyPP4fICx4FA+MFAiiu88fHJGKnatYP5CJVVfP4ls
         aRcE9fcjpUL8mDmULVXboTBgzE5N5tACJuc2L3/LT/Jfo1aB+WQsT8kYVbw360dxWReF
         takh+rH3VQKI3d0/bds7EmPfkRVQEnJOKrx9dro+l2k7llhiKlA4AEg3idQpwN6C1fpn
         RjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810841; x=1799415641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
        b=cZLUBgjTR2GWBdMkTtIN9dEtcxKoAldHl88+CYlOjt38FemZHfWF1YF4jjEDgxZlEO
         KIPx5gAy3nK3GLuFeznVLeYuu8VhJsBWJTKuQfHda2L9UsMnazGIJ1GoxNBrYS6tQZp/
         okpUleQJUjNmILSrtqqcDMQ/1un56+PO1Zd1g5E626qAzX/tuKCIyYs3fBsQQLEThOqt
         o9VL8MRbBs0XXis4I/8OL+QmDo1cste4YWO+NCCUoOpD8EefWlOnNCiHNVOa21m7/lKx
         0Irq6AUCjQf7neM4G8IK/ZxpL/VU2S3qPD83Hs8+X/c8cfvXd1Dysz1rsOzn1/q/T2Gk
         byPQ==
X-Forwarded-Encrypted: i=1; AL+hErFVKBBu1rAEbZLojYK80EN0BOUs1LBaUX0IKrTSdc5Aj2tsVYW+HIabBsMsB9VTxJafX0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFigbzjpCKvgfcMfCuqGR+3pGu2ZE2ggnoszACMbpsd0kqJ4/Rx
	PYrknCRiQFdp0uPE3sAcOwytyXIWsrwsJCJ5zmadVpAvLd/wZNWy1Sxc
X-Gm-Gg: AZFdTZc/2UjO9TcYWj5of03Elv9u5Rq9FAOF45qqq0HhV3C+vv5wXqxxltcoHGTD/XV
	GViZ/3Jr3frswhyzSVKN39AoChwSx4ZhBes1w3+EWAJlPjMw4ntGD1Y55e619JWPA1W+YceJS4m
	C/i1Blh9SnYtiPj3XQWoQ6bZboHjh5Xn76E2kReYcw6dBLgVE6Bqk0O/7lpAHfiHfOxrvWSrbXW
	KHb4imDniuLV+4cy4yey9o4eaFGcw9GZCI9C+MzAA8WfuU1psjq8d3EMkFE/4/E3rrMrBsCzt/v
	WHfH2eFdbdTboJ2IlJQunOu+w23LESyQq8Ce3JMTGFTBb7iKCQDpzywemKKQysawM/XspT+EUcJ
	aKD2L5GV0LcIPWDqESZJsD7QaQuJl++LJF5HGKKgwsrHlSea0DWR5UQLs5Eeu34ldSCHURhZT4s
	ONqf6OSl8acUqDLkLzWcJINthp0sdVRA/QfPtlt5j5fqtk7D3GxjW1xMppj3GvZWDvvFOgc+IFa
	apG2MJDlfXzlD8p4yD6Yh67FY+XCFPgoo7OCEUAvfqEBLq/xBq9mVoLrKGuG+giYadgCv40s3QA
	rrPtMqypvCe9XN0+wopAtuDSoHzRAM2UbxnQtxpJWmNO6Xw=
X-Received: by 2002:a17:902:db0a:b0:2f7:6018:ee85 with SMTP id d9443c01a7336-2f771b06aa4mr271350395ad.0.1798810840900;
        Fri, 01 Jan 2027 05:40:40 -0800 (PST)
Received: from dbg-srv ([188.253.12.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7e3ea3a54sm144800365ad.66.2027.01.01.05.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:40:40 -0800 (PST)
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
	netdev@vger.kernel.org
Subject: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
Date: Fri,  1 Jan 2027 13:40:09 +0000
Message-ID: <20270101134009.45637-1-physicalmtea@gmail.com>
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

A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
without changing skb->data or skb->len. If the socket is then added to
a sockmap with an SK_SKB verdict program, a later data packet triggers
virtio_transport_read_skb(). It passes the full skb to
sk_psock_verdict_recv(), which ignores the vsock offset. With SK_PASS,
a 100-byte packet with 40 bytes already read is delivered as 100 bytes
instead of the remaining 60.

Commit a463f55c791b ("vsock/virtio: account only unread bytes in
read_skb()") fixed rx_bytes accounting for this case. The skb passed
to recv_actor() still contains the consumed prefix.

Trim the consumed prefix before calling recv_actor(). The prefix can
extend into page fragments, so skb_pull() is not sufficient. pskb_pull()
may allocate memory to linearize bytes that are about to be discarded.
Trim both linear data and page fragments in place, including zerocopy
skbs.

Fixes: 0df7cd3c13e4 ("vsock/virtio/vhost: read data from non-linear skb")
Link: https://lore.kernel.org/all/179172875205.434549.8636973340087490564@kernel.org/
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Hi Stefano, Bobby,

Sashiko pointed out this bug while reviewing my earlier vsock
optimization series. Since it affects sockmap, I'd like to fix it before
continuing the work to reduce CPU cycles.

Thanks,
Jia

 net/vmw_vsock/virtio_transport_common.c | 54 ++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a4..ae59ad2 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -11,6 +11,7 @@
 #include <linux/sched/signal.h>
 #include <linux/ctype.h>
 #include <linux/list.h>
+#include <linux/skbuff_ref.h>
 #include <linux/virtio_vsock.h>
 #include <uapi/linux/vsockmon.h>
 
@@ -1921,6 +1922,50 @@ int virtio_transport_purge_skbs(void *vsk, struct sk_buff_head *queue)
 }
 EXPORT_SYMBOL_GPL(virtio_transport_purge_skbs);
 
+/*
+ * RX skbs are neither shared nor cloned and have no frag_list.
+ * The consumed offset does not exceed skb->len.
+ */
+static void virtio_transport_skb_trim_head(struct sk_buff *skb, u32 offset)
+{
+	struct skb_shared_info *shinfo;
+	u32 headlen = skb_headlen(skb);
+	int i, k = 0;
+	u32 eat;
+
+	if (offset <= headlen) {
+		__skb_pull(skb, offset);
+		return;
+	}
+
+	if (headlen) {
+		__skb_pull(skb, headlen);
+		offset -= headlen;
+	}
+
+	shinfo = skb_shinfo(skb);
+	eat = offset;
+	for (i = 0; i < shinfo->nr_frags; i++) {
+		u32 size = skb_frag_size(&shinfo->frags[i]);
+
+		if (size <= eat) {
+			skb_frag_unref(skb, i);
+			eat -= size;
+		} else {
+			shinfo->frags[k] = shinfo->frags[i];
+			if (eat) {
+				skb_frag_off_add(&shinfo->frags[k], eat);
+				skb_frag_size_sub(&shinfo->frags[k], eat);
+				eat = 0;
+			}
+			k++;
+		}
+	}
+	shinfo->nr_frags = k;
+	skb->data_len -= offset;
+	skb->len -= offset;
+}
+
 int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_actor)
 {
 	struct virtio_vsock_sock *vvs = vsk->trans;
@@ -1928,6 +1973,7 @@ int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_acto
 	struct virtio_vsock_hdr *hdr;
 	struct sk_buff *skb;
 	u32 bytes_read;
+	u32 consumed;
 	u32 pkt_len;
 	int off = 0;
 	int err;
@@ -1947,10 +1993,16 @@ int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_acto
 		vvs->msg_count--;
 
 	pkt_len = le32_to_cpu(hdr->len);
-	bytes_read = skb->len - VIRTIO_VSOCK_SKB_CB(skb)->offset;
+	consumed = VIRTIO_VSOCK_SKB_CB(skb)->offset;
+	bytes_read = skb->len - consumed;
 	virtio_transport_dec_rx_pkt(vvs, bytes_read, pkt_len);
 	spin_unlock_bh(&vvs->rx_lock);
 
+	if (unlikely(consumed)) {
+		virtio_transport_skb_trim_head(skb, consumed);
+		VIRTIO_VSOCK_SKB_CB(skb)->offset = 0;
+	}
+
 	virtio_transport_send_credit_update(vsk);
 
 	return recv_actor(sk, skb);
-- 
2.53.0
