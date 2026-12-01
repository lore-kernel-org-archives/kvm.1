Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129522;
	b=wshOSXMypb1qV6/38bWG3kP1xReJgwFPHIJd9q2VzJgz8TGMyiiw2G8xF0snw4abFFge
	 bMPdwhyo1I6zwtVc7n9yAOkuxP/xnt1NpCaKuQdfnjxC8pgWCV5piJQ0XgN4p71Fqk2gQ
	 oQVFEHhMy7GFqfvtWeN0YT6s8UwmjSCwG7GjjfBl25foV30JWZc5h1F8zBSdCz+irU2q/
	 vWYF1UoQDMrhqYZaBueHMwJLCTqCkPuR2W8+Wguquuw2wuVJlJEfJsSYgZ6f3o7lhS5U/
	 9jw51mY9i/sPu7f2GTOosLrMgeFX4FdpBHXOc5TNlfccEunFKJaKEjsGqCEjKG6S8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129522;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=vQor1PQhA37TZI4Q0D7JZBhP1eATeAIyKYG/6jgpGRc=;
	b=of5PiSlIzwd4Gd1b6lPkRyc9irDYty2dlI8MZPbSoBB/D1FI66lGlruZ38fgmaqKGkqn
	 JfD5WSc+3TLQCs+VbW/PHo+aBydrlQ1TwIP2ds7am7RqV4iIjdPihNKEdlrOXrB12pjRG
	 X79kGm2c8BbqA2dGOMXTVdZr/Wp6E7J/3V1Y7CxZjTl9YdRUiPqqU5VrbtfQrEoZFZV2j
	 4aPtGTiXilc/mmae7byXuC9PaI1ftYwgBf0XI3Ydk0SZvInKl1BoNptBXKVPOcNX2T0Yo
	 Ye2yJxkm5pFQv8HEdA9giMGb+T4+YymHY9hxsE9n8Pe3eWCw4C0P9lMTCPhREphAr+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Op43PfLd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B2A606A32F
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 12:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B2A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Op43PfLd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796129521;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vQor1PQhA37TZI4Q0D7JZBhP1eATeAIyKYG/6jgpGRc=;
	b=Op43PfLdqUvFUAauz6xeX8L0El/XeA4pvay47nupJn9WBJJisUwX2VkyewMlQBgc3E+KWG
	UB9kzSuEMBFj/CeDB6iqUFNRMSwOmfzbdzQc1iZlcQY+L6JNUVaI3k3OC4y6vQ+AjApTbs
	+jED9Sf6O7rGp0kCSBrxpDq+yVFCTts=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-272-bSafmIiPMj-q-UuNGLfwbw-1; Tue,
 1 Dec 2026 12:51:57 +0000
X-MC-Unique: bSafmIiPMj-q-UuNGLfwbw-1
X-Mimecast-MFC-AGG-ID: bSafmIiPMj-q-UuNGLfwbw_1796129515
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DB6941953941;
	Tue,  1 Dec 2026 12:51:54 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DFBBB1955F75;
	Tue,  1 Dec 2026 12:51:53 +0000 (UTC)
Date: Tue, 1 Dec 2026 07:51:52 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <20261201125152.GA1044438@shajnocz.csb>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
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
In-Reply-To: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> VHOST VSOCK DRIVER to further help with patch review and ongoing
> maintenance.
> 
> For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Thanks for stepping up!

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

