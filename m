Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778354;
	b=4+m7Um8SmDdFKCeESaTjzdseeT2RPUUasF50S20359Jxlet2bJHwYAzQfOe3P0nfqgX5
	 w2+xBZaU3fu8Aeg1WznRFQARB8bNnLKxbAdO+UxgfeomWk0+D2y5/bJyC01xjDjoHQ30P
	 f564CPL5XFzdwslMF7bSnwN85rFQfsCxJb9208noOnz2zIHd7bjusngpM8EqIqbIgse5I
	 gnxIjC+CE9X4DlzHq1xyhTiCOZTM/2zx8eHR0kFJGR5mHYbTy6xyz90pMXmgT3N3K0L39
	 CIFX7TgS6AGqWQJsQdOf669ZKUOy+KCgZpoDDME6y05HBPnz6d+dkUtD4LAC+ZrHnkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M6rap1ltbm4S54mxB2LjwEgsBzMDkgepPLY6pbvxUtA=;
	b=UcKtZrcxxtEhzFxVGV442Cs4PO0YyICIjZIjHOCwb1qEbnYULpSnTTysrOfyCam9fgo2
	 aBVI50sBraeZ1GAeXkQIiqrDwzO21UeU/rErHuObL8O1kD253uWpbu3xGbLbrQ7Gu1z6d
	 5RIxvd6353ApEqdP/8ASeE2m0Xq5nyieBqmPuKQlvZ5XwyCx9qK7rkG+lJ5+X4apXuZVG
	 CqvM8H2fFUWPEZ4qBt54yVz6NUo+o/h23jCez6Vm65v+RhUjVePm8uVQP4yaQDGazYbGA
	 w6Jbe5+5UPZ9VlOmEogWqWOV3o7rOPNudxxbx+RPN36BFDXdpkW9t5b2PMMxWTd02yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fjs/3hkl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77981606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjs/3hkl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EEC1F0092B;
	Wed,  9 Dec 2026 01:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778354;
	bh=M6rap1ltbm4S54mxB2LjwEgsBzMDkgepPLY6pbvxUtA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fjs/3hklKBIXiD1X1TvClb0fJACOu1+a6pzu1Gjd58YeR2aGRMYyUwQTrqvCxa0j0
	 5qcX4W3hlujHVqW4/OwG8snnWG2y3Wj5M3HRSV0GS70eQ4Tdiuf4pZyK+ocjGX4oDH
	 k5yhQ+1JAR4t5wPlRy7chl6Op1Crk3XKp6+wAUvayJ0NDIp2ATVDqn42EqP5+laxU+
	 ZUxm7vZoRtMKGEXRB5FpDekvxlNq8siZ9WJuIZqzZIdBly6FWZ8W7pvErEaqkWJLRi
	 sdR+BGRiHSVFoKwj2SVbGCrpU7J/et7UE7Zeyy2jXgE67y5XWvEyZ8VZcHogvHDmuN
	 Iyz4TvZDOXTnQ==
Message-ID: <sashiko-outbox-257753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/27] KVM: SVM: Document number of ASIDs CPUID
 setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-3-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-3-yosry@kernel.org>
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
Date: Wed, 09 Dec 2026 01:05:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: SVM: api.rst lists 0x1000 instead of 0x10000 for AMD ASID
  count
--

commit 2922d34a4cfe3c357b709a6b8583503184ca93e0
Author: Yosry Ahmed <yosry@kernel.org>

KVM: SVM: Document number of ASIDs CPUID setting

This commit documents in Documentation/virt/kvm/api.rst that the 8 ASIDs
reported by KVM_GET_SUPPORTED_CPUID in CPUID[0x8000000A]:EBX is an arbitrary
historical value and encourages userspace to advertise a higher power-of-2
value.  It also updates the comment in __do_cpuid_func().

> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.=
rst
> index 03d5e1241196a..ad59f3756e482 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -9823,6 +9823,26 @@ the APIC ID is found in EDX for all subleaves of 0=
x0b and 0x1f, and in EAX
[ ... ]
> +KVM allows userspace to set any value (up to 0xFFFFFFFF), and emulates t=
hose
> +ASIDs by multiplexing them onto hardware ASIDs. AMD CPUs have only ever
> +supported 3 values: 0x40, 0x8000, and 0x1000 -- with modern CPUs adverti=
sing
> +0x8000.

[Severity: Low]
Should 0x1000 here be 0x10000?  AMD Family 15h CPUs advertised 0x10000
(65536) ASIDs in CPUID[0x8000000A]:EBX rather than 0x1000 (4096), and the
following paragraph encourages userspace to choose one of the values
advertised by actual hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D2
