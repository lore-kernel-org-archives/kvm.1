Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957873;
	b=Rbz8IYythQ2U3v4k8TxC4Nm7CP1jOrqlykwiX3XMYU2Ho24DYRu0eS+E5AFXNEYbdyhS
	 yyzf9Pg86AsbP4oThygnE8CR6N8AaBXD21d1oI3BkLjxlNz6mdXgCBHBlNtdSXqe8m9mu
	 lf4OsI3cwu/x6NrY0btnSzAOA0OrMtTVPaWDhkjAOyhm4Pbf0+M6hPRnjyf2bSK7Zg53a
	 X/qq3tJoAL2d/WlEaCNDfCWa9Q3s8lmkQcocP6hsAc+dgV48QNp7IDyDpYRcgKnVvmagk
	 P6ONBdcormtHW6rM2pWkDlAcuGYelXUIWh2/fUh/kYbLXEk3gAqDvC2Y48CUagp9DXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
	b=aC3iMIPWD0JqPSW71yGsgCvmUpF1V82LEWX0T9wermtpanqF5Ucv+EO+fh5EnIYOulSZ
	 IzIJtENtxN0GiaK2nbQnfHAsg59oQIIgiaxHGB2CmM7d760R8WuwkKhP6Z9GUubHXCfJ3
	 y1bMt8peWHBXGlnL2OyXbuhpOqURBmzEFnGWljY7j1EvhVNtfd+2xHtWxG+Thmhrccbpf
	 XGdiWpVbDwYKe3CRd97z+GpVcnHdKRb4GMTvN5rjKlfM7tb2I3vk6kOA+i8j8uZu9iYe9
	 q6srMEzhWpF/6zm+dlJlj6CPd9rlbL3SS+RoO3SaI/OqEzbhec8NavLFWdWgsNB2FEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zermyrE+;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7164B606A329
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 02:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7164B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zermyrE+
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso533512eec.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957872; x=1797562672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=zermyrE+CPxZ4TFz++LtUARmKnDIJU35bJemyp1mbkcCL4Z5b6JUGEOVbWkW820yB9
         Fnymdno2V+M5zH4Et/8CH12cFfYRPKb0kHPE6nRlQEBEHddZLlqHYLO2kzegElNLbErQ
         6ihk6cJr4wvsdm6zGet1ycaXdMopgew1qHzlzeJx3YJHkwyDw6lA55A1U5A4EBKMkLqg
         2fCD/hbqX7RN+i0oamBhfMiW59wl4s8gmrzzYmkZknpQk8T5C3DmA3HjZ0tC1XCjejhW
         tg/mkJAJnPgv0Hqt3hZ7qmF5DfBW8dyOsWUXAdKUqazOCPAyPnnKHqtPo2oXoM6KAvuf
         UsjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957872; x=1797562672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=kvYhsxeTt2spaZNxYE3h+1tIdKDYrz+9lPr5ukrsj2kwrPxgJ2RGpyaPLi/sE+g4YM
         S01OYNKsbaFQgzUnsVF2b7EgOHfvv1Yp2EZaRnE7jjnubCHhFcD/V1Sl7rwvi9pPeK07
         TDGVA68wFsSPfyhPgUQrZGhG7TBxmdW7dhphJJn1dTrzvQ0zwmDtO1diJrPVjGEtc7/g
         SgY/buBjq6GXo0cIQRXR4UxVC71UxHCy9VnwIM+J/33v1l4xvsIR9UQU1vNBTtPjXTPX
         dtx9BIB160iBUxC9VfZcpPCwsJzEDSaQ9Sa6xRDIFaEIIphox63vPa/Fe7DF9taCJ/QL
         eeiQ==
X-Forwarded-Encrypted: i=1; AL+hErE8oMsr7o449n4+HdcyFMxd1/J8LyzSDyyDyOe/Psgdzn5M9pUdmJ2Lom8uJKu8QFPiXdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFySz1M2W2cyYHm7AfI+Yws35UDKDYTPmWdzw3t+SitQN8/39nT
	XDFiBqQoBbyf5/F74vSuG5Y/uyQIP6PemQIHN7uo+AjKY7+l494Z8IIy
X-Gm-Gg: AZFdTZeFOy4uhG2PZtY484w3Tt1iTPeF5cDl/w6ZWPJU8s6FJn1vUaHq3FWSzUXqIjJ
	lyNqcrMrFbdJgfiVlZ3gLb2Sb+DpX8Xilsuvcn+2exlWwhOOuxmFM8w8NTcdr+cHbkkMw0Biz5c
	v90QHtvhidR9jNvYQuL+A26lv8wfWc0QiDH5zs2Gj1Zqcprp8kPVqGD9IoWn5ntIHAd9dWtQ+wg
	gWbb4mdZft4eeqh0XVzEIYS+UH0gHHXmcJUfBJrSKqPOZQKy4yX3QLGE6RaH9Jq//NKqeMiiNnK
	N4cJ86LjkJFhIas60cwkccBo/FKPGvazcpwpK3zEjzw5MFMqMbiO8eXnFzNmb+ddqkwJulpYeqU
	Ifw/nZ/KHqE6nwjwcexurWcZn8AtUiBw3b/yIN+9ost1QUwr+dYQp9D+TcAeXh3iIi48CRAR8a1
	G/3IClOrK/R19SqQ+VpBM/bqfQdfDyz9S/cIKUMMf2EMA5CVsUTtvPIbHH4HJg1LX2zV0fbWP71
	qcv5DiPzKETGo1glrFrIyCegzIywdojXoRps3PnDtlJwGqgt5Ah7bfG0NpoQWduiVfFjttUlDqK
	JgiUFTatw9O8gbeFGoHDTdBFOe39
X-Received: by 2002:a05:7300:ed0a:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389e36af9c5mr1328664eec.40.1796957871175;
        Thu, 10 Dec 2026 18:57:51 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:50 -0800 (PST)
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
Subject: [PATCH net-next v9 2/3] vsock: factor out connected socket matching
Date: Fri, 11 Dec 2026 02:56:54 +0000
Message-ID: <20261211025655.17892-3-physicalmtea@gmail.com>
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

Extract the connected socket lookup predicate into vsock_connected_match()
so the virtio RX batching path can reuse the same matching rules.

Keep the peer address, local port and network namespace checks unchanged.

Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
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

