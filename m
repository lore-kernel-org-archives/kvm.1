Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613079;
	b=t1pxgWc82o+Ll+JF3mqH1+GS8WHHgzMtq33ImybVZSGn5jnfOc/4SzTNHD6tHTjb3G8x
	 mUk1DCxXmekq5UvrSISaq3QnjohK7j8MP+wR9kWpWb+NbPRlhb8X50z4pffV5ZeA20fgv
	 M3FC79hlPShq+5ZFfeZM4/t5BAIRfag3U+20jCiHQGjEHgIOdYoe1WpUaQvDkmtMuG9Jk
	 hy8c5lzgfPDWhdas2234+goPhagCjnz0nU2K7OiIlmgnV6Lo8IHJle8DThlEecqlUbEAv
	 7fDeUTQ0PCi78HETByA7acoSvgqrgo8BfvBSOM52FGvAhLXCBnZ/epoBqlcs912pamg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613079;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6HlhsH2QYTdiGB2MLdSPXUkG35kPiiwQi1mBgh4IFYI=;
	b=Jc009I9xP9rUQ4PDYRRRJcwLINPpPCH+wBfXt9PeUOpqJ70e+tZdusaJUS8SHF1qW2jP
	 TnAYaXc+Ugkks1g0eoTs2RIE+ekLccWee9pDRP0Fr+OZFkZGhDblQn7tcMXaysBZ1VR2L
	 aAqZAFV/YYngmUaj3t+Qy9UDNe7uJlKcpOqsKmdMd2jVsZrgRCI7H98j4PIPlP3Er8k1L
	 cdRDXfdzUgZZ4c5oejP0I8n1t2FuOldRFksrPZFDRYdfgTk1rY/q57yx4WosEsFRj4BnE
	 XYiMGXyDyao80yl7bsCia+Cf7ML2AU7VNAf61kaS/CHtlrldqTLGQtDYOFQDhwX2xbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=LElXQYYV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3L0j0ITI;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCAF606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=LElXQYYV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3L0j0ITI
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4CAD11400104
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:57:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 18 Dec 2026 11:57:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797613077;
	 x=1797699477; bh=6HlhsH2QYTdiGB2MLdSPXUkG35kPiiwQi1mBgh4IFYI=; b=
	LElXQYYVwBjtIZtQT4ba5omYAt/la9shEO9nqGH7omnfWL0i0N+lckgLcjl5gN2g
	Q+1KRerwgD1lUvMj+9kIN04VoOEtN1B8a+X/HIISe2rPGZKt4MCyTrzxc9hdp18f
	kLpyNdk4F4gSyDZeUg8BwFK+Wq+eQajhaQCQKpYNuLO3HDsn49TdgCSlj2BF/U/K
	iS9XldElwTBo6jJYM3t6j/rBxer5XwY/MnPmCC2GuSzKMyfNocXudzv07fklUT4w
	YZ7D0HZW3T7r14iUKNmND54dcsFnq+842HY263HzmTf+z3skpmXfdto2AIqCT9EM
	n38YDHY7EtVfvZ9Y3i/wSw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797613077; x=
	1797699477; bh=6HlhsH2QYTdiGB2MLdSPXUkG35kPiiwQi1mBgh4IFYI=; b=3
	L0j0ITIfD6JVX+hS0BkhoWQfgjcEUg82IepchT/aaJuqRiILGkFKfUPIjc9Ik1Mh
	dYwiLTADGh2qszy5zudCi27IRWv+hJik9Jq4KM+60dtp/fYyEBelSOqXv0bTakdE
	NAxhixTVnS4ylkmAdzxGwo5pDmYbyJiiLcCpCW5rPwLSOXDloB+bysmzxdQ0RcCZ
	bfzMJuwg/e1mBiZb9G9YtaOdYEChWEE1p3J7pPc8tMq1c+3Jga3kUBXr0GXgJwLh
	CGnb4RSIHUqnZFdmnRW78Apgq4saDAbo7DUgKxiCz2GetIhLI7WdLdajn0JxPi9R
	VgVmF03pIK7OLKyBIVacA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797613077; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KaE5pDh054TThsVL5kVHG55nspdCNl2CDEGkoosVpJ4pQv+
	I9NeEybQJx5f6vRFEI9alzPGTn+8oy6M9UQoOCsVXpgQrKtfEinrq/zwWlmKxCOx
	dg0gWBydFZEsi4srTMAOBjneabduEKqFFGztWP+3TYjnnWmxniM7U4HyAuikqwBc
	aMzKZRQ0axPVmZHUAL/Lk9xuDrB6n2DA2qQLJGMHNatNd0xsFeLVa2N4XtaVzjSw
	8S0/erT7Aq6znkvzUMEJfwDgx3kUbbfFK+Vad3yx+ja7GCB/pfpFzNi3XkrU4H4j
	GFyz9XppaJXLIeRPOxvMZJuGC+5udUydMHI7jIg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:j8+NxYai+/M6rrPLJljYkYkrgeIG3l5o2860egR/jac=:8RXNGi4jKOsnAxszYMn+NyzBZwKgCsyNr0yWspA4BLQ=;
