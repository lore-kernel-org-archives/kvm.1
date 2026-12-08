Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698717;
	b=HQDWH0r/ms/0BtMKB69hnAufCqV9VMQdVsM/iKus8BqqSanzlYqX4wW3nwNQho2PNCKb
	 JqInBIn0lvdnbFjRQGamdwfGNJ5saWbCvDXXMvYzLYlH/NkCuDezB+hBFrnfgBfIkEjkJ
	 N6VWx+ept8ceVVk7TYt7wWETh7jsUDPq12YKmRMnaYLz2UtsuMsiUBNSLCL0jxLLJ9Nj9
	 RLJdA2EJQH+LiPA++Eoi0OUDPBZGepxYMtG8RFyrn6zrtKU25ZdcRg3TEWFpEChTPM9za
	 zkEECDz8AYD9EzgkFL3mXsdjpEOw9DOJevgvPOVvi8Lc+uFypj9Cg45naADWCH5Qo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
	b=0MKskhE8ECIfiGUHXZ+Vsd5yU+Bh1HPrPjU3gPdrWSiJFB9Xdqn2du9pGIQeWQyJScVr
	 hpzmYACcOYMmXdEwnYx8d7OWou14JlWjqY2M5WJoryA/8QFcUqMZLVMbhUWHZ+xyemv/6
	 gbr49wRGEhpuBtBjLy/xkwqbUvSirxwdQPbcJT5au5LHoPp/c0CG5JHDX5OVW7QgA0KC0
	 1s3rrjIR3Rb/B+m6zWOJfDITxCz4680c2vBaRX0qZXjNiZotXxquqvDCCQFbd9USR2RVL
	 +fZzsx29UVVIBymwuYsbfQK0r8ds9xDaGwJfdyVc5BAopW0BUDKyxHWHohLUtgWDvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4z2hTQ0;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD05D606A339
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 02:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD05D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4z2hTQ0
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2c49c3d9so54529581cf.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 18:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796698716; x=1797303516; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
        b=U4z2hTQ0Znl/pB0umaruyMG19Axxpsq/5rj/UI5rSuIF4pHw3gD06T0Oor66KryKCJ
         Rk8Q1EEQmww9s7InTKyWukC1fCUVnNFA5IwhQVNkRzkURJNh/aaenI+kOuEfIgnnBIeV
         7yOMqOM9d/mqnHIe+WuZVmK+gg2/NJUkWx6TWyvmFO9N0AvJHdksypPESsWb6B3XhGWB
         Rbq2TM2BcZcRniRmad5hPIcxy7uWK25tSqu/TbGdRkWb8mzS0LmpyDEgNJO1vHFhm1Pl
         CZCTLjUzBk+ZIwIrnNbHIr58BdvXq85iOhAtESA5hloD8+4ULFLG/yWU+LoCp7lMlgxQ
         FAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698716; x=1797303516;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
        b=Uc608VX6jaqP1HKG8UHgU7E+NArDDz69RFtZASbObLJv2kho7GlpRoD6hYCwQWagi/
         4eQixPQH1cTWn0sG2Kwf94qaHJOpzk20Ckrg6EhBtqwF+OhXG8fflje0jZ9pASSpbruM
         jKV5N5FnmlSiJZ183rWIYzIsRagNSU8B9ryk6s9UFY60bQv+fxCXHSqhsdf04eQw5X84
         SWT0XJTX7PIkCVckP2F/CqNcbxE1zy6o30geGmUgOIKsV+2mnGEZjXMbgLIsujD4R+VJ
         sHnHpEuXgeExiwJXrH9KrD3Y+FyAXryCKoSUvNPinWCn/emThCT4M2NyjbPI0ESSt08T
         rKmQ==
X-Forwarded-Encrypted: i=1; AL+hErHJtouj1wHzBi9Vii8fqYjbaTjbUyE6p1WmCy+7HD479yF1RCoin/7xjerD8xUA2VWDXqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ooSdh2/Aa0jGob0Tz+QSW/aUJBtypm+O1Fe432+4zgb9mughu
	Z/u+VkWy5NHf9ylKMHujzYQvpe62y+hX4FeDPbE8C8NZztwrTzwd1OqCVmlN7QPe3gAjIPQkHWe
	RCUqeHokL6A==
