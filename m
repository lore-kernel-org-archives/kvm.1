Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289345;
	b=klUK8yWkCQMDShEWOG5XwdNKnHG6D87hua0aNZt/WvvcLYGM19kci6FSOqz+R7a0CNzM
	 I4HZ3UzorrgJNgW1irXEm+n17oW8oJdoKRNOgjPBCW3glPJqlw0BCMjL/7ErwqkKwsfHt
	 cC61ky94cmyt5H+FyBqqY/lKqX5B1tDXdfZZyE4+bwWUYUDsT2XfFPGuLJeRkU7TDuusB
	 QXGWEc/xC3vjESTOPDDiaRkmVcesCH79pQDy9U48+RUsvATqeHqjqA4y3pZYpmT5s61LP
	 hDcn7vYwy51M5LaiqG/fUwEq83AgNjSD3kv6qcJpqxIsQoEFQL8Nzo1QeHGNHEoZuvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=T55zU0a5ZQsYanpHUpLPFSNLRkrW4/il8lNog47qxUw=;
	b=Nno6O3M+BlRPdVBj1T1hQI4XKKPoqintoF5JK2/ihnusvpH8ErABqcABVXdAN7a1UY09
	 lOc/NpEbQI+RtSYyLvoXYSuw9hUCIkqm7ey5zlaYzLf/F2jE2vVJq/FXbCDJ6JOygesn/
	 D7Gwm1rwjTAGh3o7Qevku09lbMl3tNyxOn+Ehq6kyrqvw8ciu7yc684BI1d4uodFtYvyC
	 38yBMb10a+mL4nteo4iXh+akrLpdusKjMLHH04h68dpewhFgZ3tWO+QOzteqv/Gfv/8XY
	 9cxWDgdNts1S26yQdSXqTAaZuC3f8SOorIJOf4wqo7XxgVGW1cMI4g6PzOyHeBydOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VEWsf7R+;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2039606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 23:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2039606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VEWsf7R+
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso8347e87.3
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 15:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797289343; x=1797894143; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T55zU0a5ZQsYanpHUpLPFSNLRkrW4/il8lNog47qxUw=;
        b=VEWsf7R+X3yqRhYNEAJZRn40FWDcIOcYZCQAU/SmFIS6rKbozQq7ZAfII8KJ3f2oKf
         j+Iv6j9YhGhz/XSb2aEidt6qbIHJKlAyqRS3+5lRKMXcovlW8u+YRwVldJBLI5N2asf6
         M0IOfDk2wN7goO+hXHUHyEX6G2Cf38ZXCinRlYH2X3zp+AvGPP9p6uvvChCSSAs5TpvG
         YMz1HJCXvra7sYEgn2KfFJzQR16rcU/tRYHtRRvUc0IHD7TvwCznlC+vlZD1pSZ0+L6m
         USFndIZCC4PupMWgTY+CNCiXX6SVClKlW1v7w/rDeuUzcED9GwauYJf3Zf+UAVNbs59H
         Bkeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289343; x=1797894143;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T55zU0a5ZQsYanpHUpLPFSNLRkrW4/il8lNog47qxUw=;
        b=kkvzkZd287djzSVol/MM2fZjNzX4i69vI5fa7bKWdL9ZuXASAV+TsEeUYJ8iA0qVCm
         hVc4QX540VJFKmLVUwnUkTHzvUXQ1puYAm9D/3dOXEvnNs9/53Ifn6Ktd5u9KsJ0ZYlF
         ISxXFWWJ514PFYmwzjym+0lIV0FPXBFiGVo8HlmziuHg66VrC0GmHjrcnXhs8TSbcRwO
         fsk7lmc+8skboBXTGbiieyAULJ47WFUPidjw2bUBFGXFv/d438D5SJ+EqyRfGftHFWEv
         PXc5hCA8GrR81+cLUTKhwGPXiLEqlL/zXxAr405/EkEhWOsjcpPokwya1X1jwHMwOtNY
         /pfA==
