Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182197;
	b=dMi61KHG1Qu0igk0T/C7+vQ/jLcFJek4MhhcN9m+RkikSRwB+eqb5EMP7IB+0wKUHdkQ
	 qLLVsIBzQ0V2UKTY+VHD3aBDBwVhgvuU8hIQgu24EvqCaNXsJhUCdI9lm4UjPbqYigLb0
	 +ertbiFu4K4dtmPiGQBH8B1tM+PIWIHCIFGuK0T9U2xvlMMxlxxevxMgKjwhJuBHAVI0H
	 0vp02oAUdTvCo+fkNQqOoqKh3F2nXvyBtDZpI4/onvRczN2UXDB7GxVmp4Z4d0+Fopiem
	 6Frj5c6tyz//JbVHFqjz6B8zKhRekiEqwWPx3z1GwuwMXXYdpL6PQmpeENeOnWJpUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182197;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=6d/TlpTjcpr8ORCGwCfm+/hrzXnarwbZu6XTGTjLQwk=;
	b=mn+6Kzm5ZT0A0L5J01IrZtw/rSUbw1gfAAvAFx3njY3hXTQNuNd/uMhXdW8343VqScp0
	 L9AnQ16HFWjzyCpwBZTW/uPjcC2Q8MR8/vPsluZiecUk/MBHpok+gbKdD5lgp8i+jhQBK
	 d5zhT4zepzgPtN/TBq0Yxiq9beUS3Ztgpqq6VXhQuRN4JVF3qWUIAqW8oa2z/ZgHWlwjG
	 6blLAvoRArWFnvQaWHOvnd1Xect3+J3tZeuzVwXjdbH7VTdEpYqKBupOX8y97/wmFvO8O
	 DFqxpxpvLgsBgn7YdNYGJmLqDo4cl5tGT+W4RTa2BIkDtDJ6CIaxpRd9VBHLC6mJk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFA2606A322;
	Wed,  2 Dec 2026 03:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpgz11t1796182157tf9620b85
X-QQ-Originating-IP: 6XQEoMsLZ7TLnt8noSWFPIVb+8j1htz76RIdeJArcjo=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:29:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1290360252100381665
EX-QQ-RecipientCnt: 15
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race with peer close
Date: Wed, 02 Dec 2026 12:29:14 +0900
Message-ID: <4F56BD84AD04C29B+1796182154.53519-reply-vsock-huxinyao@kylinsec.com.cn>
In-Reply-To: <aw7-Nh5fEE51GYNy@sgarzare-redhat>
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn> <aw7-Nh5fEE51GYNy@sgarzare-redhat>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: MMKcwIwa79XOqtOIxpkA2UqxABsgMPOrFAnBwKdu99WIZs8bTn3P4qKp
	bca7ivPHO+gxq86a9SU1Sr893iNtgVVgWq0BSi7UURWOqEp4earTcQmnIsPEKpbCNfBNbvn
	HUNtUdLCYMj2yJ354tBWSHDlk8Z7H3+7OTSgvv9Tqq+vHF2+jEIK6vUkW1z5NpVNNYDdrut
	P5NiL+mjGRU7FVbTYwpKfDJyFptPtzaKOYGW3oq/x7irS1LqoKPZXyYiuhCNFlszIandifK
	T/qomt7NVf7IiwXGJMZs8zw1aCJQ7s0vjfu5644XgCH9ETqICyuGFS2TOlJ7DxS8IWFX3fx
	0Q+8vGsVUZn8dY/25LX/pOFHbkhw/U65t59GGfq5hM1/L5YwVfMkvN+iBt7trSkBS2Nhgi3
	UHVlBe/Mb/LHMrbK4Mh2QJeprlDpUgcnFs06FQ96aADrKFlbDbJkxOrQH2w4aUP+nXcP2vH
	J5mz06vfCFXxcaoOphAhpycWxrQ49rq2FdCLWHJxJhFMnDibaU87QIbg+ygO8JvAB3Fn1CP
	csPPrgMjqOWrvOV1ZhkDU16BgMBA4KGz3/4XnULIxQCSTVKISsqqMkZt3dOJEN4Fdhc/yLr
	ibwfoXhZqnlINzJX0lZnyQ8q4NwlUVp78ogXW9xkBdNUhb9qYU7f42sd18YmiVioxIT1PCX
	ZhUrxmA1HiV+9KOuS8XNqKlAA4YzD8sdEsAs+Lu4DlrzKunBHZFx1j4PqDtAyt13qSeFCfW
	1pbshA4QCc+NPf4rGD/uONBVL13ZY8AlvRmmCZGDa36Kq5iriKOjnTEciH5x0rHPS0F3ajz
	aynu8CpJI6KXqZbYeqxqCVZjVt7TZSIbnQAdwaUDDfXQJT+KqLPENv6DRmH+GHIuYIggVi+
	Xh/VNBB+gWXWvIUK8nuNxm57KouYGkK52yWLQ/OIdAaA0q3gRyW2MH/N3BhTYS7DXp2Mh07
	yFaOo3ZKglcaKvepX2PFrmTLmMr0XaBDtEHGzVdZl67OYDDzNkZwhXC27UUTpaT3kMOUPmy
	nfZkwZSlql5IhRyjUv
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

On Tue, Dec 01, 2026 at 06:05:30PM +0100, Stefano Garzarella wrote:
> >diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> >index 1e762a4..9dade6e 100644
> >--- a/net/vmw_vsock/virtio_transport_common.c
> >+++ b/net/vmw_vsock/virtio_transport_common.c
> >@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
> > 		(void)virtio_transport_reset(vsk, NULL);
> >
> > 		virtio_transport_do_close(vsk, false);
> >+	} else {
> >+		virtio_transport_cancel_close_work(vsk, false);
> > 	}
> >
> >-	vsk->close_work_scheduled = false;
>
> Why we are removing this?

Hi Stefano,

With the else branch added, both branches now call
virtio_transport_cancel_close_work(vsk, false) (the !SOCK_DONE branch
via virtio_transport_do_close(vsk, false), and the SOCK_DONE branch
directly).

In virtio_transport_cancel_close_work(vsk, false), !cancel_timeout is
unconditionally true, so whenever vsk->close_work_scheduled is set it
already clears vsk->close_work_scheduled = false (along with calling
virtio_transport_remove_sock(vsk) and sock_put(sk)), and if it was
already false it remains false. Previously, the trailing assignment only
had an effect when SOCK_DONE was already set and do_close() was skipped,
clearing the flag without releasing the socket reference or removing the
socket.

Sorry for not spelling that out in the commit message (since
virtio_transport_cancel_close_work() is outside the diff context).
Alternatively, we could avoid the else branch and just replace
"vsk->close_work_scheduled = false;" with an unconditional
"virtio_transport_cancel_close_work(vsk, false);" after the if
(!sock_flag(sk, SOCK_DONE)) block, which is a no-op if do_close()
already ran. Happy to send a v2 whichever way you prefer.

Thanks,
Hu Xinyao
