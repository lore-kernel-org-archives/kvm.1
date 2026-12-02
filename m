Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247723;
	b=SXzrTZ187LbT/1bpnathuw8Tq22rln8iAhBF+MvpuBEy2/OtMebTtH7P2a2e9+sYZ+X/
	 qRTdTjyhhUTAK9q5kHVXCj7jRFGgd2tgcFNPDZ5f6kNhINbCXg6CKflyxCBD6VEihEFT/
	 tSvxbuIuewtmL++PE9Um2xjUcKbWRVkB4p7AO9mGv/cGWhZABnmGia+1Eg+yxqzq1tNU+
	 ZYdx0SaFf3K8KemL33T6/0+XmPeB2zl8dk8zjbguTCIzxoqdW7Efzn3eNrbU7BSDNttUY
	 9veRcFS61Ehn1hp0br9wy3yTp4csTYIJyJtltNGljNvQWgVuIrNz+4RTHPwlztlwuJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=DXPAxL/KJXj8lcJ/VTEIfrb//EVTPqIYqHF3ND15wZQ=;
	b=Wj92v81kSDte6OoLBHNSaJGhtC/NY13R+P8pgdZ8/33ZcvemB6hOJ7BXMB/SFgBP8p9/
	 s7i9cxXEwxywnPW7qE7DUxEEH18G9V7EdNlG4NWZp7nPt3v/Nh/Fi+RGVJU7lQ7ZK00n+
	 Ay1+dD/GGoRPgI8F1DS5lE4jJE70dZZTEPjeQPC1jWsjpnzP72T/SaIzubfQpC9fcG28S
	 lQ/cO3meg1ZpPyKp3xSAPQbCzuMWd1C4nlR23LGhajuH1vEPKwaItmoqPCwdPLKJ/hhC9
	 wLVHRFTMOdHh8Vxu+jUsJncbuUyNNsj/0KT9o/7cBYGQ/v2LPgbc7YLZUFu8p5rVHng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ptzAdUHV;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15B1606A32C
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 21:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15B1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ptzAdUHV
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so89174585ad.3
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 13:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796247722; x=1796852522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DXPAxL/KJXj8lcJ/VTEIfrb//EVTPqIYqHF3ND15wZQ=;
        b=ptzAdUHV6ljExI+UuVe3MjelEfGGDeCuBreFU2BEBqA7vzo3AmNYmHQvahW0nLd+dU
         GC5E8MqoViCpy+ZRoLjEVz0BmFxG2CaZgRZQ8QoHm6p7shU9Kd+qYKcip3QZ/KXbOgDU
         IFDH3lPXHB/OK8obD0fZTPboa4H9rLDFLro6/O3qMU5Dur3/P0RQhsmqrFE8RKcjjt4B
         /aeOPuBt/dTkV3Q28KiNnd35C75vsa1sDoB7dL7rNuLuDDDYj1w3JY16X3IXR9IB0EN0
         MvgcGWCFTRozH4nNe1/aBOGJdXZobajphREpGuHHfOCtz4kUU1AwxAJ/3YuokGMWMUcl
         PfrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247722; x=1796852522;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXPAxL/KJXj8lcJ/VTEIfrb//EVTPqIYqHF3ND15wZQ=;
        b=lWnTsm4uuUS8PajdbPmi5ESO4/vCAZASpYwZLlp5ddAmLStr/7Cn4+DdPYYRrnlkhd
         EF7HtllCaah/56/Tu4WBzsyr8EVE7xhnqlw+FqIf+s5DslXD8EkvqjJJQFunEhIVqUTf
         YeUmzL3iYJ45RUev2fTeLyjNbpXAmZqlJ1Td95mZqvMuIiwOyGzkqaLd2kfBoxhWtXiV
         uXr3CKuhRH+aNh1jZDJllsQL2P1Vgp6AV925icsBVbzf7NJvBcS0oFQ9mlxg5zCgu/hn
         0+GpQbl+Mh7MVjjmFrpu8r2OeAqBw1QcA8K1ggXrywMy659BZfnU9WNy6sPcVXPpkiPO
         ebag==
X-Forwarded-Encrypted: i=1; AL+hErErvJDj1ZBT1Mjeh2zB96fgYye9MFNTtDciEgFAold2mGjxT5tWHfEDMKZY78ryMgLlaXo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x3WqX6bAHRUMjoU7xqnendXwtn1Vv5o/YxHb7yLUXF9EvGaD7
	rYQpTg8j8sI47s+GA+o10xQHElZD5Lr/ynlwdyRYGyHIkZopg7XZy6iLPdOF+II2BrxEVc0djDg
	TvrEKgA==
X-Received: from plbkv15.prod.google.com ([2002:a17:903:28cf:b0:2e2:c8c0:e8eb])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:110c:b0:2f1:6c6f:a685
 with SMTP id d9443c01a7336-2f16c6fb216mr70935535ad.39.1796247721958; Wed, 02
 Dec 2026 13:42:01 -0800 (PST)
