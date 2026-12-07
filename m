Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654431;
	b=kWtqUp/y/5rYuFeQadKOIAlITh5gasaxuAzUniUuJ7GUTlAdaUV8FING2RzlBmIeFVC7
	 LNdqgKaUTya5oK8v4LwHtl2cA0l7xctyXeIKI9pe+w5cNC50fezQWwoSZSdeANXd/ZCEn
	 qf69AEOwnckiktumM25LUdCu5x8/tin/tYbLVcYu/i1JO2b/Vo8oD0lhiWpH9QiVuramN
	 LDFuM/UkLRpPoWS8IxvqAgA6AaGcmECp4cjRUh0tss1zrw3fdUi5DWvRZAT4jojfg6C6W
	 iimgAfmPBZ4Hz65Vxp0jHsLMNuO7d1HebRt46K6cHI/59QqUIzJUcsUT7dd8/Z+oRxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KUG8lYC5Q2VbuSG/dd/X8Dx63S36/lmABIzxV2Wrr/Y=;
	b=xyGDfNsoL/XRWDDT1kFjBeM60chWPP/FUJgYa9MMRGlfwQieO9LXEl9PUR5MpNtGEAQu
	 X63bvN2W9mQyNezMuYTZmiomVtz2P6KdrOwA29nqx7LtZR6TCEhNfQoaqth8N3qUrsiQd
	 9cDK/5aEmqyVxcZ5ZNNTaDdZZzLrfj5EfYv5gJ+TUlLbVr7vxBCO8adzYTjZXSNTLPjMa
	 fUbQhNq+DCZW6qvYu/d6LnrFnOsKUICUVeJAMPQhOxNrc97Qf9CtOQx5p+ehwI3DthxYz
	 633lJ4x6uB6fYZ5dIOFrsgePetxCToeRoDUHiLvdLLa/7hsDXFPf2/EHIy63MO4+sUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cXuBsN6a;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01EB606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cXuBsN6a
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso1992285a91.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 06:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654430; x=1797259230; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KUG8lYC5Q2VbuSG/dd/X8Dx63S36/lmABIzxV2Wrr/Y=;
        b=cXuBsN6avnmD/BfarxK1FrgrxZF9eMSjnqq7EbZD0Hbw6Qkejytyiwn+ruhP9VLghO
         vlM21v9IF0o3dqSzsaQ2wQqtHGCqJ78OpgGCND6h4RLUUe0GM+EtEs0Afu0qj7Nx6pMR
         IpqhvU6/rrHYomImjuIyrKr3WM28PpzwByN4h8N4aaIWk1S+ALaIceqTYXBClEds4cAB
         6QHMCNkbpx6hWBq9inyZN8tAgE53iWmoG6FM6HoYxhIEkXIGCK2XGeCkx0prwAfh0qXB
         60MpU3UaV4iVWKbgKOavBax60mr7akASA44547tI6rReurK6Z5dhk01hxOEUtwPX+o2G
         YHWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654430; x=1797259230;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUG8lYC5Q2VbuSG/dd/X8Dx63S36/lmABIzxV2Wrr/Y=;
        b=OB2v60LTCjjeIONzMxu/WB2hTKukdwEFiGRpvmsWAwfaTC7wGzeD3SsGC/u2cD1GOs
         BX55sQTq7Ys9GSB84ahIJg7uT5hu8CXYn8dSvzySw9WKoIdJIyEJvDOx0UIdizg1bfhG
         8NTzkdt7yrZLL5teRJEJLRW6khj53OHXLsTTV9bRnbv3KCzN97c0GG1MJDhZ6wZ3z/mN
         Qo+Zfi2PWfCPloc5pkIfltrq908kHrSMuN/VbZI1Aojw8VbDxINuy2fz04XugLgf3xUW
         mlT4rTP2rWdQJxQYy8aXnK43r7p42kEmfM6CZnwKHClR3Z9HYxVbIxu4xmrO4feoQAjk
         Vj3w==
