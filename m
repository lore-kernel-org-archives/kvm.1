Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838810;
	b=fkJj7kVCamSyHGFzGh1oZhZZ+do/EQSmwlH/ymij0OxqPS9O+/uVoRE+0QX2qO68fXux
	 utSeNlp1WkDQh3AqRJ1R0O/Hgo1yRcH+bcLdc7uKVjUBTDmv/qZlf5WM0PeVUuUyRR0/T
	 b5UvVoB9BZoHeyLYO2aBd9NAfOmA0KrOPFRTXxxKGDWTwLuKQ/sD62apt8TsFbxQ7QhjR
	 BxziqiaQb7DVxbRzNTBW3vXazPtwkHNl1k8VeI5LDZzwBSQdzwW23Sw1uTyXUyx+2dqOm
	 Yitru/fVlKPnorpuGqBNBiUuhxohAj7vTb0vc7oOggNM0jEmX90kSZj0Wx0L225botA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C6OmBhURzmn+Riczy0LhrUhd0Y0NXs5l5EIZZRS1QOQ=;
	b=KCllg0kCwWKKRYZJl8IWKWy3HQkdLP6VxxXYEtJ4buBHEyw+f1m0MycrL0NIBXeJTTaX
	 AdgubDNlv4bpyJOtqfOxyVnhYXrirR/fatZ7aM+JJKJ8iOrUaRGJ6PPVvNm6tuO15b40j
	 WFKQ7syX9CinufzUajQ39jsLKpBzlxu8VjrI1ABALn1Hp5sm+WC24qGZ265v6uKejo1LX
	 r50kdZgYSziYEhaS9t+jkDt1z0ooMEsEinOiex5UTIl6KnZ3CTpBhWdrhhuYOX8R5bLtj
	 y0KuX3SWk3ahyY5qz0geub1oGguhtdun4IMRps2rGIz5CtSzgyqLvy8IdRuLvwW6eug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlDI2fx6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCA8606A333
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlDI2fx6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABB731F000D9;
	Mon, 21 Dec 2026 07:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838809;
	bh=C6OmBhURzmn+Riczy0LhrUhd0Y0NXs5l5EIZZRS1QOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RlDI2fx6fAznekLkDcdQNVX3JqbYrN4aNDDgWvoop2pzb5lV+aqIS64Z/AlqHNwfe
	 jEePib+loe01MUNcsCyH2vt2CBAj+sMN+gdqQ73qVDA4iHm76QIVVHPSHfSGBT7rDw
	 CQ1J9XKZ6pejrQ2Y7WlqTqVg1eAobYsEODWBAAuAcmfCc0OqTO3w9fqZ2CcQQ9HmH1
	 OmyimdQQJcT2VTjse/+ExebbGha/+uz/q0E7FEzvVrjIUIOg7DBx2F9WYNtmJDQDir
	 zFdaTxQEdI0vtZHipIG1D6c9sAH2ocsRFAzu2vgvceUNh0A3tuUZ23HF20WzMvKZI4
	 SBhSQESw0IBsw==
Message-ID: <sashiko-outbox-281116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 03/10] Documentation: KVM: Add RISC-V PVM
 specification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-4-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-4-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:40:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: KVM: riscv: malformed reST inline literal in pvm-spec.rst
--

commit ca36ff3184b9436cc1a6a6e11682b239f5d5805d
Author: Ruoqing He <ruoqing.he@lingcage.com>

Documentation: KVM: Add RISC-V PVM specification

This commit adds Documentation/virt/kvm/riscv/pvm-spec.rst describing the
RISC-V PVM design, wires it into Documentation/virt/kvm/index.rst, and adds
the new directory to MAINTAINERS.

> diff --git a/Documentation/virt/kvm/riscv/pvm-spec.rst b/Documentation/vi=
rt/kvm/riscv/pvm-spec.rst
> new file mode 100644
> index 0000000000000..70b6baefdb859
> --- /dev/null
> +++ b/Documentation/virt/kvm/riscv/pvm-spec.rst

[ ... ]

> +Guest ``ecall``s outside the PVM hypercall range are SBI calls and are
> +virtualized by the host (BASE, TIME, IPI, RFENCE, HSM, SRST). HSM and SR=
ST
> +operate on virtual harts and exit to the VMM without affecting physical
> +harts or resetting the host.

[Severity: Low]
Will the trailing "s" directly after the closing double backticks around
ecall break reStructuredText inline literal parsing?

Docutils requires whitespace or closing punctuation after an inline literal
end-string, so make htmldocs will emit an "Inline literal start-string
without end-string" warning (failing builds with SPHINXOPTS=3D-W) and render
the raw backticks verbatim.  Inserting a backslash-escaped space before the
"s" or writing "ecall instructions" would avoid the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D3
