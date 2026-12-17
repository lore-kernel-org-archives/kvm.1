Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503679;
	b=IXSIDdfZR8zAx2yenCC9vbwfHLynfuPvFRtVkHcpsmw2QNWYGu0uYg39c7dmzDmXQP3T
	 gmpLgSE/02Gw2yeihuxfogpijfiq/Uoxkz4/aSeNvEWrSYGKg5seCnYdhe44jaBP90jsf
	 1prC7KgOg9zoB2AsCgZlxfjXKJ2hGtalS17A8ApJ/MU7Kud6DMSGhQoFz8ZoPKbf+SKuG
	 XfE/09fm2A0NBDAi7y3sdJODQ2e1Z+HXBi+7QuMS3zcHzDfKtM5Z2ldPgSCaX4jwcl1ns
	 FDzCTRsqEvbDPIg+iLJB99prsvXkTmQHkhNM7KFs3msaSUUwXs6araLmZjH7cNEzVxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
	b=cWlN5P55OKpZFLSXG1DJgJxy/sheUrtgSrDDqyu9OXzInPy75Lpi/a6QhOQdu6pqH81y
	 X8G8OCKFzdUM38N+OX9nT8o94K/6KnPPWa4G0WgI6sqWYk10ZrxCRMjjUvbvdn56BK7M6
	 SNcPWYJ1+1oOeWSGvWjkNNQ2CPj0T9jVj43sTgyg6d//tUVdXlOpoa1/iuTaA4E3y2hUJ
	 fsEVOKl9IUoUrAyZy5MqQcKVVrQ+m797SZ5Jt6y56+1ufi6QncyYy0/XZFZxsefGVnG20
	 aDcPjuoDJgp4UU9H93Ihkvg4z84PURZwuFg/VdgkegrmjKUpJkLNQrVttY3gt5A+bjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUexiABU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD41606A329
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD41606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUexiABU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so313571f8f.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503678; x=1798108478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
        b=TUexiABU2SsA5BWQSmG96AAzldRgCp1/WB2Qiwtqqk2+BQ7Bx5UsGTHLXHkzAxE3kC
         FaEfnNoWQWz8rP4nwM4GpYM1rX0fXA9lMDVk7Jq2+ph5L0DQKcFV1AHmQeLeJ+v+dwtP
         bVRuIJGiqIy7gOivf45r9NOUKTyX0w/W9fwkTgk79H4voICcVFIOKQ99xZu/Wdn4wZ6t
         dnyJ/siMnDaXwTFnFafNlSruKxSVEgI3wrrkZlr5vzIagsxG5Jss22uJFOaxBmwPj6S9
         IBhVroo1cxGZn4B2TM0yccxnTkhTrmbAboWDrAe8Q46FMVLU00b1HiS4Ud7ZfWpZw8o8
         Zbxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503678; x=1798108478;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
        b=DcnXJRn72HYauQZpih9BKOtbgtDYrUMolPn6cI7qAvkUVzGphEnzMfOpcWlFeaxrkQ
         BC3JdxRvzcCLpelTbZBf+VXfqfU6Rxc4a4vDte+Kr7nosuAkqBhMbmgeEpIlgKFggcJ/
         j4XeFBmfcvZkZHwGJrT6yFCKUl+3cnVwVywBJ/vX9EEMZJ73iZCAGaeQL63OULcPtyah
         +HzJP2iA7do02k8TSBSc5WsBMzk1IpDqGXKxEsikGmRn3jHP5Yu8hzTi7H9uqKnh5ten
         x+jC0kQ773tIamdeKeWKIowG4+SGEZj6XXqUSmZ7FofTL/mRSauXenWt6W7tCMZvs3bg
         Ttog==
