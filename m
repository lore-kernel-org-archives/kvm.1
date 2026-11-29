Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795929819;
	b=RSL6N5EV+65TUr7rvZTEphnXPaJI9KxBsjAHJGHwKMxb3Se/OFYKW9AKnMR2EnX9sXN4
	 +dyWEY5hd7RjrujRs6esSgewaPPByC5Ire4Z99md/cHO0iCkuuW3nGMpNaVj40ZsIRrz3
	 2W+bN0b36dHg4sgPiX+ur5dOPSnIV70cboaGDtz+t02QyV7xukekZNZsd0/zBOIa8tWr1
	 B7GYYjK0MsVbARHJgaEMdlkiLcmO4fz1grsA41psJsYjVKXpZDuw2qzOtNkFvMS4kTeBX
	 cccTMt4nM5r3D0jyjHJW/jbh4aJZu0YIpWN/niKKs+cwP1Ck95GLi0TxsHdIMj/cmXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
	b=afP8y/3TU+5yIkboY5hgDc2F9VLEtFHdf6Sk3X5hORMJPlX+jC7Q4rHXYXKtWB9MTDv8
	 fIl+u7g0ewNSu7ngd8R0WrXIDNHVSGG7NSAk0zNtYwvJq71gqJGNssL4ubNBu50PM07oW
	 CHTESMTdVSGtKg6iW5ZWBnIm6Hi8y2Z3PfaQxLec+UAOTEGdpol7fnH3ICxpWaUO6A2Yz
	 W7VbLYbdbFbPLHI+sdfhEvK3ZXQ1aHeGdWsit2nDoJz0BL02HxDrc3zU8/D9DDzOsxzGB
	 fvVukUOevU/ssRx/nfYNlrY7YebnxfleKWPQVUgypwiWdwyzhl7i5EGnXvCEHSBIaCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="gdfy/cPR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB65F606A323
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 05:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB65F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gdfy/cPR
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso71383f8f.0
        for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 21:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795929817; cv=none;
        d=google.com; s=arc-20260327;
        b=BlrIe3I8VmKOPivyoQgJKCG55MLWD2SmEj13lQyYrrqgZfxMY3A+iat3XrY/454g1o
         1JQY62Xe9q5QaP1QN3MCPEIBvO8nUST9Dlz7FEWh+7dnPlb6uvHjN31oBgtRnSPv6zUc
         cIDCA0fiKSP1RaFSihx5u+ktsPEg+rQX4q614TuZXrXhWDgfxjsbNYSNMyzJq6GkNxln
         HabAOjkjN04ynWpg1EwTX3MdK8VBLKYDXBFyTeH8t2GgXQkccS19Hq1oO8AxEw8G5he7
         AEkmsjZ+OkCtYg3Wytc1FESs4YPpJP8iCtVDNmZcrsZ2rnE87D9WioGbdxabe4vk16yy
         lBGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        fh=sNEJieaxRaZN6fiVEVH/ghdnPfia2RvTV6KXwTQXLkM=;
        b=FkQCqXqK3pRgJxvSYLHaJ4tcB1BXZZyjMpA/6QZc3h7mjzWf4UE8PDhRRiVRDV72l9
         DxsRmT6BsRWTpk0tDzC9IeLYYgO71Zz6DLO700BukAIdXRifPyOslMs7QHlt0NRmuPCm
         8U4iVS8vrD2zVKbsf/no/cW6sfJBCT2zR2d7RFmVeRvAJFB1cyRR5+DOlMh1MaYajG2K
         4XjYY2Bebv0ytDHJ9btxa30oe+CTRW4w+rVEJIGd5LJZLNXXlBR9NnyQIfJDQdTv4D/4
         tjZ3rKqM/eDFZVQVPFo6WYlV2rwR+us0Dt5ubVddFTiavDovLLyZIve2XuoTBYE1qgiK
         M9JA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795929817; x=1796534617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=gdfy/cPRS1A47LFrPIeLIBqDCqox8QRrueTfZT+3YFb3egdBOpXZSVq7wN6TX4mgOq
         COaghRQ03oibwDwlee4N3UjuVlgVbldJqG69JN/lcNUhxodmIqlE3cpZQk4hV/fe99yg
         7mHxAG5gQu7I10uNnns93m0X082JVmW01oIwDdyUxJDmSyln+QSpax3uLghPwNsEPJtH
         xo+NNJ94SRwVrYLtIa3ZuetODGDMHOZ2QcCLwSXECH+pS2ZMfTpyCOMHlMimmSvZ391o
         P3oifbgRNuDuKoA6qQ2+/9wCUVNa10WBKbY7Fw71OuesDtMtIIWjtwusC90aJS3Bwa1J
         C2jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929817; x=1796534617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=0hUinY0+daYhA0ILCMxm2EYmbbRq53Cu1tneXzN5s5NS5ihSjbsA1S5O3q35AbwN4L
         Vit3S5kmHHwN/seBMm9WaNbOe1D8v2/cwyGdq4i6yHm6kqC/M+5DGIUuXmCfA2lkyer2
         vwJdMkWtj8quzXf4d4HqMDemuw27odFialqv/W9NpE3WZ1Xs7ky/KWbsQ4AEPixqwGFT
         9M3JVUJZ36M32qpKKlm4sYr9F2vj2et4qFmErEw/8R5Lu7Kvux08K2GWcSTXuru1+aox
         FCv5sJ1IRpEhVNEEyBZu0Moz73vWv4yCpePJG/Ist7cTtA/nXep0A/EI+ol/QHtkLZKm
         EIrw==
