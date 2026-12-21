Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823360;
	b=gbjni3eBwh/52guJamm5ikvtEQkFYjaiHyuPaAyDRj24Az2LRCCQ8Nl2np87JdtxI1ce
	 +FhJKSHklOZ60NpGuwCSpAn7LwZF9cbV7wA4xHDICENQ8aFDp1y910SRWowkZqacGuW+5
	 ssXY1NGK86d3UXGaS+4MgXPxmAhjVZ7QAE97HhlEHkPJFMoqTjScNAafbfZlw27g345Me
	 lp9XB2fwu+5gTjqM53+yY7tVo2qNLlLx2d+hxb/nN5bHmRBY9OYXdDMUG0E4FqlTUwsJu
	 dSWVt71pVHiCM2uTFaKYcD48UBtJwnMlBYOV2vyCO8ZgH2y2aExTAsPBgtgeJmCyBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
	b=HI+NiH+jMWpXDwwTXa40u4h/wVB5Yp0q529WRJD6DCwEAhA76ZJz7paz5PVQGpf3fdFn
	 wGaAnFctMbtm5SC1JILyIKVU70+RRAAuE+UASnDhMQF+hACvRhCcvHFE10kPCgsANlmwY
	 1191Fyp0xHepM9bHX7/oQsnA7AVgEQRiXv6TYdPoeECPo8CrUDZRPSA6SGN49TtM29cbn
	 RWiHPnLxfvzFfybQWgF/h/ubqt2vMPmh0TlG/EohodHqLjCY5Z3s5aa0UHF+VznL6acWh
	 qJl2XXwazIMv1Gq5MEEIhjMmVLCjmfpyKieut3r9aIu4CigKuQSiA5PhUGkoFbSsqPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6Dsa9LU;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BB3606A334
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 03:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BB3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6Dsa9LU
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f720af013eso3502215ad.2
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823360; x=1798428160; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
        b=t6Dsa9LUk3nQa7fHxdUfEcp207sosEGkKi/tmLmfCDE3STz0EUh/DhpVoD+TaE4qV9
         HTx8t6//H/30fx0jqCLVuNCfD5VC8p6lHdm8Knov1rYgOPONVPkyYkeis9qSCTMtx6RU
         9/ZGkN/PreN7R3EDT4vUbdSZdKhgVsAiTT/+AYf/yvv29b8NsesIT4N4IsOKRDAdb0n2
         vlBu9hHeDsV9IOAo5gCmnFSeZfFHGAdRcIP+coWFhM0uFA8J1OVv99M7O/cVE5qpHAa7
         HDkFAVExFyKEQNerwINSHA7KTtiM1UkuhuXC78ceuZEj1XflQ0yrFhFtzalA+dN2GKZ+
         RV8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823360; x=1798428160;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
        b=w+dr3zWT6loayXUUPKbWNqZqCh8etY0/22ZIV8GAu4zGw9DzLs0lW6qn/msnrVWcOj
         3Eu/5cPkI33mvpTvxMcoTkLtlNjMU0w5MQm7Yq8VxAbnt+iuLgq4u4Mtm0wlkOULwyty
         gDqKBhuDbgorcAqTvm9wJo30z9hqAhohro5OEprhHMz8wbt30P508/VCE3TV/yKhf3/N
         sqZ7TXHfSi4Zvm2PHvvjmNuZeCVd0N3jK1okgUcX11xCYjJdh0voqulQmIrwUMKD6AsQ
         vXLQWoE3sCXHRFMq++z8H4Ypf5QLqRgCbVnV+JQCyNKrfuI39gHjxxVip5k++XoA5qb1
         FZ8g==
X-Forwarded-Encrypted: i=1; AL+hErFUUs9853O+TdMh8vDoY7mzwVVhLlhwZrwhz4hFKMzx0QvuZkrqRZQ+RUbuu1tszeWJoX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3csCgGQ2hhNGiV/JCgBaSLJDbQi6Xube2oFYVYL9MF8GnFY9+
	sL5OXpVM+vRw2GjjJm8oBE1uI9Nnao7u8oACREVlLueAiPaK5STPy20y
X-Gm-Gg: AZFdTZckOnORG5j7zJT2gNBE2yuCYhLa9muRXSDXJ80TzL325cbYx/7oYJBXyKy8Cdo
	R+eaHq1vctg3xtb0mglStMh9KxxI9nD4tYHvmiZPHRUUIIgGlACj0EnpiitBHztUtIONrNMPBMz
	t3On0+AhARmyfHC368NgFUqdyD985V5TBzLyv9WsAaaeCFqSOFCiqjndvAzWKcH/xYS1pM0W6mg
	M9nZBiLoDYyYPdi2Xl9l/97iO5WO0LHEpZhNV8lmoIWYqaeYdYgAQQKa/yh7KwBvoxmFb6tJOwm
	Ydf2Neta+uUME+sTpsPhRb9UHlEscwE3hqHHbEZA6Cr09BS731yle1jJBAODQHjjSy+WKELKoyN
	jL2vVaZNY8GpbagMV/lRANG08OJQGaaziOm6IX2R2WWmelIQEIPRQQk96Dz6zL8aVr5pP8Y7pTK
	qVOcTwt69fJIloyUkcFd2vTnMmTqO/QaM4+w9ANi9R4g4VN2fhcPpOh+sg1ZpUwKMmvS1Pxr5cY
	0yNq1z7vwqeM4FM9XJuy6bADK57yCnIIj7hHLEstIlHy6QbRH7eKpBxKu+gTVH/w4x1K9k4kwEe
	11im8yvTaPUxtM4aDuOQNIciWOwLLKvoFhE/FAE9TJgw1PUHiPQ8XrLe27FtyHYtXZcbQ5Hz9O3
	8bJcmyn95jsAtOcJpVhaSk3AxLZbQPY/8j3Pvc7XzHAJ/pw==
X-Received: by 2002:a17:90b:530c:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b9b4058b0dmr3796020a91.25.1797823359862;
        Sun, 20 Dec 2026 19:22:39 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3661329a91.1.2026.12.20.19.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:22:39 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Michael S. Tsirkin <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio Perez <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject:
 Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
Date: Mon, 21 Dec 2026 11:22:31 +0800
Message-ID: <179782335112.43049.1273559409760489423@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Qiliang,

Thanks for investigating the teardown overhead and sharing the
benchmark results.

Reusing the grace period in vhost_dev_cleanup() looks reasonable and
appears to preserve the synchronization guarantee introduced by
803b45f83129.

It would be helpful to explicitly mention that vhost-net initializes
the device with use_worker=true, which ensures that the synchronous
worker cleanup provides the required grace period.

Have you also verified the existing teardown regression tests with
zerocopy TX enabled under KASAN, in addition to the close latency
measurements?

Thanks,
Yaohan
