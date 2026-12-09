Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831310;
	b=4k9GWr9e23oRAtmEYE64Pj1f3BZuPVaa3fiK4LygjKwV5/BbEKKI9VuWud4HI9stpeIj
	 4iebb/0gZQLh5JSbsPbdfleYxVH+81qQguC8w6h3RZsSYW9gjHv0YE4SAmyMdj8mtSa1v
	 fEmUnGQr8MTL/X2UvZt2N7ZAkgAg56j/53u3qtfw9dnXLZJ2XTgJtQ2GC0lVlnY4Doy5v
	 GkUOzX3ePXlJzsqAdNHd+QyDXHaU+S2LZOQkpo/WxPH31gIZVyqFXI8xFv28bTiV97296
	 qWKD6KltV1rTPc9LL4YYduWNQT8k5fPogfCsVmNZ00YwVhyqrIfA7u/kShRFv8/FqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831310;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
	b=Fs04JD01JPXK54YtieTqIS+fZwfbjcoRcM4tE8ly9vmFfGzc2ddc2bPVeSagccSba1g+
	 hjQgXN2ShE+v0AMFJm0SRN/HA6C6XM2pPFyjrpzbgibdvhSZL3v2nGKYouvaH3/qXDmlV
	 kXbpBMl2AXPle4J5ccoCTnjwNkq3retCRqbiCYvsCjT6TRLE1e8ETyfjxmapNN1a5CUnC
	 u6v9M+A4wfXus7WhGYCfd5ba03gMSz0SDn5HjZGVUqGuGwDBR+ngApY6Bvt089mTE9byt
	 6wpfb+zBrhBwAuEK/NtcAfQgY30bE93Kw7Gj0+Attrnb4RB+Mt0QNATswddoHzEzaGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G06oVhkn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FU7liZlb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D958B606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D958B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G06oVhkn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FU7liZlb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
	b=G06oVhkn+QW94zCxKjvTLVud8cobFMmYNmTGjpSGTziSVfqeIlDT3nkXnst5+e+BIIaimp
	VklTKJ3w1DIVVxrA4Og9dL8KWxpqR2AkpJQQh3DfLGBDplqHTdgfESSA9hsWJoCbPmeoCi
	UmsEUN1XHs4vHfmS+oGFGWtZJ8woIp0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-694-PfraJk68OdmiDqUcR8aOww-1; Wed, 9 Dec 2026 15:48:27 +0000
X-MC-Unique: PfraJk68OdmiDqUcR8aOww-1
X-Mimecast-MFC-AGG-ID: PfraJk68OdmiDqUcR8aOww_1796831306
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-49090fde23aso868313f8f.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796831306; x=1797436106; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
        b=FU7liZlbqwFCGaseDHcUwAK9WbZmSK7CL6EUTNVaf+1voJKT/IEagQStU830ouUNLD
         g1BoYX0/wQN8UQqg2xeZSdK7KhScidX5E6dNIfcIAcTQLuJkxF7rJqbeBc5oKj/P/V4U
         v1W1W5iR2+lyyqwqsmih72IC9A71FRknEwOO8wAbQLBBXTa9XQKdJ7p8TNSMthtCFPAY
         02RsTbRERwC4KsepaWnVSuIbY6e7tH5us3+U3/yxWeRkU2rg88IiZlNCtUSkeIT4DQux
         sTy3yeXeyv4TjAZZMjAOJTjwNPmjpuLYuuxnaN0ZJDydSuH9XltnSdKNU6CjRO/Y9e1P
         xiFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831306; x=1797436106;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YqdLJPwb5DD2QZtfWPZi9MrX98aTOOwbkRBPZkjSx/U=;
        b=j7+AH49rKy50v8ChDAhWwfJwnlEjqmxPr1uTciMea0jYoJURdCzaL27akM0vubk1Y1
         DhNFCv3bK/Z5qn5wBX+CXv/i7lNq7QmFR1kf6x60atTKfXiThECMdWfx4Vc2tode3bKM
         kpu5A+tmn1PVGQT4shEFPnTShc3Z91A4Vd142I7VdUpEUf701V/wr4PtlCubPFMkcFvN
         WBkPR2TWcFJjOIPiHn25h0mf655ZnDubqOhN8I0O50fBSU+vW/J7SF8NwO3mcY8HA+Xw
         CsGG6bJy7Vks4lYZ/PELNxy5Wk+DgbN11BhA7xpq8PEtCHDG3lpcEnOYENlQDL5Ut+RD
         TBPA==
