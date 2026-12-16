Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450057;
	b=Ooz3cUjboFiJvOU7TJUh2iRy+5izACIGLYY4jgg73bbwNyznEVnbK9AluU4mydtel2yo
	 R7rMN//c0JHfjd/FURu6lOpdwEbnMj6W3ZMOK4ssImhitD4bc3Teovi86GVOmQOMf5527
	 SKkdPbdPjtS/ZlcDNHdrysgiSa8MAap+vYfWQnPh3EKlWgzKGjG4cgzvUoh1yqmZgkJGM
	 kJBQutu9U8yFT0RyCR0YC+eNPeN7hGVW7NGcA0LkPR0nJBGSx2g0XdbCxMffrjXAA8gbb
	 cORqu2qVHZacun2AdTWWtP69FRC5QkIBijwnM/KZpF/CF/2wIsDEqC2ssAjizI+1shg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
	b=LCNij9vElgiEzF5ceSoiCM+cEgUzSqd6byzKQx045Zq6JMk4JGxiJv2ivQhzqfJ0Dx5V
	 HbsvpmXYsYFx6pagTL9Seemr4N40zHlpaMak/5a4TrdJ2TnDQjk6Gh8gMpnuXG+Gxax0T
	 WuiYIjHh8vmpWbIvF+7+ymNgzGPGdhgqT4FdCbpWvjB6TCJdIviu9+5/UgVKdwSb8Ykz8
	 4p1LMt4SA+BEasR2Fg8YwUw5RcX8CohQN3s3Fm9Zpz+r3IMT4g0KKY9blhwUwFH7QpjYc
	 8kMdDcYt2G+kmpzH19zSUh3Z8F0f2E7lIGiU2jQSboUOl62Nk/OlQLsUg9kKBG21o4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXX+nyjw;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3F7606A33D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3F7606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXX+nyjw
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so21042885ad.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 11:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450056; x=1798054856; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=nXX+nyjw9poOzwEiBlTDc4lU+/W/dN5h9v267FvtEk9Iut4bKNbCA2duVGBefolgYs
         zN7+LmzoBsV4GWp23HPVMwXHBDhU19G8++YAeGdsI8Ud9inwbMeimYqOkapn+N66MIM2
         ENr1k0maGafsDrObiky8VmRRDiAB1rNy2CfVcNxk29UmprlQCt+3FYs08y7yRvmzA2GW
         OZPRwaB1TDHnEkB2h+xiHOqh64b20J5VEXrOmyzpELkGu1gHZEvr98XFBk3Wa7u0iNXc
         1EkJCp9sisBElLg5TEBeFpSORcPBV99uvICAHqiJZM1McFBAbCBY2LpSih0666qGMhC7
         wujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450056; x=1798054856;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=1RquCsqClXV5urqIysuIGsw60pG9UHcVjOTGPp1n++xytklimBmT5daHsv2e0BAylg
         Qq+O0gy5or8ZoNqPJ5usuZjZPTdsvgh1pbIwkaiYijq4C94K8m9zz2fTfe+Frn9nWr+x
         rZoUUyLi//8SYNNwimnh0neGNhtEU2OJp/vzoo/eHu13D8V6XIQsBiFSyVB60MlQc5tS
         eYxqKvoHdCHI+ioQI1iKOrVHYPNNiKVm9X5IXLGvt/6evGrK2naP64EaFCVLA71lIUkk
         GBvLD2+9Y7J+9KN9m4yt52shiLsf7bXKGALLE7hiituEX9ppRFp4HUdMK6A5la4WY8ix
         +P2g==
X-Forwarded-Encrypted: i=1; AL+hErFkloWEjbUzdQh7SPXFjqAirByMSC8Hx5RrNE4E+jFKkgYOqt8v33dneREucdqO3bDB+OA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK1EJVGkvH3GCvL2dDOCcaWLsXPhAsRj0P/BlBgxm9x5meUcdn
	xDTm0W7SQsRLBkmVg+PUDvTdhw0BRrpDisuUe3ZgG7vT9kSt3T9nasobVd2RTKuBJ+vIevvj8dd
	bUunHOQ==
X-Received: from plbmp11.prod.google.com ([2002:a17:902:fd0b:b0:2f0:5e19:1ae9])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e846:b0:2f0:2250:7abd
 with SMTP id d9443c01a7336-2f52121d701mr33277415ad.10.1797450055401; Wed, 16
 Dec 2026 11:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 11:40:54 -0800
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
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
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal> <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
Message-ID: <ayLpRveuH2VcVJJj@seanjc-mac.roam.internal>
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
> On 12/16/26 11:11, Sean Christopherson wrote:
> >> So, how about this: As long as somebody who knows their stuff in this
> >> area, like:
> >>
> >> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >> 	M:      John Stultz <jstultz@google.com>
> >> 	M:      Thomas Gleixner <tglx@kernel.org>
> >>
> >> gives a broad thumbs up on this (not a detailed review), we can start
> >> peeling off the cleanups or other independent, reviewed pieces of this.
> > I think that's going to fail miserably.  This series is bisection-friendly and so
> > can be taken in chunks, but in my experience, decomposing this into multiple
> > independent series is a fool's errand.
> 
> What I had in mind was, for example, trying to take the first 10 patches
> of this and applying them so that you have 41 to deal with instead of 51.
> 
> Are you thinking that would be a fool's errand?

No, I think I just misunderstood what you were suggesting.  I was saying that
trying to take this series and split it into 3-5 _independent_ series would be
a fool's errand.
