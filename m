Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818699;
	b=l6BePzYv8KmV4gnH30/Kj3tzdZciLk0mKVvh0t6UH4Osny8ZGUTTQr+V940tSsbUHXWz
	 qM61RSl6wDlLKEi+5DuogZoA8nT8pouMpDNKEUxpJ+1ccdbcKB2WihoKYVV+23wz40h3O
	 LL1b63PV/1cvt6jMLBOPOuCjcngtxieoh68pcrf1eQsL/PRqXESMiYH1XlmVXCbDy5GBU
	 EmU8ZQP3rl9qJXLgyEVkHYzYb094JBjRXfHX6WoLA6l7L50YyBDHqgBRfhLfxHwsBKf3f
	 1IYUZUZbFera7PDKaxjvTI+p5UQsAzwH4tVI/xR5kIL3ab+xRS2SDe4Q1vYp9wXL0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818699;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=10WuyE+SH3WnDPs+N/KKVHmt/ZAwiDQmSXisyXCAzBE=;
	b=cZ7e8r+jfCdyAo/W3Rq4IXg+UY7EHA3cKQCdm2eJoSxlXchOjPrc9IOcQJXclv5xjj50
	 RM82/c22WmoElWhwr7jW1fw/RC0vD2GopyCCk8Sbn3/NQWlfi+2h0o3SCk7voeRpYRUAr
	 3yf6tcD7wwACTFdiaLEMvawHvcYxJEHfs7EU6eeY0Br6oYRqcbpU2/NhA+HKsO4d6bK/7
	 R3XCIqSseRYI+CyhRM9sTqJ+ty+NX3s1gCFj3yUB5wulDA9ivkkUnzRvFwX3xO+2yaTQf
	 srqoz2N2//VT/ONFxLcJHyVrxaB/WeYrOfbFd9dmOnB+ecWmmVUebxuafJTQPj6jsFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U8uw9epZ;
	arc=none smtp.remote-ip=91.218.175.154
Received: from mta0.migadu.com (out-154.mta0.migadu.com [91.218.175.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42EA606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 02:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U8uw9epZ
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AafE2tF/g9DU+M/z204Gz2DOkM2XlUCbwnG608L9b0M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797818695; v=1; x=1798423495;
 b=U8uw9epZrHSw50R069aJXxpMWnz+PbA4Y1WQYH13fwisnPCfn2mOP/pyXDJP3kxZ9sWYfCPa
 4epq2kzQnTG4g7w1eu88V5bArUzJ9gdThhW6u8+SeMpkOMtJwnIqRtg7mqnzgiziO3HNP0bsetJ
 frJm/thw3Z5uXtTEUziqwoHw=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4d804b864e0c033b;
	Mon, 21 Dec 2026 02:04:55 +0000
X-Mizu-Trace-ID: 4d804b864e0c033b
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 20 Dec 2026 21:04:49 -0500
Subject: [PATCH] vhost/net: drop the second grace period from
 vhost_net_release()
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
Message-Id: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
X-B4-Tracking: v=1; b=H4sIAECJKGsC/x3MQQqDMBBG4avIrDvgpLYUryJdpPpHB0qUTAiCe
 HeDy2/x3kGGpDDqm4MSipqusUIeDY2LjzNYp2pyrXuLcy0H+MxlWS1zROaEP7yB543lJZ8gvyf
 C2FHtt4Sg+/0evud5AXFFrcVrAAAA
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Yaohan Li <shunsheng1218@gmail.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, 
 netdev@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

vhost_net_release() waits for an RCU grace period after putting the
sockets, so that vhost_zerocopy_complete() is done touching the
virtqueue before it is freed. Since vhost_dev_cleanup() is called
with sync set, it waits for a grace period of its own before freeing
the workers, and that one already comes after vhost_net_flush() saw
every zerocopy callback drop its ubufs reference.

Closing a vhost-net fd thus waits for two grace periods back to back.
An off-CPU profile of VM lifecycle syscalls on a 32-vCPU guest showed
close() of /dev/vhost-net sleeping about 5 ms in vhost_dev_cleanup()
and another 8 ms in vhost_net_release(). A VMM closes one such fd per
queue pair, so tearing down a multiqueue NIC pays this per queue.

Drop the synchronize_rcu() in vhost_net_release(). A callback that
can still be inside its RCU read-side section has already dropped
its ubufs reference, so it started before the grace period in
vhost_dev_cleanup() and has left the section when that returns. No
new callback can start, as the backends are already detached.

Closing owned vhost-net fds, with or without a tap backend, takes
(median of three rounds of twenty runs each, range of the round
medians in parentheses):

  fds  backend  before (ms)            after (ms)           change
    1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
    1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
    8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%

Fixes: 803b45f83129 ("vhost: synchronize worker freeing on vhost-net teardown")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/vhost/net.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645e..d14b944905186 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1452,14 +1452,17 @@ static int vhost_net_release(struct inode *inode, struct file *f)
 	vhost_net_stop(n, &tx_sock, &rx_sock);
 	vhost_net_flush(n);
 	vhost_dev_stop(&n->dev);
+	/*
+	 * Rely on the grace period in here to also cover the zerocopy
+	 * callbacks that dropped the last ubufs references in
+	 * vhost_net_flush().
+	 */
 	vhost_dev_cleanup(&n->dev, true);
 	vhost_net_vq_reset(n);
 	if (tx_sock)
 		sockfd_put(tx_sock);
 	if (rx_sock)
 		sockfd_put(rx_sock);
-	/* Make sure no callbacks are outstanding */
-	synchronize_rcu();
 	/* We do an extra flush before freeing memory,
 	 * since jobs can re-queue themselves. */
 	vhost_net_flush(n);

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-feat-vhost-net-release-gp-1518f1b3efc4

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

