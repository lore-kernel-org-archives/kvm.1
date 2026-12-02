Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185133;
	b=Ckl8j9UMEwmorm8P2mA33uoRFMwVTM6S+fy3T9qBRZGh1RCKHraSHim9+UOdLAbal6SQ
	 mpKPv8yF1Hp/lIgh0cYPFy5UBUHM80sv3pnge0/NLLun92ilpwR80jU1PnIwIf4+YZWFX
	 uuLNHa3o5cyfr2km7l9NZtouL0oHf0UoxMXFNwNfbqQAQnki5BfI0x+zrtEQPRiLs4CD2
	 rmiTjI5HDlnrX0qegRl0gAu/nT+98w/DGnR6HQ/bBkIz2q4K1pM8nHVnLc/NJnagLTB8l
	 F+qfP4BOc8DMOJmE/lz+AT9PjEIwkJj8JVrCo5hLnwFJfVk3dwVhVFqv8XNfMYMo+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185133;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sc5xdFK29o6dqROdhP9fSFS4gLByx4ygmfcsw6xjklo=;
	b=pdWwA/7CDuGgDRqmYXrdjrLdUIDJTn99abByyKCC6pj8/lQ/RQCMVXpvZkRjTPBMGMav
	 dNYFasp6PUZrIu8H3bNpjkjuqRJid7UdKfrlsadppwO5TdSTzgYOBR4gFBRt/jcbmUiE1
	 NjOvjb8RZoawYI2dLc7isBWCPICBQu/e5RGzByH3lUkCfRSbdu1e1eSVBiCiN7LDy9zCY
	 uEYeAYW1C804C0swCCTBzw+lNLVzeaOjWy+bbsrv7UfwqGweFhpoxOo10fN+lc/Vc/22h
	 dAc/7/TKAUHgLxazuK1jMmBusSyLXPmPE1K+OGVzrv2A73M1G3BOJMYjaVmi5YZ4BlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6ZrJSrS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A642606A322
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 04:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6ZrJSrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74C51F0089A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 04:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185132;
	bh=sc5xdFK29o6dqROdhP9fSFS4gLByx4ygmfcsw6xjklo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j6ZrJSrSAfGpB5LexJlZCNigSs2gtCBGMZU2ZUqQyOP8lKFMbTOg7rElCqenPrAOT
	 brnXPUh0W4I6bCErbExTPQw5Kunok/iKveKnHVSDmk+kWUzqw3LrOO2a+D9dW+lq98
	 4VwHjoDyhU7rG4brLUg+B8uGJh82Ir22+q6BWU+SIt3YOEtMj5cY3W9GJE3eCerlHm
	 WC6+7MjcjQpR+vUYXKSlqKGmhzZ1MkgFLjCTWB21xCAUMTKHtGnXpdLitsL1E6lkIL
	 sNMZi+eomd7E61IeDwTn4IKjrRe4lmN2Yz+iuEWH15pklDR9cad4qT28e2qea6JXOh
	 zFpsocbPpQOpw==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so19568302a12.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 20:18:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbkuf5VsvxDhZf3OQyqOTr0WAGmcVqcoRoBtmYafafzb1rBIq+Rxny/OkpnlklI0vC0Wk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HaaclsrhEodpMOAxGfvLtUTR0uZw0IASZW0gsSWVKz9eXJpbC
	NUjkJtLHFoGhnbcWkkVO1AY4bEeq99VUM0/TAGdVOwJVrgZph3uZwxB1FHAJC9qWE+0Pkqj94vu
	WijXYSMv4f4VKiACY+tL3fGtOhW5RX6s=
X-Received: by 2002:a05:6402:2350:b0:6bb:2049:ca9b with SMTP id
 4fb4d7f45d1cf-6bb2049cd60mr16140351a12.45.1796185131905; Tue, 01 Dec 2026
 20:18:51 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-2-yosry@kernel.org>
 <916096cc-1b9b-404f-b342-f585bb46f05e@linux.intel.com>