X-Forwarded-Encrypted: i=1; AL+hErEThipt0dgyX+yWzAjjeuR12DJXTLK6IO9TRsFmngHm2aZImbxp74L7gSpRxqbOcEp8ebs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd5Bz+6fCUirWiQGglvMgcD2tfyxsWpFLfsuUzbP3eQl49JGR/
	ryJKXAMBrW4QLMkj/MnwcYo6+i9FklqeoEc3cNSahadWWrldaSHTr4hQuMiMYSk97OA=
X-Gm-Gg: AZFdTZfbrQ1mzruXwulAjzUru+z3ErKJdCcLZQ/sxsdVuY2IeQTFisg6Ro17op6Ejra
	n9cosqnNQIiAYfiMSlnh5e3PcAfNVEq76wsUogkhvXHkTBceLiiw9d5dcI9qegvsZH2BihBY+ZR
	cgeIuUkO9Kat2IwLbTc5mxqlQVWm6IYZUdyOymZkwZgbUwpn1luBpEl1mKsfFz7e24ldqKKI8nP
	wy448moRWdppguVQ/eSLK18PSRg4eB3SviWcyDVA1Gf4OBlV27q6dGbBfHW7viJ2otO4gKIbX60
	vqRU9LKlw8XRMO56FZxVUy/G2iGXnwjfAALAAq8ohWm4fZZIUQZXQzJTxhwRZO1UusVRW9k5O2Z
	u4wiohA5N58UkBO7FZHLcv9tjGlShGOjB9LhBpHG7diwcLnMwMOTrW8KKz7qL8EeAL94X64cmKv
	J0Xo6bxxdF9SpxPHI8g1IsecOlrpBfzyAsrvm72E4kDtnFm9IvU2sb2HAKQ5Hj9Tx6DlqyZc643
	hza6IL/DaiCue5IOmSYSKOyHmKecVT+81R4YSoa09uklQHMYklN0Vr5KsbMf78o5rcgUHc3Fa2n
	cSugNwS4FOVigwyTkFTF0DkW+mhUl/co
X-Received: by 2002:a05:6512:2c90:b0:5c3:a802:405e with SMTP id 2adb3069b0e04-5c518815a1bmr2154294e87.15.1797289343014;
        Mon, 14 Dec 2026 15:02:23 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d503sm7813e87.74.2026.12.14.15.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:02:22 -0800 (PST)
Date: Mon, 14 Dec 2026 17:02:13 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Markus Armbruster <armbru@pond.sub.org>
Cc: berrange@redhat.com, kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
	mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
	eblake@redhat.com, enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org, gshan@redhat.com,
	michael.roth@amd.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: Re: [PATCH v7 00/24] Add Realm support to QEMU-VMM
Message-ID: <ayB1dZzjzHnjHdNu@p14s>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <87wlphhd7a.fsf@pond.sub.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <87wlphhd7a.fsf@pond.sub.org>

On Thu, Dec 10, 2026 at 07:17:13AM +0100, Markus Armbruster wrote:
> Mathieu Poirier <mathieu.poirier@linaro.org> writes:
>=20
> > This patchset provides minimal functionality to start a Realm VM
> > from an Arm RME capable host using the following command line:
> >
> > qemu-system-aarch64 \
> >  -M confidential-guest-support=3Drme0,memory-backend=3Dram0 \
> >  -object rme-guest,id=3Drme0 \
> >  -object memory-backend-memfd,id=3Dram0,size=3D1G,share=3Don \
> >  -cpu host -M virt -enable-kvm -M gic-version=3D3,its=3Don -nodefaults =
=2E.
> >
> > It is a refactoring of Jean-Philippe Brucker's initial work dating from=
 a while
