Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795929727;
	b=SM5qYGCrND8ean0Itlk/ixT1Ebw+G2HB4iBSqZACiDlZyZ2Oo/jgba1UMcHlPcwkIaVJ
	 jPfGveFIveLnZqSV86/ct4DbNRuvV/SEn4TIk26g+h59eysU1KxI5v54AHbDkCuI4bv6S
	 6PrM8l7rTwqgNKWABTQj79j1pinVP/nr3nk7XMgESz7P7KrZoM4srz5od9UeEU3SL9APa
	 oHkElB/EbJst1v+z0LIrSD/i5EaLxy5bH/gbOjUmQdLZvfrW71V9TFfwVmikrzPXJXyAE
	 Dfw2S3bofpedI1CbmZ7n4ZVUi6tEq10Q/dNjbRlvdEG6NQ0JpcTXjKEu0Nm67TldaQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
	b=OQAqQR4yHwrUo6YX1NXfKKKavwlvhHHq6oztdRimyuVec+slhN1ktsyfHwyg+KKf+80Z
	 WJKd/baYAFBLmdo+KGQ0pW4+L+suKI5f+4NIBl24a2TVMjpGmtuq8V5gPHdFZhYAHeXCd
	 6++JUXxoDd7r1nWKSfbjN+4ll9q6y54EsWGuzSG0nct8iIEXSZ+YzP6dh52P4oCjcqIze
	 VCFXP70PPAlrWPJBDY9pGuEQo+2Me72FH4B3R32mHJpLOmcny235vRfIJvVlNofValSNj
	 DhABKKY/jqny+I19H5tf/J5l34MyQxWeoFmgy4Iqjyl2ae/zcLhs9mvo/f+eBBAj/fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bnyprvEy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEC1606A323
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 05:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEC1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bnyprvEy
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so36435655e9.2
        for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 21:22:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795929725; cv=none;
        d=google.com; s=arc-20260327;
        b=CoH1AEV6SOBgreia3vmvM/cyUahyvCXU32RNuSlMWKfZbw13WbK9O37MfBYwYvWo1y
         5z/P2ahV1oxxuKRDeUWLm1Xs22fybXOQe8+5wNwPlav0Ro5+HHw24AaeindjYyTaiX7/
         Y0s+ODeJWMhKwQ9mhUywvrXvSKkMAZ+Y67XSsW7R7AGV05TkGpLOn6eLPfH0TGNFjPcY
         yEQrP56De5woJ6dKiZ59VeAfyopHneRJN+Wb7AFikfmGzl3gIXmC1A61KQMLXW83+voF
         EQnq3tOfw9u1YiHO/6WS0J0rxOYNs3N5yw8NvKzm79My0dz6RkoWJKXXiC6TyLa8NZrV
         XM1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        fh=XYPUKD/FQACO9GP7sNEXx/KySt7XtdsAz7sEQGri+3Y=;
        b=azBopDGoi9Y5DlhwW2aND0G6tgCmTrcSmN75X7ShPXcSw6Sn/fdZOAxrfqgQwO3OYd
         GvQS0FQwwT5bebSVPNyxR3faCdvY2JFUnLowOoc2/U8Y3SVb6FeO5tmGZi7Rp0dfrfT2
         jXAerrpEJjb4o+rJ2pBp01aYTXqloVdTa4iCknqFS4DPFvdhVWkpv5sXj9iHYmNLkZ3v
         mH1NO79MR8M7wMIco4GNzd87Um9Sls15TNtFMqfZDYnhvZfR5NQ2VvcOgoZMryEJ/yTs
         A0mwC2z1SzFnqbBxzqklYOl1vxSabuJ+5i+1QENmK5o3l2sUmFueHizFGiqD+f6Bsdu9
         F75g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795929725; x=1796534525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        b=bnyprvEy0uBR3c7dic4uOd6w04og6ObQdD860A8+7MdLjEi7dVrl0aha71TqGjhKvc
         1FMWSVldZ7t2uXCokuDX2obzchaatGGMWU09MbBJwnxfbbxFCHUZJlWzM06+5Tx9Blj7
         XlUM1mKdDWMKvhu74b6kj+S9MOeH+ifMfVE6XmHr88b+Ze07/30UgnowaH7kWN0kdynd
         tQTU6wz011InlFBj+WAJY8XJJ8e/bOXjttp7FbTE44zYe9ctzZ1zA9ijBeuSdTa0WsLT
         KGD42r823c+Q/7nUZSwLgv/BLOZT9DJg1jekm35nMTEsQLhxTpoWRiSxu6sWDVqNmalH
         6B1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929725; x=1796534525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca7M54+LgHshmEDLUkHGMbyRBHFh/g0Gh/T0KKq2WR4=;
        b=b34VW7zwip7AdHHIV20AhWy8uBQREaWl56lrRVoiaoAF62FIDcar/LFae5yqOd8Jvh
         /Tx6KQv+Z3F8IHg9fEQnsup8oQk4F5aeg8eWKgmPqfKTt3aCq81D6ViDlDUqR0CjSCAY
         DIczfGpu1YA708oFp+muBNCO4wxDZToYn1P6QKnJPnxt/T++lxx4gCgkY3APgL7GFjQh
         Yjx1W6K+0Qmq4PfUytQWw2ksFkzBA1LwSIGbLzajzVL1uRTIHafZ+2ytIl/iGlUiZGBJ
         EpniGUbRcllxl8evy4j09itOJFvD1wE+DqI438+xMMRmmm1uf1P8Dk3wAEDO+ae8jCh8
         M6jw==
