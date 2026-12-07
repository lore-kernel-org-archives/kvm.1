Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651952;
	b=jIyfmYJXuOJiicFhpqM5ltg3SSrD42QUhEOxSzoMGy+aUPiXkMv0JFiboLaabPg/ON8N
	 spo3C+vhOwX0iaNKJrQOiQaozS97mOiPdt+1XVSxScuHaNJb9PN4SmFZpHnlNXQxJbwBU
	 jUaEY0PwGcMuPuUvUVf0Yi5MEO2Ocxdzbx6kkhKBFu0m7s9q+z0AydnQCr9vbyaALN094
	 xwEwpkVfL/k0W4Ykh5uiNAzW84gTsPLI/G4kwdzmFlcxgexLjO7Zpby4HxUK5uRGL/zAn
	 Ciw2QfrBgaLlgibcKUxNXqOlUOIn3b5ovQkf5fJIoZqLwQHKWUL4TW1m0kCNFos4s5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651952;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=PLVQ+yi6qUHpOWqe+bFbjucxEnddGtwp3LN67236mLPSQsek/t26CnJmphzZyp0NE0KJ
	 VjJvoEXjsm8Wg0S7A7khm+WkjACCr0BZ+vjvK2Gq6pP/QikI06q5NUBAALBGWtMT2JyjH
	 dCp316NtoSKqlqgmT8oEJ/OpXOmzQ8Ej3JoSpGJYwpx1iQhcbTOFoDv0/CSG4gYWN9YxZ
	 RdtwygGbOdHtepk9SgnQd/y9zK1aQk0sKNXxx5er7FP99U+8dli7nyfZh5FkWbpwtSCC+
	 dwk/YuTg36rfK1NHEbbSZ+V8hrew8rO/ZXtswjlKGeHls17wQumRL8pVmW3XYtkmD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iu7RkeAT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gvy6SR+B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66B4606A322
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iu7RkeAT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gvy6SR+B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651951;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=iu7RkeATWLr2sR9v/y2VwlEbXaQMn/fFONIZ+XXO7+nZMoYmLa1cg+uafvOeDIp9BtOh7t
	liQEQ/LBfnslzcH/j7TrgOj7su1NnDhSAlzOu+1vcpLbn8tkJ8bn3UMGg+k5ZD1F7XJQ5P
	hFzueA5/d3t+rH8zkG1AOEiYsPaKuV0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-465-dXLIZTT1OO6UXCWsA2s5IA-1; Mon, 7 Dec 2026 13:59:09 +0000
X-MC-Unique: dXLIZTT1OO6UXCWsA2s5IA-1
X-Mimecast-MFC-AGG-ID: dXLIZTT1OO6UXCWsA2s5IA_1796651948
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48df02b91f9so2918731f8f.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 05:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796651948; x=1797256748; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
        b=Gvy6SR+B2YDd1fHfCB6OJl/D4zKMIq8hERoHldw9wWdUw4nLM1jOi1V+WvSQN4aOe9
         hRma1iYlLGasdA16rsnv/Upx+vFZA7vkaDBCWec7v0+t3FMNwl8tnvkPh2cgyNmZiMnU
         GPUlANIr8LWXyjG9un9Vn2MRlemIpEVfE1aBBsjMImpyZA3pA+N4bP1d/AENec3bRhCg
         5aeQkfDbf0mGK7KElpqt6LQhnDrsljVRem8ciC2cKDEKdW2LgImSbxdyqW6zFHblSH/N
         2oI8q7qQAiuNTw/qwBKyDCQF85mqyPX4KUN1WFDjroB/byjlHXSgu5qwAqw6ZPc/G4we
         ZedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651948; x=1797256748;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
        b=RseAevtQZ6jmJDNRNddDqfp/n5DTL/ZMb6l0hnGSo6aw2X+8r81kCIiG1a1DBO+UBc
         eEH3In1aTrXurokpiZPFaDJ1fSpRRi+lZOX09g6L17c0B/GGd3iOmG78I6vKt1Lk/Htu
         lQX/2ldGr65tyNt6Ot5XE6Kc4z001VVevtSGRa+NqF/2W9lH7t10yHzgLc2JU6XgE9qf
         JZ2IBbGL3bvivvXDC1pVGec2Tiz7tAOis/Po2zNKK0Z53poKtwbeluTNDM1lDHDsJsKj
         UKVyYT1yONP3HekIZrJElQUdyY8iRGW4KIGtPsTYj7gHWpCG0sir6jeq/4dYg8hxZWuW
         2Wgw==
