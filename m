Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681923;
	b=UmM+eausr6eJYhEpSrd8nTo7COgd3HyUnrEmjmOOfvJKDy8gqvnpFsNJx+fCBM7XqaGL
	 01pFyd438gKQg6wqrjtLwiYlMp/boR6SAYHBnK6rEfHQvV8enBuCp6NZeTPguTXxQS1yE
	 bkbNzBk4oPFwMkwi7xinSUBUxS4SoFQzgjnCzdOrYcx8Son/hqlOdT4mz/fE3Nb5kut5K
	 HsCuFAVGlASMJoRB/i3RzOkGeqCuoAu7LyxGEE50WqZuwd+2oIYBh3sP8aHU8hNTljga8
	 qEL3NG7Ud+XuhuznbH/CJxtsnh2mkbTz6wH8TwvPhy0LpvjEt1jmzVdmxMQsxDSsaug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
	b=LE08M/dZwbUpF8BXdmKYofgB9zH0GPhuAMur6HAMEIKSGb98fotGka4VeTU1hpI4m/p3
	 LUnX9Utwhx/xHAu8ZLTtsRzPe+nHs41Cw1m1feVz1W5hlRr+rZQ5XhtHfTfdH/tsR31jb
	 KJRag/hW92NPGbzWaA4F124rtgOK4p41GehDFvzOtzPdvYUSh6wsEfeE/STg1haO9jR54
	 X/d4GCy77lDCW7OmM+boqQvHkD8R3iHtH6h1UC6kvOjzcUzgxiSKHmWS8Ywz1GtRoEMZ0
	 oDKsLon41svhK2lQs0eNzBvxT6Igz2jBS7aBpKfK1/jpTPhA5wFXA8WsZnX0pUPdE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jaJloo6u;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A701F606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A701F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jaJloo6u
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so5384481a91.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681922; x=1797286722; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=jaJloo6uK7OQYusOtIEF4vpQRKb1Qx+G2GFRJ+xFs0RA2oTO2JRNuzUfO1CAx3CHWU
         1g2UOKNz0TW9vMyjxfKYA+yB2c9yk9De+PkSe3UbE7GbjcrnvWrwONpu9ztdoQNu7omt
         hzUKJFgDvnC6W25WykEA3EOIykl9LbdgvWlzpobYSVF73FfJxe2Gad3XFXLs9cduji2F
         Uw4MCes6ihWad04QTq90fYu10Vh0MPEk4bsotWsh6BK7QTu0EXdnpNzM5pPxtReWp4cg
         DbjPZ/VDbes1y43MmoCX61DjjbAMECxcmbYNY+v/hx2jrZYjJI7tOxCdXHjFjZUd9VUj
         UEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681922; x=1797286722;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUg0DtVTR/7lfW1W9C6MSXsIWaSw4FTdYA1VZVQmeQQ=;
        b=Q0nwBUUI1Yetd1e/LWRFvtM+/0Z5UfLhc0hnEDVT13XZJf3ikP7/JBf4Udb3RMZSwp
         p9gZwuULpSUhwZeM38ISzblv1vzZGsisUGDZZRriuaH43AS3YWTJAIyfT+SRV6FJcpUU
         377ImL+URs1bDrys+FN2LqEKIzWDwxuv9pHyy+INWKQ1GutDHWs0ktus3BChscTfs48a
         vFBI34gq74qwjKIBXG/d6A8ByGaq/IEOtw5ZCWHaXbmTSRIfhIETPVosFq5VzUea706h
         XrjE+SsyNnjZtsdwEY0LkYoB2Ee68Dc8upRkDBRwMNrnzxt+bm/Y5ZAEeS05FEMJm0jv
         z0MA==
X-Gm-Message-State: AB4q+uG5xayc4gwZL+EMae6sfu0p+KW8Hfchjc0dsgHXXiXegDYIgUi5
	jbUv2X7DXsISPdkHoOEwoX1IuDGVmr+zKghljLSsl5MQYRQ/HZcwv8kUTSbr7iRBFxzax8bjXNi
	QDFkQ1A==
X-Received: from pjyf14.prod.google.com ([2002:a17:90a:ec8e:b0:3b5:438e:68ed])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c87:b0:3b1:3598:f881
 with SMTP id 98e67ed59e1d1-3b5e06a271bmr11862380a91.53.1796681921789; Mon, 07
 Dec 2026 14:18:41 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:37 -0800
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
Message-ID: <179668120168.58728.15941311817711565882.b4-ty@b4>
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