X-ME-Sender: <xms:FGYla7SGgZIEhYsZx6i58f8gif80qbcit2dCAtd_EeZL-XJQc_Xsfw>
    <xme:FGYlazzTSmnOVmqT2fcoQXdi0F3O1tR39Vb0tutLr9Xrat48yyKePh4SMlTqt-JzW
    _7TposgFwxFJ9tvof1rPj6BhL06gGkkbJ7KN9c4100J9t2csxwDoQ>
X-ME-Received: <xmr:FGYla13m3T-PfEugirfP7TzpB1OK9w2aILKlWmdznejEnYrpAqGvzMEUe8GDsw>
X-ME-Proxy-Cause: dmFkZTG0emsqXBeH4/Q0LXzEmKdWnnzBw0P73PBPq/CHyOWFwdE3GttbPVSZLw7oFVLo69
    lL3QnCdPRAqBaK5ehpuGDYdr386TElGaecJZqdrpeTBLmeqGEsRHU/HL38XmPLONomjU+v
    TWdObaOZfHx8rfmJ0l+pLqLFMqaagKPd4hMX2mmCKwJA4jf/MAho4MHn8vsKuq8jcqA1dW
    yJw/Nj7n5VeHuy0h5mBWVrKR7XVDi8GoDP9+I+DqAEnoBftSuVlF2qZmXJvFaarCvtYq1M
    3OhyK/JRTC93Z34DWZvdAafIyg0R6D1oe3qQOohiWcAnEXpac7WpM/n6ieTEGb2uOtZOSW
    3r38pRDEBncFF0TMEbBALkTHv+1ZU6k8XGNgyKmpyL9tejUua60Vh1K2ygH0qftwenFKjx
    i5sbNLSZPe6bhv3eNqwEE+jz0hVUr4eoeFBvUtyyf+WO+Yv/WXLW2XNzXXmyX1VnA2ANww
    eK/0dzoq5c92RLSVc+5JsW3xJ8Rh8lUK8Oh1KmjtMiXPg9F6C8BRSdiyB2YDHx/0CCDkx/
    EMnDyeHeDTK6QmqI+BEJFjSYaaCus7Lc3UBaFoh82rzTFrMprkdqdWuoPI2IT2sJ6SaxND
    4rCSfd+7Q5ORtIBkpv3Tq5HZnc3iEBqmzY2tusfsODPJMoa+Pnzfh6Zhwhqw
X-ME-Proxy: <xmx:FGYla56xTmuGd3SX8VPzS0X1_Wvs-Nr0202j268ZSF2xX4HugSibrQ>
    <xmx:FGYlawXK_tJS8XZjsQop10_DtqjqNchPuBrR4K8QIvqzYAmatfSybw>
    <xmx:FGYlawDQLqGADoBFyxEKtu5HrtJBdNy2vUqu-VM8cmFVoP0KI56tIA>
    <xmx:FGYla36jufepHhrTVKmV3Ff5iBGN7mRolmLIEuLtG5ydeWnUWpRkUQ>
    <xmx:FWYla7xEsS0k8UiOKO2AmTEqwgHxwQJJJWfsfJkmSn6Iy-nLjEcv_g6L>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 11:57:56 -0500 (EST)
