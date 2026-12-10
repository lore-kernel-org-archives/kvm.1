Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.129.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883438;
	b=N5I3g2/2UCtcyxE+BlnWdoNSKNB+cLLLhnMl6pQlCUJxRVVAds3558BY1U/KLysSlCUb
	 CbH7BWkudae9mkHqba0cuSYRVnQqgPp+3zKEtaSYHPCSmEiBZwYCuYT4t0+yZew5td5XD
	 cPh6kMmAi+oZEdwWkEjCWUGHofAkN8l2EomrUzhDiMNJHHBtLx141JTSFK4GC6fvBlPUa
	 0s5/1yb5diV+zBUwbgmcXAlb8PzjLHwXzO2jGnNY+rPBXuDCwdOY1lFoYaR+7tQaAS6sQ
	 0RCc5zzirR2shQne/QB4e+J4vs3u05TB9P7nDHTfVBu5YhxAGZFexo/Wk8K29dDuCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883438;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nXP9O3y5Br3NjaS++/eQaaMrlhs3PgRbPhNRHKIu5zw=;
	b=Dv0ws3/SEMX+Ubr/OrY8Bm10jGWcCznESAMRY6O6LS/T5LRm2H04LsXGq1R5ub1WA3Vb
	 VZqJY0WHYIUjF2Y6cprGfmqAuGAYo1Q+XylVJL+63RQQcZ3J41Tk+q2vABvPdsML9gdBs
	 wi7tAa0CeWXK+nF4Mvfe3xRv18YqCySDSz8sjmEgxe9dbAlcjTBsrblMjv6MoeKhLsVii
	 xtbn7FKSc6EMYULjxp5Gw+gHBl4H/c8JngV3+Ob/IHI2Sfw7xWal1+F5241KZWZtsxoRX
	 Mi0fgGF4OH83N0+ZZCkLBcvoXdlRcyiaOnRtbVuPp1YKXt9HC+o6JkakzuqqdHwOAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pond.sub.org;
	spf=pass smtp.mailfrom=pond.sub.org;
	dkim=pass header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=DN+UPyEJ;
	arc=none smtp.remote-ip=94.130.129.15
