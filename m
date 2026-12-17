Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476140;
	b=pf4g92hod5QOvmtfe21qIFEtMe9JJslYbWNWZv7uiSkW5yq31KdgGjXHVIbhibCHCopv
	 smogeW4BAuLUCh3suPUvIzGBv05276l8oizOp+K8hAr1LiJTYeI1OR/bMpVlLqWraUI3G
	 6iKjqCVSPrJ3zn+fifJMB70jbwzwl9CsJkEqrBbT7ngLjvmhYC5+BbV8SyCAbizNaPYxk
	 oHwV9VujjHZ8Gl1IEO+bS84lO07Ps4z40PSih0uWjXfBYXmP+lDM8nID2e+o6Qs2edOkt
	 y+qN/2aNAEAaqPpknZ1Ug9T+g7i+BHIZ7pWwuCzZiOCTc/UKyxFko7iiHVh+eodeiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T1trX4d3lhmkIDJ41QCqYVonFrJ4mtmYATp4vc15Oi4=;
	b=4sw+WW0YYs1DdZ4KpHov/E6GMQX+8HDOyFopA9LUHwrPsrqIvli/NcHx35ZH8XmCF826
	 giixH+2UjSybxdCNqrnS6/pAYUTI0y9kD9t1GnL6qdrH4ZWfukZwqny+pZwRwgpNCBH1Q
	 eDvW7qESXwAO8/gAbY/DQ7toA3hPGBNgekj6dU+ONNwCFTpT1MZs3ix793D0+FWDW2GvQ
	 8ZHrsVEiuNHZ0dNUC7Q9l/lV265ib5AVMeMMeUH/+UhgnN7O8qUgP3wEL/0svfmOmQG5z
	 Sas6Xr5NCuoIr2w53Bc15J+tULG/M58c7ZZxX8oKENUSGFfF19HZTgmyB19kTdy2iUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHfyHmTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951DB606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHfyHmTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F831F00936;
	Thu, 17 Dec 2026 02:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476140;
	bh=T1trX4d3lhmkIDJ41QCqYVonFrJ4mtmYATp4vc15Oi4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gHfyHmTcShH3mrk0ixNbHtltpkGfqrVOkgwOamXeZnr1YNUIWRk1yPqaPbtEe/9ZN
	 xq7cxk1VFDRXfIbxQL7LWP9K2lej9QwysmGlQBwYpsSm7A0kPVmqZSBrix4F7dKS4+
	 jMMoZ5JtAlh6E0Zv4t20E/dJQYlTRLpsCP/pmrwkJA1hS4hFC5afZ6KLpFkkaoldJC
	 Oaxm5SnQ0KorPnJ6UVF7JkdwoOjDh4aGV7lc/MIsA0uFPNLYCDcg6vtNimrkb3nLDt
	 O1mQSICiCo1+r8N0PWRC2l4lzzzmF81Whj0jWQe6ftgbbIWVXiQYZrAtE21z9ITcZT
	 famBOwNDZIArw==
Message-ID: <sashiko-outbox-274385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] KVM: x86: split vcpu->arch.hflags into
 nested_guest_state and smm_mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maxim Levitsky" <mlevitsk@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261217024854.400060-3-mlevitsk@redhat.com>
References: <20261217024854.400060-1-mlevitsk@redhat.com>
 <20261217024854.400060-3-mlevitsk@redhat.com>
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
Date: Thu, 17 Dec 2026 02:55:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: x86: commit message calls nested_guest_state
  nested_guest_mode
--

commit 78b18fff18f584d94598d7c9220db81920773b68
Author: Maxim Levitsky <mlevitsk@redhat.com>

KVM: x86: split vcpu->arch.hflags into nested_guest_state and smm_mode

This commit splits vcpu->arch.hflags into separate nested_guest_state and
smm_mode fields in struct kvm_vcpu_arch and updates all callers.

> Split vcpu->arch.hflags into nested_guest_mode and smm_mode to prepare
> for converting nested_guest_mode into an atomic variable that will contain
> nested guest state that is exposed locklessly for other vCPUs.

[Severity: Low]
Should both occurrences of nested_guest_mode here be nested_guest_state to
match the subject and struct kvm_vcpu_arch?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217024854.4000=
60-1-mlevitsk@redhat.com?part=3D2