Date: Fri, 18 Dec 2026 09:57:54 -0700
From: Alex Williamson <alex@shazbot.org>
To: liulongfang <liulongfang@huawei.com>
Cc: alex@shazbot.org, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Simon
 Song (SW-GPU)" <xinmengs@nvidia.com>
Subject: Re: [PATCH v2 2/2] hisi_acc_vfio_pci: report the size of BAR2
 through get_bar_len()
Message-ID: <20261218095754.782e36f2@shazbot.org>
In-Reply-To: <2cb45aef-17a9-2239-2ed5-11f585f1ac00@huawei.com>
References: <20261211165300.3649359-1-xinmengs@nvidia.com>
	<20261211165300.3649359-3-xinmengs@nvidia.com>
	<20261214112338.7ffdf6e3@shazbot.org>
	<99337632-9406-8ebd-bfd6-0a60198cc5b9@huawei.com>
	<20261217215947.29c3dc31@shazbot.org>
	<c7089628-729e-48ae-76b4-f9de06e92812@huawei.com>
	<2cb45aef-17a9-2239-2ed5-11f585f1ac00@huawei.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

[joining back the list]

On Fri, 18 Dec 2026 14:57:45 +0800
liulongfang <liulongfang@huawei.com> wrote:

> On 2026/12/18 14:34, liulongfang wrote:
> > On 2026/12/18 12:59, Alex Williamson wrote: =20
> >> On Fri, 18 Dec 2026 11:56:14 +0800
> >> liulongfang <liulongfang@huawei.com> wrote:
> >> =20
> >>> On 2026/12/15 2:23, Alex Williamson wrote: =20
> >>>>
> >>>> Hi Longfang,
> >>>>
> >>>> This series looks good to me and offers a significant cleanup, remov=
ing
> >>>> all the custom handling of read/write/mmap, and closing gaps in conf=
ig
> >>>> space BAR sizing and ioeventfd.  I intend to merge the vfio-pci-core
> >>>> support for v7.5 and I'll bring this along unless you object or insi=
st
> >>>> on a precursor that drops ioeventfd ioctls as a stable fix.  Thanks,
> >>>>    =20
> >>> Sorry for the late reply. This approach has a problem. When I fixed t=
hat issue earlier,
> >>> I did consider this fallback to the emulated access method.
> >>> However, this emulation method has a limitation: it only supports
> >>> 8-byte read/write operations. For some complex devices (such as our
> >>> hisilicon device), a direct 16-byte read/write is required, and
> >>> 8-byte read/write causes problems =E2=80=94 it directly leads to a
> >>> driver-load crash: "synchronous external abort in
> >>> hisi_qm_wait_mb_ready, ESR =3D 0x96000010, faulting instruction ldp
> >>> (0xa9400460)."
> >>>
> >>> Therefore, this solution is incomplete. =20
> >>
> >> Hi Longfang,
> >>
> >> I'm a little lost.  My read of the changes here is that the exposed BAR
> >> size is the same as the current mainline code, including the PAGE_SIZE
> >> constraint for reducing the BAR size for migration.  The BAR should
> >> therefore have the same access through mmap.
> >>
> >> The read/write access has always used the vfio-pci-core handlers, only
> >> bound by the reduced BAR size, now in the core rather than the variant
> >> driver.  None of these have ever supported 16-byte access.
> >>
> >> The ioeventfd also only supports up to 8-byte writes, but this series
> >> is only limiting it to the exposed half of the BAR.  It's not a new
> >> access mechanism.
> >>
> >> The only other effect is that this change enables the emulated BAR
> >> sizing in config space, but it's governed by the same resulting BAR
> >> size, which appears to be identical to mainline.
> >>
> >> Which if these is your concern, and can you identify exactly how the
> >> device is exposed differently?  Thanks,
> >> =20
> >=20
> > Hi Alex:
> >=20
> > This issue is not a concern, but a problem actually found in testing. I=
n the modification
> > approach of that earlier patch (Fixes: 6abdce51af1a ("hisi_acc_vfio_pci=
: Restrict access to VF dev BAR2 migration region")),
> > I did try using the read/write approach, and it crashed directly:
> >=20
> > `qm_mb_read` in `qm.c` uses the ARM64 `ldp` instruction to read 16 byte=
s, and `qm_mb_write` uses
> > `stp` to write 16 bytes ("mailbox is 128 bits and requires a single rea=
d/write operation").
> > KVM MMIO emulation can only handle single-register load/store (=E2=89=
=A4 8 bytes): `arch/arm64/kvm/mmio.c`:
> > `data_buf[8]`; for `ldp`/`stp` (16-byte paired register), ESR ISV =3D 0=
 (no valid syndrome),
> > so KVM cannot decode it and takes the NISV path, injecting an SEA or `K=
VM_EXIT_ARM_NISV`.
> > QEMU's `kvm_arm_handle_dabt_nisv` only injects `ext_dabt_pending` witho=
ut emulating
> > =E2=86=92 the guest receives a synchronous external abort
> > =E2=86=92 the driver crashes.
> >=20
> > As this result shows, read/write access has only ever allowed 8-byte wr=
ite operations,
> > and this limitation actually causes problems on devices that require 16=
-byte writes.
> > Therefore, the problem is not with moving the BAR size restriction from=
 the device driver to
> > the vfio core framework; rather, automatically degrading to read/write =
access for
> > unsupported BAR sizes is incomplete =E2=80=94 it needs to take into acc=
ount that these
> > devices have a requirement for 16-byte read/write access.
> >=20
> > Thanks.
> > Longfang!
> > =20
>=20
> Hi Alex:
>=20
> This patchset of modifications carries an issue that can cause a kernel p=
anic.
>=20
> Root Cause
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> HiSilicon QM mailbox hardware strictly requires single 128-bit (16-byte)
> atomic bus transactions. However, KVM MMIO emulation and vfio-pci-core rw
> paths only support up to 8-byte accesses.
>=20
> When get_bar_len() returns 32KB on a 64KB-page host, vfio-pci-core silent=
ly
> drops VFIO_REGION_INFO_FLAG_MMAP instead of failing. QEMU then falls back=
 to
> trapped MMIO emulation, which breaks 16-byte mailbox accesses and crashes
> the guest.
>=20
> Old vs. New Behavior
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Original driver: Hardcoded VFIO_REGION_INFO_FLAG_MMAP. On a 64KB-page h=
ost
>   with 32KB halved BAR2, QEMU's mmap() failed immediately with -EINVAL,
>   preventing the VM from booting with a broken device.
> - New patch: vfio-pci-core sees 32KB < PAGE_SIZE and strips the MMAP flag.
>   QEMU skips mmap() and boots the VM with MMIO emulation, leading to a
>   runtime crash when the guest touches BAR2.
>=20
> Crash Flow (Reproduced on 64KB-page ARM64 Host)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> 1. vfio-pci-core omits VFIO_REGION_INFO_FLAG_MMAP (32KB < 64KB PAGE_SIZE).
> 2. QEMU registers BAR2 as trapped MMIO instead of mapping it in Stage-2.
> 3. Guest loads hisi_sec2; hisi_qm_wait_mb_ready() -> qm_mb_read() executes
>    a 16-byte paired-register load instruction: ldp (0xa9400460).
> 4. Stage-2 fault traps to KVM with ESR_EL2 =3D 0x96000010 (ISV=3D0). KVM =
cannot
>    decode 16-byte ldp/stp instructions and exits via KVM_EXIT_ARM_NISV.
> 5. QEMU's kvm_arm_handle_dabt_nisv() injects a Synchronous External Abort
>    (ext_dabt_pending), causing an immediate guest kernel panic.

IIUC, there's a scenario where the current mainline driver exposes the
MMAP flag in REGION_INFO, despite the fact that mmap will
deterministically fail due to PAGE_SIZE, while at the same time, the
device requires mmap support to perform 16-byte load/store operations.
Further, you rely on a specific error behavior in your VMM such that
the VMM commits to the mmap access path based on the REGION_INFO flag
and will fail the entire VMM if that mmap is not successful.

Did I get it right?

If so, this is incredibly broken behavior.

This series is CORRECTLY reporting the MMAP flag for the device,
resolving the VMM exit scenario.  If I'm getting this right, the
solution is in the driver here.  It should never expose a device to the
user for a scenario where mmap is required but not supported; the probe
function should fail.

This looks like something that needs to be fixed in the driver.  Please
send a patch to apply during the rc-cycle.  Thanks,

Alex
