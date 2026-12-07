Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685782;
	b=ttNNuu5mGUKyTTu8L3cYi1gmNylQOjN/kuXWdlQCBQDbjzangoak+dNLxBAtjFhG51Ar
	 yNr/cgodrA0vr1f7+85GCzOYcj7xMPXLfEyx8c8HEXzaBLzmRn64ShHbzth5PvktbwYwD
	 mxG/0Mst9A7l4KDkCB5NAjt3zrXZVsW9dg9DEsqvFhYsJdiqlHfZOfpyKsMkdPfE2ocem
	 mUPyRyeTEa8B7qyWQFCCFyH6sCvFor9dD3V+Wf9EUsgJjL/IjJvbfGGMzTqvMr+F+wiBi
	 sionth9W8mh82DRQNZg8wr6roNMKVO6eBvVan82V2apCq2FZfSQzUGfHOOoFlbz/J+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685782;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QJcy/j4wL3go1PCaHpgqt9nUqkmgWZM3IqteImXV/vU=;
	b=0UUz8+XPl/iklCgV1Fv1YVh3apjDB+PVsq/fEWoPGX7kp5iQT4l8PG98F48d7bZvwA0f
	 Dli1mE+Qt0LlLWdFMmojmdxjkYI1K7yISWuoRQHj+G2f3YO58tZ5FPyZAcDGkOZeJ0cwi
	 YoPU2ePwZguwdcEodH/TLIYBGoEqGq5lMBSzVjF/melWQ7gqMj5FT3EjcvFcU/XN2I46M
	 BB4BRMSEYUEe2R6aLrheGYJH9ZRsaQ2nKY+VINvcyo+939CRyA1fQCkHpJuK6rqVhryhy
	 NQa32+8v3nYUW9V59j9mR+U5Mr1R/ROq9tGYQBw9X1noy74nX7AtLUMUePkkgVjzQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0M5yz48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412F7606A32F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 23:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0M5yz48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2D71F00936
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 23:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685781;
	bh=QJcy/j4wL3go1PCaHpgqt9nUqkmgWZM3IqteImXV/vU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=F0M5yz48lhm7L/R5IMa+2vgXSEyn4jl7hPGstgNM7pDHqOXAo/WYQxyw2owwS0pAu
	 s3OqU4cVNlP2LgT3ZXE33XMIqdqWpLihdFdzud8IwQQcZb2//Uj2qlDPyxu050rbNI
	 6ulcY5hiVP+C19z9Mnkl7hcPaSYSWLMYXwYY0O+4scLc+RCCEOcBfhhwNSXHNjXAjU
	 yj6Htslh73Ks11q5Nu8mIoUO4A6NF/QR1vLrUtASzsy2YNYwIFPt7yLmh9yDeED+6h
	 bV6623FhxumndCJct1CEZgP+UJWmtBeIwAMir3pa4qOhWBvff+sKVHOakZISNyAFAA
	 6SbLOTEn+S/bA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso635972766b.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 15:23:01 -0800 (PST)
X-Gm-Message-State: APuU4Z8L6sslTuU8NBT8gS+E8yOtKpcQPiVp/POs+PJRc7ocJIOYLa1j
	vZmUPX4SLmTKGPS7IDQN9gOCm8KnX9NTS78TB0oCelXMhXhNyffQrq2/CAan/pdnlu+dMHs8aYr
	3tlls2chPVOOAvyC8+GQre6moDAqRgUs=
X-Received: by 2002:a17:907:e8f:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c52624e5516mr805198966b.9.1796685780781; Mon, 07 Dec 2026
 15:23:00 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207225442.1954184-1-yosry@kernel.org> <20261207225442.1954184-2-yosry@kernel.org>
 <sashiko-outbox-255370@kernel.org>
In-Reply-To: <sashiko-outbox-255370@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 7 Dec 2026 15:22:46 -0800
X-Gmail-Original-Message-ID: <CAO9r8zODv_eAeouzfTV352o=-VPF96gTb8aDJNVzGbyxjGZfSw@mail.gmail.com>
X-Gm-Features: Aa3M54rHStSBYaV4j9LHDtQ6SGPEDCaYWQavHTWbt6IncPXeaqkTyIg_adhOqu8
Message-ID: <CAO9r8zODv_eAeouzfTV352o=-VPF96gTb8aDJNVzGbyxjGZfSw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] KVM: SVM: Always enable LBR virtualization for
 SEV-ES guests
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: SVM: stale deferred LBRV comments in SEV-ES and SNP VMSA
>   launch paths
> --
>
> commit 2e5495f86b8c8c2d62d27cf1449816bc3865eb21
> Author: Yosry Ahmed <yosry@kernel.org>
>
> KVM: SVM: Always enable LBR virtualization for SEV-ES guests
>
> This commit makes svm_need_lbr_virtualization() unconditionally return
> true for SEV-ES guests so that LBR virtualization is never disabled on
> MSR_IA32_DEBUGCTLMSR updates before guest_state_protected is set.
>
> Link: https://lore.kernel.org/kvm/sashiko-outbox-250898@kernel.org/
>
> > diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> > index 3a1ddd762d58f..2f59e61918316 100644
> > --- a/arch/x86/kvm/svm/svm.c
> > +++ b/arch/x86/kvm/svm/svm.c
> > @@ -883,6 +883,9 @@ static bool svm_need_lbr_virtualization(struct kvm_=
vcpu *vcpu)
> >  {
> >       struct vcpu_svm *svm =3D to_svm(vcpu);
> >
> > +     if (is_sev_es_guest(vcpu))
> > +             return true;
>
> [Severity: Low]
> Should the comments above svm_enable_lbrv() in __sev_launch_update_vmsa()
> and snp_launch_update_vmsa() in arch/x86/kvm/svm/sev.c also be updated?
>
> Both comments state that LBR virtualization is deferred until after
> guest_state_protected is set because KVM_SET_MSRS can toggle LBRV on
> MSR_IA32_DEBUGCTLMSR writes before then.  With this change, KVM_SET_MSRS
> can no longer disable LBRV for SEV-ES or SNP guests, making that stale.

I think more cleanups can be done in those paths now, maybe even move
LBRV enabling from that path, but I would much rather someone who
actually understands SEV look into this.