X-Forwarded-Encrypted: i=1; AL+hErGdnoF4rcE+wpDkFlSN+rWdv9UyaeXZCTC3lVCfgjaF6p+YLDeRxN2vVEuESYa/ps7WrrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z93YMwT+UXcf+wU5DIxAzrHuD6Zl1hl3LOL1lF4BtRQ1k5u7iOv
	63l8ekr8dQ50P0a0XuG8FZCtdcVSMnbYL5zs/36dMgF08qjpNiQk728lCzByXwmzKdSx1BG3jWY
	53a5uTMZtccglF6m3R1CeTGLgx9wJe4yUOmfPS22cSQ==
X-Gm-Gg: AZFdTZf+YweZt5CA7r4aXl9TVunB//Oa4ZDMiMb7R3KXUjMBSkNybKm2VDIzTt4NL93
	JGuFONF+Cvfj60XvmYPr+Dhol6jsOB72eCl6RpqtU0P0tE7BrxZMFJyxT735zLnpFsdCPsyqIiv
	ZYoFJ6tD6MD87onUy6VECq0dM3RdcWcRIC7Z5UE34gSCTK20lfdipPZU724J0XQphrUuZb5f3xQ
	nUWOp1o1MlyEDvwlbWw0ZYdBR7e64yA/BQnG2O+IhlisoHau1GJhdc33NIGXc76zbu8S5oz+Pyt
	XCHoorzRp8Wj/J4qI9TXHd7Aa115WYJvy7k2F+mlLEQ1u+nOLG+FjoyiDVReWb4cF85xF8pZ6Co
	CUpI2X5bBPkLMNkHPPPjbxcxe7OUdPHBCzTKdD0wBW8YXvx79jEVOlb1nyCASOJfrhh/NUx4A4y
	Oski9Wj4KU0lqnXH+hEIks1Kk84trliBxReEfZvgolpJZA2z9YY7w+nji9
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id
 ffacd0b85a97d-4abb83116bdmr65815745f8f.51.1795929817264; Sat, 28 Nov 2026
 21:23:37 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1793223506.git.paul.white.kernel@gmail.com> <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
In-Reply-To: <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:53:25 +0530
X-Gm-Features: Aa3M54p7Kchy2w0uyIAgx39jMCaEUyW7KiDvivsFQdzz5LJvWCEJJ_3uDfVXdUc
Message-ID: <CAAhSdy2FcT_gVM7EdTvgNsEQArOzdL0kffcJB0i48tpmrRDePQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: riscv: Unify and optimize FP register loops
To: Paul White <paul.white.kernel@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:51=E2=80=AFAM Anup Patel <anup@brainfault.org> w=
rote:
>
> On Thu, Oct 29, 2026 at 4:13=E2=80=AFAM Paul White <paul.white.kernel@gma=
il.com> wrote:
> >
> > The change to both patches in this series is a
> > structural/architectural one. Both functions set_reg and get_reg use
> > identical code to locate the register the application specified in the
> > token even though they do different things with that location
> > information: the set_reg function adds data the application requested
> > to send to that identified location  (in the copy_from_user function)
> > while the get_reg function retrieves what data is at that identified
> > location and sends it to the application (using the copy_to_user
> > function). Everything else is the same. That is the only difference
> > between the code.
> >
> > Therefore I was able to apply the same solution to both of the
> > function's finding-the-requested-register parts (which is everything
> > up until the final if statement) which were filled with redundancy.
> > The solution I came up with is to create local variables for the
> > entire function for all the variables of the original code that would
> > be different, depending on the floating point type. Then once I ask
> > whether it is a double floating point or single floating point mode, I
> > assign the aforementioned variables to the values they should have for
> > that mode so that when I go through the if statements that ask whether
> > the requested register number is a status control register or data
> > register, I only have to go through it once because the respective
> > floating point values/addresses would have been assigned to the
> > aforementioned local variables, so the whole code kind of changes or
> > is tailored to the floating point type.
> >
> > This architectural change/solution will make the cpu execute the code
> > faster (as the cpu will have less decisions to make and the bare-metal
> > math used to figure out the address of the register is executed faster
> > by the cpu than looking up object properties and array indexes), is
> > more maintainable, and is more readable.
> >
> > ---
> > v2:
> >   - Both patches had the same flawed line of code. The checking if the
> >     token's size was 32 or 64 bits line allowed token's with mismatched
> >     sizes & types to pass. I fixed this by checking it had the right
> >     size for its type by replacing the u32/u64 parts with a
> >     mode-dependent local variable, byte_offset.
> >
> > Paul White (2):
> >   KVM: riscv: Eliminate redundancy in get_reg function via pointers
> >   KVM: riscv: Eliminate redundancy in set_reg function via pointers
>
> No need to have separate patch for get_reg and set_reg function
> because the overall idea and approach is same which is also reflected
> in the commit description.
>
> Create a single patch with the following subject:
> "KVM: riscv: Eliminate redundancy in get/set_reg_fp functions"
>
> Please also address issue pointed by sashiko-bot in PATCH2

There is no issue in your v2 of PATCH2 so ignore this last comment.

Regards,
Anup