Date: Wed, 2 Dec 2026 13:42:01 -0800
In-Reply-To: <154d3685-bf48-4d18-a2d9-40f2425fa03c@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126022743.4082392-1-sohil.mehta@intel.com>
 <20261126022743.4082392-3-sohil.mehta@intel.com> <11528fd2-7045-4184-bf27-b3b115327f7d@intel.com>
 <154d3685-bf48-4d18-a2d9-40f2425fa03c@intel.com>
Message-ID: <axCQqf_PEixzRKwn@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/3] KVM: VMX: Treat partial support of an entry/exit pair
 as inconsistent
From: Sean Christopherson <seanjc@google.com>
To: Sohil Mehta <sohil.mehta@intel.com>
Cc: "Chang S. Bae" <chang.seok.bae@intel.com>, kvm@vger.kernel.org, 
	Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H . Peter Anvin" <hpa@zytor.com>, Xin Li <xin@zytor.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>, 
	David Woodhouse <dwmw@amazon.co.uk>, Chao Gao <chao.gao@intel.com>, 
	Binbin Wu <binbin.wu@linux.intel.com>, Zhao Liu <zhao1.liu@intel.com>, 
	Jon Kohler <jon@nutanix.com>, x86@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026, Sohil Mehta wrote:
> On 12/2/2026 10:12 AM, Chang S. Bae wrote:
> > On 11/25/2026 6:27 PM, Sohil Mehta wrote:
> >> =C2=A0 +/*
> >> + * A pair may consist of one entry control and several exit controls.=
 It
> >> + * is consistent only if all of its controls are supported, or none
> >> of them
> >> + * are.
> >> + */
> >> =C2=A0 #define vmx_check_entry_exit_pairs(pairs, entry_controls,
> >> exit_controls)=C2=A0=C2=A0=C2=A0 \
> >> =C2=A0 ({=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 \
> > ...
> >> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!(entry_controls & n_c=
trl) =3D=3D !(exit_controls &
> >> x_ctrl))=C2=A0=C2=A0=C2=A0 \
> >> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if ((exit_controls & x_ctr=
l) =3D=3D=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 \
> >> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ((=
entry_controls & n_ctrl) ? x_ctrl : 0))=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 \

Oof, this is impressively difficult to read.  It took me a *long* time to t=
ease
out that the "? x_ctrl" was the exit control, not the entry control.  Rathe=
r than
get cute with a ternary check, what if we separate the two cases (all vs. n=
othing)?
That would allow us to "fix" the M:N case entirely, i.e. to also handle the=
 case
where multiple entry controls are bound to one exit control.  E.g. untested=
, but
this?

		if (((entry_controls & n_ctrl) =3D=3D n_ctrl) &&			\
		    ((exit_controls  & x_ctrl) =3D=3D x_ctrl))			\
			continue;						\
										\
		if (!(entry_controls & n_ctrl) && !(exit_controls & x_ctrl))	\
			continue;						\

With an updated comment:

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index b341af4c6057..dd7b9b67aaec 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -2716,6 +2716,15 @@ static u64 adjust_vmx_controls64(u64 ctl_opt, u32 ms=
r)
 	return  ctl_opt & allowed;
 }

+
+/*
+ * Note, one entry control may be paired with multiple exit controls, and =
vice
+ * versua, e.g. if there's one entry control to load guest state, and then=
 two
+ * exit controls to save guest state and then load/clear host state.  For =
pairs
+ * of controls, KVM expects all controls to exist if one of the controls e=
xist,
+ * so treat a "pair" as consistent if and only if all of its controls are
+ * supported, or none are supported.
+ */
 #define vmx_check_entry_exit_pairs(pairs, entry_controls, exit_controls)	\
 ({										\
 	int i, r =3D 0;								\
@@ -2727,7 +2736,11 @@ static u64 adjust_vmx_controls64(u64 ctl_opt, u32 ms=
r)
 		typeof(entry_controls) n_ctrl =3D pairs[i].entry_control;		\
 		typeof(exit_controls) x_ctrl =3D pairs[i].exit_control;		\
 										\
-		if (!(entry_controls & n_ctrl) =3D=3D !(exit_controls & x_ctrl))	\
+		if (((entry_controls & n_ctrl) =3D=3D n_ctrl) &&			\
+		    ((exit_controls  & x_ctrl) =3D=3D x_ctrl))			\
+			continue;						\
+										\
+		if (!(entry_controls & n_ctrl) && !(exit_controls & x_ctrl))	\
 			continue;						\
 										\
 		pr_warn_once("Inconsistent VM-Entry/VM-Exit pair, "		\

> >> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 continue;=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 \
> >=20
> > Nit: Since this condition is a little difficult to follow without
> > explanation nearby, perhaps better to move the comment down right there=
.
>=20
> I considered it but a multi-line comment inside a macro body felt odd. I
> don't think any KVM macro or other arch/x86 code typically does it.

Heh, yeah, because multi-line block comments inside of macros straight up d=
on't
work.

> The comment describes what makes a pair consistent, which is what the
> whole macro checks as well. So, I think it looks okay above the macro.
> I'd prefer to keep it there unless you feel strongly about it.

Yes, leave it exactly where it is.
