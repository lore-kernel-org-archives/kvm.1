Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617019;
	b=5VZ6ZZR+3fxR3ahjtLGKRp8k9OrLaCw2nIb//5pL4cfKY/F4v/+XzT++Payy8e9syj1E
	 w+NMcTQOO0AEVPkpOT84MHOytXjY5dvO+cBc329j0I0Tk+Xtyd0b6gWlwzJl63H1bHuFw
	 SnweebAzAuzlcYdICh4amR2xDpwtdAlVYTgLzT6IYeHLCoanzf1C/gr6jdJHEpbqUdqjB
	 541x3rA87Ez+BBt3XFhFWUYaABgol+puWvpcN72Afd32fcc4APM/0o8OZySL8gcIC1Ae9
	 +jNdW7kVkYB/Dzc2qjQ4lqJenkqPCE32ZoCQjWVi43fHY9s0ocy/L4iNWbfoewYFHKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
	b=N+zAskwnz86O2ui+B5t2bbs1GSit7zSzAh9zkxrW6Gd+vza2Z4ydhznvJCOyjb/0hzUY
	 6GByU/8bEhiVN5o2LV+H/+G5h6pCF3SdDmy/vRCAYIWIp40lV6W5SbfXh1JGHayYZIcbO
	 fdo7DYwzYop+Z2sKAh4yJi1wxhEDuhu496l8pnAuWtZX7sgxsLoEen/6auwd5ZwBVIB7V
	 R8eXDmYhYoquHHSHhuTk4cT2sHd3TG/irNONKHm12g09MK8C+YinMZr6hJZaRwyoprYtV
	 RHYECiQivZiAkpLfoJJxcB/xu/cNi+pdoQonzrKEbWjFksnQeWQ2pNoaqpzE6MEF13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ADA606A32E
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 18:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2ADA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7c85ac7f6so24244527b3.2
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 10:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617018; x=1798221818; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=Kpmt5JvoOqhPwRznQvMxt7EeXsB92NjOs/YOIRnLN7B6gW5ds+pf3yYi+kSqFaBkEM
         DvneABsZcXr8MQAdGwbVX9ii5igU5MZkcRVfS4LXTDHjqjPqDou4A6YBoE1J/xWiILb4
         lTdg3NJPjL+lKmq6sSieJQ/6meo5TiGjk9WkR3ZAfGHCV9JqRc2dyGZXEB9KraiNq6P6
         UeTdeeAwWvRajhQv+NeMiouTvmG9GyW9jcuJ27dLLNpetrQULBmk4dDBx85abnfO29kF
         v7I8c8GY6jEDCv9Kx8U9dRFoMR6zVIGNAMlUmWi1d1ms4mry+/p95iqeN5+ltXbQRxMC
         05lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617018; x=1798221818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=XL3LzfUq0SZo8Fzq25GqgP154udNP3MzOB83yxv3T4ak2aZqCBX1hjz/MFjZ2j0n1R
         AhOGvaYxmpX4uEMvOArF/48u5RuLwa7vjf1nTakfxP50ndtrNZ90zGhyyuF9KfKbN0Dn
         s3BrLu0vXWXWmatkfObhUVn8SH0Iv6tNkPzDJJptPeEmdQuKPJZDlwb8THm+8GORnQ+6
         RqlSWSLwJJVFg1r3mIlSm9zwttRApdfaVXfyCOb8Ehu7PsMJgmmpWABX9dMHE37tT/7+
         0bV7sslh4BYNsluBpq37zLN5oxtDSRDxq73MPxSP/Wf6okfmhuk930rXkLWxcJaYGKB4
         j8kw==
X-Forwarded-Encrypted: i=1; AL+hErHU3U+xcuDOfYO+CxJ9m1wziUnE9M66ufuDLTLhrYiEZuOIhZzr+Nn4RlS3H+PJh6lctjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyS1HPGm29zHP5pAaBriz+Rmzkmx7K2mDMr9TLv/q6fSSCc1C/
	bpXUYMof4t82Fl3Rrv12xNabfZLiRAK+2DohiaLnqLSwjJwW0EY4cCi0
