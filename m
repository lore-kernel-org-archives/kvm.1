Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448287;
	b=I/GqH4NJGamgN2118NyN9ia8/ShTSTGIpY2c61RSyC+9+Ca+dIAZVUzejTI181BLpn12
	 MxVtqZBJg/PPQ6BrZMgE4efWbrZzKhDEM4mCzCXaMKVEzSAkigUqXM8ALfjA9zgIUk65j
	 CMtEWYhTuAnmfar+qjvOoJVlTJ0+hp2HafpIikR2MDuEi173MaolI1FgD3qidZAlrm927
	 5vQXdNj+Mteyhw1a3ejTgIVSK5jRDxerA/B3JayKKZCM2kmRF9bx8fvAEQd67uQA42Jyh
	 PFAsao9iPO8/+Xh2D+1YalwIRJ8CYsDm14jBJUHV3k2RLY8waN5fYlzrJOoSAbvO5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
	b=1Ppb7+CPVV0hjYrJpAbRePHtpFUafCW69aI1x05adBzhpJG4YjO+xzomwaqVIJsvN6P/
	 GN4B6wrzoEdKBKRlwbMEcpk44gYsfjPm+zElGJan35K1GQwNbFpUl2qxQtbbQbLc+Emqw
	 VrPgTQjC1PrvpDzgh7mzBrA49AKIQ7aXoxnpKxJuUaF2p4EmpPvqH1ILps4Qjst53+oqd
	 Y1lkZunMCA7ilAlH7qn+GwjPHWK/hdkmv1xoaECXpdOscd9staKb4iUaTPvMxSguBJXsF
	 WCbp7JXecSW6S8GJ/WbiM1K/DwDnpX5FNzpXje2Ok2hVngKfc7Ql/eVISNYyfZ1RA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIAMyxhe;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADB9606A327
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 19:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADB9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EIAMyxhe
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso2236456a91.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 11:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797448287; x=1798053087; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
        b=EIAMyxhehNfxu/4Xvv2VXYSL5HrUQQloK34od12/TqkP7iT+I37aiqhW3Z4ayqdwuz
         Io9WNqmqBDaH45ZrI2ECZgpVpIDSX+YmGilidCE4WlTsAZL+zYIlE8IAd1lIqP1f5kW5
         Z41DWsjM0L4dXiApp503afrPeHGRp6Bgvr+Qw9MZwXkOvSRALipbFtp6jtg9kCxXQDrV
         lW+gOHf/EAvPY7cKEqTpYZ/DsDfHMQJKKk65WKqwdwpPjRqXcGlkGo+Hi2fOtat8qfpr
         F+m9d6WwhrtguW0rvOPo2kPnjzoxJGaLhVwjKWGZctCiAJMgGujfC6DaXNYXnUPviEZM
         cv7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448287; x=1798053087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
        b=QMKCtF5GhjR5l4TtwkFx6DW43e+nXK8l5SXSuSxHBvdDpvslbsE+XouohKoHCqLOxE
         UuViSM5ChCJacaaSDmNC8srfcJPmhihn3UR8W+hGST0SuQ0Z0BSpig9ky1PAJXKgesiw
         IzUbUPjb6sK3Cekd9EE0IzpJvvi0QUmqHnUh6ha3ooUivKanGW8xbPW0nwQpIVWZlD6H
         836VIA+9wgQYQBoJT55JJJua6KccDORd0dvgPX6h5o0sZ5UFAwOX1u6xn3JszJCASgTf
         WPCW4v/04COSHAY5HQHC/Lj+2hR0vTSqEgtaswJaC2/77G6bCG5rYRDGvvLRmBxD2FtX
         qTiw==
X-Forwarded-Encrypted: i=1; AL+hErEyf26VC5gArB9+UAMZw1y0mgzGCixwI8t7fxJt9lq3XUq1w7Pcf92SH191shZy6HlLe90=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+8UMDy6IBQ59E9UbFfeFXEgDTr1SzpjcTS5zNay/nz1ZFRZBV
	0SbMptpeLPNONakLFFG86tAA1M3+zhglwC+W2KUm8bmx+hp+Z0MqX4Lpr/6W+bc1hxf6WCmdyrf
	TVnPRgQ==
X-Received: from pgam7.prod.google.com ([2002:a05:6a02:2b47:b0:ce1:65c3:4e06])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:530b:b0:3b3:ba43:54bf
 with SMTP id 98e67ed59e1d1-3b94c9a2c09mr2983126a91.27.1797448286721; Wed, 16
 Dec 2026 11:11:26 -0800 (PST)
Date: Wed, 16 Dec 2026 11:11:25 -0800
In-Reply-To: <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
Message-ID: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 11/4/26 11:37, Sean Christopherson wrote:
> > Note, this also provides meaningful hardening for SNP and TDX.  /me stares intently
> > in the direction of Dave and Boris.
> 
> We've got to find a way to do this that doesn't involve applying 51
> patches to tip in one go. Keep me honest here, but I _suspect_ you've
> never pulled 51 of someone else's patches into your tree at once,
> either. I'm a bit surprised you'd expect tip to do that.

I don't care if it takes multiple rounds, but I've been working on this for nearly
two years, and have heard little more than crickets.  And I put a *lot* of effort
into ordering the patches such that the more urgent stuff is earlier in the series
and can be grabbed in stages.

> That said, there does appear to be some good material here, including
> some no-brainers, like 02/51 and 05/51.
> 
> I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> potentially bogus host PV clock. Timekeeping also isn't my strong suit.

There are multiple affected clocks in the kernel: sched_clock, wall time, and
the clocksources used for core timekeeping.

Each of those clocks has interactions with PV behavior, multiplied by each supported
hypervisor having different capabilities, behaviors, and bugs.

The crux of the problem is that no one has actively maintained the resulting mess
for the 10+ years that we've been piling PV hacks on top, probably precisely because
trying to properly fix anything requires touching three different types of clocks,
gory TSC quirks, and code for half a dozen hypervisors.

E.g. the whole thing that kicked off my interest in this was a hack to force the
kernel to use SNP's secure TSC for sched_clock[*].  We've collectively been piling
on those types of hacks for *years*, all over the place.  So yeah, disentangling
that in a way that is remotely reviewable and doesn't break existing setups for
one hypervisor or another takes a ton of patches.

[*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com

> So, how about this: As long as somebody who knows their stuff in this
> area, like:
> 
> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> 	M:      John Stultz <jstultz@google.com>
> 	M:      Thomas Gleixner <tglx@kernel.org>
> 
> gives a broad thumbs up on this (not a detailed review), we can start
> peeling off the cleanups or other independent, reviewed pieces of this.

I think that's going to fail miserably.  This series is bisection-friendly and so
can be taken in chunks, but in my experience, decomposing this into multiple
independent series is a fool's errand.

E.g. patch 1 came about based on Sashiko feedback to patch 36/38 of v2 (which is
now patch 51).
