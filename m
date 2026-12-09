Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826635;
	b=lKCsRhNCbWloOWfD8QvZmcSLXjLNXPddG/6H+imfGfr0y1xkoka7EUCRA83jzsX40Rgv
	 H1inciYWnE3/iy6PxOnkq8tDP1r937Rf97fnNPFXhMWT9Rkw2rs4vfrEX5GHNVjsiZiXk
	 r77Q+qJwzZE5duGa38KyzaQbepEWITQwGq1zAYgBuxmxsvDcHLRcQ8/ptqFC9JXGn34Yx
	 jYX3LFt0GbMYaCZrl/HhDiSB87Cyo3tEzWILdswPGv/HYgFupNy9vmHO8Hi3IaxW09UWq
	 dawY1hgpWF9PTGaJwAvyXDdPRt7o8k3F884vSBmsghFdCMR+M176jrAYoyoDrYHDnTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
	b=aTmEPqiUnVV+CrnLznu4mwQ1FoajmbcdH8d/x/U7U7Tsfbzh2p2YAQw4PsRvGkcM7YMX
	 TmYqOys9qKALcQimKm43hve4BL1S58g5H7PdDYyEf8hPlPJTAMdibOLNP8bGuzP7XL1Y8
	 ywYGxhhW1ys4mI2eRrBKuhn9rbfh2vY3/qDEM/gFFRtVaOOFwYdItwzQCfDMS66TkGdxw
	 kA+PCvZZskKV5RJk7s6n4YYfN2ZQTvW5AJOiQ2RIdx73F+cM86VqvvUXQiyeaBzbYay1+
	 jyipjkTD+rRri3AR99xqAYtwLYPuOP+3I3/2oyh+N2TAGgGAX4j43Vsdvbnl0cW38IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qosMd9pM;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70832606A334
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70832606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qosMd9pM
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389b2887035so1110841eec.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826634; x=1797431434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
        b=qosMd9pMxQ4lmhsLtCiAbtcugpJsIVqt4bxzDbDblNUq/bDhq2b5rCUVW8qB3hy4g8
         DxGntagtWs1F4pKvr4p8inOwMUBA2FhyA2kR5JBcE0lGHGMxw/Lc3O7OOQIyq4lyu83O
         outs5baQFr/UjVR9DQ7c44sIUXjfTJCffyw+Ror+wDcEGbLMx/xhzOSAMONvRCDt/5QC
         909De2YdKGmfaDoyHgM9qsUyuBsXpMPvKFt7rHF3aEyddH/y3ozSD+mvRSqZq/zU0ibt
         n7mX0MMy7ddHQJUhHDDUiXggchuBBbMTyjHsTGwUf7joKWuexVZdr0bJUaxMdolJCeRt
         e2uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826634; x=1797431434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FA4u8t0ksrRm78SY34Y63bc9Rk9IGR8gYYm16wfGNqw=;
        b=eAcquElB79Kb//SQ+9kGKcXrfhnUK59TpEaRV3czDx+mVZ1Ap4JDRtdTt3zdpn7WTe
         QDz45yVrVAkgTXC0PaNO+Jj9RusdcklhAyEB/1v3GuQSABWUcGQUQLhLs2Av9mRvl9Oc
         jANFBO2OdlaglL5pjz5LbE3yVseB1EvGzpeZeth9VOkUqRK8AO16R/HbBljLLhd8RPGH
         ZYPlDiGU1mvYD2BiZFSlE7e+AJVpoZYz+4yVzLcuwo2KBigMCKhBoqspszer8bGZCZU2
         NA0MoR7kf60zicZaUVaSgp6vJv6q3Nt2QOM2gf59gGsjpAo84m5GA/pc5wekXBHN+QYp
         XwUA==
X-Forwarded-Encrypted: i=1; AL+hErG5HDtv2WGUP91fUvxPCkF+6qccQ+KwvI5TeEedyh3Tawj546HU6EuAZldJTljBuuJ8s7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uED+rNGaP2ipjxf3mdtPA67D6eiqI/tbDmCy4bJRtVm7LJSP7Jt
	gglNxlPVUphsh7zf5A+y8nLFAPW6ik0AMUFJh1Qu9BeFb1Qv9AsjZo1m
X-Gm-Gg: AZFdTZdExGRR34S8hYzFqmNsqaPM7Gmh5a1lxif+vT5Zr0d8QY11FvQeSsH8+gcTIiU
	zm8042T1Co/A4zjHoT8v8vbX9ElN8Iedn2q1ZaWOGSL/xVe+URNoBiDzAIXkZ6dmvVXYG/9+hl6
	ngC2odKIB6lV8B3PBISIqiCZ68oObMEg7wzzG1dmGL6UdAF7zuQ7YIcjlmGZr8KT8e1jlFVbWgX
	sL+dV4tsTGu+I2wOyPsGG9J5TOM+rJVWmsM65+MBc7LK+HSdX9TEEorfHYg7W9ZuIWOi6wdFvLe
	OFMs4Z6Ohr/1IpNvRTvPCjUiiphNY0voMc1MOKsJfka3wb1afi7TEoOlpFE7zJEJGaSzIbQAUxt
	B5OulbtPpWBzagT6J91wyaU3uwuFsYfzcnYFyzYvyK7kJRXtRTcguEY99oDMFpKI2iw6xYipL1r
	5gxzqHrzZiGff2YBOLfjX/pWqcYzuCTjYLCcIDKFf/ZYs82EaKk1+//PqjfuNo6OCcB0pT1bf1d
	cdxFsxCYwAQHEEJSsPKtBmJKu/XtvIcm8N/PzpQw+PXMJq9hZyulXmwqwX5lMzu4X0jB06LYoO3
	UVVUrZAqtdbhFQx5nyUUquB2W58LkBMOMLZ3yHv9cUjGZ1U+/NQ=
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389bc42d827mr3168409eec.2.1796826633582;
        Wed, 09 Dec 2026 06:30:33 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm8410160eec.20.2026.12.09.06.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:30:33 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
X-Google-Original-From: Yuhan Ren <Kh05ifr4nD98@gmail.com>
To: Vitaly Kuznetsov <vkuznets@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/kvmclock: Leak pages on set_memory_decrypted() failure
Date: Wed,  9 Dec 2026 09:30:28 -0500
Message-ID: <20261209143028.98307-1-Kh05ifr4nD98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
References: <20261208162436.76514-1-kh05ifr4nd98@gmail.com> <kup8q1y1wqu.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yuhan Ren <kh05ifr4nd98@gmail.com>

On Wed, Dec 09, 2026 at 01:09:29PM +0100, Vitaly Kuznetsov wrote:
> Another idea here is to do the same thing alloc_dma_pages() does: try
> encrypting pages back and then only leak them if encryption
> fails. (Maybe we can have an API which does this combo?)

Thanks for the review. I did confirm this live on v7.4-rc6 in a TDX 1.5
guest (possible_cpus=65, failing the kvmclock MapGPA with EINVAL):
unpatched hands the still-shared page back to buddy where SLAB picks it
up, and the patch keeps it out of circulation.

I tried the alloc_dma_pages() retry-encrypt idea on the same TDX boot
too -- set_memory_encrypted() does flip the PTE back, though tdx.c's
nr_shared ends up off by one (32767 vs 32768 shared PTEs) because
tdx_enc_status_change_finish() skips the add on decrypt failure but
still subtracts on re-encrypt. A shared helper would want that sorted
out first, so keeping the one-shot __init kvmclock path as a plain leak
seems cleaner, at least for now.

Regards,
Yuhan
