Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272560;
	b=FkNPk8q1jo1KP/yOEKXu4DgYcw3yRBLyMrNgyCTAl0kpee6axYK7OtbhNvV9FZ0LGsA2
	 0uUJvGXy3emxtgweqFF47IJ8lvjLoa9FX3pcNK/XmfDXLn3zLtoBdk9ieE48kIRaf8OuB
	 YyBWRVLmO7jKxHv9Ld0jMZaF52TjzYN2kLpYV1BXP0ZKWwsPxESvXMNxPJ8lfDr0RZtjl
	 gknq0e1Jo6V6xyy+6AB7C5Tm52+lgxeZzlAZtAStXkMaMcZsUnoLaDcVyxn5eSJ3nCtC5
	 9DGdJOgciHu2ut1OpLqSl83N47InCwGw9HUkKDh3wV5lfTOgpr9ZBHsOliS1vUooEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bkck1oRDF4mczyvf9+Mt+fCP37aRpD6zp3V62CYyQ/U=;
	b=XwKqCTgqjIGLZed4/b6ElF79SzYgKHAPyc+RjoUah/m3TJQYw2lvLBx0EFPYK8uOrn9x
	 ktPlpm8jhdOI9ys10is2i+eQMrNldGBfvwFY8LG6uwaAformTN2Jt2r0N4soI3S2JVexg
	 6xGg3SEK/MOvWYwEIjR2n2G7AeJdF5XhzdJMh/R75zCj4J023FLCuXGjrDpj3ZnusdNoS
	 eUEiTZK4uqxH1jqjbmQyqWv9klQzr+/K3QQqRgfMNhkvKLUJf/qQt7L/7+Zu01tydv4XL
	 sjgIRUXYuSl2P8cYh6u9femg4IbUye4s8j/Xw07yxO6b64p95BMlCRh7/iz7jETgAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UOgROJRM;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06401606A31F
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 18:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06401606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UOgROJRM
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2745329a91.0
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 10:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272559; x=1797877359; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkck1oRDF4mczyvf9+Mt+fCP37aRpD6zp3V62CYyQ/U=;
        b=UOgROJRMuTNYIDxSwvT1a0ooDfWMV82seMPTnNJ79VoaOTIibitALKPvgiKyJBjAFn
         VugNgPDSUGK2b1U5gP/BV91YAhEgMc8thIv51hIS25Gs5w4bgWgjUguqCYQmbR7BdK1i
         71ME0m9X1/NycWcYiwfzkyEyMbCQW6AyG2Oo1FobH52KCrHbvuA2hEMzLn02bWCMxTzw
         VySKS+Suyx9ze0thoVkN/AikfkwyoCXRB9+BSOvzn828i+1IhwOHW/77FK4x4RFr1dFy
         SN/1swgeCd/LDWC1s6GKhDkd+NvixiTt8eftRhQ1z+ZZUfgqP398U38G22N+l0C3H8RZ
         9PAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272559; x=1797877359;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkck1oRDF4mczyvf9+Mt+fCP37aRpD6zp3V62CYyQ/U=;
        b=kV1j1GZbZufDad2uaDUB9GIZujkbFDiOk8hMtcfmO8KOulHfc/zSIJhjxHeKDgguKc
         TEXMEW9yFWbJ3HKPTmY8OxeorvhDd2nlYlfKifDWnTHNZa3jr0k6f9nK3S9UzeE4+FfA
         VSfU/7+N8SgEqonWpxl4k64JIp2VOEtoQSeNsgAU2OLRvb5qVEzaWE6Mr2tWLtyW3i73
         j28XaoGxdrQ6wtJHnmSqmbcseRX3nHPbU/J11DPcP2yv35zasuoevtc7iu67JJ6LsicL
         89cKlcc7WbCTYVz5DfXAQEiVUji4gNa+R6+e2aB3LQPYDK+1tW3ZjWpC64Nf+baZqFrk
         0rRQ==
X-Forwarded-Encrypted: i=1; AL+hErGUkWWmShhD8go8hK2lE4ynRaUxs3KmU6PGuKTvURM6M+Z7gV9oKSYFPa3oCscTnOJD5N8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpvQuJ4ANoBFn2jw6apMS2+wytbq10NM6aXrsFjDRx1XKM1qmw
	3OIFwxXAQKHYhJZ4thxKPQ3n+WZUmUbYbWNs11ZLjf16IKAV/5/J+u1CH+7v+BYo8V79Vy0jgh3
	12vnCRA==
X-Received: from pjn7.prod.google.com ([2002:a17:90b:5707:b0:3b4:1ab3:1458])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:254b:b0:3b3:c00e:56a7
 with SMTP id 98e67ed59e1d1-3b8e06d308bmr5099076a91.42.1797272559065; Mon, 14
 Dec 2026 10:22:39 -0800 (PST)
Date: Mon, 14 Dec 2026 10:22:38 -0800
In-Reply-To: <20261211005139.3938532-1-baoli.zhang@linux.intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123121427.2803358-1-baoli.zhang@linux.intel.com> <20261211005139.3938532-1-baoli.zhang@linux.intel.com>
Message-ID: <ayAz7o7Q5oOIPhFR@seanjc-mac.roam.internal>
Subject: Re: [PATCH 6.18.y 0/4] KVM: x86: Fix DR6.BLD regression in guests
From: Sean Christopherson <seanjc@google.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org, 
	pbonzini@redhat.com, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 11, 2026, Baoli Zhang wrote:
> Hi Greg, Sasha, Sean,
> 
> Gentle ping on this series. It still applies cleanly to v6.18.67, which
> has a58917a271cb (upstream 719a1d58bf43) but not the follow-up fixes
> from the same upstream series, so kvm-unit-tests x86/debug fails on
> hosts with Bus Lock Detect when the guest CPU model doesn't have it.
> 
> The same commit is also in 7.3.y, 6.12.y, 6.6.y, 6.1.y and 5.15.y, so
> those trees likely have the same regression.

This is not a regression.  This code was always broken.

> Sean, could you ack these for stable? Or, if you'd prefer, reverting
> a58917a271cb in stable would also make the failures go away.

Neither.  It sucks that KVM-Unit-Tests isn't in the same repo as the kernel,
and so new testcases can fail when run on older kernels, but the bar for
landing fixes in stable@ is not "make a targeted testcase pass".  These are
relatively benign changes, but I deliberately didn't Cc stable@ precisely
because I didn't want to deal with backporting fixes that are highly unlikely
to matter to real world use cases.
