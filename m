Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665963;
	b=tZHFahuwvLxKC4nneT5ROxXCejGBWbrHinDxFf5TJT0Vi0Hta3NvrE65sT/BEqpn5kK5
	 HBkfVjZkmyPCizwcEpzmm3sDOKWny36OUwvY6HNIDNIImK+DgU0/DSBxe8QkrrzOpgaaf
	 RjP4LuMLV4iXHugi5qiEbErHy6glgwL8LKGh7pA3BfTBoW7KKg4l4hq5+nZ+1eb0w9IPm
	 YxB4PUkirJYYKVLzesbeuS4KbAs4RKVZxPthsjbsCqIFoOjArZwGWkNQVD52qjv2PPsDX
	 rPbTH3JyTWxaEMIdN6ayGmw7WTc8uKtqsAHYSKtBhUyijTOQWzakMxnEYfc1IMrjndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665963;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=sDAzb8EBzR3GtX3f4BmzPRn6OCd+CJErd5/oemWJjOMB0Wf2vj8Nn3wMDIVUM8b380pB
	 1/vpC0vzwHxYTUHtpfchxoyzWYU175wLU4Mhl+HVfMximTDl8DE33SofjlT7BMZ2JDQYp
	 tEBnd9QeF1i+euOn9F3urTu7Fiewc0Knk/HJYH08uPiFHX/OYGiS2wCoPWL0axy2sV+iS
	 0soDawHWn9XZ6FPbSjrQpmwr1NZjLrMisSkjJMJqnhOLf3sc8yvt6p9Ep8WE/qPYTj646
	 GCmxXocUEWxQyZH6lACg25ee2dAl9v1D/88aK+W5Lw4JAtEbUS3Z+v39fK2FjpFw0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MvFrTLPJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1229F606A684
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 21:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1229F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MvFrTLPJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dZ5QmMI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798665962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=MvFrTLPJtAu6JfMacDWM1DwALLbXYg+OyXG3yUHpesdHXHVS8vgD7DUgLsnV0ek6FzMOf5
	WEtus4/GeYDvAs4TeMHMh6Na2A2ENQgZu6KROISwgOnSs/5cQXvNhOgvLxt1REttcx6kxy
	RDyxevIo2cBTlc7jKJStwrdUeJQAczk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-365-TC6iBUnBML6ZFJDlpxF5rw-1; Wed, 30 Dec 2026 21:26:00 +0000
X-MC-Unique: TC6iBUnBML6ZFJDlpxF5rw-1
X-Mimecast-MFC-AGG-ID: TC6iBUnBML6ZFJDlpxF5rw_1798665959
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f151e224d4so3098804f8f.1
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 13:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798665959; x=1799270759; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=dZ5QmMI0B64BRLjwGXQHxExkpM/RXSaoVVketJ21OdKVcRRl+ifioeBlDqGj26NeMw
         UGxsEWXUxj0VhnXWIM7MTSaFIQRBuzuTKGZLU4Zy4VvWzlHlkr+RmIKqBSZpAAIQfAD8
         0VQwI1MEHYboB3TEpyyVd7ustooiio+L5QdhWfOc/UkLE7RGvxOwu6dNpLKq8eGvSUrr
         fiCsqf9kIsCpfOSzmtKAJwDIrh5e5VHiEhsnZkJCor7rV1irb4XhYL5uyS9xwnEWRjlq
         C34+Y2KVoGJPYn1wZp/e8G/NCHQADdHaShFAbql5y1TXK5P2YS7hTUyKw29pbnPHYDj9
         SleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665959; x=1799270759;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=HFGn9MuCqgbjasnir6tt9WIKXCsBsxGHM0oHmiCbdA/ro3crlHRM4ZiC0mR8zAuRnq
         t0Rg+M+nwtrbkbWM+kuUljMik2P/lzaBeNQHKieuYe65x9nucQVWoePuC+U3WIz075Lo
         2uVHGimQWq6sMjwGSOO1YgIMUPvYCS5whqhSQ2z1RJXBH2a6hAH9yNs5iPGLqL3CNtjP
         YH0QAnyl5Z2ZkaOG+E9hiCKF0fHnOEzoKc2MGwTxdRm+qSNkS5RrFl23cPYntWL4Kv/O
         SMhVAGlHqEczJZ8d3k3X3r3Cm5ewW2T4CLRFZRXhdNOE6BBgXHpN/iABLSchEIHntjh2
         4N/w==
X-Gm-Message-State: AB4q+uEmFWHidYZkYmVS/u7uU0+zfCVaBagtPfpYQH7nZLCQN0BkxLod
	GAeMKDv1zmKKRz7BIAX7rOb5Eawr4SRAedl1GDi8PMTXKkdlNKJ8uco72imejyLH8GGqCnHOHJq
	PXb+xG4stgZ1jpwcag2Ow8pmm6R/DONP12GWB3aioVRyNUeYj5NP6cw==
X-Gm-Gg: AZFdTZctg5YT2SDaSmUELKKtgS3ysx6RoH3djgu1KtdpzDQhAsygO3zccKpUtxcBk1z
	ngrVqQoUDfswb+tGgdJIi55QW415q8kkk3ZNVyBqNGJQUTbjxkSiQtwjJBcgvR+3EDXX7ixUmpl
	ojcvz4O47tyvdN037K9ZkqlAK/IOyUyXReTsYnlzCwJwyMgwnNJkXsRlSxQ4WegXIhjHH5XO1cJ
	3EUWGTna9dYgpkArr9xBoo6BAa5vgnBXwFXD2tMAk3LfScrj+Cl4WPEEo3iDEsXTmZW9JLhiNtc
	4SuC/5UXaT0p57s+rJ8MzlBtkiEry0mN/MBhyVdUB0k0hl9nLJ+4tg8hgo5nPY+h0hCKLG8lLlM
	0cHP4u0SkXb97ep50orSKI34EUAl8ZcChtY3hb01CIaiPwvyvdege
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169884f8f.11.1798665958602;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169863f8f.11.1798665958083;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7425067f8f.57.2026.12.30.13.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:25:56 -0800 (PST)
Date: Wed, 30 Dec 2026 16:25:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230162519-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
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
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks, let me check what happened here.
