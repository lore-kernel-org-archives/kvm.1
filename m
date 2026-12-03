Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333772;
	b=tSB2iXru+c087fYk5bgTUHQNr2p6aq5bhrZRrnR4ACpWMZ6q88g4M1nMKYPWASlJZZ0H
	 SKWGBvwGmwfHKXL2nkTUM1iG2Ufx1YOSNt0eU6AACOWM7B9mkMn0My1dSqoMpo1DfU19R
	 wsIKkGDPUicfAujXj0Ajb/S37o0fOYe5noeDA/FkwGmhN4R37EpvOQC4jgxXmZuaaOyxz
	 m3LUvecHFVD0afegGsTGSyPvv2LLI8m3bsdKcOOcKUTuoub98i6CaZQwFTsLzJrjYdI+L
	 DA/bsAe41icWoAufbzVSdv/rPjRhIzHlLSr1gco2oDBh5ZtYRwvHnfEHo4Y9WoX5few==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jEJ5+G6e/Yf4RVpiQogJ9p7DVWODsVCxssScWWb02qc=;
	b=csLTkJRiYAW93ZN6ftp0V6bvj0E202ZTyAuXOenDmToZA8MHa8SAL/QZg9HccLX1iURD
	 aq2YvLTPn9xFtvFHZONBIgPkWknAaYtNmmhfRawBkLcIpM0iLOw4YBPVxcg3MqifDREZ0
	 mAGgJw8Rr/ojWp7gAO+TPDfS9FuOYbYAXoFUXxwVU8Rx580rN1R5xsgxJl0Mmmakd71Pw
	 +4Yv6VnfSeGiUpdSU11J4gr5XCewJuijG7cXe3sB7sWB3/iyB1C1tQXdNwZyQAaCQU7AD
	 AQxXC6bNy9a3nsb55l+TjNX0JpXv4MlwpUcEg5gOQglA55D/kiRqEGCnsCfQQCuQJXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h7wXiMxv;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E299606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 21:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E299606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h7wXiMxv
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a064f294cbso198594b3a.2
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 13:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796333772; x=1796938572; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEJ5+G6e/Yf4RVpiQogJ9p7DVWODsVCxssScWWb02qc=;
        b=h7wXiMxvk/XfZr6ILXUckfpK+SVHkhS/pmNF7UyQG6E1dd7fEKOg1a1HUPsIH6Yend
         0s1288T9uDI8W05S2os/zDnBQD/6FU8pGtsAXHT3Pk+Ixj4mEqXB0UGLnx1/+Ka6sNef
         Wy7ByTCT4CSmn2GsGYwpW/JEqoLCCLGCJXWWLquHghQtKbyEdzwnhAMmqYYqPjhQhvh2
         7GzCPIlq3WGdO0Hyky8oMyfsXIjPh1aiKTcWZAYcHUFsmIXS75R4lwdIzfNC72VFcMxf
         puRRHmO9YbKcPNnWJ6d5sTDkrtqghSPBbwUwKdQilkReMdlMjwXipk2zrTRM37o+2lIF
         BNeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796333772; x=1796938572;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEJ5+G6e/Yf4RVpiQogJ9p7DVWODsVCxssScWWb02qc=;
        b=y+k+FgmjsZF0qmCPeSu7SJacaNvbpjx3FX5Q2mQjV40UV/IHMKRblWjoTWvVLTePB8
         NnQeGlmozx630NTWiLuJ289+WKb9eE2VBacNfyA0UDgwU1sT4clB72PTYT51HsWeTjZ1
         GhRST1kZcGKWZZqSTEHQOFQ2fB6SicNMoqq7kTebRi0nII3vgwgXVyOngtXlpFvdzgyx
         /BUp28tnBX6YpXgh2UmKi9e95s8V+DIojTzdMW2qLfyhyb8Ug4k3r+Qpgxr+H+dY+Gw8
         ybB+AsdKV+rdYw5UbV9Jdse4/wgD+Gg8n+D+0HQYRSyHdHvAfZKgvEQKEUG5k4qPNyn3
         D6jw==
X-Forwarded-Encrypted: i=1; AL+hErEkKmO4T7FAh4CfE6T2M2LN/vG1iXd4HUaD1ql0Ih6NkLU5hJZkeYr3OkvA5W1ho4ioHaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MAwdXxZykcbWJ956+ig171zV4YH54xiYFMe11JzygE91nV4gj
	ZAQ6VKZE7fL1OQWSxoHB5GSEHi/c5nZER4W12SNZvSio4PF8Uee5bjpDTcWhph6d6A+I6pL4fNi
	x/ydU0g==
X-Received: from pjbmg4.prod.google.com ([2002:a17:90b:3704:b0:3b4:1351:6107])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe
 with SMTP id 98e67ed59e1d1-3b41c9006d4mr62336150a91.23.1796333771490; Thu, 03
 Dec 2026 13:36:11 -0800 (PST)
Date: Thu, 3 Dec 2026 13:36:10 -0800
In-Reply-To: <20261203212054.2957430-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203212054.2957430-1-jthoughton@google.com>
Message-ID: <axHgyvVdj1H76ShL@seanjc-mac.roam.internal>
Subject: Re: [PATCH v2 0/4] KVM: Don't let dirty ring resets pass dirty_index
From: Sean Christopherson <seanjc@google.com>
To: James Houghton <jthoughton@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+55eaa971f4924b62c9a5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 03, 2026, James Houghton wrote:
> Fix a userspace-triggerable WARN in kvm_dirty_ring_push() reported by
> syzbot[1], and tidy up the memory ordering and annotations around the
> dirty ring indices while in the area.

...

> v2:
>  - Rebase onto v7.4-rc5.
>  - Selftest: clear the bogus RESET flags after verifying that KVM doesn't
>    reset them, so that they can't race with KVM pushing to the entries
>    while the ring is being reaped[2].

Doh, I was just a hair late in giving an update.  I pushed v1 to kvm-x86/generic
this morning, with a few comment tweaks to try to clarify some of the subtle
behavior around updating the index.  Can you take a look and make it sure I got
the fixups right (and didn't break anything else in the process)?

  4be77a92049629483a5ef993d7b76f6a7e914573 KVM: selftests: Verify KVM doesn't reset unused dirty ring entries
  5510a1d5371805ee0d77876f7f8ae904b792ea33 KVM: Annotate concurrent accesses to dirty ring indices
  32299d83582a9f7df297dbc1e3dfed30e009f3cd KVM: Use smp_store_release() to mark dirty ring entries as dirtied
  1a56dadc3c69b8ba654f9b12f3397dc7d451a6f8 KVM: Don't reset dirty ring entries that KVM hasn't pushe

> v1: https://lore.kernel.org/kvm/20261117212913.3634487-1-jthoughton@google.com
