Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171973;
	b=wViaCTjxnBxXgFOIc636ZvP4p3h6+xVxsC75ZCd6bDdAOTrLrTc2HS7F88t9dCxzmuD3
	 Rgx2tkWqdo/vmIN6RP7jyzhuQ33qo61eXxb4inf1x2WraW1lBfXRrLqzoQa3z/tWu5W0P
	 eTcWKzZiGxJ7q33swuQTWGbPRvMf/zjRrXcKkqDc+F8FY5fYrXj94xgkD+TEt552gUpja
	 iPznKLmqFneHvDJ7xLDxCHjPhEuFDcx5PIMGwaHRdF4aIzRwLxK8eMraFLLMc72HEfLdJ
	 IqqDSLL21g0xoGj3V+hLGiUZX+Kt1VvYjnfua+x/kGVQ5hlGq90pD9GuMgPn8sFN4kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171973;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=723IRzbwLwGQ5Dr29KTHLlPdY86RpZsyGfKPB2xA4tE=;
	b=5ObCRtQZqv/nmAMqpGQFescmeb+rjvvLZx++H85ktteo242NGVuvCfZvL7gXYLnjmmEo
	 Vzq8sdBkNZXrQP+EURUv6fjvptiZ1ZVnF1asc6BlDUH4DoxkOk7f3yr8D3GbB71NZ/6LZ
	 p5ZZATxK/XYqKGgXwhZTDD6N6Z1lytDgElWrzgDepq7cc8mCInItHAMiwVmuUTFPipcvC
	 eWRvclurCZkQ2AAUkv9Kmkf+sOhi8/BAhanQMeLhWdPAU3hdyhcbUSTjtCG1vDkY10Mkc
	 /r8V6SDkwJaDKGGFOJew/9bj64o6PERhTgr2K6ZN9g5CUrBoAuFG1yLP4ng7C55xi3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="We/SOKYP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D68C606A323
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 00:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=We/SOKYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5D01F008A0
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 00:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796171973;
	bh=723IRzbwLwGQ5Dr29KTHLlPdY86RpZsyGfKPB2xA4tE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=We/SOKYPwxAPvyf9pixCyySgGkHufQ1JTSWtC21wPlpzDTF6ip5G3sbbsJcz1uHBa
	 9DIfkHp/8VpoHgC1ViqKpRGFR2fY1zgdQNb5mhXAPzvC8qipSJp20cwy67EJh42gWO
	 b2gaybg8B1bwTO4ffaFxwPB3b6Fsli68FviRUWiAFxVK1XLbhP0URhL9JFKZz59vby
	 8Vitn0kkuxhDYh18x4N+udVfwrgFneq4NcM9ocpIFz4xyrMOZ4WF7AkzXQpJRa341J
	 Zs6xqj53LtiCnptPho/3vK73Zuksj7mvqgsyRYCEL3qXr/T5NeKfgROm41WcdTjd1z
	 O8/gRX7ZW4t7Q==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2192818766b.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 16:39:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFifqNNCFgSa7v04aC0S+SFHgbGzXPm1wGx64dQT53St5yAgCTitO2Om3lpX4Zhj8YjyuM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B6bH3Zg9EzM3T+Va6rWo8i/PF4IjTFvaJpfEgNetu825OrJuZ
	eTzy4euDfGOf9b0cnxpEisR0AoY1bByafpbmCXRkV7374JgMo2G07Npvqq/KVrYqmCQYgxhrXdU
	I+T/js1gHxWqZJfvxRLh6Uc7VNF/kT6Y=
X-Received: by 2002:a17:907:b053:20b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c513acaefdfmr2167646666b.41.1796171972224; Tue, 01 Dec 2026
 16:39:32 -0800 (PST)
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
 <aw9eywBC7BaplLV0@seanjc-mac.roam.internal>
In-Reply-To: <aw9eywBC7BaplLV0@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 16:39:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOViigS986ZwYKFgurRxTBNbYw3CAFuasm=bQaFOGiggA@mail.gmail.com>
X-Gm-Features: Aa3M54o7ntMkmJpsFnMOo_2nfv6mZrcSTXysJfY82himzin3xsF5yjnLzzgz_mE
Message-ID: <CAO9r8zOViigS986ZwYKFgurRxTBNbYw3CAFuasm=bQaFOGiggA@mail.gmail.com>
Subject: Re: [PATCH 1/2] perf/x86: Prevent races between NMIs and switching LVTPC
To: Sean Christopherson <seanjc@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:57=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> > perf_event_nmi_handler() checks guest_lvtpc_loaded to skip handling NMI=
s
> > and unmasking LVTPC on Intel (as it is automasked by hardware on PMI).
> > However, when loading the guest LVTPC, perf_load_guest_lvtpc() updates
> > APIC_LVTPC before setting guest_lvtpc_loaded. If an NMI arrives in
> > between, perf_event_nmi_handler() will observe !guest_lvtpc_loaded and
> > proceed.
> >
> > On Intel, the NMI handler will unconditionally write APIC_LVTPC to
>
> Unconditionally writing APIC_LVTCP is fine.  The issue is specifically th=
at
> it does a straight write, not a read-modify-write operation.  That's kind=
a
> sorta mentioned below, but it really should be the focus of the changelog=
.

Ack, will clarify in the next version.

>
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
> > +      * arriving in between will unconditionally write APIC_DM_NMI to
> > +      * APIC_LVTPC on Intel, clobbering the guest's mediated PMI vecto=
r.
> > +      */
> > +     this_cpu_write(guest_lvtpc_loaded, true);
> > +     barrier();
>
> I doubt the barrier() is necessary, though it doesn't harm anything eithe=
r.  WRMSR
> (for x2APIC) and MMIO accesses (xAPIC) are both volatile asm().

I was on the fence, so I thought I'd include it and see what others
think. I am fine either way.

>
> >       apic_write(APIC_LVTPC,
> >                  APIC_DM_FIXED | PERF_GUEST_MEDIATED_PMI_VECTOR | maske=
d);
> > -     this_cpu_write(guest_lvtpc_loaded, true);
> >  }
> >  EXPORT_SYMBOL_FOR_KVM(perf_load_guest_lvtpc);
