Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200200;
	b=oHyPexFTlV1LCGj5PUyYKJ5xRA60EB+iDfWUHgF82SCutaPUm6N0ghkXvBlC5s/UTfhz
	 cFq0yI35jLvfqVg1fO9aGynI5l9zbcLS2X12NEjfEkmLIR0YCxLce7F8yQn5ffIPycjjR
	 we/ODdvenEJloSmQddXzBZu/jnoSe2vUOHpZjbQK0Sq0+Gh4Niafhdw+hRbtr12B2c2MG
	 zXYvAFZHC9OXLKKQMg8juNWswUZyNuzrW5tOJsShOEeiAMM9vfIs332ZwCQovc0/+BTx+
	 jmcAUyk570ICVPvaESZ1ScUQ+N+JSMY892zF0oL3MJxypfqowuLjLnDI/4sMXmKiqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200200;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QhuXJIrWtyUIj/dE7ROcBphxlTMyzsA1Nds3aj7B87Y=;
	b=syGcl0SpB21+KBADLSLPCplC1N3fYQbJwPwOFTBFcLDrHLtfrNVpAEQrnZr7qB8rBhLo
	 xyxLXq3HAttm3nmxdMXnMRqx0SqIFIuH6QBL3S0IOmYIY7ck95q0Rd8DK70l+0nzpshpK
	 3wuZnuJ2zrHIPKZMjE8YOLO/zT9v/5kS/r2OMJwjilyKgca4lpdw0i0uzb4AK+tc/qqba
	 Ippkadd6VRiQwJJQrZGVVqMIu3xBtJ1eXJWmqPfbkwmZiqCdIa4L9eebr31V9dQRDcYyV
	 5MA2FcPH+ARoI7olbwebXnGVu5A3kg3BNf8Ma3ql2A70txAi/vC68aTjs2bO40NAqHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gjRWgi25;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XcmywCS5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603D0606A327
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 08:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gjRWgi25;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XcmywCS5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796200199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QhuXJIrWtyUIj/dE7ROcBphxlTMyzsA1Nds3aj7B87Y=;
	b=gjRWgi25aRNygoVl3Vz02ujDELhuKIDeWf+WSWCdBUpC5q+jdtiQop+9Av/TWIG1drIgWQ
	gdiU0kCMQ06os8OpTLy+CX4uyRMcRoOQx/iVMyXSZsFF73IEBKajkOpp2xcsIWg3duoLPp
	ESreJ/9ACLlsuwzsDCfnzi2GbpYFZ+U=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-126-MiC2pPZWMNyoeSTdXA36jw-1; Wed, 2 Dec 2026 08:29:57 +0000
X-MC-Unique: MiC2pPZWMNyoeSTdXA36jw-1
X-Mimecast-MFC-AGG-ID: MiC2pPZWMNyoeSTdXA36jw_1796200196
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so7891763f8f.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 00:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796200196; x=1796804996; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QhuXJIrWtyUIj/dE7ROcBphxlTMyzsA1Nds3aj7B87Y=;
        b=XcmywCS5gYaAuso8+xBzYuf8AgVdaOwrsT/yvXowjaAAHgZBpb7KodES0ACCRbQWv7
         gjbT4yR0mdul9247mLPg6i3XZEweaVbpzM2X1KAt+LJ+mI4HOBu2sbzPGkCnLjkAzhIE
         E0BlxZ7BM2txH2kUMrkUwu/dGQCiEnlp+6pfgbu6W14oFQr+KJuLEoJj4fcOpqrN3214
         jjWUGB/iSSTTkCVbOghJakC9ej+DNSEOGyXN5pGtrnX4YTuKFueChNc8O8QDAWxQNfwW
         A+8qeuW+sBe5ay1ccuf2S8Mmwh6M1R+bmfrVW6AYsVG4YXdUUnKgda+xnoNZAzEDpUrE
         2ArA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200196; x=1796804996;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhuXJIrWtyUIj/dE7ROcBphxlTMyzsA1Nds3aj7B87Y=;
        b=Oalc3H6y46eyLluNjb7kLGghfvRFNiU49886ni2Ek2TX9PeMTXYbHUrXiOoodraBez
         iQ0Nktc28reiEa5Ip7ESidnYzU10gZhV7GmYEkomIUhZiNnqS/HMK6Dfp3qR+2ZJ5j5j
         asPr58fdFA0LqEp1LmeOnOYMwQQ6SkDoWNoOeiTkYF1ZjsF8b4D20yezhIv7I3jdjFD5
         ODylJDHhIBNKf9UaO3eY66f72PpzoovrTDoNvEzHXkImjeO1uRKQd1zWDxIzLSQQS0Ae
         BmbXm6JOylStzqeiRpmcb7Y1AwvRTXUNQZw7A+yB3I9Dld5CDF1PmtUadyg8ww/FTx1b
         jgPQ==
X-Forwarded-Encrypted: i=1; AL+hErFzdopvV311EiVgx8+PqeUP0Ecb/IQPUJjR+75rEKzpRoHIXZznHnOSW5Jbh8YOp/PdKg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xjXOFLOaxthR5De4oyjukYQNWdkPopFq6LJ/kAw7pE5J3i1Fq
	KfWg6TPttStG1EXEy4WW1vZmUUa3manmmJa9LTcilmSWgNPchDk2VTzu4r7ckZpwyLPUeLbWhUz
	We3Nx+etIzm78Zc7B2X/5GROaiWny0jLW9q5t9/BKtJlTr7jnPnRBpQ==
