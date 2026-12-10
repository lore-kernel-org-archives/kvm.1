Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.129.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888058;
	b=aF8fgu06ILP4CxIovAIP1wv0PqJYHinauBnrKh0rxzfZ4qtbtRoGLsr27+s1KOE3AqpU
	 ZTR8AX/LC6RYP9CV9vb8/hExCeviRAFKWq+GTXQAS7M6xbpMhDxUHp2QBUUevEjOhOp9U
	 9oiB9XP9QCN7mMw33d0SK0jQqG3zU0nZ9g54UtomP9zYMxn7GoIFuKMLVHA1+mG4Nj7Tz
	 uzTryILVBGDVI5VVz3fyYmons06/61Sv0BGP2U51Cl3SgWarmodUwAL5ERNLG7N4vAAJu
	 D/zQorcoDEtw+7z4BSdeq67UGvRP/mcoLD2pTEAHcB+XZ+dEnnxRThp6UTwQ17l95lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888058;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Content-Type;
	bh=PR+S62tYH+prQ6IH1YRQp33Y/a6DKCcHPzqyQagdIzM=;
	b=JyiAgVPobfqaDjKyx+g9rsELy1O6VG5RdzCZwD0sEdmvXVnSTz3rmZBExZbdhjF45shG
	 sMj5MdK+6vpbpxxV5EpzZgNyPEjVprKxCOBB6Z7EcNCYNGVGIakTRYQFsEgYbtl95madn
	 1lhFnkC9bEZ1GS7rnMlBtFZu4/Zz/TZjDMIoqksguxivwXiS/G6j/OJVS8IwEsQ/sfZJD
	 z34iO6t+x7kdLvO7b6uE58FugeXRgBH8tqfkxXfIESKICBiY2A1r8YzQeIH0ASO70ByxN
	 YraMjWQLQHtilJ1fBp5YNYcqcyUiFAkKAniBQ5UWUhs2VhW86wBvd0XrBIyqvWMU4Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pond.sub.org;
	spf=pass smtp.mailfrom=pond.sub.org;
	dkim=pass header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=VzAq3u1P;
	arc=none smtp.remote-ip=94.130.129.15
Received: from oxygen.pond.sub.org (oxygen.pond.sub.org [94.130.129.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34079606A336
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 07:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34079606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pond.sub.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=VzAq3u1P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
	t=1796888040; bh=Iu90BgCL/vR2I0r+qxQPwGqwIlx+8ljyS4lW48aXkbQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=VzAq3u1PVbjPXpRUcPwsZjCg4w7YPh7dmeu/j8iy6lrZZdmRRAZJlWx0EXEKsTiqB
	 hqvvcLPd/AfUF9yNYug0/xek7/3LZIJhxxAl1Ln+B0jrCP5gvkb62NhMbFHlCQIU4r
	 JF2THllWanJ+zDcHS/JrPq04D4wcD8efr/LClBWo=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de [79.208.69.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by oxygen.pond.sub.org (Postfix) with ESMTPSA id E414920EF8;
	Thu, 10 Dec 2026 08:33:59 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
	id F13D521E6A04; Thu, 10 Dec 2026 08:34:13 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  peter.maydell@linaro.org,
  eric.auger@redhat.com,  eric.auger.pro@gmail.com,
  richard.henderson@linaro.org,  pbonzini@redhat.com,
  philmd@oss.qualcomm.com,  eblake@redhat.com,  zhao1.liu@intel.com,
  cohuck@redhat.com,  skolothumtho@nvidia.com,  mbawa@redhat.com,
  shaju.abraham@nutanix.com,  jsnow@redhat.com,  crosa@redhat.com,
  kvm@vger.kernel.org
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com> (Khushit
	Shah's message of "Tue, 8 Dec 2026 15:39:15 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Date: Thu, 10 Dec 2026 08:34:13 +0100
Message-ID: <87ld5xh9my.fsf@pond.sub.org>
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
Content-Type: text/plain

Khushit Shah <khushit.shah@nutanix.com> writes:

> Hi All,
>
> Here is v5 of the RFC for named CPU models on Arm64/KVM.
>
> Based on Eric Auger's customizable host-model series:
> v11: https://lore.kernel.org/qemu-devel/20261203171020.2594683-1-eric.auger@redhat.com/
>
> Previous v4: https://lore.kernel.org/qemu-devel/20260921123249.1708067-1-khushit.shah@nutanix.com/
>
> branch: https://github.com/khushit-shah-nx/qemu/tree/rfc-v5
>
> Background:
> =============================================================
> Currently QEMU only supports -cpu host/max for KVM on Arm64. This blocks
> live migration of VMs between hosts that differ in CPU features.
>
> This RFC proposes hierarchical named models for Arm64 under KVM. A named
> model is a strict contract of the CPU features exposed to the guest, so
> the same model resolves to the same guest-visible ID registers on any
> capable host. Models can be customized further by overriding individual
> ID-register fields (e.g. SYSREG_ID_AA64ISAR0_EL1_SHA1=0).
>
> On top of the models, this series adds the QMP introspection support on
> Arm that the management layer already depends on for x86:
> `query-cpu-definitions` lists the models a host can run and reports
> blockers for the ones it cannot, `query-cpu-model-expansion` resolves a
> model to its full set of properties, and the new `query-cpu-props-info`
> reports the values the host supports for each property. The aim is feature
> parity with x86 so existing tooling can consume Arm named models with
> little change.
>
> TL;DR examples:
> =============================================================
>   # Boot a named model
>   qemu-system-aarch64 -cpu grace-v1 -machine virt,accel=kvm ...

qemu-system-aarch64: unable to find CPU model 'grace-v1'

Do I need an ARM box for this?  Or am I doing something wrong?

[...]
