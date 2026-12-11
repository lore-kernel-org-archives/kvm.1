Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957869;
	b=QIzQmSJJVUVoH5n8W/nY9TGvhKNXiqs3Z0Agv3ig/RNUYEidwEbBEyMaxpVS3NHEB7mo
	 fvAqHRMTDTkaTVyFIL1jEpk/qzMI3YbWr2h0nK/z1RVAZ2kIuhct8WuDORyu1QRkBbEjz
	 bdsOxsXEpzsZPjW7He/5/MwtJnQFQE5A2c8WnO7OytiWAHhDQ4YbKCHd+zXWJ2CLyHGcN
	 2TDW1EvTG2oUyHKBtZTG1NfTQpWRuGcvwl+cH+LN064Fh828UDt9+9NOHbcdzwrMotk44
	 KAUy4J7eTfe9DacerfXK0Hj+l7rrUc/EWY2Om7i8gYOyG98dPWp7Y0zXTRaDG6H/pAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
	b=kOkgWi4bSRi2DJBUf5wO9VskwH2SrMjnG3DWlFHzWS91dJND0at1hzTLNZovp3HvJY+z
	 SDxHFCX52R1chH/4Iptr4JSWfISQyESBACMxRMulSfM+O2taDmKBKAn+0R1ATekmtwuI+
	 GYa7UWu51jvR1rSrz/JkGMipaCQwyfL4noON0cnZk3bB8t2wB+Yf/+gTVpfplh0UuhOpr
	 6VneCZvqP1Fnk8D8gZfCZ0Z2t5TrGHjye8Q0MTKaZI7kveWljdQ7UjPoZYTDbY4RfbnU/
	 P1dBt8zjIPAI40bEED5vIViIighwwE9++MqgJZS2e/RTZsYH+3wiou7kW76AZmvNalw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2yB3Sb4;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FC0606A334
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2yB3Sb4
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so847552eec.0
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957867; x=1797562667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
        b=S2yB3Sb46N7OGGusKCnARSmCHWtHf23mCjhjmnHrVhoWJ60bHZnbnaSe3mcSdZ1nwk
         nd7nJg2kpBjSZvsLj8K30oT82Po7Kg/zxLuxrrVSmwRj5fxX2CCrlqcB2h15CalfbLmk
         HNJQdFV25A9Zk+M2nAuhY1FHPujsENTxLCgujJ1NiEg7+ik2z7N2VbY2d+bQOyMQtC+6
         TfugqoDieXyQBJ6rTJh0ZN95zDL1wt3jEkLwWFI3RdjWBcyqOyYFXZPIth6FQ2GIPamc
         Apm11V4ytCumcN5dwawR+xxUfnalGelsUdQJlJZ+eCinkIBmWzrBIUaGm3vcIqX9oPbx
         GHCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957867; x=1797562667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
        b=O5cieQiWhP47Tm1nTiR7M9viUEMvww87y8ZM/SbE+K2dbcT53Xtqaz499ZtHOlzwwn
         /73xiIu2niPxTHNtPAFcpTczx/TP8brLkOCwxqpGh/EcftfmPe6YNP3LXVHvpic0WcwR
         48IXjx5XlPZ8flOIWrICh20cnwKM18zeI8JdkdaeB9JF8ueKRrEjBvaK0SwFMroOXQ/X
         dsCFMh1j0DzzlNrvOWSkS2B53vr8l6Wv+DL8UgFWwGL/mWWNcWyDxHYdy/xxXXNp6xOM
         M5gm1m86Kvb13fMLv0ZXO3eEuj32741sk6F/4AvMo2F2IXDC3w46AxM/AOarNjdLwOoO
         Iv2g==
X-Forwarded-Encrypted: i=1; AL+hErG2hoIcZz8tgMsSGUmnW8MlWN2OoZ+9Jly/exY2ogaE78Z65jyb2gOQf4GKtQe/Q9MzWiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd/dMDsLrYSbde9bvu1QEWidO5nbDym97EkeBeBO+s4ZEN4yxe
	9T+cCYg8lwcUM1HWTBvDtksqhz9bLna6MM6rdB83J49Nmd3zjl8sY5u/
X-Gm-Gg: AZFdTZd4fJhCO1GczSVpR7j4kVVcNpSxenTGjd0imy+fM/1jT6sBa4T3G8pEOcjr0q6
	gq+dznhwdNHuRStcGCQjsQ1GtRGICnHZy/DtMkiB1l4eYELpTCilxLzZsLGvEZD8yDqlJf6Gf3q
	xqOBUVss8ED7MIHteIbqioE+Lhvy7XodkomWUZEuIeZZDRZ3VaUP04HUy6wKZ349L5RHb8ffdRo
	OfR/W+VxdGfA6odDsM5nXmI6VzWg1b4Ys/1KXa3GmBK4SWPvCel+sI38GpeImYDf6+zv9aHiUIi
	anQhELMl6mT6qIkBjNAVEHlIEVyVLiB0BOtSEFPXtxzNtQyFL9r3m6Fg9IYsXjuq9ki44UmBdlz
	tdjSTZKgju8Thcys2V1H0WABAZBEhi0z/rWTFUxvwGxB83RWZ0UjgisUdaEn3wl4Rotxo/arQ8u
	F2GqnSkY7VlAezYZ7HdVPv1NPm84WMYBK3TeH6CQGDQZuP+1woevzBKCbogRojJMS1flYq0zd4e
	RaG70K/tM8ss+ETICwlg0eINmAXxJdzjh0vucgl335Fl/r6iL/2mk/sCVh1tEvA+btexLkmxMO7
	lmDCaOoEYmy0kt5c/yoYXGcMZXJc
