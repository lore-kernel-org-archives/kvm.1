Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798841385;
	b=VWK8BvL/sUa55xv+/7MX7SNiouBAMQ4jwCGmfTkOQzkrgL1YUOovdK7rnNXxnkVVbnAu
	 vKV9+SFbK0HHYGQojyYsgmVd12SbwKJ950iTJhlN67ixbjIbj3noFz+wjbXgkftcrObUH
	 RVdDSZKc07qs9nnkFY83Bo5ZP2p4Hcp9faVXvNBZWjtNk/3Yl+J2oKjwJv7qF2HCErsv6
	 4CkhXSrSLWT8hOfIgNDqdK+vhAq4sYKjfsJxDyMPaxeB24ZHIneUwtPZxNB4FlA1nFcIl
	 Zla7fDoVjvSfiwEz1zJinK01NWIJGYYKOS/azPWUsPTKquMOoNEB1DmGrW9Rn8Wjmcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LjLe6a/a8iFkw76qVuyh/9kbmtTYiyOuN9qzIEYeg/4=;
	b=qXMt+UT0mSumiBcIlj0JIx1Hg6BC6yq5fha/fXHIppTXvt9hjl7vpmgNX5zsylb6dxKW
	 ULvTSOieafT6u3tY5KSlurENs0EQ3wGLV3qjVYiV4BBqvJf3304VcY5RCa1Oy18Qf44mR
	 t127L/lnvkWoCSqQQTOWNsV3EZvOWfxkJJ/N1ta7pAES8e+M5KA7fkzSLXM60+3qTeXmz
	 0wl/YduRnVwgmNn40aHFJkQkVOCLkoCpsrV1VF78+DErLWB9kEDT+Aef6REgHAUbvboZj
	 KkvBrwwnzSUkW1S/t76v08YXhyL6x0LkXmzaRy30cL9ZC7I4VfDUo4xAiEsfBovjx2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/mvUs5R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC47606A683
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 22:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/mvUs5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC8F1F000C4;
	Fri,  1 Jan 2027 22:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841385;
	bh=LjLe6a/a8iFkw76qVuyh/9kbmtTYiyOuN9qzIEYeg/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C/mvUs5RNgW9Ik3XUA2CvGpmfuKLwW3vitVLQEnKUFE/eVvCh3ZKNUWL5aKP265EJ
	 Z8x0BtVPCGWmAWYS0JBN0C7e1svfySa+nIjvjBJJvlkVMOS08h5zPio1UvWRHKBOds
	 O4tfineVZAumrGAFsDlB02I7esDtlAHJIu1WbN4JdwfZMj55IwWripVKdK/Pk5dqae
	 s2+CBUhbNYx9F91aW3bNWhv8QB336uofujHgBsYoyxuKiEr5zotGqTS1jsb4DTHBqi
	 UVoUpshlSgLIs0NydLXQiS+DBQVpagGTuadv/FgxmhQOIs28Mtc6qzmCpT49mUYpqa
	 9gYYv50zIGSsQ==
Message-ID: <sashiko-outbox-295055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] x86/kvm/i8254: Fix kvm pit one-shot mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Zammit" <damien@zamaudio.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20270101215357.283295-1-damien@zamaudio.com>
References: <20261229073325.230206-1-damien@zamaudio.com>
 <20270101215357.283295-1-damien@zamaudio.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 22:09:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] x86/kvm: overloading count_load_time =3D 0 breaks PIT restore
  and reads
- [Medium] x86/kvm: pit_load_count() aborts active Mode 1 one-shot on
  count reload
- [Medium] x86/kvm: pit_ioport_write() leaves OUT low on Mode 1 control
  word write
- [Low] x86/kvm: inaccurate Mode 5 comment in pit_load_count()
- [Low] x86/kvm: missing Fixes trailer for commit 7837699fa6d7
- [Low] KVM: x86: pit_get_out() returns LOW for channel 0 mode 1 when
  period is zero
--

commit 5130c213d9c3a57dbcf1f7b564de41c840bcc6df
Author: Damien Zammit <damien@zamaudio.com>

> x86/kvm/i8254: Fix kvm pit one-shot mode
>
> According to the original 8254 spec (1987), the one-shot
> output transitions from low to high at the end of the countdown.
> That is, while counting, the output should be low.
> This output logic is the same as for mode 0, so should be computed as suc=
h.
>
> Also, in one-shot mode, loading the timer value should not initiate the
> countdown until the gate has a rising edge.  Therefore, in mode 1,
> setting the .count_load_time to the start of boot (0) during pit_load_cou=
nt()
> has the desired effect of computing output for a pre-expired timer until =
gate
> triggers a countdown to start.
>
> Signed-off-by: Damien Zammit <damien@zamaudio.com>

[Severity: Low]
This is a bug fix for the in-kernel PIT one-shot mode.  Should it include:

  Fixes: 7837699fa6d7 ("KVM: In kernel PIT model")

