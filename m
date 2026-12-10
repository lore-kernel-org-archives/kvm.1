Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928953;
	b=uMWNBGMZqjr4lvwXvJtcJiclfIR39dWj8sd0x8fd8TvVDBWSVk/56gmwUvTKvlQY5I7x
	 r1gL34M0UZgtLeRQjUORD2R9E+fzbOMdn9nDafK+2Pquj+z5bP46P4lS5Ck11vHpksUuW
	 k4ZZV7Ianmx1lJZ6gZ5dO92Gsmp3Dd0rz8iqutOgiIOzGbUNpHwhCp7mf7bOxSSPvZCpx
	 oJXHYQAEKqEEU3rSJAPlw2ytsjcRknJGt+/hN+Cu0weuMWZG6V4AblBJZzl4nUTrnGHJ0
	 y171VgsZCsfepdp4z59+LM2Wk7PCWn+n+reVHmsANMMIho702TACCWlbgtY+xxjOFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928953;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=icTqaNNXSYpgRKZBnfUrgdBSc5tkKl0xd4DHY0t5U5o=;
	b=AWkewaPXHqbwGfkhRPjr3gudB6MWz8hX3gKIBQJOruKkIkdP2NlUXiyVStLJtfBLI7Fg
	 RAJSuBWAT3FT4z6KxOGCdngFoZWeZxoYkm/DSh/fW5JQseJQ5AaMIKdDZt57OSwdIawgZ
	 XwlViDI5NCBugxLpdsRBFZIYwoKdQsB8079DL04rCTXWzyxgquBuXglRnE4nVakrygmGx
	 nnblKZWBpQ9qpAr03vX4YNdgDE4fqaXBCOAV4P2Sgz8aR46JAIxB4IOYJSjP14EiORIn3
	 kc3lUdEQEpaHGShqpaM5V8pQFp5t932vArcjCqj59+BmlONPsCjnvk4s/zPiqrTBYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpsolez5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480AC606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpsolez5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB731F00A13
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 18:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928953;
	bh=icTqaNNXSYpgRKZBnfUrgdBSc5tkKl0xd4DHY0t5U5o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jpsolez5WoVapf/rfQe04PGrZagsCbVMjQN2ao6pqX4A12qYDyspZ9xjAORHj1ww/
	 0UCuVUrh01jIvgymdhP0G8waIogqSt/+ANevDzH9HFMKRY3c25ljy5UQp6fQ63/UTH
	 FhHgjkZdyEhqlhQVWn/Fx6CWI7IkNNWXAfALjD0sSeM761YbnRPiB5JgGF8PObYA2R
	 nxNrPfbYofKigM9f1foed3T/nZFQg4Sov6UtV99c3EGM7VijjA3hpxRG5gcGSOUgMh
	 XfMmS39Vk/HVEEZvOtap4OGIE/2fAk0Zc3II8n6je88eXyqxLShfFEe+lytGQjJGk6
	 bsti8Ck1xXy0Q==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so64886a12.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 10:55:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnnymU2LqXRDRK30lJVC4SK65kBG0J8AYYmkNR/6A4MkiVFqBX8pD5gBCrle4y0VVbzuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk9hX3GO3yGbcAFFQEM96SqOjYAlll5k8XMKqISeWxuZhzOXS/
	3g3GrT7mWFPPzU6Sp9KYfakOTZbI+byRZg94L9yZCgeX8qaWbhpGMxHLLxHxWOTN+xYyJtxgqyt
	CbgUA3txtXuLXYay3u7VxVO1aqkGt6SI=
X-Received: by 2002:a17:907:d1a:b0:c55:8c17:379c with SMTP id
 a640c23a62f3a-c55d0cfdcd4mr13565166b.2.1796928951922; Thu, 10 Dec 2026
 10:55:51 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
 <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal> <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
 <axrzv-nJrtZIxGQg@seanjc-mac.roam.internal>
In-Reply-To: <axrzv-nJrtZIxGQg@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 10:55:39 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMX4WEjYGQq9zFMmyv68vO6FYNUViwAbCPv+FPh17nNCQ@mail.gmail.com>
X-Gm-Features: Aa3M54r9mP73ucME0kDc2AEsOiMBj8OUfcHzeV3_lyM1YKEJp3wDL3NTatp5Jk8
Message-ID: <CAO9r8zMX4WEjYGQq9zFMmyv68vO6FYNUViwAbCPv+FPh17nNCQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:47=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
>
> On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> > On Thu, Dec 10, 2026 at 9:26=E2=80=AFAM Sean Christopherson <seanjc@goo=
gle.com> wrote:
> > > > at me for how awful I am for clearing sev_vmcbs[] redundantly for
> > > > every single vCPU being destroyed. I thought about it for a bit, an=
d
> > > > naturally made the decision that you wouldn't agree with (as usual)=
.
> > > >
> > > > It is an optimization, but it fixes a "regression" introduced by th=
is
> > > > patch, which is why I didn't add it separately. Previously
> > > > sev_asid_free() was called once per VM and cleared sev->vmcbs[asid]=
 on
> > > > all pCPUs.
> > >
> > > > Now, it's called on every vCPU destruction
> > >
> > > Why?  I don't understand why the fix isn't:
> >
> > I think there's a window where the VMCB is freed but sev_vmcbs[]
> > didn't clear the pointer yet, and if the freed page is re-allocated as
> > a VMCB it can miss an ASID flush in the meantime. This can only happen
> > if the ASID is the same, so potentially with mirroring or something
> > like that. Maybe VM#1 is mirrored by VM#2, VM#1 gets destroyed while
> > VM#2 is being mirrored again? I don't understand SEV enough to know
> > what is possible. I do it on vCPU freed because that's when the VMCB
> > is freed and can be reused.
> >
> > New mirrors should flush on the first VMRUN as last_vmentry_cpu =3D -1,
> > and new migrations should be handled by the new call in
> > sev_migrate_from(). So maybe it's safe to just do it once in
> > sev_vm_destroy().
>
> Oh.  I see.  The issue is that mirror VMs don't own the ASID and so the A=
SID
> (owned by the VM  being mirrored) can outlive vCPUs.  The flaw with hooki=
ng
> .vm_destroy() is that it runs after vCPUs are destroyed.
>
> Hook .vm_pre_destroy() and nuke the ASID there, problem solved.

I didn't know we had that, that's neat. I had convinced myself that
it's fine to leave them dangling between vCPU destruction and VM
destruction, but this much better. Thanks!
