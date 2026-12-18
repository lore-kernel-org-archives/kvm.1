Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619612;
	b=yfNDHoSh/UrL5BGiD5NBTNl7egyBXqo4MivaNxNKbhPDZu7m6mZZiX2e9ObHpI7e12fZ
	 fX295OwHWtnIaf2MYy3g6oR6VRVIukk4bemd/Q6CONPhTDeKShs7b6/DLl9ydHfpHR8TC
	 1PqkFswVQGIhIn1uEGlzgSxx/nn9AV6udJ/3xOsqqjPvmnP1d6Fq926HRifvgK4cG7nkW
	 U5Fwxm1JKUCnZhcThhOiBpYn+p7uKLrnqdcV0fybnyTntIwuzjNQQtTY1sQ6t51jnIzqD
	 HynOmjBccwi5RSywWbs9laQXv13Ue0Hrx+SMEfL2FhVUh4/+fAfPbyPaoO1fZ7W5kFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2HznVSJ779eqLlQq4thOhqUb6yER2l6Lp+dPhDu6RlY=;
	b=3MFUhDfm6WfdSBd7Labfog1781AAIUnw+IoCHwEYmFyKnpZc0F41Q8H18GE1Bp1k+qIT
	 mfvV+mUA07XF84UypF5w8fpvRrc2XXUz04wp5mPuyPr791zFilQuBX0mLd+V4/OZsawhH
	 RyMdIQgsyZdlfi32gkglH3ZM0SIdCyO4IIKMFxOwElnKkMfMGz3rh2k6DHgoIu6mDOdKN
	 u/+uM46+aV1BrJ1K49lbLK97jbHcmq87TWIkqNufsBjqC5QZh6kYXhB27hlfwLSwg4bFY
	 9CCf8AtpW642Q77THq1p+bIQC9HUE5VYgOQJ0+2ArSY/i/EVy4zSCVuKdTHkLuWIJ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzAHZimA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE47F606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 18:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzAHZimA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE071F000DC;
	Fri, 18 Dec 2026 18:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619612;
	bh=2HznVSJ779eqLlQq4thOhqUb6yER2l6Lp+dPhDu6RlY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZzAHZimAlayH0gloTpSVcVBF1AYbrHrWOmk55E8xvUo/c/cpCmY3MuGv4EMyVGZ+c
	 +cCFGHugS5FQJFy7H/PjGo7Of84MYJADQvkoW4fECseI8pqLjA7yPb/0V+R2h5g2Nj
	 BDc7bp1TMzpeFftjmt9Wi0QlbMQSKqPDlSv8CpArkz1GQxe72tQgKewvCbTalTDaNU
	 m+Aw0QgO7LpL/DIycDeeK/f5PwP2GAxqwuNBOhO95XnXwOzro9pDJ7A8dCXy/+BCEz
	 b5oeiYYs+OsEnTU1rWDmPY3IvRxfZSP7wLHfdwTo7v94XN9G7hV/3m6skSeG40A2U2
	 Yak1M/FtLSedw==
Message-ID: <sashiko-outbox-278445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] x86: KVM: take b->lock around wait
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
In-Reply-To: <20261218183818.345789-4-pbonzini@redhat.com>
References: <20261218183818.345789-1-pbonzini@redhat.com>
 <20261218183818.345789-4-pbonzini@redhat.com>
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
Date: Fri, 18 Dec 2026 18:46:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/kvm: missing Fixes trailer for commit 631bc4878220
--

commit fdbee66e3f9db1973caaa017d35ddaa5ca7f84b1
Author: Paolo Bonzini <pbonzini@redhat.com>

> x86: KVM: take b->lock around wait
>
> If a vCPU thread is migrated between an async page fault vmexit and the
> call to kvm_async_pf_wait_schedule(), the wait will occur on a different
> CPU than the page ready notification.  When this happens,
> kvm_async_pf_wait_schedule() can exit and free the on-stack node
> before swake_up_one() finishes.  Avoid this by protecting the
> accesses to &n.link with the bucket spinlock.
>
> Note that in principle this could use a single critical section that
> also covers kvm_async_pf_queue_task(), but that call is going to be
> moved out of kvm_async_pf_wait_schedule().
>
> Cc: stable@vger.kernel.org
> Cc: Sean Christopherson <seanjc@google.com>
> Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
> Link: https://patch.msgid.link/20261105164531.313849-2-pbonzini@redhat.com
> Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>

[Severity: Low]
This fixes a stack use-after-free in the async PF wait loop and is tagged
for stable.  Should this include:

  Fixes: 631bc4878220 ("KVM: Handle async PF in a guest.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218183818.3457=
89-1-pbonzini@redhat.com?part=3D3
