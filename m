Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305732;
	b=Pow9FlMBxL1I6HsVmX4dElSdefXLkMaERM2ePlOTs5yhPbx9QjskByspIL2jG15uiqPF
	 mMTP7HQTvaKf75Ey0K2zzj4M0DK218F3N3hGv42smEiGZrKf3JxHCydsrpFqN4klh9W8b
	 1uyuWayFH2PLanRYdPcEI/cLdqRkbLLt6BZldmwJx5OBNK5IhHfRSfb31x6AcoWQ6Dxo0
	 BiqgBCNmpnaz2T1992bvz6uPbeloZIYYVIeEBktyFwaRSUjWkW06NU91u7mdtZsDJGvDT
	 wG1IKK6nNuCbx3UqjlVt0s2AmVwtObWpe0L+WR8wh6gYd/iFLqCb0pwlHf4pfhK5LgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3d3udbyLexeeoBVRrT58ZWqAqzac7TXObQp3i5/aVOk=;
	b=KonIXr0QkS2XqCSAPvLODk1w2Zt+nKv39CvVqUr9QcuM8JfH9aPmtobB7pW1IOm6XbGo
	 AUjqht9ECtnfCD23YExX2s9VdxI3cd1pIZmUMrX4JRYNpQicJfHTO0Lsu4rzBByS/yh9i
	 eeEOaT4NY3MUL+u1J5fP//D8aJHEJA8Cwl3F58UsMCvBHDEfC0X5WlPgCbHAwpf1zku4t
	 zpn0njoUxahZeqFR83iG8TpGGy1z1GoWOOFCwFhntyoGtT0Lx9wBHUKlwacgMOYO29wFc
	 9I0f4xvm1NwL3ZqBWhYPkkKshbJu2WAAPIJ54ZuMUpY5jwVDe5qDnFrgrM0tQOiyeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ95VWRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72AC606A33A
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 13:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ95VWRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750ED1F00899;
	Thu,  3 Dec 2026 13:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305732;
	bh=3d3udbyLexeeoBVRrT58ZWqAqzac7TXObQp3i5/aVOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HQ95VWROpGONtTtTSJd3PyS/3sEt/1HdBHLLnn2iATzIzGNEa+4iOLy8f1N0WYbV5
	 3Q/q5auc2Nol2rdrg1m3iltzC1sHyXL+TneZc74uDolH3ZG3tSLzXt+Pt00ABEvEFM
	 78kFSwpEd4MmaCVGmijv8OhUAdOf6YnbUj7B7UWk9tv+vs47FmnfP8V74JMPVZTYFZ
	 9cL2JiAESXesBFA4BWaFK3AxxSTYD5Z5+F+rjFf/GiiCDhsWSLgwvtMA6FubQKo0S9
	 i7P1kyJVihEXCACjLviWhhap8paAzB0fRthN3c2ycLhFeO6gZbLKEmw8p1CX9KDW8N
	 SbguwWfW2o5HA==
Message-ID: <sashiko-outbox-247887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gautam Menghani" <gautam@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:48:52 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] powerpc/trace: commit message claims kvm_hcall_exit uses
  HCALL_TRACE_SYMBOLS
--

commit c7596bdb09134592e46dab4bcefc6922c9babf92
Author: Gautam Menghani <gautam@linux.ibm.com>

powerpc/trace: Print hcall names instead of opcode

This commit moves the hcall opcode-to-name mapping into a shared header so
powerpc:hcall_entry, powerpc:hcall_exit, and kvm_hv:kvm_hcall_enter print
symbolic hcall names.

> Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.

[Severity: Low]
Should this refer to kvm_hv:kvm_hcall_enter instead of
kvm_hv:kvm_hcall_{enter/exit}?

In arch/powerpc/kvm/trace_hv.h, only kvm_hcall_enter is updated to use
HCALL_TRACE_SYMBOLS.  kvm_hcall_exit is unchanged and only prints ret and
hcall_rc using kvm_trace_symbol_kvmret and kvm_trace_symbol_hcall_rc, not t=
he
hcall name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203133921.1080=
661-1-gautam@linux.ibm.com?part=3D1
