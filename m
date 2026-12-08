Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768810;
	b=oz8nTGJU2kAsnE9u13LhkFub81ZmgPbd5qhtTU3w7h27Z1PieY8raqTVu/iPZt8Kfps6
	 s8XUAfutqgyetVwZWKy2S34rTM36Q8gZQ1p4Bh58rOPP0cjAfDyHZb+G+TVwCORCUD/Qb
	 a3PY5bk1zi4eBEOTw6oI2VP0aJwMuyebPXJnK30Y0drQB4RMLFLKHuEVDk+K47ucGXjol
	 ez7qnVlVWiMKYKQXz1CdoXeXbW49oqSPcqIOYEYCS6Nw7Ww3L4ey3/0OHrA1hNEBBdScX
	 RYiP1IJoRC0Nocp6iV11gL12z5+IERw5GUrKt/eRvQGaZUILuM25P6Zikrzaunaa9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
	b=zexBUXuND/C6LuiGpoPQFhEHZ6ngYN2rPJSRcwD8XDyljsZ+62vYW0u2FQOD6U0Rc+uh
	 s2lfDkinQ7uP6kQO77zANKeO8/q+8P08732ybfYcIpsB3J3+4IlHbJon4PlZRM205rpZk
	 CjwydOKrG4PO9q4EloX8SBpOZUW1MZQaRRbZeVf6jBHOURJVsvFoOENglAkwVUfe33fQP
	 NglJcoxx5X0Ke49vVrvatgaa+a3aAc9Wxy1+Cja4rS2V/ySg7RaryfaHqqTkLo2j/7Jlz
	 5VQVTSeRr4MsDGndHyehM1d3vB48wXLvsw0C3QbX2WxfmgUBufSnoGfRf0IyEV5P57g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="w1VD3PQ/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C75606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 22:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=w1VD3PQ/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387609bc451so1237671eec.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 14:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768809; x=1797373609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
        b=w1VD3PQ/t1h+c7BudzndGLGVOpBTnwienTBvgchAF/fNi6Bx7+FMlgrcIK4ERFy0Qi
         z54Df3qdLXB9xOuJsYURVflPAyE7ABCfnOwWzsw2gLf5hK+9cVXAFUYnuqZEWamkSmaN
         odyWH9f9GrQepgR/quho+11ddSoQLCwgeR0e4ogT2eK1xFvdNpTV0NEgh3ypeDn+Dd9u
         HUDcGWuRP5a0j9APunakk5o/3TRW9exwzneKvsEvQQz6kvcbhQH7Mziaqf5X9uTwX0o8
         mJ41DGd3WHhKp949YBrbXLNovlzMaeoxM/WDbWnbAk5wGUdXPXrI5Us6xiQuEjQJ2wZs
         8GsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768809; x=1797373609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
        b=AkxVebW9ExPYFPw/F53vDpxEfM/lNf68lrhKgQ7/g+0xZZSVevk/5wUStnf4fHY9QX
         n7XIjDz36PaW9dQjZ9+Dah+l37+bYav5UM8mqPCJhGHFEPAcFDibsATAoR51rBmvVQkz
         ozQP7Qw/rKeTEuq04bWjqo8GUs/IsnHp1FtensTXdEZmWgvREK31HtC0nPqOHLu6B1ed
         KXTDbXjMPNhoWypR4J4OTZAw85bpOpNWrjRJp0Q0yGzcDoPW/9zelz3GPN/wIhewqauI
         lv5mgzB+/FGbY/WsDDNpQ+dflKbSr2a7Jf4oMO9RJJT5qW9TW32iInlKE4kRRdDWPtNf
         HnIw==
X-Gm-Message-State: AB4q+uHgQZ1Dd4oYL2iuAUN+45YmtkKaUgoyJsVZEuXExGBQKbw5dv9z
	zQ15U/gELVNsP88aLYvQa0buvGMIZHtEREyjxcMIYugzMUyKn4hwCfquWk0dDN6LxU0=
X-Gm-Gg: AZFdTZcp4JL7h/QrRDvlLK1sf470+v+yL/XseHt2+yRQGAStjbzszId8SEqR+S0zit2
	h6IL3ulFOpym7t46b08P+KwvcEiW5s9hOwOORgzJRg+9yz4726XKGR+hxH203c1ntamuD52ve/G
	p4gpAqqyLsjMvM9Rk5t6hssjGP7Oslk7/SjZU9iDB/qWfm4qv9wjbOootMLhCcFvp0rjOmQLofg
	PCc2Poi98PRF0B/npX4RjesEtDMa72OLUYhOnLs1thIt2DYfZBDtThU7b6kM3tJsazUdRxnWYys
	zuoZTaS+1jIdkmLjUTCJcYJyGUKxndKiXC32uZaQ0uYpXyuvkIrUBMwEboR7TQ4x1QWiHreAyfl
	sqRbaAdM1DDhQzOH33r/5OJ/1s3ooq6K5QsTpNYM6tyxe47tXY1AHIwLFcw+eqd40my8QP7LLn9
	HAQJEUadSnU3SZTwQxIIrcwtWiD7wmm5jvYeOolSbuRUJXOmH8TkYkNg8/t3gE1F14FliY+zxPX
	GFrhrXyoQQUNpvJuBZzd+hEjuQ+7RKQEuWFYnE+8XHuP61iQdpl1z7XtrE7rXVid+vj3eiMuF2t
	eZ2xFntoabnRjbSoQczfD65q2zCX0p5ARUkTqQXKOF5wTD1BX9Ws6Y7lvUrpgA4X94XOQ/e29z3
	SKhB4tr35QdQDep+0uOKbbX5l7RUs9mNgAK0oh5aRXf5u4tdhTehPdQrT8B2vjb0ld8fz
X-Received: by 2002:a05:7300:b214:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389bc3aa883mr1088749eec.13.1796768809104;
        Tue, 08 Dec 2026 14:26:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm1127636eec.27.2026.12.08.14.26.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:26:48 -0800 (PST)
Message-ID: <9991bdf4-dbd9-4b5d-bf5a-f2a548019141@kernel.dk>
Date: Tue, 8 Dec 2026 15:26:48 -0700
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
Subject: Re: [PATCH 2/3] vhost/vsock: honor IOCB_NOWAIT for IOTLB message
 reads
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
 <sashiko-outbox-257515@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257515@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally here expose the blocking
> vhost_vsock_chr_write_iter() path to IOCB_NOWAIT callers?

Same issue as in patch 1, and same fix will apply there.

-- 
Jens Axboe
