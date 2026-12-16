Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449623;
	b=IS9QUBVgJ2P2S4oaR0PYu6XuIl3ubOtQcRLfFUoJNL5x0cO+hHUTZ3evpW+vTOL6IQTQ
	 FcaEQuhLYIas2bTpZTz4Xtp/qQO5CK4qJmwMpTsr3XPDZzTHi8kbvuZGetaIFT1XUpF/1
	 SxX4mxvn2VbVkpjKIHpszKZa5RIFLcCtcJAuQvqZfL3frgm00Q7NJj56/n/PBrNH9R2RW
	 Ecjg3Pfue2OAzbnCHxRrNP0qYpIzyVK3rRsZBFGB1grue/QPzqpNI45Ap6UlommtcRyVD
	 /zkkbgzF+Cb7OjcK+FfZywJN8fvNEjjcqne1ix63VIyqzTdC+iPeadxi3T+nKqewfyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=zwJFODNZvfYpSZFt/2POKEkZATGK7rBvoe2btYO/Dfxws2Rf0YT1yDeAlNH8fkt219xj
	 vdsaBqXtxDnjgY4G8ELfyZvfbzqvPjIwsdY3qMjBEzinJ33cboSgRQIBfCkkN3czLOU2J
	 M+xFdRSsIjJJShCV30P7EeCBmyxsg4larBBt/5n+3Rl/Dw2y2mJYElxczIURusHhJ/7Ps
	 oxvQrQqngWRIrhEcfABrLxRiJq5qOMrHDo2FfWPEEJYCYvJPxJkubbuO8c0BapxVBTV8P
	 fhczZM0JcAY3qFHD2/bnGl7JGpVB0nM931SKaYB6lRGkaYhaIdw3wG3Qs1Kbe/FtKUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YS0FRiok;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p9jEoc5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4A1606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 19:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YS0FRiok;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p9jEoc5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797449621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=YS0FRiokiUxF+ZlzH6lbnIVLQgdLggrphNc153+xdPBQGW8ZIWCHvyeK6pbmecJ0eIwghv
	A2BPp527EoOjkMvUnj/JIWc/xQDW16nfcwi45ylyTaTsazO9q3BnyQZWO6uiu4jDfAhPQi
	1VUpgwasWiZhB32Dv5HhnwOdLJ0fH9w=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-471-ixuI84jGNBy9vB_DrGu83w-1; Wed, 16 Dec 2026 19:33:39 +0000
X-MC-Unique: ixuI84jGNBy9vB_DrGu83w-1
X-Mimecast-MFC-AGG-ID: ixuI84jGNBy9vB_DrGu83w_1797449619
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so31090195ad.2
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 11:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797449619; cv=none;
        d=google.com; s=arc-20260327;
        b=f5FzfTV6e1EJnFANHdjGdCk8/RPiHp2gyziPrEXy8D3LDC/KBva0TbuUNp/KJtLJGm
         YQ7QFuEb0LEkjyiNHjOmJqRQrgFpNQQKtf0fjfYp+37sEWCNhnMWCSfClxp5+k/6LnIP
         O6CgLn6IDn7GCluHd6JCHHKX7dndpS0eZLCjX/3A3zO83Px9fjAcl0GobgvJPDhn1OYU
         gfkBuVJMN2LfvweYBbrUbYPnvsQA8WuXprrC4k46d39CawBeQ8POSY0auiCrdMWIxiZn
         IxTMTR98y1iEbM5e3KjzOPNgnLC6YlfDUwI8o97LsvCia4jaHsHP7LzaSdAVPU2Dt0p2
         iDng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        fh=vhHRbbYHIjhGbuFwAaK4jPH9Awa4aAF0rFxTKxV5AJM=;
        b=iYt9NbJfc1mZV3gEQybJ3LGTZdYME4FNXDIsNCFaTrTjHje+z6sT5q4UOi8Cb2bQZ/
         7HVZu3k7Z1RZ2+9XVjU9XMiSbHAQU52D/ppJLwCUfd2UMqENX+l6gKnkT2TcLnBx86fo
         9zouk1vB+9Lci72+wfo0Yaqd7l94Wfps8LaG2+ztK8kMp56PnCM9vTgOHWnkTwhpzbNc
         7Ju4GIxravQfIB05jQ8zQNn9mkV6K9DH1qoVBA6ga1cA5vH1QyFNj5mgwlwMPbGmplAn
         ROrflGJD+VURqMgaIOjjCBSH8SSPPY5YiDFXVRKSG/Lm39oc00/1nIx7x/j9i4qF9mQM
         5LDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797449619; x=1798054419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        b=p9jEoc5y7Eby5teK79Hr68pE6W2GKIhYSlGrSkaGM1a7QOrhH5k19scOeCJVreKfUQ
         cXdmBi4WQfvOm3kkWM7GtUdwTMrZQc3DXxfqCrb882YPKMli3pPOiNVZsSi5JBXKayuU
         O43acjuZ5P43aUYgEnekmIHDz93z9/xm4kebbxujW8gEh4HFJIawPhXL0agmU7O/HEc8
         HL0TvmYN64nZAAa5tTQWJGIvbM8RUD5ucW9jTcjM2aOEmF0WnbQcPwYeXmxv3lt5JcGy
         lKr3hsxUxQ/ZFJIhKBxfcwP+h0+6CVUMycAOaX+QKDi06kj5r9Z81tj3kgcW9S6RY8Ks
         t/sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449619; x=1798054419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        b=BJ7UXbrDbpztXXjOqCruTK20QKabXLmCOktTi66gOfOypjSKGCp9qlSSAUXlSsog3q
         7i8CfgdhMDS83010fJRB5OuCFMHxaTf8UnBI3iuI6MscAv2l40SyxFLbp3sMYlRU0ixD
         T+xPT6PDjWkdBwiO6apI24W4DjtcNzpdUYIXZq8fYXrEkiKb1M6wKDIsAR8pwAFYxW40
         +SZrScPtK86x0OQFmCdXACYzkLO4HcS92X/C6pwvB7Hd+ibboi/CFZp4eWszL+HWgOmK
         ELRebQR23A8k9m2FMb151CpXGE5BtSJI5U3Xmgas2vKmq4/i488x1qFg5fKDKsRX885n
         xbwg==
