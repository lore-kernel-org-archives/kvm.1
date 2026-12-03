Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321062;
	b=ESttyMdLNjXfgC5OMXienVPT6cqRgRePmJpQll8Vqt9rm5gtkvob57PdlS8KLqHKj4jB
	 kRoGzVhVv6kuA2YZSjb9rgAA8e28FPaN1fZCBHi+AlwCJPvbBU+abIkCdCPVQAzFUsf3n
	 y4sni8UmisrXYXlcOSQZIwQ/zx0WS2rDn1HiqxwQ4BEXbXSEQ+YhURqv5KCMOaMAFWU/f
	 aHi6mMz4S0LfKnyMFI4NrKKHoJOMnfQv+bJYd3oVFm1As3SNEbgLgvbKCg65X72O8T5Wi
	 /HEQh9CEC+C4lKbEgvQWymkySqYLjQgjro09zvLoKinn/ZSBPKn8MPC0ALS5EKaYyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4NkMpE4EsdIALEanEYXGo2qCFOG/bW7hjBojMCscQnE=;
	b=vuftX2zFE3AlZNz9Ji6F3hCj+0Z/SodYgAs8xFBzeJ80q2rcCBI5xBbWl3UWHYaaFwW5
	 CgtiaLFe98a+Ji0KsgI9Z7yYMI/Sb0Rw4HjzpABgsSXwH3s7UsE8g/KHDweK4uuTmJw8Z
	 Zn5a3ol9pHJ6wG0n3zHYt0UpO70naC6H6ZbQx3poygZENH1EBzphEFedy2LmCFVhbzLQR
	 IA9yAkZiCUe9K6I78/OzCnPDezhbVCuLb62AL3w0cL+xkX2UuJQD9mA4jNvW+W3HKusb9
	 mwl3QS3a9MZg2TJ85W0o/HX9ebZk4PwcNEmmJqOgd+hXPDPnlQgnK1UCPex3jE65VfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mH1HQgqT;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F5E606A337
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 18:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F5E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mH1HQgqT
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so116055a91.1
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 10:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321061; x=1796925861; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NkMpE4EsdIALEanEYXGo2qCFOG/bW7hjBojMCscQnE=;
        b=mH1HQgqTO0UTqqBgK0V82ykGUt3L4Nc7rIyh+vAPGl/6MoPSgdRdYRas1vHqTFjAuO
         0sZKX0HHgEYW5nxFPDaOweXi2mM+MwArwo1jEgGygbnQ8j0DKYRAT9a0ZfkLfkJLPNbQ
         yxZk0+rTtv75rKaq3iMaUyss8OFhLDi1TbZWTlOpG2oDBG2FCEXa6V0KCQ9Xmr+3meai
         5RjH67+JkM0plQKXytlH6xZcrPK1fmXltg9iWKlZ+TQy505WpTl6EHnsB7WyiFWL1+0e
         B1Jq1s03hTzodwhUjolJso1hST6YTuEOFwV80x8ocsVji1SFmP7OknGeWnlwB5RBCtR6
         vwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321061; x=1796925861;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NkMpE4EsdIALEanEYXGo2qCFOG/bW7hjBojMCscQnE=;
        b=NwtaD3zwAjcEjWD8+2EgXZAXrpVDMYPMkqLherwitRXv3NYZUdX4tbE8UZYFpJQlJm
         xxrzB8kwjF3lNvwl6tvyUZF+fddbYxNyo740GRFYOHRUpr3s6T0rD7Nf/TInMYJO2mQa
         +lnostf+v0m20wbCwOB+BcvKK8IeL7WjdpAA62WqsyQ69Wmq04wcWF6eFgqvKlAnR8Yl
         kqVWyYJ6lM6H2YTBA1JuGeTz9sd5zDFVVBABDLb7YSLjA5tgPpNfORMRAmSAU4HomWhW
         MSFI5Bm4zG+QcENLF5mki7GiTh0L1YJI7jiQs96vSKLo3na9T57LYeqVcMx4jDXhg2D6
         VzdQ==
X-Forwarded-Encrypted: i=1; AL+hErG/aErUC+qG+QQRuoR37X3DvVAUszQeC2tNAKEmy03CfjUpBiFnvI6VWeZEjCygTT+eFvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EH/ztHT0Dnvw18mQlCORu4I7soHoTYIcn8smKpc1NmM2BXvJA
	j5LvBLQ/Pdtk45R2x1JcVV3e09vMH4Hgp8ql3xFoHaibiTUT2cK78/44Ore9yH9kcUxfwa7sa1V
	RRR8LfQ==
X-Received: from pjqa9.prod.google.com ([2002:a17:90a:a509:b0:3b5:d945:5cfc])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:e705:b0:3a5:147a:3b63
 with SMTP id 98e67ed59e1d1-3b41c7e11bemr43543060a91.8.1796321061333; Thu, 03
 Dec 2026 10:04:21 -0800 (PST)
Date: Thu, 3 Dec 2026 10:04:20 -0800
In-Reply-To: <b065dcf1-9dd2-4198-8864-d4aaacf58229@tum.de>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261118133741.1185904-1-manuel.andreas@tum.de>
 <CAO9r8zO480eWUqDA6a-4P_tKv2D9Bd5tKNdG79uUBAVtmT15aw@mail.gmail.com>
 <3aa3966f-3fc5-423e-b44f-007a5db2acc7@tum.de> <CAO9r8zPvuiwH2o5CL3bvuKUeiNkedYmrOmpk99+LTKLegf70Yg@mail.gmail.com>
 <845e14de-092e-41ad-9a45-203c79b9189d@tum.de> <CAO9r8zM6bZrx1KZLvnG0kqsFcnYtWbaN2Wh=K_F6a5U5xp2HVQ@mail.gmail.com>
 <b065dcf1-9dd2-4198-8864-d4aaacf58229@tum.de>
Message-ID: <axGvJDhE_S8Jpvbg@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: nSVM: Reject EVENTINJ of #BR/#OF into a 64-bit L2
From: Sean Christopherson <seanjc@google.com>
To: Manuel Andreas <manuel.andreas@tum.de>
Cc: Yosry Ahmed <yosry@kernel.org>, kvm@vger.kernel.org, pbonzini@redhat.com
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 02, 2026, Manuel Andreas wrote:
> > I agree that missing consistency checks often lead to problems and that KVM
> > should generally not rely on hardware to do the consistency checks. But
> > it's a tradeoff given the complexity/subtlety of this.

Agreed.  And AMD has made it abundantly clear that all bets are off with respect
to ordering if VMRUN exits with SVM_EXIT_ERR.  If there's a real world impact due
to this flaw, we can reconsider, but as-is IMO the complexity and fragility isn't
worth being technically correct.

https://lore.kernel.org/all/a523c8930e82f897d6fdfb4f05a283a6e2649414.1794244450.git.prsampat@amd.com

> > It's ultimately up to Sean/Paolo whether it's worth the complexity or
> > not. It seems a bit too much to be worth it imo.
> Then I'll wait and see if they even deem this worth their time :) thanks!
> 
> > If we are worried about an invalid vmcb12, we can filter out injected
> > #BR/#OF on 64-bit. This won't honor the consistency check, so it's
> > arguably a regression from an architectural pov, but it protects KVM
> > from the failed VMRUN. I am not sure if that's better than the
> > proposal here or the status quo, I am just thinking out loud :)
> IMO that would be misguided, since a failed VMRUN itself isn't ever a problem,
> so really architectural correctness should be the priority. 