X-Gm-Gg: AZFdTZfXkGrO10gReJ2etdUc6H6qDflmSB2LfjXE3SxA+kFUZPd6YO95QImnV+kvGGA
	eJf+f5622Q2+YFEi9iVKkddGldZBGqavsER+r1BqRZy7HphD3ApUz9VXfWtNy0Ph6ciepOsnBqO
	DSqSNFE8YZDeJZzSgLdqlUOzZtGWRGLEDWf5mOVLztW/0Y8zdfQt84GdSaKUdeLdv4Zz+2hqjHj
	W3Fc0k6uZop1NiglEb7Iu4RHS0whURwVa4vZamsVylNwkwJGrMtbfgXmnTWLpwqShRSjee7zwh5
	Cvf5FLuidwz/OG9yIbSu02lCsLqK4CwcLmiJY3jwdvRsVDXCmDGgQG4BwEPfNc58F+kV78jOHh0
	OGBrfnVTB4iDn2f+tIjv9loey/00zSaPJbmkmEcdvBSIcvHaCMxwOkLLLmTQM2Bob4ZxThSX0BC
	ewRGx8rHTmMaNRVw==
X-Received: by 2002:a05:6000:2dc5:b0:4a8:1b63:2165 with SMTP id ffacd0b85a97d-4abaab631b4mr81146136f8f.8.1796200196392;
        Wed, 02 Dec 2026 00:29:56 -0800 (PST)
X-Received: by 2002:a05:6000:2dc5:b0:4a8:1b63:2165 with SMTP id ffacd0b85a97d-4abaab631b4mr81146087f8f.8.1796200195922;
        Wed, 02 Dec 2026 00:29:55 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm72700696f8f.22.2026.12.02.00.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:29:54 -0800 (PST)
Date: Wed, 2 Dec 2026 09:29:48 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio Perez <eperezma@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race
 with peer close
Message-ID: <aw_Th2YmVo7pmZsU@sgarzare-redhat>
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
 <aw7-Nh5fEE51GYNy@sgarzare-redhat>
 <4F56BD84AD04C29B+1796182154.53519-reply-vsock-huxinyao@kylinsec.com.cn>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <4F56BD84AD04C29B+1796182154.53519-reply-vsock-huxinyao@kylinsec.com.cn>

On Wed, Dec 02, 2026 at 12:29:14PM +0900, Hu Xinyao wrote:
>On Tue, Dec 01, 2026 at 06:05:30PM +0100, Stefano Garzarella wrote:
>> >diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
>> >index 1e762a4..9dade6e 100644
>> >--- a/net/vmw_vsock/virtio_transport_common.c
>> >+++ b/net/vmw_vsock/virtio_transport_common.c
>> >@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
>> > 		(void)virtio_transport_reset(vsk, NULL);
>> >
>> > 		virtio_transport_do_close(vsk, false);
>> >+	} else {
>> >+		virtio_transport_cancel_close_work(vsk, false);
>> > 	}
>> >
>> >-	vsk->close_work_scheduled = false;
>>
>> Why we are removing this?
>
>Hi Stefano,
>
>With the else branch added, both branches now call
>virtio_transport_cancel_close_work(vsk, false) (the !SOCK_DONE branch
>via virtio_transport_do_close(vsk, false), and the SOCK_DONE branch
>directly).

Okay, I see now.

>
>In virtio_transport_cancel_close_work(vsk, false), !cancel_timeout is
>unconditionally true, so whenever vsk->close_work_scheduled is set it
>already clears vsk->close_work_scheduled = false (along with calling
>virtio_transport_remove_sock(vsk) and sock_put(sk)), and if it was
>already false it remains false. Previously, the trailing assignment only
>had an effect when SOCK_DONE was already set and do_close() was skipped,
>clearing the flag without releasing the socket reference or removing the
>socket.
>
>Sorry for not spelling that out in the commit message (since
>virtio_transport_cancel_close_work() is outside the diff context).
>Alternatively, we could avoid the else branch and just replace
>"vsk->close_work_scheduled = false;" with an unconditional
>"virtio_transport_cancel_close_work(vsk, false);" after the if
>(!sock_flag(sk, SOCK_DONE)) block, which is a no-op if do_close()
>already ran. Happy to send a v2 whichever way you prefer.

Just mention this in the commit message. Without too many words, 
including only the necessary information. The commit message is already 
hard enough to understand...

This is just how I'd have wrote it (just a suggestion, feel free to 
write as you prefer):

   virtio_transport_close() takes a socket reference and schedules
   vsk->close_work, which runs virtio_transport_close_timeout(). If the
   peer resets the connection after the work started running but before
   it takes the socket lock, nobody drops that reference:
   
     CPU0 (close_work)                 CPU1 (rx: OP_RST)
     close_timeout()
                                       lock_sock()
       lock_sock() /* waits */         do_close(vsk, true)
				        SOCK_DONE = 1
				        cancel_delayed_work() == false
				        /* ref not dropped */
				      release_sock()
       SOCK_DONE set, skip do_close()
       close_work_scheduled = false /* ref leaked */
   
   Fix it by letting virtio_transport_close_timeout() complete the cleanup
   when SOCK_DONE is already set. The explicit "close_work_scheduled =
   false" is no longer needed, since virtio_transport_cancel_close_work()
   clears it in both branches.

   ...


Thanks,
Stefano