In-Reply-To: <916096cc-1b9b-404f-b342-f585bb46f05e@linux.intel.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:18:38 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMnST=aUJMehH7KsbA6yPf6AsKdmRqOOPUZL4=i0=0Xjg@mail.gmail.com>
X-Gm-Features: Aa3M54pSd8NVUKOdGPy3ohrMkb-QAVLAfca2hWGEP4LgfJwYf8g0JXww9wbSYEE
Message-ID: <CAO9r8zMnST=aUJMehH7KsbA6yPf6AsKdmRqOOPUZL4=i0=0Xjg@mail.gmail.com>
Subject: Re: [PATCH 1/2] perf/x86: Prevent races between NMIs and switching LVTPC
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Sean Christopherson <seanjc@google.com>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Mingwei Zhang <mizhang@google.com>, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:44=E2=80=AFPM Mi, Dapeng <dapeng1.mi@linux.intel.c=
om> wrote:
>
>
> On 12/2/2026 1:14 AM, Yosry Ahmed wrote:
> > perf_event_nmi_handler() checks guest_lvtpc_loaded to skip handling NMI=
s
> > and unmasking LVTPC on Intel (as it is automasked by hardware on PMI).
> > However, when loading the guest LVTPC, perf_load_guest_lvtpc() updates
> > APIC_LVTPC before setting guest_lvtpc_loaded. If an NMI arrives in
> > between, perf_event_nmi_handler() will observe !guest_lvtpc_loaded and
> > proceed.
> >
> > On Intel, the NMI handler will unconditionally write APIC_LVTPC to
> > unmask PMIs, overwriting it to APIC_DM_NMI and clobbering the guest PMI
> > vector. The first guest PMI is delivered as an unknown host NMI (which
> > results in a panic if unknown_nmi_panic/panic_on_unrecovered_nmi is
> > set). Subsequent guest PMIs will be completely lost because
> > perf_event_nmi_handler() will observe guest_lvtpc_loaded and bail
> > without unmasking LVTPC. Recovery only happens when
> > perf_put_guest_lvtpc() restores unmasked host NMIs in APIC_LVTPC.
> >
> > Set guest_lvtpc_loaded before writing APIC_LVTPC in
> > perf_load_guest_lvtpc() to prevent a racing NMI from clobbering LVTPC.
> > The current ordering of perf_put_guest_lvtpc() is correct,
> > guest_lvtpc_loaded should be cleared before writing APIC_LVTPC to ensur=
e
> > that NMIs immediately start unmasking APIC_LVTPC as needed.  Document i=
t
> > as such.
> >
> > Fixes: 560ac136f25d ("perf/x86/core: Add APIs to switch to/from mediate=
d PMI vector (for KVM)")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> > ---
> >  arch/x86/events/core.c | 13 ++++++++++++-
> >  1 file changed, 12 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
> > index 4e344fb1ae3ed..c6608ada06ebd 100644
> > --- a/arch/x86/events/core.c
> > +++ b/arch/x86/events/core.c
> > @@ -2224,15 +2224,26 @@ void perf_load_guest_lvtpc(u32 guest_lvtpc)
> >  {
> >       u32 masked =3D guest_lvtpc & APIC_LVT_MASKED;
> >
> > +     /*
> > +      * Set guest_lvtpc_loaded before writing APIC_LVTPC, otherwise an=
 NMI
>
> I suppose "an NMI" here is a non-PMI NMI, right? If so, we'd better
> emphasize it in the comments.

If everything works correctly, yes, it should be a non-perf NMI. I can
emphasize that, maybe something like "otherwise a (non-PMI) NMI
arriving .."?

>
>
> > +      * arriving in between will unconditionally write APIC_DM_NMI to
> > +      * APIC_LVTPC on Intel, clobbering the guest's mediated PMI vecto=
r.
> > +      */
> > +     this_cpu_write(guest_lvtpc_loaded, true);
> > +     barrier();
> >       apic_write(APIC_LVTPC,
> >                  APIC_DM_FIXED | PERF_GUEST_MEDIATED_PMI_VECTOR | maske=
d);
> > -     this_cpu_write(guest_lvtpc_loaded, true);
> >  }
> >  EXPORT_SYMBOL_FOR_KVM(perf_load_guest_lvtpc);
> >
> >  void perf_put_guest_lvtpc(void)
> >  {
> > +     /*
> > +      * Clear guest_lvtpc_loaded before writing APIC_LVTPC, otherwise =
an NMI
> > +      * arriving in between will skip unmasking APIC_LVTPC on Intel.
> > +      */
> >       this_cpu_write(guest_lvtpc_loaded, false);
> > +     barrier();
> >       apic_write(APIC_LVTPC, APIC_DM_NMI);
> >  }
> >  EXPORT_SYMBOL_FOR_KVM(perf_put_guest_lvtpc);