X-Forwarded-Encrypted: i=1; AL+hErFpnGuMBINzJYkgUGUP4aqcIu4biyY9OP+O+x6y3EDlVuR9V+ZI2aa9axEec2w6Sb+IfSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH899lmbizkvSiAfMDQrzyfG0YmN7FGCcYYJilWnTEZrNI0+h6y
	pNFcwqSfBD/JRc0iQem22b9GrML+1IQ79NJNGC1PWhZf5XX95FgHqtrh8LwAq954A6X5Hxv2J5B
	CsGa7Blv2I8vnpGV5ARL9sLPJ2EY/XeQ1x91GTOVHi4YmR/pypY0caQ==
X-Gm-Gg: AZFdTZfd8p22GAARx1MvyZU3xKMSEjGkf1L3XSjND3zTKqbiHaBpXne2qw+ZRH1yF4J
	1WRZIHeszj+BpvK2aECdpFqfGQOzgw8JKY2ZWzMXk56r3cEhUL5rmVQIG7IeknKMBEPYgLQgE3+
	lGM+sTh9pkaVxQV8ygc3f9QUF8p5Li9HUTS2yxebX3S+9S7ZswrxVSV5wLEj1qR5aqPGLw7hiid
	5iC5/a5PF++96YvrB2P4sgpQYhWdY18hW5viHKk2QK3T3tJHn2BPbqGvQwxB7tO54wK8dPywL12
	Urzwq8xDVdelxHS28+04H64ZbRuykog25NrxNniRJLJikK74vvf8tYS1IKUMRH9ic5XAflv6YRK
	7q65j3YTnsoCca3Bq2vXa2XgMo7ErCZaOyLk7Fb8hunvMlNe5dzupxMngSzLScyRtXU0o0WNlpJ
	ADScl4vscW5kejn9g=
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr5700331f8f.15.1796831305730;
        Wed, 09 Dec 2026 07:48:25 -0800 (PST)
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr5700290f8f.15.1796831305295;
        Wed, 09 Dec 2026 07:48:25 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb (g3.ign.cz. [91.219.240.17])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm6607386f8f.35.2026.12.09.07.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:48:24 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave
 Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Sean Christopherson <seanjc@google.com>, x86@kernel.org,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted()
 failure
In-Reply-To: <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com>
 <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
 <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
Date: Wed, 09 Dec 2026 16:48:23 +0100
Message-ID: <kup5wx21mm0.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yuhan Ren <kh05ifr4nd98@gmail.com> writes:

> From: Yuhan Ren <kh05ifr4nd98@gmail.com>
>
> On Wed, Dec 09, 2026 at 01:09:29PM +0100, Vitaly Kuznetsov wrote:
>> Another idea here is to do the same thing alloc_dma_pages() does: try
>> encrypting pages back and then only leak them if encryption
>> fails. (Maybe we can have an API which does this combo?)
>
> Thanks for the review. I did confirm this live on v7.4-rc6 in a TDX 1.5
> guest (possible_cpus=65, failing the kvmclock MapGPA with EINVAL):
> unpatched hands the still-shared page back to buddy where SLAB picks it
> up, and the patch keeps it out of circulation.
>
> I tried the alloc_dma_pages() retry-encrypt idea on the same TDX boot
> too -- set_memory_encrypted() does flip the PTE back, though tdx.c's
> nr_shared ends up off by one (32767 vs 32768 shared PTEs) because
> tdx_enc_status_change_finish() skips the add on decrypt failure but
> still subtracts on re-encrypt. 

This makes me wonder if the failure path in alloc_dma_pages() was
actually tested on TDX.

> A shared helper would want that sorted
> out first, so keeping the one-shot __init kvmclock path as a plain leak
> seems cleaner, at least for now.

Sure, I don't see why we shouldn't commit this right now and think about
a common way to handle decryption errors later.

-- 
Vitaly