X-Received: from qtpa3.prod.google.com ([2002:ac8:7203:0:b0:55d:bbbf:a2ac])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5991:0:b0:55b:e0b6:f2ac
 with SMTP id d75a77b69052e-55e385a8eccmr214747301cf.9.1796698715476; Mon, 07
 Dec 2026 18:58:35 -0800 (PST)
Date: Mon, 07 Dec 2026 21:58:34 -0500
In-Reply-To: <aw_Th2YmVo7pmZsU@sgarzare-redhat>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
 <aw7-Nh5fEE51GYNy@sgarzare-redhat> <4F56BD84AD04C29B+1796182154.53519-reply-vsock-huxinyao@kylinsec.com.cn>
 <aw_Th2YmVo7pmZsU@sgarzare-redhat>
Message-ID: <willemb.31fca801ed778@google.com>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race
 with peer close
From: Willem de Bruijn <willemb@google.com>
To: Stefano Garzarella <sgarzare@redhat.com>, Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio Perez <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Stefano Garzarella wrote:
> On Wed, Dec 02, 2026 at 12:29:14PM +0900, Hu Xinyao wrote:
> >On Tue, Dec 01, 2026 at 06:05:30PM +0100, Stefano Garzarella wrote:
> >> >diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> >> >index 1e762a4..9dade6e 100644
> >> >--- a/net/vmw_vsock/virtio_transport_common.c
> >> >+++ b/net/vmw_vsock/virtio_transport_common.c
> >> >@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
> >> > 		(void)virtio_transport_reset(vsk, NULL);
> >> >
> >> > 		virtio_transport_do_close(vsk, false);
> >> >+	} else {
> >> >+		virtio_transport_cancel_close_work(vsk, false);
> >> > 	}
> >> >
> >> >-	vsk->close_work_scheduled = false;
> >>
> >> Why we are removing this?
> >
> >Hi Stefano,
> >
> >With the else branch added, both branches now call
> >virtio_transport_cancel_close_work(vsk, false) (the !SOCK_DONE branch
> >via virtio_transport_do_close(vsk, false), and the SOCK_DONE branch
> >directly).
> 
> Okay, I see now.
> 
> >
> >In virtio_transport_cancel_close_work(vsk, false), !cancel_timeout is
> >unconditionally true, so whenever vsk->close_work_scheduled is set it
> >already clears vsk->close_work_scheduled = false (along with calling
> >virtio_transport_remove_sock(vsk) and sock_put(sk)), and if it was
> >already false it remains false. Previously, the trailing assignment only
> >had an effect when SOCK_DONE was already set and do_close() was skipped,
> >clearing the flag without releasing the socket reference or removing the
> >socket.
> >
> >Sorry for not spelling that out in the commit message (since
> >virtio_transport_cancel_close_work() is outside the diff context).
> >Alternatively, we could avoid the else branch and just replace
> >"vsk->close_work_scheduled = false;" with an unconditional
> >"virtio_transport_cancel_close_work(vsk, false);" after the if
> >(!sock_flag(sk, SOCK_DONE)) block, which is a no-op if do_close()
> >already ran. Happy to send a v2 whichever way you prefer.
> 
> Just mention this in the commit message. Without too many words, 
> including only the necessary information. The commit message is already 
> hard enough to understand...
> 
> This is just how I'd have wrote it (just a suggestion, feel free to 
> write as you prefer):
> 
>    virtio_transport_close() takes a socket reference and schedules
>    vsk->close_work, which runs virtio_transport_close_timeout(). If the
>    peer resets the connection after the work started running but before
>    it takes the socket lock, nobody drops that reference:
>    
>      CPU0 (close_work)                 CPU1 (rx: OP_RST)
>      close_timeout()
>                                        lock_sock()
>        lock_sock() /* waits */         do_close(vsk, true)
> 				        SOCK_DONE = 1
> 				        cancel_delayed_work() == false
> 				        /* ref not dropped */
> 				      release_sock()
>        SOCK_DONE set, skip do_close()
>        close_work_scheduled = false /* ref leaked */
>    
>    Fix it by letting virtio_transport_close_timeout() complete the cleanup
>    when SOCK_DONE is already set. The explicit "close_work_scheduled =
>    false" is no longer needed, since virtio_transport_cancel_close_work()
>    clears it in both branches.
> 

pw-bot: cr
