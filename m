Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681587;
	b=cuZeyH2f9dcVuUSVzVL/QNX9sP/Zq4ZLxDeo45ym7aV7EfTJ0vdXtk74UkKUvtqM7XTs
	 N1Ew26/aToPwHtXQWTlsn0xuiQxbN95nJ0sZ/lKh7f0RSwS2jZkv3/usIFpbW0XavETBI
	 0d3IQdvWKIvQv7NxDJCBFEdL7jfKozI4lymDz/F1nk4+UQYs17t49iB/vDZ1DqCh5wFyW
	 68bSDvHQWa3wXD+GbOuj1oAxfO9swW0IAUn4XLLky6mkl/t3TQCI7fnzXXKenRbQAyUiF
	 wPrw0033EZfstjAa7kh5g+qM/ZJSH1z1d5nU2SVyagMjrCVaWUbIi/nAhKheUU9tSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
	b=DQaB3VfjloPQjYHAoRsrbj06ltHifi0ZZkuOOcdCmKdE45P/lSs+PboY84D+2PtMMj5u
	 Blp1jhpOtD4at6SS9ZuHx92RtpotAsMNfGb0iC+KxdG4xOC7l+QeRAkblfyxYYat/TA2T
	 C04F2BqQwGOaV+hFROZB6Q+/Nu7GG8DY+9XWoyn6SYgRZK5GxgbTGgbRF9JQWraH3R7HE
	 WGqphocxQkdtxMGyuDFPNnVzh2gqHvICNSEdR7Dhxz/zvZfyZ2JqacMQ4pS6+z8IRiLyP
	 2k+vCisN6xwdncSL/ubhFkn9Dz+vGv9eTNmHGJbBwkYcuLnDkUTiy6fr9//XuNYPiOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7tve3Yu;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471F5606A68F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471F5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J7tve3Yu
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f14314e32eso964635ad.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681587; x=1797286387; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=J7tve3YuW1B60rGzsx423iYBeU/KlnPbnIaXTOhW6s9TUTZ88NglgX+6n+gt1NTsSI
         d/k9yppoapWzcByAm2+9jp94pdlBsLFUXigk4kAWTyGgYjaDc77XY/leRbEFdMdv73Ns
         lvQ5zGeWj17G5Fe5ETAUazmvT50P5dit0YJBLgr+ATT2YMCH/dt0q2EoIG2laJJ6G1Z8
         hIS1X78pLEhzT/ixC/ESeetRRRYTiVCglDQhcHEYlvN9InKG4Hd0ZIpjvU1cmjE4apOC
         9qinP4oCWLsQJ4E3Km8nRgW9K/5aukIyWh+bCM/LypdjOMg3yqQ4PehIaWYB0er6PTPh
         bgGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681587; x=1797286387;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=PVK5Luj5nmvyxVF6s1u4qBLklmLjuvGeTUbykk505+dxYo2ldb9fezn9H9j5ruH9cp
         vS9V6bludGLanMZAeeGKQM4bnmGeTIrvcbjS/LlZN8UqQtRy4aXWFmJ6JdjNcfzLvRQI
         jdT3U7G1pPda3H0nNXvNkl8pkxTCiRpR1jS3VDDeAjvtCiJJjDIXqdSLrskmcMGmTdSf
         zw2LGDXd5DmYNlyYjQJhkUy1R+vktEYhfcqq32g5eOqvYwRpFTs2vhPxGxPWQ3soUmOr
         WpwiFUw+3p7vY6dGmRg37Mp08Abp4qmzMpuRkFBnLB+84yJnD8TLIpjA0IONmjFoRomT
         Y6Ng==
X-Gm-Message-State: AB4q+uFV9Fjf48bKqS07/D9k6Uu8oQVh4YyLJgJthmv2Y/hDSfLIrfjL
	J093+UadSp6iUpxgNYBR8a8DpeubDAgpcwIOsXg27xVYMr0NuydFhHLhVCWzczYd4U9f5pk9Rzy
	njejiWQ==
X-Received: from plfn18.prod.google.com ([2002:a17:902:e552:b0:2f0:6ed0:f7e3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a2d:b0:2e8:1929:c8e4
 with SMTP id d9443c01a7336-2f1ba24f434mr107686005ad.60.1796681586474; Mon, 07
 Dec 2026 14:13:06 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:07 -0800
In-Reply-To: <20261117011513.39419-1-seanjc@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117011513.39419-1-seanjc@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668123094.58987.922518853086439624.b4-ty@b4>
Subject: Re: [PATCH v4 0/2] KVM: Skip mmu_notifier invalidations for gmem-only slots
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sashiko Bot <sashiko-bot@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Naveen N Rao <naveen@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>
Content-Type: text/plain; charset="utf-8"

On Mon, 16 Nov 2026 17:15:11 -0800, Sean Christopherson wrote:
> Fix a lurking bug where KVM incorrectly prefetches SPTEs for gmem-only memslots
> using fast GUP, i.e. VMAs, and then skip mmu_notifier invalidations for
> gmem-only memslots (because as the name suggests, KVM MMUs are supposed to
> only get PFNs for gmem-only memslots straight from guest_memfd).
> 
> v4:
>  - Tack on a patch to disallow prefetching gmem-only memslots using a VMA.
>    [Sashiko, Lorenzo]
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/2] KVM: Disallow prefetching PFNs (for SPTEs) via VMAs for gmem-only memslots
      https://github.com/kvm-x86/linux/commit/0ef259b7e9eb
[2/2] KVM: Skip gfn-based MMU notifier invalidations for guest_memfd-only memslots
      https://github.com/kvm-x86/linux/commit/4ba92b68ed11

--
https://github.com/kvm-x86/linux/tree/next