> > back.  It is based on Steven Price's latest work [1] and the integratio=
n branch
> > that comes with it.  It is also compatible with Michael Roth's third re=
vision of
> > his work on guest-memfd convert-in-place [2], rebased to QEMU master.
> >
> > It was tested on the QEMU SBSA machine.
> >
> > For convenience a repository is hosted here [3], along with the TF-A [4=
],
> > RMM [5] and kernel [6].  Instructions to compile and run the entire sta=
ck are
> > here [7].
> >
> > Of all the issues raised by Gavin in this post [8], only the last one, =
i.e (5),
> > has yet to be addressed.  The other ones have either been fixed or comm=
ented on.
> >
> > [1]. https://lore.kernel.org/kvm/axLnQQFSSNMOM03U@FCCLS0092175.localdom=
ain/T/#m5d3adf264c838d59a8a90750be171ffda90635db =20
> > [2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@=
amd.com/
> > [3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v7?ref_t=
ype=3Dheads=20
>=20
> I fetched this.  Doesn't compile on my machine:

Do you mean that you fetched `upstream-v7`?  This is very odd.=20

>=20
> [4175/7590] Compiling C object libqemu-aarch64-linux-user.a.p/target_arm_=
cpu.c.o
> FAILED: [code=3D1] libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o=20
> cc -m64 -Ilibqemu-aarch64-linux-user.a.p -I. -I.. -Itarget/arm -I../targe=
t/arm -I../common-user/host/x86_64 -I../linux-user/include/host/x86_64 -I..=
/linux-user/include -Ilinux-user -I../linux-user -Ilinux-user/aarch64 -I../=
linux-user/aarch64 -Iqapi -Itrace -Iui -Iui/shader -I/usr/include/capstone =
-I/usr/include/glib-2.0 -I/usr/lib64/glib-2.0/include -I/usr/include/syspro=
f-6 -fdiagnostics-color=3Dauto -Wall -Winvalid-pch -Werror -std=3Dgnu11 -O2=
 -g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=3D64 -D_LARGEFILE_SOURC=
E -fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=3Dzero -=
fzero-init-padding-bits=3Dall -fzero-call-used-regs=3Dused-gpr -fstack-prot=
ector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-ov=
erflow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-f=
allthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes =
-Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundant=
-decls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Ww=
rite-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value=
 -isystem /work/armbru/qemu/linux-headers -isystem linux-headers -iquote . =
-iquote /work/armbru/qemu -iquote /work/armbru/qemu/include -iquote /work/a=
rmbru/qemu/host/include/x86_64 -iquote /work/armbru/qemu/host/include/gener=
ic -iquote /work/armbru/qemu/tcg/x86_64 -pthread -DSTAP_SDT_V2 -fPIE -DWITH=
_GZFILEOP -isystem../linux-headers -isystemlinux-headers -DCOMPILING_PER_TA=
RGET '-DCONFIG_TARGET=3D"aarch64-linux-user-config-target.h"' -DTARGET_ARCH=
_PREFIX=3Dtarget_arm -MD -MQ libqemu-aarch64-linux-user.a.p/target_arm_cpu.=
c.o -MF libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o.d -o libqemu-aarc=
h64-linux-user.a.p/target_arm_cpu.c.o -c ../target/arm/cpu.c
> ../target/arm/cpu.c: In function =E2=80=98aarch64_cpu_dump_state=E2=80=99:
> ../target/arm/cpu.c:978:9: error: implicit declaration of function =E2=80=
=98MACHINE=E2=80=99 [-Wimplicit-function-declaration]
>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>       |         ^~~~~~~
> ../target/arm/cpu.c:978:9: error: nested extern declaration of =E2=80=98M=
ACHINE=E2=80=99 [-Werror=3Dnested-externs]
> ../target/arm/cpu.c:978:36: error: invalid type argument of =E2=80=98->=
=E2=80=99 (have =E2=80=98int=E2=80=99)
>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>       |                                    ^~
> cc1: all warnings being treated as errors
>=20
>=20
> [...]