X-Forwarded-Encrypted: i=1; AL+hErHFSfPFpc4hCzbFrZbP5X6vVhIZPRZ/8IFaQz8IlVHEdRAvu7acBQZfASjtrXDo6LpXV10=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmol2Dq6vl4enT+e3pjyJIBZ6o4K3+Wunm/UIsH10kc6FPsv+H
	gHWwFNjgTCinlceLLKV0a6KHnfDzawIC+rvU+Brp2PMSZLrMOV6wiBAsA/gvE1fPHq44s/g++T7
	p8O4XkpQ6clAWIaGas42zAu3A3x/akFZ9XidVAUaOlUYkHe+XdfSJaS1CCLNmNud35pJVMmXAxl
	hh41a7nmbxnkQNlI/hd2h+cRuVZMCx
X-Gm-Gg: AZFdTZdHjWNuetWOUr7KJBgD4qvKeZwaaFXeg8iqySy77ZZeopHmaU/uQ81zYJzTIrp
	46QMdX9jMIPHeaHtzjaIsXSYVr9UCzPGZqtDi4lGYojfhXI9T6mklVs1IBQCTqtRWEPB/p9cylx
	4ohL6W308wdbHtRmTVuPeALrsR+Vvty+akVM1XAPbUkLWa4QWn5veeY4EVYG8u7LpcaUWQO8d/m
	LzUN5W7a7zrzJhOU3Cp3GYJEQ65eR/GHS12k5OTxwQXDU6ss/P8hvro3Hh+SVkNZ66EF5LwesCl
	xnxgJsrYRtv7iuTOmP3t/QUb1E2z2do=
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b94c9d595dmr2940035a91.48.1797449618586;
        Wed, 16 Dec 2026 11:33:38 -0800 (PST)
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id
 98e67ed59e1d1-3b94c9d595dmr2940017a91.48.1797449618133; Wed, 16 Dec 2026
 11:33:38 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Wed, 16 Dec 2026 20:33:25 +0100
X-Gm-Features: Aa3M54r3enGaj_BdVc0u7VVAFLisHxCQ7Qdv6ZfHdGhdRMIowI2VWDZaervqO1w
Message-ID: <CABgObfZR9KYHqsFZZ10OQ-LqkL7v45=mmB-sF8iptkcAvSUZdA@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, "the arch/x86 maintainers" <x86@kernel.org>, linux-coco@lists.linux.dev, 
	kvm <kvm@vger.kernel.org>, linux-hyperv@vger.kernel.org, 
	"open list:VIRTIO BLOCK AND SCSI DRIVERS" <virtualization@lists.linux.dev>, 
	"Kernel Mailing List, Linux" <linux-kernel@vger.kernel.org>, 
	"open list:X86" <xen-devel@lists.xenproject.org>, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"

Il mer 16 dic 2026, 20:11 Sean Christopherson <seanjc@google.com> ha scritto:
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.

Well, TDX was more like 150. :)

> I don't care if it takes multiple rounds, but I've been working on this for nearly
> two years, and have heard little more than crickets.  And I put a *lot* of effort
> into ordering the patches such that the more urgent stuff is earlier in the series
> and can be grabbed in stages.

Everything up to "x86/tdx: Force TSC frequency with CPUID-based info
provided by the TDX-Module" (patch 10) perhaps can be split? It's the
SEV/TDX parts so it's a bit different in that it doesn't include many
hypervisor hooks. Most of it is a no brainer.

Then if you want a second split it would be more arbitrary but
probably around patch 36, after all the hypervisor specific stuff is
done.

It is not a perfect split, but it's a start.  However, it would be
better to have a plan to avoid that three parts = three releases.

Paolo

> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time, and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by each supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the resulting mess
> for the 10+ years that we've been piling PV hacks on top, probably precisely because
> trying to properly fix anything requires touching three different types of clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to force the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively been piling
> on those types of hacks for *years*, all over the place.  So yeah, disentangling
> that in a way that is remotely reviewable and doesn't break existing setups for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendly and so
> can be taken in chunks, but in my experience, decomposing this into multiple
> independent series is a fool's errand.
>
> E.g. patch 1 came about based on Sashiko feedback to patch 36/38 of v2 (which is
> now patch 51).
>