X-Forwarded-Encrypted: i=1; AL+hErEk41gnDXMM7eFJG6bEewq2GE1iISjKz5RAQcyUF12khbWZPgnISzX9bZSxeMqY1OfhsRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgNMLquZJ4jrpG5TefRcpp05Kwd2UFnTCtizco3mgVrmwHzwdc
	kn7K3sL21OoPGx5Cgq9oI7iguuQxUP86iI5Adcv6EkqTpj0dsJhjfFdU
X-Gm-Gg: AZFdTZf0gs6DqQ1G9VV7+ERtvKBBrh7/ZlkNcvARVse3plJmNY3DZeLexVxiTBfgYol
	ih85zk/8DjKBMCzdq+VQfEoZv6XoU0CmeDhgqVsYjM9lOf74KlSWRKEgzDY23/u7sv3oJy6kF/V
	r0tmS3qLFNYpucDDOMM6+GXTnv6H3BdYl/5JKajCPp7XLJ2FAvzELBkvI1OgCh6kcWFU0eLLRqq
	izDBjg/81wCG5GQ7vn9l4chYFbLleGy9FmYy6flvhyHH+7cjKhdsW4zLSxJIIaNSIPfAD/HeToW
	IxSE7rFdbQ+9Epx2aV8q58/BsVOLxhWItBUBHG60GuCTk6NOhIas4VygQDPt9HYUaMt+1ZG4wGG
	PeiZyvu+dsemNp82IRIF7hkjJ1vKN+hcbzihfYWepwMH0qNHHcexe/mMZhMgcOxiYz4MemCz4BL
	huo4hX7P4JZEcGRhECRlysmb5coRHJ41SBf0k/yW9yk1aHGzKrHRmg1ZrpaVkyKKPw+OUcPcvJ3
	uATTJhIhbWgrk1h4e3IHrUdvlwtwfpfzCyK8Zi+48rOFQxm0Uw+pLtw5rXjUe83v+UEmOgrGJTH
	J5AHJ0PwiALs2GwZguh3/driqZ40lDNYy5nEc4PBSDbcuBsdeBeukNTL
X-Received: by 2002:adf:e004:0:10b0:4eb:4466:be40 with SMTP id ffacd0b85a97d-4ec1d0db526mr1846599f8f.23.1797503677455;
        Thu, 17 Dec 2026 02:34:37 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:2f01:d976:1373:7a63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14191002f8f.29.2026.12.17.02.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:34:36 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Mike Bazov <mikeba@sentinelone.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Andrea Righi <arighi@nvidia.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	bpf@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Thu, 17 Dec 2026 11:34:28 +0100
Message-ID: <20261217103431.1027392-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155318.112500-1-mikeba@sentinelone.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com> <20261215155318.112500-1-mikeba@sentinelone.com>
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

On Tue, Dec 15, 2026 at 05:53:14PM +0200, Mike Bazov wrote:
> Would you be open to supporting externally backed BPF ring buffers,
> following a similar memory ownership model to Andrea's work, rather
> than exporting pages from existing maps?
>
> The goal is to preserve the existing bpf_ringbuf_* helpers while
> allowing host userspace to consume events directly, without involving
> guest userspace in the data path.

Hi Mike,

This would cover the data path half of my RFC and I'd be glad to see it
go this way rather than through map_get_pages. I tried a few variants
before that one: an earlier version had ringbuf.c hand out the pages'
physical addresses directly, which was simpler but more intrusive.
Another used a dedicated virtio device, which in my opinion fits better
logically than vsock, but needs its own device ID and VMM support.

The RFC suggests the ringbuf protocol needs no changes for a host
consumer: the host read the records and advanced the consumer position
directly in guest memory, with the helpers unchanged.

One thing worth settling early is wakeups. irq_work and poll mean
nothing to a host consumer; in the RFC the host just polled the
producer position every 100 ms. If the host should be notified, that
probably belongs in the ownership model from the start. I kept the RFC
as simple as possible, so I went with polling instead of notifying the
host.

Happy to review and test on x86-64 once there is something to try.
Please Cc me when you post the patches.

Thanks,
Stjepan
