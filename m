Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034788;
	b=i9i/EmK6+VRlTArm6kHp0plDQo4ZD7540/ut/d7Uo9IH5neWEjto6EWN8nrq1Li7JhMN
	 6xq4KdUPs9yEvSvvaLaUw5Gwcs2EQSYdcyrHh1Dj+IeSLcuaUbo7R7PKxASyBk6EdVkwU
	 ZmBfqBZ5TtgURIzwdR+F2IH842W5txWBUox8vDhEEcrtGIlEhZzDMRWWiosiSnI71NccN
	 xQpaeerL7S2dQyKb3zSpH3DD4ffopeNfC6bitlL+o8vEwq6ELmhroPACrQatEjsbBzs+o
	 tnsGIi+Odaf3YoAeMmb8pSZpN8i01ES0vAPe1/jEZGv5FLWW1e9BrpJV7vgSs6P8JkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IJ81aQeXEEetpwF2y964rrhuzqVJTMtmIFrETxIvZ1Y=;
	b=ChdCkIKNRDTuig1AwVBZq7u5P3HUG8+BrQM91NXOAyEi82jbCbP4TidgivSq4Oi5VY//
	 yXQz3B2dFT/AHuaW70BBz9FQbL1Xy/x7seVUnddsebr4iLUslPsr+69+hcS0h1n8d9hEG
	 Dre53nfbdOyZ2VWRuSkYbQmq6DZvpwJXLgrcJ+iPj6A5UK++CV8/MGUr3vYLS6zlb4jnd
	 oUZBgXMhflmNs8U7TUaCztvWEubWKyNba2yT2MPJ347fKTieifIZ7kuXU+ciS+67NbFGl
	 A4OpUXfa4DnCucW4PLe63sj+Z1clpMnZmjZqICtTV4HON4uVDkpp8xzydKsBaIN3HzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBQLA08u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EB9606A32E
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 00:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBQLA08u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ECAF1F01562;
	Sat, 12 Dec 2026 00:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034787;
	bh=IJ81aQeXEEetpwF2y964rrhuzqVJTMtmIFrETxIvZ1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZBQLA08uZjQjeymY7h19qx9Gwf5UEHSlQO2iXoBSGKXrJPuUyDt7/R6IxC97d5JDt
	 rsFFnZDj9efEXq8jN4aaPimZqcQRy5gH2VJ6pd75KLKj60X0uRolAJsOyCsJ4aWepK
	 Cs15HH699M2luSzQQB46WQJhAaNFAn2D54INMKhC7wJrGiy2Jqgh471gv9WV4xxybB
	 LjQClP6P6A/RHgBFoNWW7Dk4EZHxhtptaCCVlFJoXHrIl1sLwsJ9IZsDcl8fXGYL3r
	 YP1Fq7xSxpo3OVX/6FvJByKTXsxwdwJUb6VgDUO/tM2N4acUMm6szz9LldwdYesUpA
	 jxtWxFLmlW0CA==
From: Will Deacon <will@kernel.org>
To: Julien Thierry <julien.thierry.kdev@gmail.com>,
	Mika Tammi <mikatammi@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	kvm@vger.kernel.org,
	Alexandru Elisei <alexandru.elisei@arm.com>
Subject: Re: [PATCH kvmtool v2] Reject invalid --vcpu-affinity values
Date: Sat, 12 Dec 2026 00:19:36 +0000
Message-ID: <179703352672.1658812.11205744063832434021.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206160122.39961-1-mikatammi@gmail.com>
References: <20261130222608.90696-1-mikatammi@gmail.com> <20261206160122.39961-1-mikatammi@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Sun, 06 Dec 2026 17:01:22 +0100, Mika Tammi wrote:
> Commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
> threads") moved vcpu_affinity_parser() from arm64 to builtin-run.c.
> There it returns 0 when cpulist_parse() fails, where it returned the
> error before. So lkvm now ignores a CPU list that it can't parse, such
> as "foo" or a CPU number of NR_CPUS or more, and runs the guest without
> the affinity.
> 
> [...]

Applied to kvmtool (master), thanks!

[1/1] Reject invalid --vcpu-affinity values
      https://git.kernel.org/will/kvmtool/c/9d878d91b34f

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