X-Forwarded-Encrypted: i=1; AL+hErFlwwH+PMk10cvXzdt6X7uFNViKPkbJbPEg9Ps8VfaR2tcw//guoXyqh7q7+IaYVRaGCYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNXBEDIikKkLqrkzOXLToBTPActweQ42IlPaJfD9n68DncD1dP
	5hTjRTdtDlb5DkZlCMjs1P+SvXftpzUqZZli0QJKqhGS1IBhHqzAeX51eNIC5A3Eq+1e6vbK9Sy
	o43qzc2zi5XvrXl5F3tT5VxToBfk5cMZ9lfmzSbbnSMdgqdTUUC2W+Q==
X-Gm-Gg: AZFdTZcwDAdPdsBJQ0csc/EVSHILRIHMkob2lWPPcNSn0j8/Wy3PX4Hf29ptI8hKGsd
	gq4DpPHFTPWWhBlQObChk+OihMocnYisJIGgEwFWjHd4gmeXHet/Rc6CU5nbwJsqk4uK7otjlcp
	YuOI5RrNqdla9B74UpfUjAvaqtci2bVI/VgGG6NOB+J31lrrSTtLoLhWXCJDcWpRn9Krvp29tpn
	AAsbEmIZMRjlkRiJ11Oy+d7ajQL/sWyF0kBP3MiAHk2/zuaqeIUGCfjYopiU8DNFjNaCLqcr5QM
	fASqZ8RiZPjIyuLqSCVmyttbnoPTe5Zdyl2XwyVlyv1tLug8B4WSUUVkSvYXpGhYpK6QRR0d05h
	eEjEAcHC63mPE000OIkZtsJbNmeLPBXuch6EGnRt4
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783511f8f.6.1796651947672;
        Mon, 07 Dec 2026 05:59:07 -0800 (PST)
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783410f8f.6.1796651946993;
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm17025430f8f.6.2026.12.07.05.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Date: Mon, 7 Dec 2026 08:59:02 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261207085801-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>

On Sun, Dec 06, 2026 at 05:26:34AM -0800, Haishuang Yan wrote:
> When sendmsg() or vhost_net_build_xdp() fails with an error that a retry
> cannot fix, vhost_net puts the descriptor back and the worker retries the
> same packet at once. The TX queue stops and the worker uses a full CPU.
> 
> Patch 1 drops the packet on -ENOMEM/-ENOBUFS from sendmsg() (e.g. an 8MB
> frame on tun). Patch 2 drops packets with a bad virtio-net header in the
> XDP batch path.
> 
> Trade-off of patch 1: a transient allocation failure now drops the packet
> instead of retrying. With 10% of order >= 3 allocations failing in the
> vhost worker, a guest TCP stream went from 104 to 42 Gbit/s; at 1% there
> was no throughput loss, only some retransmits. I can add a bounded retry
> instead if preferred.

So we are trading a ton of performance for ... what exactly?

You send a ton of bad packets, break your networking. Why is this an issue?


> Tested on x86_64 with a program that drives /dev/vhost-net and queues a
> bad packet followed by a good one: before, the queue is stuck; after,
> both packets complete.
> 
> The issues were found with the help of an AI coding assistant.
> 
> Haishuang Yan (2):
>   vhost_net: drop TX packets that tun cannot allocate
>   vhost_net: drop TX packets with a bad header in the XDP batch path
> 
>  drivers/vhost/net.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> 
> base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
> -- 
> 2.43.0
> 
> 
