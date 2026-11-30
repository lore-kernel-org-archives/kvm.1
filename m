Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014913;
	b=gSmtGRrD3ZgDh/uMITxpoLOCPagccHFnhlCTm31s8u7tOAEFzV5QAB4Wuj9eGrVtZhg7
	 bo134sXeNJefPJjx6CsVkFDXissrw4tkSNJZCcMqgmqusQTfmIC/+etfVhAHvW+HP6VRC
	 cG1RdiyVJTGdShP0StcUJsS15LpKFUIU3JTgUBNvW0ic06OKjfhxrN7Cp++jVcg6LJjNz
	 FjBlbrk7mpVIeHFeQBDx7YJcZwUXC13X/VZjzxCIviih/jfJlTwp1lN0bohTNLA8iP93c
	 eny+kLz/koyN4aUS378p1ILPHvWKia2/84qgYixCvVtsGpGmgPS/cLiv+GF6xMXf8Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014913;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Mn4EsASTGNrINynZWda3+WqX59/pQnwl1F3/TSM2YLY=;
	b=Ix6o3GD+i9sGL1ZtGViTvnn9ngBHsZT5+JSMgM7Mgx1zZWQ05Dehzs8abBPvk/sreGY3
	 BCvg8NLvOz/2nESl8I04FkOCnKkULkOw2V55UGN2jjE53rXGV9n0Sk0O4VonN0lN/ATKr
	 3XTfVD6NRyWVImkijzgoYn6iwGbzQHO3SYL8vOJ6QgNm02RZPaA29o82XfLKVmxCmb1L1
	 VZeq91zFl0G6Zxvq45p1IGFuL8MHK74iYtPRK/1Gy7VG1EL/OqTWx9MAKbSWe4rgL/cCT
	 AMavJvvLS9vtCgXsErygxqDxAuxmS+HDXdI1z3kJJLFYrRrRTRJ6Ze32MYwjKUsDfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B59606A31C;
	Mon, 30 Nov 2026 05:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B59606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz18t1796014786td5f7c71a
X-QQ-Originating-IP: NyIisHVX/PY09TgIt9BhMuLfk1wss8oEA5pTAPAlWgE=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 12:59:44 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2374094818102076476
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	Michael S. Tsirkin <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	David S. Miller <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race with
 peer close
Date: Mon, 30 Nov 2026 13:59:42 +0900
Message-ID: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: MIOIR13r2QjGGaMuohr7Baf+lfbjpYAJC8H+AyKMl4Bto7O+Wl+NcW8V
	qALS4h2aTxkJUiFb/GrpeAIsIToQ347ps1BZvBXais1QhmG79UVrqSlOOPqk3CZxPy2WCB5
	EqKCFpZ38AVvM6soVNOHiJfoUPwFL8UE9No00dGTPtfBAEiDe3c9yzsCB2zW78d5A2YRNNg
	eDZEvy6hXQNwfHKv3E1iyqZ4wyRkAqDB3HNtcK1mX2ugePYROBMmqjE5H1zyxfnq8AglIPN
	j9PggbKI+rWRpZPaPvGGTdixSnd0vHBKzjEbWZfZ+CRB3pFkPXELmfijSu4tdR4vWg0IIbw
	DvUoVr+5xvjw9Gv03qFuBk6iVXczsUCQlOeSIIV1CMJ7rpC3qcv+idXw1d1gs5DI5QjXKvB
	al4Z7P3IyNVj+mz2UigQqtE/binUZo3ko3Ri/KaVkCRbIZi2h6BzkaJHt6NZCIvEdZT0XLQ
	6mT33RZe5FWJQI0yV0YIGaB+njT1/1miIo29mx922E7FFBVPHx+z50B2m10nOeh57cWE6IR
	bqn9igW9RWX09nfFFXWJ4WgM4VC+7d9vlbeK2im8Q2bWdQOFNh724fZpCUVT2KQ+SFwPNdF
	iqTtuHQbA4rslNlXv9ZEvvaLSzyn0vGQXYT6+axpkemn9qFYhl+FYysUJmdsSMxueU2AiwQ
	nYJFQWvFGx/x1LV/faknnWhpDyQ5fD77Zu48Gg4vsoFcOaqvhMfU3f8To43EoXnmHxJHRRM
	yEdECV6YtxXV6ym86ZGy+VNcVWgDEGS+m9LjVL7Ifr1C19NMJ5CKDndIJOEKG5Hh7yRZHEW
	pJdqhuGFywhl/G25FI2BY7T7DMI/Yi3Qy+Fvyz5SO1fBMCRu8B5mkWlDlSeiGFJqL/1bLpY
	sfI9TiroU/5y6U7j/yy5DrnaMczwmWi5tVD2nx5LH7ziR07fyRtIDCsQTwg1o1+ZvYXmOJV
	MuHefH72B7ojOMfbB27kC4eusDRLbk2XkEFC9qOzBvR6hhIjY3s4zKKm0ulZshgf158YhRZ
	YLGZKwLt4evD8ywz0PyfwujiYdtTQ=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

virtio_transport_close() takes a socket reference and schedules
vsk->close_work with vsk->close_work_scheduled set.

Once a worker dequeues close_work, WORK_STRUCT_PENDING_BIT is cleared
before virtio_transport_close_timeout() acquires lock_sock(sk). If a
peer RST or SHUTDOWN arrives while close_timeout is waiting for the
socket lock, virtio_transport_do_close(vsk, true) sets SOCK_DONE and
calls virtio_transport_cancel_close_work(vsk, true), where
cancel_delayed_work() returns false and skips releasing the close_work
socket reference and removing the socket.

When virtio_transport_close_timeout() then acquires lock_sock(sk), it
sees SOCK_DONE already set, skips virtio_transport_do_close(vsk, false),
and clears vsk->close_work_scheduled, permanently leaking the socket
reference (and on OP_RST, leaving the socket in the connected table).

Call virtio_transport_cancel_close_work(vsk, false) when SOCK_DONE is
already set so whichever side runs last completes the cleanup.

Found during a GLM-5.4-assisted code audit and verified manually against
mainline; compile-tested only (not triggered at runtime).

Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/vmw_vsock/virtio_transport_common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a4..9dade6e 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
 		(void)virtio_transport_reset(vsk, NULL);
 
 		virtio_transport_do_close(vsk, false);
+	} else {
+		virtio_transport_cancel_close_work(vsk, false);
 	}
 
-	vsk->close_work_scheduled = false;
-
 	release_sock(sk);
 	sock_put(sk);
 }
-- 
2.43.0

