Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034786;
	b=HPcszYR8AQjfDJCBa+h2C5vs9DU1JYFjUw4Up5LKNQTov41AU9kY+atm7TC2QFzABK/1
	 I+U+SWhWwWq0CAdWR5oQdLukg8XG2n+wYvpINY96ffjgU5S97k/omcX8ApirRfuAAjHxU
	 fLes/dzr/ZU32MSPXDdjzcmM/a32upYkcV5t1a/6TabA5xebJlcruclQFpGHCMqKp0OsW
	 Wu64IGDh3smLOmcoSwrypoUPAAj4MNrgG9EMklrlrDgZPdG3F4XN7IPUpgCyQSf44SdKp
	 66opZvs90Fe4CxKFtcc+1Kg+J4pIpDMj0Z1hO3puts4XMnC2GVlFSR7UjU0FrGPE2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VqOaAPxDYRko0g9gx4dgoDqdtXjj13uK0cOJplhmIAw=;
	b=UAVSG2Pi6oPEI9AQonnEOjknfp2IWorVOqihtaNjVduprZZUMNQZKVVK/zXlOUVpQxa6
	 zqoc/wepeyzJoiV3M/avYewSYb17wcCwWQeBp5btBz5/kXUX8qBKkXPbwH0DQpRgSAEWx
	 A/MdhExEdQRgHtpuPUjSTtMM9Z2mN3xMZR8KbTru+STKSP8xrioiXmfTBBNsws+b+RjM6
	 GYYA504VALzJMK3L4/pM2BRmU5R9UqFHHhTDXw2hYui3pa1nVV8B4TaEABpHKyVLJvL97
	 /XT9dnSSg/kt9R/M48Z8mWwnKQJrCrvgPhujpdPrNplbL7NOXTvzkWwar6AXHa83B5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5L1I5EY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25098606A338
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 00:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5L1I5EY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FDF71F00936;
	Sat, 12 Dec 2026 00:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034785;
	bh=VqOaAPxDYRko0g9gx4dgoDqdtXjj13uK0cOJplhmIAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G5L1I5EYdy0+Pwti0z+02cLbv4D1CRQ0mTKPhR+lJOrBk8IAS4hQIcy7rHrmfjpf9
	 yygW2WnRboJkNbNjL2nPC3jGwrkzhJ8jQFbuhr2lCx7ThCOiCsOnoVYLdFM0BpvDMp
	 cmuyq+eNRW4mAPAz1DO8AEGoSms/8BwNZyqTdEVXMgF+6rbRRY2iwBNbZ5kmwkMmVt
	 z0dptzXJk8XqXJHUsXD4/CrYXRZJY6Ad+DJIVqglyhneaknp0K6Pv+4VgAZBApKX4X
	 Um8WFHd3wD94HH8OCr/UIac6/mUwdgzvBLex2e4cnaH9cjWjXMp/tlW8rmJh66YQIB
	 8DQ4qMylvUNbg==
From: Will Deacon <will@kernel.org>
To: Julien Thierry <julien.thierry.kdev@gmail.com>,
	Mika Tammi <mikatammi@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	kvm@vger.kernel.org,
	Alexandru Elisei <alexandru.elisei@arm.com>
Subject: Re: [PATCH kvmtool v2 1/2] Set the VCPU affinity with sched_setaffinity() (for musl compatibility)
Date: Sat, 12 Dec 2026 00:19:35 +0000
Message-ID: <179703348632.1658301.11470740557639230550.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130220543.70217-1-mikatammi@gmail.com>
References: <20261130220543.70217-1-mikatammi@gmail.com>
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

On Mon, 30 Nov 2026 23:05:42 +0100, Mika Tammi wrote:
> Commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
> threads") creates the VCPU threads with pthread_attr_setaffinity_np().
> That is a glibc extension, which musl doesn't have, so kvmtool no longer
> builds with musl:
> 
>   util/util.c:221:23: error: implicit declaration of function 'pthread_attr_setaffinity_np'; did you mean 'pthread_setaffinity_np'? [-Wimplicit-function-declaration]
> 
> [...]

Applied to kvmtool (master), thanks!

[1/2] Set the VCPU affinity with sched_setaffinity() (for musl compatibility)
      https://git.kernel.org/will/kvmtool/c/5dfbb6a1bbda
[2/2] Remove kvm_create_vcpu_thread()
      https://git.kernel.org/will/kvmtool/c/01c6e426db5e

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
