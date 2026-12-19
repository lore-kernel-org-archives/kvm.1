Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695755;
	b=m46sT1u5e2PTdnWY2ZA4s9iNX7zokZDzRwsJdhSMZof++QxBCCZepM0Fs0orGcffTOiY
	 ZXh7Mo85d/NaRxlekFn0C6yBYTwWt7rWTqfAJLDrKzUosdOCOmjKdo4B4oJYqu9P7wqqN
	 S/b+GrEGYnolDG1WXolKMzgh2ak5gqhHkVBBL43Hf/iG6MIJMqsQoO2DqOZlziVCUqXXI
	 0Bc9r0fCQM8AY4spUEW6IaiKuSSkRiTvMujeK9jnjDjnarDft4fC26Tf3pAOnllDPFfLx
	 H/b1YaejBEIJBOGu+TvHJmlg8k7pwjWICBw+Wfb6XKL3l2JYrojKnw8TbcVGMBd4B6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j4jw0cVKXMvFoGfIx9tWP9nX6YMZeDaB6yFRm+donKg=;
	b=3aJLOmG4Mndku8bkVmR61HchPw/6iUnC66KE21ZVUtwijgRyLhoBCAXpNUHeEp/Qr4iT
	 0w2lNFwSmtFyPExCaQ/G1IcgSR3c1YFjcJ0O4XafjvMnKanaMcmWn7hIA3vStrgjgym0W
	 onnBx2Ko+t01e8NDt+2WLe5woATYW9L0halC3/ubbK41MEGWX7E+IN1pytsSfqtqlSK1I
	 dBm2fClvTOcUWHrN/P2vi+R4Pm7W5WrlRLl9rnDqsbrBnkOXges35sPEh0G1Gwl3jOtzp
	 ozeNI9umzSkMkg1q0aEHh6rL4qwMIJIvng+DC4smBV75pNlUeuI+Xkw5GS3MFPa2KcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPr3LlsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED58606A685
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 15:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPr3LlsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF8E1F000D9;
	Sat, 19 Dec 2026 15:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695755;
	bh=j4jw0cVKXMvFoGfIx9tWP9nX6YMZeDaB6yFRm+donKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPr3LlsGKhyuNJN7x/ItpSZXm1Amy7E4DEcgAzCBBClR5WlOLK6iV7PZy8vweXDdK
	 EYABOS6xoB3a3fC+76bP8hpbS28/+dDcSuOjisQlg0CGWAHGYqyVdtRw4REtZYXRNZ
	 /o7oz2FmkdECBdTBo+bI21V2xj9u7aUIgjH05rVmHJSW5KJPIB3JIL1mjtx8F+bxoe
	 4J9frjZxAiFRvRtke/PlMIW+7NYBDUVfx7rZozoiq9rm8TeAz+iBSbWdAk1UvrIEdc
	 XfdIB8HzBuJqefvJXWw1BMC6Cwrkzdy8XlfZdj3BOQt0Y1vd5u5pXu3AfH/hn+Xpyc
	 0hdJAFSNGOmDg==
Message-ID: <sashiko-outbox-279630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: x86: Accept CS.L=1 outside 64-bit mode in
 KVM_SET_SREGS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219154535.4082048-2-amirmohammad.eftekhar@cispa.de>
References: <20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de>
 <20261219154535.4082048-2-amirmohammad.eftekhar@cispa.de>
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
Date: Sat, 19 Dec 2026 15:55:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: inaccurate historical justification in commit message
--

commit 27a7ffd3cc6292124683536af79a378362c41b9f
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: x86: Accept CS.L=3D1 outside 64-bit mode in KVM_SET_SREGS

This commit updates kvm_is_valid_sregs() to stop rejecting CS.L=3D1 when
the vCPU is not in 64-bit mode, allowing userspace to restore register
state previously read via KVM_GET_SREGS.

> The check goes back to when the emulator picked 64-bit mode based on CS.L
> alone.  init_emulate_ctxt() and is_64_bit_mode() now also require
> EFER.LMA.

[Severity: Low]
Is this historical timeline accurate?  Both init_emulate_ctxt() and
is_64_bit_mode() already required is_long_mode(vcpu) years before commit
f29810335965 ("KVM/x86: Check input paging mode when cs.l is set") added
the sregs->cs.l check in December 2017:

- 42bf549f3c67 ("KVM: x86: Processor mode may be determined incorrectly")
  updated init_emulate_ctxt() in April 2014.
- 5777392e83c9 ("KVM: x86: check DR6/7 high-bits are clear only on
  long-mode") introduced is_64_bit_mode() with the check in June 2014.

That commit was addressing paging-mode inconsistencies and rejected
sregs->cs.l outside long mode along with them, rather than dating back to
when the emulator relied on CS.L alone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219154535.4082=
048-1-amirmohammad.eftekhar@cispa.de?part=3D1