X-Forwarded-Encrypted: i=1; AL+hErHFe+38uy1tnl1/vIWgBKTuRBtAgLUVT1lJpHojZiRsARcBc3eUg9t76Z1D8xuiv+EpIbM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uZDPzm8R6u1Ov+U0JMPjDPhLNuSe48o4fXmFuMj68QSPdGb0d
	rMl+NVDqAik3wGgeqtI9eTwCGNmz2/YuPlWQaNlq+vobtwvfKw35+LZjigTipiwgwc6AV63K4NU
	Tqgv6pTYieufl8dQ4fgUct7plSnWvN6U20ZQqEGyM/w==
X-Gm-Gg: AZFdTZdJpjm8l5OooMfTS9ehx3h/2gJlVv8N2hwVa0svljaBuzwyskWxezlvGTu220W
	3DI7z5bP/0MNM9MSmtxR+pemCmjLbvQ/KkO2oZ4S0XDi6di4PhO14l30hwA1vmg7WYbC8h3iKh2
	GeFESgOKWB+h+TTIVu95xD0gvpdbyeJkHkydpiKfWEZZGSt11TzWKGWrfhGtRZ0C+cOzyeox0Wj
	SQrJs77mGd2YLpvIe1RjDymtMzeCko1FWI2LS55Lso90Y+g8gGryhzCSwAhFvdlONDiM4IiMhZ2
	FDnnu8tioKWDIjjlT+i8Upr3yfTj0RbomuTwWfoAUk+CvCa1p1hUvUXmqibN3zI4RVj/QD3hV8s
	UHrQ1C/soChPIqQ4Li7WNxVpbftEqVowR6/pAEGI76TFd1MQAc0cykP1NV4KeVy5CWgHzpq0GNd
	xXJRks9qV6QbLfxB2/XYJBI5soaLskLzu6vVZEQ+yIsxnKbgUTVSEhAWNp
X-Received: by 2002:a05:600c:4f50:b0:4a2:1612:637a with SMTP id
 5b1f17b1804b1-4bb888063f3mr737052625e9.16.1795929725074; Sat, 28 Nov 2026
 21:22:05 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1793223506.git.paul.white.kernel@gmail.com>
In-Reply-To: <cover.1793223506.git.paul.white.kernel@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:51:53 +0530
X-Gm-Features: Aa3M54rZmdp5O_393g5YQlFhDseiS4kUgOBO2uGcepqUIEob0SgM0e9kU_HRdfk
Message-ID: <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: riscv: Unify and optimize FP register loops
To: Paul White <paul.white.kernel@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 29, 2026 at 4:13=E2=80=AFAM Paul White <paul.white.kernel@gmail=
.com> wrote:
>
> The change to both patches in this series is a
> structural/architectural one. Both functions set_reg and get_reg use
> identical code to locate the register the application specified in the
> token even though they do different things with that location
> information: the set_reg function adds data the application requested
> to send to that identified location  (in the copy_from_user function)
> while the get_reg function retrieves what data is at that identified
> location and sends it to the application (using the copy_to_user
> function). Everything else is the same. That is the only difference
> between the code.
>
> Therefore I was able to apply the same solution to both of the
> function's finding-the-requested-register parts (which is everything
> up until the final if statement) which were filled with redundancy.
> The solution I came up with is to create local variables for the
> entire function for all the variables of the original code that would
> be different, depending on the floating point type. Then once I ask
> whether it is a double floating point or single floating point mode, I
> assign the aforementioned variables to the values they should have for
> that mode so that when I go through the if statements that ask whether
> the requested register number is a status control register or data
> register, I only have to go through it once because the respective
> floating point values/addresses would have been assigned to the
> aforementioned local variables, so the whole code kind of changes or
> is tailored to the floating point type.
>
> This architectural change/solution will make the cpu execute the code
> faster (as the cpu will have less decisions to make and the bare-metal
> math used to figure out the address of the register is executed faster
> by the cpu than looking up object properties and array indexes), is
> more maintainable, and is more readable.
>
> ---
> v2:
>   - Both patches had the same flawed line of code. The checking if the
>     token's size was 32 or 64 bits line allowed token's with mismatched
>     sizes & types to pass. I fixed this by checking it had the right
>     size for its type by replacing the u32/u64 parts with a
>     mode-dependent local variable, byte_offset.
>
> Paul White (2):
>   KVM: riscv: Eliminate redundancy in get_reg function via pointers
>   KVM: riscv: Eliminate redundancy in set_reg function via pointers

No need to have separate patch for get_reg and set_reg function
because the overall idea and approach is same which is also reflected
in the commit description.

Create a single patch with the following subject:
"KVM: riscv: Eliminate redundancy in get/set_reg_fp functions"

Please also address issue pointed by sashiko-bot in PATCH2

Regards,
Anup
