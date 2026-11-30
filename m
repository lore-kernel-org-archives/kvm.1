Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049516;
	b=u9yBqxYIiO4ARHHxuEj1VjjZCcMKofUoqv8Aws5SwDobLcAO2aDzMzlsdlpUQ5CGED4D
	 0EeBOfoi5zzNdTGwsMtRGp5rXUjcs8NZoanoeWtXzgfrBYiHqJC2H3Bm8nbsmcM6lUQt9
	 JGkNdxfxb3Pt5gfvwl570ZmsjJs3sJ1yPbu5qa/Z2jW2CBONKg84tAnJPUb+4CioFhBRR
	 VkXndkeMjlsVY6F3whbdH7yQ6Kx5BvIzCgTTF+dJnXDMYlltXf+lkaGqBXlfGXT4xHE7N
	 0aPhqbNdo5at9eodJ1p3pBQEb1Duoc0qBQWVNPafS7LQUqqwM/IiQH7u6CO5CeGoJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049516;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yvqvqVH6z+Hr2fyKT4Ta0Gdy+KgDJTXOFAlDpCadPgs=;
	b=WJnOBmQF+ubGIIrprCDui1abgpmZLKY+qMnzONDPZ3oGrHfO1QEL5qF6ESFavTJ1xaa1
	 FLlUKA10glubvnwFaaFgmF3i+f8/s/y8t/VA35qegXxg7gMcmQ1XL2lcptsbr3puokmT7
	 1lhHzqe9g2c1x6aCDFICO5Bep7X+QUJGLA4Diy/rPFan8psRQFiokcSOBP+k3g9Gwd7J2
	 oDHHe5Ck5qvetSUvY4NPP9jC/zcrcfia9sIKuaVW/Dy6G0zhprE/41GL3XL8bI1w1oYVU
	 +701z5ruG2qjGHpy7Bdt/1mO7UD+ZsBAGV9Z8sde8RvNELqGWhPYATp8lAY0EoyJ8hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjgkoO9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CE2606A338
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjgkoO9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4CF31F00899
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049515;
	bh=yvqvqVH6z+Hr2fyKT4Ta0Gdy+KgDJTXOFAlDpCadPgs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UjgkoO9V11xQY/vImTz8sDaYudmN87gUUo1bEHRJ38AxLgmeZhzUwiEG68gu4jn3H
	 4zbsBAMmYHmxNWkPYqMmbzU5Lwda7X7Urvy/jAwPPswBQtNHe9oA20dGtygKrp83Tk
	 Bg2eUtsPG5vXY1R2jpSitvnAo3GljvE8fDDovjXhSYimrnz1qtPMK9gl6RpDkXjrLa
	 1POLcnVl2rGbx+VauqimlknvsmY5faUmMr1jsYLPZi5G6YxCKTwI6VoC8NPOZAcKzi
	 HN4uKxUWyeiV+wPHKg7NsardZ8790vALOIcjyIWApX+z0MX10YR7ewQDXpPDvbWjJb
	 ryLcyQRvO0jIg==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94965745d92so1041048485a.2
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 06:38:35 -0800 (PST)
X-Gm-Message-State: APuU4Z/xyMpohMagkbokSmevCowvXrw9kcEM7jsrCiFXuh/CM0+Mb+Qr
	pW0U3+/T4SREO+NwYDJZCKONQfbMW84znKQFq3G9Fi4ieC+HPXBW3/Tg7Zl7Zra31fe0wyPWmJN
	wvbRhcWnUyRXOYjX5If3unJfyDOGxbYs=
X-Received: by 2002:a05:620a:1b8c:b0:949:7920:9d09 with SMTP id
 af79cd13be357-949ba99fdd3mr6101532785a.35.1796049515153; Mon, 30 Nov 2026
 06:38:35 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118133741.1185904-1-manuel.andreas@tum.de>
 <CAO9r8zO480eWUqDA6a-4P_tKv2D9Bd5tKNdG79uUBAVtmT15aw@mail.gmail.com> <3aa3966f-3fc5-423e-b44f-007a5db2acc7@tum.de>
