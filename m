Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075759;
	b=4K/UPwTWA2y80RMWgF5Kd093j5hTJAo1v63UC9x4sLrT9/t/G/t3q0bPk8sPQTsdJlN9
	 5H9wluvoyDRRCUQvjovPwF2DmbBRUP+OZW8BOMkIsulvE1zXXhDrHomdUPphY1tjLPELu
	 ZJbCmHg4HjjYNkETdJpwlwvk/D0V8k/s86TwUVA7WyzRy3UAqOxphR+ltdQ9GeTz3sFkw
	 upIEe5THf0zJt9NZwyMxe8ohIYp1pokvSX9O9g0nEQwlo8KRdOUBi3ZYXfQh2dEJhYaRs
	 y8j1nROO+Crat8ji/8LFsSXg4UNP4qd2R4jD5S2fMx5XuM395UrZI3KMi4Jx+qsfKQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i650E13tmAmbBS2bRLmDG8K2g6ADPwWVUsRk5/z+RlA=;
	b=5W84CI46kxdUfJetXcGCBoUg8A9zJMPB+gMhpHOy0C/0ENU+iJI4VxqZ41/Ez2SIkGmX
	 wglba+05jICRJdgLLb35azK40Gltz144shTfrH9RpAaFeK6hOK/fqj6DWyLDjq5fwaHW/
	 uSu9fzzbdRw8VruEgJ8BNyiJ1A8qnqQ1jMyfkB6VrKiCfSUkCCnjtdTocEgWRWFVpz/Pk
	 5sO0Z60sZzQx76l+EdBaBYrUszSXOHmqFy/pHuDw7CTwSWJY1pOAKjC3/Fyv4Sxmes+JP
	 ldZdAa4MWaRXCHudIRk9ZMnhfG0f2N1S93MTe1+566uWCpAp63+IVu9GSIqHwldrTew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kt2M5+cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DB3606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 01:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kt2M5+cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D821F000D9;
	Thu, 24 Dec 2026 01:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075759;
	bh=i650E13tmAmbBS2bRLmDG8K2g6ADPwWVUsRk5/z+RlA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kt2M5+ccCxIGwPDC6AfYnnLE5oAiGDJmRNG01VC4FVnrfVpvPMU8lL7zSFffT2flX
	 lP4wZIZ5QeXaoWs9m8YG7gTjc81x3Z0/g7Zr8UhEh1LVmnasgB13bkLfEAUvQF+b2T
	 U4IlfF+n9ZQerJCii2rEGMRLYZ8m1fg1SL56llpe/Ciduv0oQA90NeMOREd+XqyAL/
	 sBH+tLo1nSIp6ZMaUo+MCaefs5OSk5BIYw1PASE/Lg90fdIO9C/SzpVXXDV3gTz5Kz
	 ej7u+AyVPQDlM2U/PbN8yBlrI8vNks5GNdsju6uIRAWMDU5AFXW7cYE8NhMQkiuJlr
	 jC1da5YjKIb/w==
Message-ID: <sashiko-outbox-286710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] LoongArch: KVM: Inline kvm_flush_range() into
 kvm_arch_flush_shadow_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bibo Mao" <maobibo@loongson.cn>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261224011801.2691478-3-maobibo@loongson.cn>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-3-maobibo@loongson.cn>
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
Date: Thu, 24 Dec 2026 01:29:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] LoongArch: KVM: commit message misstates kvm_flush_range()
  callers
--

commit 5f3470496cfcd3a9db4433121f6acbe921b34934
Author: Bibo Mao <maobibo@loongson.cn>

LoongArch: KVM: Inline kvm_flush_range() into kvm_arch_flush_shadow_all()

This commit open-codes the body of kvm_flush_range() directly into
kvm_arch_flush_shadow_all().

> Inline kvm_flush_range() into its only caller,
> kvm_arch_flush_shadow_all(). This is a pure code movement with no
> functional change, in preparation for subsequent improvements.

[Severity: Low]
Is this description accurate?

kvm_arch_flush_shadow_memslot() still calls kvm_flush_range(), and
kvm_flush_range() is not removed by this patch.  The commit message could
say that kvm_flush_range() is open-coded into kvm_arch_flush_shadow_all()
to decouple it from kvm_arch_flush_shadow_memslot().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011801.2691=
478-1-maobibo@loongson.cn?part=3D2
