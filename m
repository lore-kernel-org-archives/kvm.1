Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681583;
	b=nzXdUaJkCNJ7NYCP7SvaXb5XYihWTu6SAlwoxzypTN7WzceFx6BGK+PV31tcYLJgaLKF
	 1QeFinPZaGcTN0AxyLT9dArVSjgbc1gm//Jpd1nKcIBXrLY/pISBqT1UYvB1ENT9X4yx0
	 waPt6OwcACeXlCMhfmJequ7bow6hhKZpgflyWm0N4tLKJZ1ZKbqfsy46PR5lSOSGKkpQ6
	 CLyRlutzf+CsezcOTu081sFZJBicT446adlYhBLdpLq22ooG6wLRUMQKUODmg1hlyMmhL
	 CscveKS9lwxtPOcw292Iy0twDd5vVEkEkQUWAg2fb6pdppCj1e6wBfymHGYhE5w6PiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eggxwq+8GJgGPKeSUw/NBUkihqinxxczwTqzqDPLye4=;
	b=njTzafy2vOUQQCgoCVrciK8qKJL8tYScrNrNKe4jpgWn/aqsAPeuOCzRz99Vw/JEEIcZ
	 wYwnhd60RPACYUmL1NtD/jKsCATuabXdmXp6NYXldDSyPDpwCEpk8ptjilMCEGmjdFBQ5
	 u/fErklh5aNckb+umQyMFvY8XOT/I5J4ma1MSL6udkhO/yIdQ5boz5U1E0TUUK2i9SjPx
	 PYXrQr5SIST3maiigcLJjpIF83zy8FjBVNeQOGICk/N14Yn8W8s5W3SpIIPB0wepx+GU9
	 L+Kzzl89zBZSZOSN836PEAxRrxcDFUmZOAyVu1YAawFi7Ow8FWADp0RaAFRrGTefJ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fts3yIEh;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6744606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6744606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fts3yIEh
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd65070d3feso151379a12.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681582; x=1797286382; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eggxwq+8GJgGPKeSUw/NBUkihqinxxczwTqzqDPLye4=;
        b=Fts3yIEhznrApT2pyOTLb8v4k98ph2YbBshxCZOAd1FK038qoe7nckwsRgeJC4WI/v
         jHQMsqfE64iNprNimo4gNi2j17jKI8TYO3rPIJOcQkYOKr6Fd+zAvs5keNQn+RF9vwyZ
         g6yCVOUxZHLFrUzycFQef6qZrChP0dgqYxWby7HIY5BQI1O4Oq7Zm2QeJBBNZcJHHS9t
         Al1ql9z3P0f0mCCWjmYRU8VJIcdRQoFzj7lEtGmCkkWTeNckmDVZrWYapBRERqvySV6N
         fdvSd9AAqVh0wKgF6YVIMU5NfmB0TwHe2920NRZE49UF/jqTEMCGQCyTsHWelQpcY2it
         mPxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681582; x=1797286382;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eggxwq+8GJgGPKeSUw/NBUkihqinxxczwTqzqDPLye4=;
        b=LkAwys8nmJcNgtPgm1/fovIh1c0hVFkxntQp/spdwYGmqb174amxGLhYAPiLpPWOzQ
         mAkwMB0/484PjcBpBNoaohftIoPzA5JlAZJvtxh16ncQdUzRvxj7h5w6tx7r86ZsYul9
         HDkmxfrGML+c93KDFe5OhBokuA21fe60GJoDx9HwuZc6dNOY/BPmj/5clA9a9zZ8BC0V
         Wv+XaDCeyDoqVJpf++AY5QOlmiaG16nrXNyIz/0PZmrzksYbpCE5GkTcYmbGGCSEOxMC
         NGl9K6Rk/2wcdIq57s65mhGWTapvfFcYjXtU7zbX5ilE27kWU142HXN6mxZ/0D0tlVVX
         HfHA==
X-Forwarded-Encrypted: i=1; AL+hErH0bpZzb/ZLuuuYXuIfToHBmd6RBbCUmO1KHVr/iHUXjai9MxmWTIpUd5Z9Fc4Fv8pHmvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81Nq5wVDv7C4kDbjC8Rvhf4lDC5YMYN0mns59xlwEYqzr+rLe+
	XjnhkjTgB+hSRRv75S7M9EWt5xc9y9sYTUPAtdcPe2jcMuGPqZ+lLHOcla3JC0ENmQIXI8cLiwX
	NViGJgg==
X-Received: from pgmb2-n1.prod.google.com ([2002:a05:6a02:6ac2:10b0:ce1:5095:5532])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:3d19:b0:3e2:81f5:a864
 with SMTP id adf61e73a8af0-41ac6059864mr563454637.41.1796681582029; Mon, 07
 Dec 2026 14:13:02 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:05 -0800
In-Reply-To: <20261204115520.59518-1-kq5y@proton.me>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204115520.59518-1-kq5y@proton.me>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668082636.56923.91297193269154869.b4-ty@b4>
Subject: Re: [PATCH v2] KVM: Account dirty ring backing pages to the active memcg
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Shu Takahashi (Velcore Consulting Inc.)" <kq5y@proton.me>
Cc: James Houghton <jthoughton@google.com>, kvm@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, 04 Dec 2026 11:55:25 +0000, Shu Takahashi (Velcore Consulting Inc.) wrote:
> KVM allocates each vCPU dirty ring with vzalloc(), which uses
> GFP_KERNEL without __GFP_ACCOUNT.  Unlike other long-lived KVM
> resources, the ring backing pages are therefore not charged to the
> active memory cgroup.
> 
> Use __vmalloc() with GFP_KERNEL_ACCOUNT and retain __GFP_ZERO to
> preserve the ring initialization semantics.  This keeps the vmalloc
> address required by kvm_dirty_ring_get_page() while accounting the
> backing pages to the active memory cgroup.
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/1] KVM: Account dirty ring backing pages to the active memcg
      https://github.com/kvm-x86/linux/commit/aa41f3c4ccdb

--
https://github.com/kvm-x86/linux/tree/next