X-Forwarded-Encrypted: i=1; AL+hErFW/P5bM58TUlhlb/TbzUw5/I45K8TUddaA7NBTMvvAYrXrl7oG2rRwXWwoPt9NdPl05vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Q5O2JzfYFxWUx+tF2+SpGbIXO0nKsh1ta5TdCLiJ/N1mZpGZ
	HaHXjYdbr58Ve0Pml11+iwymHO13goRNr5uTVosGVW4s32pT17eeMRhkjl46JlA9xF9P1P8xf2L
	WTiSbsw==
X-Received: from pjqq8.prod.google.com ([2002:a17:90b:5848:b0:3b8:3a6a:1279])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4d0d:b0:3a8:337d:228a
 with SMTP id 98e67ed59e1d1-3b5e05491d0mr6177241a91.6.1796654429788; Mon, 07
 Dec 2026 06:40:29 -0800 (PST)
Date: Mon, 7 Dec 2026 06:40:28 -0800
In-Reply-To: <6b16a6f5.fe9f304b.d2479.0198.GAE@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <6b16a6f5.fe9f304b.d2479.0198.GAE@google.com>
Message-ID: <axbFXGqZ-88zqusH@seanjc-mac.roam.internal>
Subject: Re: [syzbot] [kvm?] [kvm-x86?] WARNING in do_syscall_64 (2)
From: Sean Christopherson <seanjc@google.com>
To: syzbot <syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com>
Cc: bp@alien8.de, dave.hansen@linux.intel.com, dwmw@amazon.co.uk, 
	hpa@zytor.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luto@kernel.org, mingo@redhat.com, pbonzini@redhat.com, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    9437ee8b6cf6 Merge tag 'net-7.4-rc5' of git://git.kernel.o..
> git tree:       upstream
> console+strace: https://syzkaller.appspot.com/x/log.txt?x=16ffeb4d580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=a8bb47198c4ead1
> dashboard link: https://syzkaller.appspot.com/bug?extid=9163f51a35c2f0823135
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1285dbbe580000
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=137ae2bd580000
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/7b24e324ca74/disk-9437ee8b.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/3f8bb1e2fb2c/vmlinux-9437ee8b.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/88c2abc84445/bzImage-9437ee8b.xz
> 
> The issue was bisected by AI to:
> 
> commit bbe17c625d6843e9cdf14d81fbece1b0f0c3fb2f
> Author: David Woodhouse <dwmw@amazon.co.uk>
> Date:   Wed Jan 11 18:06:49 2023 +0000
> 
>     KVM: x86/xen: Fix potential deadlock in kvm_xen_update_runstate_guest()
> 
> reasoning:      https://syzkaller.appspot.com/ai_job?id=3ddc3aaa-2303-45a1-9faf-ca70dfe8b870
> 
> AI-generated root cause summary:
> In arch/x86/kvm/xen.c, kvm_xen_update_runstate_guest() pairs
> local_irq_save(flags) and read_trylock(&gpc1->lock) when atomic is true, but
> releases the lock with read_unlock_irqrestore(&gpc1->lock, flags) on all exit
> paths. On CONFIG_PREEMPT_RT=y kernels, rwlock_t is a sleeping rwbase_rt lock
> whose read_unlock_irqrestore() only calls rt_read_unlock() and does not call
> local_irq_restore(flags), leaving hardware IRQs disabled.

The number of footguns provided by PREEMPT_RT is astonishing.

This will be fixed by switching to srcu_read_(un)lock_atomic().  I have zero
interest in taking/providing a minimal fix for XEN emulation on PREEMPT_RT.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org

> When triggered via ioctl(KVM_XEN_VCPU_SET_ATTR) with RUNSTATE_runnable, the
> syscall reaches syscall_exit_to_user_mode_work() with IRQs still disabled,
> triggering the warning.