X-Gm-Gg: AZFdTZdyqaCWcDDUtGj02MB3zFSiUQq183INAltFUv21cFkhp8qIJZdxgj8um949Dqn
	ElqvwNmzPCk8Yu4zVF3DeiwmLpDfmzrKDefbIjEVBYi1JLXUemjlWBNngLdw/fqZKyRaqe5CKX5
	7LJ6xXd5rSOXkIFS8pyLoT21VFzS8RGJAvoCv0u4iptdE1pbaQR16x/Zr7dKTiMxJALXueog0s5
	rRCUwXbyGVSeQ+5hcnt3joAPJEi0QqSnBogtDlztHjuSsz7IoMVSTP/WR7NYlmHApSC/Ke0bFLg
	kVQ2PN3uqDaGnd5VJwvGE6mUjg4citr7eexZhb01ydX8gT41DYVEqezSAA5da7xsNGl3b+xhcHE
	VWLoLz3SNTi7WWFwsT2PAUiIHL2PPnTknw0iTayDaOHMjzewheJqp/88+d10qEDKNdS3BWYJNCO
	SegPYNaisG0lpwNgJ2STZFG58Vr3Wll5/207B9ztxUzXXMigaTWabjfLVYTf3dOPCg0Ri4W5AYs
	qs26Y301NTb4mfwm4X7LoVgME20enqi091TKdZCCiIkwe3IiuseZ23CaeXpbsYH2TxUSCPm2Q1l
	xD76bc0bq7mKogLns6dsMTb1ekJ4AqN1Uibr/2G8HbmIHGzw
X-Received: by 2002:a05:690c:e687:20b0:8b4:f326:c4ba with SMTP id 00721157ae682-8b7d86ae108mr20049797b3.9.1797617017227;
        Fri, 18 Dec 2026 10:03:37 -0800 (PST)
Received: from localhost ([2a03:2880:ff:43::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm76373486d6.11.2026.12.18.10.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:36 -0800 (PST)
Date: Fri, 18 Dec 2026 10:03:35 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	George Zhang <georgezhang@vmware.com>,
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
	Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>

On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> vsock network namespaces let a host put each VM in a namespace of its
> own. A guest has no equivalent yet. It has a single G2H device that
> cannot be assigned to a network namespace.
> 
> This series lets a guest move that device into a network namespace. A
> new generic netlink family, "vsock", supports the command
> VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> by fd or PID, or else to the namespace the request was sent from. The
> namespace's existing ns_mode then decides who may use it: a "global"
> namespace shares the device with every other global namespace, and a
> "local" namespace keeps the host connection to itself. The device starts
> out in the initial namespace, so until the command is issued global
> namespaces see no change, and local namespaces still cannot use it.
> There is no explicit unassign as assigning the device back to the
> initial namespace is equivalent.
> 
> The command requires CAP_NET_ADMIN in the initial user namespace, so
> that an unprivileged user namespace cannot claim the device.
> 
> Connections that can no longer reach the device after a move are reset,
> so that a namespace which has lost access cannot keep using a socket it
> opened while it still had access. They are reset the same way as when
> the device is removed, so to the old namespace a move looks like an
> unplug. The assignment holds a reference on the namespace, so deleting
> that namespace does not move the device; only another assignment does.
> 
> Because a move looks like an unplug, swept sockets share two known
> issues with unplug and replug: connect() can fail with ECONNRESET and
> leave the socket SS_CONNECTED, and shutdown() and credit updates can
> still be sent once the device is reachable again. These will be
> addressed in a separate series.
> 
> A socket swept while connect() sleeps hits the same connect() vs reset
> race as on unplug, which is fixed separately in net. This series builds
> and applies without it:
> https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> 
> Transports opt in through a new netns_assign_allow flag. Only
> virtio-vsock sets it here, because it is the only guest transport
> that I am able to test against.
> 
> Based off of Stefano's original series:
> https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> 
> Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---

[...]

@Stefano, @Michal: do you want to give this version a look or do you
want me to send out v10 with the Sashiko changes?

The only kernel change in v10 will be the tap device net (pick
sock_net() for tx, the device's net for rx).

The rest is other odds and ends in vmtest.sh.

Best,
Bobby
