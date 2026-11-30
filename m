Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058945;
	b=vZUn8J221QQ8eirnMZj2rLAZt15+cDYvK5F5n6i/KH5ticRqQnetU1Q3fcFtwa0xat9v
	 Os9OEwYymcfU4kdEMyjVDJuqlS3PdkyvnjKjiWiP0Fs9lUKjl3iIGJ/eqEu6+wtjm21vI
	 UydptltWb2anH/SP1WlyweoIUnXdeYZhNTaefbNHs3W5xQgiBEqEJC3vHI+d806t4EU58
	 RKjuGtQ5f2OTrweAXbyl3B6PPAL3VDukrzc0PwKbR6MYk1sNml+AKAmLBSwpqcAsGthR1
	 yjOzyo4eVQpD9POsl1l72SpQaKOqA7GTeztiq071k7dd+gspc1/LrkfK+USZpTR5xtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2oe+8vT44X71UO/3kKgkUEmReq6By8etRLAnLap1nNo=;
	b=abP+lUl+X3pkXjoF9sk2fK2EZaEf9IdKwplRTYZ1uPphmVVjy0taFN6WG/CrA+V1MBaU
	 xAF/xlWU1Q0hX8oqTCPAO7YLjKv1f5ywdhqxcZ7NyKDTL/zEI+1edlIHyNw+lXapUylXK
	 r3SN36rkDgrl+XkURIlbAa3zghg1FmsOdWRs3O0sg4XBc4+cWBDwmCOkPbekWC3iEZUcC
	 h5li/RN9cmTWV+sbwEfDHX5oOhnvXQPFlnPnGI319APa2uGbUCs8mX/XyoCXFky3aY2lN
	 xfpbrTBXIaxpHfIUNlva7I57eJS7b+urpYdQTmvpQ/XWshltNq33TS9WEBIOx4CZAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="NHp8v/q2";
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FDA606A31C;
	Mon, 30 Nov 2026 17:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FDA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=NHp8v/q2
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xY4yM-009yCU-H2; Mon, 30 Nov 2026 18:15:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=2oe+8vT44X71UO/3kKgkUEmReq6By8etRLAnLap1nNo=; b=NHp8v/q2kktRKTFK/LGjrXoD9t
	YwaWL8UiCNvpI40PoiJIN6EkI71/dokSE3vPyyPyH2LYgwbCv9k7M1kdoulm6DkmR2H6xeVuRnWsV
	q5Xhn91Z1wQ8pVzYWUBkIgDicm4s1JRUpYUlMXSKjOYeSIx1I0bKZj6zPqhul9dxbetJiIpPSJZ1Q
	QnlyGEZVZcvIDWpSRaMGgZoEbgp0NVl1/ZAhF9iE7p8YKxireDvTypS0KsCCiPvic/F3RrkZdMIIy
	tw+aSZdGw/whclqU8O3XRGG9qE1OFWuv/6CarNiMp0ZR4VS0y1/nu4BHj2qKGAFcPOx7ywNZHC5KE
	kvrwWMlQ==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xY4y4-0003Bs-Ev; Mon, 30 Nov 2026 18:15:08 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xY4xt-008Q63-5n;
	Mon, 30 Nov 2026 18:14:57 +0100
Message-ID: <333652a2-6b2f-40a9-ac2c-660d57c63c31@rbox.co>
Date: Mon, 30 Nov 2026 18:14:55 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net-next v7 1/7] vsock: constify the transport in
 vsock_for_each_connected_socket()
To: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Donald Hunter
 <donald.hunter@gmail.com>, Eric Dumazet <edumazet@kernel.org>,
 George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>,
 Dmitry Torokhov <dtor@vmware.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, sargun@sargun.me,
 jlinbox@meta.com, Bobby Eshleman <bobbyeshleman@gmail.com>
References: <20261117-vsock-guest-ns-v7-0-7e522ea9dd9b@meta.com>
 <20261117-vsock-guest-ns-v7-1-7e522ea9dd9b@meta.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261117-vsock-guest-ns-v7-1-7e522ea9dd9b@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 02:54, Bobby Eshleman wrote:
> Allow const transports to be passed too. The function only compares the
> pointer against vsk->transport, which is itself const, and never writes
> through it.
> 
> No functional change.

Which made me wonder: why stop here? Constify all 'static struct
vsock_transport *_transport'. I see no reason why all these transport
callbacks are writable.

I'm happy to post a patch, just making sure I haven't missed some good
reason why not to.

thanks,
Michal