> diff --git a/arch/x86/kvm/i8254.c b/arch/x86/kvm/i8254.c
> index 1982b0077ddda..332850ebaeecf 100644
> --- a/arch/x86/kvm/i8254.c
> +++ b/arch/x86/kvm/i8254.c
> @@ -151,10 +151,8 @@ static int pit_get_out(struct kvm_pit *pit, int chan=
nel)
>  	switch (c->mode) {
>  	default:
>  	case 0:
> -		out =3D (d >=3D c->count);
> -		break;
>  	case 1:
> -		out =3D (d < c->count);
> +		out =3D (d >=3D c->count);
>  		break;

[Severity: Medium]
Can flipping case 1 here leave the output low after a mode 1 control word
write?

Per the 8254 spec, writing a mode 1 control word to port 0x43 must drive the
output high immediately, before the count bytes are written.  In
pit_ioport_write(), switching s->mode to 1 leaves s->count_load_time
untouched, and pit_load_count() is not called until the full count write
completes.  Right after kvm_pit_reset() (which sets count =3D 0x10000 and
count_load_time =3D ktime_get()) or a recent timer run, polling the output =
via
port 0x61 bit 5 or Read-Back status in that window now sees d < c->count and
returns 0 instead of 1.

[Severity: Low]
What happens for channel 0 in mode 1 when ps->period is zero?

For channel 0, kpit_elapsed() calls __kpit_elapsed() instead of reading
count_load_time, and __kpit_elapsed() returns 0 whenever !ps->period (such =
as
after reset before a channel 0 timer is armed, or when
KVM_PIT_FLAGS_HPET_LEGACY makes create_pit_timer() return early).  Because
c->count is at least 1, pit_get_out(pit, 0) now evaluates 0 >=3D c->count a=
nd
returns 0 (low) instead of 1 (high) on Read-Back status.

[ ... ]

> @@ -378,7 +376,19 @@ static void pit_load_count(struct kvm_pit *pit, int =
channel, u32 val)
>  	ps->channels[channel].count =3D val;
> =20
>  	if (channel !=3D 0) {
> -		ps->channels[channel].count_load_time =3D ktime_get();
> +		if (ps->channels[channel].mode =3D=3D 1) {
> +			/*
> +			 * Don't start counting immediately for one-shot.
> +			 * Set the initial count_load_time to 0 so the output is computed on
> +			 * a pre-expired timer until the gate triggers it to start counting.
> +			 */
> +			ps->channels[channel].count_load_time =3D 0;

[Severity: Medium]
Does overloading count_load_time =3D 0 break PIT state restoration and coun=
ter
reads?

kvm_vm_ioctl_set_pit() and kvm_vm_ioctl_set_pit2() unconditionally call
kvm_pit_load_count() for all three channels.  Restoring a VM while channel 1
or 2 has an active mode 1 countdown now resets count_load_time to 0 and
immediately expires the timer, flipping the output high since gate is alrea=
dy
high.

There are three related issues with using 0 as a sentinel in count_load_tim=
e:

- kvm_vm_ioctl_get_pit() and kvm_vm_ioctl_get_pit2() copy count_load_time
  directly to userspace, where a synthetic 0 breaks VMMs expecting a
  CLOCK_MONOTONIC timestamp.
- kpit_elapsed() subtracts count_load_time from ktime_get() without checking
  for 0, so pit_get_out() returns 0 instead of 1 when host uptime is shorter
  than the programmed count (the first ~55 ms after boot for 0x10000, or up
  to ~1 hour for an unclamped u32 count from KVM_SET_PIT2).
- pit_get_count() uses the same kpit_elapsed(), so an untriggered mode 1
  channel appears to count down from host boot time and exposes the low 16
  bits of host monotonic PIT ticks to the guest.

Tracking whether a mode 1 channel is awaiting a gate trigger in separate
internal state, while preserving active countdowns across state restore,
would avoid these problems.

[Severity: Medium]
Will writing a new count while a mode 1 one-shot is running abort the active
pulse?

Per the 8254 spec, loading a new count during an active mode 1 countdown
must not disturb the current low pulse; the new count takes effect on the
next rising edge of gate.  Here, a guest write to port 0x41 or 0x42 reaches
pit_ioport_write() -> pit_load_count(), which overwrites count and zeroes
count_load_time, causing pit_get_out() to immediately flip the output high.

> +		} else {
> +			/*
> +			 * All other timer modes start counting immediately.
> +			 */
> +			ps->channels[channel].count_load_time =3D ktime_get();
> +		}

[Severity: Low]
This comment is inaccurate for mode 5 (hardware-triggered strobe), which al=
so
waits for a rising edge on gate per the 8254 spec and is already grouped wi=
th
mode 1 in pit_set_gate().  Modes 0, 2, 3, and 4 likewise only count while
gate is high.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101215357.2832=
95-1-damien@zamaudio.com?part=3D1
