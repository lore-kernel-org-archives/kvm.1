Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315606;
	b=1PRBuPOx3S+VKjtUD2fnnnrfJZNUr73EQKwxU1tbeWvDctABaKQos6ogTOu2aXS9jIPT
	 kePv+wp0l+5QsvSvNH5A6NutLRv9hj3svnmpVh2iGglzFS9S1wQYPou0r2H88vFhlMI/C
	 s+9Y/hr2e02CSaHUO+3eepvHaBcSc9ScmI0Rxk4LyKFh9oOMTeQNoxG5qGvVFjrfNj71Q
	 FQU8ATHihFj5RhXBC2MLhRHGthj2Dj5G9dwnAwirNZuL3sI8srLw9l3z50UmOZlM1JHiv
	 7GYSIahPNopyPLaDrzWrsQPmL99KS0c+a47dGmf2q6IXf+VoFFpezVhq+ho0lVFrlMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SZVcuc5EL5Rd3r1FZdB8GgbwLugJovVOtmIeYJ0/uLQ=;
	b=Im15UJoI6I1xH9Uwk66m+hFgR6pS1yaqGotoaXRcQuY72nHE6G3h+7idr0BTCTIDnnh0
	 jUd3UXlCZ5U9XtiLD5zvgj0PSmYsiZMwVNINl7bQS44pY+YS6VldV9ZH93jkEl10iUdgi
	 mLBmh5b+YP2fyHyU6/7XkSsTeDuK+8I0ACwaluN59yidrVYx3jLfqP0ctnnBIMg7T4PK6
	 UL+NlGoftHFJOf9EYHoGDMKha2Amn6hflgUT7h2rNUOv/7hMfAOA/h3lg3zlJ4pcMql7f
	 DiR8NTEUSbqzSBsgA0onSNR5nK2QemQOa+gR3wlqC6/Xr5tATC7mGdMfv4uxd6nkCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="MoB2/bF7";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0BD606A32C;
	Thu,  3 Dec 2026 16:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0BD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=MoB2/bF7
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k3-00192N-Ol; Thu, 03 Dec 2026 17:33:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=SZVcuc5EL5Rd3r1FZdB8GgbwLugJovVOtmIeYJ0/uLQ=; b=MoB2/bF7evfmVh7/mbOddtUxZm
	TmCdyEr6d2D2dYc0Vl/vS6RPYjm4kRp5z7YdpjRwNmwAM19fZu/W8FTcXVNkfOugqCuheWLGQMVXd
	xTjgnl/2pP9t5nJTuo8s7pXW1n78g497L4mpcKdwBNjobjT0HVCTuWZVji5J4liCTpsXpDSv8/HGx
	jW6nZV8+xpgRLkkhuv8vC7s5YMgPytT2sdE8yFWW09/uSCgVKNYC8kHeAhfKxClu6R9cO/mA0nQzQ
	oitFJJtCUWlSXbywUHV7vnYJUeEyCDPh6ppieQLfWi99B/A8J7GCaOfIGsrPbg3qQP6vtsnYvqLM/
	UIKW0ssg==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jx-0005SI-Qr; Thu, 03 Dec 2026 17:33:02 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9jg-000rIn-Uy;
	Thu, 03 Dec 2026 17:32:45 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:20 +0100
Subject: [PATCH net-next RFC 4/5] vsock/vmci: constify vmci_transport
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vsock-constify-transports-v1-4-ed0c08ca9e0c@rbox.co>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
In-Reply-To: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Bryan Tan <bryan-bt.tan@broadcom.com>, 
 Vishnu Dasa <vishnu.dasa@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hyperv@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Struct is never modified. Add `const` qualifier, let it be moved to
read-only section.

No functional change intended, compile tested only.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 net/vmw_vsock/vmci_transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/vmci_transport.c b/net/vmw_vsock/vmci_transport.c
index 282131544c42..2d03b5886311 100644
--- a/net/vmw_vsock/vmci_transport.c
+++ b/net/vmw_vsock/vmci_transport.c
@@ -75,7 +75,7 @@ static u32 vmci_transport_qp_resumed_sub_id = VMCI_INVALID_ID;
 
 static int PROTOCOL_OVERRIDE = -1;
 
-static struct vsock_transport vmci_transport; /* forward declaration */
+static const struct vsock_transport vmci_transport; /* forward declaration */
 
 /* Helper function to convert from a VMCI error code to a VSock error code. */
 
@@ -2073,7 +2073,7 @@ static u32 vmci_transport_get_local_cid(void)
 	return vmci_get_context_id();
 }
 
-static struct vsock_transport vmci_transport = {
+static const struct vsock_transport vmci_transport = {
 	.module = THIS_MODULE,
 	.init = vmci_transport_socket_init,
 	.destruct = vmci_transport_destruct,

-- 
2.56.1