X-Received: by 2002:a05:7300:6d08:b0:376:5b99:a816 with SMTP id 5a478bee46e88-389e34467b2mr1213811eec.3.1796957866416;
        Thu, 10 Dec 2026 18:57:46 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:46 -0800 (PST)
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
Subject: [PATCH net-next v9 1/3] vsock/virtio: split socket lookup from locked RX processing
Date: Fri, 11 Dec 2026 02:56:53 +0000
Message-ID: <20261211025655.17892-2-physicalmtea@gmail.com>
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

Split virtio_transport_recv_pkt() so socket lookup is separate from
processing that occurs while holding the socket lock. This prepares the
receive path to retain a looked-up socket across multiple packets in a
later change.

Keep virtio_transport_recv_pkt() on its existing per-packet locking path.
Pass the caller-provided network namespace to the locked helper so reset
handling retains its existing semantics. Preserve source validation and
failure handling.

Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 net/vmw_vsock/virtio_transport_common.c | 132 ++++++++++++++----------
 1 file changed, 78 insertions(+), 54 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index f225f53ed4bab..bebf63115b263 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1774,6 +1774,80 @@ static bool virtio_transport_valid_type(u16 type)
 	       (type == VIRTIO_VSOCK_TYPE_SEQPACKET);
 }
 
+static struct sock *
+virtio_transport_find_socket(struct sockaddr_vm *src,
+			     struct sockaddr_vm *dst, struct net *net)
+{
+	struct sock *sk;
+
+	sk = vsock_find_connected_socket_net(src, dst, net);
+	if (!sk)
+		sk = vsock_find_bound_socket_net(dst, net);
+
+	return sk;
+}
+
+/*
+ * The caller holds sk's socket lock.
+ */
+static void
+virtio_transport_recv_pkt_locked(struct virtio_transport *t,
+				 struct sk_buff *skb, struct sock *sk,
+				 struct net *net)
+{
+	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
+	struct vsock_sock *vsk = vsock_sk(sk);
+	struct sockaddr_vm src;
+	bool space_available;
+
+	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
+			le32_to_cpu(hdr->src_port));
+
+	/*
+	 * The socket may have been closed or reassigned after lookup but before
+	 * its socket lock was acquired. Listener sockets have no assigned
+	 * transport.
+	 */
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (sk->sk_state != TCP_LISTEN &&
+	     !vsock_check_source(vsk, &t->transport, &src))) {
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		return;
+	}
+
+	space_available = virtio_transport_space_update(sk, skb);
+
+	/* Update CID in case it has changed after a transport reset event */
+	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
+		vsk->local_addr.svm_cid = le64_to_cpu(hdr->dst_cid);
+
+	if (space_available)
+		sk->sk_write_space(sk);
+
+	switch (sk->sk_state) {
+	case TCP_LISTEN:
+		virtio_transport_recv_listen(sk, skb, t);
+		kfree_skb(skb);
+		break;
+	case TCP_SYN_SENT:
+		virtio_transport_recv_connecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	case TCP_ESTABLISHED:
+		virtio_transport_recv_connected(sk, skb);
+		break;
+	case TCP_CLOSING:
+		virtio_transport_recv_disconnecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	default:
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		break;
+	}
+}
+
 /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
  * lock.
  */
@@ -1782,9 +1856,7 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 {
 	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
 	struct sockaddr_vm src, dst;
-	struct vsock_sock *vsk;
 	struct sock *sk;
-	bool space_available;
 
 	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
 			le32_to_cpu(hdr->src_port));
@@ -1808,13 +1880,10 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 	/* The socket must be in connected or bound table
 	 * otherwise send reset back
 	 */
-	sk = vsock_find_connected_socket_net(&src, &dst, net);
+	sk = virtio_transport_find_socket(&src, &dst, net);
 	if (!sk) {
-		sk = vsock_find_bound_socket_net(&dst, net);
-		if (!sk) {
-			(void)virtio_transport_reset_no_sock(t, skb, net);
-			goto free_pkt;
-		}
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		goto free_pkt;
 	}
 
 	if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
@@ -1828,53 +1897,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 		goto free_pkt;
 	}
 
-	vsk = vsock_sk(sk);
-
 	lock_sock(sk);
-
-	/* Check if sk has been closed or assigned to another transport before
-	 * lock_sock (note: listener sockets are not assigned to any transport)
-	 */
-	if (sock_flag(sk, SOCK_DONE) ||
-	    (sk->sk_state != TCP_LISTEN &&
-	     !vsock_check_source(vsk, &t->transport, &src))) {
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		release_sock(sk);
-		sock_put(sk);
-		goto free_pkt;
-	}
-
-	space_available = virtio_transport_space_update(sk, skb);
-
-	/* Update CID in case it has changed after a transport reset event */
-	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
-		vsk->local_addr.svm_cid = dst.svm_cid;
-
-	if (space_available)
-		sk->sk_write_space(sk);
-
-	switch (sk->sk_state) {
-	case TCP_LISTEN:
-		virtio_transport_recv_listen(sk, skb, t);
-		kfree_skb(skb);
-		break;
-	case TCP_SYN_SENT:
-		virtio_transport_recv_connecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	case TCP_ESTABLISHED:
-		virtio_transport_recv_connected(sk, skb);
-		break;
-	case TCP_CLOSING:
-		virtio_transport_recv_disconnecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	default:
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		kfree_skb(skb);
-		break;
-	}
-
+	virtio_transport_recv_pkt_locked(t, skb, sk, net);
 	release_sock(sk);
 
 	/* Release refcnt obtained when we fetched this socket out of the

base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0