Received: from oxygen.pond.sub.org (oxygen.pond.sub.org [94.130.129.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE055606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 06:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE055606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=DN+UPyEJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
	t=1796883419; bh=AVsTZIyOgDFui/XXMB/2VvCGi1N/ADacefAvpQnBcWw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=DN+UPyEJVQPUMOarncVR+pgKYrpzKPh7rATNppSSaKENBEsTW4kZob4I0bQmG3tyb
	 nurGXrZUg5ifyViEEmM3kZ3JAFd54Q7YPMNHRtrtkRWSdYWjEH/X0E6+FJSY6lJsnI
	 ONBJ1zuH6xXY5C3rex1m3Vf8qrGHLaBpcdknKgkY=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de [79.208.69.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by oxygen.pond.sub.org (Postfix) with ESMTPSA id BD3CF1FF3A;
	Thu, 10 Dec 2026 07:16:59 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
	id 068EF21E6A04; Thu, 10 Dec 2026 07:17:14 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: berrange@redhat.com,  kchamart@redhat.com,
  pierrick.bouvier@oss.qualcomm.com,  peter.maydell@linaro.org,
  mst@redhat.com,  cohuck@redhat.com,  pbonzini@redhat.com,
  eblake@redhat.com,  enju.kohei@fujitsu.com,
  lorenzo.pieralisi@linaro.org,  gshan@redhat.com,  michael.roth@amd.com,
  qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  kvm@vger.kernel.org
Subject: Re: [PATCH v7 00/24] Add Realm support to QEMU-VMM
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org> (Mathieu
	Poirier's message of "Wed, 9 Dec 2026 14:16:03 -0600")
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
Date: Thu, 10 Dec 2026 07:17:13 +0100
Message-ID: <87wlphhd7a.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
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
Content-Transfer-Encoding: quoted-printable

Mathieu Poirier <mathieu.poirier@linaro.org> writes:

> This patchset provides minimal functionality to start a Realm VM
> from an Arm RME capable host using the following command line:
>
> qemu-system-aarch64 \
>  -M confidential-guest-support=3Drme0,memory-backend=3Dram0 \
>  -object rme-guest,id=3Drme0 \
>  -object memory-backend-memfd,id=3Dram0,size=3D1G,share=3Don \
>  -cpu host -M virt -enable-kvm -M gic-version=3D3,its=3Don -nodefaults ..
>
> It is a refactoring of Jean-Philippe Brucker's initial work dating from a=
 while
> back.  It is based on Steven Price's latest work [1] and the integration =
branch
> that comes with it.  It is also compatible with Michael Roth's third revi=
sion of
> his work on guest-memfd convert-in-place [2], rebased to QEMU master.
>
> It was tested on the QEMU SBSA machine.
>
> For convenience a repository is hosted here [3], along with the TF-A [4],
> RMM [5] and kernel [6].  Instructions to compile and run the entire stack=
 are
> here [7].
>
> Of all the issues raised by Gavin in this post [8], only the last one, i.=
e (5),
> has yet to be addressed.  The other ones have either been fixed or commen=
ted on.
>
> [1]. https://lore.kernel.org/kvm/axLnQQFSSNMOM03U@FCCLS0092175.localdomai=
n/T/#m5d3adf264c838d59a8a90750be171ffda90635db=20=20
> [2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@am=
d.com/
> [3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v7?ref_typ=
e=3Dheads=20

I fetched this.  Doesn't compile on my machine:

[4175/7590] Compiling C object libqemu-aarch64-linux-user.a.p/target_arm_cp=
u.c.o
FAILED: [code=3D1] libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o=20
cc -m64 -Ilibqemu-aarch64-linux-user.a.p -I. -I.. -Itarget/arm -I../target/=
arm -I../common-user/host/x86_64 -I../linux-user/include/host/x86_64 -I../l=
inux-user/include -Ilinux-user -I../linux-user -Ilinux-user/aarch64 -I../li=
nux-user/aarch64 -Iqapi -Itrace -Iui -Iui/shader -I/usr/include/capstone -I=
/usr/include/glib-2.0 -I/usr/lib64/glib-2.0/include -I/usr/include/sysprof-=
6 -fdiagnostics-color=3Dauto -Wall -Winvalid-pch -Werror -std=3Dgnu11 -O2 -=
g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=3D64 -D_LARGEFILE_SOURCE =
-fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=3Dzero -fz=
ero-init-padding-bits=3Dall -fzero-call-used-regs=3Dused-gpr -fstack-protec=
tor-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-over=
flow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-fal=
lthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes -W=
nested-externs -Wold-style-declaration -Wold-style-definition -Wredundant-d=
ecls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Wwri=
te-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value -=
isystem /work/armbru/qemu/linux-headers -isystem linux-headers -iquote . -i=
quote /work/armbru/qemu -iquote /work/armbru/qemu/include -iquote /work/arm=
bru/qemu/host/include/x86_64 -iquote /work/armbru/qemu/host/include/generic=
 -iquote /work/armbru/qemu/tcg/x86_64 -pthread -DSTAP_SDT_V2 -fPIE -DWITH_G=
ZFILEOP -isystem../linux-headers -isystemlinux-headers -DCOMPILING_PER_TARG=
ET '-DCONFIG_TARGET=3D"aarch64-linux-user-config-target.h"' -DTARGET_ARCH_P=
REFIX=3Dtarget_arm -MD -MQ libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.=
o -MF libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o.d -o libqemu-aarch6=
4-linux-user.a.p/target_arm_cpu.c.o -c ../target/arm/cpu.c
../target/arm/cpu.c: In function =E2=80=98aarch64_cpu_dump_state=E2=80=99:
../target/arm/cpu.c:978:9: error: implicit declaration of function =E2=80=
=98MACHINE=E2=80=99 [-Wimplicit-function-declaration]
  978 |     if (MACHINE(qdev_get_machine())->cgs) {
      |         ^~~~~~~
../target/arm/cpu.c:978:9: error: nested extern declaration of =E2=80=98MAC=
HINE=E2=80=99 [-Werror=3Dnested-externs]
../target/arm/cpu.c:978:36: error: invalid type argument of =E2=80=98->=E2=
=80=99 (have =E2=80=98int=E2=80=99)
  978 |     if (MACHINE(qdev_get_machine())->cgs) {
      |                                    ^~
cc1: all warnings being treated as errors


[...]
