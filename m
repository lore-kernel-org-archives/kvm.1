Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364104;
	b=JDxVYrQ54E4v0Pco2zxj5ItSVXvIvxiYRTueXOAiT6pXMiQu+zPF8zoPIfb3hZ7jp9JI
	 FXikXvoN3QKQEtY5YxGMStKMTHbrqJ/uTW/MQKdQMNUZlPBAsmJI2fYXAh4sZDCCjqKI9
	 fZUL9ZCI8tz5YWhHZbSuTiXNY2siPRZONQQdh5nrYWAR/7QtICnV8TxlN/7+FRfy210co
	 swD/u7yHrLrUpnVt+PgKwUoOJD2VPy1utVVkBA/CxLHBgUxE0GhiXWTTkGAXqLhH7jrN2
	 XblpmRVttWL0+Lv4czFd/OvLPQG3UarI9I1TIG4e4rebiMEixN/lQ+Qle6iVGNIuOsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PAorkXxWW8tvDDdEiBX/4fbJ9cJDHcjk/SBtXeFouBw=;
	b=SCbAluMGoyW3bJemxhNkGwISoPkKUft9G2SJa2dVRr73rBZPiOH0hWnbODHpYr6EEPLR
	 y6YFQtP/sHqB15hPKmSr6YrMxhmyRZtIjvV30kbntCgdkZid1IU/0tW556mD5SPn4Y1bc
	 IaLzKL8bDjVoOKgKSaPI6NK07B2ziv2+YNPqNCV22S5pk4GoMFnGA5s/p2tOpvwRf2gKj
	 m31QLLof/0kXOLBGnDuodljHSDuNqRgS0RVsebEBMIl9WJAFI55GJ81IEBgScbEX6u94m
	 qi6McO0i6KifP/fYJuA1KiagVCeiXRarouWJaRMNtIQCMBf6F7B+wkgT8UUeiLK4+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sWt5NE1f;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68352606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 19:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68352606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sWt5NE1f
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso571527a91.3
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 11:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797364104; x=1797968904; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PAorkXxWW8tvDDdEiBX/4fbJ9cJDHcjk/SBtXeFouBw=;
        b=sWt5NE1farg9UAsmNPREGJdF9zduo6l0Htdjuc2ktgtQ4AOL8m9DSlCh2Mli2cHF8Z
         1RsQRFQTo1lgj4zk48n0aBgJXVylf0POm4c/3BkVfAKvlSLrt3in1utbYokupX3HHSc4
         ZXtYqtvl6Omgfu1XWo74az8LgMB3n59SmAt8ge2ibpVP6Mg/RVOBt/AYjDZJUWRqGDf9
         qceDJHsXl/ndoG971F1cjT8Pk8FmZ1pD5rmWGWIuqUyrpTj/759wEKuEdi+PQ6CVLlsN
         VU2QYKodxLe8YX5I8dLvdTHYasR/6Sb9EXAwnNVN11kfoIXb3dM19pGokQHuSzHTOjMi
         Dt6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364104; x=1797968904;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PAorkXxWW8tvDDdEiBX/4fbJ9cJDHcjk/SBtXeFouBw=;
        b=BAnvaXf+bH2VZkHgzDwI33NYftN1AhilARW4W0OoyPjllbjaDp8k/tLqlwDw+oKwOr
         OAr/a7tRORdSlL6u1cCTNRr8sHW4wwhLxxOvpfasasPSVXouht+I7wIdp+6B6Vte3a8b
         2l+CJCg9e6o3jh3Joioww+dYneL41CC/7y6Oab4xIX1yTG3T6KxLVbIXmf/Uxb1kNnZY
         x7FlRXubWmW92F8km40WLZ1v0D4y2l/rnUfoPoaSX8hyMvq2Mn65OUBH5mdIwQZO8G4X
         +wD4o2V/Os19DSmDLOiYJVZj1sVG+l0d/zwG5PKz9DrqAvvC7I8JUF/9yMvqewFNE8zN
         RdUg==
X-Forwarded-Encrypted: i=1; AL+hErFovMiuXZjAEAyWcQoiw/MbmasFkKTG1CU/Ccv2nQ4cFi30rXOLuGcCmqcVQcEHqr32Zms=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ45Pn1aNRKsCr8+GccmEbbNETofcy2QZlTHqVOcmveaiCdPEb
	scsSABKr02ypHMZCZrOni/hlTEAsywZKUVIH0Z/Ycbxan5RN8i1UEgYRtCXBspSEg2o=
X-Gm-Gg: AZFdTZdxU0crX1oo7Rz6Emk6he4D+RCJ80u7PCw1zDYdEhlWisYIzkB3CSpCO4kl3O7
	e19mbblBfv8Pl178KF0MZ2558C/6C5NT0P6A5Xa3D7pHfewmGQPI4qI31n5zd7TnRk563GB1g88
	qqN0qzTeF4dMstu8WpRxDG43ue0q7C68HjuShH6HltpEw5h30Taod88PWsgdZ+5n63ajvJ8bszw
	gW93ig3v5utCage+OCVug7D1LcI9ONGCen2JSCcvdV0uU7znkHs6M100J+ELIl2BTLT5CLfIszL
	1NG1DsfB2/HDPvhvmD9JVV/Qnd3kseqVCwf4u0kAJ57wxuE6ghyJ1gRYXQHlgcKF8xPsPY5BmjK
	xqR1dslKt3UvdYJWqA4F/Dhod+NLb2P15FwYYRSS1Tdy9rIAEiQb+B35zWiZIh0MWfLQi6FaWi8
	gxLgGOSZCKvdcg1nY2biiA6JnLsSCdS0rKbnR9yfQMOtrJbn3BqMvbVxQSjWDeT4ONPEQR9bqlF
	9+5PnbrKdFoP0uPs2Z8PIB1koq1/tHZoef07zZoKT/3Pws8K9HFa3jvBmulcuoTMh1QccAk2NIw
	3sWQ7hneSiFQDw1bpL2En1ABzGUkByIeqcOQhKCJe5h0O4ldfB99ZQ==
X-Received: by 2002:a17:90b:2711:b0:3b4:1352:6ae with SMTP id 98e67ed59e1d1-3b946034c11mr433146a91.30.1797364103512;
        Tue, 15 Dec 2026 11:48:23 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:a847:ecde:8aee:8e8c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm5391588a91.3.2026.12.15.11.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:48:23 -0800 (PST)
Date: Tue, 15 Dec 2026 13:48:20 -0600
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
Message-ID: <ayGZhOjGhUFccHwM@p14s>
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

I did some research and found the header that includes MACHINE() is not
added for user-mode emulation, hence triggering the error.  I added the same
kind of #ifndef mechanic as found in the other instance where MACHINE() is
called in target/arm/cpu.c and the error isn't triggered anymore.

Thanks for bringing this to my attention,
Mathieu=20

>=20
>=20
> [...]
