Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050494;
	b=tfQ/wjSYeyuYSseYHkEsw+QJaQtjdZU6IJ3T9hUn881vZ2MUVKWhFhqE2iQiNt7Toz0B
	 eyz+P91BEBD9FLDBV6pccXgMX4hU8gh/luvhDfRYucqXn1MPFIhnsFNZmDWMSdi2o2TEs
	 D5KLhWTf1dLqT+KAtXwmSLnC+I1Y5ekNI7dqmo7/+GJXDqOskUS7g6JYh7/vC4L87h9Cd
	 guBRPllWeV4P192G1Jce7txeizcYfI2n89w0C7BFRrGJljp+hxLsLVfPX/l+nHCnwpDgM
	 3FbA5DGpEM4UrfaVrcTj6pKiGZDFP3bz/VW/V4rywBpwqvkkvvuzJyap6ploIX74oMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050494;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SUCHMeg6h+jzumvKSM4D/vB6qIR2VKnrhAt1EWaj+Gs=;
	b=pP65N7ESnfm1QInjgZfGNYbyn4ipI0gdbN/Pro1EKZrwiTOCGjJWSkkjr8XmCQqjTCOz
	 pAkK99VtrJfxmUm2Cc1+OLiE1I+5xtm9T3Nw5HrVv1uL/4reeqZf+cIn8Y/uRw7aL6v+Q
	 z48F9FszSPffwYmRbJHMX0QeY0zCOKy3BUlyGMnbTY03wlbsJhKPKC/C5GzrhAMDPzqaf
	 1ANbAv5t0mMPcLMsWBpZ9buP6AiVjR8K6IAkU1yaV3z9Ki360bB+X5JniOJFxhUfNZ6XE
	 9yQzKYim6VKxA6FztLUnqCJgzX29/s0nGeOOgyxGj/wTABSFH+ZCARswk2bNloFde5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxL1k9Be;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F3B606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxL1k9Be
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7004B1F00899
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050494;
	bh=SUCHMeg6h+jzumvKSM4D/vB6qIR2VKnrhAt1EWaj+Gs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LxL1k9BeV6nCgjE4LXkb5Iav3qXTpcqBnv00yzzdnQGAC0B4p8TTwP3IDU2BNPCs5
	 hPUMosfLhwqTz/s8XAADkpOFYm10LvU3lCsBiWQEyvL/D1ZqJmzmYkZivceWkUCOsu
	 meFiJdKx4m+ez3LDS0wUgEpE38Bq1qlwe6HN1cBXy6coo5dSXnIFqcfWMyhv69kex/
	 PMgZTRi0jwdT26bpg2LFpo8nHD75p0JiaRjXx2TdmDh1MxkLEpGv6rrPIa1yj/2BbQ
	 r6VvP6n7p02hSCO14RwO5F2HEkSt0HwdnAk4Ud2WTECxIRYc3DjNyYjjqp+7jQ16wo
	 mTtEAQagJ7e3g==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50e26763a4so801110066b.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 06:54:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGfHDk3iaHxTnVgOd0e7u+RIObpHS4HOgwpAFPMZMo26XK2PlPJwNWUDKta5i1GI8Tb2IA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0rJgwNPij/g0CMsKdmXkrtU1coDQlpH4Zow5QZF+FjEHmllyP
	C28L1k12C7HA58drMx0YoxdxxzZNFJvfoA15VXXru1eGnobfty48e0bjpAUGoGT0sl6Yjs6HwE0
	HlNA6P7OKoddOQDpYKAmKcTEWACfVlkM=
X-Received: by 2002:a17:907:a4cb:b0:c4d:31cd:9dec with SMTP id
 a640c23a62f3a-c513ab266e1mr2710181066b.30.1796050493389; Mon, 30 Nov 2026
 06:54:53 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260428133524.3628482-1-imammedo@redhat.com> <20260428133524.3628482-3-imammedo@redhat.com>
 <asSgCLgeSCKh33_n@google.com> <CAO9r8zN_6afHGXu0rN4zZVuwn63eH=tbsnsKu1+CG8mUrRQeNA@mail.gmail.com>
 <20261124142054.65a8a45c@imammedo>
In-Reply-To: <20261124142054.65a8a45c@imammedo>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 30 Nov 2026 06:54:41 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOG5L=pgGVtF3aB-T6wZFWwu6oiOW9RGJdrEWCgPOXTVw@mail.gmail.com>
X-Gm-Features: Aa3M54qlerMSYYunrTbs0FTb5eHwj4-TXPiaHLQnPMp8hhJgJAYDDowzcMWIWjg
Message-ID: <CAO9r8zOG5L=pgGVtF3aB-T6wZFWwu6oiOW9RGJdrEWCgPOXTVw@mail.gmail.com>
Subject: Re: [kvm-unit-tests PATCH 2/2] x86/apic: add retry logic to test_apic_change_mode
To: Igor Mammedov <imammedo@redhat.com>
Cc: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, pbonzini@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 5:21=E2=80=AFAM Igor Mammedov <imammedo@redhat.com>=
 wrote:
>
> On Mon, 23 Nov 2026 12:12:00 -0800
> Yosry Ahmed <yosry@kernel.org> wrote:
>
> > On Tue, Oct 6, 2026 at 12:15=E2=80=AFAM Sean Christopherson <seanjc@goo=
gle.com> wrote:
> > >
> > > On Tue, Apr 28, 2026, Igor Mammedov wrote:
> > > > The APIC timer runs at wall clock time under KVM. If vCPU is stalle=
d for
> > > > long enough, timer can expire before the guest reads TMCCT or tick =
well
> > > > past expected values, causing various false test failures [1].
> > > >
> > > > Add retry attempts with increasing timer period (10ms, 60ms, 700ms)
> > > > if any test fails, to handle spurious failures due to vCPU stalls.
> > > >
> > > > 1) Failures we sometimes observe in CI are:
> > > >   "FAIL: TMCCT should have a non-zero value"
> > > >   "FAIL: TMCCT should be reset to the initial-count"
> > > >   "FAIL: TMCCT should not be reset to TMICT value"
> > > > Seen on both Intel and AMD hosts.
> > > >
> > > > PS:
> > > > on most test runs, test completes fine on the 1st iteration.
> > > > The patch would affect only failure path which will be slowed down
> > > > due to retries but still fail if there is a bug with benefit of
> > > > getting rid of false positives caused by vCPU stalls.
> > > >
> > > > PS2:
> > > > Number of tries and tmict delta comes from analyzing vcpu stalls
> > > > on heavily overcommited Haswell host with test being bounced betwee=
n
> > > > 2 sockets.
> > > > Typically 2nd iteration (60ms) is enough to get rid of
> > > > false positives.
> > >
> > > Blech.  I would rather rework the testcases to simply not be flaky.  =
I don't see
> > > any value in waiting for the TMCCT to be half of TMICT; just validate=
 that it
> > > counts down across switches, and that it can wrap in PERIODIC but not=
 in ONESHOT.
> > > We have a KVM selftest to validate the timer counts at the correct ra=
te, so just
> > > validate the core functionality here.
> > >
> > > E.g. roughly something like this?
> >
> > Igor/Sean, do you intend to send a new version? I am running into the
> > same problem when running the test in a VM (i.e. nested).
>
> It's on my TODO list

Thanks for the update! Please CC me when you send it!
