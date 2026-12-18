Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638028;
	b=Ezj6vj9+4U1OHUPBn8HYkHeb+1mVsMCwWdoLHGirhK57deUM5QyG6l6PEtZr9VAVlkK8
	 dhUn8iWrG4EG+vVFR3XETqd3Ok9IgrWjb1D+tp39xNomWDTY8dxo2FOH6kgjbcStOt8sR
	 Axw5rjV51gex9PYpfK5abYSnKvGm8djTWt1CqmTCk1nVdHw2sxJNVJIZ+u98RJwBsksYp
	 BciqhmtJ4XaXLjK9M4vH6beOY3GuioYkMZW68rnmG2qtkqLL3I3K9RlaM1MNWA1Ri+StR
	 xcZyHOxobKOHGezgjp3AzCsmM8LNSeA1A0vVD9Ra4nqf3H+sXzvI9IYzEqAVhxOu3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=MvSzKA92fxVdVrSb0prUwf0akojZCVaLdjOGdBEYA2k=;
	b=Mzr2FPKuNtbPujqxW0VUFgkngKrfoYUWwiEosMhrrecbO79xcS3z0be3kvAw9eHSRAPo
	 Vn+FWs5hDrZy0lXabxXi02T6RLADIgSlkrdaGBfSBITNYhYMrIH1/C+jNkScN2JNMRbQK
	 UiIN9UmjT+7BJVW+7mg3CdvkvuQPzpy3LaPnhO9FPNMFVDgHqzbEXCB4fcFheDOZ+R5Ux
	 UKGDF67sU8VhehThF68nZK1y0EY2WnAa1698dGD4B65JMDhU6sWaYZbslejI5lsYwYNQ6
	 x9exP67GE+FevBBHitOs71+slO5ZxLZswfzpadLux3ZnJhwvQB/QJYuvQ0TU0By1qvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IhsDNvIc;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF03D606A33A
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 23:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF03D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IhsDNvIc
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95ced7c93so2869372a91.3
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638027; x=1798242827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MvSzKA92fxVdVrSb0prUwf0akojZCVaLdjOGdBEYA2k=;
        b=IhsDNvIcJj0YJ3guTCoEboxLQrXCw0rQuOhNET6XimrEfliJN6+RGrJQ75MoSrrcWi
         +IozleQ8xakt/BmtzSlWoA+JrCKBnxvO/rR0/cLfSVkIRzF1eZtZN80GhNaWKxWG7sXR
         /npsg43t5TNgrmuoxggaemMxNRNFCI6f722BGMgbOp4hgvrqR6FGeopOxfABCyACBOs+
         vT08V1T8UsL3dQoiDZxzq3VmCkPb3GcZ0w3XGfS+4DL0sVPwcBD3kWxIZZXg9tv6mSkM
         Y9UFexMw/7Z6lNJP3T6vNw8Kr7CMSUeL5S9p70+HUTZt1GN9Eugw1HCMXMieWT/GKYJm
         4IeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638027; x=1798242827;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvSzKA92fxVdVrSb0prUwf0akojZCVaLdjOGdBEYA2k=;
        b=xazoYBtogLpN+Ql6aGmZKOWtzsstwTUqWvq13t+gGVXusr4mG4zjKpAyPRGhvlZLfi
         C+h0Jl1nU3zlHDvZ2LVTQQDotrkKPdpzO8TmzN5p9lhTf1O1cFHuUWaMWm4j2nDbLPac
         O2hcJPJSLENk/iyCnIxf3fbXNtlu9HPoOARxqrSeEtEuDVvTBHvlw0PdRCWcnVtIE2RE
         lfBUVfmqWca/QcOmH9bYN6q3v0pBuEm6oJKSY6U0P9//+WcO27ZP5tsSAMblTZll4T/Q
         nN+c+iJuWb08nDg1ZOM8NtvqUPbPjxR4qu4iJamOTwg1HRrWBgU+dFfm4hT5ZhNQR1JP
         6CPQ==
X-Forwarded-Encrypted: i=1; AL+hErGUG0N551L4s6122wfeWNS/sCERL1oST8uMzGLwd2YsVyddGulBkYWoiqBajNyjk6aZUB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJiXXgjVQ+HDQ+fAVvKk1/E0k6uIgWvc5UXRCfoYoxtf0EP9ix
	JRzzTe15m402+dS5gdJfViyjApZ7Cpy+rk2A3OeEZKFafgOGFgbMVyGtiDXEhe33iLLoWO40426
	/4hLjdQ==
X-Received: from pjhu60.prod.google.com ([2002:a17:90a:51c2:b0:3b8:cf9:88fd])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1d46:b0:3b5:35eb:5e86
 with SMTP id 98e67ed59e1d1-3b9b3d4c021mr118951a91.59.1797638026739; Fri, 18
 Dec 2026 15:53:46 -0800 (PST)
Date: Fri, 18 Dec 2026 15:53:45 -0800
In-Reply-To: <CABgObfbOgd3=MtbBFsXv4uhnr-Nv6SU2+nOGzDDEOPp3BOjzzQ@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <CABgObfbOgd3=MtbBFsXv4uhnr-Nv6SU2+nOGzDDEOPp3BOjzzQ@mail.gmail.com>
Message-ID: <ayXHiTV9nchEJ9ZS@seanjc-mac.roam.internal>
Subject: Re: [GIT PULL] KVM: x86: Pull requests for 7.5
From: Sean Christopherson <seanjc@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Maxim Levitsky <mlevitsk@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026, Paolo Bonzini wrote:
> On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@googl=
e.com> wrote:
> > Nothing too notable this cycle, just lots and lots of fixes.  There are=
 a few
> > conflicts, but nothing major.  Details in each pull request.
>=20
> Pulled all now, thanks.

Woot, thanks!
=20
> The only thing that I'd like to have on top is the async page fault
> fix; Sashiko reported an ominous-sounding issue on AMD, which is
> certainly worth seeing if it can be fixed, but VMX has always done the
> same thing. It requires an asynchronous page fault vmexit, tracing
> enabled, and a page fault while perf gathers the userspace stack; and
> considering it's not 100% a regression, I'd rather do it in the new
> year.
>=20
> There is also Maxim's APICv fix which is -rc material. Again, Sashiko
> could not keep its mouth shut about something that sounded bad, but it
> can only cause a killable spin in vcpu_block() for
> KVM_MP_STATE_INIT_RECEIVED; the VM works correctly, it just doesn't go
> to sleep, and the same spin can already happen anyway in other ways.
> I'll rebase the series, fix a couple minimal bisection issues, and
> send it out; l don't know if next week or when - I'll be out until Jan 6.

No rush, I'm more or less going to be out until Jan 4th.  I'm going to chec=
k
email M-W next week, but unless something is almost literally on fire, I'm
not going to do any real work.

Enjoy the break!
