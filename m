Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940500;
	b=Pgk0ajk8zOk4mSPz19yjqgjvsdDGZ0JuDDkbwrVh8F8HM/xlfa6FzvoAB7lXkE6APG2v
	 BTfz1zMYg0taZXFtBm4F69m5GmsnYzju10FcreLWgPmOttOC4aEIZQtL/CgiP29ge0YpM
	 tzCmA7IHxoclqW4EIrcsAAM5EB58ZYyawpvvGV7y4cRb60JvkvAgPIJEish0mvfFCZTTM
	 /KM/hPkSaQHfS3sDf/DzwZDWjMPjUNk2UqbyHZzU/sLuiMM6CEsY56szNoteOqrML0tMB
	 aiRbXzqSaMcg0wxQSI6MJzbQseBY2cmMVW8nLor2itM5ifVuPHyk5truRaiiXafjRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uA7gnjfWdUsssIDhLLTFER+Ad76f8mcG9f3DzxJOVV0=;
	b=loVz1Npex79cz1bbAfljLWea+RIMgyCkUB2QmTASnMTCKBxusvYR+av3vAZ2b2UcHd/h
	 lQBgW1um5iIrMdLv1tgfRFSe9J9/xE4M4tiSqY9uWFbUoc9d5XZtf69tU1SgF4PHw6WAO
	 ncoo0QHXyR3FhsH/Y1ZsoCczwlWo8FuJsJY98vyUeunORHWZMKqj0NVvIvtldIRvdGAXL
	 vj57IjwwhWKceEX4oGrwkKoEHouavLTRZBWIrV3xhBQ4WYUlTqy2aVHtca4IboWJMxvjf
	 BmJR5Ez1c6wnVO0G5cPmKAeHPWDG33ZAW7xZg344FMOAUHw0NjMNCNkUd4urVAwmfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGF2HfPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0E4606A31A
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGF2HfPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 110921F000D9;
	Tue, 22 Dec 2026 11:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940500;
	bh=uA7gnjfWdUsssIDhLLTFER+Ad76f8mcG9f3DzxJOVV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HGF2HfPZjVf7Mh4/9ypvW6lrkxeqtoj0JNRdr2q4vJlcxDSSucEpaa3QFnehpzg4x
	 pvY7QKgvbtcwE23MjQATXcoLtv5DkzX+E8z4gXIG1SKIiMO08cn2+yi+o8voNjfHYY
	 2nCu4G7/h13m8seVaCoDgBOoVxUEEidR2KAScJfWKAlEealEkNb5U12lqBX8U1Qqpt
	 OIgwm6aDGtCyTsYYQdoPw9WBhy/3MjcM6S8mDqZZ9EKCKq+zsoZ6P8DAhBVbpQwRrE
	 VjfFRyi+wriSuOlXBA+3UvECICyYSFMofSMPLFv2F1uAiX4jKNRpaDn5T0N4+EM1yj
	 K2zbrQ+WJ3zzA==
Message-ID: <sashiko-outbox-284226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] LoongArch: KVM: Remove lock parameter from
 kvm_flush_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bibo Mao" <maobibo@loongson.cn>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261222114329.2019762-1-maobibo@loongson.cn>
References: <20261222114329.2019762-1-maobibo@loongson.cn>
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
Date: Tue, 22 Dec 2026 11:54:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] LoongArch: KVM: missing Fixes tag for
  kvm_arch_flush_shadow_all() lock fix
- [Low] LoongArch: KVM: inaccurate commit message and missing Fixes tag
--

commit 04a5b62b630d196ca79344901a972c5dff096c62
Author: Bibo Mao <maobibo@loongson.cn>

> LoongArch: KVM: Remove lock parameter from kvm_flush_range()
>
> kvm_flush_range() currently takes a parameter indicating whether it
> should acquire mmu_lock. This was needed because some callers already
> hold mmu_lock. However, with the kvm_arch_flush_shadow_all() API,
> the shadow-flush path is invoked when the VM is destroyed, so any
> savings from skipping mmu_lock are negligible.

[Severity: Low]
Is this description of the callers and locking accurate?

kvm_flush_range() is static and only called by kvm_arch_flush_shadow_all()
and kvm_arch_flush_shadow_memslot(), neither of which holds kvm->mmu_lock
(if either did, unconditionally taking kvm->mmu_lock here would
self-deadlock).

kvm_arch_flush_shadow_all() is also not limited to an exclusive VM-destroy
path.  It is called from kvm_mmu_notifier_release(), which runs before the
notifier is unlinked in both mn_hlist_release() and
mmu_notifier_unregister().

Because of that, it can race with a concurrent ->release call, other MMU
notifier callbacks, or active vCPU page faults.  The commit message should
describe the concurrency fix rather than framing this as a cleanup.

> Drop the lock parameter and always take mmu_lock inside
> kvm_flush_range() for simplicity.
>
> Signed-off-by: Bibo Mao <maobibo@loongson.cn>

[Severity: Low]
Because acquiring kvm->mmu_lock in kvm_arch_flush_shadow_all() fixes a
race on kvm->arch.pgd that can cause use-after-free or double free of
page-table pages queued on ctx.list, should this include:

  Fixes: 752e2cd7b4fb ("LoongArch: KVM: Implement kvm mmu operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222114329.2019=
762-1-maobibo@loongson.cn?part=3D1
