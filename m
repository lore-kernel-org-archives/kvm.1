Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.129.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900633;
	b=hU3fziJ2RNfDrZwcftXVmqlkmJoXbtB7RAWrjpr/7+Gk/JLOskW+YzZWFxXlEITHMsql
	 Y30GEIvfP+lAD+tRRj1RU/L9jNQ4MK5c+U9SRwA42E04IncGmP1r7dbXOdsjJUjgGJazL
	 rn2/RtrEjeZ2o2hHon0l84uTWLZ1L/Dt6pjcz5MUj+j5EXOmhUCAxMQ3gcn7SBc4Wt7J4
	 bRFHCh1LjKlZxyVJ28KVsnN6BQWIOeIbSqsMwTNO2V4g4x4vSXjzo9kCAUAe2DScQErGx
	 k/Urh2YeQzv8krMvQCbCjg7wyvWcr+ZYrzd2jJkv8iJFMu7mB9nZgah7JuhH179G6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900633;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g3b6U36eSAs+OL22LHHzJ7XSUkC/GXhzepQChrlCM08=;
	b=RzjKK9cumtkwo9GQmQLRFX+nMfrzF0dBwfc20CV0MHKe3hjaXhg7qmj2QRc5LOQZvMtm
	 GXvzCyoKQoU9RNtV/IxK2wvMYxfUr6/XA+EBvj80Xb1N8jVKeHMj7+UnVXkzUDAahwwLj
	 a8Y/P/sb34r/+9Y18OVnZLcFBUDUb27GXfpY3/RrZufGND7zqbdwAFXD8ZvrA1PU/4gBJ
	 mPKLAlbYDolXJl6b/MpvPOOHRn/2euVjGPIoGUmoHhMw//13exx2VjOlLjkXIyybtzTCq
	 rjhrUBJtGFfRiFs03k2RofhwbQ1zorid9pPn2arBp0YEaajsReKvUw0DPAza+0V9FJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pond.sub.org;
	spf=pass smtp.mailfrom=pond.sub.org;
	dkim=pass header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=kbNo1QPx;
	arc=none smtp.remote-ip=94.130.129.15