In-Reply-To: <3aa3966f-3fc5-423e-b44f-007a5db2acc7@tum.de>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 30 Nov 2026 06:38:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPvuiwH2o5CL3bvuKUeiNkedYmrOmpk99+LTKLegf70Yg@mail.gmail.com>
X-Gm-Features: Aa3M54quWw2oCTTPhN5tVci_rzsrMVSMWhRh_q3y03nOhgPctL8ZuHXoSICMGeM
Message-ID: <CAO9r8zPvuiwH2o5CL3bvuKUeiNkedYmrOmpk99+LTKLegf70Yg@mail.gmail.com>
Subject: Re: [PATCH] KVM: nSVM: Reject EVENTINJ of #BR/#OF into a 64-bit L2
To: Manuel Andreas <manuel.andreas@tum.de>
Cc: kvm@vger.kernel.org, seanjc@google.com, pbonzini@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:25=E2=80=AFAM Manuel Andreas <manuel.andreas@tum.=
de> wrote:
>
> On 11/25/26 22:17, Yosry Ahmed wrote:
> > On Wed, Nov 18, 2026 at 5:38=E2=80=AFAM Manuel Andreas <manuel.andreas@=
tum.de> wrote:
> >>
> >> nested_svm_event_inj_valid_exept() treats BR_VECTOR and OF_VECTOR as
> >> unconditionally valid for TYPE=3D3 (exception) injection.  However, th=
e APM
> >> (Vol 2, 15.20) states that injecting an event that is impossible for t=
he
> >> guest mode, e.g. #BR into a guest in 64-bit mode, makes VMRUN fail wit=
h
> >> VMEXIT_INVALID.  BOUND and INTO are both invalid in 64-bit mode.
> >>
> >> Because the check depends on both the control area (EVENTINJ) and the =
save
> >> area (EFER/CR0/CS), add it to nested_svm_check_cached_vmcb12(), which =
covers
> >> both nested VMRUN and RSM, rather than to nested_vmcb_check_controls()=
.
> >>
> >> Fixes: 7e79f71bca5c ("KVM: nSVM: Add missing consistency check for EVE=
NTINJ")
> >> Signed-off-by: Manuel Andreas <manuel.andreas@tum.de>
> >> ---
> >>  arch/x86/kvm/svm/nested.c | 32 ++++++++++++++++++++++++++++++++
> >>  1 file changed, 32 insertions(+)
> >>
> >> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> >> index 1cecb82702e2..c69d334e3c3c 100644
> >> --- a/arch/x86/kvm/svm/nested.c
> >> +++ b/arch/x86/kvm/svm/nested.c
> >> @@ -378,6 +378,8 @@ static bool nested_svm_event_inj_valid_exept(struc=
t kvm_vcpu *vcpu, u8 vector)
> >>   * set and:
> >>   * - The type of event_inj is not one of the defined values.
> >>   * - The type is SVM_EVTINJ_TYPE_EXEPT, but the vector is not a valid=
 exception.
> >> + * - The event is impossible in the guest's mode. However this depend=
s on
> >> + *   save state, see nested_svm_check_event_inj_mode().
> >>   */
> >>  static bool nested_svm_check_event_inj(struct kvm_vcpu *vcpu, u32 eve=
nt_inj)
> >>  {
> >> @@ -398,6 +400,31 @@ static bool nested_svm_check_event_inj(struct kvm=
_vcpu *vcpu, u32 event_inj)
> >>         return true;
> >>  }
> >>
> >> +/*
> >> + * #BR and #OF are invalid in 64-bit mode, but not in compatibility m=
ode,
> >> + * hence the CS.L check. VMRUN ignores EFER.LMA and derives
> >> + * long mode from EFER.LME, CR0.PG and CR4.PAE, so do the same.
> >> + */
> >> +static bool nested_svm_check_event_inj_mode(u32 event_inj,
> >> +                                           struct vmcb_save_area_cach=
ed *save)
> >> +{
> >> +       u32 type =3D event_inj & SVM_EVTINJ_TYPE_MASK;
> >> +       u8 vector =3D event_inj & SVM_EVTINJ_VEC_MASK;
> >> +
> >> +       if (!(event_inj & SVM_EVTINJ_VALID))
> >> +               return true;
> >> +
> >> +       if (!((save->efer & EFER_LME) && (save->cr0 & X86_CR0_PG) &&
> >> +            (save->cr4 & X86_CR4_PAE) && (save->cs.attrib & SVM_SELEC=
TOR_L_MASK)))
> >
> > Why not check these conditions in nested_svm_event_inj_valid_exept()
> > for BR_VECTOR and OF_VECTOR?
> >
> Thanks for your response!
> As it stands now, we cannot perform the check there since it needs both c=
ontrol
> and save state, and we explicitly don't pass save state to
> nested_vmcb_check_controls(). I documented this in nested_svm_check_event=
_inj().
>
> Obviously, we could change this and pass save state to
> nested_vmcb_check_controls() and then forward it to
> nested_svm_check_event_inj(), but I figured this was an explicit design d=
ecision.

Actually I think silently using the cached save area (i.e.
svm->nested.save) is wrong. On the nested VMRUN path, it establishes a
subtle dependency on updating the cached save area happening before
nested_vmcb_check_controls(), which is the case today but without an
explicit parameter it's easy to miss the dependency.

On the restore path (i.e. KVM_SET_NESTED_STATE), it's more complicated
and I think the code is wrong. I don't think the cached save area is
up-to-date at this point. I think the source of truth is vmcb02.

One way to fix this would be to introduce a boolean like check_gpat in
nested_vmcb_check_save(), together with the save area. Another way
would be to use the fields from vmcb02 in the restore path, which
depends on restoring SREGS before NESTED_STATE (which is kinda already
implicitly the case but not explicitly?).

Both options are not great imo.. not sure if it's worth it. What
practical problem are we trying to fix aside from KVM generally trying
to do consistency checks in SW rather than letting a HW VMRUN fail?
