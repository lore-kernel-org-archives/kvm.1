Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646522;
	b=YkgWSO+70k/9vJ6fnpY+/MJcgJVYy9qmF4jvXmifZZOGGQXACREmQzE5vD67/ZwMccaz
	 U/9PDicWknNiLLDdP+62Xkurr6raq1do6S7UZCVIl18vPWkjmtGeCOQ2oh5OiHXeC13oD
	 nZpnKde0nxJGaacMzc6wIA+/hTpWyLJ9EQwPQIEZo3fgzxXF4e2wk/VKbY+b69tv+mhZn
	 H+D9ElWzOxS9xC8Nzs0ha3RDbZXipwW6eJ98lRYAp2ATVVeRPyrGtduBpT1P6zN7WPDaC
	 fiTJCidvGb29VnegjSrpmJ6PnQHnMtvIBWMuR2LhbZKbeiUVQsyt9x/T8ANmCWwMPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
	b=RK0aNMQy0bGd9rZQe2RsmwLmthYg6Rk1Pv1G4vBe5QIWkKIf4sU62ztJfnPK6tB9mWs0
	 UMEt5ByJHm6zCt+gt237RRHDI3xYFmudiEox2G6OKe4h/QFsut1czo7bWkNaWMGxZUj9z
	 TIu8KKbcvHhEJR8EaSncRqMhiGfG1cCW7+yW0UfcACQtfwsxonLTfvoXO0NTZM6jklAJn
	 /ClKRy4emwUdhfSGq1iBAAnyloX8t+djzT7cEwZFDH23nN+xeY/oGQhUiVFNXg/9nls7U
	 rBjBVz5W9jrnIFy3piADg6+TsVz4mkhD+8cxH5FW92n/wR/R+evf3r/05fzxvMRBc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/YgKX9B";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48A5606A683
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 12:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48A5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/YgKX9B
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so3752618c88.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 04:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646520; x=1797251320; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
        b=u/YgKX9BsPlO1/B8LN+++Nm1ikfFj7oAxp7jNCDAR+8x4nKkGJPOr5aKwnDsGIFzuw
         dTTAQHQHVysZrbRoxD6VXGjheQM3HIj4U39p4HIb0XgmV0q86t7nZEyisWWQ42EWchl/
         ndBFFiPjZlsHVYpok4SHeKzXb+dqWzneR3YC3VD33po5hWC1r7EtVCt2dRNbLKB5dBVz
         GnaJ/1MTtjzx35IXXxxJfKMb2pbOeXcf6wxq0vVGP6SmxPpj5C4TCDIbghomI7eEVPnK
         RhHUPhGMkEVwgCXW2zvMingWXAaZTxYNr+T+UbU4lSS0vfyX+zJ15nt754YRf4FL5n57
         Z6sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646520; x=1797251320;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hb/7kHuQyx1+0hbWpnHolvWWvNankA+S6wp+kLPlKT4=;
        b=n7QNc/JA+Vv9YhymGDYAeg7ZQYJtc/I8gKcaoNQzJlYPn1hSBVOLWD3qBpDE7DDd5e
         OSXen7+P02d7NXj3AV9EKo5dKClsaYbTuxq+7uPBrEQeYhktniHHNcIbE8Qq6hEZ788Q
         kZJ2SSDLBOySD0vK/UA7R/MBtRfyyk7lS78Oj0gau8Dxa6Y5F5POhBm49TnLuNCITSlT
         s+Iwqq3CUxDhHxvIAqZN5tQYChbfR6r+ucGDDIVqeJzCgxU7i8gvqB1Zd2rsKrCtBlLr
         GdrKdNDqUwJgOrN3/WSPuqEjgl9FFcFbLW5q3O8BXXcyKZUXnnma/SOl/KL1Av0f+nwl
         JqTw==
X-Forwarded-Encrypted: i=1; AL+hErFVbB4bQGETXCF5HV9tNobeSzf25Myq1PJul6J/p4GYwMqE/QtjYYD+dtWWyRA3gWheYxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NFYSkscRqacGYi7RS3KdJiEjikvyWJS8f+ywmmHYg69y25fFu
	S/BQWjCfgs4Jk7pnzCeap+x57uEqib0JddybdohwJbz7Q5wc7/f2ragr
X-Gm-Gg: AZFdTZe+5FI+shtyovE2LNQ0gvQ6+pMWvdXAEJgWODQVmoTb5Js3jzSH4vyo5a0y/TM
	QyJYMWHTaaNbKhjpEg5vFc4WIHxZWxYCEjTNxvymgK/dRS8qqel79Qsgfrxt1W0MPapUmMUb7YO
	OVfcD2GI8QyWNB8i8Ql8w0EZxnmsaIC01cr4KJE21DdgWHy0z+A1I8dkSo/x2u0H8jDoBLLfGo/
	ReoJlZSwwFyblkhdTOZKuhkx/1niiWYcpMW+yA0yPbcOQzp57beEua2rKmWFbKRoM/XW4fzYVax
	S775o4vMLxu88wvKffLYW1YX9cbLeeQAvSdfGTocIYXzMkRtR7yrB5YC9yUY8ppWypcDAQF1jD/
	Xb0vUaj2YZPUP+UeJZvR/vw3F4uJ6qCiGYUwdRf7TweVwTFKRwswjFZlXW8SB/QvbG8ZNConc1h
	wEGY0U5TUFZ7SFsmXR0JEHi28JrwWME338KIDZfoIS0X76a4kahbkCoDsEFY4bzA8z6LLLWyx8t
	lzd9C2/meDyRad+EjIZmsIEeRk4Y8oiZ1WVDypB0YBITapk8foIbyJqmJAy5SvvMtpW5VmWlYwu
	aQYoWIjOXD7H6I3gy0XHgqDBB2I=
X-Received: by 2002:a05:7022:1113:b0:15a:4155:3d9d with SMTP id a92af1059eb24-1b5d71202b6mr9852825c88.31.1796646519668;
        Mon, 07 Dec 2026 04:28:39 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm39014313c88.8.2026.12.07.04.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:28:38 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, Pengpeng Hou <hppiscas@163.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
Date: Mon, 07 Dec 2026 17:56:23 +0530
Message-ID: <y0a1uvio.ritesh.list@gmail.com>
References: <179635170533.74470.14039483594135636314@163.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Pengpeng Hou <hppiscas@163.com> writes:

> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
>
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
>

Agreed with the reasoning.


> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
> Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The patch was prepared with Gemini and revised with Codex assistance
> (Assisted-by: gpt 5).
>
> Built the PowerPC watchdog exception paths with Clang 18.1.3 and
> BOOKE_WDT=m. On 44x, traps.o and head_44x.o gained WatchdogException; on
> 85xx the change was visible in traps.o, kvm/booke.o and the preprocessed
> head_85xx.s; on 64e it was visible in traps.o and exceptions-64e.o. It
> was absent in those checks before the patch. No watchdog interrupt was
> triggered.
>
>  arch/powerpc/kernel/exceptions-64e.S | 2 +-
>  arch/powerpc/kernel/head_44x.S       | 2 +-
>  arch/powerpc/kernel/head_85xx.S      | 2 +-
>  arch/powerpc/kernel/traps.c          | 2 +-
>  arch/powerpc/kvm/booke.c             | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)

The changes LGTM. Yes, it make sense for this go via powerpc tree.

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