Received: from oxygen.pond.sub.org (oxygen.pond.sub.org [94.130.129.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A88606A31D
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 11:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=kbNo1QPx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
	t=1796900609; bh=D3lbF72nJugQm4oT6H7ZXNCHIKwiJ6sosvdGya/JTUI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=kbNo1QPxzsjZI5fcb9cgv5a70/FiP4csOEGUxmJEzzrUz886APT1xtQwt33s8aWbL
	 uT2VijhbEUS4DRISo/g4XnCkYCZ3Ozc6hg7Up65AJ1mgsoZguw7GEnmSUZwQAY3plA
	 Lax7Gn7dInhkQ3q0UzU3E1HMXsI6qMywtlZTPGRg=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de [79.208.69.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by oxygen.pond.sub.org (Postfix) with ESMTPSA id 0865620191;
	Thu, 10 Dec 2026 12:03:29 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
	id 3773821E6A04; Thu, 10 Dec 2026 12:03:38 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,  "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,  "peter.maydell@linaro.org"
 <peter.maydell@linaro.org>,  "eric.auger@redhat.com"
 <eric.auger@redhat.com>,  "eric.auger.pro@gmail.com"
 <eric.auger.pro@gmail.com>,  "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,  "pbonzini@redhat.com"
 <pbonzini@redhat.com>,  "philmd@oss.qualcomm.com"
 <philmd@oss.qualcomm.com>,  "eblake@redhat.com" <eblake@redhat.com>,
  "zhao1.liu@intel.com" <zhao1.liu@intel.com>,  "cohuck@redhat.com"
 <cohuck@redhat.com>,  "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
  "mbawa@redhat.com" <mbawa@redhat.com>,  Shaju Abraham
 <shaju.abraham@nutanix.com>,  "jsnow@redhat.com" <jsnow@redhat.com>,
  "crosa@redhat.com" <crosa@redhat.com>,  "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
In-Reply-To: <E88C69BC-EC1A-4567-876E-A4E865541FF4@nutanix.com> (Khushit
	Shah's message of "Thu, 10 Dec 2026 07:47:54 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
	<87ld5xh9my.fsf@pond.sub.org>
	<E88C69BC-EC1A-4567-876E-A4E865541FF4@nutanix.com>
Date: Thu, 10 Dec 2026 12:03:38 +0100
Message-ID: <874iclgzxx.fsf@pond.sub.org>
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

Khushit Shah <khushit.shah@nutanix.com> writes:

>> On 10 Dec 2026, at 1:04=E2=80=AFPM, Markus Armbruster <armbru@pond.sub.o=
rg> wrote:
>>=20
>> !-------------------------------------------------------------------|
>>  CAUTION: External Email
>>=20
>> |-------------------------------------------------------------------!
>>=20
>> Khushit Shah <khushit.shah@nutanix.com> writes:
>>=20
>>> Hi All,
>>>=20
>>> Here is v5 of the RFC for named CPU models on Arm64/KVM.
>>>=20
>>> Based on Eric Auger's customizable host-model series:
>>> v11: https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__lore.kernel=
.org_qemu-2Ddevel_20261203171020.2594683-2D1-2Deric.auger-40redhat.com_&d=
=3DDwIBAg&c=3Ds883GpUCOChKOHiocYtGcg&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86y=
rVmSMkBp0&m=3D0npE2Ck72J6yMfKV0qh9tHbTkLiz7y-69ETCIdiMr3EYUZvUf7r6Q_k7EOAna=
P1x&s=3DrKo9XDbWwM9o5n0KZmymSm3L8TpBFGUwTrZDhOYkEUg&e=3D=20
>>>=20
>>> Previous v4: https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__lor=
e.kernel.org_qemu-2Ddevel_20260921123249.1708067-2D1-2Dkhushit.shah-40nutan=
ix.com_&d=3DDwIBAg&c=3Ds883GpUCOChKOHiocYtGcg&r=3DPGWMyignA0NiDmTlyP7vOTHoz=
Bws_VN86yrVmSMkBp0&m=3D0npE2Ck72J6yMfKV0qh9tHbTkLiz7y-69ETCIdiMr3EYUZvUf7r6=
Q_k7EOAnaP1x&s=3DXVvueMB3ccL5olW9Sp3R51RVm1g_FJUcI3sKAZ7PUGw&e=3D=20
>>>=20
>>> branch: https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__github.c=
om_khushit-2Dshah-2Dnx_qemu_tree_rfc-2Dv5&d=3DDwIBAg&c=3Ds883GpUCOChKOHiocY=
tGcg&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0&m=3D0npE2Ck72J6yMfKV0q=
h9tHbTkLiz7y-69ETCIdiMr3EYUZvUf7r6Q_k7EOAnaP1x&s=3DLYdIN4heKepK6a4nrS2iL53Z=
s3ervOrJ2wDJb19bqd8&e=3D=20
>>>=20
>>> Background:
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>> Currently QEMU only supports -cpu host/max for KVM on Arm64. This blocks
>>> live migration of VMs between hosts that differ in CPU features.
>>>=20
>>> This RFC proposes hierarchical named models for Arm64 under KVM. A named
>>> model is a strict contract of the CPU features exposed to the guest, so
>>> the same model resolves to the same guest-visible ID registers on any
>>> capable host. Models can be customized further by overriding individual
>>> ID-register fields (e.g. SYSREG_ID_AA64ISAR0_EL1_SHA1=3D0).
>>>=20
>>> On top of the models, this series adds the QMP introspection support on
>>> Arm that the management layer already depends on for x86:
>>> `query-cpu-definitions` lists the models a host can run and reports
>>> blockers for the ones it cannot, `query-cpu-model-expansion` resolves a
>>> model to its full set of properties, and the new `query-cpu-props-info`
>>> reports the values the host supports for each property. The aim is feat=
ure
>>> parity with x86 so existing tooling can consume Arm named models with
>>> little change.
>>>=20
>>> TL;DR examples:
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>  # Boot a named model
>>>  qemu-system-aarch64 -cpu grace-v1 -machine virt,accel=3Dkvm ...
>>=20
>> qemu-system-aarch64: unable to find CPU model 'grace-v1'
>>=20
>> Do I need an ARM box for this?  Or am I doing something wrong?
>>=20
>> [...]
>
> Hi,
>
> As named CPU models are KVM only for now, you need an ARM64 + KVM box
> to test named CPU models/qmp calls. And Neoverse-v2 / v3 (or Arm-v9.0
> compatible if you are happy playing with some ID regs) hardware to test
> happy paths.

Please state that clearly in future cover letters.  Thanks!

> I have only been able to test the series on Neoverse-v2/v3 hardware, it
> will be nice to test it on other hardware.
>
> Thanks,
> Khushit
