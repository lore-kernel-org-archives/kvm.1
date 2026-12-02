Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174073;
	b=DBp6HaFxURFBb0gOvteym5Ewh9+yUTH/gtmD70rFVCk+Jqia/QLrpLLh0OAeTAOHWaMb
	 OClVhHY8IkMLAfvN2AlRTs5oLsUcFDzGQA1v8GhSF5deWQwrar4fPh1giL0JeegVCg7eF
	 Skian626sT2ZJMyk0X2WbrH/2WCRDleW+pTUhmXrt1WTDzPgc5vQ7silvaJEKBipvkYUT
	 g735DkRRMKIbr2wmQDqV8SgP3XQhu5SS9QoXFFVZlLatWutsKq6cPXyoyb+2meNkjAw88
	 M4mJoiz6uYu4qfb1aT+7UmZPFVxz5Y3NLl5Ure2fcrGReyfuTpO41dTrExDgidNIVgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
	b=Q7PXFY2+2xXENxoof7e8PjDrE8bvzhBo48/lRbhx9uGdNaOukZuMNitHX/cWp0giTDkc
	 fdLVt0UbI3pbWsFbdkslLleWV7RreiWxiAdYLZhv6Mxiu3q08vUoLDwZtS+RM/HyEJkcB
	 AhhKgMqll9yINQw4OKZAes/sO2TLmSzyO/Jk0p2pjamtZ6fE1tDNKEj7Dz6yxE44ZgwKo
	 NJRmYieh1YnmUOwrUrAe4zqFEWuaHjfM4mgqFa9fOHcRh8hM7CGEC1ccFHUjrVesad5cm
	 W81bR+HG6C1kn+PrdBiuZr/l7dePo2u2KpfJPoo+Xaobmg3gFg5k9joi0FUVQFwp09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEXGnl1y;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF904606A32C
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 01:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF904606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEXGnl1y
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so15756565a91.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 17:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796174072; x=1796778872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
        b=pEXGnl1yH78g5ciqIGThLHR9SSlzCmIKwaJJr8H1hPvrNkLn1zuF5xXXDzYjHdn35P
         WxQg0/hafG/o4X6Ckxs+suqFEf2RdZrqstw8JtpBnuyrxk2/5L9B3dzbIUwQenO+aX1j
         1ztjNkOEL9H7DhSVUzNGU/mFImsKjrSuHPUv+lXYmYtFYGOmM+nfBLj5cALiCI4URJfi
         hxOSBFjl+POy6RA09DdLvPoLyna9/qNkZ5FiQ7rtQQeqeDxP3qPidq5QQUgwak1xuq4L
         FnBcuYVWQXeFs7mA5tcPFqPi/DcuFClPy6wIdS6vpr+FvijQXsCPDoMkEAsfDPm4sJMe
         4fBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174072; x=1796778872;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
        b=EhL0GPUqwXPNtsb2PtuW1ncm7Pe+eObWUGcgRRkfRHb2yv0g4WUwoezqkaqAJz+fi0
         rhEBFsUazOQLkZikX/8+Cqgu5Vu/htERTtUHpxc56TlNpyU1Lg9/v4hP2P7QsnCdSHr5
         hKToqAtvFivB5eH7ZkNLeDJd+LeCeY8nuRrc3bqr0quYjcJR39BljzeJnILANkasoFtZ
         2gcsU1rDnSKlKRkXOuocAgLbyt//YojU6LQdEkKtNKEq26eXrjzl9bUtrN1JaWhZDON8
         +K8+Kwu/g0Sgwja+jlQfp2oixJjI8E9EbrLMIUfZ9j2F+3M2b01q0FVsErY/DrPT/ZOU
         KlvA==
X-Forwarded-Encrypted: i=1; AL+hErFsBEy4UTW934KpJrbhsbNfv84NKCd/2osn/LTvm4RQ0ERW/w+X/+Cz5KUsGPkWc/kxj/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Cg/D/wBKuD9SkwOcCynPm7BlSH1eNwkAZ03y21LE6DyYdxFtT
	9zLOELbcTEFF+p1736RfdJ6AYYrI2id+cIDEW8YdGI/6YzDJ/SC07v059q7t3rKaU8XUPpIcrPd
	MsXINZg==
X-Received: from pgni19-n2.prod.google.com ([2002:a05:6a02:6a53:20b0:cd6:aee6:763e])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4483:b0:3b4:1877:8d30
 with SMTP id 98e67ed59e1d1-3b41cb4fd23mr37734185a91.62.1796174071700; Tue, 01
 Dec 2026 17:14:31 -0800 (PST)
Date: Tue, 1 Dec 2026 17:14:30 -0800
In-Reply-To: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal> <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
Message-ID: <aw9w9k2viyG573Km@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@google=
.com> wrote:
> >
> > On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> > > When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> > > switching to guest LVTPC. Otherwise, the host perf NMI handler may se=
t
> > > bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> > > through __intel_pmu_enable_all()).
> >
> > But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?
>=20
> If I am reading the code correctly, perf_event_nmi_handler() ->
> intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
> an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
> called in the done label even if status is clear), but I might be
> mistaken.

That feels like a perf bug?  I would expect perf_load_guest_context() to pr=
event
trying to enable perf events.
