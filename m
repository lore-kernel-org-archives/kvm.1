Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=nACtElWkcAm+kcVCggdpB5hf5TO6LyI13ymsPKTK45Pa6AX5ohcq9iglTfwhJHVIN8Gp
	 Dpr6+R7eYdNEUbDm1lnWRKkeLKm03e7v8oHG3/YX0j6m7Jv1/h6SuvZvgtHhgdrnFI1cU
	 0YDHZxNMwQHc7ZI7EX4gpL+u3snGSRNThfB23995h+U16fZPRAsEug3q4E6o/CnMT2sv/
	 i1ppZRClg7MJj388sH/AJ3UMnnEGLoBGX4VnvzwmcYBgNGlC1sxkU7QLBKAxTMwgAPWDw
	 0YYYBXIN+l/QIlZikCmTUkWobTcdOdHIarZzZV2aEzlvJJErNGxdxYPy/LWEmjHLt3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
	b=oZzrg3UPdZfj72us87W7TxVHt6rceXjb2KhlbGGgpiKzHtJ5n2Z+IgmhQTrrhcciiod3
	 R54wirt+H3Jl6hhgxgP50PigNFOkjfNt3YU3tAewl8ltoKC6JTP8GOR/Ze6KmlRB7PcrX
	 1/NRfpIQPNpIURswMaBQpRvQz5ozIOYIt5TJk0CIAFu3F1+Z98jisFfFxRP4C2gvmbulz
	 cmtQi6+fDjvAqFaU7g+yBJmbrBwSyadMMnGwnMpOX+divWJ6PlsVswJ8iWGQJEAlY4zmL
	 qgIqN5jm8/BQ36YBDwWoT2mPimnxtE+W7sQGjiSun8pkmSV7zX9f8cO8RNhUnCKC48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kha8bZ6H;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22C3606A68F
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22C3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kha8bZ6H
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04fab527eso9655025ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827986; x=1797432786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=kha8bZ6HP1LjBAxjOVfCRSklMfE/w5Gda5oQ76k/So48MtSpBtudZgRm4GC68VCN36
         +GSZDlLSadTa3XFp1teQUnWOgVJ6jAJgvx/SbqSW6d97Otv9QKD/YvlIxv26+XcCG0Gz
         NvRrrGtyvTtK3bszQhN3Mo/ml0hhF0s3cSKRPDVzykj/rtSnO67cPJZr29Qttk8IdP20
         mP3Lz5D/lwWgaFRSpIgAu3cqVswd3sx9gjqPNg7flmpHNClj6fVgLGNc2JHDNA8FXjyB
         GWso1WFt1TpRrmn+Jf88msQpfexpWa5y+Eo7R/C+ZseY6vV9Qw2NifWQYuf8T8sBCkxY
         t4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827986; x=1797432786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=rsQpZc3QZps9ZKg5e3+ZLJTM26kVxFIQj8yK1+fzXd3f9JfBveA347Pi1Yhxci320x
         iG03vFUjn9VVBD7zXXcPYAY50PKi9Ljz2GaCmq89A4LSS3JrVipdCmAjsPMzf6x2IZMF
         4f8PPhK1ODM+XqolbT3t6BEoRTZ4JMDKTPLbEbktAHjEEK2NeWlJ/mGUoj6STpckO4Ew
         GGAvdcnypkVfnESD4BrSN7p2AEDg2DQ9TXcvFMvHt/MfAT7/Zvs8QJj4qU+9Bj9bCd4j
         OfFItnKES5a4tDIDoRuuClbi/4TzLCJnkC0hdTmvjTSTYTHIcaTdomVHkwbYVa8FQ2LW
         zQiA==
X-Forwarded-Encrypted: i=1; AL+hErFiLYnk2ZTnzxifFaaZUZmZUk6uQhGSu/7SLpZRSJrllb1jSbt5gOUEpB2M390VjTlbmWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIYXGeVGR/sllhSts3kHam5nLCrLquR8nUDeqaeVpTGABgZwD5
	lBk+4r/jF/9C4RYPPKLDQRkKDYGFDsVcBw950gDAmhSHR0j6ycF8zUi7
X-Gm-Gg: AZFdTZeKtouAeKPRecdBCb0DBDzKuUANsyE9Dr0zDOBRUIvjAAmCxIrS3RbdFl8Slw/
	1c2DCxseg/+c8VifBr4fj0wUsGoURWs4U1tD2OgePGJomF+iZymchBSPXPjP/urNa1q52iVVwQD
	sU4XAIrWEYfDqhbcen4SK0xMbLuOfcf5jRyCVVtyL48Up2gtQnge3yo2JC0avHwCOkZDxBhUSmq
	QGHuqEyd+LKxHDaqKDNXkIt3ZOmlU/CiUdSYQxJY1eGfDu8KWRthvIBD8vbuwlcABlKu0FpqTS3
	2D916MHvSOpa0sTjOTp+yIYUvtAtS92Q9fS2323HCD5ZYsPdFwN/0KNuhDln3/VCttQYy2OzCyg
	A2NfyGB3lai7+I7tc44MdEkSyviKOOKm/qsbgXuv7m3PA/YraU07CVi4rWFSUtao/Ik/3h+8SKK
	otb3rEEuw5i0chMGT0OmuaxoPuef7VFun2G1WPTrGvAF5QZFsZf1C1Pq3X+pJS2TukqgKWV0e8d
	hc7VB1qlvGvX690qKKHngBJP++aBD2PH0FWce4R0e/l4DJ+E8q/gyi68NtaxgejmP1UNcPFrm0U
	IWb0rL6/ZUGZl+vJ1BP/gLLSAfAR
X-Received: by 2002:a17:903:985:b0:2e2:d77b:e587 with SMTP id d9443c01a7336-2f42c3f9a66mr32900565ad.18.1796827985666;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 2/3] vsock: factor out connected socket matching
Date: Wed,  9 Dec 2026 14:52:48 +0000
Message-ID: <20261209145249.143330-3-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209145249.143330-1-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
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

Extract the connected socket lookup predicate into vsock_connected_match()
so the virtio RX batching path can reuse the same matching rules.

Keep the peer address, local port and network namespace checks unchanged.

Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 include/net/af_vsock.h   | 10 ++++++++++
 net/vmw_vsock/af_vsock.c |  9 ++-------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 5549298c1ec6b..e2fe5c0390dae 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
 	 */
 	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
 }
+
+static inline bool vsock_connected_match(struct vsock_sock *vsk,
+					 const struct sockaddr_vm *src,
+					 const struct sockaddr_vm *dst,
+					 struct net *net)
+{
+	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
+	       dst->svm_port == vsk->local_addr.svm_port &&
+	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
+}
 #endif /* __AF_VSOCK_H__ */
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 44cee74519555..52640f7e15565 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
 
 	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
 			    connected_table) {
-		struct sock *sk = sk_vsock(vsk);
-
-		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
-		    dst->svm_port == vsk->local_addr.svm_port &&
-		    vsock_net_check_mode(sock_net(sk), net)) {
-			return sk;
-		}
+		if (vsock_connected_match(vsk, src, dst, net))
+			return sk_vsock(vsk);
 	}
 
 	return NULL;
-- 
2.53.0

