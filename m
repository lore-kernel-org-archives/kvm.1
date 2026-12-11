Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965435;
	b=abCiJLWWZzxDzIpMcbkFqDT2L3hSbLOtrei13BQd4knfKzTJUdB+Px6Fny/rPQuVyYXL
	 8v3pMLO08SYwVNZoaECdOHVNS2eXdtjJV8I7tq4VtR/1H1E5HyOKm3i1927ulK3Yz3npC
	 b8AsnAK99vqtSlK4Ypwsay9ZMg4XSY/ZGXBkQH5sZMChSnWBT9Gx0+AuHVuZ9QcDDGiLx
	 XdjKJsM2adiEUdtT3CW4BDp9tTB2PQNbFCiiBQ34mYshB6qJadpFodSjRjQKEYs5rSBT0
	 khU/J1lmcrF0iwLyh0yuqV1gDoYYcQifheCDOHCqhDlKfAoY7ylarR4vN4GXrW6ksUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
	b=4Wz856SC4HUggACOzEXodqScFOUJfea+W+WF7DlL1JEJ+oON70vRkIcIt8C1Wgoe/nun
	 cAKZnzO2IacZVIIF46WjH9bRftq9U7cpoQT5WJ1FQVtsJ3fLP4gGZF8lbFTX+Yxh4HjAP
	 0Q+OYJsphr3bDMO8gxWSh0UAnokfcMjL6z/CzgQHFt0EUuZbABt29xDWogiDPoAIvkNc6
	 lgZ00qcBzOY5gjn3EeYMKV/QF3oivmBBtXIJbdXjYtKsFoaK1AGcdl17GoZ37eQKOKmra
	 Z4aFjK8h437Auxs6LmGitI8IGz0qMSzD8w0FwDfH9xWSHM0VC8IUavkdNfQtsxaw9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A18606A325
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A18606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9912c47367cso214607241.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 21:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965434; x=1797570234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=kRJr3eZjlZYm1NJ1C/k+1tZbnPkO0llsxVuHV70kIPgKjZkWxrB3q8ll3CRw9IQfie
         ZGBzGJxgpi+A2VooVYedglhzcpLVUK6/hDoHDghgXWFvCdKJ9fjVOW7h5099nXwaOxC1
         GAQPq28v1tQIrq9p6ubo/q+I804M2OAvzGMHAR4eiN7q62Qf4+i+1YfY9NCOCHXh38Fl
         rLCyDVKAvSqYCZCnBdM4av09LVf2RiL16YPhjgGKMlZG2kivuQ9SIRjo8MG4jILUD+qg
         lcDssVoib07KvxRrsR7dd5CKBkQEAtCqLpiDiz2zPM1RHHWItCcHx3hh7SlGwNSsrBdn
         XGhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965434; x=1797570234;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=eOBfYJWjEVE23zxoWyJhDlYZnDMr93AGmlBvusHlQow4W5Z4cGIXFraR9F0WCqF40J
         tN2kJ5txn561DjSR/UVE4OKDhuHLV02Xd0K2Igrztjn1qOB7CkZKSNk8RRXvfr0sXmQ9
         dvp09KI8T/Y5AEsngf8iha3V8urtALeFUkFRK8k0vD4jDS0vcy3j+KQ++dF8OhFLRNbw
         0zeS90oSEv1eukrCA7V9Xw8IX+qM7jCFpXv8FnfAglK/mP2xe7pw5tOoIc7282UACkTK
         sjp69Jrn/m3Zqjn+8f+gu4rpswqtLMkrrpF7alcIoojrWMKPmQDsWDVh6y+03sQgoxU9
         dsZg==
X-Forwarded-Encrypted: i=1; AL+hErHP0dZjZjprm2wbe93m9JH83VsPEZN+Rm2wVDqukwTYy7lmM0B3GI5XIFDQko2/xekftf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBjwZrQdcexhdm11cZFOhIQ1EhalbwndW6AIHcGK4/ivIdMRje
	Qfa3CeELI9zq0PRhNpxh8usXYW8FEBfTA8XfBoY3vHE7OO5B5ON8arIA
X-Gm-Gg: AZFdTZfjPd8BPfHy1azh7UxgeRg1HKkp15Zt5pD3QbdSaZtyZTP5svD/SyeoVSF1FNz
	n/Okc1wFVkGrfAw+Lujv+GrKMOAKZfNA2on3o1VfDnWGZ51+e2BcKBBMypEsIkrw3gvNuvOQdWK
	Xamm/Dx4WnL9T+qDvQ4K3tB2MTqtm4hho1og6e+hX8dPXY8+8jaxFOW/N6bMNAxGUlarX+Ic97m
	OOm+C5+1ewVni4+2VPYyDOfH6KTZ+LkzeeE//vle5NlInDaRhTlnTWICkDQsXgcv73BTby/5Hr2
	ZCr9AbRjb2E+W+p1xEB19gt21XL8b0hXLcPiY7LaGPNaY3hwMpqI5iwFtPCQqoUeQy0tGrNhVL2
	Dh1bYOlYxUCjRaeMUPxmDpuOi0ltQf9bcncSzxAQMfrIADqUwaCdTPQpHiX8nHvHce119eJS28m
	n6icCNFWxt310urhkcUIch00hWkobYREF+dTffYXdVWuV3mVYqEzpr7y91xV2zCyaqhthgiKIDo
	XVGGPdgWncxi/Xnptu6prphNdKawV7jy5J1gJWRXb6mjMn94Nwpv7GdnL7AwpBHKVSU5IJiOboy
	m+L90XbGfNsoGOLJmhW0/h1CIfr8Kc069VBo0Gf/GZ/Sm/TYndPfnLIjpjhQQ+PETWI061GgGYn
	M1rcrTd4rpQIWVPOEFLxfoqpGE7riEKBnRQ==
X-Received: by 2002:a05:6123:4203:20b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f069e7fd5cmr276225e0c.1.1796965434245;
        Thu, 10 Dec 2026 21:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa638bcsm231323e0c.12.2026.12.10.21.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:03:52 -0800
Message-Id: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stefan Hajnoczi" <stefanha@redhat.com>, "Stjepan Poljak"
 <stjepan.poljak@gmail.com>
Cc: "Stefano Garzarella" <sgarzare@redhat.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Bobby Eshleman" <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb>
Content-Transfer-Encoding: 8bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 01:37 PM Stefan Hajnoczi <stefanha@redhat.com> wrote:
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
> Someone who can use this feature has a great deal of knowledge and
> control over the guest. I think this should be done in guest userspace.

Agree. We're not going to expose kern_sys_bpf() to the host.

No need for map_get_pages either.
Andrea is working on sharing arena pages between host and guest:
https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
With that the prog can write events into pages that the VMM maps.
The agent only loads the prog. It doesn't have to copy events.
